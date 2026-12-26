import {initializePalm} from './system.js'
import {yaw} from './turn.js'
import {colourProfile,paintOf} from './colours.js'
import {preparePart} from './parts.js'
import {lib,spec,register,walk,incomingShape,assemblyOf,memberMatches} from './data.js'

// A card can combine variants that were loaded separately. Keep local
// axes, IDs, paint and settings. A fresh definition is needed only
// for a replacement shape, joint reset or colour reset during LoadBrick.
export function shelfPieces(items,order){
 if(!lib.viewer)return items
 if(!order){
  // SaveStruct uses the selected children in Unlink order. SaveWorld
  // supplies its own order because it prepends top-level children.
  order=new Set()
  for(const b of items)for(const n of spec(b.key).parts)if(n.shape!=null)order.add(n.shape)
 }
 const loaded=new Map(),changed=new Map(),copies=new Map()
 for(const id of order.keys()){
  const shape=incomingShape(id,loaded)
  if(shape!==id)changed.set(id,shape)
 }
 const variants=new Map(),painted=new Set()
 for(const b of items){
  const {parts,root}=spec(b.key)
  const palm=lib.mechanisms?.[root.record]?.[0]==='palm'&&(b.rot||b.definition)
  const turn=palm?b.rot:0
  // AddBrick can only recover colours from private face lists.
  // On a revolving door the stud is the first part queried by F7.
  // It has no face in the base colour, so it starts back at zero,
  // while the door panel itself keeps its paint.
  const primary=b.color!=null&&colourProfile(root).primary
  const repaint=primary&&!primary.matched&&paintOf(b,primary)!=null
  if(repaint)painted.add(b)
  if(!palm&&!repaint&&(!changed.size||!parts.some(n=>changed.has(n.shape))))continue
  const variant=turn+':'+b.key+(repaint?':'+[b.color,...b.priorColours||[]]:'')
  if(!variants.has(variant)){
   const definition=structuredClone(root)
   if(repaint){
    const local=preparePart({...b,pos:[0,0,0],rot:0,shelfTurn:0},[0,0,0])
    const saved=walk(local)
    for(const n of walk(definition)){
     const {colors}=saved.next().value
     if(colors)n.colors=colors
    }
   }
   for(const n of walk(definition))if(changed.has(n.shape))n.shape=changed.get(n.shape)
   if(palm){
    // Run the reset in saved axes, then return to the shelf's local
    // axes. Two palms on the same card can have different turns.
    for(let i=0;i<turn;i++)yaw(definition,definition.size[0],true)
    initializePalm(definition)
    for(let i=0;i<(-turn&3);i++)yaw(definition,definition.size[0],true)
   }
   const key='import/'+crypto.randomUUID()
   register(key,definition)
   variants.set(variant,{key,definition})
  }
  copies.set(b,variants.get(variant))
 }
 return items.map((b,i)=>{
  // AddBrick rewrites side details before the studs reconnect.
  // The new contact list hides only directional decals. Ordering
  // and visibility retained during a live turn end at LoadBrick.
  const {shelfTurn,sides,studCovers,studOrder,...piece}=b
  if(painted.has(b)){
   delete piece.color
   delete piece.priorColours
  }
  // AddBrick reads the orientation from a shape's CAD description.
  // Bodies with no such description start at angle zero on each load.
  if(b.rot)piece.shelfTurn=b.rot
  if(!copies.size)return piece
  const group=assemblyOf(b)
  if(group?.children?.length&&group.children.every((n,j)=>items[i+j]&&memberMatches(n,items[i+j]))&&
     group.children.some((_,j)=>copies.has(items[i+j]))){
   const {id,flags,size,pivot}=group
   // A model that has already passed through LoadBrick can carry
   // Windows editor labels for its next group handle.
   piece.savedAssembly={id,flags,size,pivot,...b.savedAssembly,
    children:group.children.map(({pos,turn},j)=>{
     const member=items[i+j]
     return {partKey:copies.get(member)?.key??member.key,pos,turn}
    })}
  }
  return Object.assign(piece,copies.get(b))
 })
}
