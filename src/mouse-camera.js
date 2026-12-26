// SS3DLEGO 0048D4D0 handles WM_MOUSEMOVE. Its message table has
// no middle-down or middle-up entries. 0047EDE0 detects the change
// in bit 2 and toggles proportional navigation at the pointer.
import {mousePixels,rgb565,highColour} from './display.js'
import {ProportionalCamera,mouseInputs} from './proportional.js'

export class MouseCamera {
 constructor(app){
  this.app=app
  this.view=app.view
  this.tick=this.tick.bind(this)
  this.active=false
  this.armed=false
  this.frame=null
 }
 sample(e){
  if(!this.active&&!this.armed&&!(e.buttons&4))return false
  const [x,y]=mousePixels(this.view,e)
  const changed=e.type==='pointermove'&&e.button!==1&&(this.x!==x||this.y!==y)
  this.x=x;this.y=y
  this.buttons=e.buttons
  if(changed){
   if(e.buttons&4)this.armed=true
   else this.toggle()
  }
  if(!this.active)return false
  this.update()
  return true
 }
 outside(e){
  // VIS.DEV 100067C4 also reads GetCursorPos while over the other
  // Creator forms. It rejects a new button press outside the viewer.
  if(!this.active||this.view.lost||this.dial)return
  const [x,y]=mousePixels(this.view,e)
  this.x=x;this.y=y
  this.buttons&=e.buttons
  if(e.type==='pointermove')this.toggle()
  if(this.active)this.update()
 }
 toggle(){
  if(!this.armed||this.buttons&4)return
  this.armed=false
  if(this.active)return this.cancel()
  const {view,x,y}=this
  const {width,height}=view.viewport
  if(x<0||y<0||x>=width||y>=height)return
  view.stopTravel()
  this.active=true
  this.centre=[x,y]
  // 004839B0 / 00483AE0 draw the 13-pixel device marker after
  // rendering the scene. Clip at the edges of the viewer's window.
  const area=this.area=document.createElement('div')
  const box=document.createElement('div')
  area.style.cssText='overflow:hidden;pointer-events:none'
  box.style.cssText='width:13px;height:13px;border:1px solid black'
  box.style.boxShadow='inset 0 0 0 1px '+(rgb565?'#cdcecd':highColour?'#cecece':'#ccc')
  box.style.left=(x-6)+'px'
  box.style.top=(y-6)+'px'
  area.append(box)
  view.canvas.after(area)
  this.resize()
 }
 resize(){
  if(!this.area)return
  const {x,y,width,height}=this.view.viewport
  Object.assign(this.area.style,{left:x+'px',top:y+'px',width:width+'px',height:height+'px'})
 }
 update(){
  if(this.dial||this.app.panel.page==='views')return this.rest()
  const {width,height}=this.view.viewport
  const mouse={x:this.x-this.centre[0],y:this.y-this.centre[1],width,height,buttons:this.buttons}
  const type=this.app.play?.subject?this.app.play.rig.type:39
  if(!mouseInputs(mouse,type).some(Boolean))return this.rest()
  this.control={mouse}
  if(this.app.play?.subject)this.app.play.navigation=this.control
  else if(this.frame==null){
   this.last=performance.now()
   this.frame=requestAnimationFrame(this.tick)
  }
 }
 tick(t){
  this.frame=null
  if(!this.control||!this.active)return
  if(this.view.lost||this.app.play?.paused||this.app.play?.subject||this.view.navigator)return this.rest()
  this.rig??=new ProportionalCamera(this.view)
  this.rig.advance(this.control,0,(t-this.last)/1000)
  this.last=Math.max(t,this.last)
  this.frame=requestAnimationFrame(this.tick)
 }
 rest(){
  if(this.frame!=null)cancelAnimationFrame(this.frame)
  if(this.control&&this.app.play?.navigation===this.control)this.app.play.navigation=null
  if(this.rig)this.view.onTravelEnd?.()
  this.frame=this.rig=this.control=null
 }
 cancel(){
  this.rest()
  this.armed=this.active=false
  this.area?.remove()
  this.area=null
 }
}
