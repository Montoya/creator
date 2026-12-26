import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,spec} from '../src/data.js'
import {Script,field} from '../src/scl.js'
import {asNumbers} from '../src/action.js'
import {keyBinding,KeyState,DriverInput,driveCursor,ScanKeys} from '../src/input.js'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const ref=JSON.parse(readFileSync('analysis/cad/scl-reference.json'))
import {event} from './scan-codes.mjs'

for(const [mode,scan,expected,joystick]of ref.bindings){
 const key=keyBinding(event(scan),!!mode)
 assert.deepEqual(expected.map((_,i)=>key.markers[i]||0),expected,`scan ${scan} mode ${mode}`)
 assert.equal(key.joystick??7,joystick)
}
const [modified,changes]=JSON.parse(readFileSync('analysis/cad/keyboard.json'))
function stroke(scan,m,repeat=false){
 return {...event(scan),shiftKey:!!(m&1),ctrlKey:!!(m&2),altKey:!!(m&4),repeat}
}
function expectScan(result,mode,[markers,pad],where){
 const actual=result?.markers??{1:mode}
 assert.deepEqual(markers.map((_,i)=>actual[i]||0),markers,where)
 assert.equal(result?.joystick??7,pad,where)
}
for(const mode of [0,1]){
 for(const [scan,mods,bits,...expected]of modified){
  const e=stroke(scan,mods)
  expectScan(keyBinding(e,!!mode),mode,expected[mode],JSON.stringify({scan,mods,bits,mode}))
 }
 for(const [scan,mods,change,frames]of changes){
  const keys=new KeyState()
  const initial=stroke(scan,mods)
  keys.down(initial,!!mode)
  for(const [i,[bits,...expected]]of frames.entries()){
   if(i===1)keys.down({...stroke(1,change),code:'ControlLeft',key:'Control'},!!mode)
   if(i===2)keys.down(stroke(scan,change,true),!!mode)
   // Frame 3 releases a previously unsampled key. The scanner
   // delivers the latch once for this short press before clearing it.
   expectScan(keys.held.get(initial.code),mode,expected[mode],JSON.stringify({scan,mods,change,bits,mode,i}))
  }
  keys.up(initial)
  assert(!keys.held.has(initial.code))
 }
}
// Change the character delivered to the page without changing the
// physical scan that VIS.DEV passes to the viewer. Compare the resulting
// markers in both modes with the same Windows traces.
const differentLayout={21:['KeyY','z'],44:['KeyZ','y'],36:['KeyJ','о'],57:['Space','Spacebar'],60:['NumpadEnter','Enter']}
let layoutCases=0
for(const [scan,mods,,...expected]of modified){
 if(!differentLayout[scan])continue
 const [code,key]=differentLayout[scan]
 for(const mode of [0,1]){
  const result=keyBinding({...stroke(scan,mods),key,code},!!mode)
  expectScan(result,mode,expected[mode],JSON.stringify({code,key,mods,mode}))
  layoutCases++
 }
}
assert.equal(layoutCases,80)
assert.equal(keyBinding({code:'KeyW',key:'z',ctrlKey:true}),undefined)
assert.equal(keyBinding({code:'KeyW',key:'z',metaKey:true}).markers[0],21)
assert.equal(keyBinding({code:'KeyY',key:'Z',metaKey:true,shiftKey:true}).markers[0],22)
assert.equal(keyBinding({code:'KeyZ',key:'y',metaKey:true}).markers[0],22)
assert.equal(keyBinding({code:'NumpadDecimal',key:'Delete'}),undefined)
console.log(layoutCases,'physical-key combinations and Mac shortcuts passed')
console.log(modified.length*2,'modifier combinations and',changes.length*8,'key states matched VIS.DEV and SS3D')
for(const [commands,expected]of ref.directions){
 const keys=new ScanKeys()
 const actual=commands.map(scan=>{
  if(scan>0)keys.down(keyBinding(event(scan)))
  else keys.up(event(-scan))
  return keys.active?.markers[11]||0
 })
 assert.deepEqual(actual,expected,'movement scans '+commands)
}
console.log(ref.directions.length,'overlapping key sequences passed')
function compare(script,time,pc,expected){
 assert.deepEqual([10,11,12].map(n=>script.counters[n]||0),expected,`controller at ${time} ms`)
 assert.equal(!!script.pc,!!pc)
}
for(const seq of ref.cursor){
 const script=new Script('cursor',{markers:{1:1}})
 for(const [time,x,y,pc,...expected] of seq){
  script.markers[14]=x
  script.markers[15]=y
  script.run(time)
  compare(script,time,pc,expected)
 }
}
{
 const script=new Script('cursor',{markers:{1:1}})
 const driver=new DriverInput()
 let held=[]
 for(const [time,keys,pc,drive,steer,pitch,x,y,brake]of ref.keys){
  for(const scan of held)if(!keys.includes(scan))driver.up(event(scan))
  // Reverse insertion tests the engine's scan order independently
  // of the order in which the DOM delivered individual key presses.
  for(const scan of keys.slice().reverse())if(!held.includes(scan))driver.down(keyBinding(event(scan),true))
  held=keys
  driveCursor(script,driver.sample(null),time)
  compare(script,time,pc,[drive,steer,pitch])
  assert.deepEqual([14,15,9].map(n=>script.markers[n]||0),[x,y,brake])
 }
}
console.log(ref.bindings.length,'CFG key commands,',ref.cursor.flat().length,'cursor frames and',ref.keys.length,'keyboard frames matched SS3D')

for(const [i,[[control,driver,speed,reverse,stopped,y,angles,pad,axes,thrust,steer,pitch,brake,data],target]]of ref.speed.entries()){
 const node=spec('minifig/minifig_0').controller
 const props=asNumbers(node.props)
 Object.assign(props,{'VB DIALOGUE':node.kind,TYPE:driver,SPEED:speed,CONTROLLER:control?'USER':'AUTOMATIC',REVERSE:reverse,STOPPED:stopped,'HIT BRAKES':0})
 const host={
  counters:{10:thrust,11:steer,12:pitch},markers:{9:brake},
  objects:{1:props,978:{Joystick:+pad}},
  xrot:()=>field(angles.map(v=>v*360/65536),0,98),
  zrot:()=>field(angles.map(v=>v*360/65536),2,98),
  ypos:()=>field([y],0,99),
  Joystick:(x,y,z,btn)=>{x.write(axes[0]);y.write(axes[1]);btn.write(axes[2])}
 }
 const vm=new Script('speed',host)
 for(const [k,v] of Object.entries(data))vm.refs[k].write(v)
 vm.run()
 const out=[...[10,11,12].map(i=>host.counters[i]),host.markers[9],vm.locals[4],props.SPEED,props.REVERSE,props['HIT BRAKES']]
 assert.deepEqual(out,target,`speed controller case ${i}`)
}
console.log(ref.speed.length,'acceleration, steering, brake and flight controller states matched SS3D')

import {Navigation} from '../src/camera.js'
import {lib,origin,unit,sub,scale} from '../src/data.js'
const rad=Math.PI/32768
const local=p=>scale(sub(p,origin),1/unit)
const angle=r=>Math.round(r*65536/360)<<16>>16
import {View,cameraWords} from '../src/view.js'
import {PerspectiveCamera} from 'three'
const lens=new PerspectiveCamera()
let count=0,view,moving=0,wide=0
for(const [[action,held,focus,distance,phi,theta,[obj,...point],box,drift=[]],frames] of ref.navigation){
 if(focus)view={focus:local(focus),pitch:phi*rad,azimuth:-theta*rad,range:distance/unit}
 const hit={brick:obj?{key:lib.categories.bricks[0]}:null,point:local(point),box:{min:local(box.slice(0,3)),size:scale(box.slice(3),1/unit)}}
 if(drift.length){
  const tracking=new Navigation(view,0)
  for(const [pos,tilt,head,expected]of drift){
   Object.assign(view,tracking.track(40*++moving,pos,[tilt*360/65536,head*360/65536]))
   const l=tracking.vm.locals
   assert.deepEqual([...l.slice(3,6),l[12]],expected,'tracking '+moving)
  }
 }
 const nav=new Navigation(view,action,hit)
 for(const [i,[time,pc,...expected]] of frames.entries()){
  nav.held=i<held
  nav.dial=null
  const state=nav.step(time-frames[0][0])
  Object.assign(view,state)
  const projected=Object.assign(Object.create(View.prototype),state,{focus:state.focus.slice(),camera:lens,invalidate(){}})
  projected.update(true)
  const {x,y,z}=lens.position
  const [pitch,yaw]=cameraWords(lens)
  const absolute=[x,y,-z].map((f,j)=>Math.round(f*unit)+origin[j]-lib.view.size[j]/2)
  assert.deepEqual([...absolute,pitch,(-yaw<<16>>16)],expected.slice(0,5),'Three camera for '+action+' at '+time)
  assert.equal(projected.range,state.range)
  if(state.range>560)wide++
  const target=expected.pop().find(([id])=>id===6)?.[1]??null
  expected.push(target)
  const l=nav.vm.locals
  const actual=[...nav.pos,...nav.rot.map(angle),...l.slice(3,6),l[12],nav.dial]
  assert.deepEqual(actual,expected,`camera state for action ${action} at ${time}`)
  assert.equal(state.done,!pc,`camera action ${action} at ${time}`)
  count++
 }
}
console.log(wide,'long-distance Three views over 560 units')
console.log(moving,'free movement frames and',count,'camera frames for',ref.navigation.length,'zoom, pan, orbit, Home and Target commands matched SS3D')

function overlapCheck(){
 const cases=JSON.parse(readFileSync('analysis/cad/camera-overlap.json'))
 let total=0,signals=0
 for(const [[first,held,change,second,length,focus,range,pitch,yaw,point],frames] of cases){
  const view={focus:local(focus),pitch:pitch*rad,azimuth:-yaw*rad,range:range/unit}
  const nav=new Navigation(view,first,{point:local(point)})
  for(const [i,[pc,marker,x,y,z,a,b,fx,fy,fz,dist,events]] of frames.entries()){
   const label='button '+first+' then '+second+' at '+change+' held '+length+' step '+i
   if(i===change)assert(nav.command(second,length>0),label)
   nav.held=i<change?i<held:i<change+length
   nav.dial=null
   const state=nav.step(i*40),l=nav.vm.locals
   const observed=[nav.vm.offset,nav.vm.markers[6],...nav.pos,...nav.rot.map(angle),...l.slice(3,6),l[12]]
   assert.deepEqual(observed,[pc,marker,x,y,z,a,b,fx,fy,fz,dist],label)
   assert.deepEqual(nav.dial==null?[]:[[6,nav.dial]],events,label+' dial')
   assert.equal(state.done,!pc,label+' return')
   total++
   signals+=events.length
  }
 }
 console.log(cases.length,'overlapping camera inputs,',total,'updates and',signals,'events matched SS3D')
}
overlapCheck()

function hoverCheck(){
 const cases=JSON.parse(readFileSync('analysis/cad/camera-hover.json'))
 let count=0,points=0
 for(const [[code,held,focus,range,pitch,yaw,visits],samples,frames] of cases){
  const view=Object.assign(Object.create(View.prototype),{
   focus:local(focus),pitch:pitch*rad,azimuth:-yaw*rad,range:range/unit,
   aimAt:([obj,...p])=>({point:local(p),brick:obj&&{key:lib.categories.bricks[0]}})
  })
  for(const [i,[mouse,hit]]of visits.entries()){
   // The recorded flag is the one 936 saw. The next recorded
   // flag identifies which pass used the first outside point.
   if(i===0)view.targetInside=!!mouse
   if(mouse||!visits[i+1]?.[0])view.previewTarget(hit,null,!!visits[i+1]?.[0])
   else view.targetInside=true
   const current=view.targetPoint?.map((v,j)=>Math.round(v*unit)+origin[j])||focus
   assert.deepEqual([...current,range,...focus],samples[i],'preview '+i)
   points++
  }
  const nav=new Navigation(view,code)
  for(const [i,expected]of frames.entries()){
   nav.held=i<held
   nav.dial=null
   const state=nav.step(i*40),l=nav.vm.locals
   const actual=[nav.vm.offset,nav.vm.markers[6],...nav.pos,...nav.rot.map(angle),
    ...l.slice(3,6),l[12],nav.dial==null?[]:[[6,nav.dial]]]
   assert.deepEqual(actual,expected,'after Target, code '+code+', step '+i)
   assert.equal(state.done,!expected[0])
   count++
  }
 }
 console.log(cases.length,'Target sequences,',points,'previews and',count,'camera steps matched SS3D')
}
hoverCheck()

import {adjustHorizon} from '../src/camera.js'
import {ProportionalCamera} from '../src/proportional.js'
import {screenScale} from '../src/projection.js'
const position=(pitch,azimuth,range)=>{
 const c=Math.cos(pitch)
 return scale([Math.sin(azimuth)*c,Math.sin(pitch),-Math.cos(azimuth)*c],range)
}
for(const [[height,eye,phi,theta,target],expected]of ref.tilt){
 const pitch=phi*rad,azimuth=theta*rad,range=20
 const view={focus:sub(local(eye),position(pitch,azimuth,range)),pitch,azimuth,range,screen:screenScale(Math.round(height*4/3),height),restore(state){Object.assign(this,state)}}
 adjustHorizon(view,local(target))
 const y=position(view.pitch,azimuth,range)[1]+view.focus[1]
 const actual=[Math.round(y*unit)-eye[1],Math.round(view.pitch/rad)]
 assert.deepEqual(actual,expected,`tilt at height ${height} and pitch ${phi}`)
}
for(const [[prev,rot,incoming,turns,enabled,collision],expected]of ref.free){
 const [x,y,z]=local(prev.map(n=>n+50))
 const view={pitch:rot[0]*rad,azimuth:-rot[1]*rad,camera:{position:{x,y,z:-z}},obstructed:()=>!!collision}
 const controller=new ProportionalCamera(view)
 controller.script.objects[1024].COLLIDING=enabled
 controller.pos.splice(0,3,...incoming)
 controller.angle.splice(0,2,...turns.map(n=>n*360/65536))
 controller.script.run()
 const actual=[...controller.pos,...controller.angle.slice(0,2).map(angle)]
 assert.deepEqual(actual,expected,`free camera at ${prev}`)
}
console.log(ref.tilt.length,'horizon adjustments and',ref.free.length,'free camera steps matched SS3D')
