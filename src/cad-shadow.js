// CAD 10014D70 draws shadows on individual display-list faces. The
// clipping coordinates use the integer viewer's vertex lookup, even
// when the underlying colour picture uses floating point transforms.
import {shadowBounds as bounds} from './shadow-boxes.js'
import {solidFace} from './scanlines.js'
import {lib,unit,origin} from './data.js'
import {vertexOffset,rotationWords,rotatePoint} from './numeric.js'
import {outlineMatrix} from './outline-projection.js'
import {clipFace,transform,driverPixel} from './driver.js'
const f=Math.fround

export function caster(corners,owner){
 const box=bounds(corners)
 box[1]=-10
 const [p,q,r]=corners
 if((r[0]-q[0])*(p[2]-q[2])-(p[0]-q[0])*(r[2]-q[2])<0)corners.reverse()
 return {box,corners,owner}
}

// 1001563F. A face at a vertical boundary needs its winding checked.
// Without this, a shadow leaks from one side of a brick onto the other.
function overlapsFace(points,extent,box){
 const [x,y,z,u,v,w]=extent,[a,b,c,d,e,g]=box
 if(x>d||u<a||y>=e||v<=b||z>g||w<c)return false
 if(points.length<3)return true
 if(x!==u&&(x===d||u===a)||z!==w&&(z===g||w===c))return false
 const [p,q,r]=points
 if(x===u&&(x===a||x===d)){
  const t=(r[2]-q[2])*(p[1]-q[1])-(r[1]-q[1])*(p[2]-q[2])
  if(x===a?t>=0:t<=0)return false
 }
 if(z===w&&(z===c||z===g)){
  const t=(r[1]-q[1])*(p[0]-q[0])-(r[0]-q[0])*(p[1]-q[1])
  if(z===c?t>=0:t<=0)return false
 }
 return true
}

// 10015A10. Keep the starting point when clipping a line. A shadow
// that covers the entire primitive only changes the original ink.
function clipped(vertices,corners){
 let points=vertices
 for(let j=0;j<corners.length;j++){
  const start=corners[j],end=corners[(j+1)%corners.length]
  const x=end[2]-start[2],z=start[0]-end[0]
  const next=[]
  for(let i=0;i<points.length;i++){
   const a=points[i],b=points[i+1===points.length?0:i+1]
   const d=(a[0]-start[0])*x+(a[2]-start[2])*z
   const e=(b[0]-start[0])*x+(b[2]-start[2])*z
   if(d<=0)next.push(a)
   if((d<=0)!==(e<=0)){
    const t=d/(d-e)
    next.push([f(a[0]+f(b[0]-a[0])*t),f(a[1]+(b[1]-a[1])*f(t)),f(a[2]+(b[2]-a[2])*f(t))])
   }
  }
  if(!next.length)return null
  if(next.length===points.length&&next.every((v,k)=>v===points[k]))continue
  if(points.length===2&&next.length>2)next.length=2
  points=next
 }
 return points
}

function drawShadow(surface,matrix,command,points){
 const {w,h,scale}=surface
 const {near,far}=lib.display
 const poly=clipFace(points.map(p=>transform(matrix,...p)),near,far,scale)
 if(!poly.length)return
 const sz=f(scale.sz*f(1/16000))
 const ring=poly.map(p=>[...driverPixel(w,h,p),f(p[2]/sz)])
 ;(command.shadows??=[]).push(ring)
}
// 1000F3E0 uses the integer console centre and radius for the floor.
// This pass is drawn behind all of the projected models and studs.
export function groundRings(surface,matrix,volumes){
 const {near,far}=lib.display
 const {scale:{rx,ry,cx,cy}}=surface
 const rings=[]
 for(const {box,corners}of volumes){
  if(box[1]!==-10)continue
  const poly=clipFace(corners.map(([x,,z])=>transform(matrix,x,0,z)),near,far,surface.scale)
  if(poly.length)rings.push(poly.map(([x,y,d])=>[Math.trunc(cx+x*rx/d),Math.trunc(cy-y*ry/d)]))
 }
 return rings
}

export function halfInk(n){
 return (n&0xff000000)|((n>>>1)&0x7f7f7f)
}

function applyFace(surface,matrix,cmd,vertices,volumes){
 const points=cmd.face.ids.map(i=>vertices[i])
 const extent=bounds(points)
 for(const {box,corners}of volumes){
  if(!overlapsFace(points,extent,box))continue
  const poly=clipped(points,corners)
  if(!poly)continue
  if(poly===points){
   if(cmd.shadows)break
   cmd.dark=true
   if(cmd.face.normals)for(let i=0;i<cmd.count;i++)cmd.ring[i][5]=halfInk(cmd.ring[i][5])
   break
  }
  drawShadow(surface,matrix,cmd,poly)
 }
}

function local(frame,r){
 const pos=r.pos
 if(!r.rot)return p=>frame([p[0]+pos[0],p[1]+pos[1],p[2]+pos[2]])
 const m=rotationWords(r.rot)
 const [a,b,c]=r.pivot
 return p=>{
  const q=rotatePoint(m,[p[0]-a,p[1]-b,p[2]-c])
  return frame([q[0]+a+pos[0],q[1]+b+pos[1],q[2]+c+pos[2]])
 }
}
function affine(m,k,offset){
 return ([x,y,z])=>[
  offset[0]+Math.round(m[k]*x+m[k+4]*y+m[k+8]*z),
  offset[1]+Math.round(m[k+1]*x+m[k+5]*y+m[k+9]*z),
  offset[2]+Math.round(m[k+2]*x+m[k+6]*y+m[k+10]*z)
 ]
}

function modelPoint(entry,brick){
 if(brick?.rot){
  const [x,y,z]=brick.pos.map((n,i)=>Math.round(n*unit)+origin[i])
  return p=>[x+p[0],y+p[1],z+p[2]]
 }
 const {mesh,instance}=entry
 const k=mesh.isInstancedMesh?instance*16:0
 const m=mesh.isInstancedMesh?mesh.instanceMatrix.array:mesh.matrix.elements
 const offset=origin.map((n,i)=>n+Math.round(unit*m[k+12+i]))
 return affine(m,k,offset)
}

const corners=Array.from({length:8},(_,i)=>[i>>2,i>>1&1,i&1])
export function applyShadows(projector,volumes,omit,ground=true){
 if(!volumes.length)return
 const {eye,surface}=projector
 // SetWSize restores even console dimensions with the full half-width
 // and half-height. Their radii differ from a newly created console.
 const matrix=outlineMatrix(surface.w,surface.h,eye,projector.angles,surface.scale)
 const {commands}=surface
 if(ground)for(const ring of groundRings(surface,matrix,volumes)){
  if(surface.hardware)surface.hardware.primitive(ring,ring.length,0x80000000,false,0,false)
  else solidFace(surface.pixels,surface.w,ring,0x80000000,ring.length,null,false,surface.mode)
 }
 // Bounds of top-level display entries are camera-relative along
 // the original world axes. Reject distant receivers before walking
 // their integer vertices, especially in scenes with many studs.
 const region=[Infinity,Infinity,Infinity,-Infinity,-Infinity,-Infinity]
 // 10014D70 keeps one broad bound for the entire selection in Build,
 // or one for each moving body in Play. A child can touch one polygon's
 // edge while the parent intersects another part of the same shadow.
 const groups=[]
 let previous
 for(const {box,owner}of volumes){
  if(!groups.length||previous!==owner)groups.push(box.slice())
  previous=owner
  const group=groups.at(-1)
  for(let j=0;j<3;j++){
   group[j]=Math.min(group[j],box[j])
   group[j+3]=Math.max(group[j+3],box[j+3])
   region[j]=Math.min(region[j],box[j]-eye[j]-2)
   region[j+3]=Math.max(region[j+3],box[j+3]-eye[j]+2)
  }
 }
 const world=p=>p
 function visit(e,parent,root){
  const r=e.record
  if(!e.mesh){
   const frame=r.virtual?local(parent||world,r):null
   for(const child of e.children)visit(child,frame)
   return
  }
  const {brick}=e.mesh.userData
  // 10015250 resolves a generated stud through the table at 1003B9D8
  // before testing the caster list. A raised stud can be reparented
  // outside its brick, so skipping the body alone is insufficient.
  if(omit?.has((r.stud?r.brick:brick)?.id))return
  // Flying parts supply their own WLD transform, with or without a
  // spinning parent. The animated vertices still use that part's
  // local origin. Projector.add composes the same base in eye space.
  if(r.binding||r.flight){
   parent??=world
   const outer=parent
   root=p=>outer(p.map((v,i)=>v+r.pos[i]))
  }else if(!parent)root=parent=modelPoint(e,brick)
  let point
  if(e.moved){
   const pose=affine(e.pose,0,e.pose.subarray(12,15))
   point=p=>root(pose(p))
  }else point=local(parent,r)
  const [x,y,z,u,v,w]=bounds(corners.map(p=>point(p.map((n,i)=>n*r.size[i]))))
  if(!groups.some(([a,b,c,d,g,h])=>x<d&&u>a&&y<g&&v>b&&z<h&&w>c))return
  if(e.mask){
   const {points,edgeRules}=r.model.shape
   const words=e.mesh.userData.shapeFrames?.[r.basis]||points
   const offsets=words.map((p,i)=>i<8?corners[i].map((n,j)=>n*r.size[j]):vertexOffset(p,r.size))
   // 44755C interpolates from two integer vertices AFTER scaling.
   if(edgeRules)for(const [id,a,b,n,shift]of edgeRules){
    offsets[id]=offsets[a].map((v,j)=>v+((offsets[b][j]-v)*n>>shift))
   }
   const vertices=offsets.map(point)
   // 10015440 tests individual faces against the complete list, with
   // inclusive X/Z limits. Cull only using the actual vertex extent.
   let close=volumes
   if(volumes.length>8&&vertices.length){
    const [l,b,n,r,t,f]=bounds(vertices)
    close=volumes.filter(({box:q})=>l<=q[3]&&r>=q[0]&&b<q[4]&&t>q[1]&&n<=q[5]&&f>=q[2])
   }
   if(close.length)for(let i=e.from;i<e.to;i++)applyFace(surface,matrix,commands[i],vertices,close)
  }
  for(const child of e.children)visit(child,point,root)
 }
 for(const e of projector.list){
  const b=e.bounds
  if(b[0]>region[3]||b[1]<region[0]||b[2]>region[4]||b[3]<region[1]||b[4]>region[5]||b[5]<region[2])continue
  visit(e,null)
 }
}
