// Unlink (10008F90) leaves an exact parent in place, including a
// partially dismantled earlier group. Otherwise 10008BC0 adopts each
// selected piece at the front of a new parent. The selection itself
// stays in traversal order for the next Ctrl click and for Undo.
import {lib,assemblyOf,memberMatches,orderedSelection,dims,unit,sub,scale} from './data.js'
import {contactOrder} from './coverage.js'
import {occupiedSlots,parentSlot,handleAt} from './handles.js'

// WrapAssembly (10018170) recalculates the bounds of the remaining
// children. Store relative integer positions, not nested mesh copies.
function wrap(parts,source){
 const lo=[Infinity,Infinity,Infinity],hi=[-Infinity,-Infinity,-Infinity]
 const children=parts.map(b=>{
  const pos=scale(b.pos,unit).map(Math.round)
  const size=scale(dims(b),unit).map(Math.round)
  for(let k=0;k<3;k++){
   lo[k]=Math.min(lo[k],pos[k])
   hi[k]=Math.max(hi[k],pos[k]+size[k])
  }
  return {partKey:b.key,pos,...b.rot&&{turn:b.rot}}
 })
 for(const child of children)child.pos=sub(child.pos,lo)
 let pivot=source?.pivot
 if(pivot&&source.children?.length)pivot=sumOffset(pivot,children[0].pos,source.children[0].pos)
 return {id:source?.id??0,...source?.viewerSlot!=null&&{viewerSlot:source.viewerSlot},
  ...source?.liveSlot!=null&&{liveSlot:source.liveSlot},
  ...source?.objectName!=null&&{objectName:source.objectName},
  ...source?.initialPosition&&{initialPosition:true},...pivot&&{pivot},
  flags:source?.flags??[4,16384,0,0,0],size:sub(hi,lo),children}
}

const sumOffset=(origin,after,before)=>origin.map((x,k)=>x+after[k]-before[k])

export class SelectionOrder{
 constructor(detached){
  this.detached=detached
  this.owners=new Map()
  this.parents=new WeakMap()
  this.serial=0
 }
 group(ids,source,rank=0,updated=ids.length>1){
  if(!ids.length)return
  this.cached=null
  if(updated)this.changed=true
  this.parents.set(ids,{source,rank,updated})
  for(const id of ids)this.owners.set(id,ids)
 }
 incomingRank(){return -++this.serial}
 insert(ids,source){
  // A LoadBrick root enters at the head of the world, even when it
  // already wraps several children. SaveWorld later reverses roots.
  this.group(ids,source,this.incomingRank(),true)
 }
 // LegoMode changes the order in the viewer even when the user never
 // touched the selection. Store that order outside the undo snapshots.
 fromPlay(model,roots){
  const items=new Map(model.map(b=>[b.id,b]))
  this.refresh(model)
  for(const {ids,source} of roots){
   const parts=ids.map(id=>items.get(id))
   const parent=source&&wrap(parts,source)
   this.group(ids,parent,++this.serial,true)
  }
 }
 slot(id){
  return this.parents.get(this.owners.get(id))?.rank||0
 }
 source(id){
  return this.parents.get(this.owners.get(id))?.source
 }
 retain(parent,remaining){
  if(!remaining.length)return
  const {source,rank}=this.parents.get(parent)||{}
  let old=source??(parent.length>1?{}:null)
  if(source?.pivot){
   const keep=new Set(remaining)
   old={...source,children:source.children.filter((_,i)=>keep.has(parent[i]))}
  }
  this.group(remaining,old,rank,true)
 }
 refresh(model){
  if(this.model===model)return
  const prior=this.model
  this.model=model
  this.cached=null
  // Lifts, turns and their undo records keep the same IDs in place.
  // Only the replaced records change in the selection lookup.
  if(prior?.length===model.length&&this.owners.size===model.length&&
     model.every((b,i)=>b.id===prior[i].id)){
   for(let i=0;i<model.length;i++){
    if(prior[i]!==model[i])this.byId.set(model[i].id,model[i])
   }
   return
  }
  // The selection and the display order need the same ID lookup.
  // Rebuild it once per immutable construction, including Undo.
  const keep=this.byId=new Map()
  for(const b of model)keep.set(b.id,b)
  const split=new Set()
  for(const [id,parent]of this.owners){
   if(keep.has(id))continue
   this.owners.delete(id)
   split.add(parent)
  }
  for(const parent of split)this.retain(parent,parent.filter(id=>keep.has(id)))
  for(let i=0;i<model.length;i++){
   const first=model[i]
   if(this.owners.has(first.id))continue
   const children=assemblyOf(first)?.children
   if(children&&children.every((child,j)=>{
    const item=model[i+j]
    return item&&!this.owners.has(item.id)&&memberMatches(child,item)
   }))this.group(model.slice(i,i+children.length).map(b=>b.id),assemblyOf(first),0,false)
   else this.group([first.id])
  }
 }
 // 10008BC0 creates the parent before detaching the first child.
 // Include the old parents here even when the move empties them.
 newParent(model){
  if(!lib.viewer)return null
  const used=occupiedSlots(model,false,this.detached?.())
  for(const owner of new Set(this.owners.values())){
   const slot=parentSlot(this.parents.get(owner)?.source)
   if(slot!=null)used.add(slot)
  }
  let viewerSlot=0
  while(used.has(viewerSlot))viewerSlot++
  return {viewerSlot,objectName:handleAt(viewerSlot)}
 }
 unlink(model,ids){
  this.refresh(model)
  if(!ids.length)return []
  const existing=this.owners.get(ids[0])
  if(existing?.length===ids.length&&ids.every(id=>this.owners.get(id)===existing))return existing
  const source=ids.length>1?this.newParent(model):null
  const remove=new Set(ids)
  for(const prior of new Set(ids.map(id=>this.owners.get(id)))){
   if(prior)this.retain(prior,prior.filter(id=>!remove.has(id)))
  }
  const order=ids.slice().reverse()
  this.group(order,source,(order.length===1?-1:1)*++this.serial,true)
  return order
 }
 // The viewer sees a different list from the SCL selection. A single
 // detached brick moves to the front of the world (10009290). A new
 // parent is created at the end (10008BC0). Keep the rest of a split
 // assembly in its old slot. Reuse the logical bricks for hits, links
 // and undo, including while the mouse supplies transient positions.
 arrange(model,items=model){
  this.refresh(model)
  if(this.cached?.source===items)return this.cached
  if(!this.changed)return {items}
  const byId=items===model?this.byId:new Map(items.map(b=>[b.id,b]))
  const heads=new Map(),roots=[],visited=new Set()
  for(const b of items){
   const owner=this.owners.get(b.id)
   if(!owner){
    roots.push({rank:0,parts:[b]})
    continue
   }
   if(visited.has(owner))continue
   visited.add(owner)
   const parts=owner.map(id=>byId.get(id)).filter(Boolean)
   const {rank=0,source,updated}=this.parents.get(owner)||{}
   if(updated){
    const first=parts[0]
    const parent=parts.length>1||source?wrap(parts,source):false
    if(parent||assemblyOf(first))heads.set(first.id,parent)
    // A Play assembly can include the former heads of other groups.
    // They are ordinary children now. Retaining a second parent here
    // would reserve its old object number when another card is opened.
    for(let i=1;i<parts.length;i++)if(assemblyOf(parts[i]))heads.set(parts[i].id,false)
   }
   roots.push({parts,rank})
  }
  roots.sort((a,b)=>a.rank-b.rank)
  const result={source:items,items:roots.flatMap(r=>r.parts),heads}
  if(model===items)this.cached=result
  return result
 }
 save(model){
  const {items,heads}=this.arrange(model)
  if(!heads)return items
  const order=contactOrder(model)
  const ranks=items.some((b,i)=>b!==order[i])&&new Map(order.map((b,i)=>[b,i]))
  if(!ranks&&!heads.size)return items
  return items.map(b=>({
   ...b,...ranks&&{cadOrder:ranks.get(b)},...heads.has(b.id)&&{savedAssembly:heads.get(b.id)}
  }))
 }
 bind(model,group){
  const order=this.unlink(model,group.map(b=>b.id))
  return orderedSelection(group,order)
 }
}
