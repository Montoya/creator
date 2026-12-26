import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,lib,world,make,expand} from '../src/data.js'
import {buildOrder} from '../src/schedule.js'
import {makeApp} from './test-play.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const saved=JSON.parse(readFileSync('analysis/cad/schedule.json'))
assert.deepEqual(Object.keys(saved),['start',...lib.categories.world,...lib.categories.myworlds])
let assets=0,dispatches=0,controls=0,actors=0
function check(items,key){
 const {play}=makeApp(items)
 const order=play.schedule
 if(saved[key]){
  const [build,sequence]=saved[key]
  assert.deepEqual(buildOrder(items,play.view),build,key+' Build scripts')
  assert.deepEqual(order.map(e=>e.id),sequence,key+' Play scripts')
  dispatches+=build.length+sequence.length
 }
 for(const pose of play.poses.values()){
  for(const c of pose.controls)if(c.runtime){
   assert.equal(order.filter(e=>e.control===c&&e.pose===pose).length,1,key+' '+c.action)
   controls++
  }
 }
 for(const actor of play.units)if(actor.runtime){
  assert.equal(order.filter(e=>e.actor===actor).length,1,key+' '+actor.type)
  actors++
 }
 play.step()
 play.stop()
}
for(const key of ['start',...Object.values(lib.categories).flat()]){
 if(!lib.roots.has(key))continue
 check(saved[key]?world(key):expand(make(key,[75,0,100])),key)
 assets++
}
assert.equal(assets,534)
assert.equal(controls,503)
for(const key of ['transport/18031810_motorbike','action/001_aerial','action/010_mug','action/500_010103_conelamp','action/100_miniradar','action/900_catapult','action/040_ladder']){
 const copies=[30,75,120].flatMap(x=>expand(make(key,[x,0,100])))
 check(copies,'copies of '+key)
}
console.log(dispatches,'SS3D scheduler calls in',Object.keys(saved).length,'scenes,',controls,'controls and',actors,'actors across',assets,'assets and duplicate models')

// 1125 reads the monitor click after the loose figure's face has run.
// On the next step 884 calls 1024 again and damps the walking motion.
{
 const walker=world('world/world_001').find(b=>b.key==='world/world_001#30')
 const {play}=makeApp([walker])
 const actor=play.units[0],r=actor.runtime
 assert.ok(actor.walker)
 assert.ok(play.schedule.findIndex(s=>s.actor===actor)<play.schedule.findIndex(s=>s.id===1125))
 play.rememberStandard()
 play.suite.open()
 play.selectView(1)
 assert.equal(play.subject,actor)
 play.step()
 assert.equal(r.objects[1024].ATTACHED,0)
 assert.equal(r.props.DAMPING,1)
 assert.equal(play.rig.rot[0],0)
 play.step()
 assert.equal(r.objects[1024].ATTACHED,r.head)
 assert.equal(r.props.DAMPING,Math.fround(.1))
 assert.notEqual(play.rig.rot[0],0)
 play.openMonitors()
 for(let i=0;i<2;i++){
  play.step()
  assert.equal(play.subject,actor)
  assert.equal(play.suite.list['DISPLAY VIEWPOINTS'],1)
  assert.equal(play.suite.console,1)
  assert.equal(r.objects[1024].ATTACHED,r.head)
 }
 play.step()
 assert.equal(play.subject,null)
 assert.equal(play.suite.list['DISPLAY VIEWPOINTS'],2)
 assert.equal(r.objects[1024].ATTACHED,r.head)
 play.step()
 assert.equal(r.objects[1024].ATTACHED,0)
 play.selectView(0)
 play.choose(actor)
 play.step()
 assert.equal(r.objects[1024].ATTACHED,r.head)
 play.stop()
 console.log('Camera attachment follows the monitor slot and the next face callback')
}

// 1024:02870 resets the lens when switching to a different head, even
// in Follow mode. The second call can already supply a new pitch.
for(const slot of [1,2]){
 const {play}=makeApp(world('start'))
 play.rememberStandard()
 play.suite.open()
 play.selectView(1)
 play.step();play.step();play.step()
 const lens=play.rig,first=lens.props.ATTACHED
 assert.equal(first,play.suite.viewpoint.ATTACHED)
 assert.notEqual(lens.rot[0],0)
 play.openMonitors()
 play.step();play.step();play.step();play.step()
 play.selectView(slot)
 assert.equal(lens,play.rig)
 assert.equal(lens.props.ATTACHED,play.suite.viewpoint.ATTACHED)
 assert.equal(lens.props.ATTACHED===first,slot===1)
 const angles=[],update=lens.update
 lens.update=function(...args){
  update.apply(this,args)
  angles.push(this.rot[0])
 }
 play.step()
 // The first face runs before 1125, the second after it.
 assert.equal(angles.length,slot===1?1:2)
 assert.equal(angles[0]===0,slot===2)
 play.step()
 assert.notEqual(angles[1],0)
 play.stop()
}
console.log('Switching heads in Follow resets the lens once before the next pitch')
