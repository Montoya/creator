// Compare the original Toy Box selection in all four orientations. The
// coordinates in HiLite's working lists are relative to the selected root.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,make,expand,bounds,unit,origin} from '../src/data.js'
import {rotate,translate} from '../src/connections.js'
import {Shadows} from '../src/shadows.js'
import {Highlight} from '../src/highlight.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const partial=process.env.PARTIAL
const file='analysis/cad/'+(process.env.FILE||'carry.json.'+(partial?'tmp':'gz'))
const cases=gunzipSync(readFileSync(file),partial?{finishFlush:2}:undefined).toString().split('\n')
cases.pop()
const edges=new Highlight(),shade=new Shadows()
const count={items:0,turns:0,inputs:0,shadows:0,edges:0},errors={},bad=new Set()
const sample=[]
for(const line of cases){
 const [key,rows]=JSON.parse(line)
 if(process.argv.length>2&&!process.argv.slice(2).some(test=>key.includes(test)))continue
 count.items++
 let parts=expand(make(key,[80,0,140]))
 for(const [turn,[size,source,merged,lines]]of rows.entries()){
  if(turn)parts=rotate(parts)
  count.turns++
  const boundsOf=bounds(parts)
  assert.deepEqual(boundsOf.size.map(v=>Math.round(v*unit)),size,key+' '+turn)
  const first=parts[0].pos.map((n,i)=>Math.round((n-boundsOf.min[i])*unit))
  const base=boundsOf.min.map((n,i)=>Math.round(n*unit)+origin[i])
  function check(type,actual,want){
   if(JSON.stringify(actual)===JSON.stringify(want))return
   bad.add(key)
   errors[type]=(errors[type]||0)+1
   const i=actual.findIndex((a,i)=>JSON.stringify(a)!==JSON.stringify(want[i]))
   if(sample.length<+(process.env.LIMIT??8)&&(!process.env.TYPE||type===process.env.TYPE)){
    sample.push([type,key,turn,actual.length,want.length,i,actual[i],want[i]])
   }
  }
  edges.selection(parts)
  const shape=edges.edges.map(e=>e.map((x,j)=>x+first[j%3]))
  check('outline',shape,lines)
  shade.selection(parts)
  const profiles=shade.volumes.map(({corners})=>corners.flat().map((v,i)=>v-base[i%3]))
  check('shadow',profiles,merged.map(v=>v[2]))
  const boxes=shade.carried.parts.flatMap(({faces,pos})=>faces.map(face=>
   face.flat().map((v,k)=>v+first[k%3]+pos[k%3])))
  check('input',boxes,source.map(v=>v[2]))
  const expected=merged.map(([,box])=>[...box.slice(3),...box.slice(0,3)])
  const values=shade.carried.profiles
  check('bounds',values.map(({box})=>box.map((v,k)=>v+first[k%3])),expected)
  // A rigid translation keeps the merged profile. The native floor
  // sentinel (-10) stays fixed while the selection moves up and away.
  const shift=[-181,96,79]
  shade.selection(translate(parts,shift.map(n=>n/unit)))
  assert.equal(shade.carried.profiles,values)
  check('drag',shade.volumes.map(v=>v.box),expected.map(box=>box.map((v,k)=>
   k===1&&v===box[4]?-10:v+base[k%3]+shift[k%3])))
  check('move',shade.volumes.map(({corners})=>corners.flat().map((v,i)=>v-base[i%3]-shift[i%3])),merged.map(v=>v[2]))
  count.inputs+=source.length
  count.shadows+=merged.length
  count.edges+=lines.length
 }
}
console.log('HiLite',count,'differences',errors,'on',bad.size,'items')
if(bad.size){
 console.log('Types',JSON.stringify([...bad].reduce((m,k)=>(m[k.split('/')[0]]=(m[k.split('/')[0]]||0)+1,m),{})))
 console.log(JSON.stringify(sample))
}
assert.equal(bad.size,0)
if(!partial&&process.argv.length===2&&!process.env.FILE)assert.equal(count.items,522)
