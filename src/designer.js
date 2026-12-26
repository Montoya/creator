import {formControls} from './display.js'
import {periodAt,phaseAt,hingeSliderValues,anglesAt,vbRound} from './percent.js'
import {ui,formButton,picture,add,slider,sprite} from './controls.js'
import {spec,lib} from './data.js'
import {figureCollision} from './connections.js'
import {properties,changeProperties,outfitChange} from './figures.js'
import {soundLabel} from './sound-label.js'
import {hingeLabel} from './hinge-label.js'
const sliderEvent={
 'Blast radius':'frmdestructa.Blast_radius_slider',
 Speed:'frmHinge.speedslider','Maximum angle':'frmHinge.MaxAngslider','Minimum angle':'frmHinge.MinAngslider',
 'Start point':'frmHinge.Startslider',
 Width:'frmMinifig.Pathwidth',Length:'frmMinifig.Pathlength',
 'Corner radius':'frmMinifig.Pathradius',Rotation:'frmMinifig.Pathswivel'
}
import {writeProperties} from './history.js'
export class Designer {
 constructor(app){
  this.app=app
  this.dressedIcons=new Set()
  this.wrappedSounds=new Set()
  this.roadControl=true
 }
 get item(){return this.app.panel.actionItem}
 set(changes){
  const b=this.item
  const ed=this.app.ed
  const check=spec(b.key).controller?figureCollision(b,ed.model.filter(x=>x.id!==b.id)):undefined
  const edited=changeProperties(b,changes,check)
  writeProperties(ed,new Map([[b.id,edited]]))
  if(ed.marker)ed.marker=ed.marker.rebind([edited])
  ed.sync()
  return true
 }
 open(page,sliderState){
  if(!page){
   this.wrappedSounds.clear()
   this.poseLamp=null
  }
  page??='body'
  this.page=page
  const {panel,audio}=this.app
  const b=this.item
  if(!b)return panel.show('main')
  const meta=spec(b.key)
  const p=ui.panel
  // Simply inspecting a hinge starts Hinge Path. At offset 00402 the
  // script consumes the property change bit, even in Manual mode.
  if(meta.kind==='hinge'&&!b.propertiesRead){
   writeProperties(this.app.ed,new Map([[b.id,{...b,propertiesRead:true}]]),true)
  }
  const isFigure=meta.controller||meta.kind==='aerial'
  const {xy,rect}=formControls(this.app,isFigure?'frmMinifig':meta.kind==='destructa'?'frmdestructa':'frmHinge')
  const values=properties(b)
  p.replaceChildren()
  const back=control=>{
   if(control==='But_Minifig_pane(2)')audio.event('frmMinifig.But_Minifig_pane_Click',2)
   audio.button('I0025')
   panel.show(panel.previous||'main')
  }
  const change=(props,sound='I0030',refresh=false)=>{
   if(!this.set(props)){audio.pair('B0005');return}
   audio.button(sound)
   if(refresh)this.open(page,sliderState)
  }
  const preview=props=>this.app.guides.show(this.item,this.app.ed.model,true,props)
  const adjust=(name,value,help,props,draw=preview)=>slider(p,name,...xy(name==='Start point'?'startslider':sliderEvent[name].split('.')[1]),value,help,{
   inset:true,
   onMove:()=>audio.event(sliderEvent[name]+'_Cursormoved'),
   preview:v=>draw(props(v)),
   commit:v=>change(props(v),null)
  })
  const led=(control,on,big=false)=>picture(p,'LED_800_'+(big?'RADIO_BIG':'SMALL')+(on?'-ON':'-OFF'),...xy(control))
  const press=(b,off,on,lamp=b)=>{
   b.onpointerdown=()=>sprite(lamp.firstChild,on)
   b.onpointerleave=b.onpointerup=b.onpointercancel=()=>sprite(lamp.firstChild,off)
  }
  const finish=(label,control,help,stem='BUT_800_OK_')=>press(formButton(p,label,...xy(control),()=>back(control),stem+'OFF',help),stem+'OFF',stem+'ON')
  if(isFigure){
   const radio=meta.kind==='aerial'
   const driver=meta.controller?.kind==='minifig_driver'
   const biker=meta.controller?.kind==='minifig_bikerbob'
   const pathOnly=radio||biker
   // frmMinifig.Showstate changes both the pane and the available
   // controls for town figures, seated riders, Biker Bob and aerials.
   if(pathOnly)page='path'
   else if(driver&&page==='audio')page='body'
   this.page=page
   const icon=(name,src,control,fn,help)=>formButton(p,name,...xy(control),fn,'MINIFIG_800_'+src,help)
   picture(p,page==='body'?'BACKGROUND_PDA3_800':page==='path'?'BACKGROUND_PDA4_800':'BACKGROUND_PDA2_800')
   const tab=(name,off,index,to,help)=>{
    const on=off.replace(/OFF$/,'ON')
    const b=formButton(p,name,...xy('But_Minifig_pane('+index+')'),()=>{audio.event('frmMinifig.But_Minifig_pane_Click',index);this.open(to)},off,help)
    press(b,off,on)
   }
   if(page==='body'){
    if(!driver)tab('Sounds','MINIFIG_800_GOTO_SOUNDPANE_OFF',0,'audio',10059)
    tab('Paths','MINIFIG_800_GOTO_PATHPANE_OFF',1,'path',10060)
   }
   if(page==='body')finish('Finish design','But_Exit',10061)
   else if(pathOnly)finish('Finish design','But_Minifig_pane(2)',10061,'BUT_800_PATH_OK_')
   else tab('Minifigure','BUT_800_RETURN-OFF',page==='path'?2:3,'body',10066)
   if(page==='body'){
    const piece=(label,key,index,help,src)=>{
     const stem='MINIFIG_800_'+src
     const name='But_minifig_form('+index+')'
     const b=formButton(p,label,...xy(name),()=>{
      change(outfitChange(key,properties(this.item)[key]),'I0012')
     },stem+'_OFF',help)
     // The seven Image controls start empty. The first mouse press
     // and release assign the pictures at 00583460 and 005836C0.
     // The art underneath belongs to the form background and differs
     // from these pictures. Hiding a pane preserves the assignments.
     const image=b.firstChild
     if(!this.dressedIcons.has(index))image.style.visibility='hidden'
     press(b,stem+'_OFF',stem+'_ON')
     b.onpointerdown=()=>{
      this.dressedIcons.add(index)
      image.style.visibility=''
      sprite(image,stem+'_ON')
     }
    }
    // The help dispatch table at 00586880 is ordered by control
    // array index, separately from the property jump table at 0058689c.
    piece('Headgear','HEADGEAR',6,10053,'CAP')
    piece('Face','FACE',0,10055,'FACE')
    piece('Jacket','BODY TEXTURE',1,10056,'JACKET')
    piece('Backpack','BACKPACK',5,10054,'BACK')
    piece('Trousers','LEG COLOUR',2,10058,'TROUSERS')
    if(driver)return
    piece('Right hand tool','RIGHT HAND TOOL',4,10057,'RTOOLS')
    piece('Left hand tool','LEFT HAND TOOL',3,10057,'LTOOLS')
    const posture=(name,src,index,type,seated,help)=>{
     icon(name,src,type?'But_Minifig_type(1)':'But_Minifig_seated('+index+')',()=>{
      // Stand/Sit only turn off walking. The VB form lights the chosen
      // button before the next SCL frame can reject the new posture.
      this.poseLamp=index
      change(type||values.TYPE===1?{TYPE:type,SEATED:seated}:{SEATED:seated},'I0030',true)
     },help)
     // updateminifigleds checks SEATED first. Walking overrides both
     // posture lamps, while driving and flying keep their posture.
     const current=values.TYPE===1?2:values.SEATED?1:0
     led('Minifig_led('+index+')',(this.poseLamp??current)===index)
    }
    posture('Stand','STANDING',0,0,false,10051)
    posture('Sit','SEATED',1,0,true,10050)
    posture('Walk','WALKING',2,1,false,10052)
   }else if(page==='path'){
    const control=(name,src,key,props,help,on,index)=>{
     icon(name,src,key,()=>{
      if(index===3||index===4){
       this.roadControl=index===3
       if(values.TYPE===1)this.poseLamp=0
      }
      change(props,'I0030',true)
     },help)
     led('Minifig_led('+index+')',on)
    }
    // The four path properties are written directly as percent values,
    // including ORIENTATION, a float. All four labels are in the bitmap.
    for(const [name,key,help]of [
     ['Width','PATH WIDTH',10069],['Length','PATH LENGTH',10070],
     ['Corner radius','CORNER RADIUS',10067],['Rotation','ORIENTATION',10068]
    ])adjust(name,values[key],help,v=>({[key]:v}))
    // The path buttons only choose a route. Drive and Fly toggle
    // TYPE independently of SEATED and the stored road preference.
    const path=eight=>({'FIGURE-OF-EIGHT':eight,'FOLLOW ROADS':false})
    const roads=values['FOLLOW ROADS'],eight=values['FIGURE-OF-EIGHT']
    if(this.roadControl)control('Follow roads','ROADFOLLOW','But_Minifig_pathtype(2)',{'FOLLOW ROADS':true},10084,roads,7)
    control('Figure eight','PATH_8','But_Minifig_pathtype(1)',path(true),10064,!roads&&eight,6)
    control('Oval path','PATH_0','But_Minifig_pathtype(0)',path(false),10065,!roads&&!eight,5)
    if(driver||biker)return
    control('Fly','PILOT','But_Minifig_type(3)',{TYPE:values.TYPE===3?0:3},10063,values.TYPE===3,4)
    control('Drive','DRIVER','But_Minifig_type(2)',{TYPE:values.TYPE===2?0:2},10062,values.TYPE===2,3)
   }else{
    for(const [label,src,help,i]of [['Greeting','GREETING',10071,0],['Random','RANDOM',10072,2],['Collision','IMPACT',10073,1]]){
     const key=label.toUpperCase()+' SOUND'
     const slot=values[key]||0
     const next=()=>{
      let id=slot
      do id=(id+1)%6
      while(id&&!audio.slots.files.has(id)&&!audio.available.has(lib.effects[id-1]+'.wav'))
      if(!id)this.wrappedSounds.add(key)
      if(id!==slot)change({[key]:id},'I0030',true)
      else audio.button('I0030')
     }
     const option=icon(label,src,'but_minifig_sound('+(i+3)+')',next,help)
     const play=icon('Play '+label.toLowerCase(),'SOUNDPLAY_OFF','but_minifig_sound('+i+')',()=>{
      // 0058ad4b skips playback for the default LEGO caption.
      if(slot){
       audio.stop(this.previewSound)
       this.previewSound=audio.play(lib.effects[slot-1])
      }
     })
     // 0057d193 uses Image(Index - 3) for the pressed state.
     press(option,'MINIFIG_800_SOUNDPLAY_OFF','MINIFIG_800_SOUNDPLAY_ON',play)
     const slotBox='Image1('+[0,2,1][i]+')'
     soundLabel(p,xy(slotBox),label,slot,this.wrappedSounds.has(key))
    }
   }
   return
  }
  if(meta.kind==='destructa'){
   picture(p,'BACKGROUND_PDA1_800')
   finish('Finish action','But_exit',10102)
   // The VB handler computes a lookup table into a temporary that is
   // discarded. At 0055569b it reads Value again for the STRENGTH write.
   const frame=percent=>'EXPLODE_800-'+vbRound(6*percent/100)
   const img=picture(p,frame(values.STRENGTH),...xy('explosion'))
   adjust('Blast radius',values.STRENGTH,10091,v=>({STRENGTH:v}),props=>sprite(img,frame(props.STRENGTH)))
   return
  }
  // Mode changes only hide and reveal these controls. The VB form
  // initializes them once, when a hinge is opened.
  sliderState??=hingeSliderValues(values)
  picture(p,'BACKGROUND_PDA2_800')
  finish('Finish action','But_Hinge_exit',10102)
  const large=(name,src,control,mode,help,light,active=values.Mode===mode)=>{
   formButton(p,name,...xy(control),()=>change({Mode:mode},'I0030',true),'BUT_800_HINGE_'+src,help)
   led(light,active,true)
  }
  large('Manual','MANUAL','But_Hinge_Mode(0)',0,10093,'Led_manual',values.Mode<2)
  large('Flap','FLAP','But_Hinge_Mode(2)',2,10094,'Led_flap')
  if(values.PhysRRange===360)large('Spin','SPIN','But_Hinge_Mode(3)',3,10095,'Led_spin')
  if(values.Mode<2){
   large('Remember angle','REMEMBERS','But_Mode(1)',1,10097,'Led_mode(1)')
   large('Reset angle','FORGETS','But_Mode(0)',0,10096,'Led_mode(0)')
   return
  }
  add(p,'div',...rect('Advancedpanel')).style.background='black'
  const text=(name,id)=>hingeLabel(p,rect(name),this.app.timers.messages[id])
  text('lbl_speed',104)
  picture(p,'SPEEDGRADE_800',...xy('Imgspeed'))
  adjust('Speed',sliderState.speed,10098,v=>{
   sliderState.speed=v
   return {Period:periodAt(v)}
  })
  if(values.Mode!==3){
   text('lbl_minang',101)
   text('lbl_maxang',102)
   const span=values.PhysRRange
   const min=adjust('Minimum angle',sliderState.low,10099,v=>{
    sliderState.low=v
    if(span<360&&v>sliderState.high)max.setPercent(sliderState.high=v)
    return anglesAt(values,sliderState.low,sliderState.high)
   })
   const max=adjust('Maximum angle',sliderState.high,10101,v=>{
    sliderState.high=v
    if(span<360&&v<sliderState.low)min.setPercent(sliderState.low=v)
    return anglesAt(values,sliderState.low,sliderState.high)
   })
  }
  // 00579392 enables the Start slider in Spin as well as Flap.
  text('lbl_start',103)
  adjust('Start point',sliderState.start,10100,v=>{
   sliderState.start=v
   return {Phase:phaseAt(v)}
  })
 }
}
