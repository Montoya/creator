import {Player} from './player.js'
import {ui,art,animate,button,formButton,picture,layer,sprite,relative,root,add} from './controls.js'
import {formControls,large,screen as display} from './display.js'
import {WizardTimer} from './wizard.js'
import {contextHelp} from './help.js'
import {clockSector} from './time.js'
// frmButsEd uses separate child forms for the two tool strips. Build's
// EditButtons picture box starts one pixel before the left edge.
const buttons={
 SELECT:'But_select',ROTATE:'but_rotate',COPY:'but_copy',UNDO:'but_undo',
 REDO:'but_redo',BIN:'but_bin',STEPS:'But_buildinstr',
 EXPLODE:'But_explode',PHOTO:'But_photo'
}
const modes={single:'SINGLE',group:'STRUCTURE',colour:'COLOR',above:'RECUP',below:'RECDN',up:'PYRUP',down:'PYRDN'}

// Gotowebbutton_Click and Gotowebbutton2_Click both reach 00566e6e
// if the system cannot start a browser. window.open with "noopener"
// can return null even on success. Open a blank tab synchronously,
// detach its opener and navigate with the referrer suppressed.
function website(app){
 let tab
 try{
  tab=window.open('about:blank','_blank')
  if(tab&&!tab.closed){
   tab.opener=null
   const link=tab.document.createElement('a')
   link.href='https://www.lego.com/'
   link.rel='noopener noreferrer'
   link.click()
   return true
  }
 }catch{
  tab?.close()
 }
 app.confirm(107,()=>{},()=>app.exit())
 return false
}
export function toolbar(app,{reselected=false}={}){
 const {ed,audio,timers}=app
 const host=ui.tools
 const {xy,size}=formControls(app,'frmButsEd')
 // Playbuttons covers EditButtons. Neither hiding the strip nor
 // disabling the seven main actions changes advanced_select.Visible.
 app.closeModes=null
 host.replaceChildren()
 const playing=!!app.play
 const locked=app.panel.page==='settings'&&!playing
 app.buildControls=undefined
 picture(host,playing?'BACKGROUND_PLAYBUTS_800':'BACKGROUND_BUT_800',...xy(playing?'Playbuttons':'EditButtons'))
 let choose
 function tool(key,label,fn,stem,help,handler){
  const control=buttons[key]??(key==='WEB'?(playing?'Gotowebbutton2':'Gotowebbutton'):'but_quit')
  const [x,y]=xy(control)
  const [ledX,ledY]=buttons[key]?xy(key==='UNDO'?'Led_undo':'led_'+key.toLowerCase()):[]
  const inactive='DEADBUT_800_'+(key==='COPY'?'CLONE':key)
  // Module 005B20F0 greys out the seven editing actions. Exit and
  // the web button remain live, including in building instructions.
  if((app.steps||locked)&&key!=='WEB'&&key!=='QUIT'){
   if(ledX!=null)picture(host,'LED_800_'+key+'_OFF',ledX,ledY)
   const b=formButton(host,label,x,y,null,inactive,help)
   b.disabled=true
   return b
  }
  const led=ledX!=null?picture(host,'LED_800_'+key+'_OFF',ledX,ledY):null
  let name='BUT_800_'+stem+'-'
  const timing=timers[playing&&key==='QUIT'?'PLAYQUIT':key]
  let idle=timing.rest
  const historyBit=key==='UNDO'?1:key==='REDO'?2:0
  const rest=()=>{
   if(historyBit&&!((app.panel.canUndo|app.panel.litHistory)&historyBit))return inactive
   return key==='SELECT'?'BUT_800_SELECT_'+modes[ed.mode]:name+idle
  }
  const play=start=>animate(b.firstChild,name,timing,()=>{
   idle=timing.rest
   // The Undo/Redo timers read frmViz.field_34/44 for the final
   // image. They don't change Enabled, even after a stale restore.
   if(historyBit)app.panel.litHistory&=~historyBit
   return b.disabled?inactive:rest()
  },start,()=>{
   if(led)sprite(led,'LED_800_'+key+'_OFF')
  })
  const b=formButton(host,label,x,y,e=>{
   if(!playing)app.panel.cancelChoice()
   // but_select_MouseDown toggles the extra controls. The following
   // secondary Click plays its cue and skips Select_Flip.
   if(key==='SELECT'&&e.button!==0){
    audio.event('frmButsEd.but_select_Click')
    return
   }
   // The original Click handler clears 005E0072 before its timer
   // fires. The CFG keys bypass this Visual Basic assignment.
   if(['ROTATE','COPY','UNDO','REDO','BIN'].includes(key))ed.cleanFlag=0
   // But_Playquit shows the confirmation silently when work is
   // unsaved. The common Build exit also plays the cue before asking.
   if(key!=='QUIT'||!playing||!ed.needsConfirmation)audio.event('frmButsEd.'+handler)
   if(key==='WEB'){
    // 00566dd7 restores frame 1 after a successful launch. The
    // error handler stops the animation on its current frame.
    const image=b.firstChild
    clearInterval(image.anim)
    delete image.anim
    if(fn())sprite(image,rest())
    return
   }
   // Select_Flip and frmDetonators.Show run on the first tick alongside
   // the marker-driven commands. The exit dialog opens on Click.
   if(!timing.marker&&key!=='SELECT'&&key!=='EXPLODE'){
    fn?.(e)
    return
   }
   if(key==='BIN'||key==='STEPS')b.disabled=true
   const start=()=>{
    if(led)sprite(led,'LED_800_'+key+'_ON')
    if(timing.marker)app.command(...timing.marker)
    else fn?.(e)
    if(key==='BIN'||key==='STEPS')app.buildControls?.()
   }
   play(start)
  },rest(),help)
  if(timing.hover)b.onpointerenter=()=>{
   if(!b.disabled&&!b.firstChild.anim)play()
  }
  b.setEnabled=(enabled,restore=false,changed=false)=>{
   if(restore)idle=1
   else if((b.disabled||changed)&&enabled)idle=timing.rest
   b.disabled=!enabled
   if(!b.firstChild.anim)sprite(b.firstChild,enabled?rest():inactive)
  }
  return b
 }
 tool('WEB','LEGO website',()=>website(app),'WWW',10008,'Gotowebbutton_Click')
 // Both exit pictures are still painted in Play. The common form's
 // button covers most of the second image at its original position.
 if(playing)picture(host,'BUT_800_QUIT-1',...xy('But_Playquit'))
 tool('QUIT','Exit',()=>app.exit(),'QUIT',10010,playing?'But_Playquit_Click':'But_quit_Click')
 if(playing){
  const light=mode=>'LED_800_TIME_'+(mode==='REAL'?'CLOCK':mode)
  const indicator=picture(host,light(app.play.day),...xy('led_clock'))
  const clock=formButton(host,'Time of day',...xy('But_clock'),e=>{
   const [x,y]=relative(e)
   const mode=clockSector(x,y,clock.offsetWidth,clock.offsetHeight)
   audio.event('frmButsEd.But_clock_Click')
   app.play.time(mode)
   sprite(indicator,light(mode))
   sprite(clock.firstChild,'BUT_800_TIME_'+mode)
  },'BUT_800_TIME_'+app.play.day,10013)
  const detonators=tool('EXPLODE','Detonators',()=>app.panel.show('detonators'),'DETONATOR',10012,'But_explode_Click')
  // Event 7 comes from the minifigure/camera list on entry to Play.
  if(app.play.suite?.colourMask===0)detonators.setEnabled?.(false)
  tool('PHOTO','Take photo',null,'PHOTO',10011,'But_photo_Click')
  return
 }
 choose=tool('SELECT','Choose',()=>{
  ed.choose((ed.basicMode??ed.mode)==='group'?'single':'group')
 },'SELECT_ANIM',10001,'but_select_Click')
 const showModes=()=>{
  app.advanced=true
  const box=layer(host)
  box.className='modes'
  // 0056606D tests the visibility of the first advanced control.
  // They stay on the form until another secondary press on Choose.
  app.closeModes=()=>{
   box.remove()
   app.advanced=false
   app.closeModes=null
  }
  // Reverse the form's front-to-back control list when painting.
  // Rectangle down overlaps Same colour at 800 and Rectangle up at 1024.
  for(const [value,title,index]of [
   ['up','Triangle up',3],['down','Triangle down',4],
   ['above','Rectangle up',1],['colour','Same colour',6],
   ['below','Rectangle down',2]
  ]){
   const key='advanced_select('+index+')'
   formButton(box,title,...xy(key),()=>{
    ed.choose(value)
    sprite(choose.firstChild,'BUT_800_SELECT_'+modes[value])
   },'BUT_1024_ADVSELECT_'+modes[value],10001,...size(key))
  }
 }
 if(app.advanced)showModes()
 // VB5 toggles on MouseDown, even if the pointer later leaves the
 // button before release. Cancelled Clicks do not play a sound.
 choose.onpointerdown=e=>{
  if(choose.disabled||e.button!==1&&e.button!==2)return
  if(app.closeModes)app.closeModes()
  else showModes()
 }
 const rotate=tool('ROTATE','Turn',null,'ROTATE',10003,'but_rotate_Click')
 const copy=tool('COPY','Copy',null,'COPY',10002,'but_copy_Click')
 const undo=tool('UNDO','Undo',null,'UNDO',10004,'but_undo_Click')
 const redo=tool('REDO','Redo',null,'REDO',10005,'but_redo_Click')
 const bin=tool('BIN','Trash',null,'BIN',10009,'but_bin_Click')
 const steps=tool('STEPS','Building instructions',null,'STEP',10077,'But_buildinstr_Click')
 if(app.steps||locked)return
 // Viz_SCLEvent(0,-1) disables the four selection actions in 005B0B60.
 // Event 12 from SCL 788 supplies the separate CanUndo bits.
 // 005B20F0 restores frame 1 of Copy on return from another form.
 // The normal selection callback (005B0B60) and timer finish on frame 5.
 let restoring=!reselected&&ed.selection.length>0
 let lastSelection=ed.selection
 app.buildControls=(afterSave=false)=>{
  // Module 005b20f0 is also called from the hinge, Destructa and
  // figure forms. The original selection is retained while editing.
  const enabled=!ed.inspecting&&!app.panel.writing
  const selection=ed.held?.next??ed.held?.previous??ed.selection
  const selected=enabled&&(selection.length>0||selection===app.panel.restoredSelection)
  choose.setEnabled(enabled)
  rotate.setEnabled(selected)
  // The Save callback also calls 005B20F0(0) at 005CD692.
  // A new selection from CAD (including F8) restores the normal
  // frame even if both the old and new groups enabled the button.
  copy.setEnabled(selected,(afterSave||restoring)&&selected,ed.selection!==lastSelection)
  lastSelection=ed.selection
  restoring=ed.inspecting
  bin.setEnabled(selected)
  steps.setEnabled(selected)
  const history=app.panel.canUndo|app.panel.restoredHistory
  undo.setEnabled(enabled&&!!(history&1))
  redo.setEnabled(enabled&&!!(history&2))
 }
 app.buildControls()
}
export function wizard(app){
 const {audio}=app
 const tips=contextHelp(app.timers,()=>app.stopHelp())
 let prompt=0
 const {xy,size}=formControls(app,'frmWiz')
 const face=formButton(ui.controls,'Wizard help',...xy('Wizard'),e=>{
  app.panel.cancelChoice()
  if(app.ask){app.ask=false;rootCursor();tips.show(10047,e);speak(10047);return}
  app.play?.formSteering(1) // Wizard_Click, 005A9337
  app.ask=true;rootCursor()
  speak('I100'+(1+prompt),'prompt')
  prompt=(prompt+1)%6
 },'WIZ_800-15',10047,...size('Wizard'))
 // frmWiz.modeswitch_MouseDown assigns the side, and Click plays
 // the sound even when that mode is already active (005A8D40).
 // Its split is 1000 twips at the large resolution.
 const playSide=e=>{
  const x=Math.floor(relative(e,rocker)[0]*rocker.offsetWidth+1e-8)
  return x>=1000/15*(large?1:800/1024)
 }
 let pressedPlay
 const rocker=formButton(ui.controls,'Build / Play',...xy('modeswitch'),e=>{
  const play=e.detail||e.type==='pointerup'?(pressedPlay??playSide(e)):!app.play
  pressedPlay=undefined
  if(play!==!!app.play)app.switch()
  audio.event('frmWiz.modeswitch_Click')
 },'BUT_800_ROCKER_BUILD',10045)
 rocker.onpointerdown=e=>{pressedPlay=playSide(e)}
 rocker.onpointercancel=()=>{pressedPlay=undefined}
 // The edges of the VB form cut off the last two columns.
 rocker.style.clipPath='inset(0 2px 0 0)'
 app.rocker=()=>{
  rocker.setAttribute('aria-pressed',String(!!app.play))
  rocker.disabled=!!app.steps||!!app.panel.writing||['settings','properties','detonators'].includes(app.panel.page)
  const mode=app.play?'PLAY':'BUILD'
  sprite(rocker.firstChild,rocker.disabled?'DEADROCKER_'+mode+'_800':'BUT_800_ROCKER_'+mode)
 }
 app.rocker()
 function rootCursor(){root.classList.toggle('asking',app.ask)}
 let voice,timer
 const frame=index=>sprite(face.firstChild,'WIZ_800-'+index)
 const wiz=app.timers.WIZARD
 const animation=new WizardTimer(wiz)
 const {mouth,gestures}=wiz
 function reset(){
  clearTimeout(timer)
  frame(mouth[0])
 }
 function stop(){
  const old=voice
  voice=null
  // Stopping a topic at 005b0aad leaves wizardtimer enabled.
  // Its next IsPlaying check reaches 005ab6f9 just as at EOF.
  if(app.explaining)app.play?.formSteering(0)
  app.explaining=false
  audio.stop(old)
  reset()
 }
 function speak(n,kind='topic',start){
  // The greeting follows a completed arrival, with no voice to stop.
  // VB sets picture 14 in its last entrance tick, but cannot repaint
  // until the IsPlaying loop at 005aa2fe returns. Show it at handoff.
  if(kind==='greeting')frame(wiz.enter.at(-1))
  else stop()
  animation.begin(kind)
  let started=false
  function end(){
   if(voice!==clip)return
   voice=null
   app.explaining=false
   // At 005AB6F9 only the end of a non-prompt clears marker 15.
   if(kind!=='prompt')app.play?.formSteering(0)
   reset()
  }
  const clip=voice=audio.play(n,{end,timed:true,volume:1,start:()=>{
   if(started)return
   started=true
   start?.()
   timer=setTimeout(talk,kind==='greeting'?wiz.arrival:1)
  }})
  app.explaining=!!clip&&kind==='topic'
  function talk(){
   const [index,delay]=animation.tick()
   if(index!=null)frame(index)
   timer=setTimeout(talk,delay)
  }
 }
 app.welcome=()=>{
  app.stopHelp()
  let greeting=1,index=0
  try{greeting=Number(localStorage.getItem('Wizgreeting'))||1}catch{}
  if(!Number.isInteger(greeting)||greeting<1||greeting>9)greeting=1
  // VB loads the pictures into an ImageList before starting the timer.
  for(let i=1;i<=28;i++)new Image().src=art('WIZ_800-'+i)
  function enter(){
   if(index<wiz.enter.length-1){
    frame(wiz.enter[index++])
    timer=setTimeout(enter,wiz.arrival)
    return
   }
   // 005aa2fe waits until the arrival sound ends before it starts
   // I2001..I2009. A user interrupt must cancel both parts.
   app.play?.formSteering(1)
   const arrival=voice=audio.play('I0013',{timed:true,end:()=>{
    if(voice!==arrival)return
    voice=null
    if(!arrival.duration||arrival.currentTime<arrival.duration){reset();return}
    speak('I200'+greeting,'greeting',()=>{
     try{localStorage.setItem('Wizgreeting',String(greeting%9+1))}catch{}
    })
   }})
   if(!arrival)reset()
  }
  enter()
 }
 app.wizardGesture=mode=>{
  reset()
  if(!mode)return
  const strip=gestures[mode-1]||mouth
  let index=0
  function gesture(){
   if(index===strip.length)return reset()
   frame(strip[index++])
   timer=setTimeout(gesture,strip===mouth?wiz.speech:wiz.gesture)
  }
  gesture()
 }
 app.speak=speak
 app.stopHelp=()=>{tips.hide();app.ask=false;rootCursor();stop()}
 document.addEventListener('pointerdown',e=>{
  if(!app.ask&&!app.explaining)return
  if(app.ask&&face.contains(e.target))return
  const item=e.target.closest('[data-help]')
  if(!app.ask&&!item)return
  e.stopPropagation();e.preventDefault()
  app.ask=false;rootCursor()
  const topic=item===rocker?(playSide(e)?10046:10045):item?.dataset.help
  // HelpMode remains set during the WAV. Module 005b0550 calls
  // 005b0a20 on a second control to stop it and consume this click.
  if(app.explaining)app.stopHelp()
  else if(topic){
   tips.show(topic,e)
   speak(topic)
  }else app.stopHelp()
  // Browsers dispatch contextmenu on either press or release. A Wizard
  // query must consume that action as well as ordinary button clicks.
  const type=e.button===2?'contextmenu':'click'
  const token=new AbortController()
  const options={capture:true,once:true,signal:token.signal}
  const cancel=()=>token.abort()
  document.addEventListener(type,event=>{
   event.stopImmediatePropagation();event.preventDefault();cancel()
  },options)
  document.addEventListener('pointerup',()=>setTimeout(cancel,80),options)
  document.addEventListener('pointercancel',cancel,options)
  document.addEventListener('pointerdown',cancel,options)
  window.addEventListener('blur',cancel,options)
 },true)
}

// juggler.exe displays IDENT.AVI, then shows the loading screen while
// Creator starts. The browser may require a click to start with audio.
export function opening(app,media){
 if(app.opening)return
 app.stopHelp()
 const screen=button(root,'Skip opening',0,0)
 screen.className='opening fixed-layout'
 // JUGGLER.EXE 004B786F and 004B7C33 use fixed pixel sizes at both
 // resolutions. ImgJuggler belongs to Logo, so its origin moves with it.
 const x=(display.width-800)/2,y=(display.height-600)/2
 const logo=layer(screen,x,y,800,600)
 picture(logo,'splash')
 const {frames,ms}=app.timers.JUGGLER
 const juggler=picture(logo,'juggler-1',683,0)
 let current=0,playing=false,loading=false
 const clock=setInterval(()=>sprite(juggler,'juggler-'+frames[++current%frames.length]),ms)
 const video=new Player(screen,'ident.film',x+80,y+60,{muted:!app.audio.enabled,windowed:true})
 const finish=()=>{
  if(!screen.isConnected)return
  clearInterval(clock)
  video.destroy()
  screen.remove()
  app.opening=null
  try{localStorage.setItem('creator-opening-seen','1')}catch{}
  app.welcome()
 }
 const splash=()=>{
  if(loading||!screen.isConnected)return
  loading=true
  video.canvas.hidden=true
  logo.hidden=false
  video.track.pause()
  screen.classList.remove('waiting')
  setTimeout(finish,frames.length*ms*2)
 }
 const start=async()=>{
  screen.classList.remove('waiting')
  screen.setAttribute('aria-label','Skip opening')
  playing=true
  try{
   await video.play()
   if(!loading){logo.hidden=true;video.canvas.hidden=false}
  }catch(err){
   if(loading||!screen.isConnected)return
   if(err.name!=='NotAllowedError')return splash()
   playing=false
   screen.classList.add('waiting')
   screen.setAttribute('aria-label','Play opening')
  }
 }
 app.opening={skip:finish,video}
 screen.onclick=()=>playing||loading?finish():start()
 video.onended=video.onerror=splash
 if(media.includes('ident.film'))start()
 else splash()
}
