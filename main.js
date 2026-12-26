import {readAsset,imageURL} from './src/resources.js'
import {TextureLoader} from 'three'
import {loadData,clamp,lib} from './src/data.js'
import {saveFile,openFile,saveBitmap} from './src/files.js'
import {Guides} from './src/guides.js'
import {View} from './src/view.js'
import {GraphicsMode} from './src/system.js'
import {Sound} from './src/audio.js'
import {Saves} from './src/storage.js'
import {Editor} from './src/editor.js'
import {BuildPointer} from './src/pointer.js'
import {MouseCamera} from './src/mouse-camera.js'
import {ui,root,$,picture,modal,notice,resize,layout,confirmation} from './src/controls.js'
import {screen,large,units,rgb565,highColour} from './src/display.js'
import {loadLetters,loadTypeface} from './src/lettering.js'
import {desktopColours} from './src/movie-window.js'
import {wizard,toolbar,opening} from './src/tools.js'
import {navigation} from './src/navigation.js'
import {Panel} from './src/panel.js'
import {Instructions} from './src/instructions.js'
import {Trainer} from './src/trainer.js'
import {Designer} from './src/designer.js'
import {Play} from './src/play.js'
import {Trackpad} from './src/trackpad.js'
import {KeyState,ScanKeys} from './src/input.js'
import {CommandHold,CommandTimers} from './src/commands.js'

const pages=import.meta.env.MODE==='pages'
const configKey='creator-options-1'
function download(name,url){
 const a=document.createElement('a')
 a.href=url;a.download=name;a.click()
}
class Creator {
 constructor(atlas,sounds,available,timers,media,saves,bank){
  this.saves=saves
  this.timers=timers
  this.media=media
  if(highColour)desktopColours(root,rgb565)
  layout(timers.bitmapSizes)
  const cursor=(name,point,fallback)=>'url("'+new URL('./art/'+name+'.png',document.baseURI).href+'") '+point.join(' ')+', '+fallback
  root.style.setProperty('--wand',cursor('wand',timers.hotspots.wand,'help'))
  root.style.setProperty('--paint',cursor('target277',lib.hotspots[277],'crosshair'))
  this.targets=[274,275].map(id=>cursor('target'+id,lib.hotspots[id],'crosshair'))
  // SCL_157_vrtime (004290c2) returns 1000 on its first read and
  // keeps counting while the user builds, including between plays.
  this.viewerStart=performance.now()
  this.view=new View(ui.canvas,atlas)
  this.guides=new Guides(this.view)
  this.audio=new Sound(sounds,available,bank)
  this.ed=new Editor(this.view,this.audio,saves)
  this.buildPointer=new BuildPointer(this.ed)
  this.mouseCamera=new MouseCamera(this)
  this.keys=new KeyState()
  this.commandTimers=new CommandTimers()
  this.directions=new ScanKeys()
  this.shortcuts=new ScanKeys()
  this.ed.notice=notice
  this.ed.confirm=(...args)=>this.confirm(...args)
  let config
  try{config=JSON.parse(localStorage.getItem(configKey))}catch{}
  const displayOptions=new URLSearchParams(location.search)
  this.enhanced=pages||displayOptions.has('enhanced')
  this.high=this.enhanced||displayOptions.has('hardware')||!!config?.high
  this.graphics=new GraphicsMode(this.high)
  this.detail=config?.detail??50
  this.speed=config?.navSpeed??80
  this.trackpad=new Trackpad(config?.trackpad===true)
  this.audio.enabled=config?.sound??true
  this.configure()
  picture(ui.frame,'BACKGROUND_WIZ_800')
  picture(ui.frame,'BACKGROUND_VIZ_800',units(273,350),0)
  this.designer=new Designer(this)
  this.trainer=new Trainer(this,media)
  this.panel=new Panel(this)
  wizard(this)
  toolbar(this)
  navigation(this)
  this.ed.onChange=()=>this.refresh()
  this.ed.onTravel=()=>{if(this.ed.inspecting)this.designer.open(this.designer.page)}
  this.listen()
  this.ed.sync()
 }
 configure(){
  this.high=this.graphics.set(this.high)
  this.view.studs.limit=this.detail
  this.resizeView(this.view.viewport)
  const {detail,speed,high}=this
  try{localStorage.setItem(configKey,JSON.stringify({detail,navSpeed:speed,high,sound:this.audio.enabled,...this.trackpad.enabled&&{trackpad:true}}))}catch{}
 }
 resizeView(rect){
  this.view.resize(rect,this.high&&this.enhanced?2:1,this.high&&!this.enhanced)
  this.ed.resize(rect.width,rect.height,this.view.screen)
  this.mouseCamera.resize()
 }
 settingsMode(open){
  // frmViz.Viz.Move uses form-relative pixels. The same active control
  // continues drawing and receiving mouse events inside Settings.
  const [left,y,width,height]=this.timers.viewport[open?'settings':'accept'][screen.width]
  this.resizeView({x:left+(large?350:273),y,width,height})
  // The full-size control loses its ActiveX border after the first
  // resize. The inset panel restores that border every time it opens.
  ui.frame.classList.toggle('resized',!open)
  ui.canvas.style.zIndex=open?'1':''
  ui.panel.inert=open
  this.rocker()
  toolbar(this)
 }
 refresh(){
  const {ed}=this
  if(!ed.targeting)ui.canvas.style.cursor=""
  root.classList.toggle('importing',!!ed.held||!!ed.suspended)
  ui.canvas.dataset.mode=ed.targeting?'target':ed.paint!=null?'paint':ed.held?'holding':''
  ui.canvas.removeAttribute('data-accepts')
  this.panel.refresh()
 }
 home(){
  if(this.play?.subject||this.panel.page==='views')return
  if(this.ed.targeting){this.view.clearTarget();this.ed.targeting=false;this.refresh()}
  this.view.home(true)
 }
 pause(paused){
  if(!this.play)return
  this.play.input.clear()
  this.play.paused=paused
  this.audio.pause(paused||!!this.view.lost)
 } 
 switch(){
  this.stopSteps()
  if(this.panel.page==='movies')this.panel.show('main')
  if(this.steps)this.instructions()
  this.stopHelp()
  // 005B6E06 / 005B753D move Warepane out of sight in Play and
  // bring it back without running Seed. The icon bank, selection
  // border and scroller therefore survive the round trip.
  if(!this.play)this.buildPage=this.panel.buildPage
  if(this.play){
   this.play.stop()
   this.play=null
   // The restored CAD selection goes through Unlink and the normal
   // selection event, including the final frame of the Copy button.
   if(this.buildSelection?.length)this.ed.assembly.unlink(this.ed.model,this.buildSelection)
   this.ed.resumeImport(this.buildSelection)
  }else{
   // LegoMode stores the ID list before linking the simulation and
   // reinstates it after unlinking (100038e1 and 10003834).
   this.buildSelection=this.ed.held?.previous??this.ed.selection
   this.buildPointer.stop()
   this.ed.suspendImport()
   // Remove the Build guides before presentSetup draws the linked
   // scene. Clearing them afterwards queues a second draw with the
   // first lighting scripts already applied (focusclock32 frame 132).
   this.guides.show(null)
   this.play=new Play(this,1000+Math.floor(performance.now()-this.viewerStart))
   this.play.start()
  }
  this.rocker();toolbar(this,{reselected:!this.play})
  this.panel.show(this.play?'main':this.buildPage)
  document.title='LEGO Creator · '+(this.play?'Play':'Build')
 }
 instructions(){
  if(this.steps){
   const page=this.steps.buildPage
   this.steps.close()
   this.steps=null;this.ed.sync();this.ed.store({passive:true})
   this.panel.show(page)
  }else if(this.ed.selection.length){
   const page=this.panel.buildPage
   this.steps=new Instructions(this)
   this.steps.buildPage=page
   this.panel.show('steps')
  }else return notice('Choose a model first.')
  // Leaving LegoMode(3) notifies the form of the active selection.
  this.rocker();toolbar(this,{reselected:!this.steps})
 }
 capture(){
  this.view.draw()
  const source=ui.canvas
  const copy=document.createElement('canvas')
  const panel=ui.overlay.querySelector('.monitor-panel')
  // SavePic uses the current console's inclusive limits. The monitor
  // bezel spans the whole control, even after a single-camera save.
  copy.width=panel?source.width:this.view.console.width*this.view.multiplier
  copy.height=panel?source.height:this.view.console.height*this.view.multiplier
  const ctx=copy.getContext('2d')
  if(panel){
   // SavePic includes the PCX console and the instrument icons. Only
   // the glass rectangles are drawn into the WebGL buffer itself.
   const scale=copy.width/this.view.viewport.width
   ctx.imageSmoothingEnabled=false
   ctx.scale(scale,scale)
   for(const img of panel.querySelectorAll('img')){
    if(img.naturalWidth)ctx.drawImage(img,img.offsetLeft,img.offsetTop,img.offsetWidth,img.offsetHeight)
   }
   for(const {x,y,w,h}of this.play.monitors){
    ctx.drawImage(source,x*scale,y*scale,w*scale,h*scale,x,y,w,h)
   }
   const edges=panel.querySelector('.console-edges')
   if(edges)ctx.drawImage(edges,0,0)
  }else ctx.drawImage(source,0,0)
  return copy
 }
 photo(){
  // SavePic(null(),0) enters PrintDlgA via 10013ef0. Freeze a copy
  // before opening the browser dialog so Play cannot change that frame.
  const copy=this.capture()
  copy.id='printout'
  document.body.append(copy)
  const resume=this.play&&!this.play.paused
  if(resume)this.pause(true)
  try{window.print()}finally{
   copy.remove()
   if(resume){
    this.play.last=performance.now()
    this.pause(false)
   }
  }
 }
 finishSave(){
  const v=this.view
  v.finishSave()
  this.ed.resize(v.viewport.width,v.viewport.height,v.screen)
 }
 thumbnail(items,isModel,encode,{deferResize=false}={}){
  const v=this.view
  try{
   // 913 clears HiLite at 04189. LegoMode(3) hides other CAD
   // bodies for a selection, while both route scripts stay visible
   // on the picture just as they do on a world card.
   if(isModel)v.isolate(this.ed.model,items,this.ed.assembly)
   else v.sync(items)
   const photo=v.thumbnail(encode)
   if(!deferResize)this.finishSave()
   return photo
  }finally{
   this.ed.sync()
  }
 }
 confirm(number,accept,decline){
  confirmation(this.timers.messages[number]||this.timers.messages[109],()=>{
   if(number==='import'){
    this.audio.event('frmExit.Image1_Click',1)
    // Controller 913 only consumes LoadWorld in Build or paint
    // mode (00670, 03283). OK can be pressed after starting Play.
    if(this.play||this.steps)return
    this.stopSteps()
   }
   accept()
  },()=>{
   if(number!==107)this.audio.event('frmExit.Image1_Click')
   decline?.()
  },number===107?()=>this.stopHelp():null)
 }
 exit(){
  const quit=()=>{
   if(this.play)this.switch()
   if(this.steps)this.instructions()
   this.ed.store({passive:true})
   this.audio.silence();this.stopHelp()
   this.audio.event('frmExit.Image1_Click',4)
   modal('LEGO Creator',['You can close the tab now.'],[
    ['Return'],['My Toy Box',()=>this.panel.show('own')],['Save to file',()=>saveFile(this)]
   ])
  }
  if(this.ed.needsConfirmation)this.confirm(109,quit)
  else quit()
 }
 trackpadMenu(){
  const {trackpad}=this
  modal('Trackpad shortcuts',[
   'Hold Option (Alt) and drag to lift a brick or move sideways with the red ball. Option-click Examine to orbit in the other direction.',
   'For the mouse camera, hold Shift and Option, drag a little in the world, then let go and move again. Repeat to turn it off.'
  ],[[trackpad.enabled?'Disable shortcuts':'Enable shortcuts',()=>{
   trackpad.enabled=!trackpad.enabled
   trackpad.reset()
   this.configure()
  }],['Cancel']])
 }
 menu(){
  this.mouseCamera.rest()
  const actions=[
   ['Game manual',()=>window.open('./art/trainer/manual.pdf','_blank','noopener')],
   ...this.steps?[]:[['Wizard Trainer',()=>this.panel.show('trainer')],['View movies',()=>this.panel.show('movies')]],
   [this.audio.enabled?'Sound off':'Sound on',()=>{this.stopHelp();this.audio.enabled=!this.audio.enabled;this.configure()}],
   ['My Sounds',()=>this.audio.slots.menu()],
   ['Trackpad shortcuts',()=>this.trackpadMenu()],
   ...this.panel.page==='views'?[['Print viewpoints',()=>this.photo()]]:[],
   ['Save picture (.png)',()=>download('Creator.png',this.capture().toDataURL())],
   ['Save picture (.bmp)',()=>saveBitmap(this)],
   ['Full screen',()=>document.fullscreenElement?document.exitFullscreen():document.documentElement.requestFullscreen?.()]
  ]
  if(!this.play&&!this.steps)actions.push(
   ['Replay opening',()=>opening(this,this.media)],
   ['Clear world',()=>{this.panel.show('main');this.ed.clear()}],
   ['Opening world',()=>this.ed.requestWorld(()=>{this.panel.show('main');this.ed.load('start')})],
   ['Save to file',()=>saveFile(this)],['Open file',()=>openFile(this)],
   ['Add to My Toy Box',()=>openFile(this,true)]
  )
  actions.push(['Return'])
  modal('LEGO Creator',[
   ...this.play?[
    'Choose a picture in Viewpoints to follow a figure. Click User control to drive or walk with the arrows. Press Space to brake or J for a gamepad.'
   ]:[
    ...this.steps?[]:[
     'Choose a picture in the top Toy Box, then click in the world to place the part. The lower box holds your saves. Add to My Toy Box opens a ZIP or a matching .lca and .bmp together.',
     'Left-drag to move and right-drag to lift. Hold Ctrl or ⌘ to add to your selection or climb. Shift-click two studs to join them.'
    ],
    'Use arrows to move and Page Up or Down to change height. Return turns, Tab recolours and Insert copies.'
   ],
   'Drag the red ball to travel. To steer in the world, move with the middle button held, release and move again. Repeat to stop. Home resets the view.',
   'Click the Wizard, then a button to hear its description.'
  ],actions)
 }
 // Native toolbar timers and CFG keyboard scripts share this set of
 // marker commands. The UI handles screen capture and mode changes.
 command(marker,value,repeated=false,time=performance.now()){
  if(marker===1&&value===103)return this.instructions()
  if(marker!==0)return
  const {ed}=this
  // The Build command block ends at 04071. Undo, redo and SavePic
  // are outside its navigation guard.
  if((ed.targeting||this.view.navigator)&&!ed.held&&[1,2,8,9].includes(value))return
  const pending=ed.held||ed.drag?.items
  // Copy and Trash require marker 12 clear. The 3-D loop has
  // a separate cancellation path which does not touch nTime.
  if(value===8&&(pending||ed.inspecting)||value===9&&!pending&&ed.inspecting)return
  // Controller 913 waits for button-up inside the horizontal and
  // vertical loops. Only its 3-D branch polls cancellation markers.
  if(ed.drag?.items&&!ed.drag.climb)return
  const cancel=pending&&[9,21,22].includes(value)
  const empty=(value===1||value===2)&&!ed.selection.length&&!pending
  if(!cancel&&!empty&&!this.commandTimers.request(value,time))return
  this.buildPointer.flush()
  switch(value){
   case 1:return ed.turn()
   case 2:return ed.paintSelection(null)
   case 8:return ed.copy(time)
   case 9:return ed.remove()
   case 20:return this.photo()
   case 21:return ed.travel(true,repeated,time)
   case 22:return ed.travel(false,repeated,time)
  }
 }
 moveSelection(){
  const {ed}=this
  const next=this.directions.active
  if(!next)return ed.releaseStep()
  const arrow=next.markers[11]
  if(ed.stepping){
   ed.stepping.key=next.id
   ed.stepping.op.hold(arrow)
  }
  else ed.step(arrow,next.id)
 }
 stopSteps(){
  this.directions.clear()
  this.ed.endStep()
 }
 releaseCommand(){
  this.shortcuts.clear()
  this.repeatCommand()
 }
 repeatCommand(){
  const next=this.shortcuts.active
  // Enter and F6 drive the same marker. Changing which key supplies
  // it does not restart the delay, or give the user a second turn.
  if(this.pressed?.command===next?.command)return
  if(this.pressed)cancelAnimationFrame(this.pressed.frame)
  this.pressed=null
  if(!next)return
  const {action,command,markers}=next
  const start=performance.now()
  const clock=new CommandHold(markers[0],this.commandTimers.remaining(markers[0],start))
  const active=this.pressed={command,marker:markers[0],steps:this.steps}
  let last=start
  const frame=now=>{
   if(this.pressed!==active)return
   if(this.play||this.steps!==active.steps||this.opening||$('#menu[open]')||['movies','trainer'].includes(this.panel.page)){
    this.releaseCommand();return
   }
   if(clock.advance(now-last))action(true,start+clock.fired)
   last=Math.max(last,now)
   if(this.pressed===active)active.frame=requestAnimationFrame(frame)
  }
  active.frame=requestAnimationFrame(frame)
  action(false,start)
 }
 key(e){
  if($('#menu[open]'))return
  const {ed}=this,key=e.key.toLowerCase()
  if(this.opening){
   e.preventDefault()
   if(key==='escape')this.opening.skip()
   if(key==='enter'||key===' ')$('.opening')?.click()
   return
  }
  if(e.target.matches('input,textarea,select')&&key!=='escape')return
  if(this.panel.page==='trainer'||this.panel.page==='movies'){
   if(key==='escape')this.panel.show('main')
   return
  }
  if(key==='shift'&&!e.repeat&&!this.play&&!this.steps&&!ed.held&&!ed.drag&&!ed.targeting){
   ed.pin(this.pointer&&this.view.pick(this.pointer),false,this.pointer)
  }
  this.mouseCamera.toggle()
  const {binding,repeat:duplicate,prior}=this.keys.down(e,!!this.play)
  // Chrome can draw a keyboard focus rectangle on the last mouse
  // control when a game shortcut is pressed. Leave Tab focus intact.
  if(binding&&e.target===this.pointerButton)e.target.blur()
  const m=binding?.markers
  if(prior){
   if(this.shortcuts.up(e))this.repeatCommand()
   if(!m?.[11]&&this.directions.up(e))this.moveSelection()
   this.play?.input.up(e)
  }
  // CFG still consumes a mapped PC key when its command does not
  // apply in this mode, e.g. F5 (Trash) during Play or instructions.
  if(binding||key==='tab'&&e.shiftKey&&!e.ctrlKey&&!e.metaKey&&!e.altKey)e.preventDefault()
  // A picture click gives the Toy Box the keyboard. The viewer
  // begins processing its CFG bindings again at Viz_MouseEnter.
  // This includes Escape, which can undo a live placement but does
  // not remove a picture that is still waiting on the shelf.
  if(binding&&ed.pendingImport&&this.panel.buildPage!=='main'&&!this.ask)return
  // Movement (marker 11) can continue while Rotate or Colour
  // (marker 0) changes the same selection and vice versa.
  if(!m?.[11]&&![1,2].includes(m?.[0])&&(binding||key==='?'))this.stopSteps()
  let action,repeat=false
  if(key==='?')action=()=>this.menu()
  else if(m?.[0]===99)action=()=>{
    if(this.ask||this.explaining)this.stopHelp()
    // The Instructions form closes via OK. Escape leaves the stage
    // and the group where they are, including after an arrow move.
    else if(this.steps)return
    // 936 waits for a pick or a new navigation request on marker 6.
    // Escape writes 99 to marker 0. Neither 936 nor Play consumes it.
    else if(ed.targeting||this.play)return
    else if(ed.drag||ed.held){
     this.buildPointer.flush()
     if(ed.held||ed.drag?.climb)ed.cancelMotion()
    }
    else if(ed.paint!=null||ed.marker)ed.cancel()
    // Master Controller 07994 consumes command 99 during a drag.
    // Ordinary drags, the advanced buttons and the shelf stay as they are.
   }
  else if(m?.[6]===10)action=()=>this.home()
  else if(this.play){
   if(m&&(m[9]!=null||m[14]||m[15]||binding.joystick!=null))action=()=>this.play.key(binding)
  }else if(m){
   // 941 checks marker 1 <> 1. In Building Instructions (3) the
   // arrows still move the group. The form buttons send 17/18 instead.
   if(m[11])action=()=>{this.directions.down(binding);this.moveSelection()}
   else if(!this.steps&&m[0]!=null){
    action=(held,time)=>this.command(0,m[0],held,time)
    repeat=[1,2,8,9,21,22].includes(m[0])
   }
  }
  if(action){
   e.preventDefault()
   if(duplicate)return
   if(repeat){
    this.shortcuts.down({...binding,action})
    this.repeatCommand()
   }else{
    if(!m?.[11]||![1,2].includes(this.pressed?.marker))this.releaseCommand()
    action()
   }
  }
 }
 listen(){
  const {ed,view,buildPointer,mouseCamera}=this,c=ui.canvas
  const dial=view.onCamera
  view.onCamera=scripted=>{dial?.(scripted);buildPointer.cameraChanged()}
  root.oncontextmenu=e=>e.preventDefault()
  // Reserve the middle button for the viewer. A browser autoscroll
  // session can otherwise consume the next primary click.
  c.onmousedown=e=>{if(e.button===1)e.preventDefault()}
  c.onauxclick=e=>e.preventDefault()
  c.onpointerenter=e=>{
   if($('#menu[open]'))return
   if(this.play||this.steps){
    this.panel.pendingSave=null
    ed.enterSuspended()
   }else{
    // Viz_MouseEnter consumes g_5E063C before sending marker 7 or
    // 13. A card already brought into the scene can't be trashed.
    this.panel.pendingSave=null
    if(!ed.enter(e)&&ed.held?.group)buildPointer.move(e)
   }
  }
  c.onpointerdown=e=>{
   this.pointer={clientX:e.clientX,clientY:e.clientY}
   if(view.lost||$('#menu[open]'))return
   c.setPointerCapture(e.pointerId)
   e=this.trackpad.world(e)
   if(mouseCamera.sample(e))return
   view.worldButtons=e.buttons&3
   if(this.play&&!ed.targeting)return this.play.down(e)
   if(this.steps&&!ed.targeting)return
   if(ed.targeting&&(this.play||this.steps)){
    view.jump(view.aimAt(e,this.play),this.play)
    ed.targeting=false;this.refresh();return
   }
   buildPointer.down(e)
  }
  c.onpointermove=e=>{
   if(view.lost)return
   e=this.trackpad.world(e)
   if(view.worldButtons)view.worldButtons=e.buttons&3
   this.pointer={clientX:e.clientX,clientY:e.clientY}
   if(mouseCamera.sample(e)){
    view.buildHover=null
    return
   }
   view.buildHover=this.play||this.steps?null:this.pointer
   if(ed.targeting){
    const inside=ed.inWindow(e,c.getBoundingClientRect())
    const valid=view.previewTarget(e,this.play,inside)
    c.style.cursor=inside?this.targets[valid?0:1]:''
   }else c.style.cursor=""
   if(ed.paint!=null)c.toggleAttribute('data-accepts',ed.acceptsPaint(e))
   if(this.play)this.play.move(e)
   else if(!this.steps)buildPointer.move(e)
  }
  c.onpointerup=e=>{
   e=this.trackpad.world(e)
   view.worldButtons=e.buttons&3
   if(mouseCamera.sample(e))return
   if(this.play)this.play.up(e)
   else buildPointer.up(e)
  }
  c.onlostpointercapture=c.onpointercancel=e=>{
   // Chromium can drop capture after the first half of a two-button
   // release. Keep the current interaction until the last button lifts.
   if(e.type==='lostpointercapture'&&e.buttons&&(view.worldButtons||this.play?.pickPoint||ed.drag||ed.studMode||buildPointer.middle||mouseCamera.active||mouseCamera.armed)){
    c.setPointerCapture(e.pointerId)
    return
   }
   this.trackpad.reset()
   view.worldButtons=0
   if(e.type==='pointercancel')mouseCamera.cancel()
   if(this.play)this.play.up()
   else if(ed.drag){
    buildPointer.stop()
    ed.cancelMotion()
   }
  }
  c.onpointerleave=e=>{
   view.buildHover=null
   this.pointer=null
   if(ed.marker)ed.pin(undefined,false)
   if(!ed.drag)buildPointer.stop()
   ed.leave(e)
  }
  // Inside Creator the mouse controller can steer across the border
  // and across Build / Play. Stop on leaving the game window.
  root.addEventListener('pointermove',e=>{
   if(e.target!==c){
    if(ed.targeting&&view.targetInside)view.previewTarget(e,this.play,false)
    mouseCamera.outside(e)
   }
  },true)
  root.addEventListener('pointerleave',()=>mouseCamera.rest())
  c.onwheel=e=>{
   e.preventDefault()
   if(this.play?.subject||this.panel.page==='views')return
   view.zoom(clamp(e.deltaY*.0015,-.42,.42))
  }
  window.addEventListener('pointerdown',e=>{
   if(!root.contains(e.target))mouseCamera.cancel()
   else if(e.target!==c)mouseCamera.outside(e)
   this.pointerButton=e.target.closest?.('main button')
   this.releaseCommand()
   this.stopSteps()
   if(ed.targeting&&e.target!==c&&!(e.target instanceof Node&&this.targetButton.contains(e.target))){
    if(view.targetInside)view.previewTarget(e,this.play,false)
    this.outsideTarget(this.pointerButton)
    c.style.cursor=''
    if(!ed.targeting)c.dataset.mode=''
   }
  },true)
  window.addEventListener('focusout',e=>{
   if(e.target===this.pointerButton)this.pointerButton=null
  })
  window.addEventListener('keydown',e=>this.key(e))
  window.addEventListener('keyup',e=>{
   this.keys.up(e)
   // The PC viewer records Ctrl on the letter's scan. Releasing
   // Ctrl first leaves Undo or Redo active until the letter is
   // released or a fresh unmodified repeat reaches VIS.DEV.
   this.shortcuts.up(e)
   this.repeatCommand()
   if(this.directions.up(e))this.moveSelection()
   if(e.key==='Shift')ed.releasePin()
   this.play?.input.up(e)
  })
  const release=()=>{
   this.trackpad.reset()
   view.worldButtons=0
   mouseCamera.cancel()
   buildPointer.stop()
   this.keys.clear()
   this.releaseCommand()
   this.stopSteps()
   this.play?.input.clear();this.play?.up();ed.releasePin()
   if(ed.drag){ed.drag=null;ed.sync()}
  }
  window.addEventListener('blur',release)
  c.addEventListener('webglcontextlost',()=>{
   release()
   if(this.play)this.audio.pause(true)
  })
  c.addEventListener('webglcontextrestored',()=>{
   if(this.play){
    this.play.last=performance.now()
    this.play.monitorTime=-1
   }
   if(!this.play?.paused&&this.audio.paused)this.audio.pause(false)
  })
  window.addEventListener('resize',resize)
  window.addEventListener('pagehide',()=>{if(!this.play&&!this.steps)ed.store({passive:true})})
 }
}
try{
 const json=file=>readAsset('./art/'+file+'.json').then(r=>r.json())
 // Help is measured synchronously on the first Wand click. Load the
 // disc font alongside the scene so a late font swap cannot move it.
 const [,,atlas,...rest]=await Promise.all([
  Promise.all([loadTypeface().catch(()=>{}),loadLetters().catch(()=>{})]),
  loadData(),new TextureLoader().loadAsync(imageURL('./art/indices.png')),
  json('sounds'),json('available'),json('timers'),json('trainer/files').catch(()=>[]),
  Saves.load(),readAsset('./art/effects.bin').then(r=>r.ok?r.arrayBuffer():null).catch(()=>null)
 ])
 const app=new Creator(atlas,...rest)
 const args=new URLSearchParams(location.search)
 const testing=import.meta.env.DEV&&args.has('test')
 if(testing)window.creator=app
 resize()
 root.hidden=false
 $('#loading').hidden=true
 let seen=app.ed.restored
 try{seen||=localStorage.getItem('creator-opening-seen')==='1'}catch{}
 if(args.has('intro')||!pages&&!seen&&!testing&&!args.has('skip'))opening(app,app.media)
 else app.welcome()
}catch(err){
 $('#loading').textContent='LEGO Creator could not start. Check WebGL and the local disc import. '+(err.message||'')
 console.error(err)
}
