// Load mixed worlds via both file and Toy Box. A single CD card can
// contain multiple editable pieces and several hundred WLD records.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {catalogueDisplay,displayCount} from './catalogue-world.mjs'
import {install,lib,walk,startViewer,isWorld,spec} from '../src/data.js'
import {writeLca,installTemplates,readLca,sceneFromLca,shelfWorld} from '../src/lca.js'
import {restorePieces} from '../src/backup.js'
import {intersects} from '../src/connections.js'
import {catalogueWorld,loadWorldSlots} from '../src/handles.js'
import {scriptRandom} from '../src/random.js'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
startViewer()

const turns=new Map(Object.keys(lib.catalog).filter(k=>!isWorld(k)).map(k=>[k,0]))
let cards=0,pieces=0,objects=0,springs=0,palms=0
const yaw=[0,-8192,16384,-24576]
for(let i=0;i<displayCount;i++){
 const {items,entries}=catalogueDisplay(i)
 for(const {key,rot,start,length}of entries){
  assert(turns.has(key)&&!(turns.get(key)&(1<<rot)),key+' turn '+rot)
  turns.set(key,turns.get(key)|(1<<rot))
  assert(!intersects(items.slice(start,start+length),items.slice(0,start)),key+' overlaps another model')
 }
 const springYaw=yaw[i%4]
 const raw=writeLca(items,false,{springYaw})
 const imported=sceneFromLca(raw).model
 const shelf=restorePieces(JSON.parse(JSON.stringify(shelfWorld(items))))
 const file=writeLca(imported,false,{springYaw})
 const card=writeLca(shelf,false,{springYaw})
 assert.equal(Buffer.compare(file,card),0,'Different resaves of display '+i)
 for(const part of walk(readLca(raw))){
  objects++
  if(part.script&&lib.meshes[part.shape]?.name==='3430-spring'){
   assert.equal(part.rot?.[1]||0,springYaw)
   springs++
  }
 }
 for(const b of imported){
  const {root}=spec(b.key)
  if(lib.mechanisms[root.record]?.[0]==='palm'){
   const rows=root.children.filter(n=>n.children)
   const trunk=rows.filter(n=>n.pos[1]>=192)
   assert.equal(trunk.length,6)
   for(const n of trunk)assert.deepEqual([n.pos[0],n.pos[2]],n.pos[1]===992?[398,399]:[738,739])
   palms++
  }
 }
 cards+=entries.length
 pieces+=items.length
}
assert.equal(turns.size,522)
for(const [key,bits]of turns)assert.equal(bits,15,key)
assert.equal(springs,12)
assert.equal(palms,4)
const pizza=lib.catalog['action/010_pizza']
assert.deepEqual(pizza.children.map(c=>c.flags[3]>>>15),[0,1,1,1,1,1,1,1,1])
for(const [name,top]of [['18030710_bicycle',8.5],['18031910_bikerbobtrike',34],['18031910_trike',34]]){
 const n=lib.catalog['transport/'+name]
 assert.equal(n.props.SPEED,0)
 assert.equal(n.props['TOP SPEED'],top)
 assert(n.propertiesRead)
}
assert.equal(lib.catalog['transport/18031810_motorbike'].props.SPEED,-50)
console.log(cards,'orientations in',displayCount,'worlds,',pieces,'pieces and',objects,'objects. File and shelf resaves identical.')

// For each query, prove that the short list is a subsequence of the
// full search and that it includes every intersecting bounding box.
function audit(grid){
 let queries=0,total=0,visits=0,overlaps=0
 const collect=grid.collect.bind(grid)
 grid.collect=(box,target)=>{
  const candidates=collect(box,target)
  const full=target?grid.targets:grid.pieces
  queries++;total+=full.length;visits+=candidates.length
  let j=0
  for(const row of full){
   if(candidates[j]===row){j++;continue}
   if((target?row.s:row).current.bounds.intersectsBox(box))throw Error('Skipped a candidate at query '+queries)
  }
  assert.equal(j,candidates.length,'Out of order at query '+queries)
  for(const row of candidates)if((target?row.s:row).current.bounds.intersectsBox(box))overlaps++
  return candidates
 }
 return ()=>({queries,total,visits,overlaps})
}
if(process.argv.includes('--play')){
 const {makeApp}=await import('./test-play.mjs')
 const {items}=catalogueDisplay()
 const model=sceneFromLca(writeLca(items)).model
 loadWorldSlots(model,catalogueWorld('start'))
 scriptRandom.seed(48623901)
 const {play}=makeApp(model)
 const report=audit(play.space.grid)
 for(let i=0;i<500;i++)play.step()
 const {queries,total,visits,overlaps}=report()
 assert(queries>10000&&visits<total/10&&overlaps>100000)
 console.log(queries,'queries on',model.length,'pieces. Visited',visits,'of',total,'candidates and retained all',overlaps,'overlaps.')
 play.stop()
}
