// Use observations from the unmodified WLD, CAD and script interpreter.
// No catalogue expectations or camera transforms are computed in Python.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,lib,world,spec} from '../src/data.js'
import {graph} from '../src/structure.js'
import {mount} from '../src/viewpoint.js'
import {rotateJoint} from '../src/hinges.js'
import {compareTree} from './scene-order.mjs'
import {makeApp} from './test-play.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const refs=JSON.parse(readFileSync('analysis/cad/play-reference.json'))
assert.deepEqual(Object.keys(refs),['start',...lib.categories.world,...lib.categories.myworlds])
let connections=0,previews=0,poses=0,blocked=0,groups=0,sections=0
for(const [key,w] of Object.entries(refs)){
 const scene=world(key)
 const items=scene.filter(b=>!spec(b.key).scenery)
 const head=b=>spec(b.key).root.id
 const idx=new Map(items.flatMap(b=>spec(b.key).parts.map(n=>[n.id,b])))
 const net=graph(items)
 const edges=new Map(items.map(b=>[b,new Set()]))
 for(const [id,,,,,,,,,above]of w.records.slice(1)){
  const x=idx.get(id)
  if(!x)continue
  for(const b of above)if(idx.has(b)&&idx.get(b)!==x)edges.get(x).add(idx.get(b))
 }
 for(const b of items){
  assert.deepEqual(new Set([...net.get(b).above].map(head)),new Set([...edges.get(b)].map(head)),key+' contacts at '+head(b))
  connections+=edges.get(b).size
 }
 const {play}=makeApp(scene)
 const ids=new Set(items.map(head))
 const members=r=>ids.has(r[0])?[r[0]]:r[4].flatMap(members)
 const expected=w.assemblies.map(members).filter(a=>a.length)
 assert.deepEqual(play.tree.map(e=>e.parts.map(p=>head(p.b))),expected,key+' CAD groups')
 groups+=expected.length
 for(const a of play.units)if(a.runtime?.chassis){
  const rt=a.runtime
  const tree=w.assemblies.find(r=>r[0]===head(rt.chassis.base.b))
  for(const [i,section]of rt.chassis.sections.entries()){
   const [id,,bounds,angles,children]=tree[4][i]
   assert.equal(section.node.id,id)
   assert.deepEqual([...section.size,...section.pos],bounds)
   assert.deepEqual(section.pivot,angles.slice(3))
   assert.deepEqual(section.children.map(n=>rt.body(n).node.id),children.map(r=>r[0]))
   sections+=children.length
  }
 }
 compareTree(play.scene,w.tree)
 const s=play.suite
 const id=n=>s.nodes.get(n)?.range?.node.id
 assert.equal(s.colourMask,w.events[0][1],key+' available detonators')
 assert.deepEqual(s.vm.locals[13].filter(Boolean).map(id),w.MINIFIGURES,key+' minifigures')
 assert.deepEqual(s.vm.locals[14].filter(Boolean).map(id),w.CAMERAS,key+' cameras')
 s.open()
 let click=0
 for(const [i,frames] of w.previews.entries()){
  if(i){play.t+=.6;s.scroll(1)}
  assert.equal(s.index,i)
  for(const [j,expected]of frames.entries()){
   const f=s.frames[3+j]
   const actual=[...f.offset,...f.rotation.map(d=>Math.round(d*65536/360)<<16>>16)]
   const label=key+' page '+i+' monitor '+j
   assert.deepEqual(actual,expected,label)
   const selected=s.select(j+1)
   assert.equal(selected?.eye.range.node.id,w.selected[click][0],label)
   const events=s.owner?[[5,s.owner.range?.node.id]]:[]
   assert.deepEqual([id(s.viewpoint.ATTACHED),...events,[4,s.selectionType]],w.selected[click++],label)
   s.list['DISPLAY VIEWPOINTS']=2
   s.viewpoint.ATTACHED=0
   previews++
  }
 }
 assert.equal(click,w.selected.length)
 if(w.articulated){
  const [lensId,data]=w.articulated
  const actor=play.units.find(a=>a.eye.range.node.id===lensId)
  for(const [turn,expected]of data){
   if(turn.length){
    const [oid,axis,requested,accepted]=turn
    const {pose,c}=play.hinges.joints.find(j=>j.c.range.node.id===oid)
    assert.equal(c.props.Axis,axis)
    c.angle=requested
    rotateJoint(pose,c)
    play.space.refresh()
    play.hinges.update()
    assert.equal((c.angle+360)%360,(accepted+360)%360,key+' hinge '+oid+' at '+requested)
    if((requested+360)%360!==(accepted+360)%360)blocked++
   }
   const lens=mount(actor)
   assert.deepEqual([lens.absolute,lens.pivot,lens.angles],expected,key+' lens '+lensId)
   poses++
  }
 }
 play.stop()
}
console.log(connections,'connections,',groups,'CAD groups,',sections,'section members,',previews,'monitor previews and selections,',poses,'camera poses including',blocked,'blocked turns')
