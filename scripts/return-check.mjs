// Compare the completed CAD graph, including the pieces hidden inside
// vehicles while running. The fixture records LegoMode(1), LegoMode(0)
// through the embedded DLL without letting any simulation time elapse.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,world,spec,unit,origin,assemblyOf,sub,sum,scale} from '../src/data.js'
import {SelectionOrder} from '../src/selection-order.js'
import {restorePieces} from '../src/backup.js'
import {scriptRandom} from '../src/random.js'
import {makeApp} from './test-play.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const expected=JSON.parse(readFileSync('analysis/cad/return-build.json'))
const key=b=>spec(b.key).root.id
let count=0,groups=0,roots=0
function compare(list,reference,name){
 let index=0
 for(const [id,flags,transform,turn,children]of reference){
  const first=list[index]
  const group=assemblyOf(first)
  const tag=name+' root '+id
  if((flags&6)!==4){
   assert.equal(key(first),id,tag)
   index++
   continue
  }
  const pos=sub(sum(origin,scale(first.pos,unit).map(Math.round)),group.children[0].pos)
  assert.deepEqual([...group.size,...pos],transform,tag)
  assert.deepEqual(group.pivot||[],turn.slice(3),tag)
  assert.equal(group.children.length,children.length,tag)
  for(const [i,child]of children.entries()){
   assert.equal(key(list[index++]),child[0],tag)
   assert.deepEqual(group.children[i].pos,child[2].slice(3),tag)
  }
 }
 assert.equal(index,list.length,name)
}
for(const [name,tree]of Object.entries(expected)){
 const items=world(name)
 const {play,app:{ed}}=makeApp(items)
 const assembly=ed.assembly=new SelectionOrder()
 ed.savedModel=items
 play.stop()
 assert.equal(ed.model,ed.savedModel)
 const saved=assembly.save(ed.model)
 compare(saved,tree,name)
 compare(restorePieces(JSON.parse(JSON.stringify(saved))),tree,name+' restored')
 count+=items.length
 roots+=tree.length
 groups+=tree.filter(e=>(e[1]&6)===4).length
}
console.log(Object.keys(expected).length,'worlds returned to Build,',count,'pieces,',roots,'roots and',groups,'parents, with autosave')

scriptRandom.seed(16)
const items=world('start')
const {play,app:{ed}}=makeApp(items)
const assembly=ed.assembly=new SelectionOrder()
for(let i=0;i<80;i++)play.step()
const actors=play.units.filter(a=>a.movable&&!a.walker)
assert.equal(actors.length,4)
assert.equal(actors.filter(a=>a.runtime.program.waited).length,1)
for(let i=80;i<400;i++)play.step()
const fragments=play.explosives.fragments
assert.equal(fragments.returned.length,12)
assert.equal(fragments.active.length,0)
const released=fragments.returned.slice().reverse()
play.stop()
const saved=assembly.save(ed.model)
assert.deepEqual(saved.slice(0,released.length).map(b=>b.id),released)
assert.deepEqual(saved.map(b=>b.id).sort(),items.map(b=>b.id).sort())
assert.deepEqual(saved.filter(b=>b.savedAssembly).map(b=>b.savedAssembly.children.length),[14,2,14,31])
console.log('Twelve fragments restored in reverse landing order, both unhit vehicles retained')
