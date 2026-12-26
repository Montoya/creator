// LEGO CAD 1000F5D0, first StudDisp bit. The distant ground marks
// are flat polygons drawn before the scene, independently of the
// 3D studs allocated by UpdateStuds and the moving floor object.
import {lib,unit} from './data.js'
import {outlineMatrix} from './outline-projection.js'
import {transform,clipCode,clipFace} from './driver.js'
import {solidFace} from './scanlines.js'

export function floorRadius(y,{ry,sy,sz}){
 if(y<=0)return 0
 const limit=(ry+.5)*sy*unit*.25/sz
 if(limit<=y)return 0
 const radius=Math.min(5000,Math.trunc(Math.sqrt(y*(limit-y))))
 return radius-radius%unit
}

export function floorStrips(eye,scale,emit){
 const [x,y,z]=eye
 const radius=floorRadius(y,scale)
 const step=unit,half=step/2,quarter=step/4
 const ix=x-x%step+quarter,iz=z-z%step-quarter
 const base=lib.horizon.bottom
 // First lay down dark stripes. Shorten them towards the sides
 // to keep the drawing area approximately circular.
 let extent=radius/2
 for(let dx=-radius;dx<=radius;dx+=step){
  const a=ix+dx,b=a+half
  if(dx>radius/2)extent-=step
  emit(base+1,a,iz+extent,a,iz-extent,b,iz-extent,b,iz+extent)
  if(dx< -radius/2&&extent<radius)extent+=step
 }
 // Leave gaps between rows by repainting the intervening ground.
 const left=ix-radius,right=ix+radius+step
 for(let dz=-radius;dz<=radius;dz+=step){
  const a=iz+dz,b=a+half
  emit(base,right,a,right,b,left,b,left,a)
 }
 // Narrow strips at 45 degrees trim all four corners of each mark.
 const span=Math.trunc((radius*1.5+step)/step)*step
 const center=ix-quarter
 const l=center-13,r=center+13
 let hi=iz+quarter-half,lo=hi-span
 for(let shift=0;shift<=span;shift+=half,hi+=half,lo+=half){
  emit(base,r+shift-span,hi,l+shift-span,hi,l+shift,lo,r+shift,lo)
  emit(base,l-shift,lo,r-shift,lo,r+span-shift,hi,l+span-shift,hi)
 }
}

export function floorRings(surface,eye,angles,draw){
 const {w,h,scale}=surface
 const matrix=outlineMatrix(w,h,eye,angles,scale)
 const {rx,ry,cx,cy}=scale
 const {near,far}=lib.display
 const points=[[],[],[],[]]
 floorStrips(eye,scale,(index,x1,z1,x2,z2,x3,z3,x4,z4)=>{
  transform(matrix,x1,0,z1,points[0])
  transform(matrix,x2,0,z2,points[1])
  transform(matrix,x3,0,z3,points[2])
  transform(matrix,x4,0,z4,points[3])
  // A close camera can emit hundreds of strips. Cull whole strips
  // first and skip the planes that already contain all four corners.
  const a=clipCode(points[0],near,far),b=clipCode(points[1],near,far)
  const c=clipCode(points[2],near,far),d=clipCode(points[3],near,far)
  if(a&b&c&d)return
  const poly=clipFace(points,near,far,scale,a|b|c|d)
  if(!poly.length)return
  const ring=poly.map(([x,y,d])=>[Math.trunc(cx+x*rx/d),Math.trunc(cy-y*ry/d)])
  draw(index,ring)
 })
}

export function paintFloor({surface,eye,angles}){
 if(!floorRadius(eye[1],surface.scale))return
 const {pixels,w,mode,palette,hardware}=surface
 let firstY
 floorRings(surface,eye,angles,(index,ring)=>{
  firstY=ring[0][1]
  if(hardware)hardware.primitive(ring,ring.length,palette[index],false,0,false)
  else solidFace(pixels,w,ring,palette[index],ring.length,null,false,mode)
 })
 return firstY
}
