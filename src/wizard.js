import {WizardRandom} from './random.js'

// frmWiz.wizardtimer_Timer 005aa89c–005ab3c4. The prompt's mouth
// update precedes the shared Select Case, so prompts also animate the
// eyebrows and beard. Both assignments toggle the same Variant.
export class WizardTimer{
 constructor(wiz,random=new WizardRandom()){
  this.wiz=wiz
  this.random=random
  this.alt=0
  this.mode=0
  this.index=0
 }
 begin(kind){
  this.prompt=kind==='prompt'
  if(kind==='greeting')this.alt=0
  // 005b08bb starts a new help topic with a clear gesture selector.
  if(!this.prompt)this.mode=0
 }
 tick(){
  const {mouth,gestures,speech,gesture}=this.wiz
  let picture,delay
  if(this.prompt)picture=mouth[this.alt^=1]
  if(!this.mode){
   picture=mouth[this.alt^=1]
   const select=this.random.gesture()
   this.mode=select<=gestures.length?select:0
   this.index=0
   delay=this.mode?gesture:speech
  }else{
   // Each strip consumes seven frames and one timer event that
   // resets the speech counter without assigning a new strip frame.
   const frames=gestures[this.mode-1]
   if(this.index===frames.length){
    this.mode=0
    this.alt=0
   }else picture=frames[this.index++]
   // Only Case 0 or the initial prompt branch changes Interval.
   delay=this.prompt?speech:gesture
  }
  return [picture,delay]
 }
}
