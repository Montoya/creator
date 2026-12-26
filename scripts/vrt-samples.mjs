// Pipe one unwrapped engine image at a time to vrt_check.py. This
// deliberately exercises repeated imports with changed object numbers.
import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'
import {once} from 'node:events'
import {gunzipSync} from 'node:zlib'
import {install,lib,make,world,isWorld,expand,spec,bounds,sum,walk} from '../src/data.js'
import {writeLca,readLca,sceneFromLca,unwrap,installTemplates} from '../src/lca.js'
const data=key=>JSON.parse(gunzipSync(readFileSync('public/art/'+key+'.bin')))
install(data('library'))
installTemplates(data('native'))
async function send(name,items,model){
 const file=writeLca(items,model)
 const buf=unwrap(file)
 process.stdout.write(name+' '+buf.length+'\n')
 if(!process.stdout.write(buf))await once(process.stdout,'drain')
 return file
}
let checked=0,relit=0
function reopen(file,items,model){
 const reopened=sceneFromLca(file).model
 // The model shelf holds parts relative to the selection's lower corner.
 // Place the model at the same point in the world before resaving.
 if(model){
  const {min}=bounds(items)
  for(const b of reopened)b.pos=sum(b.pos,min)
 }
 return reopened
}
function checkShades(key,twin,restored){
 // AddBrick resets the facing of some articulated components with no
 // colour specification. Save_checks.py checks every changed face by
 // running the original CAD code on the first export.
 const a=Array.from(walk(readLca(twin))),b=Array.from(walk(readLca(restored)))
 assert.equal(a.length,b.length,key)
 const files=[unwrap(twin),unwrap(restored)]
 for(const [i,n]of a.entries()){
  const x=n.sourceRecord[1],y=b[i].sourceRecord[1]
  if(!x&&!y)continue
  assert.equal(x?.length,y?.length,key)
  assert.equal(x.byteOffset,y.byteOffset,key)
  for(const file of files)file.fill(0,x.byteOffset,x.byteOffset+x.length)
 }
 assert(Buffer.from(files[0]).equals(files[1]),'LCA data changed after reopening '+key)
 relit++
}
for(const key of Object.keys(lib.catalog)){
 const model=!isWorld(key)
 const original=model?expand(make(key,[12,0,33])):world(key)
 await send(key,original,model)
 const turned=model?expand(make(key,[12,0,33],3)):original
 const other=turned.map(({id,key,pos,rot})=>{
  const b=make(key,[pos[0]+35,...pos.slice(1)],rot)
  if(key.startsWith('bricks/'))b.color=3
  if(spec(key).controller?.kind?.startsWith('minifig_'))b.changes={SEATED:1,FACE:4,HEADGEAR:2}
  return b
 })
 const both=[...turned,...other]
 const twin=await send(key+'-copy',both,model)
 const reopened=reopen(twin,both,model)
 const restored=await send(key+'-reopen',reopened,model)
 if(!Buffer.from(twin).equals(restored)){
  checkShades(key,twin,restored)
  const again=writeLca(reopen(restored,both,model),model)
  assert(Buffer.from(restored).equals(again),'Unstable LCA lighting for '+key)
 }
 checked++
}
console.error('Reopened',checked,'paired scenes.',relit,'relit on first import. All stable byte for byte.')
