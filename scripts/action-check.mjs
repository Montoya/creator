import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install} from '../src/data.js'
import {prepare,runs} from './replay-action.mjs'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))

let steps=0,sounds=0,contacts=0,errors=0
for(let i=0;i<runs.length;i++){
 if(process.argv.length>2&&!process.argv.slice(2).includes(String(i)))continue
 const {frames,apply,kind,r,colour,play}=prepare(i)
 if(kind==='lamp')assert.equal(r.colour(),colour,'Lamp '+i+' shade')
 let bad=false
 for(const [input,wait,state,audio,hits]of frames){
  const actual=apply(input)
  const expected=[wait,state,audio,hits.map(h=>+!!h)]
  if(JSON.stringify(actual)!==JSON.stringify(expected)){
   if(!bad)console.log('Action',i,kind,input[0],JSON.stringify(actual),'expected',JSON.stringify(expected))
   bad=true
   errors++
  }
  steps++
  sounds+=audio.length
  contacts+=hits.length
 }
 play.stop()
}
console.log(runs.length,'saves,',steps,'action ticks,',sounds,'sound calls,',contacts,'collision probes,',errors,'differences')
assert.equal(errors,0)
