// Replay physical PC keys and DirectInput samples through the browser
// input mapping. The same sequence drives pose tests and image checks.
import assert from 'node:assert/strict'
import {origin,unit as scale} from '../src/data.js'
import {keyBinding} from '../src/input.js'
import {event} from './scan-codes.mjs'

export const rides=[2340,1088,1090,3630,869]
export function ride(play,label){
 const unit=play.units.find(a=>a.runtime?.driver.node.id===label)
 assert(unit?.movable)

 // The fixture starts with the default saved free viewpoint from
 // SCL 1024. Preserve that frame in the test view for the release.
 const eye=play.view.camera.position
 play.view.snapshot=()=>play.view.camera.clone()
 const restore=play.view.restore
 play.view.restore=cam=>cam.isCamera?play.view.camera.copy(cam):restore(cam)
 play.choose(unit)
 const rig=play.rig
 const free=rig.script.locals[6]
 play.standardState.position.set(...Array.from(free,(v,k)=>(v+50-origin[k])*(k===2?-1:1)/scale))

 play.standardState.rotation.set(-rig.script.locals[18][0]*Math.PI/180,0,0,'YXZ')
 let held=[],pad
 const sample=play.input.sample.bind(play.input)
 play.input.sample=()=>sample(pad)

 function drive([keys,[x,y,buttons],user,type]){
  play.mode=[2,1,3][type]
  if(play.controlled!==user){
   if(user)play.takeControl()
   else play.auto()
  }
  pad={axes:[x,y].map(v=>v/32767.5-1),buttons:[{pressed:!!buttons}]}
  for(const k of held)if(!keys.includes(k))play.input.up(event(k))
  for(const k of keys)if(!held.includes(k))play.key(keyBinding(event(k),true))
  held=keys
  play.step()
 }
 return {drive,rig,eye,unit}
}
