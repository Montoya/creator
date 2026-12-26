import {lib,origin} from './data.js'
import {preparePart} from './parts.js'
import {geometryFor,lineGeometry} from './geometry.js'
import {releaseDetail} from './detail.js'

// Build stores a quarter turn on the mesh so large selections can turn
// instantly. In Play the walking, wheel, rider and hinge scripts address
// individual local axes. Give them the same hierarchy a native save uses.
export class PlayParts {
 constructor(view){
  this.view=view
  this.variants=new Map()
  this.originals=new Map()
 }
 orient(b){
  if(!b.rot)return b
  const mesh=this.view.items.get(b.id)
  const {covered}=mesh.geometry.userData
  const variant=JSON.stringify([b.key,b.rot,b.color,b.priorColours,b.decals,b.sides,b.changes,covered&&[...covered]])
  if(!this.variants.has(variant)){
   const key='play/'+b.id
   const root=preparePart(b,origin,covered)
   lib.roots.set(key,root)
   const geo=geometryFor({key,rot:0},{covered,prepared:true})
   if(geo.userData.lines.length)geo.userData.edgeGeo=lineGeometry(geo)
   this.variants.set(variant,{key,geo})
  }
  const {key,geo}=this.variants.get(variant)
  this.originals.set(b.id,{b,mesh,geo:mesh.geometry,position:mesh.position.clone(),rotation:mesh.rotation.clone()})
  const item={id:b.id,key,pos:b.pos,rot:0,cadLinks:b.cadLinks}
  releaseDetail(mesh)
  mesh.userData.brick=item
  mesh.position.set(...item.pos)
  mesh.rotation.set(0,0,0)
  mesh.geometry=geo
  if(mesh.children[0]?.isLineSegments)mesh.children[0].geometry=geo.userData.edgeGeo
  mesh.updateMatrix()
  return item
 }
 restore(){
  for(const {b,mesh,geo,position,rotation} of this.originals.values()){
   releaseDetail(mesh)
   mesh.userData.brick=b
   mesh.geometry=geo
   if(mesh.children[0]?.isLineSegments)mesh.children[0].geometry=geo.userData.edgeGeo
   mesh.position.copy(position)
   mesh.rotation.copy(rotation)
   mesh.updateMatrix()
  }
  for(const {key,geo} of this.variants.values()){
   lib.roots.delete(key)
   geo.userData.edgeGeo?.dispose()
   geo.dispose()
  }
  this.originals.clear()
  this.variants.clear()
 }
}
