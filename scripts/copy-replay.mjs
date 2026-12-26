// Replay SCL 913 and its calls to Undo when F8 climbs past the last
// available plate position. Compare the original edit and later F3/F4.
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,lib,spec,make,bounds,dims,origin,unit,expand} from '../src/data.js'
import {installTemplates,writeLca} from './cad-fixture.mjs'
import {bodyCount} from '../src/coverage.js'
import {Editor} from '../src/editor.js'

const load=stem=>JSON.parse(gunzipSync(readFileSync('public/art/'+stem+'.bin')))
install(load('library'))
installTemplates(load('native'))
const dir='analysis/cad/copy-range/'
const table=dir+'cases.json'
if(process.argv.includes('--export')){
 mkdirSync(dir,{recursive:true})
 const cases=[]
 const plates=['models','scenery','transport'].flatMap(group=>lib.categories[group]).filter(k=>spec(k).hasPlate)
 assert.equal(plates.length,24)
 for(const key of plates)for(let q=0;q<4;q++){
  // The zero-height loop makes jumps of twelve studs until clear.
  // Cases with one fewer free stud may still fit a second baseplate.
  const [,,depth]=dims(make(key,[0,0,0],q))
  const reach=Math.ceil(depth/12)*12
  for(const gap of [0,reach-1,reach]){
   const pos=[80,0,401-Math.ceil(depth)-gap]
   const scene=writeLca([make(key,[30,0,64],q),make(key,pos,q)])
   writeFileSync(dir+cases.length+'.lca',scene)
   cases.push([key,q,pos])
  }
 }
 writeFileSync(table,JSON.stringify(cases))
 console.log(cases.length,'copy scenes')
}else{
 const cases=JSON.parse(readFileSync(table))
 const reference=JSON.parse(readFileSync(dir+'copy.json'))
 assert.equal(cases.length,288)
 assert.equal(reference.length,cases.length)
 const counts={checked:0,reverted:0,updates:0},errors=[]
 for(const [i,[key,q,pos]]of cases.entries()){
  if(process.argv.length>2&&!process.argv.slice(2).includes(String(i)))continue
  const group=expand(make(key,pos,q))
  let sounds=[]
  const ed=new Editor({sync(){}},{play(name,p){sounds.push([lib.effects.indexOf(name)+1,p.pitch,p.level])}},{async store(){}})
  ed.replaceWorld(group,key)
  ed.selection=group.map(b=>b.id)
  counts.checked++
  for(const [time,command,...expected] of reference[i]){
   sounds=[]
   if(command===8)ed.copy(time)
   else ed.travel(command===21,false,time)
   if(command===8&&ed.future.length)counts.reverted++
   const sel=ed.selected
   const point=bounds(sel).min.map((v,j)=>Math.round(v*unit)+origin[j])
   const actual=[point,sel.reduce((n,b)=>n+bodyCount(b),0),ed.history.at(-1)?.bytes||0,ed.marker13,sounds]
   if(JSON.stringify(actual)!==JSON.stringify(expected))errors.push([i,key,q,pos,time,command,actual,expected])
   counts.updates++
  }
 }
 console.log('Boundary copies',counts,'differences',errors.length)
 if(errors.length)console.log(JSON.stringify(errors.slice(0,4)))
 assert.equal(errors.length,0)
}
