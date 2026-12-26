// The white CAD line list uses a different projection from SHP faces.
// 1000E520 stores the sine and each new matrix column to single precision.
// Its translation includes the absolute (two million unit) world origin.
import {screenScale} from './projection.js'
import {cameraFrame} from './driver.js'
const f=Math.fround

export function outlineMatrix(w,h,e,a,scale=screenScale(w,h)){
 const {sx,sy,sz}=scale
 const m=[sx/16384,0,0,0, 0,sy/16384,0,0, 0,0,sz/16384,0,0,0,0,1]
 return cameraFrame(e,a,m)
}

const u=[0,0,0],v=[0,0,0]
function transform(result,m,p){
 for(let j=0;j<3;j++)result[j]=f(p[0]*m[j]+p[2]*m[8+j]+p[1]*m[4+j]+m[12+j])
}

// 1000FF28, 100102D0. Clip the depth first, then X and Y in signed
// integer pixels. X/Y clipping retains the two original endpoint depths.
export function clipLine(m,w,h,near,a,b,out=[],offset=0){
 transform(u,m,a)
 transform(v,m,b)
 if(u[2]<near&&v[2]<near)return null
 function limit(p,q){
  if(p[2]>=near)return
  const d=f(p[2]-q[2])
  for(let i=0;i<2;i++)p[i]=f(q[i]+(p[i]-q[i])*(near-q[2])/d)
  p[2]=near
 }
 limit(v,u)
 limit(u,v)
 function project(p){
  p[0]=Math.trunc(p[0]*(w/2)/p[2]+w/2+f(.1))<<16>>16
  p[1]=Math.trunc(h/2+f(.1)-p[1]*(h/2)/p[2])<<16>>16
  p[2]=f(p[2]*16000/8192)
 }
 project(u)
 project(v)
 for(let j=0;j<2;j++){
  const hi=(j?h:w)-1,i=1-j
  if(u[j]<0&&v[j]<0||u[j]>hi&&v[j]>hi)return null
  function clip(p,q,t){
   p[i]=q[i]+Math.trunc(Math.imul(p[i]-q[i],q[j]-t)/(q[j]-p[j]))
   p[j]=t
  }
  if(u[j]<0)clip(u,v,0)
  if(v[j]<0)clip(v,u,0)
  if(u[j]>hi)clip(u,v,hi)
  if(v[j]>hi)clip(v,u,hi)
 }
 for(let j=0;j<3;j++){out[offset+j]=u[j];out[offset+3+j]=v[j]}
 return out
}

// GRMIX.DEV 1000EA10. The display-list path includes the top (or
// first horizontal) endpoint. The adjoining segment supplies the last.
export function rasterLine(x,y,z,x1,y1,z1,put){
 if(y1<y){
  const a=x,b=y,c=z
  x=x1;y=y1;z=z1
  x1=a;y1=b;z1=c
 }
 const dx=Math.abs(x1-x),dy=y1-y,sx=x1<x?-1:1
 const steps=Math.max(dx,dy),minor=Math.min(dx,dy)
 if(!steps){put(x,y,z);return}
 let err=steps>>1
 for(let i=0;i<steps;i++){
  put(x,y,z*z1/(z1+(z-z1)*(i/steps)))
  if(dx>=dy)x+=sx
  else y++
  err+=minor
  if(err>=steps){
   if(dx>=dy)y++
   else x+=sx
   err-=steps
  }
 }
}
