// Compare Master Controller's import and duplication starting positions.
import assert from 'node:assert/strict'
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,make,bounds,dims,expand,origin,unit,scale,sub,sum} from '../src/data.js'
import {writeLca,installTemplates} from './cad-fixture.mjs'
import {importCheck} from './import-check.mjs'
import {Editor} from '../src/editor.js'
import {bodyCount} from '../src/coverage.js'
import {seed,onBoard} from '../src/drag.js'
const data=stem=>JSON.parse(gunzipSync(readFileSync('public/art/'+stem+'.bin')))
install(data('library'))
installTemplates(data('native'))
const dir='analysis/cad/placement/'
const centre=[80,0,140]
const brick='bricks/00020403_l300100'
function scene(key,turn){
 const subject=make(key,centre,turn)
 const [w,h,d]=dims(subject)
 // The first piece will be added by SCL. The second one is already
 // on the board. Test copying it and importing another near the same
 // spot, so the search needs to clear wheels, studs and flat plates.
 const other=make(key,centre,turn)
 const loose=make(key,[30,0,64],turn)
 const rest=[other]
 const point=sum(centre,[.25-w/2,.1,.25-d/2])
 if(h&&w>=2&&d>=2)rest.push(make(brick,[80,Math.ceil(h/.4)*.4,140]))
 return {subject,loose,rest,point}
}
const native=p=>p.map((v,i)=>Math.round(v*unit)+origin[i])
const size=p=>scale(p,unit).map(Math.round)
if(process.argv.includes('--export')){
 mkdirSync(dir,{recursive:true})
 const keys=['bricks','models','action','minifig','scenery','transport','mymodels'].flatMap(k=>lib.categories[k])
 const cases=[]
 for(const [i,key]of keys.entries()){
  const turn=i%4
  const {loose,rest,point}=scene(key,turn)
  writeFileSync(dir+i+'.lca',writeLca([loose,...rest]))
  cases.push([key,turn,native(point)])
 }
 writeFileSync(dir+'cases.json',JSON.stringify(cases))
 console.log(cases.length,'placement scenes')
}else{
 importCheck(scene,native)
 const partial=process.env.PARTIAL
 const lines=gunzipSync(readFileSync('analysis/cad/seed.json.'+(partial?'tmp':'gz')),partial?{finishFlush:2}:undefined).toString().split('\n')
 lines.pop()
 const counts={},bad={},examples={}
 const copies=JSON.parse(readFileSync('analysis/cad/copy.json'))
 const byKey=new Map(copies.map(row=>[row[0],row]))
 for(const line of lines){
  const [key,turn,copy,point,extent,where,board,hits]=JSON.parse(line)
  if(process.argv.length>2&&!process.argv.slice(2).some(v=>key.includes(v)))continue
  const {subject,rest}=scene(key,turn)
  const items=expand(subject)
  const check=(field,a,b)=>{
   counts[field]=(counts[field]||0)+1
   if(String(a)===String(b))return
   bad[field]=(bad[field]||0)+1
   const shown=examples[field]??=new Set()
   if(shown.size<+(process.env.LIMIT??3)&&!shown.has(key))console.log(field,key,turn,copy,String(a),'vs',String(b))
   shown.add(key)
  }
  check('extents',size(bounds(items).size),extent)
  let resets=0
  const result=seed(items,scale(sub(point,origin),1/unit),rest.flatMap(expand),copy,undefined,undefined,()=>resets++)
  check(copy?'copy':'import',result&&native(bounds(result).min),where)
  if(result)check('board',onBoard(result),board)
  if(copy){
   const [_,q,pos,selected,bytes,expected,marker,resetCount]=byKey.get(key)
   assert.equal(q,turn)
   const audio=[]
   const editor=new Editor({sync(){}},{play(name,p){audio.push([lib.effects.indexOf(name)+1,p.pitch,p.level])}},{async store(){}})
   const original=expand(rest[0])
   editor.replaceWorld([...original,...rest.slice(1).flatMap(expand)],key)
   const before=editor.model
   editor.selection=original.map(b=>b.id)
   editor.copy()
   assert(!editor.held)
   const group=editor.selected
   const saved=editor.model
   check('fullCopy',native(bounds(group).min),pos)
   check('bodies',group.reduce((n,b)=>n+bodyCount(b),0),selected)
   check('history',editor.history.at(-1)?.bytes,bytes)
   check('sounds',audio,expected)
   check('resets',resets,resetCount)
   assert.equal(editor.marker13,marker)
   assert(group.every(b=>!original.some(o=>o.id===b.id)))
   editor.restoreEdit(true)
   assert.equal(editor.model,before)
   assert.deepEqual(editor.selection,original.map(b=>b.id))
   editor.restoreEdit(false)
   assert.equal(editor.model,saved)
   assert.deepEqual(editor.selection,group.map(b=>b.id))
  }
 }
 console.log('Placement',lines.length,counts,'differences',bad)
 assert.deepEqual(bad,{})
}
