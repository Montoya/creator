// Differential checks for the editor's broad phase. Use the full CAD
// narrow phase in both cases and compare traversal order as well as hits.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,make,world,spec} from '../src/data.js'
import {rotate,connected,canPlace,contact,linkTest,linkedGroup,linked,intersects} from '../src/connections.js'
import {nearby} from '../src/spatial.js'
import {relinkStuds,coverage,displayCoverage} from '../src/coverage.js'
import {graph} from '../src/structure.js'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
let seed=10008810
const next=k=>((seed=Math.imul(seed,1664525)+1013904223>>>0)%k)
const brick='bricks/00020403_l300100'
const road='transport/19323200_s-road'
const figure=lib.categories.minifig.find(k=>spec(k).root.kind==='minifig_town')
const keys=[brick,brick,brick,figure,road,...lib.categories.bricks.filter((_,i)=>i%25===0)]
const random=()=>{
 const k=keys[next(keys.length)]
 return make(k,[next(48)/2,k===road?0:next(9)*.4,next(48)/2],next(4))
}
let pairs=0,queries=0
function check(items,samples=96){
 const net=graph(items)
 const all=()=>items
 const find=nearby(items)
 for(const b of items){
  const row=net.get(b)
  const hits=items.filter(x=>x!==b&&contact(b,x))
  assert.deepEqual(find(b).filter(x=>x!==b&&contact(b,x)).map(x=>x.id),hits.map(x=>x.id))
  // Select iterates contacts in the order of component bodies within
  // an atomic assembly, preserving candidate order on the same body.
  const {root,parts}=spec(b.key)
  if((root.flags?.[0]&7)===6){
   const bodies=parts.filter(n=>(n.flags?.[0]&7)===2)
   const contains=(node,pin)=>node===pin||node.children?.some(c=>contains(c,pin))
   const index=x=>bodies.findIndex(n=>contains(n,contact(b,x).pin))
   hits.sort((a,c)=>index(a)-index(c))
  }
  assert.deepEqual([...row.above].map(x=>x.id),hits.map(x=>x.id))
  const expected=items.filter(x=>linked(b,x))
  assert.deepEqual(find(b).filter(x=>linked(b,x)).map(x=>x.id),expected.map(x=>x.id))
  pairs+=items.length
 }
 const visited=new Set([items[0]])
 for(const b of visited)for(const x of items)if(!visited.has(x)&&linked(b,x))visited.add(x)
 assert.deepEqual(connected(items[0],items).map(x=>x.id),[...visited].map(x=>x.id))
 for(let i=0;i<samples;i++){
  const movers=Array.from({length:1+next(4)},random)
  for(const fn of [intersects,canPlace,linkedGroup,linkTest]){
   assert.equal(fn(movers,items),fn(movers,items,all),fn.name)
   queries++
  }
 }
}
for(const n of [47,48,49,120])check(Array.from({length:n},random))
const pieces=Array.from({length:94},random)
pieces.unshift(make(brick,[0,0,0]),make(brick,[0,1.25,0]))
pieces.push(make(figure,[15,0,12]))
check(pieces)
const invalidated=change=>{
 const before=nearby(pieces)
 change()
 const after=nearby(pieces)
 assert.notEqual(before,after)
 assert.equal(after,nearby(pieces))
 check(pieces,24)
}
invalidated(()=>pieces[1].pos[1]-=.05)
invalidated(()=>pieces[0].rot=1)
invalidated(()=>pieces.at(-1).changes={SEATED:true})
invalidated(()=>pieces[1].key=road)
assert(nearby(pieces).raised)
invalidated(()=>pieces[1].pos=[50,0,50])
assert(!nearby(pieces).raised)
invalidated(()=>pieces.reverse())
invalidated(()=>pieces.splice(11,1,random()))
invalidated(()=>pieces.push(random()))
pieces[0].link=pieces.at(-1).link=12
pieces.at(-1).pos=[900,0,900]
check(pieces)
for(const key of ['start','world/world_001','world/world_003'])check(world(key),24)
console.log('Spatial queries matched the full search on',pairs,'pairs and',queries,'group decisions')

// Force the same edits through the full contact scan and the local
// pass. The extra pieces belong to a second construction far away.
const tile='bricks/00020203_l300300'
const distant=Array.from({length:1536},(_,i)=>make(tile,[180+i%32*2,Math.floor(i/512)*1.2,184+Math.floor(i/32)%16*2]))
let comparisons=0,orders=0
function sameContacts(from,to){
 const expected=relinkStuds(from,to)
 const result=relinkStuds([...distant,...from],[...distant,...to])
 assert.deepEqual(result.slice(distant.length),expected)
 assert(distant.every((b,i)=>result[i]===b))
 comparisons++
 orders+=expected.filter(b=>b.studOrder).length
 return expected
}
let block=[make(brick,[50,0,100]),make(tile,[50,1.2,100]),make(tile,[50,1.2,102])]
const raised=block.map((b,i)=>i===1?{...b,pos:[50,3.6,100]}:b)
block=sameContacts(raised,block)
for(let i=0;i<4;i++){
 const owners=[]
 coverage(block,(b,body,hidden,rows)=>{
  if(b===block[0])owners.push(...rows.map(r=>r.owner))
 })
 assert.deepEqual(owners,[block[2].id,block[1].id])
 block=sameContacts(block,rotate(block))
}
assert(!sameContacts(block,raised)[0].studOrder)
for(const collection of [world(),Array.from({length:140},random)]){
 let model=collection
 for(let i=0;i<24;i++){
  const piece=collection[next(collection.length)]
  const change=(b,delta)=>b.id===piece.id?{...b,pos:[b.pos[0],b.pos[1]+delta,b.pos[2]]}:b
  const lifted=sameContacts(model,model.map(b=>change(b,3.2)))
  model=sameContacts(lifted,model)
 }
}
assert(orders>=5)
console.log('Local contact scans matched',comparisons,'full edits with',orders,'reordered cover lists')

// Compare the retained contact lists (including overlay order) against
// a fresh build after each edit. Keep a distant stack in the same scene
// to catch both missing invalidation and an unintended full rescan.
let passes=0,reused=0
function checkPatch(first){
 let items=first,display=displayCoverage(items),retained=displayCoverage(items)
 return next=>{
  const previous=display
  display=displayCoverage(next,items,previous)
  retained=displayCoverage(next,items,retained,true)
  const full=displayCoverage(next)
  assert.deepEqual(retained.masks,full.masks)
  assert.deepEqual(retained.parts,full.parts)
  assert.deepEqual([...display.masks],[...full.masks])
  assert.deepEqual([...display.parts],[...full.parts])
  if(next.some(b=>previous.parts.has(b)&&display.parts.get(b)===previous.parts.get(b)))reused++
  passes++
  items=next
  return items
 }
}
const field=distant.slice(0,384)
let scene=[...field,...block]
const patch=checkPatch(scene)
const old=scene
scene=patch([...field,...raised])
scene=patch(old)
scene=patch([...field,...rotate(block)])
patch(old)
// A one-piece change can trigger or remove a rejection by a third
// object. Use plates, figures, irregular footprints and partial overlaps.
let current=[...field,...Array.from({length:84},random)]
const compare=checkPatch(current)
for(let k=0;k<24;k++){
 const n=field.length+next(84),b=current[n]
 const previous=current
 const altered={...b,pos:b.pos.slice(),rot:next(4),color:k%2?15:k%5}
 altered.pos[k%3]+=k%3===1?.4:.5
 if(k%3===1)altered.changes={SEATED:!(b.changes?.SEATED)}
 const replacement=current.slice()
 replacement[n]=altered
 current=compare(replacement)
 if(k%4===0){
  const cut=current.filter((_,i)=>i!==n)
  compare(cut)
  compare([...cut,altered])
 }
 current=compare(previous)
}
// Touch the middle of a densely packed structure, then move a strip
// between stacks, change its opacity and put it back through Undo.
const dense=distant.slice(0,1024)
const testDense=checkPatch(dense)
const moved=dense.map((b,i)=>i>=642&&i<650?{...b,pos:[...b.pos.slice(0,2),250]}:b)
testDense(moved)
testDense(moved.map((b,i)=>b===dense[i]?b:{...b,color:15}))
testDense(dense)
testDense(dense.slice(0,512))
testDense(dense)
testDense([...dense].reverse())
testDense(dense.map((b,i)=>i===57?{...b,link:4}:b))
// CAD order and selection order can differ after restoring a world.
const ordered=dense.map((b,i)=>({...b,cadOrder:i%41}))
const inOrder=checkPatch(ordered)
inOrder(ordered.map((b,i)=>i===111?{...b,color:16}:b))
inOrder([...ordered].reverse())
inOrder(ordered.slice(0,255))
inOrder(ordered.slice(0,256))
assert(reused>=50,'Local edits must retain unrelated stud lists')
console.log('Cached stud masks, overlays and contact order matched',passes,'full rebuilds, reusing contacts in',reused)

// An edit can move a leaf between distant stacks. Compare incremental
// queries to fresh trees and keep querying the original after eviction.
let indexed=dense
const original=nearby(indexed)
const retained=dense.slice(0,24).map(b=>original(b))
let visits=0
for(let step=0;step<96;step++){
 const updated=indexed.slice()
 for(let j=0;j<1+step%4;j++){
  const i=next(updated.length)
  const earlier=updated[i]
  const pos=step%5===0?earlier.pos.slice():[40+next(78),next(6)*.4,90+next(88)]
  updated[i]=step%11===0?make(road,pos):{...earlier,pos,rot:next(4)}
 }
 const find=nearby(updated,indexed)
 const full=nearby(updated.slice())
 assert.equal(find.raised,full.raised)
 for(const b of [random(),updated[next(updated.length)],indexed[next(indexed.length)],dense[step]]){
  assert.deepEqual(find(b),full(b))
  visits++
 }
 const box=[next(200),0,next(160)]
 const top=box.map(v=>v+20)
 assert.deepEqual(find.region(box,top),full.region(box,top))
 indexed=updated
}
for(const [i,expected]of retained.entries())assert.deepEqual(original(dense[i]),expected)
console.log('Refitted bounds matched',visits,'piece searches and 96 region queries across edits')


