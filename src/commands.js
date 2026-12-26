import {buildSound} from './mixer.js'
import {Script,field} from './scl.js'
import {FrameClock} from './time.js'
import {DragHistory} from './history.js'
import {colourProfile,paintOf,paintBrick} from './colours.js'
import {paintCoverage} from './coverage.js'
import {selectParts} from './body-selection.js'
import {bounds,unit,spec,sub,scale,memberOrder,keepOrder,selectionTree} from './data.js'
import {CollisionHistory,intersects,linkTest,move,rotate,translate,linkedGroup} from './connections.js'

// The original UI writes command numbers to SCL markers. The operation
// scripts call back into LegoCAD to query and transform the current selection.
function motion(name,selected,rest,parameters){
 let proposed=selected,done=false,edited=false
 const collisions=parameters.collisions??new CollisionHistory()
 const markers={11:parameters.arrow||0}
 const globals={889:[1],913:[],1038:[0,1,2,3,4,5,6]}
 const position=()=>scale(bounds(proposed).min,unit).map(Math.round)
 const pos=position()
 const setPosition=()=>position().forEach((v,i)=>pos[i]=v)
 // The SCL programs temporarily displace the selection to test contact
 // and may roll back the first attempt at a diagonal move.
 const atPosition=()=>{
  const offset=sub(pos,position())
  return offset.some(Boolean)?translate(proposed,scale(offset,1/unit)):proposed
 }
 const host={
  markers,globals,first:name==='step',
  HiLite:()=>{},sound:(...args)=>buildSound(parameters.play,...args),
  LegoUndo:action=>{if(action===4)done=true;return 0},
  IsLinked:()=>+linkedGroup(proposed,rest),
  xpos:()=>field(pos,0),ypos:()=>field(pos,1),zpos:()=>field(pos,2),
  yrot:()=>-parameters.azimuth*180/Math.PI,
  RotBrick:()=>{
   parameters.history?.turn()
   proposed=rotate(atPosition(),undefined,parameters.scene)
   setPosition()
   return 1
  },
  MoveBy:(id,x,y,z)=>{
   parameters.history?.move()
   proposed=move(atPosition(),rest,[x,y,z],collisions)
   setPosition()
   return 0
  },
  Intersct:()=>+intersects(atPosition(),rest,undefined,collisions),
  Link:()=>linkTest(atPosition(),rest)
 }
 const script=new Script(name,host)
 return {
  get queued(){return markers[11]},
  get done(){return done},
  // Rotate / Colour reuse the open LegoUndo group. The step script
  // continues at its waitf with the new body, even on a blocked move.
  edit(items){
   edited=true
   proposed=items
   setPosition()
  },
  run(time,arrow=0){
   markers[11]=arrow
   script.run(time)
   return proposed
  },
  result(){
   if(!done||proposed===selected||!edited&&proposed.every((b,i)=>b.rot===selected[i].rot&&b.pos.every((n,j)=>n===selected[i].pos[j])))return
   return proposed
  }
 }
}
export function selectionCommand(name,selected,rest,parameters={}){
 if(!selected.length)return
 const op=motion(name,selected,rest,parameters)
 op.run(1,parameters.arrow)
 if(name==='step')op.run(300)
 return op.result()
}

// 941 opens one undo record for the entire key hold. The viewer writes
// marker 11 every frame. The script itself waits 250 ms after the first
// step and a single game frame between subsequent attempts.
export class StepMovement{
 constructor(selected,rest,parameters){
  this.clock=new FrameClock()
  this.input=this.arrow=parameters.arrow
  this.history=new DragHistory()
  this.collisions=new CollisionHistory()
  this.op=motion('step',selected,rest,{...parameters,history:this.history,collisions:this.collisions})
  this.time=1
  this.items=this.op.run(this.time,this.arrow)
  this.released=false
 }
 // 941 clears marker 11 at 01308, then waits for its repeat delay.
 // A subsequent input frame can leave another marker in that slot.
 // Key-up stops further writes but does not erase that pending step.
 get pending(){return this.op.queued===this.arrow}
 edit(items){
  this.op.edit(items)
  this.items=items
 }
 hold(arrow){
  this.input=arrow
  this.released=false
 }
 release(){this.released=true}
 advance(dt){
  const before=this.items
  for(let i=this.clock.consume(dt);i>0;i--){
   if(this.released&&!this.pending)break
   // 941 tests the original direction only after the wait. A changed
   // marker ends the group at 01364 and is cleared at 01418. The next
   // viewer tick can start a new one if that key is still down.
   if(this.op.done){
    this.restart=(i-1)*this.clock.period+this.clock.remainder
    break
   }
   this.time+=this.clock.period
   this.items=this.op.run(this.time,this.released?this.op.queued:this.input)
  }
  return before!==this.items
 }
 finish(){
  // Force completion when another action takes over or focus is lost.
  if(!this.op.done)this.op.run(this.time+300)
  return this.op.result()
 }
}
// 10005300 ORs together the masks of all chosen components, excluding
// their existing colours. The Colour script asks ColBrick to try one
// value on the entire selection at a time, including on a backwards cycle.
export function paintOptions(selected){
 let mask=0,variable,fixed
 const accepted=new Set()
 for(const b of memberOrder(selected)){
  const {primary,parts}=colourProfile(spec(b.key).root)
  for(const part of parts){
   const current=paintOf(b,part)??part.current
   if(part===primary){
    if(part.choices.size!==1||(spec(b.key).root.flags?.[0]&4))variable??=current
    else fixed=current
   }
   for(const colour of part.choices){
    accepted.add(colour)
    if(colour!==current)mask|=1<<colour
   }
  }
 }
 return {current:variable??fixed??-1,mask,accepted}
}
export function recolour(selected,requested,delta=1,play=()=>{},scene=selected){
 if(!selected.length)return
 const {current,mask,accepted}=paintOptions(selected)
 let result
 const script=new Script('colour',{
  globals:{889:[1],1038:[0,1,2,3,4,5,6]},LegoUndo:()=>0,
  sound:(...args)=>buildSound(play,...args),
  ColBrick:(obj,value)=>{
   if(value===-2)return mask
   if(value===-1)return current
   if(!accepted.has(value))return -1
   result=value;return value
  }
 })
 if(requested!=null){
  script.locals[0]=requested
  script.locals[1]=1
 }
 script.locals[3]=delta
 script.run(1)
 if(result==null)return
 const masks=paintCoverage(scene,memberOrder(selected),result)
 const changes=selected.map(b=>paintBrick(b,result,masks.get(b))??b)
 if(changes.some((b,i)=>b!==selected[i]))return keepOrder(selected,changes)
}

// Marker 4 passes 100 plus the requested mode to SCL Select. It changes
// the rule for the next pick without discarding the existing selection.
export const selectModes=['single','above','below','up','down','group','colour']
export function selectCommand(mode,part,items,previous,multiple,node,net){
 const index=selectModes.indexOf(mode)
 let next=previous
 const script=new Script('select',{
  globals:{1038:[0,1,2,3,4,5,6]},
  HiLite(){},LegoUndo(){return 0},Unlink(){return next[0]||0},
  Select(id,options){
   const found=selectParts(part,items,selectModes[options&15],node,net).map(b=>b.id)
   if(options&0x1000){
    const drop=new Set(found)
    next=previous.filter(n=>!drop.has(n))
   }else if(options&0x800){
    // 10007eac appends the previous selection after the new traversal.
    next=Array.from(new Set([...found,...previous]))
   }else next=found
   return next.length
  }
 })
 script.locals[1]=100+index
 script.run()
 if(!part)return selectModes[script.locals[1]]
 script.locals[0]=part.id
 if(multiple)script.locals[1]|=previous.includes(part.id)?0x1000:0x800
 script.run()
 return next
}

// Search for Properties, object 997. A selection of several bricks is
// represented by a temporary parent with one child per selected unit.
// The property owner of a pre-built vehicle is its embedded minifigure.
export function propertyTarget(items){
 if(!items.length)return null
 const nodes={}
 const root=items.length===1?1:items.length+1
 for(const [i,item] of items.entries()){
  const {kind,controller}=spec(item.key)
  const dialog=controller?.kind||kind
  if(dialog)nodes[i+1]={'VB DIALOGUE':dialog}
 }
 let target=null
 const vm=new Script('properties',{
  objects:nodes,globals:{889:[root]},markers:{1:0},budget:50000+items.length*140,
  numchild:id=>id===root&&items.length>1?items.length:0,
  child:()=>1,gsibling:(id,n)=>id+n,
  'attr?':id=>+!!nodes[id],
  fireevnt:(event,id)=>{if(event===0&&id>0)target=items[id-1]}
 })
 vm.run()
 return target
}

// Paint Mode Cursor, 787. NewCol returns all available colour bits for
// the proposed selection, including Ctrl additions, excluding prior dye.
export function brushCursor(brick,items,mode,color,selected,multi,node,net){
 let cursor=-1
 const vm=new Script('brush',{
  markers:{1:2},objects:{885:{Mouse:1}},
  globals:{889:[0,selectModes.indexOf(mode)],918:[color]},
  Mouse3D:(kind,id)=>{id.write(brick.id);return 6},
  dflags:()=>2,parent:()=>0,KbdShift:()=>multi?4:0,Selected:()=>+selected.includes(brick),
  NewCol:(id,options)=>{
   const group=selectParts(brick,items,selectModes[options&15],node,net)
   return paintOptions(options&0x800?[...group,...selected]:group).mask
  },
  getmsimg:()=>cursor,setmsimg:value=>cursor=value
 })
 vm.run()
 return cursor===277
}

// Master Controller sets counter 1 to 350 ms. Rotate, Colour and Undo
// compare vrtime() > nTime. The copy and delete branches share that
// check, with twice the interval after Delete. A browser's OS repeat
// stream is independent of the engine frame period.
export const repeatMs=350
const delayFor=key=>key===9?repeatMs*2:repeatMs
const timers={1:0,2:1,8:2,9:2,21:3,22:3}

// These deadlines are local variables in SCL 911, 918, 913 and 1038.
// A key release does not clear them. Another key or a toolbar marker
// reaching the same routine must pass its strict vrtime comparison.
export class CommandTimers{
 next=[0,0,0,0]
 remaining(key,time){
  return (this.next[timers[key]]??-1)-Math.trunc(time)
 }
 request(key,time){
  const slot=timers[key]
  if(slot==null)return true
  if(this.remaining(key,time)>=0)return false
  this.next[slot]=Math.trunc(time)+delayFor(key)
  return true
 }
}
export class CommandHold{
 constructor(command,remaining=-1){
  this.clock=new FrameClock()
  this.delay=delayFor(command)
  this.next=remaining<0?this.delay:remaining
  this.fired=0
  this.time=0
 }
 advance(ms){
  const last=this.fired
  for(let n=this.clock.consume(ms);n>0;n--){
   this.time+=this.clock.period
   if(this.time>this.next){
    this.fired=this.time
    this.next=this.time+this.delay
   }
  }
  return this.fired!==last
 }
}
// frmBuildinstructs writes 17/18. The Master Controller owns the repeat,
// the wait after the last step, and event 2 on release (09270..09568).
export class InstructionSequence {
 constructor(stage,total,forward,{show,sound,done}={}){
  this.time=0
  this.clock=new FrameClock()
  this.buttons=0
  const vm=this.vm=new Script('master',{
   me:913,objects:{913:{ViewXRot:-91,Save:0}},globals:{889:[0]},
   markers:{0:forward?17:18,1:3},counters:{1:repeatMs},
   MouseB:()=>this.buttons,mouseb:()=>this.buttons,KbdShift:()=>0,HiLite(){},
   BuildIns:n=>{show?.(n);return 0},
   sound:(...values)=>{sound?.(...values);return 1},
   fireevnt:(...values)=>done?.(...values)
  })
  vm.locals[25]=3
  vm.locals[26]=stage
  vm.locals[27]=total
 }
 get stage(){return this.vm.locals[26]}
 tick(held){
  this.buttons=+held
  this.time+=this.clock.period
  this.vm.run(this.time)
 }
 advance(ms,held){
  for(let i=this.clock.consume(ms);i>0;i--)this.tick(held)
 }
 get active(){return !!this.vm.markers[0]}
}

export function stepCommand(stage,total,forward,play){
 const sequence=new InstructionSequence(stage,total,forward,{sound:(...args)=>buildSound(play,...args)})
 sequence.tick(true)
 return sequence.stage
}

export function undoCommand(restore){
 const markers={}
 const vm=new Script('undo',{
  markers,counters:{1:repeatMs},globals:{889:[0]},
  kill(){},HiLite(){},Unlink:()=>0,LegoUndo:n=>restore(n===0)
 })
 return (back,paint,repeated,time)=>{
  markers[0]=back?21:22
  markers[1]=paint?2:0
  vm.run(1+Math.trunc(time??performance.now()))
 }
}

// Count Objects (7) walks the exact object hierarchy, including hidden
// items. A temporary selection parent also occupies one undo-bin slot.
export function countSelection(items){
 const {root,nodes,links}=selectionTree(items)
 const vm=new Script('count',{budget:100+nodes.length*100,...links})
 vm.locals[0]=root
 vm.run()
 return vm.locals[3]
}
