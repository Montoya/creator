// Keep one Play session alive between picture samples. The renderer
// should see every script change, including object adoption and flashes.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {Group} from 'three'
import assert from 'node:assert/strict'
import {cameraWords} from '../src/numeric.js'
import {ride,rides} from './replay-ride.mjs'
import {lib,world} from '../src/data.js'
import {scriptRandom} from '../src/random.js'
import {compareTree} from './scene-order.mjs'
import {makeApp,isolatedFragments} from './test-play.mjs'

const read=(prefix,key)=>JSON.parse(gunzipSync(readFileSync('analysis/cad/'+prefix+'live-'+key.split('/').pop()+'.json.gz')))
export function liveFrames(){
 if(process.env.RIDES){
  const ids=process.env.RIDES==='1'?rides:process.env.RIDES.split(',').map(Number)
  return ids.flatMap(id=>JSON.parse(gunzipSync(readFileSync('analysis/cad/driver-ride-'+id+'.json.gz'))))
 }
 const keys=process.env.WORLD?[process.env.WORLD]:['start',...lib.categories.world]
 return keys.flatMap(key=>read('driver-',key))
}

const initial=JSON.parse(readFileSync('analysis/cad/play-reference.json'))
let state
export function drawWorld(projector,key,camera,angles,tick){
 const label=Array.isArray(tick)?tick[0]:null
 if(label)tick=tick[1]
 if(!state||state.key!==key||state.label!==label||state.tick>tick){
  state?.play.stop()
  scriptRandom.seed(128)
  const {play}=makeApp(world(key),true)
  const ids=compareTree(play.scene,initial[key].tree)
  isolatedFragments(play.explosives)
  play.view.studs={group:{visible:false}}
  play.view.pinGroup=new Group()
  const frames=label?read('','ride-'+label)[4]:read('',key)[2]
  state={play,key,label,tick:0,frames,ids,drive:label?ride(play,label).drive:null}
 }
 const {frames,play,ids}=state
 while(state.tick<tick){
  if(label){
   state.drive(frames[state.tick++][0])
   continue
  }
  const [clicks]=frames[++state.tick]
  for(const {runtime}of play.units)if(runtime)runtime.clicked=clicks.includes(runtime.driver.node.id)
  play.step()
 }
 const {view}=play
 if(label){
  assert.deepEqual(cameraWords(view.camera),angles,'console rotation for '+label+' tick '+tick)
  assert(view.camera.position.distanceTo(camera.position)<0.00001,'console position for '+label+' tick '+tick)
 }
 for(const mesh of view.objects.children)delete mesh.userData.detail
 // The isolated GRMIX replay uses its daytime palette and no stud pool.
 projector.scene({...view,uniforms:{paletteIndex:{value:0}}},camera,0,angles)
 return ids
}
