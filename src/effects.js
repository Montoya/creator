import {lineGeometry} from './geometry.js'
import {updateFacing} from './facing.js'
import * as T from 'three'
import {lib,scale} from './data.js'
import {properties} from './figures.js'
const vec=new T.Vector3()
const linear=new T.Matrix3(),sourceAxes=new T.Matrix3(),axes=new T.Matrix3()
const axis=[new T.Vector3(1,0,0),new T.Vector3(0,1,0),new T.Vector3(0,0,1)]
const name=node=>lib.meshes[node.shape]?.name||''
const inside=(child,parent)=>parent.every((n,i)=>child[i]===n)
const midpoint=range=>new T.Vector3(...(range.node.pivot||scale(range.node.size,.5))).applyMatrix4(range.matrix).multiplyScalar(1/80)
// Animate only the ranges belonging to an active joint. The static vertex
// data remains shared between duplicate items and between Build and Play.
export class Pose {
 constructor(b,mesh){
  this.b=b;this.mesh=mesh
  this.source=mesh.geometry
  this.orig=this.source.attributes.position
  this.ranges=this.source.userData.ranges
  this.controls=[]
  for(const range of this.ranges){
   if(range.from===range.to)continue
   const {node,path}=range
   const mechanism=lib.mechanisms[node.record]
   if(mechanism){
    const [kind,program]=mechanism
    const parentPath=path.slice(0,-1)
    const target=kind==='beacon'?this.ranges.find(r=>r.path.length===parentPath.length&&inside(r.path,parentPath)):range
    this.controls.push({action:'mechanism',kind,program,range,target})
    continue
   }
   // Traffic signals carry the lamp dialogue on the frame, but only
   // the inner beacon script drives their switch and colour sequence.
   if(node.kind==='lamp'&&node.children?.some(child=>lib.mechanisms[child.record]?.[0]==='beacon'))continue
   const title=name(node)
   const props=path.length?node.props:properties(b)
   let action=node.kind
   if(title==='Liquid')action='drink'
   else if(title.includes('Pizza 1 '))action='eat'
   else if(title.includes('420700 Top')&&!title.includes('D1'))action='extend'
   if(!['hinge','lamp','sound','destructa','drink','eat','extend','drag','unused'].includes(action)&&!node.kind?.startsWith('minifig'))continue
   if(action==='unused'&&!props?.['ROTATION RATE'])continue
   if(action==='extend'&&this.controls.some(c=>c.action==='extend'))continue
   const child=(index)=>this.ranges.find(r=>r.path.length===path.length+1&&inside(r.path,path)&&r.path.at(-1)===index)
   const joint=action==='hinge'?(child(0)?.node.children?.[0]?.flags?.[0]&1024?child(1):child(0)):action==='unused'?child(1):range
   const pivot=midpoint(joint||range)
   this.controls.push({range,action,child,props,pivot,joint:joint||range,value:0,angle:props?.LastRot||0,active:props?.ON??props?.ROTATE??true})
  }
 }
 // Preserve the integer pose used by the native viewer alongside the
 // vertex buffers needed for high-resolution WebGL and picking.
 displayBody(range){
  const {node}=range
  const body={node,range,pos:node.pos.slice(),size:node.size.slice(),pivot:node.pivot||node.size.map(v=>v>>1),rot:(node.rot||[0,0,0]).map(v=>v*360/65536)}
  ;(this.displayBodies??=new Map()).set(node.id,body)
  return body
 }
 own(){
  if(this.geometry)return
  const g=this.geometry=new T.BufferGeometry()
  const dynamic=new Set(['position','shade','facing','shapeX','shapeY','shapeZ'])
  if(this.ranges.some(r=>r.frames))dynamic.add('pointWord')
  for(const [key,attribute] of Object.entries(this.source.attributes))g.setAttribute(key,dynamic.has(key)?attribute.clone().setUsage(T.DynamicDrawUsage):attribute)
  g.setIndex(this.source.index)
  g.groups=this.source.groups.slice()
  g.userData=this.source.userData
  g.boundingBox=this.source.boundingBox.clone();g.boundingSphere=this.source.boundingSphere.clone()
  this.mesh.geometry=g
  this.mesh.userData.animatedBases=[]
  this.mesh.userData.shapeFrames=[]
  if(this.source.userData.edgeGeo){
   const edge=this.mesh.children[0]
   edge.geometry=this.edges=lineGeometry(g)
   edge.frustumCulled=false
  }
  this.mesh.frustumCulled=false
  this.position=g.attributes.position
  this.shade=g.attributes.shade
 }
 frame(range,index){
  const vertices=range.frames?.[index-1]
  if(!vertices)return
  this.own()
  this.position.array.set(vertices,range.from*3)
  this.mesh.userData.shapeFrames[range.firstBasis]=lib.meshes[range.node.shape].frames[index-1]
  const word=this.geometry.attributes.pointWord
  word.array.set(range.frameWords[index-1],range.from*3)
  word.needsUpdate=true
  this.moved=true
 }
 // Keep the three original shape axes with each articulated range.
 // The translation is recovered from the current vertex positions.
 orient(range,matrix){
  const {bases}=this.source.userData
  const {shapeX,shapeY,shapeZ}=this.geometry.attributes
  linear.setFromMatrix4(matrix)
  for(let j=range.firstBasis;j<range.lastBasis;j++){
   const group=bases[j]
   this.mesh.userData.animatedBases[j]=true
   axes.multiplyMatrices(linear,sourceAxes.fromArray(group.axes))
   const a=axes.elements
   for(let i=group.from;i<group.to;i++){
    shapeX.setXYZ(i,a[0],a[1],a[2])
    shapeY.setXYZ(i,a[3],a[4],a[5])
    shapeZ.setXYZ(i,a[6],a[7],a[8])
   }
  }
  shapeX.needsUpdate=shapeY.needsUpdate=shapeZ.needsUpdate=true
 }
 mask(range,on){
  this.own()
  for(let i=range.from;i<range.to;i++)this.shade.array[i*4+2]=on?255:0
  this.shade.needsUpdate=true
 }
 visible(range,on){
  this.own()
  this.mask(range,!on)
  for(let i=range.from;i<range.to;i++){
   if(on)vec.fromBufferAttribute(this.orig,i)
   else vec.set(0,0,0)
   this.position.setXYZ(i,vec.x,vec.y,vec.z)
  }
  this.moved=true
 }
 transform(range,matrix){
  this.own()
  this.orient(range,matrix)
  for(let i=range.from;i<range.to;i++){
   vec.fromBufferAttribute(this.orig,i).multiplyScalar(80).applyMatrix4(matrix).multiplyScalar(1/80)
   this.position.setXYZ(i,vec.x,vec.y,vec.z)
  }
  this.moved=true
 }
 lift(range,dy,ratio){
  this.own()
  // Preserve the integer SCL fields for the projection and pick paths.
  const lifts=this.mesh.userData.lifts??=[]
  lifts[range.firstBasis]=[dy,Math.round(range.node.size[1]*ratio)]
  const world=range.matrix.clone()
  const inverse=world.clone().invert()
  this.orient(range,world.clone().scale(new T.Vector3(1,ratio,1)).multiply(inverse))
  for(let i=range.from;i<range.to;i++){
   vec.fromBufferAttribute(this.orig,i).multiplyScalar(80).applyMatrix4(inverse)
   vec.y=vec.y*ratio+dy
   vec.applyMatrix4(world).multiplyScalar(1/80)
   this.position.setXYZ(i,vec.x,vec.y,vec.z)
  }
  this.moved=true
 }
 resizeY(range,amount){
  this.own()
  this.orient(range,new T.Matrix4().makeScale(1,amount,1))
  const y0=range.matrix.elements[13]/80
  for(let i=range.from;i<range.to;i++){
   vec.fromBufferAttribute(this.orig,i)
   this.position.setXYZ(i,vec.x,y0+(vec.y-y0)*amount,vec.z)
  }
  this.moved=true
 }
 setColour(range,index){
  this.own()
  if(this.geometry.groups.length===1&&lib.blendIndex?.includes(index)){
   this.geometry.addGroup(0,Infinity,1)
   this.geometry.addGroup(0,Infinity,2)
  }
  for(let i=range.from;i<range.to;i++)this.shade.array[i*4]=index
  this.shade.needsUpdate=true
 }
 rotate(range,angle,idx,pivot){
  if(!range)return
  this.own()
  const q=new T.Quaternion().setFromAxisAngle(axis[idx]||axis[1],angle)
  this.orient(range,new T.Matrix4().makeRotationFromQuaternion(q))
  for(let i=range.from;i<range.to;i++){
   vec.fromBufferAttribute(this.orig,i).sub(pivot).applyQuaternion(q).add(pivot)
   this.position.setXYZ(i,vec.x,vec.y,vec.z)
  }
  this.moved=true
 }
 shift(range,amount){
  this.own()
  for(let i=range.firstBasis;i<range.lastBasis;i++)this.mesh.userData.animatedBases[i]=true
  for(let i=range.from;i<range.to;i++){
   vec.fromBufferAttribute(this.orig,i).add(amount)
   this.position.setXYZ(i,vec.x,vec.y,vec.z)
  }
  this.moved=true
 }

 flush(){
  if(!this.moved)return
  this.position.needsUpdate=true;this.moved=false
  updateFacing(this.geometry)
  // Mesh.raycast and the stud visibility test both consult these before
  // inspecting the vertices. A trailer can leave its initial box entirely.
  this.geometry.computeBoundingBox()
  this.geometry.boundingBox.getBoundingSphere(this.geometry.boundingSphere)
 }
 dispose(){
  for(const c of this.controls)c.runtime?.stop()
  this.mesh.geometry=this.source
  if(this.edges){
   const edge=this.mesh.children[0]
   edge.geometry=this.source.userData.edgeGeo
   edge.frustumCulled=true
   for(const key of Object.keys(this.edges.attributes))this.edges.deleteAttribute(key)
   this.edges.dispose()
  }
  this.mesh.visible=true
  delete this.mesh.userData.debris;delete this.mesh.userData.flight;delete this.mesh.userData.joint
  delete this.mesh.userData.sections
  delete this.mesh.userData.lifts
  delete this.mesh.userData.animatedBases
  delete this.mesh.userData.shapeFrames
  if(this.geometry){
   for(const key of Object.keys(this.geometry.attributes))if(this.geometry.attributes[key]===this.source.attributes[key])this.geometry.deleteAttribute(key)
   this.geometry.setIndex(null)
   this.geometry.dispose()
  }
 }
}
export function clickedControl(pose,info){
 if(!pose||pose.debris)return
 const controls=pose.controls
 const found=controls.filter(c=>!['dish','horn','siren','barrier','pennant'].includes(c.kind)&&inside(info?.path||[],(c.target||c.range).path))
 if(found.length)return found.at(-1)
 return controls.find(c=>['eat','drink','extend','drag'].includes(c.action))
}
