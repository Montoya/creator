import assert from 'node:assert/strict'
import {sortDisplay} from '../src/draw-order.js'
import {OrderIndex} from '../src/order-index.js'
import {orderPair} from '../src/draw-order.js'
let seed=0x419be0
function pick(n){
 seed=(Math.imul(seed,1664525)+1013904223)>>>0
 return Math.floor(seed*n/4294967296)
}
let pairs=0,directed=0,total=0,enabled=0,regular=0
const index=new OrderIndex()
for(let k=0;k<708;k++){
 const grid=k>=684
 const cells=grid?24:4+pick(21),size=k%5===0?0:10+pick(300)
 const base=[0,0,0]
 base[k%3]=(k%2?1:-1)*(pick(30000)+100)
 if(grid)base[k%3]=(k%2?1:-1)*20000
 const n=grid?(k===707?4097:700+pick(900)):(k%9===0?512:32+pick(200))
 const list=Array.from({length:n},(_,id)=>{
  const bounds=[]
  for(let a=0;a<3;a++){
   const pos=(size||80)*(pick(cells)-(cells>>1))+base[a]+(k%2===0?pick(7):0)
   bounds.push(pos,pos+(size||pick(240)))
  }
  if(id===3&&k%7===0)bounds[1]+=48000
  return {id,bounds,flags:[0,0,0,4,8,12][pick(6)]}
 })
 const depth=k%7===0
 if(index.build(list,depth)){
  enabled++
  if(index.regular)regular++
  if(k%3===0||grid)for(let i=0;i<n;i++){
   const matches=new Set(index.candidates(i))
   const forward=new Set(index.candidates(i,true))
   assert.equal(forward.size,index.matches.length)
   for(let j=i+1;j<n;j++){
    if(!forward.has(j)){
     directed++
     if(orderPair(list[i],list[j]))throw Error(JSON.stringify({k,i,j,a:list[i],b:list[j],regular:index.regular}))
    }
    if(matches.has(j))continue
    pairs++
    if(orderPair(list[i],list[j])||orderPair(list[j],list[i]))throw Error(JSON.stringify({k,i,j,a:list[i],b:list[j]}))
   }
  }
 }
 const expected=sortDisplay(list.map(item=>({...item})),depth,false)
 const actual=sortDisplay(list,depth,true)
 for(let i=0;i<n;i++){
  assert.equal(actual[i].id,expected[i].id,'order '+k+', '+i)
  assert.equal(actual[i].flags,expected[i].flags,'depth '+k+', '+i)
  total++
 }
}
assert(regular>=8)
// Check the two packed distances at the signed 16-bit limits. In
// particular, a negative Z difference borrows one from the Y field.
const spans=[[-32768,-32767],[-32767,-32767],[-32767,-32766],[-2,-1],[-1,0],
 [-1,1],[-2,32767],[0,1],[1,1],[1,2],[32766,32767],[32767,32767],[32767,32768]]
for(const x of [[20000,20002],[-20002,-20000]]){
 const cases=spans.flatMap(y=>spans.map(z=>({bounds:[...x,...y,...z],flags:8})))
 assert(index.build(cases,false))
 for(const [i,a] of cases.entries()){
  const forward=new Set(index.candidates(i,true))
  for(let j=i+1;j<cases.length;j++){
   if(orderPair(a,cases[j]))assert(forward.has(j),JSON.stringify([a.bounds,cases[j].bounds]))
  }
 }
 const expected=sortDisplay(cases.map(a=>({...a})),false,false)
 assert.deepEqual(sortDisplay(cases,false,true).map(a=>[a.bounds,a.flags]),expected.map(a=>[a.bounds,a.flags]))
}
console.log('Fast viewer sort matched',total,'objects,',enabled,'indexed lists including',regular,'grids,',pairs,'rejected pairs and',directed,'directed rejections.')
