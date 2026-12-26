// Optional aliases for a single-button trackpad. Keep the original
// pointer event (and browser button state) outside the game viewport.
export class Trackpad {
 constructor(enabled=false){
  this.enabled=enabled
  this.reset()
 }
 reset(){
  this.pointer=null
  this.button=0
 }
 secondary(e){
  return e.button===2||this.enabled&&e.button===0&&e.altKey&&e.pointerType==='mouse'
 }
 world(e){
  if(!this.enabled||e.pointerType!=='mouse')return e
  // Latch at pointerdown. Option can be released mid-drag without
  // turning a lift into a move or dropping a captured piece.
  if(e.type==='pointerdown'){
   this.reset()
   if(!this.secondary(e)||e.button!==0)return e
   this.pointer=e.pointerId
   this.button=e.shiftKey?1:2
  }
  if(this.pointer!==e.pointerId)return e
  const mapped=this.button,bit=mapped===1?4:2
  const buttons=(e.buttons&~1)|(e.buttons&1?bit:0)
  if(!(e.buttons&1)||e.type==='pointerup')this.reset()
  const {type,clientX,clientY,pointerType,pointerId,ctrlKey,metaKey}=e
  return {type,clientX,clientY,pointerType,pointerId,ctrlKey,metaKey,buttons,
   shiftKey:false,altKey:false,button:e.button===0&&type!=='pointermove'?mapped:e.button}
 }
}
