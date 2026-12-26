// LEGOCAD 100193A0 allocates 1388h bytes for the undo and redo
// records. A full buffer drops complete groups, oldest first.
import {spec} from './data.js'
import {bodyCount,coverage,keepTurnCovers} from './coverage.js'
import {colourProfile,paintOf,rememberSides} from './colours.js'

// The form setters (SS3DLEGO 48b4f0 and 48b560) edit properties
// directly. LegoUndo replays individual transforms, colours, selection
// and parent changes against those same objects. Carry edits through
// our snapshots, including detached parents and the redo branch.
export function writeProperties(editor,edits,script=false){
 const models=new Map(),parts=new Map()
 function update(b){
  const edited=edits.get(b.id)
  if(!edited)return b
  if(parts.has(b))return parts.get(b)
  const next={...b,changes:edited.changes}
  if(script){
   if(edited.propertiesRead)next.propertiesRead=true
   if(edited.playFields)next.playFields=edited.playFields
   if(edited.consumed)next.consumed=edited.consumed
   if(edited.cadLinks)next.cadLinks=edited.cadLinks
   if(edited.hingeReset)next.hingeReset=true
   if(edited.resumed!=null)next.resumed=edited.resumed
  }else if(b.playFields){
   // New choices on the form take precedence over earlier script writes.
   next.playFields={...b.playFields}
   for(const key of Object.keys(edited.changes))delete next.playFields[key]
  }
  if(!script&&spec(b.key).controller){
   if(b.rot!==edited.rot)next.turned=true
   else delete next.turned
  }
  parts.set(b,next)
  return next
 }
 function change(model){
  if(models.has(model))return models.get(model)
  const next=model.some(b=>edits.has(b.id))?model.map(update):model
  models.set(model,next)
  return next
 }
 const clean=script&&editor.savedModel===editor.model
 editor.model=change(editor.model)
 if(clean)editor.savedModel=editor.model
 for(const list of [editor.history,editor.future]){
  for(const state of list)state.model=change(state.model)
 }
 editor.store()
}

// DelBrick (and Undo of AddBrick) moves a selection into the undo
// bin. Those parts are invisible but still hold their viewer handles
// and names. Only detached parents represent live bin contents. A
// selection or movement snapshot can also contain older poses of the
// same bricks. Do not reserve them a second time.
export function detachedParts(history,future){
 const parts=[]
 for(const stack of [history,future])for(const {parent,source,model}of stack){
  if(!parent?.length)continue
  const ranks=new Map(parent.map((id,k)=>[id,k]))
  for(const b of model)if(ranks.has(b.id)){
   const savedAssembly=ranks.get(b.id)===0&&source||false
   parts.push({...b,savedAssembly})
  }
 }
 return parts
}

// A rotation record (7) is replayed by TurnObject in either direction.
// It restores the pose but rewrites the side decals of the live bodies
// using their current internal links, even when the heading returns to 0.
export function replayTurn(from,to){
 if(from===to)return to
 const previous=new Map(from.map(b=>[b.id,b]))
 const moved=to.filter(b=>{
  const was=previous.get(b.id)
  return was&&was.key===b.key&&was.rot!==b.rot
 })
 const changed=new Map()
 if(moved.length){
  const current=moved.map(b=>previous.get(b.id))
  const masks=coverage(current)
  const turned=moved.map((b,i)=>{
   const was=current[i]
   const next=rememberSides({...b},masks.get(was))
   if(was.turned)next.turned=true
   delete next.studCovers
   if(was.studOrder)next.studOrder=was.studOrder
   else delete next.studOrder
   return next
  })
  if(turned.length>1)keepTurnCovers(turned,new Map(current.map(b=>[b.id,masks.get(b)])))
  for(const [i,b]of moved.entries()){
   const next=turned[i]
   if(b.turned!==next.turned||String(b.sides)!==String(next.sides)||
      b.studOrder!==next.studOrder||JSON.stringify(b.studCovers)!==JSON.stringify(next.studCovers))changed.set(b,next)
  }
 }
 // Undo of a translation restores the position alone. A previous
 // turn can have rewritten side decals on stationary neighbours too.
 for(const b of to){
  const was=previous.get(b.id)
  if(!was||b===was||b.key!==was.key||b.rot!==was.rot||b.color!==was.color)continue
  if(String(b.sides)===String(was.sides)&&(!was.turned||b.turned))continue
  const next={...b}
  if(was.sides)next.sides=was.sides
  else delete next.sides
  if(was.turned)next.turned=true
  changed.set(b,next)
 }
 return changed.size?to.map(b=>changed.get(b)??b):to
}

// frmButsEd.But_quit_Click, But_Playquit_Click and frmViz.Viz_MouseEnter
// all compare the engine marker with exactly 1 and the VB flag with 0.
export const warnBeforeLeaving=(marker13,clean)=>marker13===1||clean===0

export const historyLimit=5000
// START and END are six bytes each. Select stores a four-byte count
// on each side and lists the individual CAD bodies as 32-bit handles.
const bracket=12
const selection=14
const changeParent=20
const movement=30
const rotation=34
const colour=10

function listBytes(model,ids){
 if(!ids.length)return 0
 const selected=new Set(ids)
 let length=0
 for(const item of model)if(selected.has(item.id))length+=4*bodyCount(item)
 return length
}
export function selectBytes(model,before,after){
 return bracket+selection+listBytes(model,before)+listBytes(model,after)
}
export function removalBytes(model,before){
 return selectBytes(model,before,[])+changeParent
}
export function insertBytes(model,before,items,drag){
 // 913 calls AddBrick twice. Both visits to 100048CF initialise the
 // colour of every unlocked body, including ones without a paint mask.
 let total=bracket+2*(selection+changeParent)+listBytes(model,before)
 for(const b of items){
  total+=4*bodyCount(b)
  for(const body of colourProfile(spec(b.key).root).bodies.values())if(!body.locked)total+=2*colour
 }
 return total+(drag?.payload??movement)
}
export const stepBytes=bracket+movement
// CAD 1001953F coalesces adjacent MoveBy records even when the move
// was blocked. A turn or paint inside the same drag breaks the run.
export class DragHistory{
 payload=0
 moving=false
 get bytes(){return bracket+this.payload}
 move(){
  if(!this.moving)this.payload+=movement
  this.moving=true
 }
 turn(){
  this.payload+=rotation
  this.moving=false
  this.move()
 }
 paint(before,after){
  const cost=changeBytes(before,after)-bracket
  if(!cost)return
  this.payload+=cost
  this.moving=false
 }
}
export function changeBytes(model,changed){
 const changes=new Map(changed.map(b=>[b.id,b]))
 let turns=0,painted=0,moved=false
 for(const b of model){
  const after=changes.get(b.id)
  if(!after||b===after)continue
  turns=Math.max(turns,(b.rot-after.rot)&3)
  if(b.pos.some((v,i)=>v!==after.pos[i]))moved=true
  if(after.color!==b.color||after.priorColours!==b.priorColours){
   for(const part of colourProfile(spec(b.key).root).parts){
    if((paintOf(after,part)??part.current)!==(paintOf(b,part)??part.current))painted++
   }
  }
 }
 // RotBrick is followed by MoveBy(0,0,0) on each attempt. Consecutive
 // moves replace the previous endpoint in place (1001953F).
 const motion=turns?turns*(rotation+movement):moved?movement:0
 return bracket+painted*colour+motion
}
