import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {inflateSync} from 'node:zlib'
import {bitmap} from '../src/bitmap.js'
const unpack=v=>inflateSync(Buffer.from(v,'base64'))
const rows=JSON.parse(readFileSync('analysis/cad/bitmaps.json'))
let pixels=0,bytes=0,changed=0
for(const [w,h,rgb,data,native]of rows){
 const colors=unpack(rgb)
 const palette=Array.from({length:256},(_,i)=>colors.readUIntBE(i*3,3))
 const actual=Buffer.from(bitmap(w,h,unpack(data),palette))
 const expected=unpack(native)
 if(!expected.equals(actual)){
  let start=0
  while(start<expected.length&&actual[start]===expected[start])start++
  let sample=1078
  while(sample<expected.length&&actual[sample]===expected[sample])sample++
  if(++changed<10)console.log(w,h,start,actual.length,expected.length,sample,actual.subarray(sample,sample+14).toString('hex'),expected.subarray(sample,sample+14).toString('hex'))
 }
 pixels+=w*h
 bytes+=expected.length
}
assert.equal(changed,0)
console.log(rows.length+' BMP files, '+pixels+' indexed pixels and '+bytes+' bytes matched VISIMG.DLL')
