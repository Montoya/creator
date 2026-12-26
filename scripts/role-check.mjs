import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,startViewer,walk,spec} from '../src/data.js'
import {sceneFromLca,writeLca,installTemplates} from '../src/lca.js'
import {keyBinding} from '../src/input.js'
import {scriptRandom} from '../src/random.js'
import {rotate} from '../src/connections.js'
import {makeApp} from './test-play.mjs'
import {originals,role} from './legacy-roles.mjs'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
startViewer()

function simulate(items){
 scriptRandom.seed(36572)
 const {play}=makeApp(items)
 const actor=play.units[0],rt=actor.runtime
 assert(actor.movable,actor.item.key)
 const frames=[],input=play.input
 const press=key=>input.down(keyBinding({key,code:key===' '?'Space':key},true))
 for(let t=0;t<320;t++){
  if(t===116){play.takeControl();press('ArrowUp')}
  if(t===148)press('ArrowLeft')
  if(t===185){input.clear();press('ArrowDown');press('ArrowRight')}
  if(t===228){input.clear();press(' ')}
  if(t===260){input.clear();play.auto()}
  if(t===291)play.free()
  play.step()
  const sample=[...rt.root.pos,...rt.root.rot,rt.props.SPEED,rt.program.offset,scriptRandom.index]
  assert(sample.every(Number.isFinite))
  frames.push(sample)
 }
 assert(frames.some(([x,y,z])=>x!==frames[0][0]||y!==frames[0][1]||z!==frames[0][2]))
 play.stop()
 return {program:rt.program.name,figure:rt.figure.name,frames}
}

const figures=originals()
// actchild reads the whole figure subtree. Neither the neighbouring
// brick nor a passenger left without a job should lose a prior click.
for(const type of [0,1,2,3]){
 const items=role(figures,1,type,type!==1)
 const hits=new Map(items.map(b=>[b.id,new Set([...walk(spec(b.key).root)].map(n=>n.id))]))
 const before=structuredClone(hits)
 const {app,play}=makeApp(items)
 app.ed.hitObjects=hits
 play.step()
 play.stop()
 for(const b of app.ed.model){
  const active=type!==0&&b.id===items.at(-1).id
  assert.deepEqual(hits.get(b.id),active?new Set():before.get(b.id))
  assert.deepEqual(new Set(b.consumed),active?before.get(b.id):new Set())
 }
}
const expected=[['walk','drive1','fly'],['walk3','drive3','fly3']]
let count=0,steps=0
for(const part of [0,1])for(const type of [1,2,3])for(const seated of type===1?[false]:[false,true]){
 let items=role(figures,part,type,seated)
 for(let turn=0;turn<4;turn++){
  const label=figures[part].key+' type '+type+' seated '+seated+' turn '+turn
  const loaded=sceneFromLca(writeLca(items)).model
  const before=simulate(items),after=simulate(loaded)
  assert.equal(before.program,expected[part][type-1],label)
  assert.equal(before.figure,part?'figure3':'figure1',label)
  assert.deepEqual(after,before,label)
  count++
  steps+=after.frames.length
  items=rotate(items)
 }
}
console.log(count,'role and orientation changes,',steps,'automatic and keyboard-controlled steps matched after saving and reloading')
