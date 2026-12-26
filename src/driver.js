// GRMIX.DEV. The viewer dispatches the display list to offset 38h
// (40F29B) when the driver publishes capability 10h. The other viewer
// path uses 14-bit integer coefficients, even at the same colour depth.

const f=Math.fround
const radians=9.587379924e-5
export const identity=()=>[1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1]

// Matrix operations store each result as a single before going on to
// the next angle. The sine has its own single precision temporary.
function rotate(m,i,j,angle){
 if(!angle)return
 const word=angle<<16>>16
 const c=Math.cos(word*radians),s=f(Math.sin(word*radians))
 for(let k=0;k<3;k++){
  const x=m[i+k],y=m[j+k]
  m[i+k]=f(c*x-s*y)
  m[j+k]=f(s*x+c*y)
 }
 return m
}
// 1001FB80 keeps the three additions in 64-bit x87 significands
// before storing a single. At a half-way value the very small axis
// left after cancelling two quarter turns can still decide the tie.
function extended(sum,error){
 if(!sum||!error)return error
 const step=2**(Math.floor(Math.log2(Math.abs(sum)))-63)
 const shift=1.5*2**52
 return ((error/step+shift)-shift)*step
}
function lost(a,b,sum){
 const v=sum-a
 return (a-(sum-v))+(b-v)
}
function coordinate(x,z,y,p){
 const c=x+z+y+p,r=f(c),other=c+(c-r)
 return c!==r&&f(other)===other?resolveTie(x,z,y,p,c,r,other):r
}
function resolveTie(x,z,y,p,c,rounded,other){
 const a=x+z,b=a+y
 let tail=lost(x,z,a)
 if(tail)tail=extended(a,tail)
 tail+=lost(a,y,b)
 if(tail)tail=extended(b,tail)
 tail+=lost(b,p,c)
 if(!tail)return rounded
 return extended(c,tail)*(other-rounded)>0?other:rounded
}
export function transform(m,x,y,z,out=[],at=0){
 for(let j=0;j<3;j++)out[at+j]=coordinate(m[j]*x,m[8+j]*z,m[4+j]*y,m[12+j])
 return out
}
function translate(m,x,y,z){
 transform(m,x,y,z,m,12)
 return m
}

// 1001BE14. The camera transform includes any local viewpoint rotation.
export function cameraFrame(eye,angles,m=identity()){
 for(let k of [3,0]){
  rotate(m,0,4,angles[k+2])
  rotate(m,4,8,angles[k])
  rotate(m,0,8,angles[k+1])
 }
 return translate(m,-eye[0],-eye[1],-eye[2])
}

// 1001C26E. Object axes are composed in the reverse order from the eye.
export function objectFrame(parent,pos,turn,pivot,m=parent.slice()){
 if(!turn||!(turn[0]|turn[1]|turn[2]))return pos[0]||pos[1]||pos[2]?translate(m,pos[0],pos[1],pos[2]):m
 const [x,y,z]=pivot
 translate(m,pos[0]+x,pos[1]+y,pos[2]+z)
 rotate(m,0,8,turn[1])
 rotate(m,4,8,turn[0])
 rotate(m,0,4,turn[2])
 return translate(m,-x,-y,-z)
}

// 1001D560 and 1001F880. All eight corners are transformed individually.
// Other vertices interpolate the rounded edges. Type 2 measures along
// an already transformed edge, truncating before the multiply and shift.
export function shapePoints(frame,size,words,edges,result=[],basis=[]){
 // Each product is shared by four corners. Keep the X, Z, Y addition
 // order and round only the final coordinates, as transform does.
 for(let i=0;i<8;i++)result[i]??=[]
 for(let j=0;j<3;j++){
  const x=frame[j]*size[0],y=frame[4+j]*size[1],z=frame[8+j]*size[2],p=frame[12+j]
  result[0][j]=f(p)
  result[1][j]=f(z+p)
  result[2][j]=f(y+p)
  result[3][j]=coordinate(0,z,y,p)
  result[4][j]=f(x+p)
  result[5][j]=coordinate(x,z,0,p)
  result[6][j]=coordinate(x,0,y,p)
  result[7][j]=coordinate(x,z,y,p)
 }
 if(words.length<=8)return result
 for(let i=0;i<3;i++){
  const k=4>>i
  for(let j=0;j<3;j++)basis[4*i+j]=f(result[k][j]-result[0][j])
  basis[12+i]=result[0][i]
 }
 for(let i=8;i<words.length;i++){
  const v=words[i]
  transform(basis,v[0]/16384,v[1]/16384,v[2]/16384,result[i]??=[])
 }
 if(edges)for(const [i,a,b,n,s]of edges){
  for(let j=0;j<3;j++)result[i][j]=f(result[a][j]+(Math.imul(result[b][j]-result[a][j],n)>>s))
 }
 return result
}

export function consolePoint(scale,v,out=[]){
 out[0]=f(v[0]*scale.sx/16384)
 out[1]=f(v[1]*scale.sy/16384)
 out[2]=f(v[2]*scale.sz/16384)
 return out
}

// 1001E9CB – unlike the cursor ray, this uses the full width and
// height of the viewport. The 0.1 constant is added before truncation.
export function driverPixel(w,h,v,out=[]){
 out[0]=Math.trunc((1+v[0]/v[2])*(w/2)+f(.1))
 out[1]=Math.trunc((1-v[1]/v[2])*(h/2)+f(.1))
 return out
}

export function clipCode(v,near,far){
 const z=v[2]
 return (v[0]>z?1:0)|(v[0]<-z?2:0)|(v[1]>z?4:0)|(v[1]<-z?8:0)|(z<near?16:0)|(z>far?32:0)
}

// 10021550 clips the closing edge last. The near and far limits were
// scaled once at 1001BDF0 to match Z in the projection buffer.
export function clipFace(ring,near,far,scale,planes=63){
 for(let plane=0;plane<6&&ring.length;plane++){
  if(!(planes&(1<<plane)))continue
  const axis=plane>>1,sign=plane&1?-1:1
  const distance=v=>plane<4?v[2]-sign*v[axis]:plane===4?v[2]-near:far-v[2]
  const next=[]
  for(let i=0;i<ring.length;i++){
   const a=ring[i],b=ring[(i+1)%ring.length]
   const d=distance(a),e=distance(b)
   if(d>=0)next.push(a)
   // A line has a single directed segment and no closing edge.
   if((ring.length===2&&i===1)||(d>=0)===(e>=0))continue
   // The near and far routines round the denominator. The four
   // side routines store the first distance instead.
   const num=plane<4?f(d):d,denom=plane<4?d-e:f(d-e)
   const q=a.map((v,j)=>f(v+(b[j]-v)*num/denom))
   if(plane<4)q[axis]=sign*q[2]
   else q[2]=plane===4?near:far
   // For a textured edge, recover the eye-space intersection, then
   // interpolate UVs on the axis with the largest change (10021F48).
   if(q.length>3){
    q[5]=f(q[0]*16384/scale.sx)
    q[6]=f(q[1]*16384/scale.sy)
    q[7]=f(q[2]*16384/scale.sz)
    // Each component of an SHP normal is interpolated against the
    // corresponding *scaled* coordinate (10021E78). A flat axis keeps
    // that component of the starting normal unchanged.
    if(q.length>8)for(let k=0;k<3;k++){
     const w=b[k]-a[k]
     q[k+8]=w?f(a[k+8]+(b[k+8]-a[k+8])*(q[k]-a[k])/w):a[k+8]
    }
    const dx=f(q[5]-a[5]),dy=f(q[6]-a[6]),dz=f(q[7]-a[7])
    const m=Math.abs(dx)>Math.max(Math.abs(dy),Math.abs(dz))?5:Math.abs(dy)>Math.abs(dz)?6:7
    const n=f(q[m]-a[m])
    for(let j=3;j<=4;j++)q[j]=n?f(a[j]+(b[j]-a[j])*n/(b[m]-a[m])):a[j]
   }
   next.push(q)
  }
  ring=next
 }
 return ring
}

// The reference point is vertex 1. The first edge and two components
// of the second edge go through float temporaries (1001E320).
export function faceNormal(a,b,c,out=[]){
 const x=f(a[0]-b[0]),y=f(a[1]-b[1]),z=f(a[2]-b[2])
 const u=c[0]-b[0],v=c[1]-b[1],w=c[2]-b[2]
 out[0]=f(y*w-z*v)
 out[1]=f(z*u-x*f(w))
 out[2]=f(x*f(v)-y*u)
 return out
}

export function faceVisible(a,b,c){
 return a[0]*(b[1]*c[2]-b[2]*c[1])+a[1]*(b[2]*c[0]-b[0]*c[2])+a[2]*(b[0]*c[1]-b[1]*c[0])>0
}
