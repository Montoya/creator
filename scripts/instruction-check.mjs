import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install} from '../src/data.js'
import {InstructionSequence} from '../src/commands.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const samples=JSON.parse(readFileSync('analysis/cad/instruction-clock.json'))
let calls=0,frames=0,notes=0,releases=0
for(const [key,start,total,count,trace]of samples){
 const stages=[],sounds=[],events=[]
 const sequence=new InstructionSequence(start,total,key===17,{
  show:n=>stages.push(n),
  sound:(...v)=>sounds.push(v),
  done:(...v)=>events.push(v)
 })
 for(const [i,expected]of trace.entries()){
  const held=i<count
  // Odd browser frame fractions must give the same 40 ms steps.
  for(const dt of [5.5,1.5,11,9,13])sequence.advance(dt,held)
  const {vm,stage}=sequence
  assert.deepEqual([vm.offset,vm.markers[0],stage,stages,sounds,events],expected,JSON.stringify({key,start,total,count,i}))
  frames++
  calls+=stages.length
  notes+=sounds.length
  releases+=events.length
  stages.length=sounds.length=events.length=0
 }
 assert(!sequence.active)
}
assert.equal(releases,samples.length)
console.log(samples.length,'Steps gestures',frames,'frames',calls,'changes',notes,'notes',releases,'release events matched SS3D')
