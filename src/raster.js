// Superscape viewer fallback transform. Angular units are signed
// sixteenths of a 4096-step turn and matrix coefficients have 14
// fractional bits. The extra rotation is the camera's local offset.
import {multiplyWords,rotationWords,rotatePoint} from './numeric.js'
import {screenScale} from './projection.js'
import {Matrix4} from 'three'
import {origin,unit} from './data.js'
import {cameraFrame} from './driver.js'

export function cameraBasis({sx,sy},words){
 return multiplyWords([sx,0,0,0,sy,0,0,0,16384],
  multiplyWords(rotationWords(words.slice(3),true),rotationWords(words,true)))
}

const add=(a,b)=>a.map((n,i)=>n+b[i])
const sub=(a,b)=>a.map((n,i)=>n-b[i])

// CPU reference for object frames and the shader. 412ec0 transforms
// the low corner and the tips of the X, Y and Z axes. 413750 reuses
// their rounded differences for all the extra SHP points.
export function objectBasis(eye,m,pos,size,turn,pivot){
 const delta=sub(pos,eye)
 const center=turn&&add(delta,pivot)
 let max=turn?center.reduce((v,n,i)=>v+Math.abs(n)+Math.max(pivot[i],(size[i]>>1)-pivot[i]),0)
  :Math.max(...delta.map((v,i)=>Math.abs(v)+size[i]))
 let shift=0
 while(max>0x4900){max>>=1;shift++}
 const offset=turn&&center.map(n=>n>>shift)
 const angle=turn&&rotationWords(turn)
 function corner(k){
  let p=delta.map((v,i)=>(v+(k===i?size[i]:0))>>shift)
  if(turn)p=add(offset,rotatePoint(angle,sub(p,offset)))
  return rotatePoint(m,p)
 }
 const start=corner(-1)
 const span=[0,1,2].map(i=>sub(corner(i),start))
 const matrix=span.flatMap((_,i)=>span.map(d=>d[i]))
 return {start,matrix,shift}
}

export function vertexPixels({cx,cy,rx,ry,sz},{start,matrix},point){
 const [x,y,z]=add(start,rotatePoint(matrix,point))
 const depth=z*sz>>14
 return [x,y,depth,z,depth>0?(cx+Math.trunc(x*rx/depth))<<16>>16:cx,
  depth>0?(cy-Math.trunc(y*ry/depth))<<16>>16:cy]
}

export class Raster{
 constructor(){
  this.uniforms={
   consoleFrame:{value:new Matrix4()},
   consolePixels:{value:new Float32Array(2)},
  }
 }
 update(camera,angles,enabled){
  const {consoleFrame,consolePixels}=this.uniforms
  const {consoleWidth:w,consoleHeight:h}=camera.userData
  if(!enabled||!w||!h){
   consolePixels.value[0]=0
   return
  }
  const {x,y,z}=camera.position
  const scale=camera.userData.screenScale||screenScale(w,h)
  const [pitch,yaw,roll]=angles
  const eye=[x,y,-z].map((v,i)=>origin[i]+Math.round(v*unit))
  const frame=cameraFrame(eye,[0,yaw,0,pitch,0,roll])
  const axis=[scale.sx,scale.sy,scale.sz]
  // Combine the absolute two-million-unit world origin and the inverse
  // Three.js camera here, before sending a float matrix to the shader.
  for(let i=0;i<3;i++){
   frame[12+i]+=frame[i]*origin[0]+frame[8+i]*origin[2]
   frame[i]*=unit
   frame[i+4]*=unit
   frame[i+8]*=-unit
   for(let j=i;j<16;j+=4)frame[j]*=axis[i]/16384
  }
  camera.updateMatrixWorld()
  consoleFrame.value.fromArray(frame).multiply(camera.matrixWorld)
  consolePixels.value.set([w,h])
 }
}

// GRMIX 1001E9CB uses full console dimensions, adding 0.1 before
// conversion to an integer. A single-coordinate face draws one pixel.
export const driverShader=`
 uniform mat4 consoleFrame;
 uniform vec2 consolePixels;
 vec4 driverPosition(vec4 clip,vec4 mv,float kind){
   if(consolePixels.x>0. && clip.w>0.){
    vec3 p=(consoleFrame*mv).xyz;
    if(p.z>0.){
     vec2 at=trunc((vec2(1.)+p.xy*vec2(1.,-1.)/p.z)*(.5*consolePixels)+.1)+.5;
     if(kind==0.)at-=vec2(.96875,.00390625);
     clip.xy=(at*2./consolePixels-1.)*vec2(1.,-1.)*clip.w;
    }
   }
   return clip;
 }`

// X/Y are pixel indices relative to the console centre. Retain WebGL
// depth for the depth buffer and for clipping near-plane intersections.
export const rasterCommon=`
 uniform ivec3 viewRows[3];
 uniform ivec4 pixelBounds;
 uniform vec3 rasterEye;

 int dot14(ivec3 a,ivec3 b) {
   ivec3 v=a*b;
   return (v.x+v.y+v.z+8192)>>14;
 }
 ivec3 inConsole(ivec3 p) {
   return ivec3(dot14(viewRows[0],p),dot14(viewRows[1],p),dot14(viewRows[2],p));
 }
 vec4 atPixel(vec4 clip,ivec3 p){
   int depth=p.z>>1;
   if(depth<=0||clip.w<=0.)return clip;
   ivec2 xy=(p.xy*pixelBounds.xy)/depth;
   ivec2 adjust=ivec2(1,-1)*(ivec2(1)-(pixelBounds.zw&ivec2(1)));
   clip.xy=vec2(xy*2+adjust)*clip.w/vec2(pixelBounds.zw);
   return clip;
 }
 // GRMIX 10016CD0 takes [floor(left),floor(right)) on each
 // integral Y. The corresponding sample is just inside the next
 // X boundary, just below the row top. Approximate the truncated
 // eight-bit slopes here while retaining the hardware depth buffer.
 vec4 spanPixel(vec4 p){
   p.xy+=vec2(-.96875,.00390625)*2.*p.w/vec2(pixelBounds.zw);
   return p;
 }
`

export const vertexTransform=`
 ivec3 placeCorner(ivec3 p,ivec3 axisX,ivec3 axisY,ivec3 axisZ,ivec3 pivot){
   ivec3 d=p-pivot;
   return inConsole(pivot+((axisX*d.x+axisY*d.y+axisZ*d.z+ivec3(8192))>>14));
 }
 ivec3 projectFrame(ivec3 low,ivec3 dims,ivec3 pivot,bool turns,mat3 axes,ivec3 q){
   ivec3 origin=low+pivot;
   ivec3 range=abs(low)+dims;
   ivec3 radii=abs(origin)+max(pivot,(dims>>1)-pivot);
   // 40f7f4 and 412f24 use different bounds for oriented boxes.
   int span=turns?radii.x+radii.y+radii.z:max(max(range.x,range.y),range.z);
   int shift=0;
   while(span>18688){span>>=1;shift++;}
   origin>>=shift;
   ivec3 basisX=ivec3(floor(axes[0]*16384.+.5));
   ivec3 basisY=ivec3(floor(axes[1]*16384.+.5));
   ivec3 basisZ=ivec3(floor(axes[2]*16384.+.5));
   ivec3 a=placeCorner(low>>shift,basisX,basisY,basisZ,origin);
   ivec3 dx=placeCorner((low+ivec3(dims.x,0,0))>>shift,basisX,basisY,basisZ,origin)-a;
   ivec3 dy=placeCorner((low+ivec3(0,dims.y,0))>>shift,basisX,basisY,basisZ,origin)-a;
   ivec3 dz=placeCorner((low+ivec3(0,0,dims.z))>>shift,basisX,basisY,basisZ,origin)-a;
   return a+((dx*q.x+dy*q.y+dz*q.z+ivec3(8192))>>14);
 }
`

export const rasterShape=rasterCommon+vertexTransform+`
 attribute vec3 pointWord;
 attribute vec4 shapeX;
 attribute vec4 shapeY;
 attribute vec4 shapeZ;
 attribute vec4 shapeExtent;

 ivec3 shapeVertex(vec3 surface){
   #ifdef VIEW_INSTANCES
   mat3 world=transpose(mat3(viewMatrix))*mat3(instanceMatrix);
   #else
   mat3 world=mat3(modelMatrix);
   #ifdef USE_INSTANCING
   world*=mat3(instanceMatrix);
   #endif
   #endif
   // Studs and Shift guides use the same shape at several scales.
   vec3 factor=vec3(length(world[0]),length(world[1]),length(world[2]));
   factor=max(factor,vec3(.000001));
   world[0]/=factor.x;
   world[1]/=factor.y;
   world[2]/=factor.z;
   mat3 axes=world*mat3(shapeX.xyz,shapeY.xyz,shapeZ.xyz);
   axes[0].z=-axes[0].z;
   axes[1].z=-axes[1].z;
   axes[2].z=-axes[2].z;
   vec3 pivot=vec3(shapeX.w,shapeY.w,shapeZ.w)*factor;
   vec3 dims=shapeExtent.xyz*factor;
   vec3 low=surface*80.-rasterEye-pivot-axes*(dims*(pointWord/16384.)-pivot);
   return projectFrame(ivec3(floor(low+.5)),ivec3(floor(dims+.5)),ivec3(floor(pivot+.5)),
      shapeExtent.w!=0.,axes,ivec3(pointWord));
 }
 vec4 quantise(vec4 clip,vec3 surface,bool line){
   if(pixelBounds.x==0)return clip;
   vec4 p=atPixel(clip,shapeVertex(surface));
   return line?p:spanPixel(p);
 }
`
