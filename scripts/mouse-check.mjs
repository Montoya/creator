// Same screen samples and Mouse3D return values as the native controller.
// Picking geometry is compared independently in hit-check and pointer-check.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,origin,unit,spec,walk} from '../src/data.js'
import {Editor} from '../src/editor.js'
import {BuildPointer} from '../src/pointer.js'
import {Script} from '../src/scl.js'
import {CommandHold,CommandTimers} from '../src/commands.js'
import {effectRate} from '../src/mixer.js'
import {installTemplates,sceneFromLca} from './cad-fixture.mjs'
const file=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(file('library'))
installTemplates(file('native'))
const commands=JSON.parse(readFileSync('analysis/cad/commands.json'))
let count=0
for(const path of commands){
 const timers=new CommandTimers()
 let time=1000
 for(const [key,delta,accepted,state]of path){
  time+=delta
  const remaining=timers.remaining(key,time)
  assert.equal(+timers.request(key,time),accepted)
  assert.deepEqual(timers.next,state)
  const hold=new CommandHold(key,remaining)
  while(!hold.advance(lib.frameMs))assert.ok(hold.time<780)
  const deadline=accepted?state[{1:0,2:1,8:2,9:2,21:3,22:3}[key]]:time+remaining
  assert.ok(time+hold.fired>deadline&&time+hold.fired-lib.frameMs<=deadline)
  count++
 }
}
console.log(commands.length,'Master Controller key sequences and',count,'timer decisions passed')
const gestures=['mouse','drag-frames'].flatMap(name=>JSON.parse(readFileSync('analysis/cad/'+name+'.json')))
const source=readFileSync('analysis/cad/placement/2.lca')
const local=a=>a.map((v,j)=>(v-origin[j])/unit)
const absolute=a=>a.map((v,j)=>Math.round(v*unit)+origin[j])
let samples=0,pairs=0,drags=0,ignored=0
// Observe the actual VM bindings without adding tracing in the game.
const run=Script.prototype.run
const queries=[]
Script.prototype.run=function(...args){
 if(this.name!=='master')return run.apply(this,args)
 const query=this.host.Mouse3D
 this.host.Mouse3D=(mode,...rest)=>{queries.push(mode);return query(mode,...rest)}
 try{return run.apply(this,args)}
 finally{this.host.Mouse3D=query}
}
const errors={}
for(const browser of [false,true])for(const [i,events]of gestures.entries()){
 let hit,point,effects=[]
 const audio={
  pair(key,reverse=false){
   effects.push([key,effectRate(reverse?65:64)],[key,effectRate(reverse?64:65)])
  },
  play(key,options){effects.push([key,options.rate])}
 }
 // This isolated trace uses the full 476 × 355 console throughout.
 const view={
  viewport:{width:476,height:355},
  sync(){},pick:()=>hit,canvas:{getBoundingClientRect:()=>({left:0,top:0,width:476,height:355})},
  ground:(e,y)=>[point[0],y,point[2]],vertical:()=>point[1],
  focus:local([2002480,1024,2003600]),pitch:0,azimuth:0,range:0
 }
 const ed=new Editor(view,audio,{async store(){}})
 const queue=new Map()
 let id=0
 const pointer=new BuildPointer(ed,fn=>{queue.set(++id,fn);return id},k=>queue.delete(k))
 const pulse=t=>{
  for(const [n,run] of Array.from(queue)){
   queue.delete(n)
   run(t)
  }
 }
 const model=ed.model=sceneFromLca(source).model
 const ids=model.map(b=>b.id)
 let down=0
 for(const [j,[args,[pc,calls,fields,selection,sounds,positions]]]of events.entries()){
  const [clientX,clientY,buttons,modifier,id,coords]=args
  const e={clientX,clientY,button:(buttons||down)===2?2:0,buttons,ctrlKey:!!(modifier&4)}
  point=local(coords)
  const index=(id-4098)/3
  const brick=ed.model.find(b=>b.id===ids[index])
  hit={point,brick,normal:[0,1,0],info:brick&&{node:Array.from(walk(spec(brick.key).root))[1]}}
  effects=[]
  const prior=ed.drag,historySize=ed.history.length
  const click=!buttons&&prior?.brick&&!prior.items
  if(buttons&&!down)ed.down(e)
  else if(browser){
   if(buttons||!down)pointer.move(e,j*40)
   else pointer.up(e)
   pulse(j*40)
  }else if(buttons)ed.hover(e)
  else if(down)ed.up(e)
  else ed.hover(e)
  down=buttons
  samples++
  const compare=(field,actual,expected)=>{
   try{assert.deepEqual(actual,expected)}
   catch{
    errors[field]=(errors[field]??0)+1
    if(errors[field]<=3)console.log(field,i,j,actual,expected)
   }
  }
  if(click)compare('click history',ed.history.length,historySize+1)
  compare('selection',ed.selection.map(id=>4097+3*ids.indexOf(id)),selection)
  compare('positions',ids.map(id=>absolute((ed.drag?.next?.find(b=>b.id===id)??ed.model.find(b=>b.id===id)).pos)),positions)
  compare('sounds',effects,sounds.map(([id,pitch])=>[lib.effects[id-1],effectRate(pitch)]))
  const d=ed.drag
  const vm=(d||prior)?.loop.script
  compare('pc',vm?.offset||0,pc)
  compare('query order',queries.splice(0),calls)
  if(vm){
   compare('stack',vm.stack.length,0)
   compare('button',vm.locals[20],fields[2])
  }
  if(d?.brick)compare('origin',[d.px,d.py,d.climb?3:d.vertical?1:2],[fields[0],fields[1],fields[3]])
  compare('waiting',!!(d?.brick&&!d.items),pc===845)
  if(d?.items)drags++
  pairs+=effects.length/2
  if(browser&&d?.items&&events[j+1]?.[0][2]){
   // Simulate a 250 Hz device on a 125 Hz display. None of the
   // intermediate outliers should replace the next 25 Hz sample.
   const saved=point
   const prior=d.next
   point=local([2004000,768,2009000])
   for(let dt=4;dt<40;dt+=4){
    pointer.move({...e,clientX:181+dt,clientY:80+dt},j*40+dt)
    if(dt%8===0)pulse(j*40+dt)
    assert.equal(d.next,prior)
    ignored++
   }
   point=saved
  }
 }
 if(browser)assert.equal(queue.size,0)
}
Script.prototype.run=run
console.log(gestures.length,'mouse sequences,',samples/2,'frames direct and through the browser sampler,',drags/2,'in motion,',pairs/2,'stereo pairs,',ignored,'intermediate events')
assert.deepEqual(errors,{})
