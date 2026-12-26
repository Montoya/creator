import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {lib,walk,install,make,resolveShapes,spec,startViewer} from '../src/data.js'
import {installTemplates,sceneFromLca,readLca,writeLca} from '../src/lca.js'
import {Editor} from '../src/editor.js'
import {cabinetWorld} from './cabinet-world.mjs'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
startViewer()

// Compare against the recorded first-entry rule in both orders. A new
// import must be free to choose a different variant as its first one.
const incoming=new Map()
for(const [key,group] of Object.entries(lib.shapeGroups)){
 if(!incoming.has(group))incoming.set(group,[])
 incoming.get(group).push(+key)
}
assert.equal(incoming.size,44)
assert.equal(Object.keys(lib.shapeGroups).length,105)
assert.equal(Object.keys(lib.resident).length,49)
let orders=0
for(const ids of incoming.values())for(const head of ids){
 const root={children:[head,...ids].map(shape=>({shape}))}
 resolveShapes(root)
 for(const child of root.children)assert.equal(child.shape,head)
 orders++
}
for(const [shape,key] of Object.entries(lib.resident)){
 const node={shape:+shape}
 resolveShapes(node)
 assert.equal(node.shape,key<0?undefined:key)
}

function testPick(piece,cleared){
 const ed=new Editor({sync(){}},{play(){},pair(){}},{async store(){}})
 let count=0
 for(const n of spec(piece.key).parts){
  if(n.shape==null)continue
  ed.view.hit=()=>({brick:piece,object:n.id})
  ed.trigger({},0)
  ed.trigger({},2)
  assert.equal(!!ed.hitObjects.get(piece.id)?.has(n.id),!cleared)
  assert.equal(!!ed.rightObjects.get(piece.id)?.get(n.id),!cleared)
  count++
 }
 assert.ok(count>0)
 return count
}
let picks=0
for(const reverse of [false,true]){
 const w=cabinetWorld()
 const bytes=writeLca(reverse?w.reverse():w)
 const original=[...walk(readLca(bytes))]
 const {model}=sceneFromLca(bytes)
 const file=writeLca(model)
 const saved=[...walk(readLca(file))]
 const count=nodes=>new Set(nodes.filter(n=>n.shape!=null).map(n=>n.shape)).size
 assert.equal(original.length,831)
 assert.equal(saved.length,831)
 assert.equal(count(original),228)
 assert.equal(count(saved),226)
 assert.equal(file.byteLength,713463)
 const first=new Map()
 let replaced=0,doors=0
 for(const [i,n]of original.entries()){
  const group=lib.shapeGroups[n.shape]
  if(group!=null&&!first.has(group))first.set(group,n.shape)
  const chosen=first.get(group)??n.shape
  if(chosen!==n.shape)replaced++
  assert.equal(saved[i].shape,chosen)
  // SCL 105 and 106 assign the current handle of child 2 to DOOR.
  // The constant is at byte 166 in both versions in this world.
  const script=saved[i].sourceRecord[6]
  if(script?.length===1020||script?.length===1022){
   assert.equal(Buffer.from(script).readUInt16LE(166),saved[i].children[1].id)
   doors++
  }
 }
 assert.equal(replaced,reverse?5:7)
 assert.equal(doors,12)
 for(const piece of model){
  const kind=lib.mechanisms[spec(piece.key).root.record]?.[0]
  if(kind==='door'||kind==='drawer')picks+=testPick(piece,kind==='door')
 }
}
picks+=testPick(make('transport/17010207_jack'),true)
picks+=testPick(make('bricks/00020403_l300100'),false)
console.log(orders,'shape orders, 2 mixed worlds, 24 door references and',picks,'pairs of Build triggers verified')
