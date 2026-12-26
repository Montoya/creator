import {spec,unit} from './data.js'
import {paintOf,bodyColour} from './colours.js'
import {connectionBodies} from './coverage.js'
import {preparePart} from './parts.js'
import {localPoint} from './numeric.js'

// 10007F90 climbs one parent at a time. A hinge in a house brings in
// the rest of that hinge before the other components of the house.
export function selectionGraph(items,{grid=false,onBlock}={}){
 const groups=connectionBodies(items,onBlock)
 for(const [item,group]of groups){
  const nodes=new Map()
  for(const part of group.parts){
   const {node,pos}=part.body
   Object.assign(part,{item,id:node.id,height:node.size[1]})
   nodes.set(node.id,part)
   // Play keeps the original half-stud and plate coordinates for Link(2).
   // Build also needs full positions and colours for Select and BuildIns.
   if(grid)continue
   const source=node.original||node
   const profile=bodyColour(source)
   const colour=paintOf(item,profile)??profile.current
   const [x,y,z]=item.pos.map((v,i)=>Math.round(v*unit)+pos[i])
   Object.assign(part,{colour,x,y,z})
  }
  group.nodes=nodes
  const visit=(node,parent)=>{
   const part=nodes.get(node.id)
   if(part){
    part.parent=parent
    if(parent)parent.members.push(part)
    return
   }
   const container={members:[],parent}
   for(const child of node.children||[])visit(child,container)
   if(parent)parent.members.push(...container.members)
  }
  visit(spec(item.key).root,null)
 }
 return groups
}

// A pick on the hat and one on the feet refer to the same editable
// item, but start at different heights and can have different colours.
export function selectParts(item,items,mode,node,net){
 if(mode==='single')return [item]
 const groups=net??selectionGraph(items)
 const group=groups.get(item)??groups.get(items.find(b=>b.id===item.id))
 if(!group?.parts.length)return []
 return owners(selectBodies(group.nodes.get(node?.id)??group.parts[0],mode))
}

function* siblings(body){
 for(let parent=body.parent;parent;parent=parent.parent)yield* parent.members
}

// CAD Select 10007900 uses individual type-2 bodies. The order in
// which they enter the result affects group turns and colour cycling.
export function selectBodies(first,mode,removed){
 const found=new Set(),queue=[]
 function add(body){
  if(found.has(body)||removed?.has(body))return
  found.add(body)
  queue.push(body)
  for(const member of siblings(body))if(!found.has(member)&&!removed?.has(member)){
   found.add(member)
   queue.push(member)
  }
 }
 add(first)
 if(mode!=='single'){
  const sides=mode==='up'?['above']:mode==='down'?['below']:['above','below']
  for(let start=0;start<queue.length;){
   const stop=queue.length
   for(const side of sides)for(let i=start;i<stop;i++){
    for(const next of queue[i][side]){
     if(found.has(next)||!next.height&&first.height)continue
     if(mode==='above'&&next.y<first.y)continue
     if(mode==='below'&&next.y+next.height>first.y+first.height)continue
     add(next)
    }
   }
   start=stop
  }
 }
 if(mode==='colour'){
  const matches=queue.filter(v=>v.colour===first.colour)
  const result=new Set(matches)
  for(const body of matches)for(const member of siblings(body))result.add(member)
  return [...result]
 }
 return queue
}

export function owners(bodies){
 return [...new Set(bodies.map(t=>t.item))]
}

// 10009610 removes the highest free body, then climbs its type-6
// parents. BuildIns reads the list backwards. The 0x8000 entries
// immediately after the chosen body all appear in that same step.
export function instructionBodies(selected){
 const remaining=new Set(selected),removed=new Set(),taken=[]
 const priority=(a,b)=>b.y+b.height-a.y-a.height||a.x-b.x||a.z-b.z
 const free=(body,scope)=>!body.above.some(other=>scope.has(other)&&!removed.has(other))
 const component=body=>new Set(selectBodies(body,'group',removed))
 function remove(scope){
  const sorted=[...scope].sort(priority)
  let start=0
  while(remaining.size){
   while(start<sorted.length&&!remaining.has(sorted[start]))start++
   if(start===sorted.length)return
   let next
   for(let i=start;i<sorted.length;i++){
    const b=sorted[i]
    if(remaining.has(b)&&free(b,scope)){next=b;break}
   }
   // Cycles fall back to the first remaining body in selection order.
   next??=[...scope].find(b=>remaining.has(b))
   const step=[],links=[]
   function take(body){
    if(!remaining.delete(body))return
    removed.add(body)
    step.push(body)
    links.push(...body.below)
    if(body!==next)links.push(...body.above)
   }
   take(next)
   for(const body of siblings(next))take(body)
   taken.push(step.reverse())
   const supports=links.filter(b=>scope.has(b)&&!removed.has(b))
   if(supports.length<2)continue
   const first=component(supports[0])
   if(supports.every(b=>first.has(b)))continue
   // A bridge separated two groups. Finish every free branch in
   // contact order, excluding previously removed bodies from Select.
   for(const body of supports)if(!removed.has(body)&&free(body,remaining))remove(component(body))
  }
 }
 remove(new Set(selected))
 return taken.reverse()
}

// StrucDim 1000C060 selects with mode 5 and asks the viewer for
// the absolute position of all eight corners of every type-2 body.
// The saved container bounds can include space above a seated figure.
const envelopes=new WeakMap()
const zero=[0,0,0]
function bodyBoxes(item){
 if(envelopes.has(item))return envelopes.get(item)
 const boxes=new Map()
 const visit=(node,parent)=>{
  const degrees=node.rot?.map(v=>v*360/65536)
  const absolute=p=>parent(localPoint(p,node.pos,node.pivot||zero,degrees))
  if((node.flags?.[0]&7)!==2){
   for(const child of node.children||[])visit(child,absolute)
   return
  }
  const min=[Infinity,Infinity,Infinity],max=[-Infinity,-Infinity,-Infinity]
  for(let k=0;k<8;k++){
   const p=absolute(node.size.map((v,i)=>k&(1<<i)?v:0))
   for(let i=0;i<3;i++){
    min[i]=Math.min(min[i],p[i])
    max[i]=Math.max(max[i],p[i])
   }
  }
  boxes.set(node.id,{min,max})
 }
 visit(preparePart(item,zero),p=>p)
 envelopes.set(item,boxes)
 return boxes
}
export function structureBox(item,items,node,groups=selectionGraph(items)){
 const group=groups.get(item)
 const picked=group?.nodes.get(node?.id)??group?.parts[0]
 if(!picked)return
 const min=[Infinity,Infinity,Infinity],max=[-Infinity,-Infinity,-Infinity]
 for(const body of selectBodies(picked,'group')){
  const box=bodyBoxes(body.item).get(body.id)
  for(let i=0;i<3;i++){
   min[i]=Math.min(min[i],box.min[i])
   max[i]=Math.max(max[i],box.max[i])
  }
 }
 return {min:min.map(v=>v/unit),size:max.map((v,i)=>(v-min[i])/unit)}
}
