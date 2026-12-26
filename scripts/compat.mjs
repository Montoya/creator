import {Editor} from '../src/editor.js'
import {readFileSync,writeFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {strict as assert} from 'node:assert'
import {install,startViewer,lib,world,make,spec,sub,bounds,expand,walk} from '../src/data.js'
import {installTemplates,readLca,writeLca,sceneFromLca,unwrap,wrap} from '../src/lca.js'
import {restorePieces,readBackup} from '../src/backup.js'
import {allocateParts,catalogueWorld,loadWorldSlots,occupiedSlots,viewHandle} from '../src/handles.js'

const load=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(load('library'))
const native=load('native')
installTemplates(native)
const comparable=node=>JSON.parse(JSON.stringify(node,(key,value)=>key==='record'||key==='fieldOrder'?undefined:value))
let count=0
for(const [key,root]of Object.entries(lib.catalog)){
 if(key==='start')continue
 const file=readFileSync('analysis/game/content/'+key+'.lca')
 const tree=readLca(file)
 assert.deepEqual(comparable(tree),comparable(root),key)
 const parts=Array.from(walk(root))
 for(const [i,n]of Array.from(walk(tree)).entries()){
  const d=n.sourceRecord
  const order=Object.keys(d).sort((a,b)=>d[a].byteOffset-d[b].byteOffset).map(Number)
  const template=parts[i]
  const planned=template.fieldOrder??native.objects[template.record].order
  assert.deepEqual(order,planned.filter(k=>k!==1||d[1]),key+' attribute order '+i)
 }
 assert.deepEqual(unwrap(wrap(unwrap(file))),unwrap(file))
 count++
}
assert.equal(count,533)
console.log('Matched all',count,'native files to the independently extracted catalogue.')
const behaviours=item=>spec(item.key).parts.map(n=>lib.riders[n.record]||lib.versions[n.record]||
 lib.mechanisms[n.record]?.[0]||(lib.chassis[n.record]?'chassis':n.script?'script':''))
const cases=['start',...Object.keys(lib.catalog).filter(k=>/^(world|myworlds)\//.test(k))]
for(const key of cases){
 const items=world(key)
 const file=writeLca(items)
 const {world:isWorld,model}=sceneFromLca(file)
 assert(isWorld)
 assert.equal(model.length,items.length)
 for(const [i,b] of model.entries()){
  const prev=items[i]
  assert.deepEqual(b.pos,prev.pos,key)
  assert.deepEqual(spec(b.key).size,spec(prev.key).size)
  assert.equal(spec(b.key).kind,spec(prev.key).kind)
  assert.equal(spec(b.key).parts.length,spec(prev.key).parts.length)
  assert.deepEqual(behaviours(b),behaviours(prev),key+' object '+i)
 }
 const nodes=[...walk(readLca(file))]
 const ids=new Set(nodes.map(n=>n.id))
 assert.equal(ids.size,nodes.length)
 for(const n of nodes){
  const lod=n.sourceRecord[4]
  if(lod)for(let p=8;p<lod.length;p+=10){
   const target=lod[p]+lod[p+1]*256
   if(target)assert(ids.has(target),key+' object '+n.id+' has missing level of detail '+target)
  }
 }
 if(key==='start'){
  writeFileSync('analysis/web-start.lca',file)
  const corrupt=file.slice()
  corrupt[92]^=1
  assert.throws(()=>readLca(corrupt),/damaged/)
  assert.throws(()=>readLca(file.slice(0,5000)),/damaged/)
 }
}
console.log('Reopened',cases.length,'worlds. Rejected corrupt and truncated files.')
{
 const original=world()
 const save=items=>sceneFromLca(writeLca(items)).model
 const parents=model=>model.flatMap((b,i)=>b.savedAssembly?[[i,b.savedAssembly.children.length]]:[])
 const layout=[[25,14],[39,2],[41,12],[53,31],[84,5]]
 const reopened=save(original)
 assert.deepEqual(parents(reopened),layout)
 const backup=restorePieces(JSON.parse(JSON.stringify(reopened)))
 assert.deepEqual(parents(backup),layout)
 assert.deepEqual(parents(save(backup)),layout)
 for(const edit of ['move','turn','delete']){
  const changed=backup.slice()
  const b=changed[43]
  if(edit==='move')changed[43]={...b,pos:[100,8,120]}
  else if(edit==='turn')changed[43]={...b,rot:1}
  else changed.splice(43,1)
  const loaded=save(changed)
  assert.equal(parents(loaded).length,4)
  assert.equal(loaded.length,changed.length)
  // An explicit false keeps the first child of a dismantled assembly
  // from silently taking the parent of its matched catalogue entry.
  assert.equal(loaded[41].savedAssembly,false)
  const next=save(restorePieces(JSON.parse(JSON.stringify(loaded))))
  assert.deepEqual(parents(next),parents(loaded))
  assert.equal(next[41].savedAssembly,false)
  assert.deepEqual(next.map(b=>b.pos),loaded.map(b=>b.pos))
  assert.deepEqual(loaded.map(b=>b.pos),changed.map(b=>b.pos))
 }
 const corrupt=JSON.parse(JSON.stringify(backup))
 corrupt[41].savedAssembly.children[0].pos[1]='bad'
 assert.throws(()=>restorePieces(corrupt),/Invalid browser backup/)
 console.log('Five saved parents, browser backup, moved, turned and deleted assembly members passed')
}
// Equal bounding boxes do not imply equal mechanisms. Check the script
// families and relocated child references after all four quarter turns.
let interactive=0
const actions=items=>items.flatMap(b=>spec(b.key).parts.map(n=>lib.mechanisms[n.record]?.[0]).filter(Boolean))
for(const key of Object.keys(lib.catalog)){
 if(/^(start$|world\/|myworlds\/)/.test(key)||!actions([make(key)]).length)continue
 for(let q=0;q<4;q++){
  const parts=expand(make(key,[0,0,0],q))
  const {model}=sceneFromLca(writeLca(parts,true))
  assert.deepEqual(actions(model),actions(parts),key+' turn '+q)
  for(const item of model){
   const {parts}=spec(item.key)
   const ids=new Set(parts.map(node=>node.templateId??node.id))
   for(const node of parts){
    const entry=lib.mechanisms[node.record]
    if(!entry)continue
    for(const [op,arg] of lib.scl.programs[entry[1]].code){
     if(op===239&&arg&&!lib.systems[arg]&&arg!==1026&&arg!==1123)assert(ids.has(arg),key+' target '+arg)
    }
   }
  }
  interactive++
 }
}
assert.equal(interactive,216)
console.log(interactive,'native model saves retained their moving parts')
let riders=0
for(const key of Object.keys(lib.catalog)){
 if(/^(start$|world\/|myworlds\/)/.test(key)||!spec(key).parts.some(n=>lib.riders[n.record]||lib.versions[n.record]))continue
 for(let q=0;q<4;q++){
  const b=make(key,[0,0,0],q)
  if(spec(key).controller?.kind==='minifig_driver')b.changes={HEADGEAR:3,FACE:2}
  const items=expand(b)
  const {model}=sceneFromLca(writeLca(items,true))
  assert.deepEqual(model.map(behaviours),items.map(behaviours),key+' turn '+q)
  riders++
 }
}
assert(riders>=16)
console.log('Retained rider, face, aerial and motor programs across',riders,'model variants')
const models=['bricks/00020403_l300100','action/010_camera','action/900_catapult','models/6327-turbo car','minifig/minifig_0']
let rotated=0
for(const key of models)for(let q=0;q<4;q++){
 const b=make(key,[0,0,0],q)
 if(key.startsWith('bricks'))b.color=2
 if(key.startsWith('minifig'))b.changes={TYPE:2,SEATED:true,FACE:5,HEADGEAR:3}
 const items=expand(b)
 const {world:isWorld,model}=sceneFromLca(writeLca(items,true))
 assert(!isWorld)
 assert.deepEqual(bounds(model).size.map(v=>Math.round(v*80)),bounds(items).size.map(v=>Math.round(v*80)))
 const again=sceneFromLca(writeLca(model,true))
 assert.deepEqual(bounds(again.model).size.map(v=>Math.round(v*80)),bounds(items).size.map(v=>Math.round(v*80)))
 if(b.changes)for(const [key,value]of Object.entries(b.changes))assert.equal(spec(model[0].key).controller.props[key],value)
 rotated++
}
console.log('Round-tripped',rotated,'model variants including edited faces and rotated parts.')

// Cycle every changeable catalogue part and read its new colour back from
// the actual exported WLD colour lists, in each of the four orientations.
import {recolour} from '../src/commands.js'
import {defaultColour,colourProfile,paintOf} from '../src/colours.js'
let colours=0,paintedBodies=0
for(const key of [...lib.categories.bricks,...lib.categories.transport,...lib.categories.action]){
 const {root,allowed}=spec(key)
 assert(allowed.length,key+' has no colour rules')
 const {parts}=colourProfile(root)
 if(!parts.some(p=>p.choices.size>1))continue
 for(let q=0;q<4;q++){
  const b=make(key,[0,0,0],q)
  const result=recolour([b])
  assert(result,key)
  const [m]=result
  const [back]=sceneFromLca(writeLca(result,true)).model
  // CAD can report a fixed hinge as the primary component. Verify
  // the colours of every component, including the moving panel.
  const saved=colourProfile(spec(back.key).root).byPath
  const before=paintedBodies
  for(const [path,part]of colourProfile(root).byPath){
   const current=saved.get(path).current
   // A pivot with a COL mask but no paintable faces has no private
   // face bytes to change. Its default comes back on the next load.
   if(!part.matched)assert.equal([key,part.id].join(':'),'bricks/13010415_doornoframe:3')
   const expected=part.matched?paintOf(m,part)??part.current:part.current
   assert.equal(current,expected,key+' '+path)
   if(current!==part.current)paintedBodies++
  }
  assert(paintedBodies>before,key)
  colours++
 }
}
const yellow='bricks/00020403_l300100'
const blue={...make(yellow,[2,0,0]),color:2}
const cycled=recolour([blue,make(yellow)],null,-1)
// Unlink puts the last manually added brick first in the group.
assert.deepEqual(cycled.map(defaultColour),[20,20])
assert.deepEqual(recolour([make(yellow),blue],null,-1).map(defaultColour),[1,1])
const transparent=recolour([blue],19)
const clear=sceneFromLca(writeLca(transparent,true)).model
assert.equal(defaultColour(clear[0]),19)
const decals=b=>spec(b.key).parts.flatMap(n=>Object.values(n.tex||{}).map(([i])=>i))
assert(decals(clear[0]).some(n=>(n&0x7000)===0x7000))
const red=sceneFromLca(writeLca(recolour(clear,1),true)).model[0]
assert.equal(defaultColour(red),1)
assert(decals(red).every(n=>n>0&&(n&0x7000)!==0x7000))
assert.equal(recolour([make('bricks/20111128_palmtree')]),undefined)
assert.equal(recolour([make('minifig/minifig_0')],2),undefined)
console.log('Matched',colours,'colour and rotation variants, reversed a group and restored clear plastic decals.')

// Slider extremes, reverse spin and percent fields must survive a native
// file round-trip, even if a property belongs to a nested controller.
import {periodAt,periodPercent,sliderScale,vbRound} from '../src/percent.js'
import {properties} from '../src/figures.js'
for(const large of [false,true])for(const blue of [false,true]){
 const slider=sliderScale(blue,large)
 assert(slider.toX(100)<slider.width)
 for(let i=0;i<=100;i++){
  assert.equal(slider.fromX(slider.toX(i)),i)
  assert.equal(periodPercent(periodAt(i)),i)
 }
}
assert.deepEqual([0,.5,1.5,2.5,3.5,4].map(vbRound),[0,0,2,2,4,4])
let settings=0
for(const i of [0,1,25,33,45,49,50,51,75,99,100]){
 const path={'PATH LENGTH':i,'PATH WIDTH':100-i,'CORNER RADIUS':i,ORIENTATION:i}
 for(const [key,changes] of [
  ['action/990_destructa',{STRENGTH:i}],
  ['action/400_040403_l9260',{Mode:3,Period:periodAt(i),Phase:i/100,AutoRMin:i,AutoRRange:-i||0}],
  ['minifig/minifig_0',{TYPE:3,SEATED:true,...path}],
  ['action/001_aerial',path],
  ['transport/18031810_motorbike',path],
 ]){
  const item={...make(key,[0,0,0],i%4),changes}
  const [back]=sceneFromLca(writeLca([item],true)).model
  const props=properties(back)
  for(const [name,v]of Object.entries(changes)){
   assert(typeof v==='number'?Math.abs(props[name]-v)<.00001:props[name]===v,key+' '+name+' '+props[name]+' != '+v)
  }
  settings++
 }
}
console.log('Reopened',settings,'configured Destructa, hinge, figure, aerial and motorbike models.')

// A fresh viewer loads the file before disposing of the old world.
// Run this last because the initialization updates the live catalogue.
startViewer()
// LoadWorld's traversal order is different from the CAD contact
// list. The two orders must survive an ordinary browser relaunch.
for(const [index,key]of [...lib.categories.world,...lib.categories.myworlds].entries()){
 const parts=catalogueWorld(key)
 const canonical=world(key)
 assert.deepEqual(parts.slice().sort((a,b)=>a.cadOrder-b.cadOrder).map(b=>b.key),canonical.map(b=>b.key))
 // Importing that same LCA through My Toy Box must retain both the
 // scene order and the order in which the CAD code creates vehicles.
 const imported=sceneFromLca(readFileSync('analysis/game/content/'+key+'.lca')).model
 const ranks=items=>items.map(b=>[b.viewerSlot,b.cadOrder])
 assert.deepEqual(ranks(imported),ranks(parts),key+' file import')
 const resumed=readBackup(JSON.stringify({version:1,model:imported}))
 assert.deepEqual(ranks(resumed.model),ranks(parts),key+' resumed import')
 const saved=writeLca(parts,false,{lastImport:key})
 const restored=readBackup(JSON.stringify({version:1,model:parts,lastImport:key}))
 assert.deepEqual(writeLca(restored.model,false,restored),saved,key+' autosave')
 const all=Array.from(walk(readLca(saved)))
 assert.equal(all.length,Array.from(walk(lib.catalog[key])).length,key)
 assert.equal(new Set(all.map(n=>n.id)).size,all.length)
 assert.deepEqual(all.slice(0,4).map(n=>n.id),[5,790,791,792])
 const image=Buffer.from(unwrap(saved))
 assert.equal(image.readUInt16LE(256),index===8?4:3)
 if(index===8){
  assert.equal(image.toString('ascii',258,270),'NOTNAMED.SPR')
  const start=image.readUInt32LE(272)
  assert.equal(image.toString('ascii',start+244,start+248),'SPRT')
 }
}
console.log('All catalogue worlds retained their CAD order, object handles and section layout through a browser backup.')
{
 // Re-open Target while another copy is still live. The incoming
 // objects and the original travelling projectile keep separate
 // identities, including after a JSON backup and a second SaveWorld.
 const key='myworlds/u0001-target'
 const primary=loadWorldSlots(catalogueWorld(key),world('start'))
 assert(!primary.some(b=>b.liveSlots))
 const reserve=occupiedSlots(primary)
 const second=loadWorldSlots(catalogueWorld(key),primary)
 const slots=occupiedSlots(second)
 assert.equal(slots.size,reserve.size)
 for(const slot of slots)assert(!reserve.has(slot))
 const round=second.find(b=>spec(b.key).root.props?.LAUNCH===0)
 assert(round)
 assert.notEqual(viewHandle(round),2744)
 const saved=writeLca(second,false,{lastImport:key})
 const ids=Array.from(walk(readLca(saved)),n=>n.id)
 assert.equal(ids.length,687)
 assert.equal(new Set(ids).size,ids.length)
 assert(ids.includes(viewHandle(round)))
 const restored=readBackup(JSON.stringify({version:1,model:second,lastImport:key}))
 assert.deepEqual(writeLca(restored.model,false,restored),saved)
 const head=second.find(b=>b.savedAssembly?.liveSlot!=null)
 assert(head)
 for(const liveSlot of [1,32768,1.5,'3']){
  const savedAssembly={...head.savedAssembly,liveSlot}
  assert.throws(()=>restorePieces([{...head,savedAssembly}]),/Invalid browser backup/)
 }
 const body=spec(round.key).root.id
 assert.deepEqual(restorePieces([{...round,consumed:[body]}])[0].consumed,[body])
 for(const consumed of [[-1],[body,body],[body+.5],['1'],{},true]){
  assert.throws(()=>restorePieces([{...round,consumed}]),/Invalid browser backup/)
 }
 console.log('Repeated Target loads preserved independent handles and consumed triggers.')
}
const beginning=writeLca(world('start'))
const loaded=sceneFromLca(beginning).model
const backup=JSON.parse(JSON.stringify(loaded))
const restored=restorePieces(backup)
const again=writeLca(restored)
assert.deepEqual(again,writeLca(loaded))
const sparse=Array.from(walk(readLca(again)),n=>n.id)
assert.equal(sparse.length,1194)
assert.deepEqual(sparse.slice(0,7),[5,790,791,792,824,827,830])
assert.equal(sparse.at(-1),3430)
assert.equal(new Set(sparse).size,sparse.length)
assert.deepEqual(sparse,sparse.slice().sort((a,b)=>a-b))
assert.deepEqual(loaded.flatMap(b=>Object.values(b.viewerLabels||{})).sort(),[2266,2377])
const doubled=Array.from(walk(readLca(writeLca([...restored,...loaded]))),n=>n.id)
assert.equal(doubled.length,2*sparse.length-1)
assert.equal(new Set(doubled).size,doubled.length)
for(const fields of [
 {viewerSlot:1},{viewerSlot:1e9},{viewerSlot:3.5},{viewerLabels:[0]},
 {viewerLabels:{0:'2266'}},{viewerLabels:{key:2266}}
])assert.throws(()=>restorePieces([{...backup.at(-1),...fields}]),/Invalid browser backup/)
console.log('Preserved loaded object slots and local labels through a browser backup and a second export.')

// LoadBrick differs from LoadWorld because the incoming root is
// itself a permanent object.
{
 const key='bricks/00020203_l300300'
 const a=make(key,[65,0,118]),b=make(key,[56,0,129])
 allocateParts([], [a])
 allocateParts([a],[b])
 const c={...b,id:b.id+1,pos:[56,1.2,129]}
 allocateParts([a,b],[c])
 assert.deepEqual([a.liveSlots,b.liveSlots,c.liveSlots],[[0,1,2],[3,4,5],[6,7,8]])
 const model=[c,b,a]
 const scene=writeLca(model,false,{lastImport:key})
 assert.deepEqual(Array.from(walk(readLca(scene)),n=>n.id),[836,5,789,790,791,792,824,827,830,833])
 const image=Buffer.from(unwrap(scene))
 assert.deepEqual([271,293,315].map(i=>image[i]),[18,95,2])
 for(const name of [' L 300300',' L 300300[791]',' L 300300[827]'])assert(image.includes(name+'\0'))
 // SaveStruct keeps the names assigned in the full scene even
 // when the first copy is outside the exported selection.
 const exported=b=>Buffer.from(unwrap(writeLca([b],true,{lastImport:key,scene:model})))
 assert(exported(a).includes(' L 300300\0'))
 assert(exported(b).includes(' L 300300[791]\0'))
 assert(exported(c).includes(' L 300300[827]\0'))
 const restored=readBackup(JSON.stringify({version:1,lastImport:key,model}))
 assert.deepEqual(writeLca(restored.model,false,restored),scene)
 const body=spec(key).parts[1].id
 const marked=writeLca(model,false,{lastImport:key,hits:new Map([[a.id,new Set([body])]])})
 const copy=restorePieces([{...c},b,{...a,hitIds:[body]}])
 assert.notDeepEqual(marked,scene)
 assert.deepEqual(writeLca(copy,false,{lastImport:key}),marked)
 // The primary and secondary triggers are independent. A right lift
 // can leave bit 13 on the body with the primary click still present.
 const lifted=restorePieces([c,b,{...a,hitIds:[body],rightTriggers:{[body]:true}}])
 const raised=writeLca(lifted,false,{lastImport:key})
 const triggers=data=>Array.from(walk(readLca(data)),n=>n.flags?.[4]??0)
 assert.deepEqual(triggers(marked),[0,0,1,0,0,0,0,0,0,0])
 assert.deepEqual(triggers(raised),[0,0,0x2001,0,0,0,0,0,0,0])
 assert.deepEqual(writeLca(restorePieces(lifted),false,{lastImport:key}),raised)
 lifted[2].rightTriggers[body]=false
 assert.deepEqual(writeLca(lifted,false,{lastImport:key}),marked)
 for(const rightTriggers of [[false],{[body]:2},{65536:true},{'01':true}]){
  assert.throws(()=>restorePieces([{...a,rightTriggers}]),/Invalid browser backup/)
 }
 const order='3,1,-2,4,6|2,3,1,5,7'
 const cover='3,1,-2,4,6,0|2,3,1,5,7,1'
 const masks={studOrder:{[body]:order},studCovers:{[body]:[false,cover]}}
 const [maskCopy]=restorePieces([{...a,...masks}])
 for(const key of Object.keys(masks))assert.deepEqual(maskCopy[key],masks[key])
 for(const studOrder of [[false],{[body]:7},{[body]:cover},{[body]:'|1'},{65536:order}]){
  assert.throws(()=>restorePieces([{...a,studOrder}]),/Invalid browser backup/)
 }
 for(const studCovers of [[],{[body]:[0,cover]},{[body]:[true,order]},{[body]:[true,'|']},{65536:[true,cover]}]){
  assert.throws(()=>restorePieces([{...a,studCovers}]),/Invalid browser backup/)
 }
 const recovered=restorePieces([c,b,{...a,hitIds:[11,body,14,24]}])
 assert.deepEqual(recovered[2].hitIds,[body])
 assert.deepEqual(writeLca(recovered,false,{lastImport:key}),marked)
 assert.equal(restorePieces([{...a,hitIds:[11]}])[0].hitIds,undefined)
 for(const hitIds of [[-1],[65536],[65534],[body,body],{},[body+.5]]){
  assert.throws(()=>restorePieces([{...a,hitIds}]),/Invalid browser backup/)
 }
 for(const liveSlots of [[1.5,2,3],[0,1,1],[0,2],[-1,2,3],[0,1,65536],{}]){
  assert.throws(()=>restorePieces([{...a,liveSlots}]),/Invalid browser backup/)
 }
 const held=make('minifig/minifig_0')
 const previous=occupiedSlots(loaded)
 allocateParts(loaded,[held])
 assert.equal(held.liveSlots.length,37)
 assert.deepEqual(held.liveSlots.slice(0,2),[0,1])
 assert(held.liveSlots.every(n=>!previous.has(n)))
 console.log('New objects, copies, duplicate names, sparse slots and save directory preserved.')
}

// Copy a 2 × 2 brick, select and remove the lower one, then copy
// the upper one again. The deleted hierarchy occupies three viewer
// handles until its undo entry is released.
{
 const ed=new Editor({sync(){}},{play(){},pair(){}},{async store(){}})
 const low=make('bricks/00020203_l300300',[65,0,118])
 allocateParts(ed.savedPieces,[low])
 ed.assembly.insert([low.id])
 ed.commit([...ed.model,low],[low.id])
 ed.copy()
 const high=ed.selected[0]
 ed.select(low,false)
 ed.remove()
 ed.select(high,false)
 const selected=()=>Buffer.from(unwrap(writeLca(ed.savedSelection,true,{scene:ed.savedPieces,detached:ed.detached})))
 assert.deepEqual(ed.detached.map(b=>b.liveSlots),[[0,1,2]])
 assert(selected().includes(' L 300300[791]\0'))
 ed.copy()
 assert.deepEqual(ed.selected[0].liveSlots,[6,7,8])
 assert(selected().includes(' L 300300[827]\0'))
 const root=readLca(writeLca(ed.savedPieces,false,{detached:ed.detached}))
 assert.equal(root.id,836)
 assert.equal(Array.from(walk(root)).length,1200)
 ed.restoreEdit(true)
 assert.deepEqual(ed.detached.map(b=>b.liveSlots),[[0,1,2],[6,7,8]])
 ed.restoreEdit(true)
 ed.restoreEdit(true)
 assert.deepEqual(ed.detached.map(b=>b.liveSlots),[[6,7,8]])
 assert.deepEqual(ed.selected[0].liveSlots,[0,1,2])
 ed.restoreEdit(false)
 ed.restoreEdit(false)
 ed.restoreEdit(false)
 assert.deepEqual(ed.detached.map(b=>b.liveSlots),[[0,1,2]])
 assert(selected().includes(' L 300300[827]\0'))
 ed.replaceWorld(world(),'start')
 assert.equal(ed.detached.length,0)
 console.log('Undo bin retained object numbers and labels through deletion, copying and Redo.')
}
