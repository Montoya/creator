import assert from 'node:assert/strict'
import {unit,origin} from '../src/data.js'
import {keyBinding} from '../src/input.js'
import {event} from './scan-codes.mjs'
import {scriptRandom} from '../src/random.js'
import {Vehicle,roadData} from '../src/vehicle.js'

// The native scene trace runs a single actor. Start that actor with
// the same random history, independent of other world scripts.
export function replayDrive(play,trace,last,start){
 const [driver,parts,samples]=trace
 const actor=play.units.find(u=>u.runtime?.driver.node.id===driver)
 actor.origin=actor.runtime.initialCorner.map((n,i)=>(n-origin[i])/unit+actor.size[i]*.5)
 scriptRandom.seed(128)
 // Initialize the exact pre-tick corner so rollback has the same
 // starting coordinates on a route that begins inside an obstacle.
 class Trial extends Vehicle{
  update(t,...args){
   if(!t&&start){
    this.root.pos[0]+=start[0]
    this.root.pos[2]+=start[1]
   }
   super.update(t,...args)
  }
 }
 const a=actor.runtime=new Trial(play,actor,roadData(play.app.ed.model,play.view))
 const sounds=[],contacts=[]
 const sound=a.program.host.sound
 a.figure.host.sound=a.program.host.sound=(id,pitch,volume,channel)=>{
  sounds.push([id,pitch,volume])
  return sound(id,pitch,volume,channel)
 }
 const moving=play.space.moving.bind(play.space)
 play.space.moving=(...args)=>{
  const hit=moving(...args)
  contacts.push(hit===-1?-1:hit?.node.id??0)
  return hit
 }
 const byId=new Map([...a.bodies.values()].filter(b=>b.node).map(b=>[b.node.id,b]))
 const driverInput=play.input
 let held=[]
 if(!samples[0][3])a.scripts[888].run=()=>{}
 const word=x=>Math.round(x*65536/360)<<16>>16
 for(const [[time,user,clicked,drive,steer,brake,pitch],target,hits,input]of samples.slice(0,last+1)){
  sounds.length=contacts.length=0
  if(time){
   a.clicked=clicked
   if(input){
    const [keys,[padX,padY,buttons],...expected]=input
    for(const key of held)if(!keys.includes(key))driverInput.up(event(key))
    for(const key of keys)if(!held.includes(key))driverInput.down(keyBinding(event(key),true))
    held=keys
    const action=driverInput.sample({axes:[padX,padY].map(v=>v/32767.5-1),buttons:[{pressed:!!buttons}]})
    a.update(time/1000,.04,action)
    const status=[...[10,11,12].map(i=>a.counters[i]||0),a.markers[9]||0,a.objects[978].Joystick]
    assert.deepEqual(status,expected,'Control at '+time+' ms')
   }else{
   Object.assign(a.counters,{10:drive,11:steer,12:pitch})
   a.markers[9]=+brake
   a.update(time/1000,.04,user?{stop:brake}:null)
   }
  }
  const current=[...a.root.pos,...a.root.rot.map(word),...['SPEED','TOP SPEED','REVERSE','HIT BRAKES','STOPPED','PHASE'].map(k=>a.props[k]),...parts.flatMap(id=>{
   const b=byId.get(id)
   return [...b.rot.map(word),...b.pos]
  }),+!!a.program.pc,sounds]
  const label='Drive after '+time+' ms'
  if(hits)assert.deepEqual(contacts,hits.map(x=>x[1]),label+' contacts')
  assert.deepEqual(JSON.parse(JSON.stringify(current)),target.map(v=>v===0?0:v),label)
 }
}
