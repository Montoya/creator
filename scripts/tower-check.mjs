// Replay the Windows scene walker. The camera list samples the mount
// before the tower's turn script, so the thumbnail sees the previous yaw.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,world} from '../src/data.js'
import {mount,aim} from '../src/viewpoint.js'
import {makeApp} from './test-play.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const frames=JSON.parse(readFileSync('analysis/cad/tower-camera.json'))
const {app,play}=makeApp(world('world/world_005'),true)
const actor=play.units[0],suite=play.suite
assert.equal(actor.eye.range.node.id,2700)
assert.equal(frames.length,272)
const word=v=>Math.round(v*65536/360)<<16>>16
const home=()=>aim(app.view.camera,[2006019,4226,2004956],[4551*360/65536,0,0])
home()
app.view.restore=home
let paired=0,mounted=0
for(const [tick,[active,attached,type,lens,preview,expected,standard]]of frames.entries()){
 // The VB forms show the list after two frame yields. The test opens
 // the corresponding screen at the tick where the list is ready.
 if(tick===16||tick===220){
  play.free()
  play.rememberStandard()
  suite.open()
 }
 if(tick===35)play.selectView(1)
 if(tick===245)play.selectView(0)
 if(tick===97||tick===154||tick===196)play.mode=[2,1,3][type]
 if(tick)play.step()
 const {absolute,pivot,angles}=mount(actor)
 assert.deepEqual([absolute,pivot,angles],lens,'Mount at tick '+tick)
 if(active===2){
  const free=suite.frames[2]
  assert.deepEqual([...free.offset,...free.rotation.map(word)],standard,'Standard preview at tick '+tick)
  const f=suite.frames[3]
  assert.equal(f.actor,actor)
  assert.deepEqual([...f.offset,...f.rotation.map(word)],preview,'Monitor at tick '+tick)
  paired++
 }
 if(attached>0){
  assert.equal(play.subject,actor)
  const r=play.rig
  assert.deepEqual([...r.pos,...r.offs,...r.rot.map(word),word(r.yaw[0]),r.type],expected,'Camera at tick '+tick)
  mounted++
 }else assert.equal(!!play.rig,false,'Free view at tick '+tick)
}
console.log(frames.length,'tower lens positions,',paired,'live previews and',mounted,'attached camera updates matched SS3D')
