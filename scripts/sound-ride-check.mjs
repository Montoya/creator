// Compare complete MIDI starts and live edits. Windows hardware is
// represented by the same sample clock on both sides of the replay.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world} from '../src/data.js'
import {makeApp,isolatedFragments} from './test-play.mjs'
import {ride,rides} from './replay-ride.mjs'
import {audioProbe} from './audio-probe.mjs'
import {scriptRandom} from '../src/random.js'

const load=path=>JSON.parse(gunzipSync(readFileSync(path)))
install(load('public/art/library.bin'))
let errors=0,total=0
const runs=process.argv.length>2?process.argv.slice(2).map(Number):rides
for(const toggle of [false,true])for(const label of runs){
 const expected=load('analysis/cad/audio-ride-'+label+'.json.gz')
 const [key,,,,path]=load('analysis/cad/live-ride-'+label+'.json.gz')
 const {mixer,context,serial,compareFrame}=audioProbe(!toggle)
 scriptRandom.seed(128)
 const {play}=makeApp(world(key),false,mixer)
 isolatedFragments(play.explosives)
 const {drive}=ride(play,label)
 const diff={}
 const compare=(i,kind,value,target,who)=>{
  if(JSON.stringify(value)===JSON.stringify(target))return
  diff[kind]=(diff[kind]||0)+1
  if(diff[kind]<=2)console.log(label,i,who,kind,value,target)
  errors++
 }
 for(const [i,events]of expected.entries()){
  // Cross several engine starts, pitch edits and greeting waits.
  // Muting is local to the browser. It must leave all script reads
  // and driver commands identical to the audible Windows recording.
  if(toggle&&i&&i%43===0)mixer.enabled=!mixer.enabled
  assert.equal(mixer.output.gain.value,+mixer.enabled)
  if(i){context.currentTime=i*.04;drive(path[i-1][0])}
  await compareFrame(i,events,compare)
  total+=events.length
 }
 console.log(label,toggle?'mute changes':'audible',expected.length,'audio frames',serial(),'voices',diff)
 play.stop()
}
console.log(total,'DirectSound commands',errors,'differences')
assert.equal(errors,0)
