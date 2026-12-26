import {lib} from './data.js'
import {rasterLine} from './outline-projection.js'
import {rotationWords,multiplyWords,bearing,sine} from './numeric.js'
import {screenScale} from './projection.js'

// Each software console retains its last complete picture, including
// glass and other scene geometry. The sky texture only holds palette
// indices. A zero in this CD's horizon pass means no fill was issued.
export const skyBuffers=new WeakMap()

const div=(a,b)=>Math.trunc(a/b)
const mul=(a,b)=>(a*b+8192)>>14
const short=x=>x<<16>>16
const clamp=(x,hi)=>Math.max(0,Math.min(hi,x))

// 41d614 clips a horizon line to the console rectangle using the
// longer axis first. Every division truncates toward zero. Recomputing
// the other end from a clipped point would move it by a pixel.
function clip(x,y,dx,dy,horizontal,right,bottom){
 const atX=u=>dx?y+div((u-x)*dy,dx):-1
 const atY=v=>dy?x+div((v-y)*dx,dy):-1
 const topBottom=v=>{
  const u=atY(v),a=clamp(u,right)
  return [a,a===u?v:atX(a)]
 }
 const leftRight=u=>{
  const v=atX(u),b=clamp(v,bottom)
  return [b===v?u:atY(b),b]
 }
 const v=(-dx^dy)<0?bottom:0
 const a=horizontal?leftRight(right):topBottom(v)
 const b=horizontal?leftRight(0):topBottom(bottom-v)
 if(a[0]<0||a[0]>right||a[1]<0||a[1]>bottom)return null
 return dx>0?[...a,...b]:[...b,...a]
}

// SS3DLEGO 41d245..41da27. Project the local forward and right vectors
// on the ground. The viewer derives a fresh bearing and slope from
// these vectors, even when the supplied pitch is already a whole word.
export function skyLines(w,h,[pitch,yaw,roll],screen=screenScale(w,h),parentYaw=0){
 const {top,n,ds,bottom,m,dg,constant}=lib.horizon
 const {rx,ry,cx,cy,sx,sy,sz}=screen
 // AbsolutePosition returns the negative parent heading. The horizon
 // routine negates only the lens yaw and composes the matrices at
 // 41d245. Combining the angles first moves some sky bands by a row.
 const lens=rotationWords([pitch,parentYaw-yaw,roll])
 const [x,,a,u,,b,z,,c]=parentYaw?multiplyWords(rotationWords([0,parentYaw,0]),lens):lens
 const length=Math.trunc(Math.sqrt(a*a+c*c))
 const flat=length?div(x*c-z*a,length):0
 const bank=bearing(u,-flat)^32768
 const rise=bearing(b,length)
 const v=sine(bank),k=sine(bank+16384)
 const p=sine(rise),depth=mul(sine(rise+16384),sz)
 const solid=b<0?top:bottom
 const edges=[]
 if(!depth)return {solid,edges}
 const fw=rx*sx>>14,fh=ry*sy>>14
 const dx=mul(k,fw),dy=mul(v,fh)
 const stepX=div((v*fw+8192)>>6,constant?16384:sz)
 const stepY=div((k*fh+8192)>>6,constant?16384:sz)
 const midX=cx+div(mul(v*p>>14,sx)*rx,depth)
 const midY=cy-div(mul(k*p>>14,sy)*ry,depth)
 const horizontal=Math.abs(dx)*ry>Math.abs(dy)*rx
 for(let level=-m;level<=n;level++){
  const line=clip(short(midX+stepX*level),short(midY-stepY*level),dx,dy,horizontal,w-1,h-1)
  if(line)edges.push({line,colour:level>=0?top-(n-level)*ds:bottom-(m+level+1)*dg})
 }
 return {solid,edges}
}

// 41de40 walks the viewport corners between two consecutive clipped
// endpoints. This also closes the first and final polygons against the
// frame when the camera is banked or upside down.
function join(poly,a,b,r,t){
 const side=([x,y])=>x<=0?0:y>=t?1:x>=r?2:3
 const from=side(a),count=(side(b)-from+4)%4
 for(let i=0;i<count;i++){
  const k=(i+from)%4
  poly.push([k===1||k===2?r:0,k<2?t:0])
 }
}

// 41c6d0 advances two edges in 8.8 fixed point from the first top
// vertex, sampling on half rows. Overlapping boundaries are inclusive
// and the next band paints over them, including the ground.
export function scanViewer(poly,colour,w,h,draw){
 const n=poly.length
 let top=0
 for(let i=1;i<n;i++)if(poly[i][1]<poly[top][1])top=i
 const vertex=i=>poly[(top+i+n)%n]
 let low=-1,high=n+1
 let y=poly[top][1],leftEnd=y,rightEnd=y
 let left=poly[top][0]<<8,right=left,dl=0,dr=0
 while(high>low){
  if(y===rightEnd){
   do{
    high--
    const [x1]=vertex(high),[x2,y2]=vertex(high-1)
    rightEnd=y2
    if(y2>y){
     dr=div((x2-x1)<<8,y2-y)
     right=(x1<<8)+((dr+256)>>1)
    }
   }while(y===rightEnd&&high>low)
  }
  if(y===leftEnd){
   do{
    low++
    const [x1]=vertex(low),[x2,y2]=vertex(low+1)
    leftEnd=y2
    if(y2>y){
     dl=div((x2-x1)<<8,y2-y)
     left=(x1<<8)+((dl+256)>>1)
    }else if(low>=high){
     left-=dl>>1
     right-=dr>>1
     break
    }
   }while(y===leftEnd)
  }
  if(y>leftEnd)break
  if(y>=0&&y<h){
   const a=clamp(left>>8,w-1),b=clamp(right>>8,w-1)
   draw(colour,y,Math.min(a,b),Math.max(a,b))
  }
  left+=dl;right+=dr;y++
 }
}

// GRMIX 1000D200. Consecutive equal endpoints are collapsed, then
// inclusive right and bottom edges are expanded by one before the
// ordinary half-open polygon scan. The two axes have different tests.
function scanDriver(poly,colour,w,h,draw){
 const ring=[]
 let prev
 for(const pt of poly){
  if(!prev||pt[0]!==prev[0]||pt[1]!==prev[1])ring.push(pt)
  prev=pt
 }
 if(ring.length>1&&prev[0]===ring[0][0]&&prev[1]===ring[0][1])ring.pop()
 const n=ring.length
 if(n<3){
  const [x,y]=ring[0],[u,v]=ring[n-1]
  rasterLine(x,y,1,u,v,1,(x,y)=>draw(colour,y,x,x))
  if(n===2)draw(colour,v<y?y:v,v<y?x:u,v<y?x:u)
  return
 }
 let top=0,bottom=0
 const points=[]
 for(let i=0;i<n;i++){
  const [x,y]=ring[i],[a,b]=ring[(i+n-1)%n],[u,v]=ring[(i+1)%n]
  const l=x+Number((y>=v&&y<=b)||(x>=u&&x>=a))
  const t=y+Number((x<=u&&x>=a)||(y>=v&&y>=b))
  points.push([l,t])
  if(t<points[top][1])top=i
  bottom=Math.max(t,bottom)
 }
 let l=top,r=top,x=0,u=0,dx=0,du=0
 for(let y=points[top][1];y<bottom;y++){
  while(y>=points[l][1]){
   x=points[l][0]<<8
   l=(l+1)%n
   dx=div((points[l][0]<<8)-x,points[l][1]-y)
  }
  while(y>=points[r][1]){
   u=points[r][0]<<8
   r=(r+n-1)%n
   du=div((points[r][0]<<8)-u,points[r][1]-y)
  }
  const a=x>>8,b=u>>8
  if(a>b||a<0||b>w)return
  if(a<b)draw(colour,y,a,b-1)
  x+=dx
  u+=du
 }
}

export function paintSky(w,h,{solid,edges},draw,scan=scanDriver){
 const r=w-1,t=h-1
 if(!edges.length){
  for(let y=0;y<h;y++)draw(solid,y,0,r)
  return
 }
 let a,b
 for(let i=edges.length-1;i>=0;i--){
  const {line,colour}=edges[i]
  const p=line.slice(0,2),q=line.slice(2)
  const poly=[]
  if(a){
   poly.push(a,b)
   join(poly,b,q,r,t)
  }
  poly.push(q,p)
  join(poly,p,a||q,r,t)
  scan(poly,colour,w,h,draw)
  a=p;b=q
 }
 const poly=[a,b]
 join(poly,b,a,r,t)
 scan(poly,lib.horizon.bottom,w,h,draw)
}
