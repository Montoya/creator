import {Matrix4,Vector3} from 'three'
import {turnMatrix} from './geometry.js'
import {walk,spec} from './data.js'
import {bodyColour} from './colours.js'
import {contact,linked,localStuds} from './connections.js'
import {Script} from './scl.js'

const basis=[new Vector3(1,0,0),new Vector3(0,1,0),new Vector3(0,0,1)]
const translation=new Vector3()

function grounded(item,nodes){
 // sub_100083c0 tests the absolute level of each bottom surface.
 return localStuds(item.key,item.rot,item.changes).surfaces.some(({pattern,node,plane})=>
  pattern.side==='bottom'&&(!nodes||nodes.has(node))&&Math.round(item.pos[1]*80+plane.elements[13]+pattern.level*32)===0)
}

// ActHinge (1000ac90) expands the top and bottom separately. A link
// across the halves locks the hinge. Ground, chassis and figure anchors
// are considered in that order. A free-floating hinge moves its top.
export function hingeSides(item,items,root=spec(item.key).root,net){
 const parts=net?null:items.filter(b=>b.id!==item.id&&!spec(b.key).scenery&&!spec(b.key).road.length)
 const halves=[0x200,0x400].map(bit=>{
  const index=root.children.findIndex(n=>n.children?.some(child=>child.flags?.[0]&bit))
  const nodes=new Set(walk(root.children[index]))
  const group=new Set()
  if(net){
   const ids=new Set([...nodes].map(n=>n.id))
   const add=part=>{
    for(const edge of [part.above,part.below])for(const other of edge){
     if(other.item!==item&&other.height)group.add(other.item)
    }
   }
   for(const p of net.get(item).parts)if(ids.has(p.id))add(p)
   for(const b of group)for(const p of net.get(b).parts)add(p)
  }else{
   for(const b of parts){
    if(contact(item,b,pin=>nodes.has(pin))||contact(b,item,(_,socket)=>nodes.has(socket)))group.add(b)
   }
   for(const b of group)for(const other of parts)if(!group.has(other)&&linked(b,other))group.add(other)
  }
  return {index,nodes,group,load:[...group]}
 })
 const [top,bottom]=halves
 if(top.index<0||bottom.index<0||top.load.some(b=>bottom.group.has(b)))return {active:0}
 for(const test of [
  side=>grounded(item,side.nodes)||side.load.some(b=>grounded(b)),
  side=>side.load.some(b=>spec(b.key).parts.some(n=>(n.flags?.[0]&0x68)===0x40)),
  side=>side.load.some(b=>spec(b.key).parts.some(n=>(n.flags?.[0]&0x68)===0x20))
 ]){
  const a=test(top),b=test(bottom)
  if(a&&b)return {active:0}
  if(a)return {active:2,...bottom}
  if(b)break
 }
 return {active:1,...top}
}

export function prepareHinge(c,item,items,net){
 const {active,index,load}=hingeSides(item,items,c.range.node,net)
 c.side=active
 c.locked=!active
 c.load=load||[]
 if(!active){c.angle=0;return}
 c.joint=c.child(index)
 const {matrix,node}=c.joint
 c.pivot.set(...(node.pivot||node.size.map(x=>x/2))).applyMatrix4(matrix).multiplyScalar(1/80)
}
export function jointRotation(c){
 // 1000B790 reads the CAD orientation of FindHingeLeaves' first
 // output (0x200), even when that half is fixed. The 73587 lever
 // has no shape specification, so a saved lever's CAD orientation
 // stays zero even if the visible shape has a quarter turn.
 const top=Array.from(walk(c.range.node)).find(n=>n.flags?.[0]&0x200)
 const quarter=-bodyColour(top).orientation*Math.PI/2
 return basis[c.props.Axis].clone().applyAxisAngle(basis[1],quarter)
}

// 1000b790 takes a whole degree, converts to signed fixed-point, and
// writes opposite rotations on the joint assembly and its fixed child.
export function jointWords(c,angle=c.angle){
 c.axis??=jointRotation(c)
 const sign=c.side===2?-1:1
 const steps=sign*Math.sign(angle)*Math.round(Math.abs(angle)*Math.fround(65536/360))
 return c.axis.toArray().map(x=>Math.round(x*steps)<<16>>16)
}
export function jointMatrix(c,angle,m){
 turnMatrix(jointWords(c,angle),m)
 translation.copy(c.pivot).applyMatrix4(m).negate().add(c.pivot)
 return m.setPosition(translation)
}
export function rotateJoint(pose,c){
 if(c.previous===c.angle)return
 c.previous=c.angle
 const m=jointMatrix(c,c.angle,c.motion??=new Matrix4())
 const native=m.clone()
 for(let i=12;i<15;i++)native.elements[i]*=80
 pose.transform(c.joint,native)
 pose.mesh.userData.joint=c
}

// Execute the mouse loop at offsets 08511..09259. The runtime's HingeRot
// callback returns the angle that survived collision testing. The bytecode
// halves blocked steps and resolves the 0/360 seam before retrying.
function tryAngle(c,test,angle){
 if(angle!==c.angle&&!test?.(angle))c.angle=angle
 return ((c.angle%360)+360)%360
}
export function manualHinge(c,test){
 let x=0,y=0,pending=false
 const props={...c.props,LastRot:c.angle}
 const vm=new Script('manualHinge',{
  objects:{1:props},mousex:()=>x,mousey:()=>y,
  Explode:()=>{}, // Destructa advances in the Play frame.
  HingeRot:(id,axis,angle)=>tryAngle(c,test,angle)
 })
 vm.locals[0]=1
 vm.locals[17]=+(c.side!==2)
 vm.locals[20]=1
 vm.run()
 return {
  // The master samples absolute displacement once per waitf.
  // A fast trackpad can deliver several moves within one 40 ms tick.
  move(dx,dy){
   x=Math.round(dx);y=Math.round(dy)
   pending=true
  },
  advance(){pending=false;vm.run()},
  end(){
   // Retain a short click-drag between consecutive animation frames.
   if(pending)vm.run()
   vm.locals[20]=0
   vm.run()
   c.angle=props.LastRot
   if(c.runtime)c.runtime.props.LastRot=props.LastRot
   return c.angle
  }
 }
}

// Remove the connection through the hinge and traverse the links on its
// moving half. Branches are applied from the outer joint down. Each part
// stays independently selectable and keeps its rigid pose in Build mode.
export class Hinges{
 constructor(poses,space){
  this.joints=[]
  this.space=space
  const parts=[...poses.values()].filter(p=>!spec(p.b.key).road.length)
  for(const pose of parts)for(const c of pose.controls){
   if(c.action!=='hinge')continue
   if(c.locked)continue
   const group=c.load.map(b=>poses.get(b.id)).filter(Boolean)
   const seen=new Set([pose,...group])
   pose.mesh.updateMatrix()
   const inverse=pose.mesh.matrix.clone().invert()
   const children=group.map(p=>{
    p.mesh.updateMatrix()
    return {pose:p,relative:inverse.clone().multiply(p.mesh.matrix)}
   })
   this.joints.push({c,pose,children,moving:seen})
   const trial=new Matrix4()
   const blocked=angle=>{
    pose.mesh.updateMatrix()
    return this.space?.blocked(pose,c,jointMatrix(c,angle,trial),children,seen,angle)
   }
   c.resolve=()=>this.resolve(pose,c,children,seen)
   c.turn=angle=>tryAngle(c,blocked,angle)
   c.beginDrag=()=>manualHinge(c,blocked)
  }
  this.joints.sort((a,b)=>b.children.length-a.children.length)
  for(const joint of this.joints){
   for(const {pose} of joint.children){
    pose.hinge=joint.c
    ;(pose.joints??=[]).push(joint)
   }
  }
  this.manual=this.joints.some(({c})=>c.props.Mode<2)
  this.update()
 }
 // Check a powered turn at its script slot. A later pilot can move
 // this group before the final display transforms are assembled.
 resolve(pose,c,children,moving){
  if(!this.space||c.accepted===c.angle||!c.motion)return
  if(this.space.blocked(pose,c,c.motion,children,moving)){
   // SCL 1144 stores HingeRot's actual return at entry. The tree
   // needed to validate this first rotation only exists after the
   // pose scripts have identified all moving loads.
   if(c.accepted==null&&c.props.Mode===1&&c.runtime){
    c.runtime.props.LastRot=0
    c.runtime.script.locals[3]=0
    c.runtime.hinge.locals[3]=0
   }
   c.angle=c.accepted??0
   rotateJoint(pose,c)
  }
  c.accepted=c.angle
  for(const item of moving)this.space.updatePose(item)
 }
 update(){
  const joint=new Matrix4(),local=new Matrix4()
  for(const {pose,c,children,moving}of this.joints){
   if(pose.debris||!c.motion)continue
   pose.mesh.updateMatrix()
   this.resolve(pose,c,children,moving)
   pose.flush()
   joint.multiplyMatrices(pose.mesh.matrix,c.motion)
   for(const {pose:other,relative} of children){
    if(other.debris)continue
    const {mesh}=other
    local.multiplyMatrices(joint,relative).decompose(mesh.position,mesh.quaternion,mesh.scale)
    mesh.updateMatrix()
   }
  }
 }
}
