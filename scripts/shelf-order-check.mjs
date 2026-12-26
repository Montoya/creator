// A local shelf card keeps the user's original editable instances.
// Compare its metadata against saving and opening a full Creator file,
// then compare a second SaveWorld with two different worlds resident.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,startViewer,isWorld,spec,make,world,walk,assemblyOf,expand} from '../src/data.js'
import {cabinetWorld} from './cabinet-world.mjs'
import {paintedWorld} from './painted-world.mjs'
import {shelfPieces} from '../src/shelf.js'
import {SelectionOrder} from '../src/selection-order.js'
import {catalogueWorld,loadWorldSlots,viewHandle,occupiedSlots,allocateParts} from '../src/handles.js'
import {restorePieces} from '../src/backup.js'
import {installTemplates,sceneFromLca,shelfWorld,writeLca,readLca,unwrap} from '../src/lca.js'

const load=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(load('library'))
startViewer()
installTemplates(load('native'))
const target='myworlds/u0001-target'
let worlds=0,parts=0,saves=0
function compare(key,items){
 const before=JSON.stringify(items)
 const card=JSON.stringify(shelfWorld(items))
 assert.equal(JSON.stringify(items),before,key+' changed the live model')
 const original=writeLca(items)
 const merged=new Map()
 for(const n of walk(readLca(original))){
  const group=lib.shapeGroups[n.shape]
  if(group!=null&&!merged.has(group))merged.set(group,n.shape)
 }
 for(const source of ['start',target]){
  const local=restorePieces(JSON.parse(card))
  for(const [i,b]of local.entries()){
   const {root,parts}=spec(items[i].key)
   const shape=n=>merged.get(lib.shapeGroups[n.shape])??n.shape
   if(parts.every(n=>shape(n)===n.shape))assert.equal(b.key,items[i].key)
   else{
    const expected=structuredClone(root)
    for(const n of walk(expected))if(n.shape!=null)n.shape=shape(n)
    assert.match(b.key,/^import\//)
    assert.deepEqual(b.definition,JSON.parse(JSON.stringify(expected)))
   }
  }
  const native=sceneFromLca(original).model
  assert.equal(local.length,native.length)
  const previous=catalogueWorld(source)
  loadWorldSlots(local,previous)
  loadWorldSlots(native,previous)
  const used=occupiedSlots(previous)
  for(const [i,b]of local.entries()){
   const t=native[i]
   assert.deepEqual(b.pos,t.pos,key)
   assert.equal(b.viewerSlot,t.viewerSlot,key)
   assert.equal(b.cadOrder,t.cadOrder,key)
   assert.deepEqual(b.viewerLabels,t.viewerLabels,key)
   assert.equal(b.savedAssembly?.viewerSlot,t.savedAssembly?.viewerSlot,key)
   assert.deepEqual(b.liveSlots,t.liveSlots,key)
   for(let j=0;j<spec(b.key).parts.length;j++){
    assert.equal(viewHandle(b,j),viewHandle(t,j),key+' '+i)
    if(b.liveSlots)assert(!used.has(b.liveSlots[j]),key+' reused a live slot')
   }
  }
  const a=writeLca(native),b=writeLca(local)
  assert.equal(a.length,b.length,key+' resave from '+source)
  assert.equal(a.findIndex((v,i)=>v!==b[i]),-1,key+' resave from '+source)
  saves++
 }
 worlds++
 parts+=items.length
}
for(const key of Object.keys(lib.catalog).filter(isWorld))compare(key,catalogueWorld(key))
assert.equal(worlds,12)
assert.equal(parts,1084)
console.log(worlds,'shelf worlds,',parts,'editable pieces and',saves,'exact resaves after loading from the opening scene and Target')

// Removing the head of an assembly must not reattach its siblings on
// import. Check this separately from removing a child and moving a head.
const beforeEdits=saves
for(const key of ['start','world/world_001',target]){
 const items=catalogueWorld(key)
 const head=items.findIndex(b=>assemblyOf(b)?.children?.length>1)
 assert(head>=0)
 const alter=(name,edit)=>compare(key+' '+name,items.map((b,i)=>i===head?{...b,...edit}:b))
 compare(key+' remove child',items.filter((_,i)=>i!==head+1))
 compare(key+' remove head',items.filter((_,i)=>i!==head))
 const [x,y,z]=items[head].pos
 alter('lift',{pos:[x,Math.round((y+1.2)*80)/80,z]})
 alter('paint',{color:7})
 alter('turn',{rot:1,turned:true})
 // LoadBrick wraps whole kits before they enter the current scene.
 for(const part of ['bricks/00020203_l300300','models/6327-turbo car','models/6324-trike and minifig']){
  const group=expand(make(part,[72,3.6,110],1))
  const assembly=new SelectionOrder()
  assembly.insert(group.map(b=>b.id),allocateParts(items,group))
  compare(key+' add '+part,assembly.save(items.concat(group)))
 }
 compare(key+' file',sceneFromLca(writeLca(items)).model)
}
assert.equal(saves-beforeEdits,54)
console.log(saves-beforeEdits,'exact resaves across 27 edit and import cases')

const doors=cabinetWorld()
compare('mixed doors',doors)
compare('mixed doors reversed',doors.reverse())
assert.equal(saves-beforeEdits,58)
console.log('Four mixed cupboard resaves retain merged shapes, settings and assembly links')

// With this CD's 1,193 opening objects resident, 10,154 three-node
// bricks reach the final available viewer handle. The next brick
// requires releasing the outgoing scene first. Both must still export.
const opening=world()
for(const count of [10154,10155]){
 const bricks=Array.from({length:count},(_,i)=>({
  ...make('bricks/00020203_l300300',[40+i%32*2,Math.floor(i/1024)*1.2,92+(i>>5)%32*2]),
  viewerSlot:2+3*(count-1-i)
 }))
 const next=loadWorldSlots(bricks,opening)
 assert.equal(next.some(b=>b.liveSlots),count>10154)
 const ids=Array.from(walk(readLca(writeLca(next))),n=>n.id)
 assert.equal(new Set(ids).size,1+3*count)
 assert.equal(Math.max(...ids),count===10154?32699:31509)
 assert(!ids.some(n=>n<1||n>=32700))
 const reloaded=restorePieces(JSON.parse(JSON.stringify(next)))
 assert.deepEqual(reloaded.map(b=>b.liveSlots),next.map(b=>b.liveSlots))
 console.log(count,'bricks, last viewer handle',Math.max(...ids),'with all',ids.length,'objects restored')
}

// A new model can reuse a low free object number. That cannot
// reorder the shapes that LoadWorld has already named (00460CB0).
const painted=paintedWorld()
const raw=writeLca(painted)
const first=sceneFromLca(raw).model
const saved=restorePieces(JSON.parse(JSON.stringify(shelfWorld(painted))))
const hornLabels=items=>{
 const data=Buffer.from(unwrap(writeLca(items))).toString('latin1')
 return [...data.matchAll(/L 396300 Horn(?: D[12])?\[(\d+)\]/g)].map(m=>Number(m[1]))
}
for(const pieces of [first,saved]){
 loadWorldSlots(pieces,world('start'))
 assert.deepEqual(hornLabels(pieces),[505,506,507])
 const source=pieces.find(b=>b.pos[0]===67&&b.pos[2]===115)
 const [copy]=restorePieces(JSON.parse(JSON.stringify(shelfPieces([source]))))
 copy.pos=[104,0,116]
 allocateParts(pieces,[copy])
 assert.equal(copy.liveSlots[0],0)
 pieces.push(copy)
 assert.deepEqual(hornLabels(pieces),[505,506,507])
}
console.log('Horn and both distance shapes kept their Windows names after inserting a saved door')
