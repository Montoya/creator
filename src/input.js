import {lib} from './data.js'
import {Script} from './scl.js'

// Physical PC scan codes used by the viewer. Extended keys occupy a
// second bank on this disc. Handle the separate numeric pad as well.
const scans={
 escape:1,tab:15,y:21,enter:28,j:36,z:44,' ':57,
 f2:60,f3:61,f4:62,f5:63,f6:64,f7:65,f8:66,
 numpadenter:60,numpad8:72,numpad4:75,numpad6:77,numpad2:80,
 keyy:21,keyj:36,keyz:44,space:57,
 home:103,arrowup:104,pageup:105,arrowleft:107,arrowright:109,
 arrowdown:112,pagedown:113,insert:114,delete:115
}
export function keyBinding(event,playing=false){
 const key=event.key.toLowerCase()
 const ctrl=event.ctrlKey||event.metaKey
 // VIS.DEV 10006267 adds 32 for extended keys, including pad Enter
 // (28 + 32, the same as F2). Unbound pad keys have no fallback to
 // the extended navigation block when Num Lock is off.
 // The viewer takes the scan byte directly from the Windows message.
 // On QWERTZ, for example, the Y and Z positions exchange letters.
 // Keep Command shortcuts local to the Mac's active keyboard layout.
 const code=event.code?.toLowerCase()
 let scan=scans[code]
 if(!scan&&!code?.startsWith('numpad')&&!/^key[a-z]$/.test(code))scan=scans[key]
 if(event.metaKey&&(key==='z'||key==='y'))scan=scans[key]
 if(!scan&&key==='backspace')scan=scans.delete
 if(!scan||event.altKey)return
 // 47F0F6 uses a separate bank for each modifier. Ctrl wins over
 // Shift. Only Command+Shift+Z gets a Mac-specific Redo alias.
 if(event.metaKey&&event.shiftKey&&key==='z')scan=scans.y
 const bank=ctrl?512:event.shiftKey?256:0
 const command=lib.scl.keys[scan|bank]
 if(!command)return
 const markers={1:+playing}
 const drive={}
 if(command&0x8000){
  const program=new Script('key'+(command&255),{markers,objects:{978:drive}})
  program.run()
 }else if(command&0x4000)markers[(command>>8)&63]=command&255
 return {id:event.code||key,meta:!!event.metaKey,scan,command,markers,joystick:drive.Joystick}
}

// On macOS, releasing a key while Command is held can leave only
// the Command keyup. Retire its aliases there as well. Preserve the
// PC latch behaviour of Ctrl and the independent non-Command keys.
function releaseKey(held,event){
 let released=held.delete(event.code||event.key.toLowerCase())
 if(event.key==='Meta'&&!event.metaKey){
  for(const [id,key]of held)if(key?.meta){
   held.delete(id)
   released=true
  }
 }
 return released
}

// VIS.DEV writes the modifier bits into each scan's own byte. A
// modifier alone leaves the other keys latched. A system repeat of a
// held key can select a new command, even an unbound modifier bank.
// Repeats of an unchanged command use the game's clock exclusively.
export class KeyState{
 held=new Map()
 down(event,playing=false){
  const id=event.code||event.key.toLowerCase()
  const binding=keyBinding(event,playing)
  const prior=this.held.get(id)
  const repeat=event.repeat&&(!this.held.has(id)||prior?.command===binding?.command)
  if(!repeat)this.held.set(id,binding)
  return {binding,repeat,prior:repeat?undefined:prior}
 }
 up(event){releaseKey(this.held,event)}
 clear(){this.held.clear()}
}

// Each frame 47F097 visits the physical keys in scan order. Writes
// for the same marker replace each other at 40f000 / 47f5bf. Track
// movement (11) and repeated edit commands (0) independently. After
// key-up the next frame can see an earlier key that's still held.
export class ScanKeys{
 held=new Map()
 get active(){
  let current
  for(const binding of this.held.values())if(!current||binding.scan>current.scan)current=binding
  return current
 }
 clear(){this.held.clear()}
 down(binding){this.held.set(binding.id,binding)}
 up(event){return releaseKey(this.held,event)}
}

function firstPad(){
 try{
  const pads=globalThis.navigator?.getGamepads?.()
  if(pads)for(const pad of pads)if(pad?.connected)return pad
 }catch{
  // The embedding page may disable the browser Gamepad API.
 }
}
export class DriverInput{
 constructor(readings=[0,0,0]){
  this.held=new Map()
  this.taps=new Map()
  this.joystick=false
  // SCL 978 has one nJoy array for the entire viewer. LEGOCAD's
  // Joystick (10002850) leaves it untouched if joyGetPosEx fails.
  // In particular, zero on a fresh start is full deflection.
  this.nJoy=readings
 }
 clear(){
  this.held.clear()
  this.taps.clear()
 }
 down(binding){
  const {id,markers,joystick}=binding
  if(joystick==null&&markers[9]==null&&!markers[14]&&!markers[15])return
  this.held.set(id,binding)
  // Keep quick presses that started and ended between render frames.
  this.taps.set(id,binding)
 }
 up(event){
  releaseKey(this.held,event)
 }
 readPad(pad=firstPad()){
  // LEGOCAD 1000290D indexes the table with WinMM's dwButtonNumber
  // (the lowest pressed button, one-based), independently of dwButtons.
  const number=pad?pad.buttons.findIndex(b=>b.pressed)+1:0
  const buttons=pad?(lib.joystickButtons[number]||0):this.nJoy[2]
  return {connected:!!pad,padX:pad?.axes[0]||0,padY:pad?.axes[1]||0,buttons}
 }
 sample(pad){
  let thrust=0,steer=0,stop
  for(const [id,key] of this.held)this.taps.set(id,key)
  // 47F097 visits physical keys in ascending scan-code order. When
  // opposites are down the later CFG program overwrites the earlier one.
  const actions=Array.from(this.taps.values())
  if(actions.length>1)actions.sort((a,b)=>a.scan-b.scan)
  for(const {markers:key,joystick}of actions){
   if(joystick!=null)this.joystick=!!joystick
   if(key[9]!=null)stop=!!key[9]
   if(key[14])thrust=key[14]
   if(key[15])steer=key[15]
  }
  this.taps.clear()
  // J acts immediately. Only the running Update Speed procedure
  // can switch back to joystick control in response to a button.
  return {steer:Math.sign(steer),thrust:Math.sign(thrust),pad:this.joystick,...this.readPad(pad),stop}
 }
}
// Only the CFG keys that fire this frame overwrite their marker.
// SCL 888 shares one waitf continuation between throttle, steering,
// and the return to centre. Pending commands survive the delay.
export function queueCursor(script,input){
 const {markers}=script
 if(input.thrust)markers[14]=Math.sign(input.thrust)
 if(input.steer)markers[15]=Math.sign(input.steer)
 // Marker 9 is latched. Update Speed (978, byte 499) releases it
 // when it later sees throttle outside the joystick dead zone.
 if(input.stop!=null)markers[9]=+!!input.stop
}
export function driveCursor(script,input,time){
 queueCursor(script,input)
 script.run(time)
}

export const axisValue=n=>Math.round((n+1)*32767.5)
