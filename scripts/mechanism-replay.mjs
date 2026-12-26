import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install} from '../src/data.js'
import {runs,drive,prepare} from './replay-mechanism.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
let tests=0,scripts=0,paints=0,effects=0,errors=0
const word=n=>Math.round(n*65536/360)<<16>>16
for(const [key,controls,frames]of runs){
 if(process.argv.length>2&&!process.argv.slice(2).some(s=>key.includes(s)))continue
 const {instances}=prepare(key)
 assert.equal(instances.size,controls.length,key)
 scripts+=instances.size
 for(const [[time,pressed,x,y],states]of frames){
  for(const [index,[id,kind,parts]]of controls.entries()){
   const [[target,button],wait,moves,sounds,colours]=states[index]
   const r=instances.get(id)
   const label=key+' '+kind+' #'+id+' at '+time
   assert.equal(r.kind,kind,label)
   drive(r,time,pressed,x,y,target,button)
   const position=kind==='pennant'?r.flag.cell:parts.map(p=>{
    const part=r.parts.get(p)
    return [part.pos,part.rot.map(word)]
   })
   const expect=[wait,moves,sounds,colours]
   const actual=[+!!r.script.pc,position,r.audio,r.colours]
   if(JSON.stringify(expect)!==JSON.stringify(actual)){
    if(!r.error)console.log(label,JSON.stringify(actual),'expected',JSON.stringify(expect))
    errors++
    r.error=true
   }
   tests++
   paints+=colours.length
   effects+=sounds.length
  }
 }
}
console.log(scripts,'mechanisms,',tests,'ticks,',paints,'paint calls,',effects,'sounds,',errors,'differences')
if(process.argv.length<=2)assert.equal(scripts,87)
assert.equal(errors,0)
