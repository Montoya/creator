import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world} from '../src/data.js'
import {scriptRandom} from '../src/random.js'
import {recordedClock} from './desktop-clock-input.mjs'
import {makeApp,isolatedFragments} from './test-play.mjs'
import {CollisionSpace} from '../src/play-collision.js'
import {Action} from '../src/action.js'
import {Mechanism} from '../src/mechanism.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const word=x=>Math.round(x*65536/360)<<16>>16
const fields=['SPEED','TOP SPEED','REVERSE','HIT BRAKES','STOPPED','PHASE']
let hits=[]
const moving=CollisionSpace.prototype.moving
CollisionSpace.prototype.moving=function(...args){
 const h=moving.apply(this,args)
 hits.push(h===-1?-1:h?.node.id??0)
 return h
}
for(const type of [Action,Mechanism]){
 const old=type.prototype.collision
 type.prototype.collision=function(...args){
  const hit=old.apply(this,args)
  hits.push(hit)
  return hit
 }
}

let ticks=0,positions=0,contacts=0,shards=0,reads=0
const drives=process.argv.length>2?process.argv.slice(2):['clocksites','clockcars','clockwide','clockstreet']
for(const id of drives){
 const data=JSON.parse(readFileSync('scripts/desktop-times/'+id+'.json'))
 const [actors,samples]=JSON.parse(readFileSync('analysis/cad/'+id+'-drive.json'))
 assert.equal(samples.length,data.frames.length)
 const clock=recordedClock(data)
 const {play}=makeApp(world('start'),false,null,data.frames[0][3])
 clock.bind(play)
 // This reference runs the isolated physics callback on purpose.
 // The complete desktop tests use the original audio and CAD stream.
 isolatedFragments(play.explosives)
 play.view.camera.position.set(75.2375,52.82728271758743,-61.94902662041876)
 const group=actors.map(id=>play.units.find(a=>a.runtime?.driver.node.id===id).runtime)
 for(const [i,[states,collisions,debris,index]]of samples.entries()){
  if(i)play.step()
  const label=id+' tick '+i
  assert.equal(scriptRandom.index,index,label+' random index')
  assert.deepEqual(hits.splice(0),collisions.map(pair=>pair[1]),label+' contacts')
  contacts+=collisions.length
  for(const [j,r]of group.entries()){
   const pivot=r.actor.movable?r.root.pivot:r.driver.pivot
   const flight=r.root.pose?.debris?.frame.child
   const center=flight?flight.pos.map((v,k)=>v+flight.pivot[k]):r.root.pos.map((v,k)=>v+pivot[k])
   const row=[...center,...(flight?(flight.rot||[0,0,0]):r.root.rot.map(word)),
    ...fields.map((k,n)=>states[j][6+n]==null?null:r.props[k])]
   assert.deepEqual(row,states[j],label+' driver '+actors[j])
   positions++
  }
  const pieces=play.explosives.fragments.active.map(f=>[f.frame.child.node.id,f.start-2000,f.velocity,f.pos,f.size,f.current,f.spin])
  assert.deepEqual(pieces,debris,label+' fragments')
  shards+=pieces.length
  ticks++
 }
 const result=clock.finish()
 assert.deepEqual(result.errors,[])
 reads+=result.readings
 play.stop()
}
console.log(drives.length,'drives,',ticks,'ticks,',reads,'script clock reads,',positions,'actor states,',contacts,'contacts,',shards,'fragment states')
