import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world,spec} from '../src/data.js'
import {makeApp} from './test-play.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
for(const [file,key,driver,count]of [['probe-reference','start',2340,1824],['terrain-contacts','world/world_001',1446,321]]){
const probes=JSON.parse(readFileSync('analysis/cad/'+file+'.json'))
const {play}=makeApp(world(key))
const vehicle=play.units.find(u=>u.runtime?.driver.node.id===driver).runtime
let result,last=play.space.moving.bind(play.space)
play.space.moving=(...args)=>result=last(...args)
assert.equal(probes.length,count)
let hits=0,ground=0
for(const [n,[id,pos,angles,target,part]]of probes.entries()){
 vehicle.root.pos=pos
 vehicle.root.rot=angles.map(v=>v*360/65536)
 vehicle.collision()
 const actual=result===-1?-1:result?.node.id??0
 const label='Pose '+n+' near object '+id
 assert.equal(actual,target,label)
 if(target>0){
  assert.equal(result.a.node.id,part,label+' moving part')
  hits++
 }else if(target===-1)ground++
}
console.log(probes.length,'vehicle poses,',hits,'matched contact pairs and',ground,'ground contacts')
}

const terrain=JSON.parse(readFileSync('analysis/cad/slope-reference.json'))
let scripts=0,volumes=0
for(const [key,active,restored]of terrain){
 const items=world(key)
 const {play}=makeApp(items)
 const nodes=new Map(items.map(b=>spec(b.key).root).map(n=>[n.id,n]))
 const targets=new Set(play.space.targets.map(t=>t.node))
 for(const [i,[id,disabled]]of active.entries()){
  const node=nodes.get(id)
  assert.equal(node.kind,'terrain')
  assert.ok(node.script)
  assert.ok(!targets.has(node))
  assert.deepEqual(disabled,node.volumes.map(([x,,z,u,,v])=>[x,0,z,u,-1000,v]))
  scripts++
  volumes+=disabled.length
 }
 play.stop()
 for(const [id,build]of restored)assert.deepEqual(build,nodes.get(id).volumes.map(a=>a.slice(0,6)))
}
assert.equal(scripts,12)
console.log(scripts,'terrain programs,',volumes,'collision boxes switched between Play and Build')
