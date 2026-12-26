// Pass the same contact lists to Creator's isolated CAD routines and to
// the port. This checks traversal and ordering independently of collision.
import { readFileSync, writeFileSync } from 'node:fs'
import { gunzipSync } from 'node:zlib'
import assert from 'node:assert/strict'
import { install,lib,make,expand,dims,world,spec,unit,isWorld } from '../src/data.js'
import { graph,selection,buildingOrder } from '../src/structure.js'
import {controllerGroups,steeringPivot} from '../src/motion.js'
import { defaultColour } from '../src/colours.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const path='analysis/cad/'
const modes=['single','above','below','up','down','group','colour']
function catalog(){
 const saved={}
 for(const key of ['start',...lib.categories.world,...lib.categories.myworlds,...lib.categories.models,...lib.categories.transport]){
  const items=isWorld(key)?world(key).filter(b=>!spec(b.key).scenery):expand(make(key))
  if(items.length<=1||items.length>240)continue
  const net=graph(items)
  const ids=other=>Array.from(other,b=>items.indexOf(b)+1)
  saved[key]=items.map(b=>[...[...b.pos,dims(b)[1]].map(x=>Math.round(x*unit)),defaultColour(b),ids(net.get(b).above),ids(net.get(b).below)])
 }
 return saved
}
if(process.argv.includes('--export')){
 const saved=catalog()
 writeFileSync(path+'graphs.json',JSON.stringify(saved))
 console.log('Exported',Object.keys(saved).length,'models with',Object.values(saved).reduce((n,a)=>n+a.length,0),'parts')
}else{
 const saved=JSON.parse(readFileSync(path+'graph-reference.json'))
 const library=catalog()
 let count=0,steps=0
 function fromRows(rows){
  const items=rows.map(([x,y,z,h,color],i)=>{
   const key='probe/'+h
   if(!lib.roots.has(key))lib.roots.set(key,{size:[80,h,80],flags:[2],pos:[0,0,0]})
   return {id:i+1,key,rot:0,pos:[x/unit,y/unit,z/unit],color}
  })
  const set=edges=>new Set(edges.map(id=>items[id-1]))
  const net=new Map(items.map((b,i)=>[b,{above:set(rows[i][5]),below:set(rows[i][6])}]))
  return {items,net}
 }
 for(const [name,{rows,order,checks}] of Object.entries(saved)){
  if(library[name])assert.deepEqual(library[name],rows,'Rebuild comparison graphs for '+name)
  const {items,net}=fromRows(rows)
  for(const [id,n,expected] of checks){
   const found=selection(items[id-1],items,modes[n],b=>b.color,net).map(b=>b.id)
   assert.deepEqual(found,expected,name+' #'+id+' '+modes[n])
   count++
  }
  const bodies=rows.map(([x,y,z,height],i)=>({x,y,z,height,item:items[i]}))
  const linked=new Map()
  for(const [i,b]of bodies.entries()){
   b.above=rows[i][5].map(n=>bodies[n-1])
   b.below=rows[i][6].map(n=>bodies[n-1])
   linked.set(b.item,{parts:[b]})
  }
  const result=buildingOrder(items,linked).map(b=>b.id)
  assert.deepEqual(result,order,name+' order')
  steps+=order.length
 }
 console.log('Matched',count,'selections and',steps,'instruction steps on',Object.keys(saved).length,'contact graphs')
 let controllers=0
 const assemblies=JSON.parse(readFileSync(path+'assembly-reference.json'))
 for(const [rows,kinds,pivots,expected] of assemblies){
  const {items,net}=fromRows(rows)
  const types=new Map(items.map((b,i)=>[b,kinds[i]]))
  const groups=controllerGroups(items,types,net)
  const found=groups.map(([b,group])=>{
   const [x,y,z,h]=rows[b.id-1]
   const pivot=steeringPivot({pos:[x,y,z],size:[80,h,80],pivot:pivots[b.id-1]})
   return [b.id,group.map(b=>b.id),types.get(b)===1?null:pivot]
  })
  assert.deepEqual(found,expected)
  controllers+=groups.length
 }
 console.log('Matched',controllers,'controllers, group order and steering pivots on',assemblies.length,'graphs')
}
