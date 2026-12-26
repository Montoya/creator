// Exercise every mixed scene through two independent loaders. Rerun
// with --native to check the original CAD tree at the return to Build.
import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {unzipSync} from 'three/addons/libs/fflate.module.js'
import {catalogueDisplay,displayCount} from './catalogue-world.mjs'
import {install,startViewer,walk,spec} from '../src/data.js'
import {writeLca,installTemplates,readLca,sceneFromLca,shelfWorld} from '../src/lca.js'
import {restorePieces} from '../src/backup.js'
import {catalogueWorld,loadWorldSlots,viewHandle} from '../src/handles.js'
import {comparePlay} from './catalogue-tree.mjs'
import {returnTiming} from './catalogue-timing.mjs'
import {cadStream,scriptRandom,clockSeed} from '../src/random.js'
import {makeApp} from './test-play.mjs'
import {keyBinding} from '../src/input.js'
import {cameraWords} from '../src/numeric.js'
import {Editor} from '../src/editor.js'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
startViewer()

const settings=process.argv.includes('--settings')
const native=settings||process.argv.includes('--native')
const windows=native&&process.argv.includes('--windows')
const press=key=>keyBinding({code:key,key:key==='Space'?' ':key},true)
const road=[['ArrowUp'],['ArrowUp','ArrowRight'],['ArrowLeft'],['Space'],['ArrowDown'],['Space']]


// At 594,135 in the first world TriggerPickedObject sets a bit on
// surface 833. Mouse3D selects the adjacent brick 836. Both events
// were present before Play in the Windows recording.
function towerClick(model,ed){
 for(const brick of model){
  let k=0
  for(const node of walk(spec(brick.key).root)){
   if(viewHandle(brick,k++)!==833)continue
   ed.view.hit=()=>({brick,object:node.id})
   ed.trigger({clientX:594,clientY:135},0)
   return
  }
 }
 assert.fail('Missing tower at the recorded pointer position')
}

function compareFields(i,bytes){
 const expected=new Map(JSON.parse(readFileSync('analysis/cad/catalogue-return/'+i+'-settings.json'))
  .map(([id,flags,data,script])=>[id,[flags,data,script]]))
 let tables=0,active=0,total=0,scripts=0,bytesChecked=0
 for(const node of walk(readLca(bytes))){
  const [flags,encoded,digest]=expected.get(node.id)??[0,'',null]
  const name='scene '+i+' object '+node.id
  assert.equal(node.flags?.[4]??0,flags,name+' activation flags')
  const fields=Buffer.from(node.sourceRecord[31]??[])
  assert.equal(Buffer.compare(fields,Buffer.from(encoded,'base64')),0,name+' property table')
  const code=node.sourceRecord[6]
  assert.equal(code?createHash('sha256').update(code).digest('hex'):null,digest,name+' saved script')
  if(code){
   scripts++
   bytesChecked+=code.length
  }
  if(fields.length)tables++
  if(flags)active++
  total+=fields.length
  expected.delete(node.id)
 }
 assert.equal(expected.size,0,'Missing script or activation record in scene '+i)
 return [tables,active,total,scripts,bytesChecked]
}

function simulate(scene,model,samples=[],compare=false,tree){
 const previous=catalogueWorld('start')
 loadWorldSlots(model,previous)
 const [date,steps]=settings?returnTiming(scene):[]
 scriptRandom.seed(settings?clockSeed(date):139485744+scene*8)
 const {app,play,sounds}=makeApp(model,true,null,357086+scene*1843,model,settings)
 const visited=tree?comparePlay(play,scene,tree).visited:0
 play.explosives.fragments.random=cadStream(1)
 const ed=app.ed=new Editor(app.view,app.audio,{async store(){}})
 ed.model=ed.savedModel=model
 ed.current='world/world_000'
 if(settings){
  if(scene===0)towerClick(model,ed)
  for(let j=0;j<steps;j++)play.step()
 }
 const drivers=play.units.filter(a=>a.movable)
 const count=drivers.length
 const ticks=native?0:Math.max(200,count*240)
 const springs=[...play.poses.values()].flatMap(p=>p.controls).filter(c=>c.action==='drag'&&c.runtime.armed).map(c=>c.runtime)
 let actions=0,poses=0,shots=0,voices=0
 for(let i=0;i<ticks;i++){
  const phase=i%240
  if(!phase){
   const cur=drivers[Math.floor(i/240)]
   if(cur&&!cur.destroyed){
    play.choose(cur);play.takeControl()
    actions++
   }
  }
  if(phase<150&&phase%25===0&&play.controlled){
   play.input.clear()
   for(const key of road[phase/25])play.key(press(key))
   play.mode=1+Math.floor(phase/50)
  }
  if(phase===150){play.input.clear();play.auto()}
  if(phase===190)play.free()
  if(i%100===0)play.time(['DAY','NIGHT','REAL','DAY'][Math.floor(i/100)%4])
  for(const s of springs)if(!s.pose.debris&&!s.fired){
   if(phase===66){s.pressed=s.clicked=true;s.pull=0}
   if(phase===69)s.pull=-180
   if(phase===72){s.pressed=false;shots++}
  }
  play.step()
  const camera=app.view.scriptCamera||app.view.camera
  voices+=sounds.length
  const data=[...cameraWords(camera),scriptRandom.index,sounds.splice(0),play.explosives.fragments.active.length]
  for(const a of play.units)if(a.runtime?.root){
   data.push(...a.runtime.root.pos,...a.runtime.root.rot,a.speed,a.destroyed||false)
  }
  if(i%10===0||i===ticks-1)for(const {mesh} of play.poses.values()){
   poses++
   data.push(...mesh.position.toArray(),...mesh.quaternion.toArray(),...mesh.scale.toArray(),mesh.visible)
  }
  for(const x of data)if(typeof x==='number'&&!Number.isFinite(x))throw Error(scene+' '+i+' bad number')
  if(compare)assert.equal(data.length,samples[i].length,scene+' step '+i)
  if(compare)for(let j=0;j<data.length;j++){
   const x=data[j],y=samples[i][j]
   if(x===y)continue
   if(typeof x==='number'&&typeof y==='number'&&Math.abs(x-y)<1e-9)continue
   assert.deepEqual(x,y,scene+' step '+i+' field '+j+' / '+data.length)
  }
  else samples.push(data)
 }
 play.stop()
 const saved=writeLca(ed.savedPieces)
 const backup=restorePieces(JSON.parse(JSON.stringify(ed.savedPieces)))
 assert.equal(Buffer.compare(saved,writeLca(backup)),0,'scene '+scene+' after autosave')
 // The Windows test clicks at (594,135) after loading from the shelf.
 // In the first world this picks a brick on the tower. Main.switch
 // restores that selection through Unlink after the CAD return.
 let returned=saved
 if((windows||settings)&&scene===0){
  const brick=ed.model.find(b=>viewHandle(b)===836)
  assert(brick)
  ed.assembly.unlink(ed.model,[brick.id])
  returned=writeLca(ed.savedPieces)
 }
 return {samples,saved,returned,visited,stats:[ticks,count,actions,poses,shots,voices]}
}

// SaveWorld walks the viewer list backwards. Compare every ordered
// root, child position, object number, parent extent and steering pivot.
function hierarchy(bytes){
 return readLca(bytes).children.slice().reverse().map(n=>{
  const kind=n.flags?.[0]&6
  return [n.id,kind,[...n.size,...n.pos],n.rot??[0,0,0],n.pivot??[],
   kind===4?n.children.map(c=>[c.id,...c.pos]):[]]
 })
}
function original(graph){
 return graph.map(([id,flags,pose,angle,children])=>
  [id,flags&6,pose,angle.length?angle.slice(0,3):[0,0,0],angle.slice(3),
   (flags&6)===4?children.map(([id,,pose])=>[id,...pose.slice(3)]):[]])
}
function file(path){
 const archive=unzipSync(readFileSync(path))
 const names=Object.keys(archive).filter(n=>/\.lca$/i.test(n))
 assert.equal(names.length,1,path)
 return archive[names[0]]
}

const requested=process.argv.slice(2).filter(s=>!s.startsWith('--')).map(Number)
const combined=process.argv.includes('--combined')
const folder='analysis/cad/catalogue-return/'
if(combined){
 assert(native&&!windows&&!settings&&!requested.length,'Use --combined with just --native')
 if(process.argv.includes('--export')){
  mkdirSync(folder,{recursive:true})
  writeFileSync(folder+'combined.lca',writeLca(catalogueDisplay().items))
  console.log('Run python3 scripts/catalogue_combined.py --twice to record the original CAD trees')
  process.exit(0)
 }
}
const which=combined?[displayCount]:requested.length?requested:Array.from({length:displayCount},(_,i)=>i)
let roots=0,groups=0,members=0,playing=0
const totals=Array(6).fill(0)
for(const i of which){
 assert(combined||Number.isInteger(i)&&i>=0&&i<displayCount)
 const {items,entries}=catalogueDisplay(combined?undefined:i)
 if(combined)assert.deepEqual([entries.length,items.length],[522,1637])
 const imported=sceneFromLca(writeLca(items)).model
 const shelf=restorePieces(JSON.parse(JSON.stringify(shelfWorld(items))))
 const graph=native?JSON.parse(readFileSync(folder+(combined?'combined':i)+'.json')):null
 const a=simulate(i,imported,[],false,graph?.playing)
 const b=simulate(i,shelf,a.samples,true,graph?.playing)
 assert.equal(Buffer.compare(a.saved,b.saved),0,'scene '+i+' after switching back')
 if(native){
  const expected=original(graph.build)
  playing+=a.visited
  assert.deepEqual(hierarchy(a.saved),expected,'CAD scene '+i)
  if(windows){
   const bytes=file('analysis/windows/displayplay'+i+'-overlay.zip')
   assert.deepEqual(hierarchy(a.returned),hierarchy(bytes),'Windows scene '+i)
   assert.deepEqual(hierarchy(b.returned),hierarchy(bytes),'Toy Box scene '+i)
  }
  if(settings){
   const fields=compareFields(i,a.returned)
   assert.deepEqual(compareFields(i,b.returned),fields)
   fields.forEach((n,j)=>totals[j]+=n)
  }
  const parents=expected.filter(n=>n[1]===4)
  groups+=parents.length
  roots+=expected.length
  for(const p of parents)members+=p[5].length
  console.log(i,expected.length,'roots,',parents.length,'groups')
 }else{
  a.stats.forEach((n,j)=>totals[j]+=n)
  console.log(i,...a.stats)
 }
}
if(combined)assert.deepEqual([playing,roots,groups,members],[1809,687,76,1026])
if(settings)console.log(totals[0],'SCL tables,',totals[1],'activation records,',totals[2],'property bytes,',totals[3],'programs,',totals[4],'script bytes')
if(native)console.log(which.length,'worlds,',playing,'Play nodes,',roots,'Build roots,',groups,'groups,',members,'members')
else{
 const [frames,drivers,controls,poses,shots,sounds]=totals
 console.log(which.length,'worlds,',frames,'paired updates,',drivers,'drivers,',controls,'control changes,',
  poses,'sampled poses,',shots,'launches,',sounds,'sound cues')
}
