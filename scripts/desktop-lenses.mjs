import {recordPicks,checkPicks,checkSpringDepth,checkSpringPicks} from './desktop-picks.mjs'
// Keep the eye observations on the test runner. The page only emits
// its own camera coordinates. None of the Windows positions enter it.
import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'

export async function recordEyes(page,folder){
 if(folder==='salvohi')await checkSpringDepth(page)
 if(['lampglass','salvolo','salvohi'].includes(folder)||folder.startsWith('bullseye'))await recordPicks(page)
 await page.evaluate(async folder=>{
  const inspectOrder=folder==='sortchopper'
  const {unit,origin}=await import('/src/data.js')
  const {viewHandle}=await import('/src/handles.js')
  const point=camera=>{
   const {x,y,z}=camera.position
   return [x,y,-z].map((v,i)=>origin[i]+Math.round(unit*v))
  }
  const {play,view}=creator
  const suite=play.suite
  const sample=suite.sample
  let switched
  suite.sample=function(){
   const selecting=this.chosen
   const activated=sample.call(this)
   if(selecting)switched=point(view.scriptCamera)
   return activated
  }
  // After the last live view, find the helicopter's sibling list.
  // Include flags and the driver's final order, before pool reuse.
  function rotor(list){
   for(const item of list){
    if(item.record.node.id===1184)return list.map(e=>(e.record.node.id||0)+(e.flags<<12))
    if(item.children.length){
     const group=rotor(item.children)
     if(group)return group
    }
   }
  }
  window.eyeLog=[]
  // LEGOCAD keeps the launch record until landing. A bounce replaces
  // its clock, position and velocity together. Retain both states so
  // a guest observation made after landing the first arc can be tested.
  const flights=window.flightLog=[]
  const sampled=new WeakMap()
  window.checkFrame=(tick,draw)=>{
   for(const f of play.explosives.fragments.active){
    if(sampled.get(f)===f.start)continue
    sampled.set(f,f.start)
    let id=f.frame.child.node.id
    if(folder==='crosslo'||folder.startsWith('bullseye')){
     const shot=Array.from(play.projectiles.active.values()).find(shot=>shot.mesh===f.mesh)
     id=shot?shot.id:viewHandle(f.pose.b)
    }
    // ApplyBlast stores the child's own handle in both slots if
    // the 50 spinning objects under 1126 have already been used.
    flights.push([id,f.id??id,f.start,...f.velocity,...f.pos])
   }
   const row={active:point(view.scriptCamera||view.camera),draws:[],switched}
   if(['steeringclock','steerroad','radioroad','radioflight'].includes(folder))
    row.drive=[10,11,12].map(i=>play.cursor.counters[i]||0)
   switched=null
   eyeLog.push(row)
   if(!view.drawMonitors)return draw()
   const render=view.render,blank=suite.blank
   row.empty=0
   suite.blank=function(camera){
    blank.call(this,camera)
    row.draws.push(point(camera))
    row.empty++
   }
   view.render=function(camera,...args){
    row.draws.push(point(camera))
    return render.call(this,camera,...args)
   }
   try{draw()}finally{view.render=render;suite.blank=blank}
   if(inspectOrder)row.order=rotor(view.display.projector.list)
  }
 },folder)
}

export async function checkEyes(page,folder,steps){
 const actual=await page.evaluate(()=>window.eyeLog)
 assert.equal(actual.length,steps)
 const rec=JSON.parse(await readFile(new URL('./desktop-times/'+folder+'.json',import.meta.url)))
 const {reads,frames,draws,eyes,display:driver,flights=[],picks=[],steering}=JSON.parse(await readFile('analysis/windows/frames/'+folder+'/timing.json'))
 if(picks.length&&folder!=='crosslo'){
  if(folder.startsWith('salvo')||folder.startsWith('bullseye')){
   await checkSpringPicks(page,folder,frames.slice(rec.startFrame),picks)
  }else await checkPicks(page,picks,[[239,240],[274,275],[310,311]],true)
 }
 if(flights.length){
  const arcs=await page.evaluate(()=>window.flightLog)
  if(process.argv.includes('--flight-audit')){
   const {writeFile}=await import('node:fs/promises')
   await writeFile('analysis/'+folder+'-browser-arcs.json',JSON.stringify(arcs))
  }
  const distinct=new Set()
  for(const [,id,wrap,ms,...motion]of flights){
   distinct.add(id+':'+ms)
   const arc=arcs.find(([node,,time])=>node===id&&time===ms)
   assert.deepEqual(arc,[id,wrap,ms,...motion],folder+' flight of '+id+' at '+ms+' ms')
  }
  console.log(folder,distinct.size,'distinct piece trajectories matched Windows')
  if(folder==='bullseyelanding'){
   // This recording samples the list at the start of every viewer
   // pass. Compare even the final zero-velocity record for each piece.
   assert.equal(arcs.filter(r=>!r[3]&&!r[4]&&!r[5]).length,63)
   assert.deepEqual(arcs,flights.map(r=>r.slice(1)))
   console.log(folder,'all moves, bounces and 63 stops in Windows order')
  }
  if(folder==='bullseyepool'){
   const initial=flights.filter(r=>r[3]===flights[0][3]).map(r=>r.slice(1))
   // The interval observer can skip a one-tick resting state.
   // Every segment with nonzero velocity must be present both ways.
   const moving=arcs.filter(r=>r[3]||r[4]||r[5])
   assert.equal(moving.length,482)
   assert.equal(flights.filter(r=>r[4]||r[5]||r[6]).length,moving.length)
   assert.equal(distinct.size,flights.length)
   assert.equal(initial.length,62)
   assert.equal(initial.filter(([id,parent])=>parent===id).length,12)
   assert.deepEqual(arcs.filter(r=>r[2]===initial[0][2]),initial)
   console.log(folder,'50 spinning and 12 unwrapped pieces in launch order,',arcs.length,'total browser arcs')
  }
  if(folder==='crosslo'){
   assert.equal(distinct.size,54)
   assert.equal(steps,1973)
   return
  }
 }
 const scripts=new Set(reads.map(r=>r[0]))
 const begin=rec.startFrame??(frames.findIndex(r=>r[1]===draws[0][2])-(folder==='steerroad'?1:0))
 const start=frames.slice(begin).map(r=>r[1]).filter(t=>scripts.has(t))
 const active=new Map(),last=new Map(),display=new Map()
 for(const [time,on,,,,x,y,z]of eyes){
  // First position as the scripts start, last position at each draw.
  // The latter includes a separate output pass for every console.
  if(!on)display.set(time,[x,y,z])
  else{
   if(!active.has(time))active.set(time,[x,y,z])
   last.set(time,[x,y,z])
  }
 }
 let at=0,monitors=0,blanks=0,switches=0
 const counters=new Map(steering?.map(([,time,...values])=>[time,values]))
 let drive=[0,0,0]
 const renders=[...display]
 const lists=new Map(driver?.frames.map(([t,,groups])=>[t,groups]))
 let compared=0
 for(const [i,row]of actual.entries()){
  if(steering){
   drive=counters.get(start[i])||drive
   assert.deepEqual(row.drive,drive,folder+' driving counters at '+i)
  }
  // The cached eye survives until the start of the following update.
  assert.deepEqual(row.active,active.get(start[i+1]),folder+' active camera '+i)
  if(row.switched){
   assert.deepEqual(row.switched,last.get(start[i]),folder+' SetVP at '+i)
   switches++
  }
  if(!row.draws.length)continue
  while(at<renders.length&&renders[at][0]<start[i])at++
  const cams=[]
  while(at<renders.length&&renders[at][0]<start[i+1])cams.push(renders[at++][1])
  assert.equal(cams.length,6,folder+' missing console at '+i)
  assert.deepEqual(row.draws,cams,folder+' monitors at '+i)
  if(driver&&folder==='sortchopper'){
   // Guest pages can also contain stale fragments from other views.
   // Require the list head, the stud section and all 21 WLD members.
   // Exclude temporary studs and four dynamically assigned assemblies
   // whose numbers depend on the order in which CAD allocates them.
   const fixed=values=>values.filter(n=>(n&4095)>=950)
   const ids=[993,995,1051,1054,1060,1074,1081,1088,1137,1158,1163,1184,1198,1201,1204,1207,1210,1213,1216,1219,1222]
   const time=renders[at-1][0]
   for(const [head,,group]of lists.get(time)||[]){
    if(!head||group.length<30)continue
    const handles=new Set(group.map(n=>n&4095))
    if(!ids.every(handle=>handles.has(handle)))continue
    assert.deepEqual(fixed(row.order),fixed(group),folder+' helicopter display list at '+i)
    compared++
   }
  }
  monitors+=cams.length-row.empty
  blanks+=row.empty
 }
 if(folder==='sortchopper'){
  assert.equal(compared,287)
  console.log(folder,compared,'helicopter display lists matched Windows')
 }
 const expected={
  clockdash1024:[2399,3432,1512,3],
  salvolo:[2034,0,0,0],salvohi:[2024,0,0,0],bullseye:[1947,0,0,0],bullseyehi:[2259,0,0,0],
  bullseyetrack:[2340,0,0,0],bullseyeflight:[3059,0,0,0],bullseyepool:[2081,0,0,0],bullseyelanding:[1592,0,0,0],
  radioroad:[3525,402,804,1],
  radioflight:[2788,378,756,1],
  cabinmix1024:[4226,2195,439,4],
  cabinmix800:[5248,2625,525,4],
  cabintrack800:[2695,1845,369,3],
  cabintrack1024:[2237,1495,299,3],
  cabinclock800:[391,360,72,1],
  rockclock1024:[305,0,0,0],
  rockclock800:[398,0,0,0],
  clockfocus800:[478,1632,0,0],
  focusclock32:[492,1680,0,0],
  focusclock1024:[524,1292,646,0],
  clockfocus16:[423,1458,0,0],
  steeringclock:[2173,432,0,1],steerroad:[4931,424,848,1],
  lampglass:[1731,944,1888,3],clockmirrors:[642,348,0,1],clockempty:[1474,668,334,2],sortchopper:[519,2286,0,0],
  clockflight:[1202,318,0,1],clockpilot:[744,2036,1018,0],clockrotor:[628,2236,1118,0],clockheli:[1022,114,0,1]}
 const samples={clockheli:32,clockrotor:12,bullseyetrack:8,bullseyeflight:305,bullseyepool:530,bullseyelanding:538}
 assert.equal(flights.length,samples[folder]??0)
 assert.deepEqual([steps,monitors,blanks,switches],expected[folder])
 if(steering)console.log(folder,steps,'sets of throttle, steering and pitch counters matched Windows')
 console.log(folder,steps,'active camera positions,',monitors,'live views,',blanks,'empty slots and',switches,'switches matched Windows')
}
