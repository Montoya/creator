// script_variants.py supplies the differences found by compiling each
// original. Check the resolved scene after the real Build to Play handoff.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,startViewer,isWorld,world,expand,make} from '../src/data.js'
import {makeApp} from './test-play.mjs'

const {sites,changes}=JSON.parse(readFileSync(0))
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
startViewer()
let figures=0,actions=0,handles=0,links=0
const seen=new Set()
for(const [asset,rows] of Object.entries(sites)){
 const items=isWorld(asset)?world(asset):expand(make(asset,[75,0,150]))
 const {play}=makeApp(items)
 const assigned=new Set()
 for(const [id,key] of rows){
  const {names:[name],initial,operands}=changes[key]
  const label=asset+' #'+id+' '+name
  seen.add(key)
  if(name==='minifigure'){
   // The viewer resets nActive and rebuilds PART and CONTROL from the
   // figure's own children. Check both saved links and zeroed templates.
   const v=play.units.find(a=>a.runtime?.driver.node.id===id)?.runtime
   assert.equal(v?.figure.name,name,label)
   const {locals}=v.figure
   const props=v.objects[v.driver.id]
   const children=v.driver.node.children.map(n=>n.id)
   assert.deepEqual(locals.slice(0,4),[props.SEATED,props.TYPE,1,props.HEADGEAR],label)
   for(const [slot,first,last]of [[32,3,13],[39,0,3]]){
    const [,field,[,original]]=initial.find(([i])=>i===slot)
    const ids=locals[slot].map(h=>v.body(h).node.id)
    assert.deepEqual(ids,children.slice(first,last),label+' '+field)
    if(original.some(Boolean))assert.deepEqual(ids,original,label)
    links+=ids.length
   }
   figures++
   continue
  }
  const c=[...play.poses.values()].flatMap(p=>p.controls).find(c=>
   c.runtime?.script?.name===name&&(c.runtime.anchor?.node??c.range.node).id===id)
  assert.ok(c,label)
  assert.ok(!assigned.has(c.runtime),label)
  assigned.add(c.runtime)
  actions++
  const r=c.runtime
  if(name==='mug'||name==='pizza'){
   // The opening model is already initialised. Resetting the local on
   // load must produce the same visible slices and full liquid height.
   assert.deepEqual(initial,[[0,'v0',[96,1],[96,0]]],label)
   assert.equal(r.script.locals[0],1,label)
   for(const [i,child] of r.children.entries()){
    assert.equal(r.script.host['vis?'](2+i),+(name==='mug'||i===0),label)
    assert.equal(child.node.flags[3]&32768,child.hidden?32768:0,label)
   }
   if(name==='mug')assert.equal(r.heights[0],r.children[0].node.size[1],label)
   continue
  }
  assert.ok(operands.length,label)
  for(const [offset,op,[original],[local]]of operands){
   assert.equal(op,'#',label)
   // The radar host turns the dish. Launcher hosts number the children
   // from two, including invisible children omitted by the renderer.
   const child=name==='miniradar'?c.joint:r.parts.find(p=>p.key===local)?.range
   if(name==='miniradar')assert.equal(local,5,label)
   assert.equal(child?.node.id,original,label+' at '+offset)
   handles++
  }
 }
 play.stop()
}
assert.equal(seen.size,14)
assert.deepEqual([figures,links,actions,handles],[111,1443,9,16])
console.log('14 script variants,',figures,'figures,',links,'part and controller links,',actions,'actions and',handles,'literal object references passed')
