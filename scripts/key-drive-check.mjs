import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install} from '../src/data.js'
import {makeApp} from './test-play.mjs'
import {keyBinding} from '../src/input.js'
import {event} from './scan-codes.mjs'
import {observeDriver,scene,dispatchOrder} from './drive-input.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const routes=['keyboard','gamepad'].flatMap(name=>JSON.parse(readFileSync('analysis/cad/'+name+'-play.json')))
let total=0,polls=0,unplugged=0
for(const [key,driver,order,frames]of routes){
 const items=scene(key)
 const {play}=makeApp(items)
 const route=observeDriver(play,driver,items)
 assert.deepEqual(route.order,dispatchOrder(order,driver))
 const sample=play.input.sample.bind(play.input)
 play.input.sample=()=>sample(route.pad.connected?route.pad:null)
 let held=[]
 for(const [index,[scans,axes,...expected]]of frames.entries()){
  for(const scan of held)if(!scans.includes(scan))play.input.up(event(scan))
  for(const scan of scans)if(!held.includes(scan))play.key(keyBinding(event(scan),true))
  held=scans
  const actual=route.step(index+1,axes)
  assert.deepEqual(actual.slice(0,expected.length),expected,key+' '+driver+' step '+(index+1))
  total++
 }
 play.stop()
 if(frames[0][7]){
  const [calls,missed]=route.counts()
  polls+=calls
  unplugged+=missed
 }
 console.log(key,driver,frames.length,'keyboard and pad frames matched')
}
assert.equal(total,764+1280)
assert.deepEqual([polls,unplugged],[1149,108])
console.log(polls,'controller reads including',unplugged,'disconnected reads across four native routes')
