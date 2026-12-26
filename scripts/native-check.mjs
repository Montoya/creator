// A probe records what the simulated collision callback returned for
// every request. Assert the entire search order, not only its end point.
import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'
import {quarterTurn,moveBy} from '../src/movement.js'
import {sample} from '../src/surfaces.js'
import {impulse,advance} from '../src/debris.js'
const {turns,moves,samples,blasts,flights}=JSON.parse(readFileSync('analysis/cad/reference.json'))
for(const [p,heading,size,expected]of turns){
 assert.deepEqual(quarterTurn(p,size,heading),expected,JSON.stringify({p,heading,size,expected}))
}
console.log('Matched',turns.length,'CAD rotation pivots.')
let probes=0
for(const [p,heading,delta,expected,trace] of moves){
 let i=0
 const next=moveBy(p,heading,delta,pos=>{
  const row=trace[i++]
  assert.deepEqual(pos,row?.slice(0,3),JSON.stringify({p,heading,delta,i,pos,trace}))
  return row[3]
 })
 assert.deepEqual(next,expected)
 assert.equal(i,trace.length)
 probes+=i
}
console.log('Matched',moves.length,'MoveBy cases with',probes,'contact and intersection queries.')
let cells=0
for(const [input,expected] of samples){
 const ops=input.map(([code,op,x,z,w,d])=>({code,op,x,z,w,d}))
 const {x,z}=ops[0]
 let i=0
 for(let u=x;u<x+9;u++)for(let v=z;v<z+7;v++){
  assert.equal(sample(ops,u,v),expected[i++],JSON.stringify({ops,u,v}))
  cells++
 }
}
console.log('Matched',cells,'surface codes.')
for(const [[point,pos,size,draws],expected]of blasts){
 let i=0
 assert.deepEqual(impulse(point,pos,size,()=>draws[i++]),expected)
 assert.equal(i,draws.length)
}
console.log('Matched',blasts.length,'launches.')
for(const [[now,start,pos,velocity,spin,draw],expected]of flights){
 const f={start,pos,velocity,spin,current:[]}
 const visible=advance(f,now,()=>draw)
 assert.deepEqual([f.current,[f.start,...f.velocity,...f.pos],f.spin,visible],expected)
}
console.log('Matched',flights.length,'debris updates.')
