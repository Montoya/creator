import {ui,layer,button,formButton,move,picture,sprite,relative} from './controls.js'
import {endTargetPreview} from './camera.js'
import {ProportionalCamera,canGrab,controlOffset,clipPosition} from './proportional.js'
import {formControls,large,ratio,units} from './display.js'

// The VB5 image list starts at 1. The game script sends a complete
// direction via event 6. The timer advances through the lit frames.
export const examineEvent=value=>value<1||value===17?1:value
export function examineTick(frame,right){
 const next=frame+(right?-1:1)
 return next===0?16:next===17?1:next
}

// ConsoleList stretches each 78-pixel Navclip to 80 before Overlay.
// GDI repeats two rows and columns, at 20 and 60. The Console control
// clips off the last two pixels. Copy the nine runs at integer offsets
// to keep the cursor mask and its two repeated pixels in every browser.
function navigationBall(map){
 const runs=large?[[0,100,0]]:[[0,20,0],[20,40,1],[60,18,2]]
 const cells=[]
 for(const [y,h,dy] of runs)for(const [x,w,dx] of runs){
  const cell=layer(map,x,y,w,h)
  cell.className='ball-window'
  cells.push({image:picture(cell,'NAV_800_BALL'),x:dx-x,y:dy-y})
 }
 return {
  select(right){
   for(const cell of cells)sprite(cell.image,right?'NAV_800_XHAIR':'NAV_800_BALL')
  },
  clip(left,top){
   for(const cell of cells)move(cell.image,cell.x-left,cell.y-top)
  }
 }
}

export function navigation(app){
 const {view,ed,audio}=app
 const panel=ui.controls
 const moveButtons=new WeakSet()
 const {xy,rect}=formControls(app,'frmViz')
 // SCL 936 ignores navigation commands while attached or showing monitors.
 const attached=()=>app.play?.subject||app.panel.page==='views'
 const persistent=()=>{if(!app.play&&!app.steps)ed.store({passive:true})}
 // Only Target changes the point of interest. Zoom and Examine
 // write marker 6 without passing a selection to SCL 936.
 // The navigation VM owns the repeat delay and continuation while a
 // button is pressed. Browser timers must not generate additional steps.
 function command(b,code,begin,end){
  let active
  const start=(e,held)=>{
   begin(e)
   // The VB press sound and lit picture precede SetMarker. They also
   // happen while 936 is ignoring input in the six-screen console.
   active=attached()?{held}:typeof code==='function'?code(e,held):view.navigate(code,held)
  }
  const release=()=>{
   if(!active)return
   active.held=false
   active=null
   end()
  }
  b.onpointerdown=e=>{
   release()
   b.setPointerCapture(e.pointerId)
   start(e,true)
  }
  b.onlostpointercapture=b.onpointercancel=release
  window.addEventListener('blur',release)
  view.canvas.addEventListener('webglcontextlost',release)
  b.onclick=e=>{if(!e.detail){start(e,false);release()}}
 }
 function continuous(name,control,src,code,help=10017){
  const path='BUT_800_'+src
  const zoom=src.startsWith('ZOOM')
  const b=button(panel,name,...xy(control),null,path+'-OFF',help)
  moveButtons.add(b)
  command(b,code,()=>{
   audio.event('frmViz.'+(zoom?'pic_Zoom_MouseDown':'Pan_MouseDown'))
   sprite(b.firstChild,path+'-ON')
  },()=>sprite(b.firstChild,path+'-OFF'))
 }
 continuous('Zoom in','pic_Zoom(1)','ZOOMIN',3,10014)
 continuous('Zoom out','pic_Zoom(0)','ZOOMOUT',2,10014)
 continuous('Move left','Pan(2)','MOVELEFT',6)
 continuous('Move right','Pan(3)','MOVERIGHT',7)
 continuous('Move up','Pan(0)','MOVEUP',4)
 continuous('Move down','Pan(1)','MOVEDN',5)
 const target=formButton(panel,'Target',...xy('Pic_Centre'),()=>{
  if(attached())return
  audio.event('frmViz.Pic_Centre_Click')
  // Pic_Centre_Click always writes marker 6 = 1 and enables the
  // timer. Clicking Target again keeps the viewer waiting for a pick.
  // While a previous command is suspended, the write still lights
  // Target. It cannot enter the pick branch at 00757 until 936 returns.
  ed.targeting=!view.navigator?.command(1)
  lightTarget(true)
  ed.held=ed.marker=ed.paint=null
  app.refresh()
 },'BUT_800_TARGET-ON',10006)
 app.targetButton=target
 let targetTimer
 // Pic_Centre_Click and event 6 own the light. The separate
 // SCL marker decides what the next click in the world does.
 function lightTarget(enabled){
  if(!enabled){
   clearInterval(targetTimer);targetTimer=null
   sprite(target.firstChild,'BUT_800_TARGET-ON')
  }else if(!targetTimer){
   let on=false
   targetTimer=setInterval(()=>{
    on=!on
    sprite(target.firstChild,'BUT_800_TARGET-'+(on?'ON':'OFF'))
   },app.timers.TARGET.ms)
  }
 }
 const home=formButton(panel,'Home view',...xy('HomeButton'),()=>{
  audio.event('frmViz.HomeButton_Click')
  app.home()
 },'BUT_800_HOME-OFF',10015)
 home.onpointerdown=e=>{
  // HomeButton_MouseDown (005CA4CC) tests the entire VB Shift mask.
  // This reaches the steering script even with an attached camera.
  if(e.shiftKey||e.ctrlKey||e.altKey||e.metaKey)app.play?.formSteering(1)
  sprite(home.firstChild,'BUT_800_HOME-ON')
 }
 home.onpointerup=home.onpointerleave=home.onpointercancel=()=>sprite(home.firstChild,'BUT_800_HOME-OFF')
 const pictures=app.timers.EXAMINE.images
 const examine=button(panel,'Examine',...xy('but_examine'),null,pictures[0],10007)
 // 00816 notifies VB on a press outside the world without clearing
 // marker 6. A pan or zoom overwrites the marker before 00816 and
 // returns at 03159 without signalling. Examine writes from its timer.
 app.outsideTarget=pressed=>{
  if(moveButtons.has(pressed))ed.targeting=false
  else{
   lightTarget(false)
   if(pressed===examine)ed.targeting=false
  }
 }
 // Opening Viewpoints or attaching to a figure clears marker 6
 // and sends event 6 even if the user never clicked in the viewer.
 app.attachNavigation=()=>{
  if(targetTimer)lightTarget(false)
  if(!ed.targeting)return
  endTargetPreview(view)
  ed.targeting=false
  app.refresh()
 }
 let turnTimer
 let index=1
 function face(n){
  if(!pictures[n-1])return
  index=n
  sprite(examine.firstChild,pictures[n-1])
 }
 function dial(scripted){
  const nav=view.navigator
  if(nav){
   if(nav.dial!=null){
    face(examineEvent(nav.dial))
    nav.dial=null
    if(targetTimer)lightTarget(false)
   }
  }else if(!scripted&&!turnTimer){
   const sector=Math.round(-view.azimuth*4/Math.PI)
   face(1+2*((sector%8+8)%8))
  }
 }
 // 005CA013 ignores direction changes while the two ticks are pending.
 // MouseUp is empty. After the first tick the VM tests the physical
 // mouse button for repeats, and event 6 sets the final compass face.
 command(examine,(e,held)=>{
  const old=view.navigator
  if(turnTimer){
   if(old)old.held=held
   return old
  }
  const right=app.trackpad.secondary(e),code=right?8:9,delay=app.timers.EXAMINE.ms
  const running=old?.vm.pc||[8,9].includes(old?.vm.markers[6])
  let nav=running?old:view.navigate(code,held,undefined,delay)
  nav.held=held
  let tick=0,trip=view.travelID
  turnTimer=setInterval(()=>{
   // Both ticks at 005D3389 / 005D3531 write marker 6. If the
   // previous move finished since MouseDown, the next write starts
   // an orbit. A separate restore or cancellation retires the ticks.
   if(!view.navigator&&view.travelID===trip){
    nav=view.navigate(code,nav.held)
    trip=view.travelID
   }
   if(view.navigator===nav){
    nav.vm.markers[6]=code
    face(examineTick(index,right))
   }
   if(++tick===2){clearInterval(turnTimer);turnTimer=null}
  },delay)
  return {set held(value){nav.held=value}}
 },()=>audio.event('frmViz.but_examine_MouseDown'),()=>{})
 // setnavball and settiltbar use the original image's pixel coordinates.
 const size=large?100:78,span=size/ratio
 const [lx,ly]=xy('Console')
 picture(panel,'NAV_800_BEZEL',...xy('Image1'))
 const map=layer(panel,lx,ly,span,span)
 map.className='ball-window fixed-layout'
 const road=picture(map,'NAV_800_ROAD')
 const ball=navigationBall(map)
 const lever=button(panel,'Navigation ball',lx,ly,null,null,10019,span,span)
 // settiltbar (005d8cc7..005d8ef0) moves the handle within its
 // parent PictureBox. Its clipping width comes from the form.
 const [tx,ty]=xy('Tiltbar')
 const [, ,tw]=rect('imgPitch')
 const top=units(11,14),th=units(67,86)
 const tilt=layer(panel,tx,ty,units(21,27),units(89,115))
 tilt.className='ball-window fixed-layout'
 picture(tilt,'NAV_800_TILT')
 const knob=layer(tilt,0,top*ratio,tw*ratio,th*ratio)
 knob.className='ball-window'
 const handle=picture(knob,'NAV_800_TILTCLIP')
 const tiltDrag=button(panel,'Look up or down',tx,ty+top,null,null,10016,tw,th)
 function proportional(b,isTilt){
  let drag,frame
  const coords=e=>relative(e,b).map((v,i)=>Math.floor(v*(i?b.offsetHeight:b.offsetWidth)+1e-8))
  const draw=(x,y)=>{
   const [left,top]=clipPosition(x,y,isTilt,large)
   if(isTilt)move(handle,-left,-top)
   else ball.clip(left,top)
  }
  draw(0,0)
  const step=t=>{
   if(!drag)return
   const dt=(t-drag.t)/1000
   drag.t=Math.max(t,drag.t)
   if(!app.play?.paused&&!app.play?.subject)drag.camera.advance(drag.control,app.speed,dt)
   frame=requestAnimationFrame(step)
  }
  b.onpointerdown=e=>{
   if(app.panel.page==='views'||drag||e.button!==0&&e.button!==2)return
   const [x,y]=coords(e)
   const secondary=app.trackpad.secondary(e)
   if(!canGrab(x,y,isTilt,secondary,large))return
   b.setPointerCapture(e.pointerId)
   app.mouseCamera.rest()
   app.mouseCamera.dial=true
   view.stopTravel()
   const right=secondary&&!isTilt
   drag={x,y,t:performance.now(),camera:new ProportionalCamera(view),control:{x:0,y:0,tilt:0,right,large}}
   if(app.play?.subject)app.play.navigation=drag.control
   if(!isTilt){
    const traverse=large?'NAV_800_HORIZON':'NAV_800_TRAVERSE'
    sprite(road,right?traverse:'NAV_800_ROAD')
    move(road,0,0)
    ball.select(right)
   }
   step(drag.t)
  }
  b.onpointermove=e=>{
   if(!drag)return
   const [x,y]=coords(e)
   const [dx,dy]=controlOffset(x-drag.x,y-drag.y,isTilt,large)
   if(isTilt)drag.control.tilt=dy
   else Object.assign(drag.control,{x:dx,y:dy})
   draw(dx,dy)
  }
  b.onlostpointercapture=b.onpointercancel=()=>{
   if(!drag)return
   if(app.play?.navigation===drag.control)app.play.navigation=null
   app.mouseCamera.dial=false
   drag=null
   cancelAnimationFrame(frame)
   // MouseUp recentres the current overlay. The next valid press
   // selects the other picture when changing mouse buttons.
   draw(0,0)
   persistent()
  }
  window.addEventListener('blur',b.onpointercancel)
  view.canvas.addEventListener('webglcontextlost',b.onpointercancel)
 }
 proportional(lever,false)
 proportional(tiltDrag,true)
 view.onTravelEnd=persistent
 view.onCamera=dial
 dial()
}
