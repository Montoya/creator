import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world,origin,unit} from '../src/data.js'
import {makeApp} from './test-play.mjs'
import {scriptRandom} from '../src/random.js'
import {Vehicle,roadData} from '../src/vehicle.js'
import {Viewpoint,mount} from '../src/viewpoint.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const runs=JSON.parse(readFileSync('analysis/cad/ride-camera.json'))
assert.equal(runs.length,5)
const word=x=>Math.round(x*65536/360)<<16>>16
let frames=0,resamples=0
for(const [key,driver,samples] of runs){
 if(process.argv.length>2&&!process.argv.slice(2).includes(String(driver)))continue
 assert.equal(samples.length,201)
 const {play}=makeApp(world(key))
 const actor=play.units.find(u=>u.runtime?.driver.node.id===driver)
 assert(actor,'Driver '+driver)
 actor.origin=actor.runtime.initialCorner.map((n,i)=>(n-origin[i])/unit+actor.size[i]*.5)
 scriptRandom.seed(128)
 actor.eye.lenses.clear()
 const a=actor.runtime=new Vehicle(play,actor,roadData(play.app.ed.model,play.view))
 a.scripts[888].run=()=>{}
 play.subject=actor
 const rig=play.rig=new Viewpoint(play)
 const camera=()=>[...rig.pos,...rig.offs,...rig.rot.map(word),word(rig.yaw[0]),rig.type]
 for(const [type,[time,user,clicked,drive,steer,brake,pitch],before,pose,target,after] of samples){
  const check=(label,got,expected)=>assert.deepEqual(JSON.parse(JSON.stringify(got)),expected,driver+' at '+time+' ms '+label)
  play.mode=[2,1,3][type]
  play.controlled=!!user
  play.t=time/1000
  rig.resample=false
  rig.update(actor,play.mode)
  check('before',camera(),before)
  if(time){
   a.clicked=clicked
   Object.assign(a.counters,{10:drive,11:steer,12:pitch})
   a.markers[9]=+brake
   a.update(play.t,.04,user?{stop:brake}:null)
  }
  check('pose',[...a.root.pos,...a.root.rot.map(word)],pose)
  const {absolute,pivot,angles}=mount(actor)
  check('target',[absolute,pivot,angles],target)
  if(rig.resample)rig.update(actor,play.mode)
  check('after',camera(),after)
  frames++
  if(before.some((n,i)=>after[i]!==n))resamples++
 }
}
console.log(frames,'moving camera ticks,',resamples,'with a changed camera after motion')
