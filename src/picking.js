// Mouse3D(3) traverses type-2 bodies. It uses the native pick boxes,
// independently of the visible shell and of the contact solver's hulls.
import {currentDisplay} from './display-tree.js'
import {pickExtents} from './volumes.js'
import {collisionProgram} from './chassis.js'
import {absolutePoint,movingPath} from './play-target.js'
import {localStuds} from './connections.js'
import {boxPoint,corners,orientedPoint,distantPoint} from './projection.js'
import {lib,origin,unit} from './data.js'

const normals=[null,[0,-1,0],[0,0,-1],[-1,0,0],[1,0,0],[0,0,1],[0,1,0],[0,0,0]]
const measure=p=>p.map(x=>Math.round(x*unit))
const toWorld=p=>p.map((v,i)=>(v-origin[i])/unit)
const plus=(a,b)=>[a[0]+b[0],a[1]+b[1],a[2]+b[2]]
const layouts=new WeakMap()

// RotBrick swaps the extents of a body on each quarter turn. A rotation
// authored *inside* it is kept. Its face number is local to the box.
// The CAD corner indices use X,Z,Y while collisionVolumes uses X,Y,Z.
const order=[0,1,4,5,2,3,6,7]
function pickBox(body){
 const lo=measure(body.min)
 const size=measure(body.max).map((v,i)=>v-lo[i])
 // 1000CAA0 bounds each SHP hull in object space. 1000CBFB uses
 // the explicit property 20 rectangles directly.
 if(!body.aligned&&body.edges===body.normals){
  const vertices=order.map(i=>measure(body.points[i].toArray()))
  return {lo,size,vertices,node:body.node}
 }
 return {lo,size,node:body.node}
}
function layout(b){
 const item=localStuds(b.key,b.rot,b.changes)
 if(layouts.has(item))return layouts.get(item)
 const boxes=item.pickBoxes.map(pickBox)
 const lo=[Infinity,Infinity,Infinity],hi=[-Infinity,-Infinity,-Infinity]
 for(const box of boxes)for(let i=0;i<3;i++){
  lo[i]=Math.min(lo[i],box.lo[i])
  hi[i]=Math.max(hi[i],box.lo[i]+box.size[i])
 }
 const result={boxes,lo,hi}
 layouts.set(item,result)
 return result
}
function outside(eye,ray,base,lo,hi){
 let near=0,far=Infinity
 for(let i=0;i<3;i++){
  const v=base[i]-eye[i]
  if(!ray[i]){
   if(v+lo[i]>0||v+hi[i]<0)return true
   continue
  }
  const a=(v+lo[i])/ray[i],b=(v+hi[i])/ray[i]
  near=Math.max(near,Math.min(a,b))
  far=Math.min(far,Math.max(a,b))
  if(near>far)return true
 }
 return false
}
// 1000D1B0 initialises the distance using the excluded object's size.
// The six root faces are visited from inside only when nothing else
// was hit. Face 7 is the unnormalised ray at the original distance.
const limitSq=size=>size?Math.fround(Math.fround(30*Math.hypot(...size))**2):Infinity
function fallback(eye,ray,limit,size){
 const a=lib.arena
 const room=corners([a['Minimum X'],0,a['Minimum Z']],
  [a['Maximum X']-a['Minimum X'],2147483647,a['Maximum Z']-a['Minimum Z']])
 const hit=orientedPoint(eye,ray,room,true)
 if(hit&&hit.distanceSq<limit)return hit
 if(size)return {face:7,point:distantPoint(eye,ray,size)}
}
export function pick({eye,ray},items,omit,extent){
 const size=extent&&measure(extent)
 let nearest=limitSq(size),found
 const excluded=new Set(omit)
 for(const b of items){
  // The high-rise backdrops can intercept the ray beyond the arena.
  // Navigation decides whether the chosen object is editable.
  if(excluded.has(b.id))continue
  const base=plus(origin,measure(b.pos))
  const {lo,hi,boxes}=layout(b)
  if(boxes.length>1&&outside(eye,ray,base,lo,hi))continue
  for(const box of boxes){
   const hit=box.vertices?orientedPoint(eye,ray,box.vertices.map(p=>plus(p,base))):boxPoint(eye,ray,plus(box.lo,base),box.size)
   if(hit&&hit.distanceSq<nearest){
    found={...hit,brick:b,info:{node:box.node}}
    nearest=hit.distanceSq
   }
  }
 }
 found??=fallback(eye,ray,nearest,size)
 if(!found)return {}
 const normal=normals[found.face]
 return {...found,point:toWorld(found.point),normal,normalY:normal[1]}
}

// The DLL walks the new WLD order after LegoMode has grouped the
// plates and re-parented articulated parts. Use the same records that
// feed the viewer. A pose may have several independent type-2 bodies.
const localBoxes=new WeakMap()
function movingBodies(display,play){
 const bodies=[]
 function visit(r,parents,root,brick,pose){
  if(r.binding){
   root=r
   brick=r.binding.mesh.userData.brick
   pose=play.poses.get(brick.id)
  }
  const path=[r,...parents]
  const type=r.node.flags?.[0]&7
  if(brick&&(type===2||root===r&&!type)){
   const node=r.range.node
   const terrain=node.kind==='terrain'&&collisionProgram(node)
   const volumes=terrain?.volumes||pose?.collisionRecords?.get(node)
   let boxes
   if(volumes)boxes=pickExtents(r.node,volumes)
   else{
    boxes=localBoxes.get(r.node)
    if(!boxes)localBoxes.set(r.node,boxes=pickExtents(r.node))
   }
   bodies.push({path,root,node,brick,pose,boxes})
   return
  }
  for(const c of r.children)visit(c,path,root,brick,pose)
 }
 for(const r of display.roots)visit(r,[])
 return bodies
}
function rotated(r){return r.rot&&(r.rot[0]|r.rot[1]|r.rot[2])}

// SCL 100 and 196 exclude one object to begin a vertical drag. A
// catalogue node can occur on several vehicles. Skip only this copy.
export function movingTarget({eye,ray},play,exclude){
 const display=currentDisplay(play.scene)
 const bodies=display.pickBodies??=movingBodies(display,play)
 const rotations=new Map()
 const skipped=exclude?.node
 const size=skipped&&bodies.find(b=>b.pose===exclude.pose&&b.node===skipped)?.path[0].size||skipped?.size
 let nearest=limitSq(size),found
 for(const body of bodies){
  const {root,node,brick,pose,boxes}=body
  if(skipped&&pose===exclude.pose&&body.path.some(r=>r.range?.node===skipped))continue
  const path=movingPath(body.path,pose,root)
  const base=path.some(rotated)?null:absolutePoint(path,[0,0,0],rotations)
  for(const box of boxes){
   const hit=base?boxPoint(eye,ray,plus(base,box.lo),box.size):
    orientedPoint(eye,ray,corners(box.lo,box.size).map(p=>absolutePoint(path,p,rotations)))
   if(hit&&hit.distanceSq<nearest){
    nearest=hit.distanceSq
    found={...hit,pose,brick,info:{node}}
   }
  }
 }
 found??=fallback(eye,ray,nearest,size)
 if(!found)return {}
 return {...found,point:toWorld(found.point)}
}
