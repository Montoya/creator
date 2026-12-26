// Whole-world trials. Leave all object scripts running during the same
// tick, including idle controls which consume the shared SS3D random stream.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,lib,world} from '../src/data.js'
import {traceScene} from './live-trace.mjs'

const unpack=file=>JSON.parse(gunzipSync(readFileSync(file)))
install(unpack('public/art/library.bin'))
let errors=0,ticks=0,drivers=0,random=0,contacts=0,voices=0,flights=0,dispatches=0
const coupled=process.argv.includes('--flight')
let controls=0
const keys=coupled?['traffic','fuses']:process.argv.length>2?process.argv.slice(2):['start',...lib.categories.world,'fuses']
for(const trial of keys){
 const fuses=trial==='fuses'
 const controlLog=coupled?[]:null
 const key=coupled||fuses?'world/world_001':trial
 const [actors,sequence,frames]=unpack('analysis/cad/'+(coupled?'sound-flight-':'live-')+trial.split('/').pop()+'.json.gz')
 const diff={}
 const compare=(i,label,value,target)=>{
  if(JSON.stringify(value)===JSON.stringify(target))return
  if(!diff[label]){
   console.log(trial,i,label,JSON.stringify(value).slice(0,320),'expected',JSON.stringify(target).slice(0,320))
  }
  diff[label]=(diff[label]||0)+1
  errors++
 }
 const {play,units,scheduled,panel,inspect}=traceScene(world(key),compare,controlLog)
 assert.deepEqual(scheduled.map(e=>e.id),sequence)
 if(fuses){
  panel.signal(2,'timer')
  panel.signal(0,'random')
 }
 for(const [i,[clicks,states,collisions,sounds,draws,events,angles,debris,blastAudio,visits,counts,effects]] of frames.entries()){
  // The scene walker snapshots the order before the first script
  // runs. Newly adopted fragments get final callbacks at the front.
  // Compare the intact objects separately from those cleanup calls.
  const active=scheduled.filter(e=>!e.pose?.debris).map(e=>e.id)
  const intact=new Set(active)
  compare(i,'script order',active,visits.filter(id=>intact.has(id)))
  dispatches+=active.length
  if(i){
   for(const [id,runtime]of units)runtime.clicked=clicks.includes(id)
   play.step()
  }
  inspect(i,actors,states,collisions,sounds,draws,events,debris,angles,blastAudio)
  if(controlLog){
   compare(i,'flight sounds',controlLog.splice(0),effects)
   controls+=effects.length
  }
  compare(i,'detonator counts',Array.from({length:8},(_,n)=>panel.counters[n+21]||0),counts)
  drivers+=actors.length
  flights+=debris.length
  ticks++
  contacts+=collisions.length
  voices+=sounds.length
  random+=draws.length
 }
 console.log(trial,frames.length,'ticks',sequence.length,'callbacks',JSON.stringify(diff))
 play.stop()
}
console.log(keys.length,'trials',ticks,'frames',dispatches,'object callbacks',drivers,'actor states',contacts,'contacts',random,'random draws',voices,'sound cues',flights,'fragment states')
if(coupled){
 assert.equal(ticks,560)
 assert(controls>1000)
 console.log(controls,'debris sound commands')
}
assert.equal(errors,0)
