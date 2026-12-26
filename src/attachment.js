import {jointWords} from './hinges.js'
import {orientation,rotationWords,rotatePoint} from './numeric.js'
import {unit,origin,scale,sub,sum} from './data.js'

const step=360/65536
const word=v=>Math.round(v/step)<<16>>16
const positions=p=>sum(origin,scale(p,unit)).map(Math.round)
const pathIs=(path,parent)=>path.length===parent.length&&parent.every((n,i)=>n===path[i])

// For a point on articulated pieces Apos snaps after each joint and
// Arot adds its stored yaw. Resolving a single matrix back to Euler
// angles loses the low three bits and mixes in tilt from other joints.
export function attachment(pose,range,point,control){
 const chain=[]
 const center=range.node.size.map(n=>n>>1)
 let absolute=point||center,pivot=range.node.pivot||center
 const rotate=(angles,p)=>{
  if(!angles?.some(Boolean))return
  const m=rotationWords(angles)
  chain.push(angles)
  absolute=sum(p,rotatePoint(m,sub(absolute,p)))
  pivot=sum(p,rotatePoint(m,sub(pivot,p)))
 }
 const move=p=>{
  absolute=sum(absolute,p)
  pivot=sum(pivot,p)
 }
 const finish=()=>{
  const yaw=chain.reduce((angle,rot)=>angle+rot[1],0)<<16>>16
  return {absolute,pivot,angles:orientation(chain),yaw:yaw*step}
 }
 const {path}=range
 // ApplyBlast has detached the WLD subtree from its vehicle. Its
 // own articulated children now inherit the borrowed spinning parent.
 if(pose.debris){
  const {child,parent}=pose.debris.frame
  const bodies=parent?[parent,child]:[child]
  let body=child
  for(const i of path){
   body=(body.children||body.node?.children)[i]
   bodies.push(body)
  }
  for(const part of bodies.reverse()){
   rotate(part.rot,part.pivot||part.size.map(n=>n>>1))
   move(part.pos)
  }
  return finish()
 }
 for(let i=path.length;i>=0;i--){
  const current=i===path.length?range:pose.ranges.find(r=>pathIs(r.path,path.slice(0,i)))
  const node=current?.node
  if(!node)continue
  // Some camera mounts are themselves animated by an object script.
  // For example the tower in world 005 sweeps its head through 90°.
  // Apos and Orient both see that part's current rotation and pivot.
  const body=i&&pose.parts&&pose.displayBodies?.get(node.id)
  const moving=body&&body===pose.parts.get(node.templateId??node.id)
  rotate(moving?body.rot.map(word):node.rot,moving?body.pivot:node.pivot||node.size.map(n=>n>>1))
  if(i)move(moving?body.pos:node.pos)
 }
 if(control?.action==='hinge'&&control.joint?.path.every((n,i)=>path[i]===n)&&control.angle){
  rotate(jointWords(control),control.pivot.toArray().map(v=>Math.round(v*unit)))
 }
 const start=positions(pose.b.pos)
 move(start)
 for(let i=(pose.joints?.length||0)-1;i>=0;i--){
  const joint=pose.joints[i]
  const p=positions(sum(joint.pose.b.pos,joint.c.pivot.toArray()))
  rotate(jointWords(joint.c),p)
 }
 const carrier=pose.actor?.runtime
 if(carrier){
  const part=carrier.actor.group.find(e=>e.b===pose.b)
  let body=part?.body
  if(body){
   // The pose root has already contributed its own rotation.
   move(sub(body.pos,start))
   body=carrier.body(body.parent)
   while(body.id){
    rotate(body.rot.map(word),body.pivot)
    move(body.pos)
    body=carrier.body(body.parent)
   }
  }
 }
 return finish()
}
