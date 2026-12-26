// Feed clicks, Ctrl toggles, undo and redo through the actual editor.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world,make,expand,spec,walk,origin,unit,memberOrder} from '../src/data.js'
import {Editor} from '../src/editor.js'
import {selectModes,selectCommand} from '../src/commands.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const partial=process.env.PARTIAL
const rows=gunzipSync(readFileSync('analysis/cad/undo.json.'+(partial?'tmp':'gz')),partial?{finishFlush:2}:undefined).toString().split('\n')
rows.pop()
const count={},bad={},seen={},limit=Number(process.env.LIMIT??3)
const id=b=>spec(b.key).root.id
for(const row of rows){
 const [key,frames]=JSON.parse(row)
 if(process.argv.length>2&&!process.argv.slice(2).some(s=>key.includes(s)))continue
 const all=key.startsWith('models/')?expand(make(key,spec(key).root.pos.map((v,i)=>(v-origin[i])/unit))):world(key)
 const editor=new Editor({sync(){}},{},{async store(){}})
 editor.model=all
 const parts=editor.editable,byId=new Map(),lookup=new Map()
 for(const b of parts){
  lookup.set(b.id,b)
  for(const n of walk(spec(b.key).root))byId.set(n.id,[b,n])
 }
 const compact=ids=>[...new Set(ids.map(k=>byId.get(k)?.[0]).filter(Boolean))]
 const sorted=a=>a.slice().sort((x,y)=>x-y)
 let previous=[]
 for(const [step,[cmd,chosen,order]]of frames.entries()){
  const [who,mode,ctrl,flags]=cmd
  const check=(type,a,b)=>{
   count[type]=(count[type]||0)+1
   if(String(a)===String(b))return true
   bad[type]=(bad[type]||0)+1
   const list=seen[type]??=new Set()
   if(process.env.EXAMPLES===type||!list.has(key)&&list.size<limit)console.log(type,key,step,String(cmd),String(a).slice(0,90),'vs',String(b).slice(0,90))
   list.add(key)
   return false
  }
  const expected=compact(chosen).map(id)
  if(cmd.length>2){
   assert(byId.has(who),key+' missing body '+who+' at '+step)
   const [b,node]=byId.get(who)
   editor.mode=selectModes[mode]
   const options=mode|(ctrl?(previous.includes(b.id)?0x1000:0x800):0)
   check('flags',options,flags)
   const direct=selectCommand(editor.mode,b,parts,previous,ctrl,node,editor.pickGraph).map(v=>id(lookup.get(v)))
   if(check('isolated',sorted(direct),sorted(expected)))check('isolatedOrder',direct,expected)
   editor.select(b,ctrl,node)
  }else if(who==='parent'){
   const ids=editor.members.map(b=>b.id)
   const duplicate=editor.duplicate()
   check('copy',duplicate.map(id),expected)
   check('copyChildren',memberOrder(duplicate).map(id),order)
   editor.selection=ids
  }else editor.travel(who===0,false,1000+step*440)
  const selected=editor.selected
  const label=cmd.length>2?ctrl?'toggle':'pick':who==='parent'?'parent':who===0?'undo':'redo'
  if(check(label,sorted(selected.map(id)),sorted(expected))){
   check('order',selected.map(id),expected)
   const actual=memberOrder(selected).map(id)
   if(check('members',sorted(actual),sorted(order)))check('placementOrder',actual,order)
  }
  if(process.env.TRACE)console.log(step,String(cmd),expected.join(),selected.map(id).join(),editor.history.length,editor.future.length)
  previous=compact(chosen).map(b=>b.id)
 }
}
console.log('Edit history',rows.length,count,'differences',bad)
assert.deepEqual(bad,{})
