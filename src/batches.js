// Draw identical bricks with one instance buffer per mesh and distance
// level. Keep the ordinary meshes intact for picking, editing and physics.
import {Frustum,Matrix4,InstancedMesh,Group,Sphere,DynamicDrawUsage,ShaderMaterial,InstancedBufferAttribute,Vector4} from 'three'

const projection=new Matrix4()
const world=new Matrix4()
const modelView=new Matrix4()
const frustum=new Frustum()
const sphere=new Sphere()
const center=new Vector4()
const minimum=8

// Colour variants of a single brick can share a draw if every face uses
// the same colour shift and every decal moves by the same number of tiles.
// Compare the actual buffers, including alternate detail levels, once.
const samples=new WeakMap()
const variants=new WeakMap()
const equal=(a,b)=>a.length===b.length&&a.every((v,i)=>v===b[i])
function offsets(a,b){
 const x=a.attributes,y=b.attributes
 if(!equal(x.facing.array,y.facing.array))return
 if(!equal(x.position.array,y.position.array)||!equal(x.uv.array,y.uv.array)||!equal(a.index.array,b.index.array))return
 const shade=x.shade.array,tiles=x.tile.array
 let shift=0,steps
 // Undrawn faces with index zero may define the plane of a later
 // visible face. Zero stays zero for every colour variant.
 for(let i=0;i<shade.length;i+=4)if(shade[i]){
  shift=y.shade.array[i]-shade[i]
  break
 }
 for(let i=0;i<shade.length;i+=4){
  if(Boolean(shade[i])!==Boolean(y.shade.array[i]))return
  if(shade[i]&&y.shade.array[i]-shade[i]!==shift)return
  if(y.shade.array[i+1]!==shade[i+1]||y.shade.array[i+2]!==shade[i+2])return
  const w=tiles[i+2],h=tiles[i+3]
  if(y.tile.array[i+2]!==w||y.tile.array[i+3]!==h)return
  if(!w)continue
  const dx=y.tile.array[i]-tiles[i],dy=y.tile.array[i+1]-tiles[i+1]
  if(dx%w||dy%h||2048%w)return
  const distance=dx/w+dy/h*(2048/w)
  if(steps!=null&&steps!==distance)return
  steps=distance
 }
 return {id:a.id,shift,steps:steps||0}
}
function variant(source,b){
 let value=variants.get(source)
 if(value)return value
 if(!b.changes&&b.key.startsWith('bricks/')&&source.attributes.position.count){
  const node=source.userData.ranges[0].node
  const byTurn=samples.get(node)||[]
  // Transparent paint suppresses opaque decals. Retain an independent
  // example for that layout, even if an opaque brick was loaded first.
  const slot=b.rot+(b.color>=15?4:0)
  const ref=byTurn[slot]
  if(ref)value=offsets(ref,source)
  else{
   byTurn[slot]=source
   samples.set(node,byTurn)
   source.addEventListener('dispose',()=>{byTurn[slot]=null})
  }
 }
 value??={id:source.id,shift:0,steps:0}
 variants.set(source,value)
 return value
}

export class BrickBatches{
 constructor(view){
  this.view=view
  this.group=new Group()
  this.group.scale.z=-1
  view.scene.add(this.group)
  const {uniforms,side,vertexShader,fragmentShader}=view.material[0]
  this.material=new ShaderMaterial({uniforms,side,vertexShader,fragmentShader,defines:{VIEW_INSTANCES:1}})
  this.batches=new Map()
  this.enabled=true
 }
 release(batch){
  if(batch.mesh){
   this.group.remove(batch.mesh)
   batch.mesh.dispose()
   batch.mesh=null
  }
 }
 clear(){
  for(const batch of this.batches.values())this.release(batch)
  this.batches.clear()
 }
 draw(camera){
  const {items,renderer,scene,material}=this.view
  if(!this.enabled||items.size<48){
   if(this.batches.size)this.clear()
   return renderer.render(scene,camera)
  }
  for(const mesh of items.values()){
   // Animated poses and articulated assemblies can have private position
   // and colour buffers. Groups with lines have a separate draw order.
   if(!mesh.visible||!mesh.frustumCulled||mesh.children.length||mesh.material!==material)continue
   // Translucent layers need the per-object back-to-front order of
   // Three's transparent list, including between different colours.
   if(mesh.geometry.groups.length>1)continue
   const detail=mesh.userData.detail
   let source=mesh.geometry,level=0
   if(detail&&source===detail.proxy){
    if(detail.selected.length!==1)continue
    source=detail.source
    level=detail.selected[0]
   }
   const dye=variant(source,mesh.userData.brick)
   mesh.userData.dye=dye
   const key=dye.id*65536+level
   let batch=this.batches.get(key)
   if(!batch)this.batches.set(key,batch={parts:[]})
   batch.parts.push(mesh)
  }
  projection.multiplyMatrices(camera.projectionMatrix,camera.matrixWorldInverse)
  frustum.setFromProjectionMatrix(projection)
  try{
   for(const [key,batch] of this.batches){
    const {parts}=batch
    if(parts.length<minimum){
     if(!parts.length){this.release(batch);this.batches.delete(key)}
     continue
    }
    const geometry=parts[0].geometry
    if(!batch.mesh||parts.length>batch.mesh.instanceMatrix.count){
     this.release(batch)
     const capacity=2**Math.ceil(Math.log2(parts.length))
     const instanced=batch.mesh=new InstancedMesh(geometry,this.material,capacity)
     instanced.instanceMatrix.setUsage(DynamicDrawUsage)
     instanced.instanceColor=new InstancedBufferAttribute(new Float32Array(capacity*3),3).setUsage(DynamicDrawUsage)
     instanced.frustumCulled=false
     this.group.add(instanced)
    }
    const instanced=batch.mesh
    // A particular brick may be removed or move to a different level
    // between frames. The new first part supplies this frame's index.
    instanced.geometry=geometry
    instanced.count=0
    const base=parts[0].userData.dye
    for(const mesh of parts){
     mesh.visible=false
     if(!mesh.userData.detail)mesh.updateMatrix()
     world.multiplyMatrices(mesh.parent.matrixWorld,mesh.matrix)
     sphere.copy(geometry.boundingSphere).applyMatrix4(world)
     mesh.userData.z=frustum.intersectsSphere(sphere)?center.copy(sphere.center).applyMatrix4(projection).z:Infinity
    }
    // WebGLRenderLists uses projected Z then object id. Its ordering
    // resolves depth ties where two neighbouring faces share a seam.
    parts.sort((a,b)=>a.userData.z-b.userData.z||a.id-b.id)
    for(const mesh of parts){
     if(mesh.userData.z===Infinity)break
     const dye=mesh.userData.dye
     instanced.instanceColor.setXYZ(instanced.count,dye.shift-base.shift,dye.steps-base.steps,0)
     world.multiplyMatrices(mesh.parent.matrixWorld,mesh.matrix)
     // Match the single-brick renderer's double precision CPU product
     // before converting it to a float32 matrix for the GPU.
     modelView.multiplyMatrices(camera.matrixWorldInverse,world)
     instanced.setMatrixAt(instanced.count++,modelView)
    }
    instanced.visible=instanced.count>0
    if(instanced.visible){
     instanced.instanceMatrix.needsUpdate=true
     instanced.instanceColor.needsUpdate=true
    }
   }
   return renderer.render(scene,camera)
  }finally{
   for(const {parts,mesh}of this.batches.values()){
    if(mesh)mesh.visible=false
    for(const part of parts)part.visible=true
    parts.length=0
   }
  }
 }
}
