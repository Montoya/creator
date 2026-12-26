import {formControls} from './display.js'
import {ui,button,formButton,picture,sprite,layer,move} from './controls.js'
import {InstructionSequence,stepCommand} from './commands.js'
import {buildSound} from './mixer.js'
import {buildingOrder} from './structure.js'
export class Instructions {
 constructor(app){
  this.app=app
  // LegoMode(3) changes visibility in the existing WLD. Keep the
  // viewer pose and the original display order throughout Steps.
  this.items=buildingOrder(app.ed.selected,app.ed.contacts)
  this.step=this.items.length
  this.go(0)
 }
 go(n){
  if(n)this.step=stepCommand(this.step,this.items.length,n>0,(...args)=>this.app.audio.play(...args))
  // Step Movement (941) can still move this selection, even while
  // some members are hidden. BuildIns keeps the original reveal order.
  const {ed}=this.app
  ed.instructionItems=this.items.slice(0,this.step)
  ed.show(ed.model)
 }
 close(){
  this.stop()
  this.app.ed.instructionItems=null
 }
 stop(){
  this.press?.release()
 }
 hold(b,name,n,e){
  if(e.button!==0)return
  this.stop()
  b.setPointerCapture(e.pointerId)
  const {audio}=this.app
  audio.event('frmBuildinstructs.But_step_MouseDown')
  sprite(b.firstChild,name+'ON')
  const seq=new InstructionSequence(this.step,this.items.length,n>0,{
   show:stage=>{this.step=stage;this.go(0)},
   sound:(...args)=>buildSound((...values)=>audio.play(...values),...args)
  })
  // The first VB timer tick posts the marker. Sample short browser
  // clicks at least once even if pointerup arrives before that tick.
  let first=true,held=true,last=performance.now()+20
  const start=()=>{
   if(first){first=false;seq.tick(true)}
  }
  const release=()=>{
   if(!held)return
   held=false
   if(b.isConnected&&this.app.steps===this)start()
   sprite(b.firstChild,name+'OFF')
   if(this.press?.release===release)this.press=null
  }
  const tick=time=>{
   if(!b.isConnected||this.app.steps!==this)return release()
   if(time>=last){
    start()
    seq.advance(time-last,held)
    last=time
   }
   if(seq.active)requestAnimationFrame(tick)
  }
  this.press={release}
  b.onpointerup=b.onlostpointercapture=b.onpointercancel=event=>{
   if(event.pointerId===e.pointerId)release()
  }
  requestAnimationFrame(tick)
 }
 panel(){
  const {audio}=this.app
  const {xy,rect,size}=formControls(this.app,'frmBuildinstructs')
  const p=ui.panel
  picture(p,'BACKGROUND_PDA1_800')
  // The left button belongs to the form. The right and print buttons
  // are children of the bordered picture box, one pixel further in.
  const pane=layer(p,...rect('BuildInstrPane'))
  pane.className='instruction-pane'
  picture(pane,'BI_800_BACK')
  const offset=xy('BuildInstrPane')
  const local=key=>xy(key).map((v,i)=>v-offset[i])
  const arrow=(title,stem,index,n,help)=>{
   const name='BI_800_'+stem+'-'
   const key='But_step('+index+')'
   const b=button(index?pane:p,title,...(index?local(key):xy(key)),null,name+'OFF',help)
   // The left OFF image is one pixel wider than its VB Image control.
   move(b,null,null,...size(key))
   b.style.overflow='hidden'
   b.firstChild.style.position='absolute'
   b.onpointerdown=e=>this.hold(b,name,n,e)
   b.onclick=e=>{if(!e.detail)this.go(n)}
  }
  formButton(pane,'Print step',...local('PicPrint'),()=>{
   audio.event('frmBuildinstructs.PicPrint_Click')
   this.app.photo()
  },'BI_800_PHOTO-ON',10080)
  arrow('Previous step','LEFT',0,-1,10079)
  arrow('Next step','RIGHT',1,1,10081)
  const ok=formButton(p,'Finish instructions',...xy('Quitmode'),()=>{
   audio.event('frmBuildinstructs.Quitmode_Click')
   this.app.instructions()
  },'BUT_800_OK_OFF',10102)
  ok.onpointerdown=e=>{if(!e.button)sprite(ok.firstChild,'BUT_800_OK_ON')}
  ok.onpointerup=ok.onpointercancel=()=>sprite(ok.firstChild,'BUT_800_OK_OFF')
  ok.onpointerleave=()=>sprite(ok.firstChild,'BUT_800_OK_OFF')
 }
}
