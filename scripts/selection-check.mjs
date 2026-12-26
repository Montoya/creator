// Real WLD contacts, multipart ownership, modes 0..6 and NewCol masks.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world,make,expand,spec,walk,origin,unit} from '../src/data.js'
import {graph} from '../src/structure.js'
import {selectBodies,selectParts,selectionGraph} from '../src/body-selection.js'
import {paintOptions,selectModes} from '../src/commands.js'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const partial=process.env.PARTIAL
const lines=gunzipSync(readFileSync('analysis/cad/selection.json.'+(partial?'tmp':'gz')),partial?{finishFlush:2}:undefined).toString().split('\n')
lines.pop()
const count={},bad={},examples={},modes={},sets={},limit=Number(process.env.LIMIT??2)
const id=b=>spec(b.key).root.id
for(const line of lines){
 const [key,records,cases]=JSON.parse(line)
 if(process.argv.length>2&&!process.argv.slice(2).some(s=>key.includes(s)))continue
 const all=key.startsWith('models/')?expand(make(key,spec(key).root.pos.map((v,i)=>(v-origin[i])/unit))):world(key)
 const parts=all.filter(b=>!spec(b.key).scenery)
 const byId=new Map()
 for(const b of parts)for(const n of walk(spec(b.key).root))byId.set(n.id,b)
 const net=graph(parts)
 const groups=selectionGraph(parts)
 const contact=new Map()
 for(const group of groups.values())for(const part of group.parts)contact.set(part.id,part)
 const compact=ids=>[...new Set(ids.map(k=>byId.get(k)).filter(Boolean))]
 const labels=items=>items.map(id)
 const sorted=items=>labels(items).sort((a,b)=>a-b)
 function check(type,who,mode,a,b){
  count[type]=(count[type]||0)+1
  if(String(a)===String(b))return true
  bad[type]=(bad[type]||0)+1
  sets[key]=(sets[key]||0)+1
  if(type==='selection'||type==='mask'){
   const label=type+'_'+mode
   modes[label]=(modes[label]||0)+1
  }
  const shown=examples[type]??=new Set()
  if(shown.size<limit&&!shown.has(who)&&(!process.env.MODE||process.env.MODE===mode)){
   shown.add(who)
   console.log(type,key,who,mode,String(a).slice(0,73),'vs',String(b).slice(0,73))
  }
  return false
 }
 const adj=new Map(parts.map(b=>[b,[[],[]]]))
 for(const [k,,,,,,,,,up,down]of records){
  const body=byId.get(k)
  if(!body)continue
  const node=contact.get(k)
  if(node){
   check('colour',k,'body',node.colour,(records.find(r=>r[0]===k)[2]>>3)-2)
   for(const [name,other]of [['above',up],['below',down]]){
    const expected=[...new Set(other.filter(x=>contact.has(x)))]
    check('links',k,name,node[name].map(q=>q.id),expected)
   }
  }
  const [a,d]=adj.get(body)
  a.push(...up)
  d.push(...down)
 }
 for(const b of parts){
  for(const [i,name]of ['above','below'].entries()){
   const expected=compact(adj.get(b)[i]).filter(k=>k!==b)
   const actual=[...net.get(b)[name]]
   if(check('adjacent',id(b),name,sorted(actual),sorted(expected)))check('edges',id(b),name,labels(actual),labels(expected))
  }
 }
 for(const [who,tests]of cases){
  const brick=byId.get(who)
  if(!brick)continue
  for(const [i,[mask,chosen]]of tests.entries()){
   const mode=selectModes[i]
   const selected=selectBodies(contact.get(who),mode)
   const actual=selectParts(brick,parts,mode,contact.get(who).body.node,groups)
   check('individual',who,mode,selected.map(t=>t.id),chosen)
   const expected=compact(chosen)
   if(check('selection',who,mode,sorted(actual),sorted(expected)))check('order',who,mode,labels(actual),labels(expected))
   check('mask',who,mode,paintOptions(actual).mask,mask)
  }
 }
}
console.log('Selections',lines.length,count,'differences',bad)
if(Object.keys(bad).length)console.log(JSON.stringify(modes),Object.entries(sets).sort((a,b)=>b[1]-a[1]).slice(0,7))
assert.deepEqual(bad,{})
