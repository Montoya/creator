// Compare the post-AddBrick state to the original CAD heap. No browser
// surfaces are supplied to the native initialization.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world,spec,walk,origin} from '../src/data.js'
import {preparePart} from '../src/parts.js'
import {coverage} from '../src/coverage.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
let colours=0,boxes=0,overlays=0,flags=0,decals=0,failed=0
const reference=JSON.parse(readFileSync('analysis/cad/play-reference.json'))
for(const [key,w]of Object.entries(reference)){
 const items=world(key)
 const rejected=[]
 const palette=new Map(w.records.map(([id,,encoded])=>[id,(encoded>>3)-2]))
 const masks=coverage(items,(b,body,hidden,rows,part)=>{
  const id=body.node.id
  const [flag,top,bottom,covered]=w.surfaces[id]
  const label=key+' body '+id
  if((top.length||bottom.length)&&palette.has(id)){
   assert.equal(part.colour??-1,palette.get(id),label+' colour')
   colours++
  }
  for(const [side,expected]of [[body.top,top],[body.bottom,bottom]]){
   const rects=side.map(p=>[p.level,p.code,p.x,p.z,p.w,p.d])
   assert.deepEqual(rects,expected.map(([,level,code,...r])=>[level,code&255,...r]),label)
   boxes+=side.length
  }
  const current=rows.map(p=>[p.id,p.x,p.z,p.right-p.x,p.back-p.z])
  assert.deepEqual(current,covered.map(([id,,, ...r])=>[id,...r]),label)
  assert.equal(+hidden,flag,label)
  overlays+=rows.length
  flags++
 },(added,previous)=>rejected.push([added,previous]))
 assert.deepEqual(rejected,w.blocked,key+' rejected connectors')
 assert.deepEqual(w.playPaint,w.initialPaint)
 failed+=rejected.length
 for(const b of items){
  if(spec(b.key).scenery)continue
  const source=spec(b.key).parts
  const prepared=preparePart(b,origin,masks.get(b)??new Set())
  let i=0
  for(const n of walk(prepared)){
   const raw=source[i++]
   if(!n.tex)continue
   for(const [face,[code]]of Object.entries(n.tex)){
    if((code&4095)>121)continue
    const expected=w.initialPaint[n.id]?.[face]??raw.tex[face][0]
    assert.equal(code,expected,key+' texture '+n.id+' face '+face)
    decals++
   }
  }
 }
}
console.log('Matched',colours,'body colours,',boxes,'connector rectangles,',overlays,'overlaps,',flags,'stud visibility decisions,',decals,'texture indices and',failed,'rejected connections')
