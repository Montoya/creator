import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {DetonatorPanel} from '../src/detonator-panel.js'

const events=JSON.parse(readFileSync('analysis/cad/detonators.json'))
const sounds=JSON.parse(readFileSync('public/art/sounds.json'))
const expected=Array.from({length:8},()=>({hidden:false}))
let actual=[],now=0
const panel=new DetonatorPanel(()=>{},(row,kind)=>actual.push([row.col+1,kind]),key=>actual.push(sounds[key][0]))

for(const [i,[command,index,writes]]of events.entries()){
 const messages=[]
 let colour
 for(const [op,target,value,frame]of writes){
  if(op==='marker'){
   if(target===4)colour=value
   else{
    // At timeout VB writes both markers again after det_Click. SCL
    // sees a single change before its next frame.
    if(String(messages.at(-1))!==String([colour,value]))messages.push([colour,value])
   }
  }
  if(op==='sound')messages.push('I0'+target+'.wav')
  if(typeof target!=='string')continue
  const k=Number(target.at(-2))-1
  const row=expected[k]
  if(op==='visible')row.hidden=!value
  if(op==='enabled')row.enabled=!!value
  if(op==='tag'&&target.startsWith('expl_clock'))row.count=value==='off'?null:Math.max(0,+value)
  if(op==='picture'){
   if(target.startsWith('det'))row.plunger=frame===2
   if(target.startsWith('expl_bang'))row.random=frame===4
   if(target.startsWith('expl_clock'))row.clock=frame===5?null:frame-6
  }
 }
 actual=[]
 if(command==='show')panel.open(index,now)
 else if(command==='clock'){
  panel.advance(now+99)
  panel.advance(now+=100)
 }else if(command!=='random')panel.press(panel.rows[index-1],command==='bang'?'random':command)
 const label=command+' at step '+i
 assert.deepEqual(actual,messages,label)
 const visible=panel.rows.map(({col,charges,...values})=>values)
 assert.deepEqual(visible,expected,label)
}
for(let mask=0;mask<256;mask++){
 panel.open(mask,now)
 for(const row of panel.rows){
  assert.equal(row.enabled,!!(mask&(1<<row.col)))
  if(row.hidden||!row.enabled){
   actual=[]
   panel.click(row,'instant')
   assert.deepEqual(actual,[])
  }
 }
}
console.log('VB5 detonator panel matched',events.length,'events and 256 colour masks')
