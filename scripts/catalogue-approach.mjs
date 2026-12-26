// Compare the free camera, including the remembered pairs on retreat.
// The original queries run after CAD setup and the flatbed callbacks.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {catalogueDisplay,displayCount} from './catalogue-world.mjs'
import {install,startViewer,walk,spec} from '../src/data.js'
import {writeLca,installTemplates,sceneFromLca} from '../src/lca.js'
import {catalogueWorld,loadWorldSlots,viewHandle} from '../src/handles.js'
import {scriptRandom} from '../src/random.js'
import {makeApp} from './test-play.mjs'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
startViewer()

const requested=process.argv.slice(2).map(Number)
let stopped=0,total=0,errors=0
for(const i of requested.length?requested:Array.from({length:displayCount},(_,i)=>i)){
 const samples=JSON.parse(readFileSync('analysis/cad/catalogue-return/'+i+'-approach.json'))
 const model=sceneFromLca(writeLca(catalogueDisplay(i).items)).model
 loadWorldSlots(model,catalogueWorld('start'))
 const original=new Map(model.map(b=>[b.id,b]))
 scriptRandom.seed(128)
 const {play}=makeApp(model,false,null,0,model)
 const space=play.space
 // No lever or motor has moved at this point in the recording.
 for(const {c}of play.hinges.joints){
  c.angle=0
  c.motion?.identity()
 }
 space.refresh()
 const probe=space.testBody.bind(space)
 let object,failures=0
 space.testBody=(...args)=>{
  const hit=probe(...args)
  if(!hit||hit===-1)object=hit||0
  else{
   const b=original.get(hit.pose.b.id)
   const index=[...walk(spec(b.key).root)].findIndex(n=>n.id===hit.node.id)
   assert(index>=0)
   object=viewHandle(b,index)
  }
  return hit
 }
 for(const [j,[x,y,z,target]]of samples.entries()){
  object=undefined
  const blocked=space.viewerHit([x,y,z])
  if(blocked)stopped++
  if(blocked!==!!target||object!==target){
   if(failures++<5)console.log('scene',i,'request',j,[x,y,z],'hit',object,'expected',target)
  }
  total++
 }
 errors+=failures
 console.log(i,samples.length,'positions',failures,'differences')
 play.stop()
}
assert.equal(errors,0)
console.log(total,'camera positions,',stopped,'obstructions matched CAD')
