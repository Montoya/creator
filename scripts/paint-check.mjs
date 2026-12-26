// Test the original Colour script, including sound and failed requests.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,make,spec,walk,expand} from '../src/data.js'
import {installTemplates,sceneFromLca} from './cad-fixture.mjs'
import {paintOf,bodyColour} from '../src/colours.js'
import {paintOptions,recolour} from '../src/commands.js'
import {effectRate} from '../src/mixer.js'
const data=stem=>JSON.parse(gunzipSync(readFileSync('public/art/'+stem+'.bin')))
install(data('library'))
installTemplates(data('native'))
const dir='analysis/cad/manipulate/'
const cases=JSON.parse(readFileSync(dir+'cases.json'))
const partial=process.env.PARTIAL
const lines=gunzipSync(readFileSync('analysis/cad/paint.json.'+(partial?'tmp':'gz')),partial?{finishFlush:2}:undefined).toString().split('\n')
lines.pop()
const totals={},bad={},shown={}
let sounds=0
for(const line of lines){
 const [key,ids,frames]=JSON.parse(line)
 if(process.argv.length>2&&!process.argv.slice(2).some(s=>String(key).includes(s)))continue
 const imported=Number.isInteger(key)
 const model=imported?sceneFromLca(readFileSync(dir+key+'.lca')).model:expand(make(key,[80,0,140]))
 let group=imported?model.slice(0,cases[key][1].length):model
 const rest=model.slice(group.length)
 const map=new Map()
 let k=4097
 for(const [i,b]of group.entries())for(const node of walk(spec(b.key).root)){
  map.set(imported?k++:node.id,[i,node])
 }
 const bodies=ids.map(id=>{
  assert(map.has(id),key+' missing #'+id)
  const [i,node]=map.get(id)
  // Type-6 containers (such as the trike hinge) have their own
  // blank CAD record. ColBrick descends to the type-2 children.
  return [i,node.flags?.[0]&4?null:bodyColour(node)]
 })
 let label
 const check=(field,a,b)=>{
  totals[field]=(totals[field]||0)+1
  if(String(a)===String(b))return
  bad[field]=(bad[field]||0)+1
  const seen=shown[field]??=new Set()
  if(!seen.has(key)&&seen.size<+(process.env.LIMIT??3))console.log(field,key,label,String(a).slice(0,72),'vs',String(b).slice(0,72))
  seen.add(key)
 }
 for(const [tick,[value,mask,first,colours,audio]]of frames.entries()){
  label=tick+'@'+value
  const options=paintOptions(group)
  check('mask',options.mask,mask)
  check('first',options.current,first)
  const heard=[]
  const changed=recolour(group,value===-1?null:value,value===-1?-1:1,(code,q)=>heard.push([code,q.rate]),[...group,...rest])
  if(changed)group=changed
  check('after',bodies.map(([i,part])=>part?(paintOf(group[i],part)??part.current):-1),colours)
  check('audio',heard,audio.map(([id,p])=>[lib.effects[id-1],effectRate(p)]))
  sounds+=audio.length
 }
}
console.log('Paint',lines.length,totals,sounds,'sounds',bad,'affected',Object.fromEntries(Object.entries(shown).map(([field,v])=>[field,v.size])))
assert.deepEqual(bad,{})
