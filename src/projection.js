// The viewer stores the console centre and half-extents as separate
// integers, then compensates for aspect ratio with 14-bit scale factors.
// ss3dlego.exe 0040a715, 0040aa10 and LEGO CAD 1000c370.
const f=Math.fround
const step=9.587379924e-5
export function screenScale(width,height){
 return aspectScale(width>>1,height>>1,(width-1)>>1,(height-1)>>1)
}
// SCL 913 saves the current view after a CAD SetWSize call. Unlike
// initial console creation, 10013920 uses half the full dimensions.
export function savedScale(width,height){
 const cx=width>>1,cy=height>>1
 return aspectScale(cx,cy,cx,cy)
}
// Controller 913 records 2*xconsize and 2*yconsize once on startup.
// SetWSize clips these stored dimensions against the current control.
export function restoredConsole(first,window=first){
 const {rx,ry}=screenScale(first.width,first.height)
 const width=Math.min(2*rx,window.width),height=Math.min(2*ry,window.height)
 return {width,height,screen:savedScale(width,height)}
}
function aspectScale(cx,cy,rx,ry){
 const aspect=Math.trunc(rx*16384/ry)
 const sx=aspect>16384?Math.trunc(268435456/aspect):16384
 const sy=Math.min(16384,aspect)
 return {cx,cy,rx,ry,sx,sy,sz:8192}
}

// Match the focal lengths used for Mouse3D in the other direction.
// The centre in a console is a pixel index. In WebGL its sample lies
// half a pixel in from the edge of that pixel, even at 2x resolution.
export function perspective(camera,width,height,screen=screenScale(width,height)){
 camera.userData.screenScale=screen
 camera.userData.consoleWidth=width
 camera.userData.consoleHeight=height
 const {cx,cy,rx,ry,sx,sy,sz}=screen
 const fx=rx*sx/sz,fy=ry*sy/sz
 camera.aspect=width*fy/(height*fx)
 camera.fov=Math.atan(height/(2*fy))*360/Math.PI
 camera.updateProjectionMatrix()
 const matrix=camera.projectionMatrix
 matrix.elements[8]=1-(2*cx+1)/width
 matrix.elements[9]=(2*cy+1)/height-1
 camera.projectionMatrixInverse.copy(matrix).invert()
}
function rotate(u,v,word){
 const c=f(Math.cos(word*step)),s=f(Math.sin(word*step))
 return [f(u*c-v*s),f(v*c+u*s)]
}
// Roll, pitch, yaw of the offset first, then of the viewpoint. Each
// pair is stored to 32-bit floats before the following rotation.
export function screenRay({cx,cy,rx,ry,sx,sy,sz},mouse,angles){
 let x=f((mouse[0]-cx)*sz/(rx*sx)),y=f((cy-mouse[1])*sz/(ry*sy)),z=1
 for(const i of [3,0]){
  if(angles[i+2])[x,y]=rotate(x,y,angles[i+2])
  if(angles[i])[y,z]=rotate(y,z,angles[i])
  if(angles[i+1])[x,z]=rotate(x,z,angles[i+1])
 }
 return [x,y,z]
}
const dot=([x,y,z],b)=>x*b[0]+y*b[1]+z*b[2]
const cross=([x,y,z],[a,b,c])=>[f(y*c-z*b),f(z*a-x*c),f(x*b-y*a)]
export function unitDirection(ray){
 const scale=1/Math.sqrt(dot(ray,ray))
 return ray.map(n=>f(n*scale))
}
export function planePoint(eye,direction,level){
 if(Math.abs(direction[1])<.005)return
 const offset=(level-eye[1])/direction[1]
 if(offset<=0)return
 return [Math.trunc(eye[0]+offset*direction[0]),level,Math.trunc(eye[2]+offset*direction[2])]
}
// C7E0 passes the vector at stack offset 40 to C300 but uses the
// untouched ray at offset 34 for both cross products. Normalising it
// first changes some one-unit decisions because of the float stores.
export function liftPoint(eye,ray,grab){
 const delta=eye.map((v,i)=>v-grab[i])
 const axis=cross([0,1,0],ray)
 const norm=dot(axis,axis)
 if(norm<=1e-6)return
 const t=dot(cross(delta,ray),axis)/f(norm)
 return [grab[0],Math.trunc(grab[1]+t),grab[2]]
}

// Slabs cheaply reject distant axis-aligned boxes. At an edge the
// two single-precision cross products can exclude an exact tie, so
// test survivors in C8F0 face order just like an oriented box.
export function boxPoint(eye,d,lo,size){
 let near=-Infinity,far=Infinity
 for(let i=0;i<3;i++){
  const p=lo[i]-eye[i]
  if(!d[i]){
   if(p>0||p+size[i]<0)return
   continue
  }
  const entry=(p+(d[i]<0?size[i]:0))/d[i]
  const exit=(p+(d[i]>0?size[i]:0))/d[i]
  near=Math.max(near,entry)
  far=Math.min(far,exit)
 }
 if(near>far||near<=0)return
 return orientedPoint(eye,d,corners(lo,size))
}
// The corner index uses bit 0 for X, bit 1 for Z and bit 2 for Y.
// C8F0 tests in face order, terminating at the first match. An exit
// from the root world reverses both winding and the face number.
const faces=[[0,2,1],[0,1,4],[0,4,2],[7,5,3],[7,3,6],[7,6,5]]
export function corners(lo,size){
 return Array.from({length:8},(_,i)=>[lo[0]+(i&1?size[0]:0),lo[1]+(i&4?size[1]:0),lo[2]+(i&2?size[2]:0)])
}
const minus=(a,b)=>[f(a[0]-b[0]),f(a[1]-b[1]),f(a[2]-b[2])]
function between(q,edge,n){
 const divisor=f(dot(edge,n))
 if(!divisor)return false
 const u=dot(q,n)/divisor
 return u>=0&&u<=1
}
export function orientedPoint(eye,d,vertices,root=false){
 for(let i=0;i<faces.length;i++){
  const [k,a,b]=faces[i]
  const origin=vertices[k].map(f)
  const u=minus(vertices[root?b:a],origin)
  const v=minus(vertices[root?a:b],origin)
  const n=cross(u,v)
  const divisor=f(dot(d,n))
  if(divisor<=0)continue
  const q=minus(eye,origin)
  const t=f(-dot(q,n)/divisor)
  if(t<=0||!between(q,u,cross(v,d))||!between(q,v,cross(d,u)))continue
  const point=eye.map((x,j)=>Math.trunc(x+d[j]*t)||0)
  return {face:root?6-i:1+i,point,distanceSq:f(dot(d,d)*t*t)}
 }
}
export function distantPoint(eye,ray,size){
 const far=f(30*Math.sqrt(dot(size,size)))
 return eye.map((n,i)=>n+Math.trunc(ray[i]*far))
}
