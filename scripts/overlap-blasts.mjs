import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world} from '../src/data.js'
import {cadStream} from '../src/random.js'
import {makeApp} from './test-play.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const cases=JSON.parse(readFileSync('analysis/cad/overlap-blasts.json'))
let orders=0,flights=0
for(const [angle,dx,ms,snapshots]of cases){
 const {play:p}=makeApp(world('start'))
 const pool=p.explosives.fragments
 pool.random=cadStream()
 function place(id,x,z,yaw,pivot){
  const {root}=p.units.map(a=>a.runtime).find(r=>r?.driver?.node.id===id)
  root.pos=[x,16,z]
  root.rot=[0,yaw*360/65536,0]
  root.pivot=[240,504,pivot]
 }
 place(869,2005727,2018940,0,275)
 place(2340,2005287+dx,2019569,angle,525)
 const map=p.structures
 const root=pose=>pose.ranges[0].node.id
 for(const [i,[center,lists,shots]]of snapshots.entries()){
  const src=i?2383:2380
  const label=[src,angle,dx,ms].join('/')
  const source=[...map.entries.keys()].find(v=>root(v)===src)
  const point=map.center(source)
  assert.deepEqual(point,center,label+' centre')
  const actual=[]
  const selected=map.select(source,point,1100,(mode,entries)=>{
   actual.push([({0:'0x1b47',3:'0x1a70',5:'0x1bdd'})[mode],entries.map(r=>r.node.id)])
  })
  for(let j=0;j<lists.length-1;j++){
   assert.deepEqual(actual[j],lists[j],label+' selection '+j)
   orders++
  }
  assert.equal(actual.length,lists.length-1)
  point[1]-=1100
  for(const pose of selected){
   if(pose.debris)continue
   const box=map.measure(pose)
   if(!box.size[1])continue
   pose.debris=pool.launch(pose.mesh,i?2051+ms:2000,point,box)
   pose.debris.pose=pose
  }
  assert.equal(pool.active.length,shots.length)
  for(const [j,f]of pool.active.entries()){
   const state=[root(f.pose),f.wrapped,f.start,f.velocity,f.pos,f.size,f.current,f.spin]
   assert.deepEqual(state,shots[j],label+' piece '+j)
   flights++
  }
  if(!i){
   pool.spin(2000+ms)
   pool.update(2000+ms)
  }
 }
 p.stop()
}
console.log(cases.length,'overlapping blasts,',orders,'selection lists,',flights,'fragment states')
