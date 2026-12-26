// Keep the camera, CFG scan codes, cursor, vehicle and neighboring
// scripts in their original slots. Their state can change within a tick.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,world,origin,unit as scale} from '../src/data.js'
import {traceScene} from './live-trace.mjs'
import {ride,rides} from './replay-ride.mjs'

const load=path=>JSON.parse(gunzipSync(readFileSync(path)))
install(load('public/art/library.bin'))
const word=x=>Math.round(x*65536/360)<<16>>16
const fields=['SPEED','TOP SPEED','REVERSE','HIT BRAKES','STOPPED','PHASE']
const trials=process.argv.length>2?process.argv.slice(2):[...rides,'869-fixed']
let total=0,errors=0,states=0,blasts=0,random=0,sounds=0,contacts=0
for(const id of trials){
 const [key,label,initial,start,frames,actors]=load('analysis/cad/live-ride-'+id+'.json.gz')
 const fixed=String(id).endsWith('-fixed')
 const diff={}
 const compare=(i,field,a,b)=>{
  if(JSON.stringify(a)===JSON.stringify(b))return
  if(!diff[field])console.log(key,label,i,field,JSON.stringify(a).slice(0,153),'expected',JSON.stringify(b).slice(0,153))
  diff[field]=(diff[field]||0)+1
  errors++
 }
 const {play,inspect,clear}=traceScene(world(key),compare)
 clear()
 const {drive,unit,eye,rig}=ride(play,label)
 const r=unit.runtime
 const status=()=>[...[10,11,12].map(k=>r.counters[k]||0),...[9,14,15].map(k=>r.markers[k]||0),+!!r.objects[978].Joystick]
 const camera=()=>{
  const a=rig
  return a?[...a.pos,...a.offs,...a.rot.map(word),word(a.yaw[0]),a.type]:[]
 }
 const position=()=>[...r.root.pos.map((v,i)=>v+r.root.pivot[i]),...r.root.rot.map(word),...fields.map((name,k)=>start[6+k]==null?null:r.props[name])]
 let scanned
 const begin=play.explosives.begin.bind(play.explosives)
 play.explosives.begin=time=>{
  scanned=status().slice(0,4)
  begin(time)
 }
 compare(0,'initial',camera(),initial)
 compare(0,'pose',position(),start)
 for(const [n,[input,before,after,pose,view,hits,draws,events,poses,clips,debris,previous,attached]]of frames.entries()){
  const i=n+1
  if(fixed)eye.set(75,60,-65)
  compare(i,'console eye',[eye.x,eye.y,-eye.z].map((v,k)=>Math.round(v*scale)+origin[k]),previous)
  drive(input)
  compare(i,'scan',scanned,before)
  compare(i,'attached',!!play.rig,!!attached)
  inspect(i,actors,poses,hits,clips,draws,events,debris)
  states+=actors.length
  blasts+=debris.length
  random+=draws.length
  sounds+=clips.length
  contacts+=hits.length
  compare(i,'input',status(),after)
  compare(i,'pose',position(),pose)
  compare(i,'view',camera(),view)
  total++
 }
 console.log(key,id,frames.length,JSON.stringify(diff))
 play.stop()
}
console.log(total,'driving ticks',states,'actor states',contacts,'contacts',random,'random draws',sounds,'sound cues',blasts,'fragment states',errors,'differences')
assert.equal(errors,0)
