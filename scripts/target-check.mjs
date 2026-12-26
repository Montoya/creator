// Compare Target's complete StrucDim results, including articulated limbs.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world,make,expand,spec,origin,unit} from '../src/data.js'
import {selectionGraph,structureBox} from '../src/body-selection.js'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const lines=gunzipSync(readFileSync('analysis/cad/targets.json.gz')).toString().trim().split('\n')
let count=0,bad=0,missed=0
const sets=new Set()
for(const line of lines){
 const [key,trials]=JSON.parse(line)
 if(process.argv.length>2&&!process.argv.slice(2).some(s=>key.includes(s)))continue
 const all=key.startsWith('models/')?expand(make(key,spec(key).root.pos.map((v,i)=>(v-origin[i])/unit))):world(key)
 const parts=all.filter(b=>!spec(b.key).scenery)
 const groups=selectionGraph(parts)
 const contact=new Map()
 for(const group of groups.values())for(const part of group.parts)contact.set(part.id,part)
 for(const [who,...native]of trials){
  const picked=contact.get(who)
  if(!picked){
   if(missed++<3)console.log('Missing',key,who,native)
   continue
  }
  const {min,size}=structureBox(picked.item,parts,picked.body.node,groups)
  const actual=[...min,...size].map((v,i)=>Math.round(v*unit)+(origin[i]||0))
  count++
  if(String(actual)!==String(native)){
   if(bad++<+(process.env.LIMIT??3))console.log(key,who,picked.item.key,actual.join(','),'vs',native.join(','))
   sets.add(key)
  }
 }
}
console.log('Target',lines.length,'scenes',count,'boxes',missed,'missing',bad,'differences in',sets.size,'scenes')
assert.equal(missed,0)
assert.equal(bad,0)
