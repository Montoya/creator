// The Play test sees only its own poses and the clock readings.
// Keep every Windows trajectory and draw list on the test runner.
import {readFile} from 'node:fs/promises'
import assert from 'node:assert/strict'

export async function watchTraffic(page){
 await page.evaluate(async ()=>{
  const {viewHandle,handleAt,parentSlot}=await import('/src/handles.js')
  const {play,view}=creator,p=view.display.projector
  const slots=new Map(play.scene.map(e=>[e.node,e.viewerSlot??parentSlot(e.node)]))
  const number=e=>{
   const b=e.mesh?.userData.brick
   if(b)return viewHandle(b)
   const n=e.record.node,slot=slots.get(n)
   return slot==null?n.id:handleAt(slot)
  }
  const orders=[],arcs=[],live=[],last=new WeakMap()
  window.traffic={orders,arcs,live}
  let tick=0
  const step=play.step
  play.step=function(...args){
   tick++
   const out=step.apply(this,args)
   live[tick]=play.explosives.fragments.active.map(f=>{
    const previous=last.get(f)
    if(previous?.start===f.start)return previous.index
    const id=viewHandle(f.pose.b)
    const index=arcs.length
    arcs.push([id,f.id??id,f.start,...f.velocity,...f.pos])
    last.set(f,{start:f.start,index})
    return index
   })
   return out
  }
  // The driver allocates the visible list before ordering the links.
  const draw=p.draw
  p.draw=function(list=this.list,...args){
   if(list!==this.list||orders[tick])return draw.call(this,list,...args)
   const before=list.map(number)
   const out=draw.call(this,list,...args)
   orders[tick]=[before,list.map(e=>number(e)+(e.flags<<12))]
   return out
  }
 })
}

// A 32-byte CAD record that straddles two 4 KiB pages is absent
// from older guest logs. Reproduce only the recorded page boundaries
// on the test runner. Check an obscured arc if it slides into a readable
// slot later. No fragment coordinates enter the browser simulation.
function observedArcs(checks,frames,arcs){
 const tables=[]
 for(const [name,,k,size,valid]of checks){
  if(name==='flight list')tables.push({count:k,capacity:size,end:0,holes:new Set()})
  if(name!=='flight page')continue
  const t=tables.at(-1)
  assert.equal(valid,size)
  if(k===t.end+1)t.holes.add(t.end)
  else assert.equal(k,t.end)
  t.end=k+size
 }
 const seen=new Set(),observed=[]
 let table
 for(const row of frames){
  if(!row?.length)continue
  if(!table||row.length>table.capacity){
   table=tables.shift()
   assert.equal(row.length,table.count)
  }
  for(const [index,key]of row.entries()){
   if(table.holes.has(index)||seen.has(key))continue
   seen.add(key)
   observed.push(arcs[key])
  }
 }
 assert.equal(tables.length,0)
 return observed
}

export async function checkTraffic(page,folder,start,length){
 const {frames,flights,display,checks}=JSON.parse(await readFile('analysis/windows/frames/'+folder+'/timing.json'))
 const {orders,arcs:all,live}=await page.evaluate(()=>window.traffic)
 const arcs=observedArcs(checks,live,all)
 assert.equal(arcs.length,flights.length)
 for(const [i,[, ...arc]]of flights.entries())assert.deepEqual(arcs[i],arc,folder+' flight '+i)
 const ticks=new Map(frames.slice(start,start+length).map((r,i)=>[r[1],i]))
 let count=0,before=0,total=0
 for(const [stamp,,lists]of display.frames){
  if(!ticks.has(stamp))continue
  const tick=ticks.get(stamp)
  for(const [head,tail,sorted,raw]of lists){
   // 789 is a persistent member of the main scene list.
   // Ignore child lists and snapshots split across unreadable pages.
   if(!head||!tail||!sorted.some(v=>(v&4095)===789))continue
   const expected=orders[tick]
   assert(expected,folder+' missing display at '+tick)
   assert.deepEqual(expected[1],sorted,folder+' drawing order at '+tick)
   if(raw){
    assert.deepEqual(expected[0],raw,folder+' insertion order at '+tick)
    before++
   }
   count++
   total+=sorted.length
  }
 }
 const observed=[arcs.length,count,before,total]
 const counts={
  legacyroles:[0,1946,1946,8787],
  neighbour1order:[725,360,0,8601],
  neighbour1sort:[931,96,96,4075],
  neighbour1before:[0,4,4,132],
  neighbour1early:[520,114,114,4785],
  neighbour1return:[672,527,527,12114],
  neighbour1reload:[646,298,298,6972]
 }
 assert.deepEqual(observed,counts[folder])
 console.log(folder,arcs.length,'arcs,',total,'objects in',count,'complete display lists,',before,'insertion orders')
}
