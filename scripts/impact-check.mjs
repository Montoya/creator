import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world} from '../src/data.js'
import {makeApp} from './test-play.mjs'
import {replayDrive} from './replay-drive.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const hillside=process.env.HILL==='1'
const keyboard=process.env.KEYS==='1'
const walking=process.env.WALK==='1'
const runs=hillside?[JSON.parse(readFileSync('analysis/cad/hill-route.json'))]:keyboard?[JSON.parse(readFileSync('analysis/cad/control-route.json'))]:JSON.parse(readFileSync('analysis/cad/'+(walking?'walk':'impact')+'-reference.json'))
if(!keyboard&&!hillside)assert.equal(runs.length,walking?9:10)
let steps=0,calls=0,hits=0,sounds=0
for(const [n,trace]of runs.entries()){
 if(process.argv.length>2&&!process.argv.slice(2).includes(String(n)))continue
 const {play}=makeApp(world(trace[4]||'start'))
 for(const [,state,probes]of trace[2]){
  steps++
  calls+=probes.length
  hits+=probes.filter(([,id])=>id).length
  sounds+=state.at(-1).length
 }
 replayDrive(play,trace,trace[2].length-1,trace[3])
}
console.log(steps,walking?'walking':keyboard?'keyboard and joystick':'driving','ticks,',calls,'collision checks,',hits,'hits and',sounds,'sound cues')
