// Compare a scene after one complete SS3D traversal. Observe each
// outer script once, including its nested calls into shared routines.
import {lib} from '../src/data.js'
import {scriptRandom,cadStream} from '../src/random.js'
import {makeApp,isolatedFragments} from './test-play.mjs'
import {Script} from '../src/scl.js'
import {CollisionSpace} from '../src/play-collision.js'
import {Mechanism} from '../src/mechanism.js'
import {Action} from '../src/action.js'

const word=x=>Math.round(x*65536/360)<<16>>16
const fields=['SPEED','TOP SPEED','REVERSE','HIT BRAKES','STOPPED','PHASE']

const events=[]
const calls=[],clips=[],hits=[],turns=[]
const run=Script.prototype.run
let current
Script.prototype.run=function(time){
 const parent=current
 if(parent)return run.call(this,time)
 current=this
 const turn=this.host.HingeRot
 if(turn)this.host.HingeRot=(...args)=>{
  const result=turn(...args)
  turns.push(current)
  return result
 }
 // The monitor suite (1125) runs separately from the town scripts.
 const signal=this.me!==1125&&this.host.fireevnt
 if(signal)this.host.fireevnt=(...args)=>{
  events.push(args.slice(0,2))
  return signal(...args)
 }
 const sound=this.host.sound
 if(sound)this.host.sound=(...args)=>{
  clips.push(args.slice(0,3))
  return sound(...args)
 }
 try{return run.call(this,time)}
 finally{
  if(turn)this.host.HingeRot=turn
  if(sound)this.host.sound=sound
  if(signal)this.host.fireevnt=signal
  current=parent
 }
}
const sample=scriptRandom.sample
scriptRandom.sample=function(limit){
 calls.push([current,limit])
 return sample.call(this,limit)
}
const moving=CollisionSpace.prototype.moving
CollisionSpace.prototype.moving=function(runtime,...args){
 const hit=moving.call(this,runtime,...args)
 hits.push(hit===-1?-1:hit?.node.id??0)
 return hit
}
for(const type of [Mechanism,Action]){
 const obstacle=type.prototype.collision
 type.prototype.collision=function(id){
  const hit=obstacle.call(this,id)
  hits.push(hit)
  return hit
 }
}

// Observe the sound API at the same boundary as FlightTown. Handles
// count up for every new voice, including restarts after silence.
function watchFlight(play,log){
 play.explosives.fragments.random=cadStream()
 const normal=play.audio.play.bind(play.audio)
 let handles=0
 play.audio.play=(id,options)=>{
  if(id!==lib.effects[35])return normal(id,options)
  const handle=++handles
  log.push(['sound',handle,36,options.pitch,options.level,options.channel])
  return {
   set loop(on){log.push(['loop',handle,+on])},
   mix(level){log.push(['level',handle,level])},
   setPitch(pitch){log.push(['pitch',handle,pitch])}
  }
 }
}

export function traceScene(items,compare,flight){
 function clear(){
  events.length=calls.length=clips.length=hits.length=turns.length=0
  files.length=0
 }
 events.length=calls.length=clips.length=hits.length=turns.length=0
 scriptRandom.seed(128)
 const {play,sounds:files}=makeApp(items)
 const panel=play.explosives
 if(flight)watchFlight(play,flight)
 else isolatedFragments(panel)
 const names=new Map(),units=new Map(),hinges=new Map()
 const scheduled=play.schedule.filter(e=>!e.system||e.id===913)
 for(const {actor,control,id}of play.schedule){
  if(actor){
   const r=actor.runtime
   units.set(id,r)
   if(r.figure)names.set(r.figure,id)
   for(const vm of [r.program,r.face,r.exhaust])if(vm)names.set(vm,r.body(vm.me).node?.id??id)
  }
  if(control){
   const r=control.runtime
   if(control.action==='hinge')hinges.set(id,control)
   if(r.siren)names.set(r.siren,id)
   if(r.hinge)names.set(r.hinge,id)
   if(r.script)names.set(r.script,r.flash?.node.id??id)
  }
 }

 function inspect(i,actors,states,collisions,sounds,draws,notifications,debris,angles,blastAudio){
  compare(i,'notifications',events.splice(0),notifications)
  for(const [j,id]of actors.entries()){
   const rt=units.get(id)
   const pivot=rt.actor.movable?rt.root.pivot:rt.driver.pivot
   const flight=rt.root.pose?.debris?.frame.child
   const center=flight?flight.pos.map((v,k)=>v+flight.pivot[k]):rt.root.pos.map((v,k)=>v+pivot[k])
   const record=[...center,...(flight?(flight.rot||[0,0,0]):rt.root.rot.map(word)),...fields.map((k,n)=>states[j][6+n]==null?null:rt.props[k])]
   compare(i,'actor '+id,record,states[j])
  }
  const fragments=panel.fragments.active.map(f=>[f.frame.child.node.id,f.start,f.velocity,f.pos,f.size,f.current,f.spin])
  compare(i,'fragments',fragments,debris)
  const blasts=files.splice(0).filter(k=>k===lib.effects[34]).length
  if(blastAudio!=null)compare(i,'blast sounds',blasts,blastAudio)
  compare(i,'random',calls.splice(0).map(([v,n])=>[names.get(v)??v?.name,n]),draws)
  compare(i,'sound',clips.splice(0),sounds)
  const rotations=turns.splice(0).map(v=>{
   const id=names.get(v)
   return [id,((hinges.get(id)?.angle%360)+360)%360]
  })
  if(angles)compare(i,'hinges',rotations,angles)
  compare(i,'contacts',hits.splice(0),collisions.map(row=>row[1]))

 }
 return {play,units,scheduled,panel,inspect,clear}
}
