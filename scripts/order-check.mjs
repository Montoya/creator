import assert from 'node:assert/strict'
import {orderPair,sortDisplay} from '../src/draw-order.js'
import {readFileSync} from 'node:fs'
const rows=JSON.parse(readFileSync("analysis/cad/driver-order.json"))
let pairs=0
for(const [k,[eye,boxes,expected,order]]of rows.entries()){
 const list=boxes.map(([x,y,z,w,h,d,flags],id)=>{
   x-=eye[0];y-=eye[1];z-=eye[2]
   return {id,bounds:[x,x+w,y,y+h,z,z+d],flags}
 })
 if(expected.length){
 let p=0
 for(const a of list)for(const b of list)if(a!==b){
  const actual=orderPair(a,b)
  const exp=expected[p++]&65535;pairs++
  assert.equal(actual,exp,`pair ${a.id},${b.id} in scene ${k}`)
 }
 }
 const sorted=sortDisplay(list).map(o=>[o.id,o.flags])
 assert.deepEqual(sorted,order,`scene ${k}`)
}
console.log('Matched',rows.length,'viewer display lists and',pairs,'pairwise order and depth decisions.')
