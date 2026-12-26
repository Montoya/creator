import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {checkFlight} from './flight-check.mjs'
import {Object3D} from 'three'
import {install,world} from '../src/data.js'
import {FragmentPool} from '../src/debris.js'
import {cadStream} from '../src/random.js'
import {BlastMap} from '../src/blast.js'
import {makeApp} from './test-play.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const runs=JSON.parse(readFileSync('analysis/cad/blast-reference.json'))
const scenes={}
let count=0,steps=0,linear=0,orders=0
for(const [key,id,radius,trace,sounds,selections,flights]of runs){
 if(process.argv.length>2&&!process.argv.slice(2).includes(String(id)))continue
 if(!scenes[key]){
  const {play}=makeApp(world(key))
  // These samples run after LegoMode(1), before the first LastRot script.
  for(const joint of play.hinges.joints)joint.c.angle=0
  scenes[key]=new BlastMap(play)
 }
 const map=scenes[key]
 const root=pose=>pose.ranges[0].node.id
 const source=[...map.entries.keys()].find(p=>root(p)===id)
 const start=map.measure(source).center
 const pool=new FragmentPool(cadStream())
 const label=key+' '+id+' radius '+radius
 let step=0
 const selected=map.select(source,start,radius,(mode,entries)=>{
  const [pc,objects]=selections[step++]
  assert.equal(pc,({0:'0x1b47',3:'0x1a70',5:'0x1bdd'})[mode])
  assert.deepEqual(entries.map(r=>r.node.id),objects,label+' selection '+step)
  orders++
 })
 assert.equal(step,selections.length-1)
 assert.deepEqual(sounds,[[35,64,127,0],[35,51,127,9],[35,53,127,8]])
 const point=start.slice()
 point[1]-=radius
 for(const p of selected){
  const metrics=map.measure(p)
  if(!metrics.size[1])continue
  const mesh=new Object3D()
  mesh.position.copy(p.mesh.position)
  mesh.quaternion.copy(p.mesh.quaternion)
  const f=pool.launch(mesh,2000,point,metrics)
  f.oid=root(p)
  count++
  linear+=+!f.wrapped
 }
 function compare(expected,frame){
  for(const f of pool.active)checkFlight(f)
  const results=pool.active.map(f=>[f.oid,f.wrapped,f.start,f.velocity,f.pos,f.size,f.current,f.spin])
  assert.deepEqual(results.map(r=>r[0]),expected.map(r=>r[0]),label+' objects at frame '+frame)
  for(const [i,result]of results.entries()){
   assert.deepEqual(result,expected[i],label+' piece '+result[0]+' at frame '+frame)
   steps++
  }
 }
 compare(trace,0)
 let i=0
 for(const [frame,expected] of flights){
  while(i<frame)pool.update(2000+40*(++i))
  compare(expected,frame)
 }
 if(flights.length)assert.equal(pool.available,50)
}
if(process.argv.length<=2)assert.equal(runs.length,29)
console.log(runs.length,'explosions,',orders,'selection lists,',count,'fragments,',linear,'without spin,',steps,'fragment states')
