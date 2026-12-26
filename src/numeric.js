import {lib,sum,sub} from './data.js'
import {Euler} from 'three'

// SS3D stores camera angles in signed sixteenths of a 4096-step turn.
// A mounted camera can pass through vertical. Keep its original YXZ
// angles at both singularities for the renderer, picking and sound.
export function cameraWords(camera){
 const a=camera.rotation.order==='YXZ'?camera.rotation:new Euler().setFromQuaternion(camera.quaternion,'YXZ')
 return [-a.x,a.y,a.z].map(v=>Math.round(v*32768/Math.PI)<<16>>16)
}

// When reconstructing an existing viewer angle from a Three.js camera,
// recover the stored word before the next SCL assignment truncates it.
export function storedDegrees(radians){
 return (Math.round(radians*32768/Math.PI)<<16>>16)*360/65536
}

// SS3DLEGO 4461d0 searches one octant of the bearing table and returns
// units of 1/65536 turn. The final step can land on either side.
export function bearing(x,z){
 const negative=z<0,swap=Math.abs(x)>Math.abs(z)
 if(swap)[x,z]=[z,x]
 const flip=(x^z)<0
 if(flip)x=-x
 while(Math.abs(x)>0x1ffff){x>>=1;z>>=1}
 const ratio=z?Math.trunc((x<<14)/z):0x7fffffff
 const {angles}=lib.mixer
 let low=0,high=1024,index
 while(low<=high){
  index=(low+high)>>1
  if(angles[index]===ratio)break
  if(angles[index]<ratio)low=index+1
  else high=index-1
 }
 let result=index<<3
 if(swap)result=16384-result
 if(negative)result^=32768
 if(flip)result=-result
 return result<<16>>16
}

// atn (424b19) returns fixed-point degrees. The road follower stores
// the fractional angle. fatan2 (439cc6) instead uses the floating CRT.
export function atn(x,z){
 x=x|0;z=z|0
 while(Math.abs(x)>16384||Math.abs(z)>16384){
  x=Math.trunc(x/2);z=Math.trunc(z/2)
 }
 return bearing(x,z)*360/65536
}

// 4462b0 runs at most 16 Newton iterations. Rounding this down with
// Math.sqrt changes both the far-away pitch and near-square cases where
// integer division alternates between two estimates.
function integerRoot(n){
 if(n<=1)return n
 let v=n>>1
 for(let i=0;i<16;i++){
  const next=(v+Math.trunc(n/v))>>1
  if(next===v)break
  v=next
 }
 return v
}

// angle3d, 447000. The scale reduction applies only to the pitch.
export function vectorAngles(x,y,z){
 const yaw=bearing(x,z)
 while(Math.max(Math.abs(x),Math.abs(z))>32000){x>>=1;y>>=1;z>>=1}
 return [bearing(y,integerRoot(x*x+z*z)),yaw]
}

// orient, 446d10. For a single rotation the engine can return the
// original angle words. For a chain it resolves the product using
// 418950, with a special case for a lens pointing straight up or down.
export function orientation(chain){
 let count=0,m,first
 for(const angles of chain){
  if(!angles?.some(Boolean))continue
  if(!count++)first=angles
  else m=multiply(rotationWords(angles),m||rotationWords(first))
 }
 if(count<=1)return first||[0,0,0]
 const h=integerRoot(m[2]*m[2]+m[8]*m[8])
 const pitch=bearing(m[5],h)
 if(h<=50)return [pitch,bearing(-m[6],m[0]),0]
 return [pitch,bearing(m[2],m[8]),bearing(-m[3],m[4])]
}

// offset (447410) uses an arithmetic shift after multiplying a signed
// 14-bit fraction by the object extent. All dimensions shift together.
export function vertexOffset(point,size){
 let mask=size[0]|size[1]|size[2],shift=0
 while(mask>=32768){shift++;mask>>=1}
 return point.map((v,i)=>v*(size[i]>>shift)>>(14-shift))
}

// 4187c0 composes Y * (X * Z), shifting by 14 bits after EACH product.
// The 8192 sine samples match every signed word at 4b7860 on this disc.
const one=16384
const table=Int16Array.from({length:8192},(_,i)=>Math.round(Math.sin(i*Math.PI/4096)*one))
export const sine=n=>table[(n&65535)>>>3]
const cosine=n=>sine(n+16384)
const identity=[one,0,0,0,one,0,0,0,one]
export {multiply as multiplyWords}
function multiply(a,b){
 const m=[]
 for(let j=0;j<9;j+=3)for(let i=0;i<3;i++){
  m.push((a[j]*b[i]+a[j+1]*b[i+3]+a[j+2]*b[i+6])>>14)
 }
 return m
}
export function rotationWords([x,y,z],reverse=false){
 if(!(x|y|z))return identity
 const X=[one,0,0,0,cosine(x),sine(x),0,-sine(x),cosine(x)]
 const Y=[cosine(y),0,sine(y),0,one,0,-sine(y),0,cosine(y)]
 const Z=[cosine(z),sine(z),0,-sine(z),cosine(z),0,0,0,one]
 // Callback 14 (418630) reverses the composition for Wrap and
 // world-to-local transforms. Callback 18 (4187C0) is the usual order.
 return reverse?multiply(Z,multiply(X,Y)):multiply(Y,multiply(X,Z))
}
export function rotatePoint(matrix,[x,y,z]){
 const m=matrix
 return [0,3,6].map(j=>Math.floor((m[j]*x+m[j+1]*y+m[j+2]*z+8192)/one))
}
// apos walks up the group tree, rounding once per object, including
// joints whose rotation centre is outside the object's bounding box.
export function localPoint(point,pos,pivot,degrees){
 if(degrees?.some(Boolean)){
  const m=rotationWords(degrees.map(n=>Math.round(n*65536/360)))
  point=rotatePoint(m,point.map((v,i)=>v-pivot[i])).map((v,i)=>v+pivot[i])
 }
 return point.map((v,i)=>v+pos[i])
}

// 10018170. Refit a group to its rotated children. The 14h callback
// rounds each corner separately. Adjust the pivot and local origins
// together to leave every child on the same absolute axis.
export function wrapBounds(root,children,angles,hasPivot){
 const shift=[Infinity,Infinity,Infinity],end=[-Infinity,-Infinity,-Infinity]
 for(const s of children){
  if(s.node.flags?.[3]&0x8000)continue
  const rot=angles(s)
  if(!rot?.some(Boolean)){
   for(let j=0;j<3;j++){
    shift[j]=Math.min(shift[j],s.pos[j])
    end[j]=Math.max(end[j],s.pos[j]+s.size[j])
   }
   continue
  }
  const rotation=rotationWords(rot,true)
  const base=sum(s.pos,s.pivot)
  for(let corner=0;corner<8;corner++){
   const p=rotatePoint(rotation,s.size.map((v,j)=>(corner&(1<<j)?v:0)-s.pivot[j]))
   for(let j=0;j<3;j++){
    const v=p[j]+base[j]
    shift[j]=Math.min(shift[j],v)
    end[j]=Math.max(end[j],v)
   }
  }
 }
 if(!Number.isFinite(shift[0]))return
 root.pos=sum(root.pos,shift)
 root.size=sub(end,shift)
 root.pivot=hasPivot?sub(root.pivot,shift):root.size.map(v=>Math.floor(v/2))
 for(const s of children)s.pos=sub(s.pos,shift)
}
