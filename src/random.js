// SS3DLEGO 48c548 combines the local time and day of the month when
// opening the engine. No random state is stored in a saved construction.
export function clockSeed(date=new Date()){
 const minute=(date.getSeconds()<<8)+date.getMinutes()
 return ((minute<<15)+date.getDate()+320*date.getHours())<<3
}

// 4460a0 maintains a rolling history of 55 words. Its first output after
// seeding is discarded by the startup routine.
export class ScriptRandom{
 constructor(seed=clockSeed()){
  this.history=new Int32Array(55)
  this.seed(seed)
 }
 seed(seed){
  this.index=0
  let v=seed|0
  for(let i=0;i<55;i++){
   this.history[i]=v
   v=Math.imul(v,0x87f58c9)+1
   v^=v<<((v&7)+1)
   v^=v>>((v&7)+1)
  }
  return this.next()
 }
 next(){
  const i=this.index
  const value=this.history[i]+this.history[(i+32)%55]
  this.index=(i+1)%55
  this.history[this.index]=value
  return value>>>0
 }
 // Opcode 58 keeps the carry from the LOW partial product at 4249fb.
 // A typical limit below 65536 uses only the low 16 bits of the draw.
 sample(limit){
  limit|=0
  if(limit<=0)return limit
  const v=this.next()
  const a=v>>>16,b=v&65535,x=limit>>>16,y=limit&65535
  const low=(b*y)>>>16,p=a*y+low
  return a*x+low+(((p&65535)+b*x)>>>16)
 }
}
export const scriptRandom=new ScriptRandom()

// The separate CAD module imports MSVCRT.rand. The supplied runtime
// updates thread state at 78008936 and returns 15 bits for each draw.
export function cadStream(state=1){
 return ()=>{
  state=(Math.imul(state,214013)+0x269ec3)|0
  return (state>>>16)&32767
 }
}
export const cadRandom=cadStream()

// frmWiz.wizardtimer_Timer, 005aad93. Each draw calls VB5 Randomize
// with local seconds since midnight as a Single. It retains the low
// byte of the last Rnd value, even on consecutive calls on one tick.
function localMilliseconds(){
 const d=new Date()
 return ((d.getHours()*60+d.getMinutes())*60+d.getSeconds())*1000+d.getMilliseconds()
}
export class WizardRandom{
 seed=0x50000
 seconds=new Float32Array(1)
 bits=new Uint32Array(this.seconds.buffer)
 gesture(ms=localMilliseconds()){
  this.seconds[0]=ms/1000
  const time=this.bits[0]
  const start=((time<<8^time>>>8)&0xffff00)|(this.seed&255)
  this.seed=(Math.imul(start,0xfffd43fd)-0x3c613d)&0xffffff
  return Math.floor(this.seed*20/0x1000000)+1
 }
}
