// The original projects these ribbons through a separate CAD overlay.
// Check every vertex in submission order, including clipped edges.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install} from '../src/data.js'
import {floorRings} from '../src/floor.js'
import {screenScale} from '../src/projection.js'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const rows=JSON.parse(readFileSync('analysis/cad/floor.json'))

let count=0
for(const [w,h,eye,angles,expected]of rows){
 const actual=[]
 floorRings({w,h,scale:screenScale(w,h)},eye,angles,(ink,ring)=>actual.push([ink,ring]))
 const view=JSON.stringify({w,h,eye,angles})
 assert.equal(actual.length,expected.length,view)
 for(const [j,ring]of actual.entries())assert.deepEqual(ring,expected[j],view+' polygon '+j)
 count+=expected.length
}
assert(rows.length>=75&&count>7000)
console.log('Matched',count,'CAD ground polygons in',rows.length,'views')
