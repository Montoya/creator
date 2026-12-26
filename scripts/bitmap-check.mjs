import {strict as assert} from 'node:assert'
import {readFileSync} from 'node:fs'
import {nativeNames,bitmap} from '../src/bitmap.js'

// A separate RLE reader for comparing against the three compressed
// previews shipped in content/world. Ignore padding when reading pixels.
function unpack(d){
 const w=d.readUInt32LE(18),h=d.readUInt32LE(22)
 assert.equal(d.readUInt32LE(30),1)
 assert.equal(d.readUInt32LE(2),d.length)
 const colors=Array.from({length:256},(_,i)=>d.readUInt32LE(54+4*i))
 const raw=new Uint8Array(w*h)
 let row=h-1,x=0
 const write=n=>{if(x<w)raw[row*w+x]=n;x++}
 for(let p=d.readUInt32LE(10);p<d.length;){
  const count=d[p++],v=d[p++]
  if(count){for(let i=0;i<count;i++)write(v)}
  else if(v===0){x=0;row--}
  else if(v===1)break
  else if(v===2){x+=d[p++];row-=d[p++]}
  else{
   for(let i=0;i<v;i++)write(d[p+i])
   p+=v+(v&1)
  }
 }
 assert.equal(row,-1)
 return [w,h,raw,colors]
}
export function bitmapCheck(){
 for(const world of [0,7,9]){
  const d=readFileSync('analysis/game/content/world/world_00'+world+'.bmp')
  assert.deepEqual(Buffer.from(bitmap(...unpack(d))),d)
 }
 const colors=Array.from({length:256},(_,i)=>i*65793)
 for(const width of [1,2,97,98,252,254,255,256,257,476,610,1220]){
  const n=width*8,pixels=Uint8Array.from({length:n},(_,i)=>i>n/2?(i%256):42)
  const file=Buffer.from(bitmap(width,8,pixels,colors))
  assert.deepEqual(unpack(file),[width,8,pixels,colors])
 }
 const d=new Date(1998,8,11,17,48,47)
 const model=nativeNames(1,d)
 assert.deepEqual(model,{picture:'m19980911174847.BMP',save:'m19980911174847.LCA'})
 assert.equal(nativeNames(1,d,new Set([model.picture])).save,'m19980911174848.LCA')
 assert.equal(nativeNames(2,new Date(2001,0,2,3,4,5)).save,'w20010102030405.LCA')
 assert.equal(nativeNames(0,new Date(2001,0,2,3,4,59),new Set(['20010102030459.BMP'])).picture,'20010102030500.BMP')
 console.log('SCL save names, duplicate timestamps, BMP row boundaries and 3 byte-exact disc preview encodings passed')
}
