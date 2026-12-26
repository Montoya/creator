// Compare the visible result and the behaviour of native saves. A match
// on the part count or the bounding box alone can hide a reversed driver.
import {strict as assert} from 'node:assert'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {Object3D,Vector3} from 'three'
import {allocateParts} from '../src/handles.js'
import {Editor} from '../src/editor.js'
import {startViewer,bounds,dims,expand,install,lib,make,spec,sub,unit,walk} from '../src/data.js'
import {installTemplates,readLca,sceneFromLca,writeLca} from '../src/lca.js'
import {restorePieces} from '../src/backup.js'
import {shelfPieces} from '../src/shelf.js'
import {coverage} from '../src/coverage.js'
import {localStuds} from '../src/connections.js'
import {geometryFor} from '../src/geometry.js'
import {View} from '../src/view.js'
import {mount} from '../src/viewpoint.js'
import {scriptRandom} from '../src/random.js'
import {makeApp} from './test-play.mjs'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
const selections=process.argv.includes('--selections')
if(selections)startViewer()
let files=0,singles=0,objects=0
// Exercise the live viewer's handle allocator and Unlink hierarchy.
// Saving a selection keeps the existing root, including a single brick.
function selectedModel(items,key,repeat=false){
 const ed=new Editor({sync(){}},{play(){},pair(){}},{async store(){}})
 const parent=allocateParts(ed.model,items)
 ed.selection=items.map(b=>b.id)
 ed.model=[...ed.model,...items]
 ed.assembly.insert(ed.selection,parent)
 const parts=ed.savedSelection
 const encoded=writeLca(parts,true,{lastImport:key})
 const all=Array.from(walk(readLca(encoded)))
 const count=items.reduce((n,b)=>n+spec(b.key).parts.length,items.length>1?1:0)
 assert.equal(all.length,count,key)
 assert.equal(new Set(all.map(n=>n.id)).size,all.length,key)
 if(!repeat){
  files++
  if(items.length===1)singles++
  objects+=all.length
 }
 return encoded
}
const units=p=>p.map(x=>Math.round(x*unit)+0)
const frame=b=>{
 const mesh=new Object3D()
 View.prototype.place(mesh,b)
 mesh.updateMatrix()
 return mesh.matrix
}
let parts=0,vertices=0,maximum=0,runs=0,loadedVertices=0
const v=new Vector3(),u=new Vector3()
function compare(a,b,covered,reopened){
 const label=a.key+' turn '+a.rot
 assert.deepEqual(units(a.pos),units(b.pos),label)
 assert.deepEqual(units(dims(a)),units(dims(b)),label)
 // Build applies stud visibility before saving. Check the raw result
 // from the file, before AddBrick has a chance to fix any stale flags.
 const before=geometryFor(a,{covered}),after=geometryFor(b,{covered:reopened})
 const x=before.attributes.position,y=after.attributes.position
 assert.equal(x.count,y.count,label)
 const first=frame(a),second=frame(b)
 // Turning a tilted assembly must round the same angle words before
 // and after saving. Allow only the final Float32 vertex rounding.
 for(let i=0;i<x.count;i++){
  v.fromBufferAttribute(x,i).applyMatrix4(first)
  u.fromBufferAttribute(y,i).applyMatrix4(second)
  const delta=v.distanceTo(u)*unit
  assert(delta<.001,label+' vertex '+i+' moved '+delta+' units')
  maximum=Math.max(maximum,delta)
 }
 for(const key of ['tile','shade','uv'])assert.deepEqual(before.attributes[key].array,after.attributes[key].array,label+' '+key)
 const p=localStuds(a.key,a.rot,a.changes),q=localStuds(b.key,b.rot,b.changes)
 for(const side of ['top','bottom'])assert.deepEqual(p[side].map(units).sort(),q[side].map(units).sort(),label+' '+side)
 assert.equal(p.boxes.length,q.boxes.length,label)
 for(const [i,box] of p.boxes.entries())for(const end of ['min','max']){
  for(let j=0;j<3;j++)assert(Math.abs(box[end][j]-q.boxes[i][end][j])*unit<.5,label+' hull '+i)
 }
 if(reopened)loadedVertices+=x.count
 else{
  parts++
  vertices+=x.count
 }
}
function run(model){
 scriptRandom.seed(832)
 const {play}=makeApp(model)
 const drivers=play.units.filter(a=>a.movable)
 const frames=[]
 for(const a of drivers)a.runtime.clicked=true
 for(let i=0;i<80&&drivers.length;i++){
  if(i===30){
   play.choose(drivers[0]);play.takeControl()
   play.input.down({id:'up-left',markers:{14:1,15:1}})
  }
  play.tick(play.last+play.frameMs)
  if(i%10!==9)continue
  for(const a of drivers){
   const lens=mount(a)
   const row=[...units(a.pos),a.speed,...units([Math.sin(a.yaw),Math.cos(a.yaw)]),...lens.absolute,...lens.angles]
   for(const {mesh}of a.group){
    mesh.updateMatrix()
    const {userData,attributes}=mesh.geometry
    for(const range of userData.ranges)if(range.to>range.from){
     v.fromBufferAttribute(attributes.position,range.from).applyMatrix4(mesh.matrix)
     row.push(...units(v.toArray()))
    }
   }
   frames.push(row)
  }
 }
 play.stop()
 for(const b of model)assert.equal(play.view.items.get(b.id).userData.brick,b)
 return frames
}
for(const key of Object.keys(lib.catalog)){
 if(/^(start$|world\/|myworlds\/)/.test(key))continue
 const actor=/^(transport|models|minifig)\//.test(key)&&spec(key).controller
 for(let n=0;n<4;n++){
  const items=expand(make(key,[70,0,140],n))
  const file=selections?selectedModel(items,key):writeLca(items,true)
  const {model,world}=sceneFromLca(file)
  assert.equal(world,false,key)
  const offset=bounds(items).min
  assert.equal(model.length,items.length,key)
  // In Build, Palm restores six joint positions after reading the
  // file. Check both the stored coordinates and the initialized model.
  const palm=key==='bricks/20111128_palmtree'
  if(palm){
   const [x,z]=[[738,739],[739,742],[742,741],[741,738]][n]
   const trunk=[...walk(readLca(file))].find(node=>node.script)
   const joints=trunk.children.filter(b=>b.children&&b.pos[1]>=192)
   assert.deepEqual(joints.map(b=>b.pos),[192,352,512,832,672,992].map(y=>
    y===992?[x-340,y,z-340]:[x,y,z]))
  }
  const shelf=selections?restorePieces(JSON.parse(JSON.stringify(shelfPieces(items)))):null
  const expected=selections&&palm?shelf:items
  const masks=coverage(expected)
  for(const [i,b] of expected.entries())compare({...b,pos:sub(b.pos,offset)},model[i],masks.get(b)??new Set())
  if(shelf){
   // Compare the two paths again with Build active on both sides.
   // Moving parts can be shaded differently once AddBrick has run.
   const left=coverage(shelf),right=coverage(model)
   assert.equal(shelf.length,model.length,key)
   for(const [i,b] of shelf.entries())compare({...b,pos:sub(b.pos,offset)},model[i],
    left.get(b)??new Set(),right.get(model[i])??new Set())
  }
  if(!actor)continue
  if(key.startsWith('minifig/'))items[0].changes={TYPE:1,SEATED:false,FACE:4,HEADGEAR:2,'RIGHT HAND TOOL':4}
  const trace=run(items)
  if(!trace.length)continue
  const saved=selections?selectedModel(items,key,true):writeLca(items)
  for(const node of walk(readLca(saved))){
   const a=node.sourceRecord[3]
   if(a)assert.deepEqual(a.subarray(0,6),a.subarray(6,12),key+' initial rotation')
  }
  const next=sceneFromLca(saved).model
  // A model is local to its bounding corner. Restore the original
  // placement before comparing the walking or driving route.
  if(selections)for(const b of next)b.pos=b.pos.map((x,j)=>x+offset[j])
  const again=run(next)
  assert.equal(again.length,trace.length)
  trace.forEach((row,i)=>assert.deepEqual(again[i],row,key+' turn '+n+' sample '+i))
  runs++
 }
}
if(selections){
 assert.equal(loadedVertices,vertices)
 console.log(loadedVertices,'vertices checked again in Build after shelf and file imports')
 assert.deepEqual([files,singles,objects],[2088,1860,53800])
 console.log(files,'selection files including',singles,'individual pieces and',objects,'objects')
}
assert.equal(parts,6532)
assert.equal(runs,372)
console.log(parts,'parts,',vertices,'vertices, maximum displacement',maximum.toFixed(4),'world units')
console.log(runs,'walking and driving runs with identical sampled motion, views and poses')
