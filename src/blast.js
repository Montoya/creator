import {contact} from './connections.js'
import {dims,spec,lib,sum,sub,origin,unit} from './data.js'
import {nearby} from './spatial.js'
import {currentDisplay} from './display-tree.js'
import {rotationWords,rotatePoint} from './numeric.js'
import {adoptRoot,manhattan} from './debris.js'

const abs=p=>p.map((v,i)=>Math.round(v*unit)+origin[i])

function transform(chain,p){
 for(const {rot,pos,pivot}of chain){
  if(rot?.some(Boolean))p=sum(pivot,rotatePoint(rotationWords(rot),sub(p,pivot)))
  p=sum(p,pos)
 }
 return p
}
function centerAt({node,size,view,chain,pose,entry}){
 const half=size.map(v=>v>>1)
 // A second blast queries each member's *present* centre using Apos
 // (10001AE6). The mesh has already left the vehicle at this point.
 if(pose?.debris){
  const {child,parent}=pose.debris.frame
  const local=chain.slice(0,chain.indexOf(entry.root.chain[0]))
  local.push(child)
  if(parent)local.push(parent)
  return transform(local,half)
 }
 if(chain)return transform(chain,half)
 if(view){
  const eye=view.camera.position
  return abs([eye.x,eye.y,-eye.z])
 }
 return sum(node.pos,half)
}

// LEGOCAD 100019e0 works with individual type-2 objects until the
// explosion list is complete. Selecting one member of a type-6 part
// adds its siblings immediately, with the selected member first.
export class BlastMap{
 constructor(play){
  this.play=play
  this.entries=new Map()
  this.records=[]
  const items=[]
  const owners=new Map()
  for(const pose of play.poses.values()){
   const {b,ranges}=pose
   const entry={pose,records:[],members:[],owners:new Map()}
   items.push(b)
   owners.set(b,entry)
   this.entries.set(pose,entry)
   const byNode=new Map(ranges.map(r=>[r.node,r]))
   function visit(node,parent){
    const range=byNode.get(node)
    const type=node.flags?.[0]&7
    if(range&&(type===2||type===6||!parent)){
     const size=range.path.length?node.size:dims(b).map(v=>Math.round(v*unit))
     const record={entry,pose,node,parent,size,range,type,above:new Set(),below:new Set(),children:[]}
     if(parent)parent.children.push(record)
     parent=record
     entry.records.push(record)
     if(type!==6)entry.members.push(record)
    }
    entry.owners.set(node,parent)
    for(const child of node.children||[])visit(child,parent)
   }
   visit(spec(b.key).root)
   entry.root=entry.records[0]
   this.records.push(...entry.records)
   for(const record of entry.records){
    if(record.type===6){
     const leaves=r=>r.type===6?r.children.flatMap(leaves):[r]
     record.members=leaves(record)
    }
   }
  }

  this.bindDisplay()
  // Both the floor and viewpoint have CAD records. They can affect
  // the traversal index. Select(1000h) removes vcontrol before flight,
  // and the floor's zero height rules it out as a fragment.
  for(const node of [lib.floor,lib.view])this.records.push({node,size:node.size,view:node===lib.view&&play.view,above:[],below:[]})

  // A two-section chassis temporarily owns the bricks of both loads.
  // Each section is a compound part, then its parent adds the other one.
  for(const a of play.units){
   const truck=a.runtime?.chassis
   if(!truck)continue
   const base=this.entries.get(truck.root.pose)
   base.root.members=truck.sections.flatMap(section=>{
    const parent=base.records.find(r=>r.node===section.node)
    parent.children=section.children.map(id=>{
     const body=truck.body(id)
     const entry=this.entries.get(body.pose)
     const piece=entry.records.find(r=>r.node===body.node)||entry.root
     piece.parent=parent
     return piece
    })
    return parent.members=parent.children.flatMap(r=>r.members||[r])
   })
  }
  // Keep every contact on a multi-body part, including left and right
  // feet attached to the same seat. The discovery order breaks ties.
  const find=nearby(items)
  for(const low of items)for(const high of find(low)){
   if(low===high)continue
   const a=owners.get(low),b=owners.get(high)
   // LegoMode separates mobile groups from their supports (1000A010
   // and 1000A15C). Selecting the road no longer selects a walker.
   if(a.pose.actor!==b.pose.actor&&(a.pose.actor?.movable||b.pose.actor?.movable))continue
   contact(low,high,(pin,socket)=>{
    const x=a.owners.get(pin),y=b.owners.get(socket)
    if(x&&y){
     x.above.add(y)
     y.below.add(x)
    }
    return false
   })
  }
 }
 bindDisplay(){
  const display=this.display=currentDisplay(this.play.scene)
  const byMesh=new Map()
  for(const [pose,entry]of this.entries)byMesh.set(pose.mesh,new Map(entry.records.map(r=>[r.node.id,r])))
  const visit=(r,path,parts,rank)=>{
   if(r.binding)parts=byMesh.get(r.binding.mesh)
   const chain=[r,...path]
   const part=parts?.get(r.node.id)
   if(part){
    part.chain=chain
    part.rank=rank
   }
   for(const c of r.children)visit(c,chain,parts)
  }
  display.roots.forEach((r,i)=>visit(r,[],null,i))
 }
 center(pose){
  this.display.update()
  return centerAt(this.entries.get(pose).root)
 }
 measure(pose){
  const {root}=this.entries.get(pose)
  const {rank,chain,node}=root
  const {size,pivot,rot}=chain[0]
  const center=centerAt(root)
  const pos=transform(chain,[0,0,0])
  const child={node,size,pos,pivot,rot}
  // CAD adopts the WLD record with its children still attached. A
  // moving figure keeps its individual limb pivots and rotation words.
  // A hinge has its fixed half counter-rotated under the former load
  // group. Its two halves stay in that relative pose during flight.
  const {binding}=chain[0]
  if(binding?.exact||binding?.articulated){
   child.children=chain[0].children
   child.exact=binding.exact
   child.articulated=binding.articulated
  }
  return {size,pos,center,child,rank}
 }
 // SelectBodies in Play is shared by ApplyBlast and StrucDim. Mode
 // 5 excludes the floor unless the first selected body is itself flat.
 connected(seed,mode){
  const selected=new Set()
  function append(r){
   if(selected.has(r))return
   selected.add(r)
   // Detaching a load clears the record's link to its section.
   // A later hit can still select the brick's own moving parts.
   const stop=r.pose?.debris?r.entry.root:null
   for(let current=r;current!==stop&&current.parent?.type===6;){
    current=current.parent
    for(const member of current.members)selected.add(member)
   }
  }
  append(seed)
  if(mode){
   const it=selected.values()
   let visited=0
   while(visited<selected.size){
    const level=[]
    while(visited<selected.size){level.push(it.next().value);visited++}
    for(const r of level)for(const n of r.above)append(n)
    if(mode===5)for(const r of level)for(const n of r.below)if(n.size[1]||!seed.size[1])append(n)
   }
  }
  return selected
 }
 select(source,point,radius,observe,round){
  this.display.update()
  let list=[]
  const add=(seed,mode)=>{
   if(seed?.type===6)seed=seed.children[0]
   if(!seed)return
   const selected=this.connected(seed,mode)
   for(const r of list)selected.add(r)
   list=[...selected]
   observe?.(mode,list)
  }
  if(source)add(this.entries.get(source).root,3)
  if(radius>0)for(const r of this.records){
   const reach=radius-Math.trunc(manhattan(r.size)/2)
   if(reach<0)continue
   // The launcher has moved a recovered projectile out of its
   // dormant position. It is at the centre of its own blast.
   if((round&&r.pose===round)||manhattan(sub(centerAt(r),point))<=reach)add(r,0)
  }
  // Select(805h) replaces the front of the list. The native loop reads
  // the next index from that new list, even if the length is unchanged.
  for(let i=0;i<list.length;i++){
   const r=list[i]
   // 10001B9C follows the live parent links. A borrowed spin wrapper
   // lacks the vehicle flags, so the old car cannot select its load again.
   if(r.pose?.debris)continue
   const actor=r.pose?.actor
   if(actor?.movable||actor?.props.TYPE>0&&r.entry.root.type===6)add(r,5)
  }
  // ApplyBlast walks the selection twice. First each section body
  // releases its cargo, in sibling order, to the head of the scene.
  // Later a spinning parent moves to the head again. If the pool is
  // empty, a loose load keeps the position from the first traversal.
  for(const r of list){
   if((r.node.flags?.[0]&0x68)!==0x40||r.pose?.debris)continue
   for(const sibling of r.parent?.children||[]){
    if(sibling!==r&&!sibling.pose.debris)sibling.rank=adoptRoot()
   }
  }
  return new Set(list.map(r=>r.pose).filter(Boolean))
 }
}
