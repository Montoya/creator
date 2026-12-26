// Clock input to recorded Play sessions, shared by node and browser checks.
// The only external inputs are the time seed, frame periods and readings
// from the two clock functions. Program names, PCs and generator indices
// are assertions. No pose or movement data is loaded by this module.
import {Script} from '../src/scl.js'
import {scriptRandom,cadStream} from '../src/random.js'

import {lib} from '../src/data.js'
import {waveData} from '../src/wave.js'
import {effectRate} from '../src/mixer.js'

// The Play screens can be measured much faster than real time. A
// greeting at 869:06259 waits for the sound device to finish the PCM
// clip. The test uses the CD length, pitch and an estimated output
// delay. BoxedWine reports a 30 ms queue at startup. See the limits
// in device.min and device.max for a particular recording.
function timeGreeting(vm,bank,now,device){
 const h=vm.host,note=h.sound,remaining=h['sound?']
 let voice=null
 h.sound=(id,pitch,...args)=>{
  const handle=note(id,pitch,...args)
  if(id>=22&&id<=25){
   const {frames,rate}=waveData(bank.get('./art/audio/'+lib.effects[id-1]+'.wav').bytes)
   const hz=rate*effectRate(pitch,rate)
   voice={handle,hz,end:now()+frames*1000/hz}
   device.clips++
  }
  return handle
 }
 h['sound?']=handle=>{
  if(voice?.handle===handle){
   // Report the whole interval of integer delays consistent with
   // these device queries. The PC mixer advances independently of
   // the script clock. A one-tick change alters subsequent draws.
   const elapsed=now()-voice.end
   const left=Math.max(0,Math.ceil((device.delay-elapsed)*voice.hz/1000))
   if(left)device.min=Math.max(device.min,Math.floor(elapsed)+1)
   else device.max=Math.min(device.max,Math.floor(elapsed))
   return left
  }
  return remaining(handle)
 }
}

export function recordedClock({seed,names,orders,frames,audioDelay=30,buildDraws=0},bank){
 if(!Number.isInteger(audioDelay)||audioDelay<0||audioDelay>30)throw Error('Invalid playback delay')
 const execs=new Map(),errors=[]
 const state={readings:0,updates:0,launches:0}
 const device={delay:audioDelay,clips:0,min:0,max:30}
 let inStep=false,clicked=false
 let blast,impacts
 const projectiles=names.includes('projectile-0-46')
 const chained=names.includes('detonate-2-243')
 let tick=-1,cursor,sites,last,expected,master,launches,first,previous=1
 const wrong=(...msg)=>{
  if(errors.length<6)errors.push([tick,...msg])
 }
 function validate(){
  if((projectiles||chained)&&impacts!==launches.length)wrong('impacts',launches.length,impacts)
  if(cursor!==sites.length)wrong('missed readings',sites.slice(cursor,cursor+2))
  if(expected!==scriptRandom.index)wrong('end of frame',expected,scriptRandom.index)
 }
 function begin(){
  if(tick>=0)validate()
  if(++tick>=frames.length)throw Error('Past end of clock recording')
  let [dt,end,order,ms,...changes]=frames[tick]
  expected=end
  cursor=0
  sites=[]
  launches=[]
  blast=impacts=0
  master=undefined
  let n=0
  for(const [i,value]of orders[order].entries()){
   if(changes[n]===i){
    ms+=changes[n+1]
    n+=2
   }
   const k=names[Math.floor(value/56)],advance=value%56-1
   const random=advance===-1?-1:(previous+advance)%55
   if(k==='update')master=ms
   else if(k==='blast')launches.push(ms)
   // The port activates the palette when Play starts. In the viewer
   // it receives its first update after the lamps, before the cars.
   else if(!tick&&k==='time-0-278')first=ms
   // Monitors.select evaluates the marker on the mouse press.
   // 1125 consumes that same marker during the following traversal.
   else if(k==='cameraList-0-715'&&clicked){
    clicked=false
    state.readings++
   }
   else sites.push([k,ms,random])
  }
  if(n!==changes.length)throw Error('Invalid clock changes at '+tick)
  if(clicked)throw Error('Selection outside the monitor list at '+tick)
  last=sites[0]?.[1]??first
  previous=end
  return dt
 }
 function read(script){
  // Selecting a console calls 1125 between frames. The clock only
  // affects the scroll marker (16), never the selection marker (3).
  if(!inStep&&script.name==='cameraList'){
   if(script.markers[16])throw Error('Scroll timing unavailable')
   if(script.markers[3])clicked=true
   return last
  }
  const k=script.name.includes('_')?script.name.slice(0,3):script.name
  if(!execs.has(k))execs.set(k,new Set())
  const list=execs.get(k)
  // Each launch reactivates the same finite stock of SCL 042
  // programs even if the transient browser mesh has been released.
  const instance=k==='projectile'?script.host.me:script
  list.add(instance)
  // The hinge owners all call the same copy of SCL 1144.
  const key=k+'-'+(k==='hinge'||k==='navigation'?0:[...list].indexOf(instance))+'-'+script.pc
  if(!tick&&key==='time-0-77')return first
  state.readings++
  if(!tick&&key==='time-0-278')return first
  const entry=sites[cursor++]
  if(!entry||entry[0]!==key)wrong('script',entry?.[0],key)
  if(entry?.[2]>=0&&entry[2]!==scriptRandom.index)wrong('random',key,entry[2],scriptRandom.index)
  if(entry)last=entry[1]
  return last
 }
 // Further Play sessions in one recording continue the same stream.
 if(seed!=null)scriptRandom.seed(seed)
 // A Save from My Toy Box can advance the viewer's generator before
 // the first Play tick. The seed still belongs to engine startup.
 for(let i=0;i<buildDraws;i++)scriptRandom.next()
 begin()
 const run=Script.prototype.run
 Script.prototype.run=function(time,...args){
  const h=this.host,old=h.vrtime
  // Windows includes the time taken switching modes in its first
  // frmrate(). It matters to e.g. the Minifigure greeting at 05717.
  const fps=h.fps
  if(!tick)h.fps=Math.fround(1000/frames[0][0])
  h.vrtime=()=>read(this)-(h.clockBase??0)
  try{return run.call(this,time,...args)}
  finally{h.vrtime=old;h.fps=fps}
 }
 function bind(play){
  if(bank)for(const a of play.units){
   if(a.runtime?.figure)timeGreeting(a.runtime.figure,bank,()=>last,device)
  }
  const pool=play.explosives.fragments
  const {launch,spin,update}=pool
  pool.random=cadStream()
  // Two independent shots can impact within one frame. Each
  // Explode call sets the clock for its own set of fragments.
  if(chained){
   // In the first sample town, a chain of charges can issue several
   // Explode calls within one traversal. Each selection begins a new
   // group even when it doesn't dislodge any pieces.
   const {select}=play.structures
   play.structures.select=function(...args){
    blast=impacts++
    return select.apply(this,args)
   }
  }else if(projectiles){
   const {impact}=play.explosives
   play.explosives.impact=function(...args){
    if(args[3])blast=impacts++
    return impact.apply(this,args)
   }
  }
  pool.launch=function(mesh,now,point,box){
   if(launches[blast]==null)throw Error('Unexpected blast at tick '+tick)
   state.launches++
   const f=launch.call(this,mesh,launches[blast],point,box)
   // Keep the dispatch tick separate from the clock of the trajectory.
   f.launched=now
   // Property 5 was advanced at frame start, before any launches.
   f.rotationTime=master
   return f
  }
  pool.spin=function(){
   if(master==null)throw Error('No clock for flying parts at '+tick)
   spin.call(this,master)
  }
  pool.update=function(){
   state.updates++
   update.call(this,master)
  }
  const step=play.step
  play.step=function(){
   play.frameMs=begin()
   inStep=true
   step.call(play)
   inStep=false
  }
 }
 function finish(){
  validate()
  Script.prototype.run=run
  return {steps:tick+1,...state,device:device.clips?device:undefined,errors}
 }
 return {bind,finish}
}
