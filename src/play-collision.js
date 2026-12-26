import {Box3,Matrix4,Vector3} from 'three'
import {model} from './display-tree.js'
import {ContactGrid} from './contact-grid.js'
import {playDisplay} from './play-display.js'
import {lib,spec,unit,walk,origin} from './data.js'
import {collisionProgram} from './chassis.js'
import {jointMatrix} from './hinges.js'
import {motionMatrix,localMatrix} from './geometry.js'
import {localStuds} from './connections.js'
import {connectionBodies} from './coverage.js'
import {assemblyVolumes,collisionVolumes,enclosingVolume,intersection,moveVolume,selectionVolume} from './volumes.js'

const zero=[0,0,0]
const p=new Vector3()
const identity=new Matrix4()
const matrix=new Matrix4()

// First test the bounds of a complete part. Transform its individual
// surface hulls only for pairs that pass that inexpensive test.
class Bounds {
 constructor(volumes){
  this.source=volumes
  this.hulls=[]
  this.original=new Box3()
  for(const v of volumes){
   this.original.expandByPoint(p.fromArray(v.min))
   this.original.expandByPoint(p.fromArray(v.max))
  }
  this.matrix=new Matrix4()
  this.bounds=this.original.clone()
  this.changed=true
 }
 set(m,local){
  if(local){
   const path=this.limb??=[]
   path[0]=local;path[1]=m
   return this.setPath(path)
  }
  if(!this.depth&&m.equals(this.matrix))return this
  this.depth=0
  this.matrix.copy(m)
  this.bounds.copy(this.original).applyMatrix4(m)
  this.member?.move(this.bounds)
  this.changed=true
  return this
 }
 // 10011C72 transforms integer vertices at each local pivot. Evaluate
 // the chain inside out. A single matrix would skip the rounding after
 // a step or hinge, though its product remains useful for hit positions.
 setPath(path){
  if(path.length===1)return this.set(path[0])
  const stages=this.stages??=[]
  let changed=this.depth!==path.length
  for(let i=0;i<path.length;i++){
   const stage=stages[i]??={matrix:new Matrix4(),volumes:[]}
   if(!path[i].equals(stage.matrix)){
    stage.matrix.copy(path[i])
    changed=true
   }
  }
  if(changed){
   this.matrix.copy(path[0])
   for(let i=1;i<path.length;i++)this.matrix.premultiply(path[i])
   this.depth=path.length
   // Each pivot can shift each axis by half a CAD unit. This padded
   // box is only the broad phase, never the actual contact surface.
   this.bounds.copy(this.original).applyMatrix4(this.matrix).expandByScalar(path.length/unit)
   this.member?.move(this.bounds)
   this.changed=true
  }
  return this
 }
 get parts(){
  if(this.changed){
   for(let i=0;i<this.source.length;i++){
    let v=this.source[i]
    if(this.depth){
     for(let j=0;j<this.depth;j++){
      const {matrix,volumes}=this.stages[j]
      v=volumes[i]=moveVolume(v,matrix,volumes[i])
     }
     this.hulls[i]=v
    }else this.hulls[i]=moveVolume(v,this.matrix,this.hulls[i])
   }
   this.changed=false
  }
  return this.hulls
 }
 hit(other,joined){
  if(!this.bounds.intersectsBox(other.bounds))return
  for(const a of this.parts)for(const b of other.parts){
   if(joined?.get(a.node.id)?.has(b.node.id))continue
   if(intersection(a,b,zero))return b.node
  }
 }
}

function singleBody(actor,node,volumes){
 const part={pose:actor,initial:identity,trial:new Bounds(volumes)}
 part.bodies=[{s:part,node,from:0,to:volumes.length,rank:0}]
 return {actor,solids:[part]}
}
export function projectileBody(shot){
 return singleBody(shot,lib.projectile,collisionVolumes(lib.projectile,identity))
}
function solid(pose,volumes,section){
 const initial=pose.mesh.matrix.clone()
 return {pose,initial,section,current:new Bounds(volumes).set(initial),trial:new Bounds(volumes)}
}
// Walk runs Intersct twice, before and after changing the arm, leg
// and tool angles. Move the hit volumes around the same local pivots.
function limbMatrix(s){
 const {body,local,rest,currentPivot}=s.limb
 for(let i=0;i<3;i++)currentPivot[i]=(body.pos[i]+body.pivot[i])/unit
 return motionMatrix(local,body.rot,rest,currentPivot)
}
function articulated(s,volume,movement,trial,proposal,angle){
 const {pose,control,fixed}=s
 const path=s.path??=[]
 path.length=0
 if(s.limb)path.push(limbMatrix(s))
 if(control){
  const local=control===trial?proposal:control.motion
  if(local)path.push(local)
 }
 if(fixed){
  // HingeRot rotates the new parent and gives the fixed half the
  // opposite word. These two integer rotations need not cancel.
  const a=fixed===trial?angle:fixed.angle
  const m=fixed===trial?proposal:fixed.motion
  if(a&&m)path.push(jointMatrix(fixed,-a,s.counter??=new Matrix4()),m)
 }
 path.push(s.initial)
 for(let i=(pose.joints?.length||0)-1;i>=0;i--){
  const joint=pose.joints[i],c=joint.c
  const local=c===trial?proposal:c.motion
  if(!local)continue
  // The pivot is authored in the hinge's own part coordinates.
  // Conjugating by the Build translation puts it in arena units.
  const m=joint.absolute??=new Matrix4()
  const [x,y,z]=joint.pose.b.pos
  const e=m.copy(local).elements
  e[12]+=x-e[0]*x-e[4]*y-e[8]*z
  e[13]+=y-e[1]*x-e[5]*y-e[9]*z
  e[14]+=z-e[2]*x-e[6]*y-e[10]*z
  path.push(m)
 }
 if(movement)path.push(movement)
 return volume.setPath(path)
}
function carrier(s){
 return s.section?.motion||s.pose.actor?.runtime?.motion
}
function setCurrent(s){
 if(s.pose.debris)return
 const movement=carrier(s)
 if(s.pose.joints||s.fixed)return articulated(s,s.current,movement)
 let m=movement?matrix.multiplyMatrices(movement,s.initial):s.pose.mesh.matrix
 if(s.control?.motion)m=matrix.multiplyMatrices(m,s.control.motion)
 s.current.set(m,s.limb&&limbMatrix(s))
}

// CAD has detached this part from its old vehicle. Rotate the child
// around its own pivot, round, then rotate the temporary parent.
function flightMatrix(record,outer){
 const m=localMatrix(record,false)
 for(let j=0;j<3;j++)m.elements[12+j]=(m.elements[12+j]-(outer?origin[j]:0))/unit
 return m
}

function contact(a,b){
 const left=a.s.trial,right=b.s.current
 if(!left.bounds.intersectsBox(right.bounds))return false
 const x=left.parts,y=right.parts
 for(let i=a.from;i<a.to;i++)for(let j=b.from;j<b.to;j++){
  if(intersection(x[i],y[j],zero))return true
 }
 return false
}

// IntersectTree (10013640) exempts a pair if the two type-2 body IDs
// are in each other's upper or lower stud lists. Whole items can hold
// several bodies and a carried item can rest on an intermediate brick.
function connections(pose,other){
 const links=pose.connections??=new WeakMap()
 if(!links.has(other)){
  const pair=connectionBodies([pose.b,other.b])
  const connected=new Map()
  const right=pair.get(other.b).parts
  for(const part of pair.get(pose.b).parts){
   const neighbors=[...part.above,...part.below].filter(p=>right.includes(p))
   if(neighbors.length)connected.set(part.body.node.id,new Set(neighbors.map(p=>p.body.node.id)))
  }
  links.set(other,connected)
 }
 return links.get(other)
}

// Intersct tests a moving root against each target parent before
// entering the moving tree. A side panel can protrude by a unit,
// especially on a flatbed with its collision height set to zero.
// Keep the ancestor tests lazy. The common case never reaches a leaf.
class Enclosures {
 constructor(display){
  this.display=display
  this.byMesh=new WeakMap()
  const visit=(r,parts,parents)=>{
   if(r.binding){
    parts=new Map()
    this.byMesh.set(r.binding.mesh,parts)
   }
   if(parts)parts.set(r.node.id,parents)
   if(!r.children.length||(r.node.flags?.[0]&7)===2)return
   const next=parents.concat({r})
   for(const child of r.children)visit(child,parts,next)
  }
  for(const root of display.roots)visit(root,null,[])
 }
 path(body){
  return this.byMesh.get(body.s.pose.mesh)?.get(body.node.id)||[]
 }
 shell(ancestors,index){
  const entry=ancestors[index],{r}=entry
  if(entry.checked===this.tick)return entry.box
  entry.checked=this.tick
  if(!entry.box||entry.size!==r.size){
   entry.size=r.size
   entry.box=new Bounds(assemblyVolumes(r.node,identity,r.size))
  }
  const path=[]
  for(let k=index;k>=0;k--)path.push(flightMatrix(ancestors[k].r,k===0))
  entry.box.setPath(path)
  return entry.box
 }
 test(a,b,tick){
  const left=this.path(a),right=this.path(b)
  if(!left.length&&!right.length)return true
  if(this.tick!==tick){
   this.tick=tick
   this.display.update()
  }
  const root=left.length?this.shell(left,0):null
  const hit=(shell,body,parts)=>{
   for(let i=body.from;i<body.to;i++)for(const v of shell.parts){
    if(intersection(v,parts[i],zero))return true
   }
   return false
  }
  for(let j=0;j<right.length;j++){
   const target=this.shell(right,j)
   if(!(root?root.hit(target):hit(target,a,a.s.trial.parts)))return false
  }
  for(let j=0;j<left.length;j++){
   if(!hit(this.shell(left,j),b,b.s.current.parts))return false
  }
  return true
 }
}

export class CollisionSpace {
 constructor(poses){
  this.trialNumber=0
  this.pieces=[]
  this.index=new Map()
  for(const pose of poses.values()){
   const {b,mesh}=pose
   const {root,road,scenery}=spec(b.key)
   if(road.length||scenery||!root.size[1])continue
   const boxes=pose.collisionRecords?collisionVolumes(root,identity,b.changes,pose.collisionRecords):localStuds(b.key,0,b.changes).boxes
   if(!boxes.length)continue
   mesh.updateMatrix()
   // AddBrick clears the file's 0800 bit on both leaves. A different
   // leaf may now be fixed, or the hinge may be grounded on both sides.
   let rest=pose.controls.some(c=>c.action==='hinge')?
    boxes.map(v=>v.buildContact?{...v,contact:v.buildContact}:v):boxes
   const pieces=[]
   for(const control of [...pose.controls,...pose.motions||[]]){
    // A grounded hinge keeps both original contact insets.
    if(control.action==='hinge'&&control.locked)continue
    const moving=control.action==='hinge'?control.joint:control.action==='extend'?control.runtime?.children[0]:control.movableRange
    if(!moving)continue
    const nodes=new Set(walk(moving.node))
    let own=rest.filter(v=>nodes.has(v.node))
    if(!own.length)continue
    rest=rest.filter(v=>!nodes.has(v.node))
    // ActHinge ORs 0800 into the moving leaf (1000AAE2/1000AB0A).
    // That disables the three-unit contact inset for this half only.
    // Keep the shared Build volumes untouched.
    if(control.action==='hinge')own=own.map(v=>v.contact?{...v,contact:null}:v)
    const part=solid(pose,own)
    part.control=control;control.solid=part
    if(control.action==='hinge')part.enclosure=new Bounds([enclosingVolume(moving.node,moving.matrix)])
    if(control.movableRange){
     const shell=boxes.tree?.volumes||[enclosingVolume(root,identity)]
     part.assembly=solid(pose,shell)
    }
    pieces.push(part)
   }
   if(pose.actor?.walker){
    for(let i=0;i<rest.length;){
     const node=rest[i].node
     let to=i+1
     while(to<rest.length&&rest[to].node===node)to++
     const part=solid(pose,rest.slice(i,to))
     part.limbId=node.id
     pieces.push(part)
     i=to
    }
   }else if(rest.length){
    const part=solid(pose,rest)
    part.fixed=pose.controls.find(c=>c.action==='hinge'&&!c.locked&&c.joint)
    pieces.push(part)
   }
   this.index.set(b.id,pieces)
   this.pieces.push(...pieces)
  }
 }
 // Articulated bases have several independent transforms in one mesh.
 // Connected loads have the same transform as their own section.
 assemble(actor,chassis,animated){
  const group=[]
  for(const member of actor.group){
   const parts=this.index.get(member.b.id)
   if(!parts)continue
   if(member===chassis?.base){
    const [original]=parts
    const i=this.pieces.indexOf(original)
    const split=chassis.sections.map(s=>solid(original.pose,original.current.source.filter(v=>s.members.has(v.node)),s))
    this.pieces.splice(i,1,...split)
    this.index.set(member.b.id,split)
    group.push(...split)
   }else{
    for(const part of parts){
     part.section=member.section
     if(part.limbId){
      const body=animated.find(b=>b.node.id===part.limbId)
      if(body)part.limb={body,rest:body.pivot.map((v,i)=>(v+body.initialPos[i])/unit),currentPivot:[0,0,0],local:new Matrix4()}
     }
    }
    group.push(...parts)
   }
  }
  return group
 }
 // Intersct descends through the other object first, then through
 // the moving group. A hinge can split one model into several solids
 // without changing its position in the original sibling list.
 arrange(scene,groups){
  this.scene=scene
  this.targets=[]
  const add=e=>{
   if(e.children){for(const child of e.children)add(child);return}
   const {b,node,mesh}=e
   const sections=e.actor?.runtime?.loads?.sections
   let group=this.index.get(b.id)
   if(!group){
    if(!mesh||!node.size[1]||!spec(b.key).scenery)return
    // Run the terrain object's collision program before collecting
    // solids. SCL 979 independently reads the sloped driving surface.
    const state=node.kind==='terrain'&&collisionProgram(node)
    const records=state?new Map([[node,state.volumes]]):null
    const boxes=collisionVolumes(node,identity,b.changes,records)
    if(!boxes.length)return
    mesh.updateMatrix()
    group=[solid({b,mesh,ranges:mesh.geometry.userData.ranges,controls:[]},boxes)]
   }
   const local=[]
   for(const s of group){
    s.bodies=[]
    const list=s.current.source
    for(let from=0;from<list.length;){
     const node=list[from].node
     let to=from+1
     while(to<list.length&&list[to].node===node)to++
     const studs=groups?.get(s.pose.b)?.nodes.get(node.id)
     const body={s,node,from,to,studs}
     local.push(body)
     s.bodies.push(body)
     from=to
    }
   }
   // The CAD traversal follows the tree, including both halves of a
   // hinge. A rider's cab can precede the section carrying its load.
   // Enter the mounted children at that section, before its plates.
   if(sections||group.length>1){
    for(const section of sections||[])local.push({node:section.range.node,mounted:section.mounted})
    const order=new Map()
    for(const part of walk(spec(b.key).root))order.set(part.id,order.size)
    local.sort((a,b)=>order.get(a.node.id)-order.get(b.node.id))
   }
   for(const body of local){
    if(body.mounted){body.mounted.children.forEach(add);continue}
    body.rank=this.targets.length
    this.targets.push(body)
   }
  }
  for(const e of scene)add(e)
  if(this.pieces.length>=256)this.grid=new ContactGrid(this.pieces,this.targets)
 }
 refresh(){
  for(const s of this.pieces){
   if(s.pose.debris)continue
   setCurrent(s)
  }
 }
 // 1000BA44 calls Intersct on the new parent first. 10013640
 // rejects a separated assembly before testing its load. Rounding
 // its corners can change the result even when the beam grazes a
 // nearby brick. Use a separate copy of the renderer's hierarchy
 // for tentative turns, so a rejected angle never appears on screen.
 envelope(c,angle){
  if(!this.scene)return
  const display=this.trialDisplay??=playDisplay(this.scene,model)
  const branch=display.joints.get(c)
  if(!branch)return
  display.update(true,c,angle)
  const mats=branch.map((r,i)=>{
   const m=localMatrix(r,false)
   for(let k=0;k<3;k++){
    if(i===branch.length-1)m.elements[12+k]-=origin[k]
    m.elements[12+k]/=unit
   }
   return m
  })
  const {volumes}=selectionVolume([],branch[0].size.map(n=>n/unit))
  return new Bounds(volumes).setPath(mats)
 }
 // Intersct(me) on a small radar tests the whole assembly, including
 // its fixed foot. Two neighbours mounted on the same moving vehicle
 // can touch after their corners have been rounded to integer units.
 intersectPart(pose,c,proposal){
  const parts=this.index.get(pose.b.id)||[]
  for(const s of parts)articulated(s,s.trial,carrier(s),c,proposal)
  // Intersct checks the root in its fixed frame first. The turning
  // dish can swing outside that box near a flush neighbouring brick.
  const shell=c.solid.assembly
  articulated(shell,shell.trial,carrier(c.solid))
  const targets=this.grid?.collect(shell.trial.bounds,true)??this.targets
  for(const b of targets||[]){
   const other=b.s
   if(other.pose===pose||other.pose.debris||!shell.trial.hit(other.current))continue
   for(const s of parts){
    if(!other.current.bounds.intersectsBox(s.trial.bounds))continue
    const joined=connections(pose,other.pose)
    for(const a of s.bodies){
     if(joined.get(a.node.id)?.has(b.node.id))continue
     if(contact(a,b))return b.node.id
    }
   }
  }
  for(const s of parts)if(s.trial.bounds.min.y<0&&s.trial.parts.some(v=>(v.contact||v).min[1]<0))return -1
  return 0
 }
 // HingeRot tests the moving half and its load before committing a turn.
 // A sliding ladder uses the same query for each 80-unit increment.
 blocked(pose,c,localMotion,children=[],moving,angle=c.angle){
  const ignore=other=>other.pose===pose||moving?.has(other.pose)
  const trial=s=>articulated(s,s.trial,carrier(s),c,localMotion,angle)
  // Intersect also tests the root (#0). Look at rounded CAD vertices,
  // since the box of a tilted group can extend below its actual load.
  let group
  // 10013640 also tests the moving half's enclosing node before
  // descending to its individual volumes. After rounding, a corner
  // of the blade can protrude past that box on a tilted helicopter.
  const hit=volume=>{
   if(c.action==='hinge'&&volume.bounds.min.y<0&&volume.parts.some(v=>v.min[1]<0))return true
   const s=c.solid
   return this.query(volume,ignore,other=>{
    if(volume===s?.trial&&s.enclosure&&!s.enclosure.setPath(s.path).hit(other.current))return false
    return !children.length||!(group??=this.envelope(c,angle))||group.hit(other.current)
   })
  }
  if(c.solid&&hit(trial(c.solid)))return true
  const fixed=c.action==='hinge'&&this.index.get(pose.b.id)?.find(s=>s.fixed===c)
  const support=fixed&&trial(fixed)
  for(const {pose:other}of children){
   if(other.debris)continue
   const joined=connections(pose,other)
   for(const s of this.index.get(other.b.id)||[]){
    const load=trial(s)
    // 1000BA44 checks the complete group against the world and then
    // the original hinge object against its own load. Even the moving
    // half can clip an overhanging part after integer vertex rounding.
    if(hit(load)||support?.hit(load,joined)||c.solid?.trial.hit(load,joined))return true
   }
  }
  return false
 }
 query(volume,ignore,eligible){
  const pieces=this.grid?.collect(volume.bounds,false)??this.pieces
  for(const other of pieces){
   if(other.pose.debris||ignore?.(other))continue
   const node=volume.hit(other.current)
   if(node&&(!eligible||eligible(other)))return {pose:other.pose,node}
  }
 }
 // Viewpoint 1024 tests its parent (1023), an axis-aligned box.
 // Scenery belongs to the ordered Play targets even though the
 // corresponding meshes never participate in a Build selection.
 viewerHit(pos){
  const eye=this.viewer??=singleBody({},lib.view,[enclosingVolume(lib.view,identity)])
  const matrix=this.eyeMatrix??=new Matrix4()
  matrix.makeTranslation((pos[0]-origin[0])/unit,(pos[1]-origin[1])/unit,(pos[2]-origin[2])/unit)
  return !!this.testBody(eye,matrix)
 }
 updateFragments(active){
  const targets=this.airborne??=[]
  targets.length=0
  // Adopt puts each new parent first. Later scripts can hit a piece
  // from a previous blast while it is still in flight.
  for(let i=active.length-1;i>=0;i--){
   const f=active[i]
   if(!f.pose)continue
   const {child,parent}=f.frame
   const pieces=this.index.get(f.pose.b.id)
   if(!pieces)continue
   const local=flightMatrix(child,!parent)
   if(child.node.rot){
    const base=localMatrix(child.node,true)
    for(let j=12;j<15;j++)base.elements[j]/=unit
    local.multiply(base.invert())
   }
   const outer=parent&&flightMatrix(parent,true)
   for(const s of pieces){
    const path=s.path??=[]
    path.length=0
    if(s.limb)path.push(limbMatrix(s))
    if(s.control?.motion)path.push(s.control.motion)
    path.push(local)
    if(outer)path.push(outer)
    s.current.setPath(path)
   }
   f.targets??=pieces.flatMap(s=>s.bodies).sort((a,b)=>a.rank-b.rank)
   targets.push(...f.targets)
  }
 }
 moving(vehicle,delta){
  return this.testBody(vehicle,delta)
 }
 // 10013390 shares the last ten pairs across queries on the same
 // object. In particular, backing the camera out through a side panel
 // can still hit the panel at a position accepted on approach.
 testBody(vehicle,delta){
  this.trialNumber++
  const group=vehicle.solids
  const hull=vehicle.envelope??=new Box3()
  hull.makeEmpty()
  for(const s of group){
   if(s.pose.debris)continue
   if(s.pose.joints||s.fixed)articulated(s,s.trial,s.section?.motion||delta)
   else{
    matrix.multiplyMatrices(s.section?.motion||delta,s.initial)
    if(s.control?.motion)matrix.multiply(s.control.motion)
    s.trial.set(matrix,s.limb&&limbMatrix(s))
   }
   hull.union(s.trial.bounds)
  }
  if(!this.targets)return
  const source=vehicle.collisionBodies??=group.flatMap(s=>s.bodies).sort((a,b)=>a.rank-b.rank)
  // 10013390 visits the ten cached pairs in oldest-first order.
  // A repeat moves to the end. Separated pairs remain available for
  // later ticks of this moving object until a new pair displaces them.
  if(this.active!==vehicle){this.active=vehicle;this.recent=[]}
  const recent=this.recent
  for(let i=0;i<recent.length;i++){
   const hit=recent[i]
   if(!hit||hit.a.s.pose.debris||hit.pose.debris||!contact(hit.a,hit.b))continue
   if(i+1<recent.length){recent.splice(i,1);recent.push(hit)}
   return hit
  }
  const airborne=this.airborne?.length||0
  const targets=this.grid?.collect(hull,true)??this.targets
  for(let k=-airborne;k<targets.length;k++){
   const b=k<0?this.airborne[k+airborne]:targets[k]
   const other=b.s
   if(k>=0&&(other.pose.actor===vehicle.actor||other.pose.debris)||!other.current.bounds.intersectsBox(hull))continue
   for(const a of source){
    if(a.s.pose.debris||!contact(a,b))continue
    // Link(2) can keep one stud connection across two Play roots.
    // 10013640 skips only that pair, even when a different part
    // of the same vehicle can strike the stationary brick.
    if(a.studs&&b.studs&&(a.studs.above.includes(b.studs)||a.studs.below.includes(b.studs)))continue
    if(k>=0){
     const parents=this.enclosures??=new Enclosures(this.trialDisplay??=playDisplay(this.scene,model))
     if(!parents.test(a,b,this.trialNumber))continue
    }
    const hit={a,b,pose:other.pose,node:b.node,transform:other.current.matrix}
    if(recent.length===10)recent.shift()
    recent.push(hit)
    return hit
   }
  }
  if(hull.min.y<0)for(const a of source){
   const {trial,pose}=a.s
   if(pose.debris||trial.bounds.min.y>=0)continue
   // IntersectTree calls TouchesFloor (100083C0) on the stored CAD
   // record. A bottom surface initially attached to the floor stays
   // exempt in Play, even when the rest of its assembly banks in flight.
   if(a.studs?.body.bottom.some(q=>q.level+a.studs.y===0))continue
   const parts=trial.parts
   for(let i=a.from;i<a.to;i++)if((parts[i].contact||parts[i]).min[1]<0){
    if(recent.length===10)recent.shift()
    recent.push(null)
    return -1
   }
  }
 }
 updatePose(pose){
  for(const s of this.index.get(pose.b.id)||[])setCurrent(s)
 }
 updateVehicle(vehicle){
  for(const s of vehicle.solids){
   setCurrent(s)
  }
 }
}
