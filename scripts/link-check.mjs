// Shift-link runs the original script against component IDs, including
// selections spanning multiple objects and turning or tilting subparts.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,lib,walk,spec,origin,unit,bounds} from '../src/data.js'
import {installTemplates,sceneFromLca} from './cad-fixture.mjs'
import {StudLink} from '../src/pin.js'
import {effectRate} from '../src/mixer.js'

const folder=process.argv.includes('--arena')?'analysis/cad/build-range/':'analysis/cad/'
const indices=process.argv.slice(2).filter(k=>!k.startsWith('--'))
const data=stem=>JSON.parse(gunzipSync(readFileSync('public/art/'+stem+'.bin')))
install(data('library'))
installTemplates(data('native'))
const cases=gunzipSync(readFileSync(folder+'pin.json.gz')).toString().trim().split('\n')
const count={},bad={},examples={}
const max=Number(process.env.LIMIT??2)
for(const [index,line]of cases.entries()){
 if(indices.length&&!indices.includes(String(index)))continue
 const [row,ids,selected,frames]=JSON.parse(line)
 const {model}=sceneFromLca(readFileSync(folder+'manipulate/'+index+'.lca'))
 const group=model.slice(0,ids.length)
 let sounds=[]
 const tool=new StudLink(group,model.slice(ids.length),(key,opts)=>sounds.push([key,opts.rate]))
 const byId=new Map(),mapped=new Map()
 for(const [i,b]of group.entries()){
  let id=ids[i]
  for(const node of walk(spec(b.key).root)){
   byId.set(id,{brick:b,info:{node}})
   mapped.set(tool.ids.get(b.id).byNode.get(node.id),id++)
  }
 }
 let j=-1
 function check(key,a,b){
  count[key]=(count[key]||0)+1
  if(String(a)===String(b))return
  bad[key]=(bad[key]||0)+1
  const cases=examples[key]??=new Set()
  if(cases.has(index))return
  cases.add(index)
  if(cases.size<=max)console.log(key,index,row.join(','),j,String(a).slice(0,64),String(b).slice(0,64))
 }
 check('selection',tool.selected.map(id=>mapped.get(id)),selected)
 for(const [[id,face,p,down],local,pin,marker,ccel,pos,audio]of frames){
  j++
  sounds=[]
  const hit=face?{...byId.get(id),point:p.map((v,i)=>(v-origin[i])/unit),normalY:face===6?1:-1}:undefined
  if(j)tool.update(hit,down)
  const actual=tool.vm.locals
  check('object',mapped.get(actual[0])||0,local[0])
  check('orientation',actual[7],local[7])
  check('offset',actual.slice(17,21),local.slice(17,21))
  check('state',actual.slice(4,7),local.slice(4,7))
  for(const [name,k,v]of [['pin',956,pin],['marker',962,marker]]){
   const body=tool.bodies[k]
   check(name+' visible',body.parent===0,v[0]===0)
   if(v[0]===0)check(name,[body.pos,body.size],v.slice(1))
  }
  check('colour',tool.bodies[962].cell,Buffer.from(ccel,'hex')[5])
  check('position',bounds(tool.proposal()).min.map((v,i)=>Math.round(v*unit)+origin[i]),pos)
  check('audio',sounds,audio.map(([id,p])=>[lib.effects[id-1],effectRate(p)]))
 }
}
console.log('Link',JSON.stringify(count),'mismatches',JSON.stringify(bad))
assert.deepEqual(bad,{})
