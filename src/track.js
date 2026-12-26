import {readAsset} from './resources.js'
import {pcmBuffer} from './wave.js'

// Keep both audio clocks running, including when the browser throttles
// animation in a hidden tab. The scripts use sample positions for speech
// and motion. Silence the two outputs without changing the player's mute
// setting or starting a context that was paused by the game.
const outputs=new WeakMap()
export function pageOutput(context){
 let gain=outputs.get(context)
 if(!gain){
  gain=context.createGain()
  const update=()=>{gain.gain.value=document.hidden?0:1}
  update()
  document.addEventListener('visibilitychange',update)
  gain.connect(context.destination)
  outputs.set(context,gain)
 }
 return gain
}

// Narration and movies continue when the trainer pauses the world.
// Use a separate clock so suspending the engine cannot stop a lesson.
let shared
function clock(){
 if(!shared)shared=new AudioContext({latencyHint:'interactive'})
 return shared
}

export class Track{
 constructor(src,data){
  this.src=src
  this.data=data
  this.offset=0
  this.paused=true
  this.volume=1
  this.token=0
 }
 async load(){
  let bytes=this.data
  if(!bytes){
   const r=await readAsset(this.src)
   if(!r.ok)throw Error('Missing audio '+this.src)
   bytes=await r.arrayBuffer()
  }
  this.buffer=pcmBuffer(clock(),bytes)
  this.data=null
 }
 get duration(){return this.buffer?.duration||0}
 get currentTime(){
  if(this.paused||!this.node)return this.offset
  const t=this.offset+(shared.currentTime-this.started)*this.playbackRate
  return this.loop?t%this.duration:Math.min(this.duration,t)
 }
 set currentTime(value){
  const resume=!this.paused
  this.pause()
  this.offset=Math.max(0,Math.min(this.duration,value))
  this.onseeked?.()
  if(resume)this.play().catch(()=>this.onerror?.())
 }
 playbackRate=1
 async play(){
  const context=clock()
  const resuming=context.state==='suspended'?context.resume():null
  // A browser awaiting a gesture may leave resume() pending. After
  // activation a slow device is allowed to finish opening the output.
  const activation=globalThis.navigator?.userActivation?.hasBeenActive
  const token=++this.token
  this.paused=false
  await Promise.all([this.ready??=this.load(),resuming&&!activation?Promise.race([resuming,new Promise(resolve=>setTimeout(resolve,250))]):resuming])
  if(token!==this.token||this.node)return
  if(context.state==='suspended'){
   this.paused=true
   throw new DOMException('Click to enable audio','NotAllowedError')
  }
  if(this.offset>=this.duration)this.offset=0
  const node=this.node=context.createBufferSource()
  node.buffer=this.buffer
  node.loop=!!this.loop
  node.playbackRate.value=this.playbackRate
  this.gain=context.createGain()
  this.gain.gain.value=this.muted?0:this.volume
  node.connect(this.gain).connect(pageOutput(context))
  node.onended=()=>{
   this.pause()
   this.offset=this.duration
   this.onended?.()
  }
  this.started=context.currentTime
  node.start(0,this.offset)
  this.onplaying?.()
 }
 pause(){
  this.token++
  this.offset=this.currentTime
  this.paused=true
  if(!this.node)return
  this.node.onended=null
  this.node.stop()
  this.node.disconnect()
  this.gain.disconnect()
  this.node=null
  this.onpause?.()
 }
}
