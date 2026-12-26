import {spec,dims,scale,sub,sum,plate,snap,keepOrder,memberOrder} from './data.js'
import {cadMatrix,collisionVolumes,intersection,selectionVolume} from './volumes.js'
import {patterns,mask,displayPoints} from './surfaces.js'
import {dress} from './figures.js'
import {turnedTree} from './parts.js'
import {localMatrix,visible} from './geometry.js'
import {Vector3,Matrix4} from 'three'
import {lib,origin,unit,bounds} from './data.js'
import {moveBy,quarterTurn} from './movement.js'
import {rememberSides} from './colours.js'
import {coverage,keepTurnCovers,floorMismatch,touchesFloor,blockedOnGrid,linkedOnGrid} from './coverage.js'
import {nearby} from './spatial.js'

const epsilon=.004
// The original meshes can deviate by one or two engine units after a
// quarter turn. Resolve each connector to the closest eighth of a stud.
const gridKey=(x,y,z)=>Math.round(x*8)+','+Math.round(y*8)+','+Math.round(z*8)
const cache=new WeakMap()
export function connectors(shape){
 if(shape.connectors)return shape.connectors
 const out={top:[],bottom:[],tubes:[]}
 for(const pattern of patterns(shape)){
  const {side,level,ops}=pattern
  if(side!=='bottom'){
   out[side].push(...displayPoints(pattern))
   continue
  }
  const points=new Map()
  for(const {op,code,x,z,w,d}of ops){
   const remove=op==='-'||code===0||code===6
   if(remove){
    for(const [key,[px,,pz]] of points)if(px>=x*40&&px<(x+w)*40&&pz>=z*40&&pz<(z+d)*40)points.delete(key)
    continue
   }
   for(let i=x+(w>1?1:0);i<x+w;i+=2)for(let j=z+(d>1?1:0);j<z+d;j+=2){
    const p=[i*40,level*32,j*40]
    points.set(i+','+j,p)
   }
  }
  out[side].push(...points.values())
 }
 shape.connectors=out
 return out
}
export function localStuds(key,rot=0,changes){
 if(changes&&spec(key).controller)return layout(key,rot,changes)

 const root=spec(key).root
 if(!cache.has(root))cache.set(root,[])
 return cache.get(root)[rot]??=layout(key,rot)
}
const adjusted=new WeakMap()
function layout(key,rot,changes){
 if(changes&&adjusted.get(changes)?.key===key&&adjusted.get(changes).rot===rot)return adjusted.get(changes)
 const source=spec(key).root
 const root=rot?turnedTree(source,rot,changes):source
 const props=rot?undefined:changes
 const result={key,rot,top:[],bottom:[],parts:[],boxes:[],surfaces:[],planes:new Map(),ceilings:new Map()}
 const transform=new Matrix4()
 function visit(node,owner,grid,group=[0,0,0]){
  if(!visible(node))return
  const isRoot=node===root
  if(node.kind?.startsWith('minifig'))node=dress(node,props)
  const member=node.original||node
  const shape=lib.meshes[node.shape]
  // 10007496 descends through a pivotless group, retaining the
  // owner's extents. 100059D0 adds these offsets before the turn.
  if(owner&&!shape&&!node.pivot&&!(node.flags?.[0]&6)){
   const shift=node.pos.map((v,i)=>group[i]+v-v%(i===1?32:40))
   for(const child of node.children||[])visit(child,owner,grid,shift)
   return
  }
  const cad=owner&&shape?.spec?cadMatrix(owner,node,true,group):localMatrix(node,isRoot)
  const plane=grid.clone().multiply(cad)
  if(shape?.spec){
   result.planes.set(member,plane)
   result.ceilings.set(member,owner?owner.size[1]-cad.elements[13]:node.size[1])
   for(const pattern of patterns(shape))if(pattern.side!=='tubes'){
    result.surfaces.push({pattern,node:member,plane})
   }
   const p=connectors(shape)
   for(const side of ['top','bottom'])for(const pt of p[side]){
    const q=new Vector3().fromArray(pt).applyMatrix4(plane).multiplyScalar(1/unit)
    const point=q.toArray().map(v=>snap(v,1/unit))
    result[side].push(point)
    result.parts.push({point,node:member,side})
   }
  }
  for(const child of node.children||[])visit(child,node,plane)
 }
 visit(root,null,transform)
 result.pickBoxes=[]
 result.boxes=collisionVolumes(root,transform,props,undefined,result.pickBoxes)
 for(const box of result.pickBoxes)if(box.node.original)box.node=box.node.original
 for(const side of ['top','bottom']){
  const seen=new Set()
  result[side]=result[side].filter(p=>{const tag=p.join(',');if(seen.has(tag))return false;seen.add(tag);return true})
 }
 if(changes)adjusted.set(changes,result)
 return result
}
const layoutOf=b=>localStuds(b.key,b.rot,b.changes)
export const studs=(b,side)=>layoutOf(b)[side].map(p=>sum(p,b.pos))
export function nearest(b,p,side='top'){
 let best=null,distance=Infinity
 for(const q of studs(b,side)){
  const d=sub(p,q)
  const score=d[0]**2+d[1]**2+d[2]**2
  if(score<distance){best=q;distance=score}
 }
 return best
}
export function overlap(a,b,axis){
 const start=a.pos[axis],other=b.pos[axis]
 return Math.min(start+dims(a)[axis],other+dims(b)[axis])-Math.max(start,other)
}
export function covers(a,b){
 return overlap(a,b,0)>epsilon&&overlap(a,b,2)>epsilon
}
// Intersct (10013390) remembers ten pairs of terminal bodies. It
// retries them from oldest to newest without the outer assembly tests.
// A hit moves that pair to the end of the list. Keep this history local
// to one selection, so copies with the same shape stay independent.
export class CollisionHistory{
 constructor(){
  this.pairs=[]
 }
 remember(a,b,x,y){
  this.last={item:a.id,b,left:x.node.id,right:y.node.id}
  this.pairs.push(this.last)
  if(this.pairs.length>10)this.pairs.shift()
  return true
 }
 // 10013600 records a contact with object zero for the floor and
 // walls. It uses a slot in the ten-entry queue, but 100133d0 never
 // retries it. Repeated boundary contacts can evict a part pair.
 boundary(){
  if(this.pairs.length){
   this.pairs.push(null)
   if(this.pairs.length>10)this.pairs.shift()
  }
 }
 retry(items){
  this.last=null
  for(const [i,pair]of this.pairs.entries()){
   if(!pair)continue
   const a=items.find(item=>item.id===pair.item)
   if(!a)continue
   const {b,left,right}=pair
   const x=layoutOf(a).boxes.bodies.get(left)
   const y=layoutOf(b).boxes.bodies.get(right)
   const hit=x&&y&&testVolumes(x,y,sub(b.pos,a.pos),a.pos[1],b.pos[1])
   if(!hit)continue
   this.pairs.splice(i,1)
   this.pairs.push(pair)
   this.last=pair
   return true
  }
  return false
 }
}
// CAD 10011640 uses X/Z only for two baseplates or when testing
// one against a container that could hold a second plate.
const raisedPlate=b=>Math.abs(b.pos[1])>epsilon&&spec(b.key).hasPlate
function testVolumes(left,right,delta,ay,by){
 const low=!left.node.size[1],flat=!right.node.size[1]
 if(low||flat){
  if(low&&Math.abs(ay+(left.volumes[0]?.min[1]||0))>epsilon||
     flat&&Math.abs(by+(right.volumes[0]?.min[1]||0))>epsilon)return true
  if(!low&&!left.children||!flat&&!right.children||ay>epsilon||by>epsilon)return false
  const p=left.volumes[0],q=right.volumes[0]
  return p&&q&&q.min[0]+delta[0]<p.max[0]-epsilon&&q.max[0]+delta[0]>p.min[0]+epsilon&&
         q.min[2]+delta[2]<p.max[2]-epsilon&&q.max[2]+delta[2]>p.min[2]+epsilon
 }
 for(const x of left.volumes)for(const y of right.volumes){
  if(intersection(x.buildContact||x,y.buildContact||y,delta))return true
 }
 return false
}
// 10013640 walks the entire stationary branch down to one terminal
// body before descending the moving selection. The order determines
// which two bodies go to the front of the next test.
function descend(a,b,left,right,delta,history){
 if(!left||!right||!testVolumes(left,right,delta,a.pos[1],b.pos[1]))return false
 if(right.children){
  for(const child of right.children)if(descend(a,b,left,child,delta,history))return true
  return false
 }
 if(left.members){
  for(const item of left.members){
   if(descend(item,b,layoutOf(item).boxes.tree,right,sub(b.pos,item.pos),history))return true
  }
  return false
 }
 if(left.children){
  for(const child of left.children)if(descend(a,b,child,right,delta,history))return true
  return false
 }
 return history?history.remember(a,b,left,right):true
}
function within(min,max,b){
 const size=dims(b)
 for(let i=0;i<3;i++){
  if(min[i]-b.pos[i]-size[i]>=2/unit||b.pos[i]-max[i]>=2/unit)return false
 }
 return true
}
function pair(a,b,boxes,history){
 if(!within(a.pos,sum(a.pos,dims(a)),b)&&(dims(a)[1]||!raisedPlate(a)))return false
 return descend(a,b,(boxes||layoutOf(a).boxes).tree,layoutOf(b).boxes.tree,sub(b.pos,a.pos),history)
}
export function collision(a,b,boxes){
 return raisedPlate(a)||raisedPlate(b)||pair(a,b,boxes)
}
// LEGOCAD 1001193f sets up five Build volumes on object zero.
// Intersct descends through the parent volumes to individual pieces.
// A dish may overhang a wall until its collision shape reaches it.
// Native integer coordinates keep touching faces on the inside.
function outside(a,boxes){
 const arena=lib.arena
 const x=Math.round(a.pos[0]*unit)+origin[0],y=Math.round(a.pos[1]*unit),z=Math.round(a.pos[2]*unit)+origin[2]
 function test(part){
  if(!part)return false
  for(const box of part.volumes){
   const {min,max}=box.buildContact||box.contact||box
   if(x+Math.round(min[0]*unit)<arena['Minimum X']||z+Math.round(min[2]*unit)<arena['Minimum Z']||
      x+Math.round(max[0]*unit)>arena['Maximum X']||z+Math.round(max[2]*unit)>arena['Maximum Z']||
      y+Math.round(min[1]*unit)<0)return !part.children||part.children.some(test)
  }
  return false
 }
 return test((boxes||layoutOf(a).boxes).tree)
}
function pieceIntersects(a,find,boxes,history){
 if(find.raised)return true
 for(const b of find(a))if(pair(a,b,boxes,history)||raisedPlate(b))return true
 if(raisedPlate(a))return true
 if(!outside(a,boxes))return false
 history?.boundary()
 return true
}
export function intersects(items,rest,find=nearby(rest),history){
 if(!items.length)return false
 if(history?.retry(items))return true
 if(items.length===1){
  const a=items[0]
  // An isolated raised plate can hit even a remote object before
  // the footprint comparison. Preserve that pair in the movement log.
  return pieceIntersects(a,!dims(a)[1]&&raisedPlate(a)?()=>rest:find,undefined,history)
 }
 if(find.raised)return true
 const {min,max,size}=bounds(items)
 const selection={pos:min}
 let root
 for(const b of find.region?.(min,max)??rest){
  if(raisedPlate(b))return true
  if(!within(min,max,b))continue
  root??=selectionVolume(memberOrder(items),size)
  if(descend(selection,b,root,layoutOf(b).boxes.tree,sub(b.pos,min),history))return true
 }
 if(items.some(raisedPlate))return true
 if(!items.some(b=>outside(b)))return false
 history?.boundary()
 return true
}
// During a change of equipment Copy Collisions has already updated
// the live body's volumes. A second invocation of the dressing script
// would lose intermediate attempts and restart the cycling logic.
export function figureCollision(b,rest){
 const find=nearby(rest)
 return (root,props)=>{
  const item={...b,changes:{SEATED:!!props.SEATED}}
  return pieceIntersects(item,find,collisionVolumes(root,new Matrix4(),undefined,undefined,[]))
 }
}
export const linkTest=(items,rest,find=nearby(rest))=>items.some(a=>floorMismatch(a)||find(a).some(b=>blocked(a,b)))?-1:0
// The baseplate branch of the import loop (913:06820) tests volume
// intersection only. It still calls Link to add the valid connections.
export const canPlace=(items,rest,find=nearby(rest))=>!intersects(items,rest,find)&&(items.some(b=>spec(b.key).hasPlate)||!linkTest(items,rest,find))
export const linkedGroup=(items,rest,find=nearby(rest))=>items.some(a=>touchesFloor(a)||find(a).some(b=>linkedOnGrid(a,b)))
// The native link test (10008810) compares both surface types at each
// overlapping half-stud coordinate. A type-4 socket takes either a stud
// or an interior anti-stud position. A rim may block an otherwise good fit.
function surfaceMap(data){
 if(data.cells)return data.cells
 const top=new Map(),bottom=[]
 for(const {pattern,node,plane}of data.surfaces){
  for(const cell of mask(pattern)){
   const p=new Vector3().fromArray(cell).applyMatrix4(plane).multiplyScalar(1/unit)
   const point=p.toArray().map(v=>snap(v,.025))
   const entry={point,node,code:cell[3]}
   if(pattern.side==='bottom'){bottom.push(entry);continue}
   const key=gridKey(...point)
   const old=top.get(key)
   if(!old||old.code===255||cell[3]===5)top.set(key,entry)
  }
 }
 return data.cells={top,bottom}
}
export function contact(low,high,accept){
 if(!covers(low,high)||overlap(low,high,1)<-.05)return
 const pins=surfaceMap(layoutOf(low)).top
 if(!pins.size)return
 const d=sub(high.pos,low.pos)
 for(const {point,node,code}of surfaceMap(layoutOf(high)).bottom){
  const match=pins.get(gridKey(point[0]+d[0],point[1]+d[1],point[2]+d[2]))
  if(!match)continue
  if(code===4&&match.code!==255&&(!accept||accept(match.node,node))){
   return {pin:match.node,socket:node,point:sum(point,high.pos)}
  }
 }
}
export function blocked(a,b){return covers(a,b)&&overlap(a,b,1)>-plate&&blockedOnGrid(a,b)}
export function linked(a,b){
 if(a.link&&a.link===b.link)return true
 return !!(contact(a,b)||contact(b,a))
}
export function connected(item,all){
 const queue=[item],seen=new Set(queue)
 const find=nearby(all)
 for(const current of queue){
  for(const other of find(current)){
   if(!seen.has(other)&&linked(current,other)){
    seen.add(other);queue.push(other)
   }
  }
 }
 return queue
}
export function translate(group,delta){
 return keepOrder(group,group.map(b=>({...b,pos:sum(b.pos,delta).map(v=>Math.round(v*10000)/10000+0)})))
}
export function settle(group,rest){
 let y=-Infinity
 for(const b of group){
  y=Math.max(y,-b.pos[1])
  const left=layoutOf(b).boxes
  for(const other of rest){
   if(!covers(b,other)||!dims(other)[1])continue
   const right=layoutOf(other).boxes
   const delta=sub(other.pos,b.pos)
   if(!left.length||!right.length){
    y=Math.max(y,delta[1]+dims(other)[1])
    continue
   }
   if(delta[1]+dims(other)[1]<y-epsilon)continue
   for(const part of left)for(const surface of right){
    y=Math.max(y,intersection(part,surface,delta,true))
   }
  }
 }
 const plates=Math.ceil((y-epsilon)/plate)*plate
 return translate(group,[0,Math.abs(plates-y)<.03?plates:y,0])
}
// RotBrick and MoveBy descend to the first rotation record in a group.
// When Unlink keeps the complete parent of a kit (Select mode 7),
// RotBrick and MoveBy use the first child of that WLD record. A new
// parent receives one part at the front for each entry in the selection.
function direction(group){
 const b=memberOrder(group)[0]
 let n=spec(b.key).root,body=true
 while(n&&!n.pivot&&!n.rot){
  body=!!(n.flags?.[0]&4)
  n=n.children?.[0]
 }
 // A body rotates its box and pivot. Only a shape below a body
 // accumulates a new heading (10005060 and 10007420).
 return ((n?.rot?.[1]||0)>>14)+(!body&&n?b.rot:0)&3
}
const native=p=>p.map((v,i)=>Math.round(v*unit)+origin[i])
export function move(group,rest,delta,history=new CollisionHistory()){
 const find=nearby(rest)
 const start=native(bounds(group).min)
 const apply=p=>translate(group,scale(sub(p,start),1/unit))
 const result=moveBy(start,direction(group),delta,p=>{
  const candidate=apply(p)
  return intersects(candidate,rest,find,history)?1:linkTest(candidate,rest,find)?2:0
 })
 return result.every((v,i)=>v===start[i])?group:apply(result)
}
// CAD visits the contacts in the order the parts entered the world,
// which can differ from both Ctrl selection and the Unlink tree.
function sceneOrder(group,scene){
 if(!scene||group.length<2)return group
 const parts=new Map(group.map(b=>[b.id,b]))
 const ordered=[]
 for(const b of scene)if(parts.has(b.id))ordered.push(parts.get(b.id))
 return ordered.length===group.length?ordered:group
}
export function rotate(group,masks,scene){
 const order=sceneOrder(group,scene)
 masks??=coverage(order)
 const {min,size}=bounds(group)
 const corner=quarterTurn(native(min),scale(size,unit).map(Math.round),direction(group))
 const base=scale(sub(corner,origin),1/unit)
 const turned=group.map(b=>{
  const [x,y,z]=sub(b.pos,min)
  const pos=sum(base,[size[2]-z-dims(b)[2],y,x]).map(v=>Math.round(v*10000)/10000+0)
  const next={...b,rot:(b.rot+3)%4,pos}
  // Four turns restore the facing but can refresh saved collision boxes.
  if(spec(b.key).parts.some(n=>n.volumes))next.turned=true
  delete next.studCovers
  return rememberSides(next,masks.get(b))
 })
 if(group.length>1){
  const prior=new Map(group.map(b=>[b.id,masks.get(b)]))
  keepTurnCovers(sceneOrder(turned,order),prior)
 }
 return keepOrder(group,turned)
}
