// Dynamic broad-phase regression. Include empty pieces, cell edges,
// off-board motion, multiple bodies per solid and both sides of bit 31.
import assert from 'node:assert/strict'
import {Box3} from 'three'
import {ContactGrid} from '../src/contact-grid.js'

let seed=32731,queries=0,full=0,narrow=0
const draw=n=>((seed=Math.imul(seed,1664525)+1013904223>>>0)%n)
const start=()=>draw(7)?draw(500)-152:8*(draw(200)-90)
function change(box){
 if(!draw(40))return box.makeEmpty()
 box.min.set(start(),draw(12)-6,start())
 box.max.copy(box.min)
 box.max.x+=draw(25)
 box.max.y+=draw(9)
 box.max.z+=draw(28)
 return box
}
for(const size of [0,1,31,32,33,63,64,65,257,1025]){
 const solids=Array.from({length:size+3},()=>({current:{bounds:change(new Box3())}}))
 const pieces=solids.slice(0,size)
 const targets=[]
 for(let i=0;i<solids.length*2;i++)targets.push({s:solids[draw(solids.length)],i})
 for(const s of solids.slice(size))targets.push({s})
 const grid=new ContactGrid(pieces,targets)
 const box=new Box3()
 for(let k=0;k<600;k++){
  const moving=solids[draw(solids.length)]
  moving.current.member.move(change(moving.current.bounds))
  if(k%4===0){box.min.copy(moving.current.bounds.max);box.max.copy(box.min)}
  else if(k%5===0)box.copy(moving.current.bounds)
  else if(k%31===1){box.min.setScalar(-5000);box.max.setScalar(5000)}
  else change(box)
  for(const target of [false,true]){
   const list=target?targets:pieces
   const close=r=>(target?r.s:r).current.bounds.intersectsBox(box)
   const found=grid.collect(box,target)
   const exact=found.filter(close)
   let count=0
   for(const row of list)if(close(row))assert.equal(exact[count++],row)
   assert.equal(count,exact.length)
   queries++
   full+=list.length
   narrow+=found.length
  }
 }
}
console.log(queries,'moving searches retained contact order. Checked',narrow,'of',full,'boxes.')
