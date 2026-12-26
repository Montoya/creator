import {detachedParts,replayTurn,warnBeforeLeaving,historyLimit,selectBytes,changeBytes,removalBytes,insertBytes,stepBytes} from './history.js'
import {relinkStuds} from './coverage.js'
import {SelectionOrder} from './selection-order.js'
import {allocateParts,catalogueWorld,loadWorldSlots} from './handles.js'
import {Gesture} from './gesture.js'
import {cameraState,restorePieces} from './backup.js'
import {viewport} from './display.js'
import {ImportLoop,copyPlacement,mouseWindow} from './drag.js'
import {selectionGraph} from './body-selection.js'
import {StudLink} from './pin.js'
import {lib,make,world,expand,clone,bounds,spec,dims,isWorld,walk,memberOrder,orderedSelection,keepOrder} from './data.js'
import {CollisionHistory,canPlace,rotate} from './connections.js'
import {brushCursor,countSelection,undoCommand,recolour,selectionCommand,selectCommand,StepMovement} from './commands.js'
const id=b=>b.id

// Door and jack programs call actchild(me, 0) and actchild(me, 13)
// while marker 1 is clear. Their Build clicks still select and move
// the piece, but the viewer clears both triggers before saving.
// Drawers clear their first click only when entering Play.
function clearsBuildTrigger(brick,object){
 const part=spec(brick.key)
 if(part.buildTriggers===undefined){
  let ids=null
  for(const node of part.parts){
   const kind=lib.mechanisms?.[node.record]?.[0]
   if(kind==='door'||kind==='jack'){
    ids??=new Set()
    for(const n of walk(node))ids.add(n.id)
   }
  }
  part.buildTriggers=ids
 }
 return part.buildTriggers?.has(object)
}

export class Editor {
 constructor(view,audio,saves){
  this.saves=saves
  const initial=view.viewport||viewport
  this.resize(initial.width,initial.height,view.screen)
  this.view=view;this.audio=audio
  this.history=[];this.future=[]
  this.assembly=new SelectionOrder(()=>this.detached)
  this.hitObjects=new Map()
  this.rightObjects=new Map()
  this.undo=undoCommand(back=>this.restoreEdit(back))
  this.model=world()
  this.selection=[]
  this.mode='single'
  this.studMode=false
  this.current='start'
  this.paint=null;this.held=null;this.drag=null;this.marker=null;this.targeting=false
  this.restore(saves.scene)
  this.marker13=this.unsaved?1:0
  this.cleanFlag=-1
  saves.scene=null
  if(!this.unsaved)this.savedModel=this.model
 }
 resize(width,height,screen){
  this.inWindow=mouseWindow(width,height,screen)
 }
 restore(saved){
  try{
   if(saved){
    this.model=this.restoreHits(restorePieces(saved.model))
    this.restored=true
    if(typeof saved.current==='string')this.current=saved.current
    if(typeof saved.lastImport==='string')this.lastImport=saved.lastImport
    this.unsaved=!!saved.unsaved
    const camera=cameraState(saved.camera)
    if(camera)Object.assign(this.view,camera)
    this.view.update()
   }
  }catch(e){console.warn('Cannot restore the local model',e)}
 }
 get dirty(){return this.model!==this.savedModel}
 // The flags survive Undo, independently of model identity. Also guard
 // browser edits that replace a snapshot directly, such as properties.
 get needsConfirmation(){return warnBeforeLeaving(this.marker13,this.cleanFlag)||this.dirty}
 markSaved(model=this.model){
  if(this.model===model){
   this.marker13=0
   this.cleanFlag=-1
  }
  this.savedModel=model
  this.store()
 }
 store(options){
  const {focus,azimuth,pitch,range}=this.view
  // Restore from the construction and its camera. Only explicit files
  // and Toy Box cards snapshot the renderer. In particular, a pagehide
  // after SavePic must not turn a thumbnail pass into an editor change.
  const model=this.savedPieces
  return this.saves.store({model,current:this.current,lastImport:this.lastImport,unsaved:this.dirty,camera:{focus,azimuth,pitch,range}},options).catch(()=>this.notice?.('Cannot autosave here. Save a copy from the ? menu.'))
 }
 get detached(){
  const parts=detachedParts(this.history,this.future)
  return this.recoveredShots?parts.concat(this.recoveredShots):parts
 }
 // A recovered round is part of the viewer's ammunition for the
 // rest of this session. Undo of an unrelated edit cannot revive it.
 returnShots(ids){
  const prior=this.recoveredShots??=[]
  for(const b of this.model)if(ids.has(b.id))prior.unshift(b)
  const changed=new Map()
  const keep=model=>{
   if(!changed.has(model))changed.set(model,model.filter(b=>!ids.has(b.id)))
   return changed.get(model)
  }
  this.model=keep(this.model)
  if(this.savedModel)this.savedModel=keep(this.savedModel)
  for(const list of [this.history,this.future])for(const state of list)state.model=keep(state.model)
 }
 // Mouse triggers belong to the live instance, outside Undo. Store the
 // IDs of its local VRT objects, since the editor IDs change on restore.
 get savedPieces(){
  return this.withHits(this.assembly.save(this.model))
 }
 withHits(model){
  if(!this.hitObjects.size&&!this.rightObjects.size)return model
  return model.map(b=>{
   const hits=this.hitObjects.get(b.id),right=this.rightObjects.get(b.id)
   if(!hits?.size&&!right?.size)return b
   return {...b,...hits?.size&&{hitIds:[...hits]},...right?.size&&{rightTriggers:Object.fromEntries(right)}}
  })
 }
 restoreHits(model,replace=true){
  if(replace){
   this.hitObjects.clear()
   this.rightObjects.clear()
   this.pendingRight=false
  }
  if(!model.some(b=>b.hitIds||b.rightTriggers))return model
  return model.map(b=>{
   if(!b.hitIds&&!b.rightTriggers)return b
   const {hitIds,rightTriggers,...piece}=b
   if(hitIds)this.hitObjects.set(piece.id,new Set(hitIds))
   if(rightTriggers){
    const hits=new Map(Object.entries(rightTriggers).map(([id,v])=>[+id,v]))
    this.rightObjects.set(piece.id,hits)
    if([...hits.values()].includes(true))this.pendingRight=true
   }
   return piece
  })
 }
 get arranged(){return this.assembly.arrange(this.model).items}
 show(items,ids=this.selection,dragging=true){
  if(this.instructionItems)return this.view.isolate(items,this.instructionItems)
  const {items:ordered,heads}=this.assembly.arrange(this.model,items)
  this.view.sync(ordered,ids,dragging,false,heads,items)
 }
 pieces(ids){
  this.assembly.refresh(this.model)
  return this.assembly.bind(this.model,ids.map(n=>this.assembly.byId.get(n)).filter(Boolean))
 }
 get selected(){return this.pieces(this.selection)}
 // WarePicture_Click queues an import. Only the first Mouse3D sample
 // publishes the incoming object as the current selection to the PDA.
 get visibleSelection(){
  return this.held?.next||this.pieces(this.held?.previous??this.selection)
 }
 // dup and SaveBrick receive the object returned by Unlink, whose
 // children can be in a different order from the Ctrl selection list.
 get members(){return memberOrder(this.selected)}
 get savedSelection(){
  // SaveStruct receives Unlink's live root, with the same labels,
  // contact order and group handle as the corresponding world save.
  const members=this.members
  if(!members.length)return []
  const byId=new Map(this.savedPieces.map(b=>[b.id,b]))
  return members.map(b=>byId.get(b.id))
 }
 get rest(){
  const selected=new Set(this.selection)
  return this.model.filter(b=>!selected.has(b.id))
 }
 get editable(){return this.model.filter(b=>!spec(b.key).scenery)}
 sync(){
  if(this.picks?.model!==this.model)this.picks=null
  this.show(this.model,this.held?.previous??this.selection,false)
  if(this.marker)this.view.marker?.(this.marker.visuals)
  this.onChange?.()
 }
 reset(targeting=false){
  this.paint=this.held=this.drag=this.marker=null
  this.targeting=targeting;this.selection=[]
  this.paintProbe=null
 }
 cancel(previous=this.held?.previous,targeting=false){
  this.reset(targeting)
  if(previous)this.selection=previous
  this.sync()
 }
 // PendingImport belongs to the form until Viz_MouseEnter. A picture
 // picked on the shelf is still pending on return from LegoMode 1.
 // A placement loop already running in controller 913 is separate.
 get pendingImport(){
  const held=this.held
  return held&&!held.entered&&!held.loop&&!held.next?held:null
 }
 suspendImport(){
  this.suspended=this.pendingImport
  // LegoMode can replace the selection while 936 is waiting for a
  // point. The navigation marker survives the switch to Play.
  this.cancel([],this.targeting)
 }
 enterSuspended(){
  const pending=this.suspended
  if(!pending)return
  this.suspended=null
  // MouseEnter still runs on the ActiveX control during Play. The
  // form consumes the choice and asks about unsaved work, but the
  // marker is discarded by 913 until the user returns to Build.
  if(pending.readingWorld)pending.checkWorld=this.needsConfirmation
  else if(pending.saved||pending.world){
   if(this.needsConfirmation)this.requestWorld(()=>this.acceptWorld(pending))
  }else this.cleanFlag=0
  this.onChange?.()
 }
 resumeImport(selection){
  const pending=this.suspended
  this.suspended=null
  if(!pending)return this.cancel(selection,this.targeting)
  this.reset()
  this.held=pending
  if(pending.readyGroup)return this.hold(pending.readyGroup)
  this.sync()
 }
 snapshot(deleted=0,bytes=0,keepParent=!!deleted){
  const selection=this.held?.previous??this.selection
  // A detached AddBrick / DelBrick parent keeps its children in the
  // same order in the undo bin. Ordinary Select records just keep IDs.
  const parent=keepParent&&selection.length?this.members.map(id):null
  const rank=parent?this.assembly.slot(parent[0]):0
  const source=parent?this.assembly.source(parent[0]):null
  return {bytes,model:this.model,current:this.current,selection,deleted,parent,rank,source}
 }
 makeRoom(deleted,bytes){
  // Controller 913 counts the entire deleted hierarchy, including the
  // selection wrapper, against the capacity of the native undo bin.
  const limit=lib.systems[913]['Undo Buffer Size']
  if(deleted&&this.history.reduce((count,s)=>count+s.deleted,deleted)>limit)this.history=[]
  let used=this.history.reduce((total,s)=>total+s.bytes,bytes)
  while(used>historyLimit&&this.history.length)used-=this.history.shift().bytes
  this.future=[]
  return deleted<=limit&&bytes<=historyLimit
 }
 remember(deleted=0,bytes=12){
  if(this.makeRoom(deleted,bytes))this.history.push(this.snapshot(deleted,bytes))
 }
 commit(next,selection=[],current=this.current,deleted=0,paint=null,bytes,undoAt){
  this.remember(deleted,bytes)
  // Arrow moves and Undo can change the selection while the
  // navigation script is still waiting for a target.
  this.reset(this.targeting)
  this.marker13=1
  next=relinkStuds(this.model,next)
  this.model=next;this.selection=selection;this.current=current;this.paint=paint
  if(undoAt!=null){
   // 913 has closed the edit and immediately calls 1038. Its ordinary
   // 350 ms gate still applies. Publish only the final model.
   this.undo(true,paint!=null,false,undoAt)
   if(this.model!==next)return
  }
  this.store();this.sync()
 }
 travel(back,repeated=false,time){
  if(this.held||this.drag?.items)return this.cancelMotion()
  this.undo(back,this.paint!=null,repeated,time)
 }
 restoreEdit(back){
  const from=back?this.history:this.future,to=back?this.future:this.history
  if(!from.length)return
  const {deleted,bytes,parent,rank,source,...state}=from.pop()
  const paint=this.paint
  to.push(this.snapshot(deleted,bytes,this.model.length>state.model.length))
  this.reset(this.targeting)
  const model=relinkStuds(this.model,replayTurn(this.model,state.model))
  if(state.model!==model){
   // Selection-only entries share the same logical model, as does
   // the clean marker when travelling back to a saved construction.
   if(this.savedModel===state.model)this.savedModel=model
   for(const entry of from)if(entry.model===state.model)entry.model=model
  }
  Object.assign(this,state,{model,paint})
  if(parent)this.assembly.group(parent,source,rank,parent.length>1||rank!==0)
  this.assembly.unlink(this.model,this.selection)
  this.store();this.sync()
  this.onTravel?.()
 }
 update(items,selection=items.map(id),bytes=changeBytes(this.model,items)){
  const changed=new Map(items.map(b=>[b.id,b]))
  const pin=this.marker?.rebind(items)
  this.commit(this.model.map(b=>changed.get(b.id)||b),selection,this.current,0,this.paint,bytes)
  if(pin){
   this.marker=pin
   this.showPin(pin)
  }
 }
 finishMotion(items,bytes){
  if(items)this.update(items,this.selection,bytes)
  else{
   // Start/End still enclose MoveBy when the wall stops the first
   // attempt. Keep the array so the world retains its saved status.
   this.remember(0,bytes)
   this.sync()
  }
 }
 requestWorld(load,decline){
  if(this.needsConfirmation&&this.confirm)this.confirm('import',load,decline)
  else load()
 }
 load(key){
  this.view.home()
  this.replaceWorld(catalogueWorld(key),key)
 }
 replaceWorld(model,current,lastImport=current,keepStock=false){
  // The Opening world command and direct file imports start with a
  // fresh viewer table. Only in-game loads reserve the old ammunition.
  if(!keepStock)this.recoveredShots=null
  // Marker 13 replaces the construction and flushes the undo and redo
  // bins. The current camera belongs to the player, outside that group.
  this.history=[];this.future=[]
  this.pinAnchor=null
  this.reset()
  this.assembly=new SelectionOrder(()=>this.detached)
  this.lastImport=lastImport
  this.model=this.restoreHits(model);this.current=current
  this.markSaved();this.sync()
 }
 clear(){
  this.view.home()
  this.commit(catalogueWorld('world/world_000'),[],'world/world_000')
 }
 choose(mode){
  // Basic_select_holder.Tag only records the last basic mode. Selecting
  // an advanced shape updates the SCL property and leaves the tag alone.
  if(mode==='group'||mode==='single')this.basicMode=mode
  else if(this.mode==='group'||this.mode==='single')this.basicMode=this.mode
  this.mode=selectCommand(mode)
  const paint=this.paint,selection=this.held?.previous??this.selection
  this.reset(this.targeting)
  this.selection=selection
  this.paint=paint
  this.sync()
 }
 // Reuse the contacts across paint previews and picks. Every edit,
 // including undo, replaces the model array.
 get pickGraph(){
  if(this.mode!=='single')return this.contacts
 }
 get contacts(){
  if(this.picks?.model!==this.model)this.picks={model:this.model,net:selectionGraph(this.editable)}
  return this.picks.net
 }
 select(b,multiple=false,node){
  const next=b?selectCommand(this.mode,b,this.editable,this.selection,multiple,node,this.pickGraph):[]
  // Script 889 brackets Select with START/END. CAD 10003c30 records
  // both ID lists even when another click picked the same parts.
  this.remember(0,selectBytes(this.model,this.selection,next))
  this.selection=next
  this.assembly.unlink(this.model,next)
 }
 acceptsPaint(e){
  if(this.paint==null||e.shiftKey||this.drag)return false
  const {brick,info}=this.view.pick(e)
  if(!brick||spec(brick.key).scenery)return false
  const node=info?.node
  const add=(e.ctrlKey||e.metaKey)&&!this.selection.includes(brick.id)
  const cached=this.paintProbe
  if(cached?.brick===brick&&cached.node===node&&cached.paint===this.paint&&cached.add===add&&cached.mode===this.mode&&cached.ids===this.selection)return cached.ok
  // NewCol (100055c0) runs Select on a saved copy of the ID list.
  const ok=brushCursor(brick,this.editable,this.mode,this.paint,this.selected,add,node,this.pickGraph)
  this.paintProbe={brick,node,paint:this.paint,ids:this.selection,mode:this.mode,add,ok}
  return ok
 }
 pick(key){
  if(isWorld(key)){
   const previous=this.held?.previous??this.selection
   this.reset()
   this.held={world:key,previous}
   this.sync()
   return
  }
  this.hold(expand(make(key)))
  this.lastImport=key
  this.held.source=key
 }
 hold(group){
  if(!group.length)return
  const previous=this.held?.previous??this.selection
  this.reset()
  group=this.restoreHits(group,false)
  const parent=allocateParts(this.savedPieces,group,this.detached)
  this.held={group:orderedSelection(group,group.map(id)),parent,previous}
  this.sync()
 }
 duplicate(){
  // SCL dup copies the source's live surface trigger bits. They survive
  // F3/F4 on both instances, but a later click changes only one copy.
  const group=this.members.map(b=>{
   const copy=clone(b)
   const hits=this.hitObjects.get(b.id)
   if(hits?.size)this.hitObjects.set(copy.id,new Set(hits))
   const right=this.rightObjects.get(b.id)
   if(right?.size)this.rightObjects.set(copy.id,new Map(right))
   return copy
  })
  return orderedSelection(group,group.map(id))
 }
 copy(time=performance.now()){
  if(this.inspecting||this.held||this.drag?.items)return
  if(!this.selection.length)return this.audio.pair('B0005')
  // 913 tests marker 0 at 07094. Copy skips the pointer loop and
  // commits its stack or plate placement without a MoveBy record.
  const {added:group,reverted}=copyPlacement(this.duplicate(),this.model,(...args)=>this.audio.play(...args))
  if(!group)return
  const ids=group.map(id)
  const bytes=insertBytes(this.model,this.selection,group,{payload:0})
  this.assembly.insert(ids,allocateParts(this.savedPieces,group,this.detached))
  this.commit([...this.model,...group],ids,this.current,0,this.paint,bytes,reverted?time:undefined)
 }
 cancelMotion(command=99){
  // 913, 07994..08024. Esc and Delete end a 3-D drag and call
  // Undo. Store the resulting redo entry without publishing the
  // short-lived placement or writing it to the autosave.
  const d=this.drag,h=this.held
  let model,bytes,parent=null,selection=this.selection
  if(h?.loop instanceof ImportLoop&&h.next)h.loop.frame(null,0,false,command)
  else (d||h)?.loop?.resume()
  if(h?.next&&canPlace(h.next,this.model)){
   model=[...this.model,...h.next]
   selection=h.next.map(id)
   parent=selection
   bytes=insertBytes(this.model,h.previous,h.next,h.loop?.history)
  }else if(d?.climb&&d.items){
   const items=new Map((d.next||[]).map(b=>[b.id,b]))
   model=d.next?this.model.map(b=>items.get(b.id)||b):this.model
   bytes=d.loop?.history.bytes??12
  }
  if(model&&this.makeRoom(0,bytes)){
   // The imported root already occupied the head of the WLD list.
   // Redo must restore that slot even when it was a single brick.
   const rank=parent?this.assembly.incomingRank():0
   this.future.push({model,current:this.current,selection,parent,rank,source:h?.parent,bytes,deleted:0})
  }
  if(h)return this.cancel()
  this.drag=null
  this.sync()
 }
 remove(){
  if(this.held||this.drag?.items)return this.cancelMotion(9)
  if(this.inspecting)return
  if(!this.selection.length)return this.audio.pair('B0005')
  const count=countSelection(this.selected)
  this.commit(this.rest,[],this.current,count,this.paint,removalBytes(this.model,this.selection))
 }
 step(arrow,key,carry=0){
  if(!this.selection.length||this.drag?.items||this.held)return
  this.endStep()
  this.marker13=1
  const rest=this.rest
  const op=new StepMovement(this.selected,rest,{arrow,azimuth:this.view.azimuth,play:(...args)=>this.audio.play(...args)})
  if(carry)op.advance(carry)
  const active=this.stepping={op,key,model:this.model,selection:this.selection}
  let last=performance.now()
  const preview=active.preview=()=>{
   this.show([...rest,...op.items])
   this.showPin(this.marker?.rebind(op.items))
  }
  const frame=now=>{
   if(this.stepping!==active)return
   if(active.model!==this.model||active.selection!==this.selection)return this.endStep()
   if(op.advance(now-last))preview()
   if(op.released&&!op.pending)return this.endStep()
   if(op.restart!=null){
    this.endStep()
    return this.step(op.input,active.key,op.restart)
   }
   last=Math.max(last,now)
   active.frame=requestAnimationFrame(frame)
  }
  preview()
  active.frame=requestAnimationFrame(frame)
 }
 releaseStep(){
  const active=this.stepping
  if(!active)return
  active.op.release()
  if(!active.op.pending)this.endStep()
 }
 endStep(key){
  const active=this.stepping
  if(!active||key&&active.key!==key)return
  this.stepping=null
  cancelAnimationFrame(active.frame)
  if(active.model!==this.model||active.selection!==this.selection)return
  this.finishMotion(active.op.finish(),active.op.history.bytes)
 }
 turn(){
  const d=this.drag
  if(d?.items&&!d.climb)return
  const held=this.held
  const step=this.stepping?.op
  const group=d?.next||held?.next||held?.group||step?.items||this.selected
  if(!group.length||held&&!held.group)return this.audio.pair('B0005')
  if(held&&!held.next){
   if(held.loop?.waiting)held.loop=null
   held.group=rotate(group)
   return
  }
  // 913 calls 911 inside the import loop too. It can try a
  // second or third quarter turn when the first would hit the wall.
  const motion=held||d
  const changed=selectionCommand('rotate',group,held?this.model:this.rest,{
   scene:this.model,history:motion?.loop?.history||step?.history,collisions:motion?.collisions||step?.collisions,play:(...args)=>this.audio.play(...args)
  })
  if(!changed)return
  if(held){
   held.group=held.next=changed
   if(held.pointer)this.hover(held.pointer)
  }else this.previewOrCommit(changed)
 }
 colour(value){
  // SCL 918 keeps col between visits to the palette, starting at 0.
  // A swatch sets DefaultColour without unselecting or recolouring the
  // current parts. On the next pick the master invokes colour mode 1.
  const selection=this.held?.previous??this.selection
  this.reset()
  this.selection=selection
  this.paint=this.brush=value
  this.sync()
 }
 enterPalette(){
  // 005C0EE0 switches to LegoMode 2 and calls Select_Flip with Tag 5.
  this.mode=this.basicMode=selectCommand('single')
  this.colour(this.brush??0)
 }
 paintSelection(value,direction=1){
  const d=this.drag
  if(d?.items&&!d.climb)return
  const preview=d?.next||d?.items||this.held?.group
  const step=this.stepping?.op
  const scene=step?[...this.rest,...step.items]:preview||this.model
  const changed=recolour(preview||step?.items||this.selected,value,direction,(...args)=>this.audio.play(...args),scene)
  if(!changed)return
  if(step)step.history.paint(step.items,changed)
  if(preview)(this.held||d)?.loop?.history.paint(preview,changed)
  if(this.held?.group){
   if(this.held.loop?.waiting)this.held.loop=null
   this.held.group=changed
   if(this.held.next)this.held.next=keepOrder(changed,changed.map((b,i)=>({...b,pos:this.held.next[i].pos})))
   if(this.held.pointer)this.hover(this.held.pointer)
  }else this.previewOrCommit(changed)
 }
 previewOrCommit(changed){
  if(this.stepping){
   this.stepping.op.edit(changed)
   return this.stepping.preview()
  }
  const d=this.drag
  // F6 and painting keep the live selection. The Copy animation
  // advances on a new Select event, not on a change of orientation.
  if(!d?.items)return this.update(changed,this.selection)
  d.next=changed
  this.show([...d.rest,...changed])
 }
 position(e,place=false){
  const held=this.held
  // Viz_MouseEnter marks the form unsaved as soon as it queues marker 7.
  this.cleanFlag=0
  // A button press ends the loop before the next Mouse3D call.
  if(place&&held.next)return held.next
  const {group}=held
  const hit=this.view.pick(e,group.map(id),bounds(group).size)
  if(!hit.point)return
  held.pointer=e
  const loop=held.loop??=new ImportLoop(group,this.model,(...args)=>this.audio.play(...args),held.collisions??=new CollisionHistory())
  if(held.next)loop.assign(held.next)
  // An entire click can arrive between two samples. Finish any pending
  // file steps with this position before passing the button to 913.
  for(let n=0;n<(place?5:1);n++){
   loop.frame(hit)
   if(!loop.waiting)break
  }
  held.waiting=loop.waiting
  held.contact=loop.contact
  if(loop.script.markers[13])this.marker13=1
  return held.next=loop.items
 }
 showPin(marker){
  if(!marker)return
  if(marker.pointer)marker.update(this.view.pick(marker.pointer))
  this.view.marker(marker.visuals)
 }
 pin(hit,down,pointer){
  // Master Controller 00598..00649 switches LegoMode to 4 even
  // without a selection. A move can replace the pin while Shift is down.
  if(!this.studMode){
   this.studMode=true
   this.onChange?.()
  }
  // 955 checks the existing selection before reading either mouse button.
  if(!this.selection.length)return
  if(this.pinWait)return
  const marker=this.marker??=new StudLink(this.selected,this.rest,(...args)=>this.audio.play(...args),{anchor:this.pinAnchor})
  marker.pointer=pointer&&{clientX:pointer.clientX,clientY:pointer.clientY}
  const result=marker.update(hit,down)
  if(result){
   // Link(2) leaves the existing pin attached to the moved selection
   // until the user releases Shift. The SCL host plays both channels.
   // After the first valid move 955 waits at 01121 for all the
   // buttons to lift. Keep the two guide objects in place until then.
   this.pinWait=marker.visuals
   this.update(result)
   this.view.marker(this.pinWait)
   return
  }
  // Even an obstructed Shift move brackets MoveBy with START and END.
  // It restores the position but still consumes one Undo operation.
  if(marker.completedMove)this.remember(0,stepBytes)
  this.view.marker(marker.visuals)
 }
 releasePin(){
  this.pinWait=null
  if(this.marker){
   this.pinAnchor=this.marker.anchor
   this.marker=null
   this.view.marker()
  }
  if(this.studMode){
   this.studMode=false
   this.onChange?.()
  }
 }
 // Viz_MouseEnter at 005cc930 dispatches marker 13 for a world. It
 // clears the pending import before showing the unsaved-world dialog.
 // Marker 7 leaves a model attached to the pointer until a later click.
 enter(e){
  const pending=this.held
  if(!pending)return false
  pending.entered=true
  if(pending.lookup){
   pending.pointer=e
   return true
  }
  if(!pending.saved&&!pending.world)return false
  this.held=null
  // Until marker 13 runs, the old selection and its toolbar remain
  // live in the world behind frmExit. Cancel leaves them intact.
  if(pending.previous)this.selection=pending.previous
  // Viz_MouseEnter clears the import cursor before showing frmExit.
  // Cancel only hides the question. Rebuilding the editor here would
  // overwrite changes made behind the dialog, including a live Play.
  if(this.needsConfirmation)this.onChange?.()
  this.requestWorld(()=>this.acceptWorld(pending))
  return true
 }
 acceptWorld(request){
  // The picture click writes LoadWorld immediately (005BB64E).
  // The OK button delivers marker 13 later. A different card may
  // already have replaced that filename while frmExit was visible.
  const next=this.held
  if(next?.readingWorld){
   next.accepted=true
   return
  }
  if(next?.world||next?.saved){
   // Hiding frmExit uncovers the viewer beneath the OK button.
   // The new MouseEnter runs before 913 consumes the first marker.
   if(this.needsConfirmation)this.enter()
   request=next
  }
  const {saved,world}=request
  const incoming=saved?saved.model:catalogueWorld(world)
  const pieces=loadWorldSlots(incoming,this.savedPieces,this.detached,this.recoveredShots)
  this.replaceWorld(pieces,saved?saved.current:world,saved?.lastImport,true)
 }
 leave(e){
  const h=this.held
  if(!h||this.drag)return
  // 913 sees the last in-window bit from 885 for one more Mouse3D
  // sample. An off-screen ray can still move the brick. The result
  // survives Escape and Redo, including its height in empty space.
  if(h.next&&e)this.hover(e)
  h.pointer=null
  if(!h.next){
   if(h.earlyPress)this.show(this.model,[],false)
   else this.sync()
  }
 }
 // VIS.DEV holds the primary input across display ticks. After a
 // drag moves the scene a different face may be under the same pixel.
 trigger(e,button,held=false){
  // TriggerPickedObject (0047FB00) sets bit 0 or 13 on the
  // displayed surface, even when Mouse3D selects a part behind it.
  if(this.view.hit){
   // Consume the previous secondary trigger on the cursor pass
   // before sampling the button again for the command queue.
   if(held)this.hoverRight(e)
   const {brick,object,stud}=this.view.hit(e,[],held?'held':'cursor')
   // The stock stud object is returned for cursor picking, but belongs
   // to the display pool. Its number can even coincide with a local
   // body number on the selected brick. Never give that body its bit.
   if(brick&&!stud&&object!=null){
    if(clearsBuildTrigger(brick,object)){
     this.hitObjects.get(brick.id)?.delete(object)
     this.consumeRight(brick,object)
     return
    }
    if(button===0){
     if(!this.hitObjects.has(brick.id))this.hitObjects.set(brick.id,new Set())
     this.hitObjects.get(brick.id).add(object)
     this.consumeRight(brick,object)
    }else{
     if(!this.rightObjects.has(brick.id))this.rightObjects.set(brick.id,new Map())
     this.rightObjects.get(brick.id).set(object,true)
     this.pendingRight=true
    }
   }
  }
 }
 down(e){
  if(e.button!==0&&e.button!==2)return
  this.trigger(e,e.button)
  // 913 enters the Build mouse handler only with marker 6 clear.
  if(this.view.navigator&&!this.targeting&&!this.held)return
  if(this.held?.lookup)this.held.click??=e
  if(this.enter(e))return
  if(this.held?.group){
   // A mouse press already down on entry is consumed by 913 at
   // 01581, before the file loop. The next Mouse3D update previews
   // the piece. A tap has no prior hover, so let touch place it.
   if(e.pointerType==='mouse'&&this.held.waiting&&!this.held.next){
    // 00687..00991 still pick the piece under the button before
    // 01202 dispatches LoadBrick. Unlink therefore moves even a
    // single road tile out of its former Play assembly. Keep the
    // last painted frame until the next sample from the viewer.
    const hit=this.view.pick(e)
    if(hit.brick&&!spec(hit.brick.key).scenery){
     this.selection=this.held.previous
     this.select(hit.brick,e.ctrlKey||e.metaKey,hit.info?.node)
     this.held.previous=this.selection
     this.selection=[]
    }
    this.held.earlyPress=true
    return
   }
   const group=this.position(e,true)
   if(group&&canPlace(group,this.model)){
    const {loop}=this.held
    loop.frame(null,e.button===2?2:1)
    if(loop.undone)return this.cancel()
    if(!loop.finished)loop.frame(null)
    this.assembly.insert(group.map(id),this.held.parent)
    this.commit([...this.model,...group],group.map(id),this.current,0,null,insertBytes(this.model,this.held.previous,group,this.held.loop.history))
   }else this.audio.pair('B0005')
   return
  }
  const hit=this.view.pick(e)
  if(this.targeting){
   this.view.jump(hit)
   this.targeting=false;this.sync();return
  }
  if(e.shiftKey){if(e.button===0)this.pin(hit,true,e);return}
  this.releasePin()
  this.beginDrag(e,e.button,hit)
 }
 beginDrag(e,button,hit){
  const drag=this.drag=new Gesture(this,button)
  drag.frame(this,e,hit)
 }
 // The viewer checks the displayed surface again even after the
 // button is up. Once no secondary trigger is pending there is no
 // need to project the scene for ordinary Build mouse movement.
 consumeRight(brick,object){
  const hits=brick&&this.rightObjects.get(brick.id)
  if(!hits?.get(object))return
  hits.set(object,false)
  this.pendingRight=false
  for(const map of this.rightObjects.values())for(const active of map.values())if(active){
   this.pendingRight=true
   return
  }
 }
 hoverRight(e){
  if(!this.pendingRight||!this.view.hit)return
  const {brick,object,stud}=this.view.hit(e)
  if(!stud)this.consumeRight(brick,object)
 }
 hover(e){
  if(!e.buttons)this.hoverRight(e)
  if(this.held?.lookup){this.held.pointer=e;return}
  if(this.held?.group){
   if(this.held.earlyPress&&e.buttons)return
   const first=!this.held.next
   const moved=this.position(e)
   if(moved){
    this.show([...this.model,...moved],moved.map(id))
    if(first)this.onChange?.()
   }
   return
  }
  const d=this.drag
  if(!d){
   if(e.shiftKey&&!this.targeting)this.pin(this.selection.length&&this.view.pick(e),!!(e.buttons&1),e)
   else this.releasePin()
   return
  }
  if(d.items&&e.buttons&1)this.trigger(e,0)
  // 913 checks the active axis at 05048 and 05626. Let the
  // script close its undo record on a partial release. The other
  // button can immediately pick the brick at its new position.
  if(d.frame(this,e,d.seeking?this.view.pick(e):null)){
   this.finishDrag(d)
   if(e.buttons&3)this.beginDrag(e,e.buttons&1?0:2,this.view.pick(e))
  }
 }
 up(e){
  // 0048CA80 consumes the secondary trigger at the current pixel.
  // A lift can put that pixel in open sky, leaving the event on the
  // original face. Test the last preview before closing the edit.
  if(e?.button===2)this.hoverRight(e)
  if(this.studMode&&e?.shiftKey&&!this.drag&&!this.held){
   this.pinWait=null
   this.pin(this.selection.length&&this.view.pick(e),false,e)
  }
  const d=this.drag
  if(!d)return
  d.frame(this,e||d.event,null,true)
  this.finishDrag(d)
 }
 finishDrag(d){
  this.drag=null
  if(d.items){
   const changed=d.next?.some((b,i)=>b.rot!==d.items[i].rot||b.color!==d.items[i].color||b.pos.some((v,j)=>Math.abs(v-d.items[i].pos[j])>.001))
   this.finishMotion(changed?d.next:null,d.loop?.history.bytes??12)
  }
  else if(d.brick)this.sync()
 }
}
