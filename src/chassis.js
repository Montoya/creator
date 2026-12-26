// Articulated transport. The native CAD layer groups parts by the 0x40
// chassis section they snap to before the independent SCL controllers run.
import {Matrix4,Vector3} from 'three'
import {lib,walk,scale,sub,sum,unit,origin,dims,center} from './data.js'
import {contact} from './connections.js'
import {graph,selection} from './structure.js'
import {Script,field} from './scl.js'
import {wrapBounds} from './numeric.js'
import {motionMatrix} from './geometry.js'

const yAxis=new Vector3(0,1,0)
const absolute=p=>sum(origin,scale(p,unit).map(Math.round))
const inStuds=m=>{
 const p=m.elements
 p[12]/=unit;p[13]/=unit;p[14]/=unit
 return m
}

// WLD collision volumes are one-indexed. Each instance gets a private
// copy so a mode switch never mutates a template or another vehicle.
export function collisionProgram(n,show){
 const key=n.kind==='terrain'?lib.terrainPrograms?.[n.record]:lib.chassis?.[n.record]
 if(!key||!n.volumes)return
 const volumes=n.volumes.map(v=>v.slice())
 const script=new Script(key,{
  me:n.templateId??n.id,markers:{1:1},
  cysize:(_,i)=>field(volumes[i-1],1,99),cyoff:(_,i)=>field(volumes[i-1],4,99),
  icysize:(_,i)=>n.volumes[i-1][1],icyoff:(_,i)=>n.volumes[i-1][4],
  invis:id=>show(id,false),vis:id=>show(id,true)
 })
 script.run()
 return {volumes,script}
}

export function prepareChassis(pose){
 if(!pose.ranges.some(r=>r.node.flags?.[0]&64))return
 const parts=new Map()
 for(const r of pose.ranges)parts.set(r.node.templateId??r.node.id,r)
 const show=(id,on)=>{
  const range=parts.get(id)
  if(range&&range.to>range.from)pose.mask(range,!on)
 }
 for(const {node:n}of pose.ranges){
  if(!(n.flags?.[0]&64))continue
  const state=collisionProgram(n,show)
  if(state)(pose.collisionRecords??=new Map()).set(n,state.volumes)
 }
}

// 1000A200 temporarily detaches one chassis plate at a time and
// selects its connected component. 10009C60 then adopts each piece at
// the front of that section. Keep Build order when following contacts.
function attach(group,base,sections){
 const rest=group.filter(e=>e!==base).sort((a,b)=>a.order-b.order)
 const entries=new Map(rest.map(e=>[e.b,e]))
 const items=[...entries.keys()]
 const net=graph(items),matched=new Map()
 for(const section of sections){
  const above=new Set(),below=new Set()
  for(const b of items){
   if(contact(base.b,b,pin=>section.members.has(pin)))above.add(b)
   if(contact(b,base.b,(_,socket)=>section.members.has(socket)))below.add(b)
  }
  net.set(base.b,{above,below})
  for(const b of selection(base.b,items,'group',null,net)){
   if(b!==base.b&&!matched.has(entries.get(b)))matched.set(entries.get(b),section)
  }
 }
 for(const entry of rest)if(!matched.has(entry))matched.set(entry,null)
 return matched
}

// The bicycle, motorbike and trikes have a single fixed chassis plate.
// AttachChassisLoads (1000A200) prepends its load under the plate's
// parent. Local coordinates are measured from the original vehicle,
// even when the load projects beyond that vehicle's bounding box.
export function attachRider(vehicle){
 const {actor,driver:root}=vehicle
 const base=actor.group.find(e=>e.b===actor.item)
 const plate=[...vehicle.bodies.values()].find(b=>b.pose===root.pose&&(b.flags&0x68)===64)
 if(!base||!plate)return
 const section=vehicle.body(plate.parent)
 const rest=actor.group.filter(e=>e!==base)
 const rank=entry=>actor.loadOrder.get(entry.b)??actor.group.length
 if(actor.loadOrder)rest.sort((a,b)=>rank(a)-rank(b))
 const start=sum(absolute(base.b.pos),section.pos)
 for(const {b,body}of rest){
  body.parent=section.id
  body.pos=sub(absolute(b.pos),start)
  body.initialPos=body.pos.slice()
  section.children.unshift(body.id)
 }
 return {vehicle,root,base,sections:[section],body:vehicle.body.bind(vehicle)}
}

// Build the same object hierarchy the script traverses, using private
// handles for cloned sections and driver figures. Positions are integral
// Superscape units. A quarter turn from Build is baked into each section.
export class Chassis{
 constructor(vehicle,base){
  const {actor}=vehicle
  const {b,body:root}=base
  this.vehicle=vehicle
  this.name=lib.chassis[root.node.record]
  this.base=base
  this.handles=new Map()
  this.root=root
  this.body=vehicle.body.bind(vehicle)
  root.parent=0
  root.size=scale(dims(b),unit).map(Math.round)
  root.pos=absolute(b.pos)
  root.pivot=scale(root.size,.5)
  root.initialSize=root.size.slice()
  vehicle.flags[root.id]|=8
  for(const body of vehicle.bodies.values())if(body.pose===root.pose){
   this.handles.set(body.node.templateId??body.node.id,body.id)
  }
  const sections=this.sections=root.children.map(id=>this.body(id))
  for(const s of sections){
   s.original=sum(s.pos,root.pos)
   s.motion=new Matrix4()
   s.members=new Set(walk(s.node))
   s.rest=scale(sub(s.original,origin),1/unit)
  }
  const links=attach(actor.group,base,sections)
  for(const [entry,assigned]of links){
   const p=absolute(center(entry.b))
   const distance=s=>Math.hypot(...sub(p,sum(s.original,s.pivot)))
   const s=assigned||sections.reduce((a,b)=>distance(a)<distance(b)?a:b)
   entry.section=s
   s.children.unshift(entry.body.id)
   entry.body.parent=s.id
   entry.body.pos=sub(absolute(entry.b.pos),s.original)
   if(entry.b===actor.item)this.lead=s
  }
  base.mesh.updateMatrix()
  base.mesh.userData.sections=sections
  this.initial=base.mesh.matrix.clone()
  this.inverse=this.initial.clone().invert()
  this.props=vehicle.objects[root.id]
  this.update()
 }
 inside(id,parent){
  while(id&&id!==parent)id=this.body(id).parent
  return +(id===parent)
 }
 // sub_10018170 wraps the parent around the rotated section bounding
 // boxes and keeps every child at its existing absolute position.
 wrap(){
  wrapBounds(this.root,this.sections,s=>s.rot.map(v=>Math.round(v*65536/360)),this.root.node.pivot)
 }
 update(){
  const {root}=this
  for(const s of this.sections){
   const p=scale(sub(sum(sum(root.pos,s.pos),s.pivot),origin),1/unit)
   const pivot=scale(s.pivot,1/unit)
   motionMatrix(s.motion,s.rot,sum(s.rest,pivot),p)
  }
 }
 apply(){
  const {actor,animated}=this.vehicle
  this.update()
  for(const s of this.sections){
   const m=s.local??=new Matrix4()
   m.multiplyMatrices(this.inverse,s.motion).multiply(this.initial)
   ;(s.meshMotion??=new Matrix4()).copy(m)
   const p=m.elements
   p[12]*=unit;p[13]*=unit;p[14]*=unit
   s.pose.transform(s.range,m)
  }
  for(const entry of actor.group){
   if(!entry.section)continue
   const {mesh,base,rot,section}=entry
   mesh.position.set(...base).applyMatrix4(section.motion)
   mesh.quaternion.setFromAxisAngle(yAxis,rot).premultiply(this.vehicle.rotation(section.rot))
   mesh.updateMatrixWorld()
  }
  for(const body of animated){
   if(body.pose!==this.root.pose)continue
   body.section??=this.sections.find(s=>s.members.has(body.node))
   body.previous=null
  }
  actor.yaw=actor.initialYaw+this.lead.rot[1]*Math.PI/180
  actor.attitude=this.vehicle.rotation(this.lead.rot)
 }
}
