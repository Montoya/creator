// Feed both Master Controller implementations the same Mouse3D points
// and compare position, grip, contact probes and delayed audio.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,lib,unit,origin,bounds} from '../src/data.js'
import {installTemplates,sceneFromLca} from './cad-fixture.mjs'
import {DragLoop} from '../src/drag.js'
import {effectRate} from '../src/mixer.js'

const folder=process.argv.includes('--arena')?'analysis/cad/build-range/':'analysis/cad/'
const indices=process.argv.slice(2).filter(k=>!k.startsWith('--'))
const data=f=>JSON.parse(gunzipSync(readFileSync('public/art/'+f+'.bin')))
install(data('library'))
installTemplates(data('native'))
const local=p=>p.map((v,i)=>(v-origin[i])/unit)
const abs=p=>p.map((v,i)=>origin[i]+Math.round(v*unit))
const normals=[null,[0,-1,0],[0,0,-1],[-1,0,0],[1,0,0],[0,0,1],[0,1,0],[0,0,0]]
const partial=process.env.PARTIAL
const file=gunzipSync(readFileSync(folder+'drag.json.'+(partial?'tmp':'gz')),partial?{finishFlush:2}:undefined).toString().split('\n')
file.pop()
const errors={},reported={},counts={}
const limit=Number(process.env.LIMIT??2)
let sounds=0,collisions=0
for(const [i,line]of file.entries()){
 if(indices.length&&!indices.includes(String(i)))continue
 const [row,n,runs]=JSON.parse(line)
 const {model}=sceneFromLca(readFileSync(folder+'manipulate/'+i+'.lca'))
 for(const [name,start,frames]of runs){
  let effects,hits
  const tool=new DragLoop(name,model.slice(0,n),model.slice(n),local(start),(key,opts)=>effects.push([key,opts.rate]))
  const host=tool.script.host
  const original=host.Intersct
  host.Intersct=()=>{
   const hit=original()
   hits.push(+!!hit)
   return hit
  }
  for(const [j,[face,point,pos,fields,audio,queries]]of frames.entries()){
   effects=[]
   hits=[]
   const items=tool.sample(tool.items,{point:local(point),normal:normals[face]})
   // drag_checks.replay captures a full loop through the waitf,
   // including the next tick's stereo effect.
   tool.resume()
   const match=(field,a,b)=>{
    const key=name+' '+field
    counts[key]=(counts[key]||0)+1
    if(String(a)===String(b))return
    errors[key]=(errors[key]||0)+1
    const set=reported[key]??=new Set()
    if(set.has(i))return
    set.add(i)
    if(set.size<=limit)console.log(key,i,row.join(','),j,String(a).slice(0,75),String(b).slice(0,75))
   }
   match('position',abs(bounds(items).min),pos)
   match('grip',tool.script.locals.slice(7,13),fields)
   match('audio',effects,audio.map(([id,p])=>[lib.effects[id-1],effectRate(p)]))
   match('probe',hits,queries.slice(1).map(([,id])=>+!!id))
   collisions+=hits.filter(Boolean).length
   sounds+=audio.length
  }
 }
}
console.log('Drag',JSON.stringify(counts),sounds,'sounds',collisions,'contacts',JSON.stringify(errors))
assert.deepEqual(errors,{})
