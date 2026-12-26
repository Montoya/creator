import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'
import {outline} from '../src/highlight.js'
import {install} from '../src/data.js'
import {gunzipSync} from 'node:zlib'
import {paletteCheck} from './palette-check.mjs'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
paletteCheck()
const groups=JSON.parse(readFileSync('analysis/cad/highlight-reference.json'))
let count=0
for(const [boxes,expected]of groups){
 assert.deepEqual(outline(boxes),expected,JSON.stringify(boxes))
 count+=expected.length
}
console.log('Matched',count,'outline segments across',groups.length,'native HiLite selections.')
import {outlineMatrix,clipLine} from '../src/outline-projection.js'
const cameras=JSON.parse(readFileSync('analysis/cad/outline-projection.json'))
let tested=0,drawn=0
for(const [args,near,m,lines]of cameras){
 const matrix=outlineMatrix(...args)
 assert.deepEqual(matrix.map(n=>n||0),m.map(n=>n||0))
 for(const [a,b,line]of lines){
  assert.deepEqual(clipLine(matrix,args[0],args[1],near,a,b),line)
  tested++
  if(line)drawn++
 }
}
console.log('Matched',tested,'CAD line clips and',drawn,'drawn segments in',cameras.length,'views.')
import {rasterLine} from '../src/outline-projection.js'
const [width,height,lines]=JSON.parse(readFileSync('analysis/cad/line-pixels.json'))
let failures=[]
for(const [[a,b],hits]of lines){
 const actual=[]
 rasterLine(...a,1,...b,1,(x,y)=>actual.push(y*width+x))
 actual.sort((a,b)=>a-b)
 if(String(actual)!==String(hits))failures.push([a,b,hits.length,actual.length,hits.slice(0,4),actual.slice(0,4)])
}

assert.deepEqual(failures,[])
console.log('Matched',lines.reduce((n,[,p])=>n+p.length,0),'pixels over',lines.length,'GRMIX line calls.')
