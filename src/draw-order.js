// SS3DLEGO 419BE0. Sort each sibling list from far to near, using
// eye-relative axis-aligned bounds. A conflicting pair can request a
// depth buffer without changing the order of the rest of the scene.
import {OrderIndex} from './order-index.js'
export const DEPTH=4,GLASS=8
const index=new OrderIndex()

function closer(a,b,c,d){
 if((a^b)<0)return true
 if((c^d)<0)return false
 if((a^c)<0)return false
 if(a<0)return b===d?a>c:b>d
 return a===c?b<d:a<c
}

// 41A900 reduces each product to signed 16-bit factors. Keep both
// signed shifts, including the rounding of negative coordinates.
function separate(a,b,c,d){
 let k=Math.abs(a)|Math.abs(b)
 if(k>32767){
  const count=17-Math.clz32(k)
  a>>=count;b>>=count
 }
 k=c|d
 if(k>32767){
  const count=17-Math.clz32(k)
  c>>=count;d>>=count
 }
 return a*d>b*c
}

function intersects(x0,x1,y0,y1,u0,u1,v0,v1){
 let a,b,c,d,p,q,r,s
 if(x1<=0){
  const near=Math.min(u1,0)
  a=y0;b=y1;p=v0;q=v1
  c=y0<0?-x1:-x0;d=y1<0?-x0:-x1
  r=v0<0?-near:-u0;s=v1<0?-u0:-near
 }else if(x0>=0){
  const near=Math.max(u0,0)
  a=y0;b=y1;p=v0;q=v1
  c=y0<0?x0:x1;d=y1<0?x1:x0
  r=v0<0?near:u1;s=v1<0?u1:near
 }else if(y1<=0){
  const near=Math.min(v1,0)
  a=x0;b=x1;p=u0;q=u1
  c=d=-y1;r=u0<0?-near:-v0;s=u1<0?-v0:-near
 }else{
  const near=Math.max(v0,0)
  a=x0;b=x1;p=u0;q=u1
  c=d=y0;r=u0<0?near:v1;s=u1<0?v1:near
 }
 if(c<0){c=-c;a=-a}
 if(d<0){d=-d;b=-b}
 if(r<0){r=-r;p=-p}
 if(s<0){s=-s;q=-q}
 return !separate(a,q,c,s)&&!separate(p,b,r,d)
}

function overlap(a,b){
 const x=(a[0]^a[1])<0
 const y=(a[2]^a[3])<0
 const z=(a[4]^a[5])<0
 return ((x&&z)||intersects(a[0],a[1],a[4],a[5],b[0],b[1],b[4],b[5]))&&
 ((y&&z)||intersects(a[2],a[3],a[4],a[5],b[2],b[3],b[4],b[5]))&&
 ((x&&y)||intersects(a[2],a[3],a[0],a[1],b[2],b[3],b[0],b[1]))
}

function distance(a){
 return Math.abs((a[0]+a[1])>>1)+Math.abs((a[2]+a[3])>>1)+Math.abs((a[4]+a[5])>>1)
}

// 41A2F0. Bit zero requests that B come before A. Bit one means
// the boxes intersect: use depth testing for both display records.
export function orderPair(first,second){
 // 41A32D skips two display records for the same WLD object.
 if(first.source&&first.source===second.source)return 0
 const a=first.bounds,b=second.bounds
 let split=false
 for(let i=0;i<6;i+=2){
  if(a[i]<b[i+1]&&b[i]<a[i+1])continue
  if(!closer(a[i],a[i+1],b[i],b[i+1]))return 0
  split=true
 }
 if(split)return +overlap(a,b)
 if(!(first.flags&GLASS))return 2
 return !(second.flags&GLASS)||distance(b)>distance(a)?3:2
}

export function sortDisplay(list,depth=false,indexed=list.length>=144){
 const n=list.length
 if(depth&&indexed){
  let glass=false
  for(let i=0;i<n;i++){
   const a=list[i]
   a.flags|=DEPTH
   a.done=true
   if(a.flags&GLASS)glass=true
  }
  if(!glass)return list
 }
 if(indexed&&n>1&&index.sort(list,depth,orderPair))return list
 for(let i=0;i<n;i++){
  const a=list[i]
  a.done=false
  if(depth)a.flags|=DEPTH
 }
 for(let i=0;i<n;i++){
  const a=list[i]
  if(a.done)continue
  let pos=i
  for(let j=i+1;j<n;j++){
   const b=list[j]
   if(a.flags&b.flags&DEPTH&&!((a.flags|b.flags)&GLASS))continue
   const rel=orderPair(a,b)
   if((rel&2)||((rel&1)&&b.done)){
    a.flags|=DEPTH
    b.flags|=DEPTH
   }
   if((rel&1)&&!b.done){
    for(let k=j;k>pos;k--)list[k]=list[k-1]
    list[pos++]=b
   }
  }
  a.done=true
  if(pos!==i)i--
 }
 return list
}
