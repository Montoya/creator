// Replay changes past the end of the disc's circular history buffer.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,dims,unit,origin,make,expand} from '../src/data.js'
import {properties,changeProperties} from '../src/figures.js'
import {warnBeforeLeaving,DragHistory,insertBytes,stepBytes,writeProperties} from '../src/history.js'
import {bodyCount} from '../src/coverage.js'
import {installTemplates,sceneFromLca} from './cad-fixture.mjs'
import {defaultColour} from '../src/colours.js'
import {move} from '../src/connections.js'
import {DragLoop} from '../src/drag.js'
import {Editor} from '../src/editor.js'

const prompts=JSON.parse(readFileSync('analysis/cad/confirm.json'))
for(const [mode,marker,clean,asked]of prompts)assert.equal(warnBeforeLeaving(marker,clean),asked,mode)
console.log(prompts.length,'VB5 Build, Play and world import warnings matched')
const source=name=>JSON.parse(gunzipSync(readFileSync(name)))
install(source('public/art/library.bin'))
installTemplates(source('public/art/native.bin'))
const ed=new Editor({sync(){}},{play(){},pair(){}},{async store(){}})
ed.model=sceneFromLca(readFileSync('analysis/cad/placement/2.lca')).model
const id=ed.model[0].id
const item=()=>ed.model.find(b=>b.id===id)
const log=source('analysis/cad/history.json.gz')
let peak=0,missed=0
for(const [i,[cmd,n,pose,bytes]]of log.entries()){
 const [kind,value]=cmd
 if(kind==='pick')ed.select(item())
 else if(kind==='paint')ed.paintSelection(value)
 else if(kind==='move'){
  let parts=ed.selected
  for(const delta of cmd.slice(1))parts=move(parts,ed.rest,delta)
  const drag=new DragHistory()
  for(const delta of cmd.slice(1))drag.move()
  ed.finishMotion(parts.some((b,i)=>String(b.pos)!==String(ed.selected[i].pos))?parts:null,drag.bytes)
 }else if(kind==='rotate')ed.turn()
 else if(kind==='remove')ed.remove()
 else{
  const available=kind==='undo'?ed.history:ed.future
  assert.equal(available.length?0:-1,value,'action '+i)
  if(!available.length)missed++
  ed.travel(kind==='undo',false,1000+i*440)
 }
 const loaded=ed.history.reduce((sum,record)=>sum+record.bytes,0)
 assert.equal(loaded,bytes,'history at '+i+' '+cmd)
 peak=Math.max(peak,loaded)
 const b=item()
 const at=b?[...b.pos.map((v,j)=>Math.round(v*unit)+origin[j]),...dims(b).map(v=>Math.round(v*unit)),defaultColour(b)]:null
 assert.deepEqual([ed.selected.length,at],[n,pose],'state at '+i+' '+cmd)
}
console.log('Edit buffer',log.length,'actions,',peak,'bytes peak,',missed,'unchanged at limits')
const records=JSON.parse(readFileSync('analysis/cad/properties.json'))
let writes=0
for(const [key,field,frames]of records.history){
 const editor=new Editor({sync(){}},{play(){},pair(){}},{async store(){}})
 const item=make(key,[75,0,120])
 editor.replaceWorld([item],key)
 for(const [[op,value],expected,n,bytes]of frames){
  const b=editor.model[0]
  if(op==='pick')editor.select(b)
  else if(op==='edit'){
   const valueOf=typeof expected==='boolean'?!!value:value
   writeProperties(editor,new Map([[b.id,changeProperties(b,{[field]:valueOf})]]))
   assert(editor.dirty)
  }else if(op==='move'){
   editor.update([{...b,pos:[76,0,120]}],editor.selection,stepBytes)
  }else editor.restoreEdit(op==='undo')
  const count=editor.selected.reduce((sum,item)=>sum+bodyCount(item),0)
  const total=editor.history.reduce((sum,entry)=>sum+entry.bytes,0)
  assert.deepEqual([properties(editor.model[0])[field],count,total],[expected,n,bytes],key+' '+field+' '+op)
  writes++
 }
}
console.log(writes,'object settings, movement and undo/redo states matched')
const placements=source('analysis/cad/insert.json.gz')
for(const [index,key,copy,count,costs]of placements){
 const prior=expand(make(key)),group=expand(make(key))
 const previous=copy?prior.map(b=>b.id):[]
 assert.equal(group.reduce((n,b)=>n+bodyCount(b),0),count,key)
 const drag=new DragHistory()
 const bytes=()=>insertBytes(prior,previous,group,drag)
 const states=[bytes()-6]
 for(let i=0;i<4;i++){drag.move();states.push(bytes()-6)}
 states.push(bytes())
 assert.deepEqual(states,costs,'insert '+index+' '+key+' copy '+copy)
}
console.log(placements.length,'new and copied parts with matching placement history')
const cancelled=JSON.parse(readFileSync('analysis/cad/cancellation.json'))
for(const [key,op,states]of cancelled){
 const editor=new Editor({sync(){}},{play(){},pair(){}},{async store(){}})
 const previous=expand(make(key,[30,0,64],2)),loop=new DragLoop('master',previous,[],null,()=>{})
 editor.replaceWorld(previous,key)
 editor.selection=op==='insert'?[]:previous.map(b=>b.id)
 loop.history.move()
 const placing=op==='copy'||op==='insert'
 if(placing){
  const next=expand(make(key,states[2][4].map((v,i)=>(v-origin[i])/unit)))
  editor.hold(next)
  Object.assign(editor.held,{loop,next})
 }else{
  const next=previous.map(b=>({...b,pos:[32,.4,65]}))
  editor.drag={items:previous,rest:[],climb:true,loop,next}
  if(op==='rotate'){editor.turn();editor.paintSelection(1)}
 }
 editor.cancelMotion()
 assert(!editor.dirty)
 for(const [i,[actions,count,bytes,detached,expectedPosition]] of states.entries()){
  if(i>1)editor.restoreEdit(i%2===1)
  const size=editor.history.reduce((sum,s)=>sum+s.bytes,0)
  const bodies=editor.selected.reduce((n,b)=>n+bodyCount(b),0)
  if(!placing)assert.deepEqual(editor.model[0].pos.map((x,i)=>Math.round(x*unit)+origin[i]),expectedPosition,key+' '+op+' '+i)
  const canUndo=Number(!!editor.history.length)+2*Number(!!editor.future.length)
  assert.deepEqual([canUndo,bodies,size,placing&&editor.model.length===previous.length],[actions,count,bytes,detached],key+' '+op+' frame '+i)
 }
}
console.log(cancelled.length,'cancelled movement, import and copy sequences with undo/redo matched')
