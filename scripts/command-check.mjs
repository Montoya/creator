// Replay the same key holds and camera headings against the browser.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,make,origin,unit} from '../src/data.js'
import {StepMovement} from '../src/commands.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const samples=JSON.parse(readFileSync('analysis/cad/command-reference.json'))
const point=b=>b.pos.map((v,i)=>Math.round(v*unit)+origin[i])
let count=0,failed=0
const byKey={}
for(const [key,turn,start,runs]of samples){
 let group=[make(key,start.map((v,i)=>(v-origin[i])/unit),-turn&3)]
 if(process.argv.length>2&&!process.argv.some(p=>key.includes(p)))continue
 for(const [arrow,yaw,frames]of runs){
  const op=new StepMovement(group,[],{arrow,azimuth:-yaw*Math.PI/32768,play(){}})
  let after
  for(const [i,expected]of frames.entries()){
   if(i>0&&i<=10)op.advance(40)
   if(i===11)after=op.finish()??group
   const value=point((after??op.items)[0])
   count++
   if(value.some((v,j)=>v!==expected[j])){
    if(failed<6)console.log(key,turn,arrow,yaw,i,value,expected)
    failed++
    byKey[key]=(byKey[key]||0)+1
   }
  }
  group=after
 }
}
console.log(count,'step movement frames',failed,'differences',byKey)
assert.equal(failed,0)
