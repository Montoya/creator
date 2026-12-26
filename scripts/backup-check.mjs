import {strict as assert} from 'node:assert'
import {readBackup,restorePieces,cameraState} from '../src/backup.js'
import {lib,spec,make,world} from '../src/data.js'

export function backupCheck(){
 const camera={focus:[12,45,6],range:14,pitch:.12,azimuth:-.54}
 const sample={version:1,model:world(),current:'start',camera:{...camera,renderer:'bad',draw:5}}
 const reload=scene=>readBackup(JSON.stringify(scene))
 const restored=reload(sample)
 assert.deepEqual(restored.camera,camera)
 assert.equal(restored.model.length,sample.model.length)
 assert.deepEqual(restored.model.map(b=>b.pos),sample.model.map(b=>b.pos))
 assert(restored.model.every((b,i)=>b.id!==sample.model[i].id))
 assert.equal(cameraState({...camera,range:0}),undefined)
 assert.equal(cameraState({...camera,focus:[null,0,0]}),undefined)
 assert.equal(reload({...sample,camera:null}).camera,undefined)
 const build=make('bricks/00020403_l300100')
 for(const x of [{rot:8},{color:32},{priorColours:[-1]},{pos:[0,null,0]},{key:'import/unknown'},{changes:{SEATED:{}}},{definition:{}}]){
  assert.throws(()=>restorePieces([{...build,...x}]),/Invalid browser backup/)
 }
 // A large world includes distant scenery in addition to editable
 // bricks. Restore all of them, counting assembly members individually.
 const large=[...world('world/world_000'),...Array.from({length:8000},(_,i)=>({...build,cadOrder:i+4}))]
 assert.equal(reload({...sample,model:large}).model.length,8004)
 assert.throws(()=>restorePieces(Array(32768).fill(build)),/Invalid browser backup/)
 const block=make('models/6328-police helicopter')
 const crowded=Array(1170).fill(block)
 assert.equal(restorePieces(crowded).length,32760)
 assert.throws(()=>restorePieces([...crowded,block]),/Invalid browser backup/)
 const custom=key=>({...build,key:'import/same',definition:spec(key).root})
 const [a]=reload({...sample,model:[custom(build.key)]}).model
 const changed=custom('bricks/00020203_l300300')
 const [b,c]=reload({...sample,model:[changed,changed]}).model
 assert.notEqual(a.key,b.key)
 assert.equal(b.key,c.key)
 assert.deepEqual(spec(a.key).root.size,[160,96,320])
 assert.deepEqual(spec(b.key).root.size,[160,96,160])
 assert.throws(()=>reload({...sample,model:[a,changed]}),/Invalid browser backup/)
 const saved=new Map()
 for(const [key,node]of Object.entries(lib.catalog)){
  const record={...build,key:'import/'+key,definition:node}
  const list=reload({...sample,model:[record]}).model
  if(list.length){
   const again=reload({...sample,model:list}).model
   saved.set(key,again.length)
   assert(again.every(b=>b.definition&&spec(b.key).root===b.definition),key)
  }
 }
 console.log('Backup camera, model identity, validation and definitions for',saved.size,'catalogue entries passed')
}
