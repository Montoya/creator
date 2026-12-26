import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync,inflateSync} from 'node:zlib'
import {install} from '../src/data.js'
import {skyLines,paintSky,scanViewer} from '../src/sky.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const cases=JSON.parse(readFileSync('analysis/engine/horizon-reference.json'))
let count=0
for(const [[w,h,...words],edges,bands]of cases){
 const sky=skyLines(w,h,words)
 assert.deepEqual(sky.edges.map(e=>e.line),edges.filter(edge=>edge[0]!==-1&&edge.some(Boolean)))
 let band=0,row=0
 paintSky(w,h,sky,(colour,y,left,right)=>{
  const [c,rows]=bands[band]
  const [v,x1,x2]=rows[row]
  if(c!==colour||v!==y||left!==x1||right!==x2)
    assert.deepEqual([colour,y,left,right],[c,v,x1,x2],'horizon '+[w,h,words])
  if(++row===rows.length){row=0;band++}
  count++
 },scanViewer)
 assert.equal(band,bands.length)
}
console.log(cases.length,'horizon views and',count,'native scan lines passed')

const driver=JSON.parse(readFileSync('analysis/cad/driver-sky.json'))
let checked=0,bad=0,wrong=0
for(const [[w,h,...words],polys,packed] of driver){
 const expected=inflateSync(Buffer.from(packed,'base64'))
 const actual=Buffer.alloc(w*h)
 paintSky(w,h,skyLines(w,h,words),(c,y,l,r)=>actual.fill(c,y*w+l,y*w+r+1))
 checked+=w*h
 if(actual.equals(expected))continue
 let n=0
 for(let i=0;i<w*h;i++)if(expected[i]!==actual[i]){
  if(!n&&bad<6)console.log('horizon pixel',[w,h,...words],i%w,i/w|0,expected[i],actual[i],JSON.stringify(polys).slice(0,104))
  n++
 }
 bad++
 wrong+=n
}
console.log(driver.length,'GRMIX sky views,',checked,'samples,',wrong,'different pixels in',bad,'views')
assert.equal(wrong,0)
