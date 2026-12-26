import {readAsset} from './resources.js'
import {Track} from './track.js'
import {add,layer,button} from './controls.js'
import {Film} from './film.js'
import {MovieWindow} from './movie-window.js'

// Clock video frames from the original PCM track. This keeps the two
// aligned across seeks, pauses, slow frames and hidden browser tabs.
export class Player{
 constructor(parent,name,x,y,{muted=false,controls=false,windowed=false}={}){
  this.name=name
  this.windowed=windowed
  this.canvas=add(parent,'canvas',x,y)
  this.canvas.className='film'
  this.canvas.hidden=true
  this.ctx=this.canvas.getContext('2d',{alpha:false})
  this.track=new Track(name)
  this.track.muted=muted
  if(controls){
   const bar=this.bar=layer(parent)
   bar.className='film-bar paused'
   const toggle=this.canvas.onclick=()=>{
    if(this.track.paused)this.play().catch(()=>{})
    else this.track.pause()
   }
   this.toggle=button(bar,'Play movie',0,0,toggle)
   this.slider=add(bar,'input')
   this.slider.type='range'
   this.slider.disabled=true
   this.slider.step='any'
   this.slider.setAttribute('aria-label','Seek movie')
   this.slider.oninput=()=>{this.track.currentTime=+this.slider.value}
   this.clock=add(bar,'span')
   this.buttons(false)
  }
  this.track.onplaying=()=>{
   this.buttons(true)
   this.tick()
  }
  this.track.onpause=()=>{
   cancelAnimationFrame(this.raf)
   this.buttons(false)
  }
  this.track.onseeked=()=>this.refresh()
  this.track.onended=()=>this.onended?.()
  this.track.onerror=()=>this.onerror?.()
  this.request=new AbortController()
 }
 buttons(playing){
  if(!this.bar)return
  this.bar.classList.toggle('paused',!playing)
  this.toggle.textContent=playing?'Ⅱ':'▶'
  this.toggle.setAttribute('aria-label',playing?'Pause movie':'Play movie')
 }
 async open(){
  const response=await readAsset('./art/trainer/'+this.name,{signal:this.request.signal})
  if(!response.ok)throw Error('Missing film '+this.name)
  const film=this.film=new Film(new Uint8Array(await response.arrayBuffer()))
  if(this.request.signal.aborted)return
  const frame=await film.frame(0)
  if(this.request.signal.aborted)return
  this.canvas.width=this.windowed?640:film.width
  this.canvas.height=this.windowed?480:film.height
  if(this.windowed)this.window=new MovieWindow(this.ctx,film)
  else this.pixels=this.ctx.createImageData(film.width,film.height)
  this.paint(0,frame)
  this.track.data=film.wav
  if(this.slider){
   this.slider.max=(film.wav.length-44)/44100
   this.slider.value=0
   this.slider.disabled=false
  }
 }
 async play(){
  await (this.ready??=this.open())
  if(!this.request.signal.aborted){
   await this.track.play()
   if(this.request.signal.aborted)this.track.pause()
  }
 }
 tick(){
  this.refresh()
  cancelAnimationFrame(this.raf)
  if(!this.track.paused&&!this.request.signal.aborted)this.raf=requestAnimationFrame(()=>this.tick())
 }
 refresh(){
  const time=this.track.currentTime
  if(this.slider){
   this.slider.value=time
   this.clock.textContent=Math.floor(time/60)+':'+String(Math.floor(time)%60).padStart(2,'0')
  }
  const index=Math.min(this.film.count-1,Math.max(0,Math.floor(time*this.film.fps)))
  if(index===this.next)return
  this.next=index
  this.film.frame(index).then(frame=>{
   if(!this.request.signal.aborted&&index===this.next)this.paint(index,frame)
  }).catch(()=>this.onerror?.())
 }
 paint(index,frame){
  if(this.window)this.window.paint(this.ctx,this.film,frame)
  else{
   this.film.rgba(frame,this.pixels.data)
   this.ctx.putImageData(this.pixels,0,0)
  }
  this.canvas.dataset.frame=index
  this.next=index
  this.canvas.hidden=false
 }
 destroy(){
  this.request.abort()
  cancelAnimationFrame(this.raf)
  const a=this.track
  a.onplaying=a.onpause=a.onseeked=a.onended=a.onerror=null
  a.pause()
  this.bar?.remove()
  this.canvas.remove()
 }
}
