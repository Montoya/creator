// Adapt the live articulated Three.js scene to the original viewer's
// object list. Keep unrounded grid translations and the original SHP
// polygon topology. Sibling order is specific to each camera.
import {lib,origin,unit} from './data.js'
import {playDisplay} from './play-display.js'
import {childEye,localBox} from './display-bounds.js'
import {selectDetail} from './detail.js'
import {identity,objectFrame,cameraFrame,transform} from './driver.js'
import {paintFloor} from './floor.js'
import {applyShadows} from './cad-shadow.js'
import {solidFace} from './scanlines.js'
import {Surface} from './surface.js'
import {sortDisplay,DEPTH,GLASS} from './draw-order.js'
import {model,currentDisplay,assemblyAt} from './display-tree.js'
import {springControl} from './geometry.js'

const zero=[0,0,0],one=identity()
const f=Math.fround
// Play keeps the same display bindings while vehicles, shadows, and
// detail levels change. Cache projected corners separately for each
// binding and basis. Screen order and the depth test still run every tick.
function projectReusable(projector,ctx,e,r,frame,size,attribute){
 const {surface,sceneNumber}=projector
 const frames=ctx.projections??=[]
 const slot=frames[r.basis]??={commands:[],size:[0,0,0],frame:new Float32Array(16)}
 // Shared detail models may appear more than once in a single view.
 // Don't let a later copy overwrite a command that is waiting to draw.
 if(slot.scene===sceneNumber){
  surface.project(e,r.model,frame,size,attribute.array)
  return
 }
 slot.scene=sceneNumber
 if(slot.model===r.model&&slot.stamp===projector.viewStamp&&
    slot.attribute===attribute&&slot.version===attribute.version&&
    slot.size[0]===size[0]&&slot.size[1]===size[1]&&slot.size[2]===size[2]&&sameFrame(slot.frame,frame)){
  e.from=surface.count
  e.glass=slot.glass
  e.mask=slot.mask
  for(let j=0;j<slot.count;j++){
   const command=slot.commands[j]
   command.shadows=null
   command.dark=false
   surface.commands[surface.count++]=command
  }
  e.to=surface.count
  return
 }
 surface.project(e,r.model,frame,size,attribute.array,undefined,slot.commands)
 slot.model=r.model
 slot.stamp=projector.viewStamp
 slot.attribute=attribute
 slot.version=attribute.version
 slot.frame.set(frame)
 slot.size[0]=size[0];slot.size[1]=size[1];slot.size[2]=size[2]
 slot.glass=e.glass
 slot.mask=e.mask
 slot.count=e.to-e.from
}
function sameFrame(a,b){
 for(let j=0;j<16;j++)if(a[j]!==b[j])return false
 return true
}

// Compute camera-relative positions before composing the axes, keeping
// the small local offsets of moving parts at the world's 2,000,000 origin.
function rootMatrix(view,x,y,z,matrix,at,out){
 for(let i=0;i<3;i++){
  const a=view[i],b=view[4+i],c=view[8+i]
  out[i]=f(a*matrix[at]+b*matrix[at+1]+c*matrix[at+2])
  out[4+i]=f(a*matrix[at+4]+b*matrix[at+5]+c*matrix[at+6])
  out[8+i]=f(a*matrix[at+8]+b*matrix[at+9]+c*matrix[at+10])
  out[12+i]=f(a*x+c*z+b*y+view[12+i])
 }
 return out
}
function localEye(m,eye){
 const a=m[12],b=m[13],c=m[14]
 for(let k=0;k<3;k++){
  const p=k*4
  eye[k]=Math.round(-a*m[p]-b*m[p+1]-c*m[p+2])
 }
}

function extent(m,size,out){
 for(let i=0;i<3;i++){
  const x=m[i]*size[0],y=m[4+i]*size[1],z=m[8+i]*size[2]
  out[2*i]=Math.round(m[12+i]+Math.min(0,x)+Math.min(0,y)+Math.min(0,z))
  out[2*i+1]=Math.round(m[12+i]+Math.max(0,x)+Math.max(0,y)+Math.max(0,z))
 }
}

function entry(){
 return {bounds:new Int32Array(6),frame:new Float32Array(16),eye:new Int32Array(3),
  children:[],record:null,flags:0,done:false,from:0,to:0,mask:0,glass:false}
}

// The drawing and picking paths share the pose buffers. Recover the
// displaced local origin from its first vertex and three shape axes.
const joint=identity()
function movedFrame(g,r,parent,out){
 const {shapeX,shapeY,shapeZ,pointWord,position}=g.attributes
 const base=g.userData.bases[r.basis]
 const i=base.from*4,p=base.from*3
 const x=pointWord.array[p]*base.size[0]/16384
 const y=pointWord.array[p+1]*base.size[1]/16384
 const z=pointWord.array[p+2]*base.size[2]/16384
 for(let j=0;j<3;j++){
  const a=joint[j]=shapeX.array[i+j]
  const b=joint[4+j]=shapeY.array[i+j]
  const c=joint[8+j]=shapeZ.array[i+j]
  joint[12+j]=position.array[p+j]*unit-x*a-y*b-z*c
 }
 return rootMatrix(parent,joint[12],joint[13],joint[14],joint,0,out)
}

export class Projector{
 constructor(atlas,inks,mode){
  this.surface=new Surface(lib,atlas,inks,mode)
  this.pool=[]
  this.list=[]
  this.eye=new Int32Array(3)
  this.base=new Float32Array(16)
  this.buffer=new Float32Array(16)
  this.model=new Float32Array(16)
  this.sceneNumber=0
  this.groupOrigin=new Float64Array(3)
  this.maxObjects=0
  this.spring=springControl()
 }
 begin(camera,angles,palette,sky,pattern,detailChannel=0,faceBank,facePattern){
  this.detailChannel=detailChannel
  const {consoleWidth:w,consoleHeight:h,screenScale:s}=camera.userData
  this.surface.resize(w,h,s)
  this.surface.mapper.viewport=camera.userData
  this.surface.begin(palette,sky,pattern,faceBank,facePattern)
  this.bindEye(camera,angles)
  this.surface.sun?.aim(this.view)
 }
 bindEye(camera,angles){
  const {x,y,z}=camera.position
  const eye=this.eye
  eye[0]=Math.round(unit*x)+origin[0]
  eye[1]=Math.round(unit*y)+origin[1]
  eye[2]=Math.round(-unit*z)+origin[2]
  const [pitch,yaw,roll]=angles
  this.angles=[0,yaw,0,pitch,0,roll]
  this.springYaw=null
  this.playReuse=false
  this.view=cameraFrame(eye,this.angles)
  this.used=this.list.length=0
  this.pickSpans=null
  this.studs=null
 }

 collect(source,parent,eye,list,top=false,ctx=this,assembly=null,offset=null){
  if(source.binding){
   ctx=source.binding
   if(!ctx.mesh.visible||ctx.mesh.userData.debris)return
   if(ctx.moved){
    ctx.base.set(parent)
    transform(parent,...source.pos,ctx.base,12)
   }
  }
  let r=source
  if(source.detail!=null){
   const level=ctx.selected?.[source.detail]
   const detail=ctx.mesh?.userData.detail
   if(detail){
    if(this.detailChannel!=null)detail.history[this.detailChannel][source.detail]=level??0
    // SaveWorld keeps the last choice made by the primary lens,
    // even for debris that leaves the view before Build returns.
    // The other monitor channels have independent visibility.
    if(this.mainDisplay||this.detailChannel===0)detail.visited[source.detail]=level??0
   }
   if(level){
    r=source.levels[level-1]
    if(!r)return
   }
  }
  if(this.detailOnly&&!r.children.length)return
  const lift=r.model&&ctx.lifts?.[r.basis]
  if(lift||r.range?.spring){
   // Preserve the original integer origin and shape height, then
   // apply the script's local Y rotation around the authored pivot.
   // The same geometry can appear in different monitor views.
   r={...r,box:null}
   if(lift){
    r.pos=r.pos.slice();r.pos[1]+=lift[0]
    r.size=r.size.slice();r.size[1]=lift[1]
   }
   if(r.range?.spring)r.rot=[0,this.springYaw??=this.spring(this.angles[1]),0]
  }
  const {node,size,rot,pos,pivot}=r
  const e=this.pool[this.used]??=entry()
  const {frame,children,bounds}=e
  const g=ctx.geometry
  const moved=r.model&&!lift&&ctx.moved?.[r.basis]&&!ctx.exact?.[r.basis]
  if(moved)movedFrame(g,r,ctx.base,frame)
  else if(assembly&&rot){
   // The assembly translation and pivot share one x87 calculation.
   const position=pos.map((v,i)=>v+offset[i])
   frame.set(assembly)
   objectFrame(assembly,position,rot,pivot,frame)
  }else {
   frame.set(parent)
   objectFrame(parent,pos,rot,pivot,frame)
  }
  const pins=this.studs&&!r.stud&&this.studs.children(r.virtual?r:ctx.mesh,node.id)
  const nested=pins||r.children.length
  // A file wrapper can have nominal extents unrelated to its contents.
  // Nested WLD groups, including those with five zero flag words, do
  // have a clip box. A rejected group preserves its children's detail.
  const wrapper=!node.flags&&!r.stud&&!r.range?.path.length&&nested
  if(!wrapper&&!(node.flags?.[1]&1024)&&!this.inside(frame,size))return
  if(this.detailOnly){
   this.used++
   for(const child of r.children)this.collect(child,frame,eye,list,false,ctx)
   this.used--
   return
  }
  // For an edit with a fixed eye the unchanged faces can still occupy
  // their exact slots in the polygon buffer. Keep visiting the tree,
  // testing distance, sorting and painting, including occluded faces.
  // The stud allocator can give an existing record to another pin.
  const reuse=this.fixedEye&&this.placement&&!r.stud&&e.placement===this.placement&&
    e.projected===this.sceneNumber-1&&e.record===r&&e.mask&&e.from===this.surface.count
  const index=this.used++
  e.record=r
  e.mesh=r.virtual?null:ctx.mesh
  e.instance=ctx.instance
  e.moved=moved
  if(moved){
   e.pose??=new Float32Array(16)
   e.pose.set(joint)
  }
  // A detail level can also be an independently visible sibling.
  // Root instances receive distinct object IDs when added to a world.
  // Unwrapped flying bricks are separate objects too, even when two
  // identical bricks share the same immutable catalogue record.
  e.source=top||r.binding||r.virtual||source.flight?null:node
  e.flags=0
  e.placement=this.placement
  e.projected=this.sceneNumber
  const shades=r.model&&g.attributes.shade.array
  if(reuse){
   this.surface.count=e.to
   if(e.glass)e.flags=GLASS
  }else{
   e.mask=0
   if(r.model&&!shades[r.model.faces[0]?.offset+2]){
    const words=ctx.animations?.[r.basis]
    if(this.playReuse&&ctx!==this&&!words&&!r.stud)projectReusable(this,ctx,e,r,frame,size,g.attributes.shade)
    else this.surface.project(e,r.model,frame,size,shades,words)
    if(e.glass)e.flags=GLASS
   }
  }
  if(!e.mask&&!nested){this.used=index;return e.flags}
  if(top&&this.translated){
   // A prepared Build brick already contains its quarter turns.
   // Only the eye-relative translation remains in the model matrix.
   const box=r.box??=localBox(r)
   for(let j=0;j<3;j++){
    bounds[2*j]=this.model[12+j]+box[2*j]
    bounds[2*j+1]=this.model[12+j]+box[2*j+1]
   }
  }else if(top){
   const m=this.buffer
   m.set(this.model)
   if(rot&&(node.flags?.[1]&128))objectFrame(this.model,pos,rot,pivot,m)
   else transform(m,pos[0],pos[1],pos[2],m,12)
   extent(m,size,bounds)
  }else{
   const box=r.box??=localBox(r)
   for(let j=0;j<3;j++){
    bounds[2*j]=box[2*j]-eye[j]
    bounds[2*j+1]=box[2*j+1]-eye[j]
   }
  }
  children.length=0
  if(nested){
   if(moved||top&&!this.translated)localEye(frame,e.eye)
   else childEye(r,eye,e.eye,top?this.model:null)
   // A transparent face can be clipped away after marking its
   // enclosing assembly. Preserve the flag even on an empty list.
   if(pins)for(const child of pins)e.flags|=this.collect(child,frame,e.eye,children,false,ctx)
   for(let j=0;j<r.children.length;j++)e.flags|=this.collect(r.children[j],frame,e.eye,children,false,ctx)
  }
  if(!e.mask&&!children.length)this.used=index
  else list.push(e)
  return e.flags
 }

 // A conservative plane test in eye space. For a corner intersecting
 // a plane, let the original polygon clipper decide exact coverage.
 inside(m,size){
  const {scale,near,far}=this.surface
  const sx=scale.sx/scale.sz,sy=scale.sy/scale.sz
  const a=size[0]*.5,b=size[1]*.5,c=size[2]*.5
  const z=m[14]+a*m[2]+b*m[6]+c*m[10]
  const rz=Math.abs(a*m[2])+Math.abs(b*m[6])+Math.abs(c*m[10])+1
  if(z+rz<near*16384/scale.sz||z-rz>far*16384/scale.sz)return false
  const x=m[12]+a*m[0]+b*m[4]+c*m[8]
  // Support each frustum plane at an actual corner of the box.
  // Combining the furthest Z with an unrelated X or Y can admit a
  // clipped assembly and change its children's saved detail flags.
  const dx=Math.abs(x)*sx-z
  if(dx>1){
   const k=x<0?-sx:sx
   if(dx>a*Math.abs(k*m[0]-m[2])+b*Math.abs(k*m[4]-m[6])+c*Math.abs(k*m[8]-m[10])+1)return false
  }
  const y=m[13]+a*m[1]+b*m[5]+c*m[9]
  const dy=Math.abs(y)*sy-z
  if(dy<=1)return true
  const k=y<0?-sy:sy
  return dy<=a*Math.abs(k*m[1]-m[2])+b*Math.abs(k*m[5]-m[6])+c*Math.abs(k*m[9]-m[10])+1
 }

 // CAD allows an assembly to be edited one child at a time. While
 // its components retain their common transform, keep the original
 // parent for the viewer's sibling ordering and depth propagation.
 assembly(objects,i,camera,detail,channel){
  const pos=this.groupOrigin
  const group=assemblyAt(objects,i,pos)
  if(!group)return 0
  const {node}=group,parts=node.children
  const index=this.used++
  const e=this.pool[index]??=entry()
  e.record=group
  e.mesh=e.source=null
  e.mask=e.flags=0
  e.children.length=0
  e.frame.set(this.view)
  transform(this.view,...pos,e.frame,12)
  for(let k=0;k<3;k++)e.eye[k]=this.eye[k]-pos[k]
  for(let k=0;k<3;k++){
   e.bounds[2*k]=pos[k]-this.eye[k]
   e.bounds[2*k+1]=e.bounds[2*k]+node.size[k]
  }
  const studs=this.studs?.assemblyChildren(objects[i])
  if(studs)for(const child of studs)e.flags|=this.collect(child,e.frame,e.eye,e.children)
  for(let j=0;j<parts.length;j++)this.add(objects[i+j],camera,detail,channel,e,parts[j].pos)
  if(e.children.length)this.list.push(e)
  else this.used=index
  return parts.length
 }

 add(mesh,camera,detail=0,channel=0,parent=null,offset=null){
  if(!mesh.visible||this.detailOnly&&!mesh.geometry.userData.distanceParts?.length)return
  this.mesh=mesh
  this.geometry=mesh.geometry
  if(!this.geometry.userData.ranges)return
  const roots=model(mesh)
  if(!roots.length)return
  const {brick,animatedBases,shapeFrames}=mesh.userData
  const moving=mesh.userData.flight?.child
  this.moved=moving?.articulated?null:animatedBases
  this.exact=moving?.exact
  this.lifts=mesh.userData.lifts
  this.animations=shapeFrames
  if(mesh.userData.flight){
   // The flying piece is still a WLD object. CAD can adopt it into a
   // spinning parent. Keep both integer translations and rotations
   // through objectFrame, even for a nearly vertical projectile.
   const {child,parent}=mesh.userData.flight
   const part={...roots[0],...child,box:null,flight:true}
   const root=parent?{...parent,children:[part],virtual:true}:part
   if(this.moved){
    this.base.set(this.view)
    if(parent)objectFrame(this.view,parent.pos,parent.rot,parent.pivot,this.base)
    transform(this.base,...child.pos,this.base,12)
   }
   const paths=[]
   const remember=(r,path)=>{
    // Loads left the chassis separately. Their detail slots belong
    // to their own meshes, even when the slots have the same number.
    if(r.binding&&r.binding.mesh!==mesh)return
    const chain=[r,...path]
    if(r.detail!=null)paths[r.detail]=chain
    for(const c of r.children)remember(c,chain)
   }
   if(this.geometry.userData.distanceParts?.length)remember(root,[])
   this.selected=selectDetail(mesh,camera,detail,channel,true,paths)?.selected
   this.instance=0
   this.collect(root,this.view,this.eye,this.list)
   return
  }
  // A loose Build brick has its quarter turns baked into the WLD
  // records. Compose only its integer location with the current eye.
  const placed=this.mainDisplay&&!parent&&mesh.userData.placement
  if(placed){
   this.selected=selectDetail(mesh,camera,detail,channel,true,null,placed.centres)?.selected
   this.instance=0
   this.translated=true
   this.model.set(one)
   const p=placed.position
   for(let j=0;j<3;j++)this.model[12+j]=p[j]-this.eye[j]
   this.base.set(this.view)
   transform(this.view,p[0],p[1],p[2],this.base,12)
   this.placement=this.cacheView?placed:null
   for(let j=0;j<roots.length;j++)this.collect(roots[j],this.base,this.eye,this.list,true)
   this.placement=null
   return
  }
  this.selected=selectDetail(mesh,camera,detail,channel,true)?.selected
  // selectDetail has already updated the matrix for distance chains.
  if(!mesh.isInstancedMesh&&!this.geometry.userData.distanceParts?.length)mesh.updateMatrix()
  const turned=brick?.rot
  const array=mesh.isInstancedMesh?mesh.instanceMatrix.array:mesh.matrix.elements
  const count=mesh.isInstancedMesh?mesh.count:1
  for(let index=0;index<count;index++){
   // Build's quarter-turn is already incorporated in preparePart.
   this.instance=index
   const at=index*16,m=this.model
   this.translated=true
   if(turned)m.set(one)
   else for(let p=0;p<12;p++){
    m[p]=array[at+p]
    if(m[p]!==one[p])this.translated=false
   }
   if(parent){
    for(let p=0;p<3;p++)m[12+p]=offset[p]-parent.eye[p]
    rootMatrix(parent.frame,offset[0],offset[1],offset[2],m,0,this.base)
    // As in collect(), a face can mark a group transparent before the
    // clipper removes it. Only looking at surviving children misses
    // the blue vehicle's roof light at the bottom of the screen.
    for(const r of roots)parent.flags|=this.collect(r,this.base,parent.eye,parent.children,true,this,parent.frame,offset)
    continue
   }
   for(let p=0;p<3;p++){
    const u=turned?brick.pos[p]:array[at+p+12]
    m[12+p]=Math.round(u*unit)+origin[p]-this.eye[p]
   }
   rootMatrix(this.view,m[12]+this.eye[0],m[13]+this.eye[1],m[14]+this.eye[2],m,0,this.base)
   for(let j=0;j<roots.length;j++)this.collect(roots[j],this.base,this.eye,this.list,true)
  }
 }

 playDisplay(scene){
  return playDisplay(scene,model)
 }

 playFrame(display,camera,detail=0,channel=0){
  for(const ctx of display.bindings){
   const {mesh}=ctx
   if(!mesh.visible||mesh.userData.debris)continue
   const {animatedBases,shapeFrames,lifts}=mesh.userData
   ctx.geometry=mesh.geometry
   ctx.moved=ctx.articulated?null:animatedBases
   ctx.animations=shapeFrames
   ctx.lifts=lifts
   ctx.selected=selectDetail(mesh,camera,detail,channel,true,ctx.paths)?.selected
  }
  for(const r of display.roots){
   const mesh=r.binding?.mesh
   if(mesh?.userData.flight?.order>=0)this.add(mesh,camera,detail,channel)
   else this.collect(r,this.view,this.eye,this.list)
  }
 }

 drawLines(lines,depth){
  const {pixels,w,mode}=this.surface
  for(const line of lines)solidFace(pixels,w,line,0xffffff,2,depth,false,mode)
 }

 draw(list=this.list,useDepth=false,paint=true){
  if(list.length>1)sortDisplay(list,useDepth)
  else if(list.length&&useDepth)list[0].flags|=DEPTH
  const surface=this.surface
  for(let i=0;i<list.length;i++){
   const e=list[i]
   const {children,mask}=e
   const z=useDepth||!!(e.flags&DEPTH)
   const depth=z?surface.depth:surface.overlay
   // The CAD wrapper sits outside both face passes of its object.
   const lines=e.outline=this.outlines&&!e.source&&e.mesh&&this.outlines.get(e.mesh.userData.brick)
   if(paint&&lines)this.drawLines(lines.before,depth)
   if(paint&&(mask&2))surface.paint(e,depth,32)
   if(children.length)this.draw(children,z,paint)
   if(paint&&(mask&1))surface.paint(e,depth,0)
   if(paint&&lines)this.drawLines(lines.after,depth)
  }
 }

 buildObjects(objects,camera,detail,channel){
  for(let i=0;i<objects.length;){
   const n=this.assembly(objects,i,camera,detail,channel)
   if(n)i+=n
   else this.add(objects[i++],camera,detail,channel)
  }
 }

 worldObjects(view,camera,detail,channel){
  const objects=view.objects.children
  if(view.playScene){
   const display=currentDisplay(view.playScene)
   const flying=this.flying??=[]
   for(const mesh of objects)if(mesh.visible&&mesh.userData.flight?.order<0)flying.push(mesh)
   if(flying.length>1)flying.sort((a,b)=>a.userData.flight.order-b.userData.flight.order)
   for(const mesh of flying)this.add(mesh,camera,detail,channel)
   flying.length=0
   this.playFrame(display,camera,detail,channel)
   for(const mesh of objects)if(!mesh.userData.flight&&!display.meshes.has(mesh))this.add(mesh,camera,detail,channel)
  }else this.buildObjects(objects,camera,detail,channel)
 }

 // If one browser frame spans multiple viewer ticks, visit each
 // intermediate eye. The next level depends on which side of both
 // thresholds the lens crossed while the object's parent was visible.
 // No face projection, stud scan, depth sort or GPU upload is needed.
 advanceDetail(view,camera,angles){
  const {consoleWidth:w,consoleHeight:h,screenScale:s}=camera.userData
  this.surface.resize(w,h,s)
  const last=this.used
  this.bindEye(camera,angles)
  this.mainDisplay=!view.playScene
  this.detailOnly=true
  this.detailChannel=0
  try{
   this.worldObjects(view,camera,view.studs.detail||0,0)
  }finally{
   this.mainDisplay=this.detailOnly=false
   this.used=last
   this.mesh=this.geometry=this.moved=this.lifts=this.animations=this.selected=null
  }
 }

 scene(view,camera,channel,angles,sky,paint=true){
  this.mainDisplay=paint&&channel===0&&!view.playScene
  const last=this.used||0
  this.begin(camera,angles,view.uniforms.paletteIndex.value,sky,view.patternBank,paint&&!camera.userData?.previewOnly?channel:null,view.faceBank,view.facePattern)
  const detail=view.studs.detail||0
  this.sceneNumber++
  // Small worlds draw directly. Build can retain fixed command
  // offsets, while Play collects surviving commands in traversal order.
  const {surface:s}=this
  const playing=paint&&channel===0&&!!view.playScene
  const key=(playing||this.mainDisplay&&!view.shadows?.n)&&!s.hardware&&view.objects.children.length>=512?
   [playing,...this.eye,...this.angles,s.w,s.h,s.scale.sx,s.scale.sy,s.scale.sz,s.bank,s.pattern,view.faceBank,view.facePattern,detail].join(','):null
  this.fixedEye=key!==null&&key===this.cacheView
  if(!this.fixedEye)this.viewStamp=playing&&key!==null?{}:null
  this.cacheView=key
  this.playReuse=playing&&this.fixedEye
  if(this.playReuse)s.commands=s.joined??=[]
  if(view.studs.group.visible&&view.studs.used){
   this.studs=view.studs
   for(const r of this.studs.roots)this.collect(r,this.view,this.eye,this.list)
  }
  // The CAD studs precede the viewer's root list. SCL 955 can
  // re-adopt either guide alone. SS3DLEGO 0042F3F4 inserts
  // each at the head. Coarse depth words can tie at a distance.
  const pins=view.pinGroup.children
  for(let i=pins.length-1;i>=0;i--)this.add(pins[i],camera,detail,channel)
  if(view.guides&&!view.playScene){
   for(const mesh of view.guides.meshes)this.add(mesh,camera,detail,channel)
  }
  this.worldObjects(view,camera,detail,channel)
  this.studs=null
  // Flat floor marks belong to the horizon pass, including the
  // thumbnail camera. Object-only projections have no background.
  if(paint&&sky)this.lastFloorY=view.studs.mode&1?paintFloor(this):undefined
  if(paint&&view.shadows?.n)applyShadows(this,view.shadows.volumes,view.shadows.omit)
  const {w,h,scale,hardware}=this.surface
  const hl=view.highlight
  if(!hardware&&hl?.visible)this.outlines=hl.consoleLines(w,h,this.eye,this.angles,scale)
  this.draw(this.list,false,paint)
  this.outlines=null
  this.mainDisplay=false
  // Keep reusable buffers without pinning the previous world's meshes.
  for(let i=this.used;i<last;i++){
   const e=this.pool[i]
   e.mesh=e.record=e.source=e.placement=null
   e.children.length=0
  }
  this.mesh=this.geometry=this.moved=this.lifts=this.animations=this.selected=null
  return this.surface
 }
}
