// Run the Steps viewer's ordering against the original BuildIns groups.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world,make,expand,spec,origin,unit} from '../src/data.js'
import {selectionGraph,selectBodies,owners,instructionBodies} from '../src/body-selection.js'
import {buildingOrder} from '../src/structure.js'
import {selectModes} from '../src/commands.js'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const partial=process.env.PARTIAL
const lines=gunzipSync(readFileSync('analysis/cad/steps.json.'+(partial?'tmp':'gz')),partial?{finishFlush:2}:undefined).toString().split('\n')
lines.pop()
let fine=0,total=0,steps=0,joints=0,bad=0,mixed=0
const sets=new Set()
for(const line of lines){
 const [key,cases]=JSON.parse(line)
 if(process.argv.length>2&&!process.argv.slice(2).some(s=>key.includes(s)))continue
 const all=key.startsWith('models/')?expand(make(key,spec(key).root.pos.map((v,i)=>(v-origin[i])/unit))):world(key)
 const parts=all.filter(b=>!spec(b.key).scenery)
 const groups=selectionGraph(parts)
 const contact=new Map()
 for(const group of groups.values())for(const part of group.parts)contact.set(part.id,part)
 for(const [who,mode,chosen,stages]of cases){
  for(const id of chosen)assert(contact.has(id),key+' unrecognised body '+id)
  const selected=who?selectBodies(contact.get(who),selectModes[mode]):chosen.map(i=>contact.get(i))
  assert.deepEqual(selected.map(t=>t.id),chosen)
  const items=owners(selected)
  const expected=stages.map(stage=>{
   const target=owners(stage.map(i=>contact.get(i)))
   if(target.length!==1)mixed++
   if(stage.length>1)joints++
   return target[0].id
  })
  const ordered=instructionBodies(selected)
  const actual=buildingOrder(items,groups).map(b=>b.id)
  if(JSON.stringify(ordered.map(g=>g.map(b=>b.id)))!==JSON.stringify(stages))fine++
  total++;steps+=stages.length
  if(String(actual)!==String(expected)){
   const i=actual.findIndex((k,i)=>k!==expected[i])
   if(bad++<+(process.env.LIMIT??3))console.log(key,who,mode,i,actual.slice(i,i+5).join(','),'vs',expected.slice(i,i+5).join(','))
   sets.add(key)
  }
 }
}
console.log(lines.length,'scenes',total,'selections',steps,'steps',joints,'multipart',mixed,'split groups',bad,'differences in',sets.size,'scenes',fine,'internal')
assert.equal(mixed,0)
assert.equal(bad,0)
assert.equal(fine,0)
