import {showVersion} from './version-panel.js'
import {propertyTarget} from './commands.js'
import {Script} from './scl.js'
import {catalogueScale} from './percent.js'
import {speedIcon} from './proportional.js'
import {formControls,large,px,ratio} from './display.js'
import {ui,root,layer,move,picture,formButton,relative,repeat,sprite,notice,slider} from './controls.js'
import {lib,label,clamp,categories,spec} from './data.js'
import {shelfPieces} from './shelf.js'
import {restorePieces} from './backup.js'
import {rememberDetail} from './detail.js'
import {nativeNames,shelfPicture} from './bitmap.js'
// TopicSelector_Click has separate tables for LEGO PAGE 1 and 2.
const topics=[
 ['Worlds','WORLD',10032],['Models','MODEL',10030],['Bricks','BRICK',10027],['Colours','PALETTE',10029],
 ['Vehicles','VEHICLE',10034],['Kits','ASSEMBLY',10031],['Action bricks','ACTIONBRICK',10028],['Minifigures','MINIFIG',10033]]
const savedTypes=['world','models']

// A card reloads through LoadWorld. Keep its file order separately
// from the still-live scene that the player can continue to edit.
async function worldCard(pieces,detached){
 if(!lib.viewer)return pieces
 try{
  const {loadTemplates,shelfWorld}=await import('./lca.js')
  await loadTemplates()
  return shelfWorld(pieces,detached)
 }catch(error){
  // Browser storage can still save builds beyond the Windows limit
  // or when the optional transfer templates are unavailable.
  console.warn('Keeping this world as a browser snapshot.',error)
  return pieces
 }
}

const p=ui.panel
export class Panel {
 constructor(app){
  this.menu=formControls(app,'frmPDAEditmain')
  this.app=app;this.ed=app.ed;this.audio=app.audio
  this.topic=0;this.first=0;this.tagFirst=0;this.starts={};this.savedTopic=0
  this.saved=app.saves.cards
  this.canUndo=0
  this.wasAlive=this.restoredHistory=this.litHistory=0
  // Enable User Interface (788). CanUndo returns a bit for each
  // direction only in Build and paint modes (CAD 10019330).
  this.events=new Script('enableUI',{
   first:true,me:788,globals:{889:[0]},
   // LEGOCAD 10019330 reports history only in modes 0 and 2.
   CanUndo:()=>app.play||app.steps||this.modelPreview||this.ed.studMode?0:this.ed.held?.next?1:+!!this.ed.history.length|(+!!this.ed.future.length<<1),
   fireevnt:(id,value)=>{
    if(id===12){
     this.canUndo=value
     this.restoredHistory=this.litHistory=0
    }
    if(id===9)this.closeAction=true
   }
  })
  this.show('main')
 }
 get buildPage(){return this.page==='toy'||this.page==='own'?this.page:'main'}
 // 005B20F0(-1) only writes "wasalive" for enabled buttons. It
 // leaves earlier tags intact. 005B20F0(0) reads them back after
 // showing a dialog or reseeding the shelf (005CD692).
 rememberTools(){
  this.wasAlive|=this.canUndo
  this.hadSelection||=this.ed.visibleSelection.length>0
 }
 restoreTools(){
  this.restoredHistory=this.litHistory=this.wasAlive
  // The four selection buttons share a single callback (005B0B60).
  // Keep the form's restore until CAD publishes a new selection.
  if(this.hadSelection)this.restoredSelection=this.ed.selection
 }
 show(page){
  let previousFrame
  const dialog=p=>p==='settings'||p==='properties'||p==='steps'
  if(!this.app.play&&this.page!==page){
   if(dialog(this.page))this.restoreTools()
   if(dialog(page))this.rememberTools()
  }
  if(this.page==='views'&&page!=='views'){
   // The form changes before SS3D presents the first full-size
   // frame. Keep the old bezel over the last six glass rectangles
   // until then. Standard and spectators return to the main panel
   // in this same pass. Only the new view should receive input.
   if(this.app.play?.suite.chosen)previousFrame=ui.overlay.querySelector('.monitor-panel')
   if(previousFrame){
    previousFrame.inert=true
    this.app.view.lastMonitors=previousFrame
   }
   ui.tools.inert=ui.controls.inert=false
   if(this.app.play)this.app.play.suite.list['DISPLAY VIEWPOINTS']=0
   this.app.view.drawMonitors=null
   // Only the next simulation frame has the attached camera pose.
   // Drawing the free camera here also changes the distance flags on
   // the objects just visited by the last monitor.
   if(!previousFrame&&!this.app.play?.subject)this.app.view.invalidate()
  }
  if(this.page==='trainer'||this.page==='movies')this.app.trainer.stop()
  p.onwheel=null
  clearInterval(this.flash)
  this.flash=null;this.prop=null
  const wasSettings=this.page==='settings'
  this.page=page
  if(wasSettings!==(page==='settings'))this.app.settingsMode(page==='settings')
  this.ed.inspecting=page==='properties'
  this.app.rocker?.()
  const {app}=this
  p.replaceChildren()
  if(previousFrame)ui.overlay.replaceChildren(previousFrame)
  else ui.overlay.replaceChildren()
  switch(page){
   case 'main':this.main();break
   case 'toy':case 'own':this.toy(page==='own');break
   case 'settings':this.settings();break
   case 'steps':app.steps.panel();break
   case 'movies':app.trainer.movies();break
   case 'trainer':app.trainer.open();break
   case 'properties':app.designer.open();break
   case 'detonators':app.play.explosives.show();break
   case 'views':app.play.views();break
   case 'follow':app.play.followPanel();break
  }
  this.refresh()
 }
 back(x=this.menu.xy('PDAmainIcon')[0],y=this.menu.xy('PDAmainIcon')[1]){
  const {app}=this
  return formButton(p,'Main menu',x,y,()=>{
   this.audio.event('frmPDAEditmain.PdaMainIcon_Click')
   if(app.steps)return app.instructions()
   this.highlightRow=null
   this.show('main')
  },app.play?'BUT_800_MINIPLAY':'PDA_800_MINIBUILD',10036)
 }
 main(){
  const play=!!this.app.play
  picture(p,'BACKGROUND_PDA1_800')
  const {xy}=this.menu
  if(play){
   layer(p,...this.menu.rect('PlayPDA')).style.background='black'
   picture(p,'PDATOP_800_PLAY',...xy('Playmenu'))
  }
  else picture(p,'PDATOP_800_BUILD',...this.menu.rect('PdaEditPane')).style.imageRendering='pixelated'
  const option=(label,control,sprite,page,help,sound)=>{
   formButton(p,label,...xy(control),()=>{
    // Both the Build buttons and Playpdabut indices 1 and 2 call
    // separate routines for the trainer and Settings. Only index 0
    // plays the camera sound in Playpdabut_Click.
    if(page==='settings')this.audio.event('Module.sub_5B5DD0')
    else this.audio.event('frmPDAEditmain.'+(sound|| (page==='trainer'?'unknown_24':'Playpdabut_Click')))
    if(page==='toy'||page==='own')this.seed(page==='own')
    this.show(page)
   },'BUT_800_'+sprite,help)
  }
  if(play)option('Viewpoints','Playpdabut(0)','CAMERA','views',10078)
  else{
   option('LEGO Toy Box','But_LEGOBOX','LEGOBOX','toy',10023,'But_LEGOBOX_Click')
   option('My Toy Box','BUT_MYLEGO','MYBOX','own',10026,'BUT_MYLEGO_Click')
  }
  option('Wizard Trainer',play?'Playpdabut(1)':'But_tutor','TUTORMAN','trainer',10024)
  option('Settings',play?'Playpdabut(2)':'But_Tools','TOOLMAN','settings',10025)
 }
 actionButton(x,y){
  if(this.app.play)return
  this.prop=formButton(p,'Action',x,y,()=>{
   if(this.actionItem){
    this.cancelChoice()
    this.audio.event('frmPDAEditmain.But_Propchange_Click')
    this.previous=this.page
    this.show('properties')
   }
  },'BUT_800_PROPERTY_OFF',10035)
 }
 refresh(){
  const {ed}=this
  // SCL Search for Properties (#997) publishes a control only when
  // exactly one eligible part is selected. Route display is independent.
  const selected=ed.visibleSelection
  if(ed.selection!==this.restoredSelection)this.restoredSelection=null
  this.actionItem=propertyTarget(selected)
  // Run the waitf continuation before exposing a new property owner
  // to a form created for the old selection.
  this.events.markers[12]=+ed.inspecting
  this.events.globals[889][0]=selected.length===1?selected[0].id:0
  this.closeAction=false
  if(!this.events.run())this.events.run()
  if(ed.inspecting&&(!this.actionItem||this.closeAction))return this.show(this.previous||'main')
  this.app.buildControls?.()
  // The driver is already linked to the incoming vehicle while the
  // master script waits for the placement click.
  const preview=ed.held?.next||ed.drag?.next
  if(this.app.steps||this.app.play)this.app.guides.show(null)
  else this.app.guides.select(preview||selected,preview||ed.model,this.page==='properties'&&this.actionItem)
  if(this.prop){
   const enabled=!!this.actionItem
   this.prop.hidden=!enabled
   if(!enabled){clearInterval(this.flash);this.flash=null}
   else if(!this.flash){
    let on=true
    sprite(this.prop.firstChild,'BUT_800_PROPERTY_ON')
    this.flash=setInterval(()=>{on=!on;sprite(this.prop.firstChild,'BUT_800_PROPERTY_'+(on?'ON':'OFF'))},this.app.timers.PDA.flash)
   }
  }
  for(const el of p.querySelectorAll('[data-key]')){
   // WarePicture_Click (00598B5F–00598BF5) changes BorderStyle on the
   // four PictureBoxes. Changing topic hides only the yellow surround.
   el.classList.toggle('framed',+el.dataset.row===this.frameRow)
   el.classList.toggle('chosen',+el.dataset.row===this.highlightRow)
  }
 }
 toy(own){
  const {ed}=this
  const {xy,rect}=this.menu
  // TopicSelector is a PictureBox. Its fixed client rectangle
  // clips large images and leaves black around smaller resources.
  const topic=(i,title,action,stem,help,selected=false)=>{
   const [x,y,w,h]=rect('TopicSelector('+i+')')
   const el=formButton(p,title,x,y,action,null,help,w,h)
   el.className='topic'
   picture(el,'BUT_800_WARE_'+stem+(selected?'_ON':''))
  }
  picture(p,'BACKGROUND_PDA2_800')
  this.back()
  if(own){
   topic(0,'Saved worlds',()=>this.change(0,true),'WORLD',10039,this.savedTopic===0)
   topic(1,'Saved models',()=>this.change(1,true),'ASSEMBLY',10040,this.savedTopic===1)
   topic(2,'Save',()=>this.fileAction(false),'SAVE',10048)
   topic(3,'Trash saved item',()=>this.fileAction(true),'BIN',10049)
  }else{
   // Both arrows run But_Topicscroll_Click. 00596c01 toggles the bank
   // between 1 and 2, independent of the clicked control's array index.
   const turn=()=>{
    this.audio.event('frmPDAEditmain.But_Topicscroll_Click')
    this.first=this.tagFirst=this.tagFirst?0:4
    this.show('toy')
   }
   const categoryArrow=(name,index,src)=>{
    const arrow=formButton(p,name,...xy('But_Topicscroll('+index+')'),turn,'WARE_800_TOPIC'+src,10021)
    // But_Topicscroll_MouseDown tests Button=2 and Shift=1, not
    // just the shift bit. Both elements of the array reveal the frame.
    arrow.onpointerdown=e=>{
     if(e.button!==2||!e.shiftKey||e.altKey||e.ctrlKey||e.metaKey||this.versionVisible)return
     e.preventDefault()
     this.versionVisible=true
     showVersion(this,p)
    }
   }
   categoryArrow('Earlier categories',0,'UP')
   for(let i=0;i<4;i++){
    // 005BC4D0 sets the four tags. 005BEBD0 can redraw the other
    // bank of pictures without changing those tags if the box was
    // closed while browsing a different page. Labels follow the action.
    const j=i+this.tagFirst,visible=i+this.first
    const [name,,help]=topics[j]
    topic(i,name,()=>this.change(j),topics[visible][1],help,this.topic===visible)
   }
   categoryArrow('More categories',1,'DN')
  }
  const kind=own?savedTypes[this.savedTopic]:categories[this.topic]
  const group=own?(kind==='world'?'myworlds':'mymodels'):kind
  const items=[...lib.categories[group]]
  // Windows' FileListBox sorts the native date-stamped filenames.
  // Preserve earlier browser cards without a filename in their old order.
  if(own)items.push(...this.saved[kind].slice().sort((a,b)=>
   (a.stamp||'').localeCompare(b.stamp||'')))
  const max=Math.max(0,items.length-4)
  let first=clamp(this.starts[group]||0,0,max)
  // frmPDAEditmain.Form_Load 005951be–00595bdf. The four thumbnails
  // retain their native dimensions in both layouts.
  const cards=layer(p,...rect('Blankimages'))
  const top=px(xy('Blankimages')[1])
  const rows=[0,1,2,3].map(i=>px(xy('Warepicture('+i+')')[1])-top)
  cards.className='fixed-layout'
  picture(cards,'BLANKIMAGES_800')
  const [x0,y0]=xy('Scrollbackgrnd')
  const scroller=layer(p,...rect('Scrollbackgrnd'))
  scroller.className='fixed-layout'
  scroller.style.overflow='hidden'
  picture(scroller,'WARE_800_SCROLLER')
  // The Action lamp is in front of the scroller where their edges overlap.
  this.actionButton(...xy('But_PropChange'))
  const location=key=>{
   const [x,y,w,h]=rect(key)
   return [px(x-x0),px(y-y0),px(w),px(h)]
  }
  const trackBox=location('Warescroller')
  const barH=trackBox[3]
  const scale=catalogueScale(max,large,barH)
  const track=layer(scroller,...trackBox)
  track.className='ball-window'
  track.hidden=!max
  const strip=picture(track,'WARE_800_SCROLL')
  const render=()=>{
   cards.querySelectorAll('button').forEach(b=>b.remove())
   this.starts[group]=first
   move(strip,0,-scale.clip(first))
   for(let row=0;row<4;row++){
    const index=first+row,entry=items[index]
    const y=rows[row]
    if(!entry)continue
    const user=typeof entry!=='string'
    const key=user?entry.id:entry
    const select=async e=>{
     this.audio.event('frmPDAEditmain.WarePicture_Click')
     this.frameRow=this.highlightRow=row
     this.activeSave=own?key:null
     this.pendingSave=own?key:null
     if(user){
      const pending={lookup:key,readingWorld:kind==='world',previous:ed.held?.previous??ed.selection}
      ed.reset()
      ed.held=pending
      ed.sync()
      try{
       const card=await this.app.saves.lookup(entry)
       // Older local cards may still hold the original resident
       // objects. Files and newly written cards already have ordinals.
       const restored=restorePieces(card.model)
       const model=kind==='world'&&restored.some(b=>b.viewerSlot==null)
        ?await worldCard(restored):restored
       const saved={...card,model}
       if(pending.checkWorld){
        ed.confirm('import',()=>ed.acceptWorld({saved}))
        return
       }
       if(ed.held!==pending&&ed.suspended!==pending)return
       if(this.activeSave!==key){
        if(ed.suspended===pending){ed.suspended=null;return}
        return ed.cancel()
       }
       if(ed.suspended===pending){
        ed.suspended=kind==='world'?{saved,previous:pending.previous}:{readyGroup:saved.model,previous:pending.previous}
        return
       }
       if(kind==='world'){
        ed.reset();ed.held={saved,previous:pending.previous}
        if(pending.accepted)ed.acceptWorld(ed.held)
        else if(pending.entered)ed.enter()
        else ed.sync()
       }else{
        ed.hold(saved.model)
        // IndexedDB may finish after Viz_MouseEnter or the placement
        // click. Use the first click, otherwise the latest hover sample.
        if(pending.click)ed.down(pending.click)
        else if(pending.pointer)this.app.buildPointer.move(pending.pointer)
       }
      }catch{
       if(ed.held===pending||ed.suspended===pending){
        this.highlightRow=this.activeSave=this.pendingSave=null
        if(ed.suspended===pending)ed.suspended=null
        else ed.cancel()
       }
       notice('Cannot read this saved item.')
      }
     }else if(kind==='color')ed.colour(index)
     else ed.pick(key)
     this.refresh()
    }
    const name=user?entry.name:label(key)
    const el=formButton(cards,name,0,y,select,null,null,97,68)
    el.dataset.key=key
    el.dataset.row=row
    el.className='thumb'
    if(user){
     el.style.backgroundImage='url('+entry.image+')'
    }else{
     const [x0,y0]=lib.thumbs[key]
     el.style.backgroundImage='url("./art/catalog.png")'
     el.style.backgroundPosition=-x0+'px '+-y0+'px'
    }
   }
   this.refresh()
  }
  const scroll=delta=>{
   // Every Wind or Fill call hides the yellow rectangle (005B8B85),
   // even at the limit. Only Seed discards a pending import.
   const hadHighlight=this.highlightRow!=null
   this.highlightRow=null
   const next=clamp(first+delta,0,max)
   if(next!==first){first=next;render()}
   else if(hadHighlight)this.refresh()
  }
  // 00596fc2 arms a 1 ms timer. A release before its first tick
  // cancels the action. The next delays are 400 ms, then 100 ms.
  const [initial,interval]=this.app.timers.PDA.scroll
  const arrows=(name,src,index,n)=>{
   const [x,y]=location('But_warescroll('+index+')')
   return repeat(formButton(scroller,name,x,y,null,'WARE_800_SCROLL'+src,10038),()=>scroll(n),()=>this.audio.event('frmPDAEditmain.But_warescroll_MouseDown'),null,interval,initial,1)
  }
  arrows('Scroll up','UP',0,-1).disabled=!max
  arrows('Scroll down','DN',1,1).disabled=!max
  const bar=formButton(scroller,'Scroll toy box',...trackBox.slice(0,2),null,null,10037,...trackBox.slice(2))
  bar.hidden=bar.disabled=!max
  function drag(e){scroll(scale.first(Math.floor(relative(e)[1]*barH+1e-7))-first)}
  bar.onpointerdown=e=>{if(e.button===0)bar.setPointerCapture(e.pointerId)}
  let sound
  bar.onpointermove=e=>{
   if(!bar.hasPointerCapture(e.pointerId))return
   drag(e)
   sound=this.audio.event('frmPDAEditmain.warescroller_Mousemove')
  }
  bar.onlostpointercapture=bar.onpointercancel=()=>{this.audio.stop(sound);sound=null}
  p.onwheel=e=>{
   if(this.page!=='toy'&&this.page!=='own')return
   e.preventDefault()
   if(!own&&e.clientX<p.getBoundingClientRect().left+px(102)*parseFloat(document.documentElement.style.getPropertyValue('--scale'))){
    this.first=this.tagFirst=clamp(this.first+4*Math.sign(e.deltaY),0,4)
    this.show('toy')
   }else scroll(Math.sign(e.deltaY))
  }
  render()
  if(this.versionVisible)showVersion(this,p)
 }
 // Module 005ABB80 restores the arrow and clears PendingImport.
 // The yellow shelf frame is independent. Once the viewer has
 // consumed the picture, toolbar actions go to the active CAD loop.
 cancelChoice(){
  const {ed}=this
  if(!ed.pendingImport&&!ed.suspended)return
  this.pendingSave=null
  if(ed.suspended){
   ed.suspended=null
   this.app.refresh()
  }else ed.cancel()
 }
 seed(own){
  // Seed (005b9021) reopens the selected category at its initial
  // index. The arrow buttons change only the bank of category icons.
  if(own)this.starts[this.savedTopic?'mymodels':'myworlds']=0
  else{
   this.first=this.topic<4?0:4
   this.starts[categories[this.topic]]=0
  }
  this.pendingSave=null
  this.activeSave=null
  this.highlightRow=null
  const {ed}=this
  if(!own&&categories[this.topic]==='color')ed.enterPalette()
  // Opening the shelf cancels a held piece. An outstanding Target
  // still picks on the next world press (936, marker 6 remains 11).
  else ed.cancel(ed.held?.previous??ed.selection,ed.targeting)
 }
 change(index,own=false){
  this.audio.event('frmPDAEditmain.TopicSelector_Click')
  if(own)this.savedTopic=index
  else{
   this.topic=index
   this.tagFirst=index<4?0:4
  }
  this.seed(own)
  this.show(own?'own':'toy')
 }
 fileAction(erase){
  // TopicSelector_Click hides hilite before either file command.
  // 005be5c4 / 005be8a9 consume the pending import before frmExit.
  // Cancel closes the dialog without rearming the card.
  this.audio.event('frmPDAEditmain.TopicSelector_Click')
  this.audio.event('frmPDAEditmain.TopicSelector_Click',erase?2:1)
  const key=this.pendingSave
  this.highlightRow=this.pendingSave=this.activeSave=null
  if(key&&this.ed.held)this.ed.cancel()
  else this.refresh()
  if(!erase)return this.save()
  const kind=savedTypes[this.savedTopic]
  const item=this.saved[kind].find(e=>e.id===key)
  if(item)this.app.confirm(kind==='world'?112:113,()=>{
   this.audio.event('frmExit.Image1_Click',kind==='world'?2:3)
   this.put(kind,item,true)
  })
 }
 async put(kind,item,remove=false){
  if(this.saving)return false
  this.saving=true
  try{
   await this.app.saves.change(kind,item,remove)
   // Event 1 reseeds the four pictures after a save or deletion.
   this.starts[kind==='world'?'myworlds':'mymodels']=0
   if(this.page==='own'&&kind===savedTypes[this.savedTopic])this.show('own')
   return true
  }catch{
   notice(remove?'Could not remove this item.':'Cannot save here. Save a copy from the ? menu.')
   return false
  }finally{this.saving=false}
 }
 // 005BDF14 / 005BE31D disable the Toy Box, the mode switch and
 // the seven edit buttons while the card is being written. Navigation,
 // the web button and Exit remain available.
 writingCard(active){
  this.writing=active
  p.inert=active||this.page==='settings'
  root.classList.toggle('writing',active)
  this.app.rocker()
  this.app.buildControls?.(!active)
 }
 async save(){
  if(this.saving)return
  const {ed}=this
  const kind=savedTypes[this.savedTopic]
  const snapshot=ed.model
  const model=kind==='world'?ed.savedPieces:ed.savedSelection
  this.rememberTools()
  if(!model.length){
   // With no current selection 913 jumps directly to event 1 (02588).
   this.restoreTools()
   this.app.buildControls?.(true)
   return
  }
  this.writingCard(true)
  try{
   const saved=rememberDetail(model,ed.view.items)
   // SCL 913 restores the full console after SavePic (04607).
   // Keep the old view while waiting for the storage transaction.
   const image=this.app.thumbnail(model,kind==='models',shelfPicture,{deferResize:true})
   const {current,lastImport}=ed
   const pieces=kind==='world'?await worldCard(saved,ed.detached):shelfPieces(saved)
   if(!await this.addCard(kind,pieces,image,current,'',lastImport))return
   this.app.finishSave()
   if(kind==='world'&&ed.model===snapshot)ed.markSaved(snapshot)
   // 913 at 02572 enters LegoMode(3) for the selection thumbnail
   // for one frame. 788 then sees zero until 913 resumes Build.
   // A world SavePic never leaves Build and may not fire event 12.
   if(kind==='models'){
    this.modelPreview=true
    this.events.run()
   }
  }finally{
   this.restoreTools()
   if(this.modelPreview){
    this.modelPreview=false
    this.events.run()
   }
   this.writingCard(false)
  }
 }
 async addCard(kind,model,image,current,filename='',lastImport){
  const entries=this.saved[kind]
  const prefix=kind==='world'?'World ':'Model '
  let n=entries.length+1
  while(entries.some(e=>e.name===prefix+n))n++
  const stamp=/^[mw](\d{14})\.lca$/i.exec(filename)?.[1]||
    nativeNames(kind==='world'?2:1).save.slice(1,15)
  const item={model,image,id:'saved-'+Date.now()+'-'+crypto.randomUUID(),name:prefix+n,current,lastImport,stamp}
  return this.put(kind,item)
 }
 settings(){
  this.main()
  const {app}=this
  const {xy,size}=formControls(app,'frmViz')
  const base=xy('but_settings')
  // The Settings picture starts inside the one-pixel control border.
  const surround=layer(ui.overlay)
  surround.className='settings-border'
  const area=layer(surround,1/ratio,1/ratio,...size('but_settings'))
  area.style.overflow='hidden'
  const local=key=>xy(key).map((x,i)=>x-base[i])
  picture(area,'BACKGROUND_800_CONFIG')
  const type=formButton(area,'Display quality',...local('Cycledisplay'),()=>{
   app.high=!app.high
   app.configure()
   this.audio.event('frmViz.cycledisplay_Click')
   sprite(type.firstChild,'BUT_800_HARDWARE-'+(app.high?'ON':'OFF'))
  },'BUT_800_HARDWARE-'+(app.high?'ON':'OFF'),10083)
  const runner=v=>'BUT_800_SPEED-'+speedIcon(v)
  const speed=picture(area,runner(app.speed),...local('SpeedImage'))
  // frmViz hides these controls without destroying them. A saved
  // cursor position of 53.5 returns 49%, but setting 49% would put
  // the cursor at 53.55 and move the picture clip by one pixel.
  const memory=this.sliderPositions??=new Map()
  slider(area,'Detail',...local('detailslider'),app.detail,10082,{
   memory,blue:true,onMove:()=>app.audio.event('frmViz.Detailslider_Cursormoved'),preview:v=>{app.detail=v;app.configure()}
  })
  slider(area,'Navigation speed',...local('speedslider'),app.speed,10022,{
   memory,blue:true,onMove:()=>app.audio.event('frmViz.speedslider_Cursormoved'),preview:v=>{app.speed=v;sprite(speed,runner(v));app.configure()}
  })
  formButton(area,'Accept settings',...local('But_selector(4)'),()=>{this.audio.event('frmViz.But_selector_Click');this.show('main')},'BUT_800_CONFIGOK',10102)
 }
}
