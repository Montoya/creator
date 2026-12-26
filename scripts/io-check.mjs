// Run the recovered import / export SCL on in-memory streams. The host
// supplies the internal VRT payload at the engine's export() boundary.
// Neither LCA content nor user-controlled file names become executable.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,world} from '../src/data.js'
import {Script} from '../src/scl.js'
import {wrap,unwrap,installTemplates,writeLca} from '../src/lca.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const {programs,ops}=JSON.parse(readFileSync('analysis/scl/io.json'))
Object.assign(lib.scl.programs,programs)
Object.assign(lib.scl.ops,ops)
function reference(read,data){
 const me=read?300:786
 const io={'Temporary Directory':'',Brick:1,SaveFile:'save',LoadFile:'save',Load:0}
 const streams=[{data,p:0},{p:0,chunks:[]}]
 const buffer=new Int8Array(5000)
 const header=new Uint8Array(8)
 const finish=()=>Buffer.concat(streams[1].chunks)
 let result
 const vm=new Script(read?'readBlocks':'writeBlocks',{
  budget:data.length*20+10000,first:true,me,objects:{[me]:io},
  kill(){},TempPath:()=>0,atol:s=>parseInt(s.read(),10)||0,
  fopen:(name,mode)=>mode==='rb'?0:1,
  fclose:()=>0,remove:()=>0,
  ftell:h=>streams[h].p,
  fseek(h,off,base){
   streams[h].p=(base===2?streams[h].data.length:base===1?streams[h].p:0)+off
   return 0
  },
  fread(dest,length,count,h){
   assert.equal(h,0)
   assert.equal(count,1)
   assert(length>=0&&length<=buffer.length)
   const stream=streams[h]
   const bytes=stream.data.subarray(stream.p,stream.p+length)
   stream.p+=bytes.length
   if(dest===vm.refs[10]){
    buffer.set(bytes)
    dest.write(buffer)
   }else dest.write(Buffer.from(bytes).toString('latin1').split('\0')[0])
   return length&&bytes.length===length?1:0
  },
  fwrite(src,length,count,h){
   assert.equal(h,1)
   assert.equal(count,1)
   if(src===vm.refs[10])streams[h].chunks.push(Buffer.from(buffer.subarray(0,length)))
   else{
    const bytes=src===vm.refs[11]?header:new Uint8Array(8)
    bytes.set(Buffer.from(src.read()+'\0','latin1'))
    streams[h].chunks.push(Buffer.from(bytes))
   }
   return 1
  },
  export:()=>0,import:()=>{result=finish();return 1}
 })
 vm.run()
 io.Load=1
 vm.run()
 return read?result:finish()
}

const testSizes=[0,1,4999,5000,5001,9999,10000,10001,15000,32303]
for(const size of testSizes){
 const payload=Buffer.from(Array.from({length:size},(_,i)=>(231+9*i)%256))
 const file=reference(false,payload)
 const decode=reference(true,file)
 assert.deepEqual(decode,payload)
 assert.deepEqual(Buffer.from(wrap(payload)),file)
 assert.deepEqual(Buffer.from(unwrap(file)),payload)
 for(let boundary=16;boundary<file.length;boundary+=5008){
  for(let cut=0;cut<8;cut++)assert.throws(()=>unwrap(file.subarray(0,boundary+cut)),/damaged/)
  const bad=Buffer.from(file)
  // Change just the recorded total, leaving the world stream valid.
  const total=parseInt(bad.toString('latin1',boundary,boundary+8))||0
  bad.write(String(total+1)+'\0',boundary,8,'latin1')
  assert.equal(reference(true,bad),undefined)
  assert.throws(()=>unwrap(bad),/damaged/)
 }
 const later=Buffer.from(file)
 later.write('2000',8)
 assert.equal(reference(true,later),undefined)
 assert.throws(()=>unwrap(later),/different version/)
 const padding=Buffer.from(file)
 padding.set([32,21,10,0],4)
 assert.deepEqual(reference(true,padding),payload)
 assert.deepEqual(Buffer.from(unwrap(padding)),payload)
}
console.log('Matched SCL 300 and 786 on',testSizes.length,'sizes including three exact block boundaries')
let checked=0
for(const key of Object.keys(lib.catalog)){
 if(key==='start')continue
 const file=readFileSync('analysis/game/content/'+key+'.lca')
 // The first two strings may contain padding from a *previous* save.
 // Check each record using the exact padding left in the current file.
 const payload=Buffer.from(unwrap(file))
 const rewritten=Buffer.from(wrap(payload))
 const header=Buffer.from(file.subarray(8,16))
 for(let pos=16;pos<file.length;pos+=5008){
  const end=rewritten.indexOf(0,pos)
  rewritten.copy(header,0,pos,end+1)
  assert.deepEqual(header,file.subarray(pos,pos+8),key)
 }
 if(!process.argv.includes('--all'))continue
 assert.deepEqual(reference(true,file),payload,key)
 assert.deepEqual(reference(false,payload),rewritten,key)
 checked++
}
if(checked)console.log('Read and rewrote',checked,'original files with the recovered block programs')
installTemplates(JSON.parse(gunzipSync(readFileSync('public/art/native.bin'))))
for(const name of ['start','world/world_000','world/world_003']){
 const saved=writeLca(world(name))
 const bytes=reference(true,saved)
 assert.deepEqual(bytes,Buffer.from(unwrap(saved)))
 assert.deepEqual(reference(false,bytes),Buffer.from(saved))
}
console.log('SCL accepted the exported opening world, empty world and world 003')
