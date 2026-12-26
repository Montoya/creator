// Convex contact in Creator.vrt's CAD DLL. 10012810 first tests the
// usable face planes. It then looks for the closest pair of features
// and checks the plane through that pair. Vertices are integral, but
// arguments passed between these stages occupy single precision slots.
import {unit} from './data.js'

const f=Math.fround
const box={
 order:[0,1,4,5,2,3,6,7],
 edges:[[0,1],[0,2],[0,4],[3,1],[3,2],[3,7],[1,5],[2,6],[4,5],[4,6],[7,5],[7,6]],
 faces:[[0,4,1],[0,1,2],[0,2,4],[7,6,3],[7,3,5],[7,5,6]]
}
// Reuse two scratchpads across queries, including a whole train of
// vehicles against a row of obstacles. No per-edge allocations.
function scratch(){return {vertices:[],edges:[],count:0}}
const left=scratch(),right=scratch()
const diff=(v,a,b)=>{
 v[0]=a[0]-b[0];v[1]=a[1]-b[1];v[2]=a[2]-b[2]
 return v
}
function setup(s,body,origin,offset){
 const topology=body.topology||box
 const {order,edges}=topology
 s.faces=topology.faces
 s.count=order.length
 s.length=edges.length
 const ox=origin.x*unit-(offset?offset[0]*unit:0)
 const oy=origin.y*unit-(offset?offset[1]*unit:0)
 const oz=origin.z*unit-(offset?offset[2]*unit:0)
 for(let i=0;i<s.count;i++){
  const p=body.points[body.topology?i:order[i]],v=s.vertices[i]??=[0,0,0]
  v[0]=Math.round(p.x*unit-ox)
  v[1]=Math.round(p.y*unit-oy)
  v[2]=Math.round(p.z*unit-oz)
 }
 for(let i=0;i<edges.length;i++){
  const e=s.edges[i]??={v:[0,0,0]}
  e.start=s.vertices[edges[i][0]]
  diff(e.v,s.vertices[edges[i][1]],e.start)
 }
}
const u=[0,0,0],v=[0,0,0],n=[0,0,0],d=[0,0,0],tmp=[0,0,0]
const cross=(out,a,b)=>{
 out[0]=f(a[1]*b[2]-a[2]*b[1])
 out[1]=f(a[2]*b[0]-a[0]*b[2])
 out[2]=f(a[0]*b[1]-a[1]*b[0])
 return out
}
const dot=(a,b)=>a[0]*b[0]+a[1]*b[1]+a[2]*b[2]
const side=(p,n,o)=>f(f((p[0]-o[0])*n[0]+(p[1]-o[1])*n[1])+(p[2]-o[2])*n[2])
function separate(a,b){
 for(const plane of a.faces){
  const p=a.vertices[plane[0]]
  diff(u,a.vertices[plane[1]],p)
  diff(v,a.vertices[plane[2]],p)
  // 100128B7 skips a coincident pair of face vertices.
  if(!(u[0]||u[1]||u[2])||!(v[0]||v[1]||v[2]))continue
  cross(n,u,v)
  let i=0
  while(i<b.count&&side(b.vertices[i],n,p)>=0)i++
  if(i===b.count)return true
 }
 return false
}

const normal=[0,0,0],point=[0,0,0]
const copy=(a,b)=>{a[0]=b[0];a[1]=b[1];a[2]=b[2]}
function nearestEdges(a,b){
 let best=1e36
 for(let i=0;i<a.length;i++){
  const {start:p,v:x}=a.edges[i]
  for(let j=0;j<b.length;j++){
   const {start:q,v:y}=b.edges[j]
   cross(n,x,y)
   const den=f(dot(n,n))
   if(den<=1e-10)continue
   diff(d,q,p)
   const tx=f(dot(cross(tmp,d,y),n)/den)
   if(tx<0||tx>1)continue
   const ty=f(dot(cross(tmp,d,x),n)/den)
   if(ty<0||ty>1)continue
   for(let k=0;k<3;k++){
    tmp[k]=f(q[k]+ty*y[k])
    v[k]=f(p[k]+tx*x[k]-tmp[k])
   }
   const r=dot(v,v)
   if(r<best){
    best=f(r)
    copy(point,tmp)
    copy(normal,n)
   }
  }
 }
 return best
}
function verticesToEdges(a,b,best){
 for(let i=0;i<a.length;i++){
  const {start:p,v:x}=a.edges[i]
  const den=dot(x,x)
  if(!den)continue
  for(let j=0;j<b.count;j++){
   const q=b.vertices[j]
   const t=Math.max(0,Math.min(1,f(dot(x,diff(d,q,p)))/den))
   for(let k=0;k<3;k++)v[k]=f(p[k]+t*x[k]-q[k])
   const r=dot(v,v)
   if(r<best){
    best=f(r)
    copy(normal,v)
    copy(point,q)
   }
  }
 }
 return best
}
export function convexContact(a,b,offset){
 const origin=a.points[0]
 setup(left,a,origin)
 setup(right,b,origin,offset)
 if(separate(left,right)||separate(right,left))return false
 normal.fill(0)
 const best=verticesToEdges(left,right,nearestEdges(left,right))
 verticesToEdges(right,left,best)
 if(!normal[0]&&!normal[1]&&!normal[2])return true
 let prev=0
 for(let i=0;i<2;i++){
  const body=i?right:left
  for(let j=0;j<body.count;j++){
   const value=side(body.vertices[j],normal,point)
   if((value<0&&prev>0)||(value>0&&prev<0))return true
   if(value)prev=value
  }
  prev=-prev
 }
 return false
}
