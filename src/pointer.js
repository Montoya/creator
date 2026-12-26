// VIS.DEV keeps the current pointer state. Master Controller 913 reads
// the latest sample once per engine frame. Deliver a new gesture at once,
// then coalesce browser events, including those from high-rate mice.
import {lib} from './data.js'

export class BuildPointer{
 constructor(editor,request=fn=>requestAnimationFrame(fn),cancel=id=>cancelAnimationFrame(id)){
  this.editor=editor
  this.period=lib.frameMs
  this.request=request
  this.cancel=cancel
  this.tick=this.tick.bind(this)
  this.stop()
 }
 stop(){
  if(this.frame!=null)this.cancel(this.frame)
  this.frame=this.active=this.event=this.repeat=null
  this.queued=this.again=this.middle=false
  this.due=0
 }
 get motion(){
  const {drag,held}=this.editor
  return drag||(held?.group?held:null)
 }
 schedule(){
  if(this.frame==null)this.frame=this.request(this.tick)
 }
 down(e){
  this.stop()
  this.middle=e.button===1
  this.editor.down(e)
  // If the secondary button stays down at the same pixel, sample
  // one further viewer tick. The next identical tick consumes and
  // replaces the same trigger. A move or release cancels the wait.
  if(e.button===2&&this.editor.drag?.event){
   this.repeat=this.editor.drag
   this.due=performance.now()+this.period
   this.schedule()
  }
 }
 move(e,time=performance.now()){
  // A second button arrives as pointermove. A middle press by
  // itself doesn't enter controller 913 (MouseB() & 3).
  if(this.middle&&e.buttons&3)return this.down(e)
  const motion=this.motion
  if(this.active!==motion)this.stop()
  // Until Mouse3D first hits a brick and the two-pixel threshold is
  // crossed, respond to a new press even on very short clicks.
  if(!motion||motion.seeking||motion.brick&&!motion.items){
   this.editor.hover(e)
   if(!motion?.items)return
   this.active=motion
   this.event=e
   this.again=true
   this.due=time+this.period
   this.schedule()
   return
  }
  this.active=motion
  this.event=e
  this.queued=true
  if(time>=this.due)this.sample(time)
  else this.schedule()
 }
 sample(time){
  const motion=this.active
  const before=motion.next
  this.queued=false
  this.editor.hover(this.event)
  if(motion!==this.motion)return this.stop()
  // Keep polling through Tilt_Horizon and until the placement settles.
  // Once stationary, finish the stereo probe and stop requesting frames.
  this.again=!!(motion.waiting||motion.next!==before||motion.contact)
  this.due=this.due&&time-this.due<this.period?this.due+this.period:time+this.period
  this.schedule()
 }
 tick(time){
  this.frame=null
  if(this.repeat){
   if(this.repeat!==this.motion)return this.stop()
   if(time<this.due)return this.schedule()
   const {event}=this.repeat
   this.stop()
   this.editor.trigger(event,2,true)
   return
  }
  if(this.motion!==this.active||!this.event)return this.stop()
  if(time<this.due)return this.schedule()
  if(this.queued||this.again)return this.sample(time)
  this.active.loop?.resume()
 }
 cameraChanged(){
  if(this.active&&this.active===this.motion){
   this.queued=true
   this.schedule()
  }
 }
 flush(){
  if(this.active&&this.active===this.motion&&this.queued){
   this.queued=false
   this.editor.hover(this.event)
  }
 }
 up(e){
  this.middle=false
  if(!this.editor.drag)return this.editor.up(e)
  this.flush()
  this.stop()
  this.editor.up(e)
 }
}
