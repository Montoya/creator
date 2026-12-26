// Compare the whole item picked from the Toy Box, including assemblies,
// against the native Intersct results at every Build boundary.
import {readFileSync,existsSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,make,expand,bounds,unit,origin,sub} from '../src/data.js'
import {rotate,intersects,translate} from '../src/connections.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const partial=process.env.PARTIAL&&!existsSync('analysis/cad/arena.json.gz')
const file='analysis/cad/arena.json.'+(partial?'tmp':'gz')
const cases=gunzipSync(readFileSync(file),partial?{finishFlush:2}:undefined).toString().split('\n')
cases.pop()
let tests=0,disagreements=0
const seen=new Set(),errors=new Map()
for(const raw of cases){
 const [key,rows]=JSON.parse(raw)
 if(process.argv.length>2&&!process.argv.slice(2).some(label=>key.includes(label)))continue
 assert(!seen.has(key))
 seen.add(key)
 let parts=expand(make(key,[80,0,140]))
 for(const [i,[size,samples]]of rows.entries()){
  if(i)parts=rotate(parts)
  const box=bounds(parts)
  assert.deepEqual(box.size.map(v=>Math.round(v*unit)),size,key+' '+i)
  for(const [side,delta,position,expected]of samples){
   const trial=translate(parts,sub(position.map((n,j)=>(n-origin[j])/unit),box.min))
   const collision=intersects(trial,[])
   tests++
   if(collision!==!!expected){
    const message={i,side,delta,position,expected,collision}
    if(!errors.has(key))errors.set(key,message)
    disagreements++
   }
  }
 }
}
console.log('Build boundaries',seen.size,'parts and models,',tests,'placements,',disagreements,'differences on',errors.size,'items')
if(errors.size)console.log('Examples',JSON.stringify([...errors].slice(0,+(process.env.LIMIT??6))))
assert.equal(disagreements,0)
if(!partial&&process.argv.length===2){
 assert.equal(seen.size,522)
 assert.equal(tests,seen.size*196)
}
