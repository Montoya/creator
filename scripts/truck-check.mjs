// Compare live articulated vehicles with the original chassis scripts,
// starting with the stud contacts before CAD assigns each trailer.
import assert from 'node:assert/strict'
import {readFileSync,writeFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,make,expand,spec,dims,walk} from '../src/data.js'
import {contact} from '../src/connections.js'
import {scriptRandom} from '../src/random.js'
import {makeApp} from './test-play.mjs'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const keys=Object.keys(lib.catalog).filter(k=>k.includes('and trailer'))
const report='analysis/cad/truck-'
const exporting=process.argv.includes('--export')
const attachments={},graphs={}
for(const key of keys){
 scriptRandom.seed(128)
 const items=expand(make(key,[75,0,60]))
 const {play}=makeApp(items)
 const a=play.units[0].runtime
 const {root,driver,chassis}=a
 const sections=chassis.sections
 attachments[key]=[root.node.id,driver.node.id,sections.map(s=>[s.node.id,s.children.map(id=>a.body(id).node.id)])]
 if(exporting){
  // CAD has a separate type-2 node for each of the chassis surfaces.
  const sites=items.flatMap(b=>b===chassis.base.b?sections.map(s=>({b,id:s.node.children[0].id,section:s.node.id,members:new Set(walk(s.node))})):[{b,id:spec(b.key).root.id}])
  const mates=(p,q)=>p.b!==q.b&&contact(p.b,q.b,(pin,socket)=>(!p.section||p.members.has(pin))&&(!q.section||q.members.has(socket)))
  const rows=sites.map((p,i)=>[...p.b.pos.map(v=>Math.round(v*80)),Math.round(dims(p.b)[1]*80),1,
    sites.flatMap((q,j)=>mates(p,q)?[j+1]:[]),sites.flatMap((q,j)=>mates(q,p)?[j+1]:[])])
  graphs[key]=[root.node.id,driver.node.id,sites.map(p=>[p.id,p.section||0]),rows]
  continue
 }
 const frames=JSON.parse(readFileSync(report+key.slice(7,11)+'.json'))
 const sounds=[]
 const host=a.program.host,sound=host.sound
 host.sound=(id,pitch,volume,channel)=>{
  sounds.push([id,pitch,volume])
  return sound(id,pitch,volume,channel)
 }
 a.figure.host.sound=host.sound
 a.scripts[888].run=()=>{}
 const word=x=>Math.round(x*65536/360)<<16>>16
 const names=['SPEED','TOP SPEED','REVERSE','HIT BRAKES','STOPPED','PHASE','JACK-KNIFE']
 let failures=0
 for(const [[time,user,clicked,drive,steer,brake,pitch,hit],target]of frames){
  sounds.length=0
  if(time){
   a.clicked=clicked
   Object.assign(a.counters,{10:drive,11:steer,12:pitch})
   a.collision=()=>{a.chassis.update();return hit?a.collider:0}
   a.markers[9]=+brake
   a.update(time/1000,.04,user?{stop:brake}:null)
  }
  const actual=[...root.size,...root.pos,...names.map(n=>a.props[n]),...sections.flatMap(s=>[...s.pos,...s.rot.map(word)]),+!!a.program.pc,sounds]
  if(JSON.stringify(actual)!==JSON.stringify(target)&&++failures<=4){
   console.log(time,JSON.stringify(actual.flatMap((v,i)=>JSON.stringify(v)!==JSON.stringify(target[i])?[[i,v,target[i]]]:[])))
  }
 }
 console.log(key,frames.length,'updates,',failures,'differences')
 assert.equal(failures,0)
}
if(exporting){
 writeFileSync(report+'contacts.json',JSON.stringify(graphs))
 console.log('Exported',keys.length,'truck and trailer groups')
}else assert.deepEqual(attachments,JSON.parse(readFileSync(report+'mounts.json')))
