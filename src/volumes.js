import {Vector3,Box3,Matrix4} from 'three'
import {localMatrix} from './geometry.js'
import {lib,unit} from './data.js'
import {dress} from './figures.js'
import {convexContact} from './convex.js'

const axes=[new Vector3(1,0,0),new Vector3(0,1,0),new Vector3(0,0,1)]
const zero=[0,0,0]
// A single entry in the 8192-step rotation table moves the normal
// away from the axis by more than 0.0007. Keep such small tilts.
const aligned=normals=>normals.length===3&&normals.every(n=>axes.some(v=>Math.abs(n.dot(v))>1-1e-10))
const addAxis=(list,axis)=>{
 if(axis.lengthSq()<1e-12)return
 axis.normalize()
 if(!list.some(v=>Math.abs(v.dot(axis))>.999999))list.push(axis)
}
function volume(node,points,normals,edges){
 const box=new Box3().setFromPoints(points)
 return {node,points,normals,edges,min:box.min.toArray(),max:box.max.toArray(),
  aligned:aligned(normals)}
}
function block(node,m,offset,size,implicit=false){
 const basis=axes.map(n=>n.clone().transformDirection(m))
 const box=(low,high)=>{
  const p=[]
  for(let i=0;i<8;i++)p.push(new Vector3(...offset.map((v,j)=>v+((i>>j)&1?size[j]-high:low))).applyMatrix4(m).round().multiplyScalar(1/unit))
  return volume(node,p,basis,basis)
 }
 const result=box(0,0)
 const flags=node.flags?.[0]||0
 // 10011B03 offsets the origin and subtracts six from each length
 // in property 20. The fallback at 10011C29 offsets the endpoints
 // directly. Mouse3D still picks the full box in either case.
 // LegoInit and return to Build clear 0800 on the hinge leaves
 // (1000B085). A Play pose can still have the full-size contact.
 if(flags&0x600){
  const smaller=box(3,implicit?6:3)
  if(flags&0x800)result.buildContact=smaller
  else result.contact=smaller
 }
 return result
}
export function enclosingVolume(node,matrix){
 return block(node,matrix,zero,node.size,true)
}
// The CAD traversal can give a parent several explicit test boxes.
// For example a radar's guard volumes leave open space at the back.
export function assemblyVolumes(node,matrix,size=node.size){
 if(!node.volumes)return [block(node,matrix,zero,size,true)]
 return node.volumes.filter(v=>v[0]&&v[1]&&v[2]).map(v=>block(node,matrix,v.slice(3,6),v.slice(0,3)))
}
export function selectionVolume(members,size){
 const node={size:size.map(v=>Math.round(v*unit))}
 return {node,volumes:[block(node,new Matrix4(),zero,node.size,true)],members,children:[]}
}
// AddBrick runs shape decoding twice on rotated parts. 10004880
// unturns the child with 10007420, computes VOL vertices on the
// unturned part and then swaps the CAD axes in 100051B0. The visual
// pivot can be one or more units off centre, even on a square brick.
export function cadMatrix(owner,child,grid=false,group=zero){
 const turns=-(child.rot?.[1]>>14)&3
 if(!turns&&!grid)return new Matrix4().makeTranslation(...child.pos)
 const [w,,d]=child.size
 const [px,,pz]=child.pivot||zero
 let [x,y,z]=child.pos,[width,,depth]=owner.size
 for(let i=(-turns)&3;i>0;i--){
  ;[x,z]=[depth-z-(w>>1)-pz,x+px-(d>>1)]
  ;[width,depth]=[depth,width]
 }
 if(grid){
  // 100059D0 accumulates signed half-stud and plate offsets with
  // IDIV. 100078C0 also turns the grid in integer half-studs.
  x-=x%40;y-=y%32;z-=z%40
  x+=group[0];y+=group[1];z+=group[2]
  width-=width%40;depth-=depth%40
 }
 const m=new Matrix4().makeTranslation(x,y,z)
 for(let i=0;i<turns;i++){
  m.premultiply(new Matrix4().set(0,0,-1,depth, 0,1,0,0, 1,0,0,0, 0,0,0,1))
  ;[width,depth]=[depth,width]
 }
 return m
}
function hulls(out,owner,n,m){
 const shape=lib.meshes[n.shape]
 if(shape?.hulls?.length){
  // 10006D30 uses the runtime's truncating _ftol conversion.
  const p=shape.points.map(point=>new Vector3(...point.map((v,i)=>Math.trunc(v*n.size[i]/16384))).applyMatrix4(m).round().multiplyScalar(1/unit))
  for(const data of shape.hulls){
   const normals=[],edges=[]
   const points=data.order.map(i=>p[i])
   for(const [a,b]of data.edges)addAxis(edges,points[b].clone().sub(points[a]))
   for(const [a,b,c]of data.faces){
    addAxis(normals,points[b].clone().sub(points[a]).cross(points[c].clone().sub(points[a])))
   }
   if(points.length>=4){
    const v=volume(owner,points,normals,edges)
    v.topology=data
    out.push(v)
   }
  }
 }
 for(const c of n.children||[])hulls(out,owner,c,m.clone().multiply(n===owner&&lib.meshes[c.shape]?.hulls?cadMatrix(owner,c):localMatrix(c,false)))
}
// Mouse3D bounds each VOL hull in the untransformed body's local
// coordinates. Body and ancestor rotations are applied to that box.
export function pickExtents(node,volumes=node.volumes){
 if(volumes)return volumes.filter(v=>v[0]>1&&v[1]>1&&v[2]>1)
  .map(v=>({lo:v.slice(3,6),size:v.slice(0,3)}))
 const boxes=hullExtents(node)
 return boxes.length?boxes:[{lo:zero,size:node.size}]
}
// 10016010 checks the prepared VOL hulls first. The round plate on
// the fire engine also has a wider property 20 box, used by Mouse3D.
export function shadowExtents(node){
 const boxes=hullExtents(node)
 if(boxes.length)return boxes
 if(node.volumes)return pickExtents(node)
 return node.size.every(n=>n>=2)?[{lo:zero,size:node.size}]:[]
}
function hullExtents(node){
 const boxes=[]
 hulls(boxes,node,node,new Matrix4())
 return boxes.map(({min,max})=>({
  lo:min.map(n=>Math.round(n*unit)),
  size:max.map((n,i)=>Math.round((n-min[i])*unit))
 }))
}
// Intersect / 10011640 and 10013640 use type-2 records as the terminal
// collision bodies. WLD property 20 takes priority, then the shape hulls,
// then the object's full size. Type-6 assemblies descend to their members.
export function collisionVolumes(root,transform,changes,records,pickBoxes){
 const boxes=[]
 function visit(n,parent){
  if(n.flags?.[3]&0x8200)return
  if(n.kind?.startsWith('minifig'))n=dress(n,changes)
  const m=parent.clone().multiply(localMatrix(n,parent===transform))
  // Standalone catalogue parts acquire type 2 in AddBrick. Saved
  // groups and components already carry their authored type.
  const kind=n.flags?.[0]&7
  if(kind!==2&&!(parent===transform&&kind===0)){
   // Intersct (10013640) checks each assembly on the way to a
   // body. Keep those bounds separate from the volumes used to pick
   // individual parts. The radar has its own property 20 on the root.
   const children=pickBoxes?[]:null
   for(const child of n.children||[]){
    const part=visit(child,m)
    if(part)children.push(part)
   }
   if(!children)return
   const volumes=assemblyVolumes(n,m)
   return {node:n,volumes,children}
  }
  const start=boxes.length
  const volumes=records?.get(n)||n.volumes
  let empty
  if(volumes){
   for(const v of volumes){
    // The terrain scripts disable the ramps by dropping the entire
    // plane below the floor. Wheels now follow the terrain grid.
    if(n.kind==='terrain'&&!v[1]&&v[4]<0)continue
    // Property 20 can collapse to a plane. BodiesIntersect still
    // tests it when a solid straddles that plane, e.g. a charge
    // tumbling across the lowered side of a flatbed truck. Keep
    // degenerate volumes out of picking and placement sweeps.
    if(pickBoxes&&(!v[0]||!v[1]||!v[2])){
     ;(empty??=[]).push(block(n,m,v.slice(3,6),v.slice(0,3)))
     continue
    }
    const box=block(n,m,v.slice(3,6),v.slice(0,3))
    // Mouse3D skips attribute 20 records with a dimension of one
    // unit (1000CC64). These include the walls of a vehicle's cargo
    // space and the dummy volume of a minifigure's empty hand.
    if(v[0]<=1||v[1]<=1||v[2]<=1)box.noPick=true
    boxes.push(box)
   }
  }else hulls(boxes,n,n,m)
  if(!volumes&&start===boxes.length&&n.size.every(v=>v>0))boxes.push(block(n,m,zero,n.size,true))
  if(pickBoxes){
   const region=boxes.slice(start)
   for(const volume of region)if(!volume.noPick)pickBoxes.push(volume)
   if(empty)region.push(...empty)
   // Even when a road plate is only a planar face, Mouse3D can
   // return that face and its owning ID inside a larger assembly.
   if(!volumes&&start===boxes.length&&n.size[0]&&n.size[2]){
    const plate=block(n,m,zero,n.size,true)
    pickBoxes.push(plate)
    region.push(plate)
   }
   const part={node:n,volumes:region}
   boxes.bodies.set(n.id,part)
   return part
  }
 }
 if(pickBoxes){
  boxes.bodies=new Map()
  boxes.tree=visit(root,transform)
 }else visit(root,transform)
 return boxes
}
// A Play query may re-test one piece many times per frame. Keep one
// transformed copy of the native hulls for each candidate pose.
export function moveVolume(v,m,out){
 if(!out){
  out={node:v.node,topology:v.topology,min:[0,0,0],max:[0,0,0],
   points:v.points.map(p=>p.clone()),normals:v.normals.map(n=>n.clone())}
  out.edges=v.edges===v.normals?out.normals:v.edges.map(e=>e.clone())
 }
 if(v.contact)out.contact=moveVolume(v.contact,m,out.contact)
 const min=out.min,max=out.max
 min.fill(Infinity);max.fill(-Infinity)
 for(let i=0;i<v.points.length;i++){
  const p=out.points[i].copy(v.points[i]).applyMatrix4(m).multiplyScalar(unit).round().multiplyScalar(1/unit)
  min[0]=Math.min(min[0],p.x);max[0]=Math.max(max[0],p.x)
  min[1]=Math.min(min[1],p.y);max[1]=Math.max(max[1],p.y)
  min[2]=Math.min(min[2],p.z);max[2]=Math.max(max[2],p.z)
 }
 for(let i=0;i<v.normals.length;i++)out.normals[i].copy(v.normals[i]).transformDirection(m)
 if(out.edges!==out.normals){
  for(let i=0;i<v.edges.length;i++)out.edges[i].copy(v.edges[i]).transformDirection(m)
 }
 out.aligned=aligned(out.normals)
 return out
}
// 10012650 treats exact face contact as a miss. Allow only the
// floating point residue of browser transforms between stud units.
const epsilon=1e-7
function projection(v,axis){
 let min=Infinity,max=-Infinity
 for(const p of v.points){
  const value=axis.dot(p)
  min=Math.min(min,value);max=Math.max(max,value)
 }
 return [min,max]
}
// Separating axis test. In sweep mode, solve for the highest translation
// along y where the two convex bodies touch. This also handles ramps.
export function intersection(a,b,offset,sweep=false){
 let low=-Infinity,high=Infinity
 if(!sweep){
  a=a.contact||a
  b=b.contact||b
 }
 const margin=epsilon
 for(let i=0;i<3;i++){
  const u=b.min[i]+offset[i]-a.max[i],v=b.max[i]+offset[i]-a.min[i]
  if(sweep&&i===1){low=u;high=v}
  else if(u>=-margin||v<=margin)return sweep?-Infinity:false
 }
 if(a.aligned&&b.aligned&&!a.topology&&!b.topology)return sweep?high:true
 if(!sweep)return convexContact(a,b,offset)
 const test=axis=>{
  const [a0,a1]=projection(a,axis),[b0,b1]=projection(b,axis)
  const ds=offset[0]*axis.x+offset[1]*axis.y+offset[2]*axis.z
  const u=b0+ds-a1,v=b1+ds-a0
  if(Math.abs(axis.y)<1e-6)return u<-margin&&v>margin
  const x=u/axis.y,y=v/axis.y
  low=Math.max(low,Math.min(x,y))
  high=Math.min(high,Math.max(x,y))
  return high>low+epsilon
 }
 for(const axis of a.normals)if(!test(axis))return -Infinity
 for(const axis of b.normals)if(!test(axis))return -Infinity
 const cross=new Vector3()
 for(const e of a.edges)for(const f of b.edges){
  cross.crossVectors(e,f)
  if(cross.lengthSq()>1e-9&&!test(cross.normalize()))return -Infinity
 }
 return high
}
