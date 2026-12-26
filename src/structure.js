import {selectionGraph,instructionBodies} from './body-selection.js'
import {dims,spec} from './data.js'
import {contact} from './connections.js'
import {nearby} from './spatial.js'

// A connected type-6 model is selected as a unit. Internally, CAD
// visits its type-2 bodies in tree order. A baseplate remains a stop
// for downward traversal even when its enclosing model is taller.
const memberInfo=new WeakMap()
function members(b){
 const root=spec(b.key).root
 if(!memberInfo.has(root)){
  const rank=new Map(),plates=new Set()
  let serial=0
  function visit(node,n,plate){
   if((node.flags?.[0]&7)===2){
    n=++serial
    plate=!node.size[1]
   }
   if(plate)plates.add(node)
   rank.set(node,n)
   for(const child of node.children||[])visit(child,n,plate)
  }
  if((root.flags?.[0]&7)===6)visit(root,0,false)
  memberInfo.set(root,{rank,plates})
 }
 return memberInfo.get(root)
}
export function graph(items){
 const find=nearby(items)
 const net=new Map(items.map(b=>[b,{above:new Set(),below:new Set()}]))
 for(const low of items)for(const high of find(low)){
  if(low===high)continue
  const joint=contact(low,high)
  if(!joint)continue
  net.get(low).above.add(high)
  const links=net.get(high)
  links.below.add(low)
  const {rank,plates}=members(low)
  if(plates.has(joint.pin)&&!contact(low,high,pin=>!plates.has(pin)))(links.plates??=new Set()).add(low)
  if(rank.size)(net.get(low).up??=new Map()).set(high,rank.get(joint.pin)||0)
  const sockets=members(high).rank
  if(sockets.size)(links.down??=new Map()).set(low,sockets.get(joint.socket)||0)
 }
 const ordered=(set,order)=>new Set([...set].sort((a,b)=>order.get(a)-order.get(b)))
 for(const edges of net.values()){
  if(edges.up&&edges.above.size>1)edges.above=ordered(edges.above,edges.up)
  if(edges.down&&edges.below.size>1)edges.below=ordered(edges.below,edges.down)
 }
 return net
}
const top=b=>b.pos[1]+dims(b)[1]
function traverse(root,net,allowed,up,down,flat=false){
 // 10007c1f processes the whole frontier upwards before scanning the
 // same frontier downwards. Order matters for ties in the step builder.
 const seen=new Set([root]),queue=[root]
 const sides=up?(down?['above','below']:['above']):['below']
 for(let start=0;start<queue.length;){
  const stop=queue.length
  for(const side of sides)for(let i=start;i<stop;i++){
   for(const b of net.get(queue[i])[side]){
    if(seen.has(b)||!allowed(b)||!flat&&side==='below'&&net.get(queue[i]).plates?.has(b))continue
    seen.add(b);queue.push(b)
   }
  }
  start=stop
 }
 return seen
}
// Select / 10007900. Rectangles allow traversing a bridge and going back
// down its other side, stopping at the starting plane. Pyramids only
// travel in one direction. Colour filtering follows the traversal.
export function selection(b,items,mode,colour,net){
 if(mode==='single')return [b]
 const flat=!dims(b)[1]
 const allowed=other=>{
  if(!flat&&!dims(other)[1])return false
  if(mode==='above')return other.pos[1]>=b.pos[1]-.001
  if(mode==='below')return top(other)<=top(b)+.001
  return true
 }
 const found=[...traverse(b,net??graph(items),allowed,mode!=='down',mode!=='up',flat)]
 return mode==='colour'?found.filter(part=>colour(part)===colour(b)):found
}

// Each step reveals one selected item, including all of the internal
// parts the original viewer flags for display as a group.
export function buildingOrder(items,groups=selectionGraph(items)){
 const selected=items.flatMap(b=>groups.get(b).parts)
 return instructionBodies(selected).map(step=>step[0].item)
}
