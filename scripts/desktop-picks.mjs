// Record parts only after the game's own hit test. Resolve the displayed
// level of detail to its imported VRT handle, including distant objects.
import assert from 'node:assert/strict'

export async function recordPicks(page){
 await page.evaluate(async()=>{
  const {play}=creator
  const {spec}=await import('/src/data.js')
  const {viewHandle}=await import('/src/handles.js')
  const presses=window.pickedParts=[]
  for(const name of ['down','downMonitor']){
   const begin=play[name]
   play[name]=function(...args){
    presses.push([])
    return begin.apply(this,args)
   }
  }
  const touch=play.touchPart
  play.touchPart=function(e,hit){
   const {brick:b,object}=hit
   const index=b?.viewerSlot!=null?spec(b.key).parts.findIndex(n=>n.id===object):-1
   const part=index>=0?viewHandle(b,index):0
   presses.at(-1).push(part)
   return touch.call(this,e,hit)
  }
 })
}

export async function checkPicks(page,picks,intervals,exact=false){
 const actual=await page.evaluate(()=>window.pickedParts)
 const observed=intervals.map(([t,u])=>picks.filter(([ms,,id])=>id&&ms>=t*1000&&ms<u*1000).map(([,,id])=>id))
 const path=ids=>exact?ids.filter(Boolean):ids.filter((id,j)=>id&&ids[j-1]!==id)
 // A both-buttons pass can cross a turntable with no CFG pick.
 assert(observed.every((ids,i)=>intervals[i][2]===0?ids.length===0:ids.length))
 assert.deepEqual(actual.slice(0,observed.length).map(path),observed.map(path))
 console.log(observed.length,'mouse paths matched Windows')
}

// A drag can cross empty space and hit the same part again. Compare
// every held tick, including those where no part received the command.
export async function checkSpringPicks(page,folder,frames,picks){
 const {readFile}=await import('node:fs/promises')
 const actions=JSON.parse(await readFile(new URL('./desktop-camera-actions.json',import.meta.url)))[folder]
 const handle=new Map(picks.filter(p=>p[2]).map(([,t,id])=>[t,id]))
 const hits=await page.evaluate(()=>window.pickedParts)
 let count=0
 const errors=[]
 for(const [i,actual]of hits.entries()){
  const first=actions[3*i][0],release=actions[3*i+2]
  const end=release[0]+(release[7]==='after-pick'?1:0)
  assert.equal(actual.length,end-first,folder+' drag '+i)
  for(const [k,id]of actual.entries()){
   const tick=first+k,expected=handle.get(frames[tick][1])||0
   if(id!==expected)errors.push([tick,id,expected])
   count++
  }
 }
 console.log(folder,hits.length,'presses',count,'mouse targets',errors.length,'mismatches',JSON.stringify(errors.slice(0,14)))
 assert.equal(hits.length*3,actions.length)
 assert.equal(errors.length,0)
}

// Compare the idle, down and repeat samples at the same coordinates.
// The QA page receives only the pointer positions from the input plan.
export async function checkSpringDepth(page){
 const {readFile}=await import('node:fs/promises')
 const load=async path=>JSON.parse(await readFile('analysis/windows/'+path))
 const {actions}=await load('salvoaim.json')
 const {picks,hitDepth}=await load('frames/salvoaim/timing.json')
 const presses=actions.flatMap(([t,action],i)=>action==='down'?[[t,...actions[i-1].slice(2)]]:[])
 assert.equal(presses.length,8)
 const actual=await page.evaluate(async positions=>{
  const {view}=creator
  const {spec}=await import('/src/data.js')
  const {viewHandle}=await import('/src/handles.js')
  const {mousePixels}=await import('/src/display.js')
  view.draw()
  const projected=view.hitList
  const idle=projected.pickSpans
  try{
   return positions.map(([clientX,clientY])=>{
    const e={clientX,clientY}
    const hit=kind=>{
     projected.pickSpans=null
     const {brick,object,depth}=view.hit(e,[],kind)
     const index=spec(brick.key).parts.findIndex(n=>n.id===object)
     return [viewHandle(brick,index),depth]
    }
    return [mousePixels(view,e),hit('cursor'),hit('press'),hit('cursor')]
   })
  }finally{projected.pickSpans=idle}
 },presses.map(([t,x,y])=>[x,y]))
 for(const [i,[t]]of presses.entries()){
  const samples=picks.filter(([ms,,id])=>id&&ms>=t*1000-40&&ms<t*1000+900)
  const [[,tick,id],[,repeat,next]]=samples
  const at=t=>hitDepth.filter(([,frame])=>frame===t).map(r=>r.slice(3))
  const depths=at(tick),cursor=depths.findLastIndex(r=>r[2]===1)-1
  assert(cursor>0)
  const [xy,hover,press,held]=actual[i]
  assert.deepEqual(xy,depths.at(-1).slice(0,2))
  assert.equal(hover[1],depths[cursor][2])
  assert.deepEqual(press,[id,depths.at(-1)[2]])
  assert.deepEqual(held,[next,at(repeat).at(-1)[2]])
 }
 console.log('8 first clicks, 8 repeats and 8 hover depths matched the Windows picker')
}
