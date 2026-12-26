// The viewer allocates from the holes of the original VRT, then grows
// the table. Keep indices into that sequence, independent of display
// order, selection IDs and the numbers found inside imported files.
import {assembly,assemblyOf,isWorld,lib,spec,walk,world} from './data.js'

// SS3DLEGO.EXE 0045CEB4, 0045CEC9 and 0045CEFC stop the search at
// 0x7fbc. File ordinals and browser IDs are independent of this limit.
export const handleLimit=0x7fbc

// LoadWorld imports the new tree while the opening scene is still
// present, then releases that scene. A subsequent LoadBrick can use
// those newly vacant handles. Keep one sorted table for both phases.
let table
function slots(){
 if(table&&table.source===lib.handles)return table
 const {tail,vacancies}=lib.handles
 const opening=Array.from(walk(lib.catalog.start),n=>n.id).filter(Boolean)
 const all=[...opening,...vacancies].sort((a,b)=>a-b)
 const index=new Map(all.map((n,i)=>[n,i]))
 return table={source:lib.handles,tail,all,
  opening:opening.map(n=>index.get(n)),incoming:vacancies.map(n=>index.get(n))}
}
export function handleAt(slot){
 const {tail,all}=slots()
 return all[slot]??tail+slot-all.length
}
export function incomingSlot(i){
 const {all,incoming}=slots()
 return incoming[i]??all.length+i-incoming.length
}
export function partSlot(b,index=0){
 return b.liveSlots?.[index]??incomingSlot(b.viewerSlot+index)
}
export function viewHandle(b,index=0){
 return handleAt(partSlot(b,index))
}
export function parentSlot(group){
 if(group?.liveSlot!=null)return group.liveSlot
 const i=group?.viewerSlot
 return i!=null&&group.id?incomingSlot(i):i
}

// LoadWorld in SCL 913 (03949) walks the disc tree in file order,
// then prepends the outer children to the scene. Preserve each
// assembly's local ordering and allocate its parent before its parts.
export function catalogueWorld(key){
 const parts=world(key)
 // The disc's first My Toy Box card goes through LoadWorld too.
 // Only the opening world is already resident when the viewer starts.
 if(!lib.viewer||key==='start'||!isWorld(key))return parts
 const roots=[]
 let i=0,slot=2 // incoming file and temporary holder
 for(const node of lib.catalog[key].children){
  const group=assembly(node)
  const count=group?node.children.length:1
  const children=parts.slice(i,i+count)
  if(group){
   const {id,flags,size,pivot}=node
   children[0].savedAssembly={
    id,flags,size,...pivot&&{pivot},viewerSlot:slot++,
    children:node.children.map((child,j)=>({partKey:children[j].key,pos:child.pos}))
   }
  }
  let order=i
  for(const b of children){
   b.cadOrder=order++
   b.catalogWorld=true
   b.viewerSlot=slot
   slot+=spec(b.key).parts.length
  }
  roots.push(children)
  i+=count
 }
 return roots.reverse().flat()
}

export function occupiedSlots(items,parents=true,detached=[]){
 const used=new Set()
 if(lib.handles&&!items.some(b=>b.viewerSlot!=null)){
  for(const slot of slots().opening)used.add(slot)
 }
 function reserve(b,withParent){
  const slot=withParent?parentSlot(assemblyOf(b)):null
  if(slot!=null)used.add(slot)
  if(b.liveSlots)for(const slot of b.liveSlots)used.add(slot)
  else if(b.viewerSlot!=null){
   const count=spec(b.key).parts.length
   for(let i=0;i<count;i++)used.add(incomingSlot(b.viewerSlot+i))
  }
 }
 for(const b of items)reserve(b,parents)
 for(const b of detached)reserve(b,true)
 return used
}

// LoadWorld allocates the incoming tree before disposing of the old
// one. After the first load the free objects no longer coincide with
// the holes in the startup VRT. Visit the file's roots in reverse of
// display order, preserving the order of the children of each root.
export function loadWorldSlots(items,previous,detached,retained){
 if(!lib.viewer||!lib.handles||!items.some(b=>b.viewerSlot!=null))return items
 let used=occupiedSlots(previous,true,detached)
 const roots=[]
 let required=2 // temporary object and incoming file root
 for(let i=0;i<items.length;){
  const group=items[i].savedAssembly
  const size=group?.children?.length??1
  if(!size||i+size>items.length)return items
  roots.push([i,size])
  if(group)required++
  for(let j=i;j<i+size;j++)required+=spec(items[j].key).parts.length
  i+=size
 }
 // The viewer has 32,700 object slots. Two large builds can
 // exceed it during the handoff even though each fits on its own.
 // The incoming browser scene is already validated. If both cannot
 // coexist, reuse the outgoing slots and keep only the live stock.
 if(handleAt(used.size+required-1)>=handleLimit){
  used=retained?.length?occupiedSlots(retained):new Set()
 }
 let next=0
 function allocate(){
  while(used.has(next))next++
  return next++
 }
 allocate()
 allocate()
 for(const [start,size]of roots.reverse()){
  const head=items[start].savedAssembly
  if(head){
   const slot=allocate()
   if(parentSlot(head)!==slot)items[start].savedAssembly={...head,liveSlot:slot}
  }
  for(let j=start;j<start+size;j++){
   const b=items[j]
   const allocated=spec(b.key).parts.map(allocate)
   if(b.viewerSlot==null||allocated.some((v,i)=>v!==incomingSlot(b.viewerSlot+i)))b.liveSlots=allocated
   else delete b.liveSlots
  }
 }
 return items
}

// LoadBrick and dup both allocate fresh objects. A copy should never
// take the source's handles or the editor names of the source file.
export function allocateParts(model,group,detached){
 if(!lib.viewer)return
 const used=occupiedSlots(model,true,detached)
 let next=0
 function allocate(){
  while(used.has(next))next++
  return next++
 }
 let parent
 if(group.length>1){
  const source=assemblyOf(group[0])
  const viewerSlot=allocate()
  parent={id:0,viewerSlot,flags:source?.flags??[4,16384,0,0,0]}
  const label=source?.objectLabels?.[handleAt(viewerSlot)]
  if(label!=null)parent.objectName=label
 }
 for(const b of group){
  delete b.viewerSlot
  delete b.viewerLabels
  delete b.catalogWorld
  delete b.cadOrder
  if(b.key.startsWith('start#'))b.reassigned=true
  b.liveSlots=spec(b.key).parts.map(allocate)
 }
 return parent
}
