// Check full saved assemblies against Intersct, Link(1), and IsLinked.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,spec,make,expand,walk,unit,bounds,sub,orderedSelection} from '../src/data.js'
import {installTemplates,readLca,sceneFromLca} from './cad-fixture.mjs'
import {touchesFloor,linkedOnGrid} from '../src/coverage.js'
import {CollisionHistory,intersects,linkTest,linkedGroup,translate} from '../src/connections.js'
const data=f=>JSON.parse(gunzipSync(readFileSync('public/art/'+f+'.bin')))
install(data('library'))
installTemplates(data('native'))
const partial=process.env.PARTIAL
const file=gunzipSync(readFileSync('analysis/cad/clearance.json.'+(partial?'tmp':'gz')),partial?{finishFlush:2}:undefined).toString().split('\n')
file.pop()
const count={},bad={},seen={},incidence={}
const limit=Number(process.env.LIMIT??3)
for(const line of file){
 const [index,key,turn,trials]=JSON.parse(line)
 if(process.argv.length>2&&!process.argv.slice(2).some(k=>key.includes(k)))continue
 const whole=make(key,[30,0,64],turn)
 const n=expand(whole).length
 const fileData=readFileSync('analysis/cad/placement/'+index+'.lca')
 const all=sceneFromLca(fileData).model
 // sceneFromLca can substitute an identical catalogue part, whose IDs
 // start at one. Relate those to the original record numbers.
 const ids=new Map()
 let entry=0
 const register=node=>{
  if((node.flags?.[0]&6)===4&&node.children)return node.children.forEach(register)
  const b=all[entry++]
  const source=[...walk(node)]
  ids.set(b.id,new Map([...walk(spec(b.key).root)].map((part,i)=>[part.id,source[i].id])))
 }
 readLca(fileData).children.forEach(register)
 assert.equal(entry,all.length)
 const pair=last=>last?[ids.get(last.item).get(last.left),ids.get(last.b.id).get(last.right)].join():'-'
 const items=all.slice(0,n),rest=all.slice(n)
 // Unlink mode 7 retains the complete parent of this imported kit.
 orderedSelection(items,items.map(b=>b.id))
 const from=bounds(items).min
 let attached=false
 const history=new CollisionHistory()
 for(const [x,y,z,hit,link,floor,joined,warm,firstId,warmId]of trials){
  const group=translate(items,sub([80+x/unit,y/unit,140+z/unit],from))
  const check=(field,a,b)=>{
   count[field]=(count[field]||0)+1
   if(a===b)return
   bad[field]=(bad[field]||0)+1
   const label=field+' '+(a?'extra':'missed')
   incidence[label]=(incidence[label]||0)+1
   const shown=seen[field]??=new Set()
   if(process.env.EXAMPLES===field||shown.size<limit&&!shown.has(key))console.log(field,key,turn,x,y,z,a,b,'raw',hit,link,floor,joined)
   shown.add(key)
  }
  const fresh=new CollisionHistory()
  check('collision',+intersects(group,rest,undefined,fresh),+!!hit)
  if(warm!=null){
   check('sequence',+intersects(group,rest,undefined,history),+!!warm)
   if(hit>0)check('coldPair',pair(fresh.last),[firstId,hit].join())
   if(warm>0)check('warmPair',pair(history.last),[warmId,warm].join())
  }
  check('link',linkTest(group,rest),link)
  // Until the next committed Link(2), IsLinked sees the existing
  // links and the candidate floor height computed by Link(1).
  if(!link&&floor!=null)check('preview',+(attached||group.some(touchesFloor)),floor)
  if(joined!=null){
   attached=group.some(a=>rest.some(b=>linkedOnGrid(a,b)))
   check('joined',+linkedGroup(group,rest),joined)
  }
 }
}
console.log('Clearance',file.length,count,bad,incidence,Object.fromEntries(Object.entries(seen).map(([k,v])=>[k,v.size])))
if(process.env.KEYS)for(const [k,items]of Object.entries(seen))console.log(k,[...items].slice(0,20).join(','))
assert.deepEqual(bad,{})
