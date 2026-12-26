// SS3DLEGO 40ffe0 chooses one object from the WLD distance chain. The
// near and far thresholds intentionally differ. Between them the previous
// visibility bit (0x0200) wins, even after a one-unit camera movement.
import {BufferAttribute,BufferGeometry,DynamicDrawUsage,Vector3} from 'three'
import {unit,lib,origin} from './data.js'
import {rotationWords} from './numeric.js'

const point=new Vector3()
export function detailDistance(distance,detail,scale=lib.viewScale){
 while(scale<16384){distance>>=1;scale*=2}
 while(detail>0){distance=Math.trunc(distance*4/5);detail--}
 while(detail<0){distance=distance*5>>2;detail++}
 return distance
}

export function chooseLevel(levels,distance,previous){
 let index=0
 for(const {near,far,hidden} of levels){
  const active=previous<0?!hidden:index===previous
  if(distance<near||(distance<far&&active))break
  index++
 }
 return index
}

function replacement(geo){
 const proxy=new BufferGeometry()
 for(const [key,attr]of Object.entries(geo.attributes))proxy.setAttribute(key,attr)
 const {distanceParts}=geo.userData
 let capacity=geo.index.count
 for(const {el,levels} of distanceParts){
  const normal=el.last-el.first
  capacity+=Math.max(normal,...levels.map(level=>level.triangles.length))-normal
 }
 const Type=geo.attributes.position.count>65535?Uint32Array:Uint16Array
 proxy.setIndex(new BufferAttribute(new Type(capacity),1).setUsage(DynamicDrawUsage))
 proxy.boundingSphere=geo.boundingSphere
 proxy.boundingBox=geo.boundingBox
 proxy.userData=geo.userData
 proxy.groups=geo.groups
 return proxy
}

function assemble(state){
 const {source,selected}=state
 const proxy=state.proxy??=replacement(source)
 let count=0,lines=false
 const out=proxy.index.array
 const {elements,distanceParts}=source.userData
 for(const el of elements){
  const level=selected[el.detail]
  if(level){
   const faces=distanceParts[el.detail].levels[level-1].triangles
   out.set(faces,count)
   count+=faces.length
  }else{
   out.set(source.index.array.subarray(el.first,el.last),count)
   count+=el.last-el.first
   if(el.line)lines=true
  }
 }
 proxy.setDrawRange(0,count)
 proxy.index.needsUpdate=true
 state.lines=lines
}

export function releaseDetail(mesh){
 const proxy=mesh.userData.detail?.proxy
 // Only the triangle list belongs to this instance. The cache or the
 // animated pose owns the vertex data and the GPU buffers for it.
 if(proxy){
  for(const key of Object.keys(proxy.attributes))proxy.deleteAttribute(key)
  proxy.dispose()
 }
 delete mesh.userData.detail
}

// A turn or a paint change replaces the web geometry. SaveStruct
// and the instruction viewer temporarily hide other WLD objects.
// Keep the per-instance distance choices without retaining graphics
// buffers for the hidden parts.
export function detachDetail(mesh){
 const state=mesh.userData.detail
 if(!state)return
 const {visited,history,source}=state
 const layout=source.userData.distanceParts.map(p=>[p.el.node.id,p.levels.length])
 releaseDetail(mesh)
 return {key:mesh.userData.brick?.key,layout,visited,history}
}

export function restoreDetail(state,mesh,brick){
 if(!state||state.key!==brick.key)return
 const parts=mesh.geometry.userData.distanceParts
 if(state.layout.length!==parts?.length||!parts.every((p,i)=>
  p.el.node.id===state.layout[i][0]&&p.levels.length===state.layout[i][1]))return
 mesh.userData.detail={source:mesh.geometry,visited:state.visited,history:state.history,selected:new Int16Array(parts.length)}
}

// 40FFE0 uses Apos on the integer centre of the primary WLD shape.
// Each intervening pivot rounds before the next translation, including
// a rotating tower mounted on another joint.
export function detailCentre(path,out){
 const size=path[0].size
 let x=size[0]>>1,y=size[1]>>1,z=size[2]>>1
 for(const r of path){
  const {rot,pos,pivot}=r
  if(rot&&(rot[0]|rot[1]|rot[2])){
   if(r.axesFor!==rot){
    r.axesFor=rot
    r.axes=rotationWords(rot)
   }
   const m=r.axes,a=x-pivot[0],b=y-pivot[1],c=z-pivot[2]
   x=pivot[0]+Math.floor((m[0]*a+m[1]*b+m[2]*c+8192)/16384)
   y=pivot[1]+Math.floor((m[3]*a+m[4]*b+m[5]*c+8192)/16384)
   z=pivot[2]+Math.floor((m[6]*a+m[7]*b+m[8]*c+8192)/16384)
  }
  x+=pos[0];y+=pos[1];z+=pos[2]
 }
 return out.set(x,y,z)
}
export function selectDetail(mesh,camera,detail,channel=0,positionsOnly=false,paths,centres){
 const g=mesh.geometry
 let state=mesh.userData.detail
 if(state&&state.source!==g){
  // A moving pose owns its vertex buffers but keeps the same WLD
  // distance chains. Preserve their visibility through that handoff.
  const keep=state.source.userData===g.userData
  releaseDetail(mesh)
  if(keep){
   state.source=g
   state.proxy=null
   mesh.userData.detail=state
  }else state=null
 }
 const parts=g.userData.distanceParts
 if(!parts?.length)return
 if(!state){
  const visited=new Int16Array(parts.length).fill(-1)
  const flags=mesh.userData.brick?.detailFlags
  if(flags)for(let i=0;i<parts.length;i++){
   const {el,levels}=parts[i]
   if(flags[el.node.id]==null)continue
   let j=0
   while(j<levels.length&&flags[j?levels[j-1].node?.id:el.node.id])j++
   visited[i]=j
  }
  state=mesh.userData.detail={source:g,history:[],selected:new Int16Array(parts.length),visited}
 }
 const last=state.history[channel]??=state.visited.slice()
 const {x,y,z}=camera.position
 const ex=Math.round(x*unit),ey=Math.round(y*unit),ez=Math.round(-z*unit)
 if(!paths&&!centres)mesh.updateMatrix()
 let changed=false,active=false
 for(let i=0;i<parts.length;i++){
  const {center,levels,el}=parts[i]
  const path=paths?.[i]
  if(centres)point.copy(centres[i])
  else if(path){
   detailCentre(path,point)
   point.x-=origin[0];point.y-=origin[1];point.z-=origin[2]
  }else{
   if(paths)mesh.updateMatrix()
   point.copy(center)
   const joint=mesh.userData.joint
   const section=mesh.userData.sections?.[el.path[0]]
   if(joint?.motion&&joint.joint.path.every((v,j)=>el.path[j]===v))point.applyMatrix4(joint.motion)
   if(section?.meshMotion)point.applyMatrix4(section.meshMotion)
   point.applyMatrix4(mesh.matrix).multiplyScalar(unit).round()
  }
  const distance=Math.abs(ex-point.x)+Math.abs(ey-point.y)+Math.abs(ez-point.z)
  const level=chooseLevel(levels,detailDistance(distance,detail),last[i])
  // For projected objects, GRMIX consults the distance chain only
  // after visiting the parent. A rejected parent leaves the previous
  // choice intact until the child can be visited again.
  if(!positionsOnly)last[i]=level
  if(state.selected[i]!==level){
   state.selected[i]=level
   changed=true
  }
  if(level)active=true
 }
 if(!active)return
 if(positionsOnly){if(changed)state.stale=true;return state}
 if(changed||state.stale||!state.proxy){assemble(state);state.stale=false}
 return state
}

// GRMIX 1000A6B0 writes bit 25 of the visibility word on every
// visited distance-chain member. A culled parent skips this update.
// Keep changes per instance, even for copies with shared geometry.
export function captureDetail(items){
 const changes=new Map()
 for(const mesh of items){
  const {brick,detail}=mesh.userData
  if(!brick||!detail?.visited)continue
  const levels=new Map()
  const parts=detail.source.userData.distanceParts
  for(let i=0;i<detail.visited.length;i++){
   const choice=detail.visited[i]
   if(choice<0)continue
   const {el,levels:chain}=parts[i]
   levels.set(el.node.id,choice!==0)
   for(let j=0;j<chain.length;j++){
    const node=chain[j].node
    if(node)levels.set(node.id,choice!==j+1)
   }
  }
  if(levels.size)changes.set(brick.id,levels)
 }
 return changes
}

// SaveWorld writes the current distance bits *before* SavePic visits
// the scene at 98 x 68. A parent outside the restored console can then
// retain the thumbnail's choice through another save. Keep the bits on
// the saved instance, since copies may share the same geometry.
export function rememberDetail(pieces,meshes){
 if(!meshes)return pieces
 const changes=captureDetail(meshes.values())
 if(!changes.size)return pieces
 return pieces.map(b=>{
  const flags=changes.get(b.id)
  return flags?{...b,detailFlags:{...b.detailFlags,...Object.fromEntries(flags)}}:b
 })
}

// A browser download is a snapshot. Leave the live world's distance
// history in place even when the small thumbnail sees new objects.
// Selection previews can replace the mesh, so use the instance ID.
export function previewDetail(meshes,preview){
 const saved=new Map()
 for(const [id,mesh]of meshes){
  const state=mesh.userData.detail
  if(state)saved.set(id,{visited:state.visited.slice(),history:state.history.map(h=>h.slice())})
 }
 try{return preview()}finally{
  for(const [id,mesh]of meshes){
   const state=mesh.userData.detail,previous=saved.get(id)
   if(state&&previous){
    state.visited=previous.visited
    state.history=previous.history
   }else if(state)releaseDetail(mesh)
  }
 }
}

// The renderer and the ray caster can use a reduced index while editing,
// collision and animation keep the complete original object hierarchy.
export function withDetail(items,camera,detail,channel,draw){
 const changed=[]
 try{
  for(const mesh of items){
   if(!mesh.visible)continue
   const state=selectDetail(mesh,camera,detail,channel)
   if(!state)continue
   changed.push(mesh)
   mesh.geometry=state.proxy
   if(mesh.children[0]?.isLineSegments)mesh.children[0].visible=state.lines
  }
  return draw()
 }finally{
  for(const mesh of changed){
   mesh.geometry=mesh.userData.detail.source
   if(mesh.children[0]?.isLineSegments)mesh.children[0].visible=true
  }
 }
}
