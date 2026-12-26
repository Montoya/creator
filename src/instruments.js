import {line2} from './gdi.js'
import {picture,add,art} from './controls.js'
import {large,px} from './display.js'
import {clamp} from './data.js'
import {vbRound} from './percent.js'

// frmWalker draws VB Line and Shape controls over the original pictures.
// The form was designed at 15 twips per pixel and scales by 0.78 at 800.
const images=new Map()
function image(id){
 if(!images.has(id)){
  const img=new Image()
  img.src=art(id)
  images.set(id,img)
 }
 return images.get(id)
}
// Form_Load puts the first, level view behind glassAH (005A0AA4).
// Start fetching these two small resources while the consoles are open.
export function prepareHorizon(){
 image('AH_800-1')
 image('ART_HOR_800')
}
const overlays=new WeakMap()
// AIclip2 is a square VB5 ImageList. The second entry (ART_HOR) is
// stretched to the size of the first entry before Overlay(1,2). An
// exact midpoint uses the lower source row. The Image on the form
// clips the bottom of the resulting square.
function instrumentBitmap(img,overlay=false){
 if(!img.complete||!img.naturalWidth)return null
 if(overlays.has(img))return overlays.get(img)
 const surface=document.createElement('canvas')
 const w=surface.width=img.naturalWidth,h=surface.height=img.naturalHeight
 const ctx=surface.getContext('2d')
 if(overlay){
  for(let y=0;y<h;y++){
   const row=Math.floor(((2*y+1)*h-1)/(2*w))
   ctx.drawImage(img,0,row,w,1,0,y,w,1)
  }
 }else ctx.drawImage(img,0,0)
 const pixels=ctx.getImageData(0,0,w,h),p=pixels.data
 for(let i=0;i<p.length;i+=4){
  if(p[i]===255&&p[i+1]===255&&p[i+2]===0)p[i+3]=0
 }
 ctx.putImageData(pixels,0,0)
 overlays.set(img,surface)
 return surface
}
function layout(control){
 return control.coords.map(n=>large?n/15:Math.floor(n/15*.78))
}
// All four frmWalker Line controls use a two-pixel solid pen.
export function needle(ctx,control,coords){
 ctx.fillStyle=control.color
 line2(ctx,...coords.map(vbRound))
}
const single=Math.fround
export function dial([x,y],angle,arm){
 return [x,y,single(x-Math.cos(angle)*arm),single(y-Math.sin(angle)*arm)]
}

// The compass is the only Line where VB converts the values to
// Integers before the control receives them (005a7205..005a7618).
export function compass(bearing,big=large){
 const angle=single(bearing)*3.1412/180
 const c=Math.cos(angle),s=Math.sin(angle)
 const [x,y,start,end]=big?[74,110,20,50]:[56,88,11,39]
 return [x-c*start,y-s*start,x-c*end,y-s*end].map(vbRound)
}

// The speedometer asks for a Single, but 005a692f requests a Long
// for MAXIMUM SPEED. 48b4c0 returns zero for the Single in the disc's
// vehicle records, so 005a6ade skips all writes to the two VB Shapes.
export function dashboard(props,throttle,integerMaximum=false){
 const maximum=integerMaximum?props['MAXIMUM SPEED']||0:0
 const drag=single(props.FRICTION||0)*maximum*10
 const level=drag>0?Math.floor(throttle/drag*20):null
 // The overflow branch takes Sgn of the positive limit at 005a6b37.
 const power=Math.abs(level)>20?20:level
 // Single / Integer is Single. Multiplication by 3.142 promotes
 // the rounded quotient to Double before Sin and Cos.
 const speed=Math.abs(single(single(props.SPEED||0)/50)*3.142)
 return {speed,power}
}
export function flightDisplay(props,big=large){
 const roll=Math.floor(clamp(single(props.ROLL||0),-45,45)/5)
 const pitch=clamp(single(props.PITCH||0),-60,60)
 return {index:roll>=0?roll:9-roll,top:vbRound((big?121:94)-pitch*2)||0}
}

export function altitudeTop(height){
 const ratio=single(single(height)/100)
 return 206-Math.floor(single(ratio*100))
}

// frmWalker stays loaded between views. Its pilot timer is enabled by
// frmViz for a pilot only. Switching the camera mode or either radio
// button redraws the panel without starting the timer again.
export class InstrumentClock{
 angle=null
 dashboardAngle=0
 horizon=flightDisplay({})
 altitude=0
 select(actor,ms){
  this.pilot=!!actor?.isPilot
  this.start=ms
  this.tick=0
 }
 advance(ms,interval){
  const tick=Math.floor((ms-this.start+1e-5)/interval)
  if(this.pilot){
   // frmWalker.tmr_pilot_Timer adds separate Doubles to slots 2
   // and 3 of the Variant array at +64. Reset each only above 360.
   while(this.tick<tick){
    const next=(this.angle||0)+.1
    this.angle=next>360?0:next
    this.dashboardAngle+=.5
    if(this.dashboardAngle>360)this.dashboardAngle=0
    this.tick++
   }
  }else this.tick=tick
  return tick
 }
 // frmWalker is hidden between selections. Its Line controls retain
 // the last timer sample, even when the world has since moved.
 sample(actor,controls,visible){
  const props=actor.runtime?.props||actor.props
  // frmViz enables the compass behind the pilot panel too (005CEDC8).
  // Opening the monitors stops tmr_compass and tmr_dials at 005A2A81,
  // leaving tmr_pilot enabled until a new selection.
  if(visible&&(actor.walker||actor.isPilot))this.heading=compass(props.BEARING||0)
  if(actor.isPilot){
   this.horizon=flightDisplay(props)
   this.altitude=props.HEIGHT||0
   // Before the first driving timer message the car still shows
   // the last position written to dial(2) by the pilot timer.
   this.speedNeedle=dial(layout(controls.dial2),this.dashboardAngle,-20)
  }else if(!actor.walker&&visible){
   const {speed,power}=dashboard(props,actor.runtime?.counters[10]||0,actor.runtime?.driver.node?.integerMaximum)
   this.speedNeedle=dial(layout(controls.dial2),speed,35)
   this.power=power
  }
 }
}

export class Instruments{
 constructor(panel,actor,timers,controls,clock){
  this.clock=clock
  this.actor=actor
  this.controls=timers.instruments
  this.interval=timers[actor.walker?'COMPASS':actor.isPilot?'PILOT':'DIALS'].ms
  this.last=-1
  const {walker,isPilot,type}=actor
  const kind=type==='Camera'?'SLR':walker?'COMPASS':isPilot?'FLIGHTDECK':'DASHBOARD'
  if(kind==='SLR'){
   picture(panel,'BACKGROUND_800_SLRPANE',...controls.xy('ImgSLRview'))
   return
  }
  const [x,y,w,h]=controls.rect(walker?'picboxCompass':isPilot?'flightdeck':'picboxDashboard')
  // The original PictureBox has a one-pixel fixed border. Dashboard
  // and flightdeck use AutoSize (the bitmap sets their client size).
  // The compass control already includes the border in its extent.
  const frame=add(panel,'div',x,y)
  frame.className='instrument-frame fixed-layout'
  const width=px(w)-(walker?2:0),height=px(h)-(walker?2:0)
  frame.style.width=(width+2)+'px'
  frame.style.height=(height+2)+'px'
  picture(frame,'BACKGROUND_'+kind+'_800')
  if(isPilot){
   // glassAH is an Image. VB rounds it through the same Move call as
   // the other controls, independently of the truncated Line endpoints.
   const [left,top,w,h]=controls.rect('glassAH')
   this.horizonRect=[left-x,top-y,w,h].map(px)
   this.horizons=Array.from({length:19},(_,i)=>image('AH_800-'+(i+1)))
   this.glass=image('ART_HOR_800')
  }
  const canvas=add(frame,'canvas',0,0)
  if(isPilot)canvas.className='pilot-instruments'
  canvas.style.pointerEvents='none'
  canvas.width=width;canvas.height=height
  this.ctx=canvas.getContext('2d')
  this.ctx.imageSmoothingEnabled=false
 }
 update(ms,visible=true){
  const prior=this.clock.tick
  const tick=this.clock.advance(ms,this.interval)
  if(!this.ctx||this.last===tick)return
  this.last=tick
  if(tick>prior)this.clock.sample(this.actor,this.controls,visible)
  if(visible)this.paint()
 }
 paint(){
  const c=this.ctx,a=this.actor,d=this.controls,clock=this.clock
  c.clearRect(0,0,c.canvas.width,c.canvas.height)
  if(a.walker){
   // At 800 Form_Load copies dial(0)'s endpoints into gnomon,
   // then scales both controls separately (005A1231..005A14E3).
   needle(c,d.gnomon,clock.heading??layout(large?d.gnomon:d.dial0))
  }else if(a.isPilot){
   const {index,top}=clock.horizon
   const frame=instrumentBitmap(this.horizons[index])
   const glass=instrumentBitmap(this.glass,true)
   if(!frame||!glass){
    // A cold image cache can resolve after the timer or a change of
    // view. Paint only the latest sample, without advancing the clock.
    const tick=this.last
    Promise.all([this.horizons[index].decode(),this.glass.decode()]).then(()=>{
     if(this.last===tick&&c.canvas.isConnected)this.paint()
    },()=>{})
   }
   const [x,y,w,h]=this.horizonRect
   c.fillStyle='#fff'
   c.fillRect(x,y,w,h)
   if(frame)c.drawImage(frame,0,top,w,h,x,y,w,h)
   if(glass)c.drawImage(glass,x,y,w,h)
   needle(c,d.dial0,layout(d.dial0))
   if(this.clock.angle==null)needle(c,d.dial3,layout(d.dial3))
   else needle(c,d.dial3,dial(layout(d.dial3),this.clock.angle,-20))
   const altitude=d.altitudeneedle
   // Form_Load only rescales the power bars. No pilot defines
   // HEIGHT, so the original needle sits below the deck at y=206.
   const [left,,width,height]=altitude.coords.map(n=>n/15)
   c.fillStyle=altitude.color
   c.fillRect(left,altitudeTop(clock.altitude),width,height)
  }else{
   const {power}=clock
   // The form opens with the Line endpoints stored in Creator.exe.
   // Only tmr_Dials extends the arm to 35 pixels, even at speed 0.
   needle(c,d.dial2,clock.speedNeedle??layout(d.dial2))
   for(const bar of [d.powerplus,d.powerminus]){
    const positive=bar===d.powerplus
    if(power!=null&&(!power||positive!==(power>0)))continue
    const [x,top,w,height]=layout(bar)
    const y=positive&&power!=null?126-power:top
    const h=power==null?height:Math.abs(power)
    c.fillStyle='#000'
    c.fillRect(x,y,w,h)
    c.fillStyle=bar.color
    if(h>2)c.fillRect(x+1,y+1,w-2,h-2)
   }
  }
 }
}
