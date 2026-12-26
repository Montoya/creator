import assert from 'node:assert/strict'
import {mkdir,writeFile} from 'node:fs/promises'

async function writeTiming(page,name,rows){
 const engine=page.context().browser().browserType().name()
 const folder='analysis/frames'+(engine==='chromium'?'':'/'+engine)
 await mkdir(folder,{recursive:true})
 const width=await page.evaluate(()=>document.querySelector('main').offsetWidth)
 const path=folder+'/'+name+'-'+width+'.json'
 await writeFile(path,JSON.stringify(rows,null,2))
}

// Put one of every placeable card into a single, much larger build.
// Time completed WebGL frames separately from the simulation, then
// compare repeated views with a fresh projection of the very same tick.
export async function catalogueProfile(page){
 await page.evaluate(()=>creator.stopHelp())
 const result=await page.evaluate(async()=>{
  const {catalogueDisplay,displayBase}=await import('/scripts/catalogue-world.mjs')
  const {scriptRandom}=await import('/src/random.js')
  const {ed,view,audio}=creator
  const {items,entries}=catalogueDisplay()
  const gl=view.renderer.getContext(),pixel=new Uint8Array(4)
  const finish=()=>gl.readPixels(0,0,1,1,gl.RGBA,gl.UNSIGNED_BYTE,pixel)
  const time=performance.now.bind(performance),t0=time()
  ed.replaceWorld(items,displayBase)
  view.home()
  view.presentSetup()
  finish()
  const t1=time()
  audio.enabled=false
  audio.play=()=>{}
  scriptRandom.seed(48623901)
  creator.switch()
  const {play}=creator,t2=time()
  const step=()=>{
   cancelAnimationFrame(play.frame)
   play.tick(play.last+play.frameMs)
  }
  const ms=n=>Math.round(n*100)/100
  const stats=series=>{
   series.sort((a,b)=>a-b)
   return {median:ms(series[series.length>>1]),p90:ms(series[Math.floor(.9*series.length)])}
  }
  const projector=view.display.projector,s=projector.surface
  const draw=view.draw,complete=[],simulation=[],drawing=[]
  let drawTime=0,checks=0,pixels=0,polygons=0,repeated=0
  try{
   for(let i=0;i<12;i++)step()
   finish()
   view.draw=function(...args){
    const start=time()
    const result=draw.apply(this,args)
    drawTime+=time()-start
    return result
   }
   for(let i=0;i<80;i++){
    drawTime=0
    const start=time()
    step()
    simulation.push(time()-start-drawTime)
    drawing.push(drawTime)
    finish()
    complete.push(time()-start)
   }
   view.draw=draw
   for(let i=0;i<300;i++){
    if(i%55===38)view.camera.rotation.y+=Math.PI/8
    step()
    if(i%5!==4)continue
    const state=[s.pixels,s.depth.words,s.overlay.words].map(a=>a.slice())
    // Flight builds a temporary parent and child record per projection.
    // Compare the source node and the mesh instance it actually draws.
    // Include every descendant so two copies of a part cannot trade
    // places unnoticed, even inside identical spinning parents.
    const order=[]
    let cursor=0
    function visit(list,check){
     for(const e of list){
      const r=e.record
      const data=[r.node,r.model,r.basis,r.virtual,r.flight,r.stud,e.mesh,e.instance,
       e.source,e.mask,e.flags,e.mask?e.from:0,e.mask?e.to:0,e.children.length,...e.bounds,...e.frame]
      if(check){
       const expected=order[cursor]
       if(!expected||data.some((v,j)=>v!==expected[j]))
        throw Error('Changed projected object '+cursor+' at frame '+i)
      }else order.push(data)
      cursor++
      visit(e.children,check)
     }
    }
    visit(projector.list,false)
    const length=s.count
    // Snapshot by value. The next draw can recycle the same buffers.
    const faces=[],vertices=[]
    function collect(check){
     let f=0,v=0
     for(let j=0;j<s.count;j++){
      const cmd=s.commands[j]
      if(check){
       if(faces[f++]!==cmd.face||faces[f++]!==cmd.count||faces[f++]!==cmd.shade||faces[f++]!==cmd.dark)
        throw Error('Changed polygon '+j+' at frame '+i)
      }else faces.push(cmd.face,cmd.count,cmd.shade,cmd.dark)
      for(let k=0;k<cmd.count;k++){
       const point=cmd.ring[k]
       if(check){
        if(vertices[v++]!==point[0]||vertices[v++]!==point[1]||vertices[v++]!==point[2])
         throw Error('Changed vertex on polygon '+j+' at frame '+i)
       }else vertices.push(point[0],point[1],point[2])
      }
     }
    }
    collect(false)
    if(projector.playReuse)repeated++
    projector.cacheView=null
    view.draw()
    cursor=0
    visit(projector.list,true)
    if(s.count!==length||cursor!==order.length)
     throw Error('Changed display size at frame '+i)
    collect(true)
    for(const [j,a]of [s.pixels,s.depth.words,s.overlay.words].entries()){
     const b=state[j]
     for(let n=0;n<b.length;n++)if(b[n]!==a[n])throw Error('Changed buffer '+j+' at '+n+' on frame '+i)
    }
    checks++
    pixels+=s.pixels.length
    polygons+=length
   }
   return {cards:entries.length,pieces:items.length,actors:play.units.length,solids:play.space.pieces.length,
    load:ms(t1-t0),play:ms(t2-t1),simulation:stats(simulation),drawing:stats(drawing),complete:stats(complete),
    checks,repeated,pixels,polygons,error:gl.getError()}
  }finally{
   view.draw=draw
   cancelAnimationFrame(play.frame)
   creator.switch()
  }
 })
 assert.equal(result.error,0)
 assert.equal(result.cards,522)
 assert.equal(result.checks,60)
 assert(result.repeated>=50)
 console.log('All cards',JSON.stringify(result))
 await writeTiming(page,'profile-catalogue',result)
}

// Benchmark the actual Viewpoints panel, including compositing and driver
// work. Force a single read only at the end of each six-view render.
export async function monitorProfile(p){
 const rows=[]
 for(const key of ['world/world_005','world/world_001','start']){
  const result=await p.evaluate(key=>{
   const {ed,view,audio}=creator
   ed.load(key)
   audio.enabled=false
   audio.play=()=>{} // Exclude even muted sample processing while profiling graphics.
   creator.switch()
   const {play,panel}=creator
   panel.show('views')
   for(let n=0;n<3;n++)play.step()
   const {renderer}=view
   const gl=renderer.getContext(),pixel=new Uint8Array(4)
   const sample=()=>gl.readPixels(0,0,1,1,gl.RGBA,gl.UNSIGNED_BYTE,pixel)
   cancelAnimationFrame(play.frame)
   const submit=[],finish=[]
   for(let i=0;i<23;i++){
    play.step()
    play.monitorTime=-1
    const t=performance.now()
    play.refreshMonitors()
    const s=performance.now()-t
    sample()
    if(i>4){
     submit.push(s)
     finish.push(performance.now()-t)
    }
   }
   const median=times=>Number(times.sort((a,b)=>a-b)[Math.floor(times.length/2)].toFixed(2))
   const views=play.monitors.length
   const out={key,views,submit:median(submit),complete:median(finish),error:gl.getError()}
   creator.switch()
   return out
  },key)
  rows.push(result)
  console.log(result)
  assert.equal(result.error,0)
  assert.equal(result.views,key==='world/world_005'?2:6)
 }
 await writeTiming(p,'profile-monitors',rows)
}

// Exercise Play at the disc’s 25 Hz limit. Reading a pixel forces the browser to
// finish the WebGL work so submission and complete frame times can be
// compared. A headless software renderer isn't a hardware FPS estimate.
export async function profile(page){
 const rows=[]
 const keys=await page.evaluate(async()=>{
  const {lib}=await import('/src/data.js')
  return ['start',...lib.categories.world,...lib.categories.myworlds,'start']
 })
 for(const key of keys){
  const result=await page.evaluate(async key=>{
   const {ed,view,audio}=creator
   const {renderer}=view,gl=renderer.getContext()
   const pixel=new Uint8Array(4)
   const finish=()=>gl.readPixels(0,0,1,1,gl.RGBA,gl.UNSIGNED_BYTE,pixel)
   const {now}=performance
   const time=now.bind(performance)
   const t0=time()
   ed.load(key)
   view.draw();finish()
   const t1=time()
   audio.enabled=false
   audio.play=()=>{}
   creator.switch()
   const {play}=creator
   const t2=time()
   const step=()=>{
    cancelAnimationFrame(play.frame)
    play.tick(play.last+play.frameMs)
   }
   for(let i=0;i<6;i++)step()
   finish()
   const full=[],cpu=[],scene=[]
   const draw=view.draw
   let totals={vehicles:0,poses:0,hinges:0,space:0,shadows:0}
   function measure(obj,name,label){
    if(!obj)return
    const fx=obj[name]
    obj[name]=function(...args){
     const begin=time()
     const out=fx.apply(this,args)
     totals[label]+=time()-begin
     return out
    }
    return ()=>{obj[name]=fx}
   }
   const unbind=[...play.units.map(a=>measure(a.runtime,'update','vehicles')),
     ...play.schedule.filter(e=>e.control).map(e=>measure(e.control.runtime,'update','poses')),
     ...Array.from(play.poses.values(),p=>measure(p,'flush','poses')),
     measure(play.hinges,'update','hinges'),measure(play.space,'refresh','space'),
     measure(view.shadows,'play','shadows')]
   view.draw=()=>{}
   const n=80
   for(let i=0;i<n;i++){
    const a=time()
    step()
    cpu.push(time()-a)
   }
   view.draw=draw
   for(const fn of unbind)fn?.()
   finish()
   for(let i=0;i<40;i++){
    const a=time()
    step()
    scene.push(time()-a)
    finish()
    full.push(time()-a)
   }
   const median=arr=>arr.sort((a,b)=>a-b)[Math.floor(arr.length/2)]
   const mean=arr=>arr.reduce((s,v)=>s+v)/arr.length
   const ms=n=>Math.round(n*100)/100
   const {calls,triangles}=renderer.info.render
   const {geometries,textures}=renderer.info.memory
   const details=Object.fromEntries(Object.entries(totals).map(([k,v])=>[k,ms(v/n)]))
   const stats={key,items:view.items.size,load:ms(t1-t0),play:ms(t2-t1),calls,triangles,
    meanCPU:ms(mean(cpu)),medianCPU:ms(median(cpu)),submit:ms(median(scene)),complete:ms(median(full)),p90:ms(full[35]),geometries,textures,details}
   creator.switch()
   view.draw()
   stats.glError=gl.getError()
   return stats
  },key)
  assert.equal(result.glError,0)
  assert(result.calls>0&&result.triangles>0)
  rows.push(result)
 }
 console.table(rows.map(({details,glError,...s})=>s))
 console.table(rows.map(({key,details})=>({key,...details})))
 const name=process.argv.includes('--hardware')?'hardware':process.argv.includes('--enhanced')?'enhanced':'software'
 await writeTiming(page,'profile-'+name,rows)
}

async function loadBricks(page){
 await page.evaluate(async()=>{
  const {ed,view}=creator
  const {make,world}=await import('/src/data.js')
  const parts=Array.from({length:8000},(_,i)=>({
   ...make('bricks/00020203_l300300',[42+i%32*2,Math.floor(i/1024)*1.2,95+Math.floor(i/32)%32*2]),
   color:Math.floor(i/32)%4
  }))
  ed.replaceWorld([...world('world/world_000'),...parts],'world/world_000')
  view.target(parts)
  view.orbit(.18,.09)
  view.draw()
  view.savePose=view.snapshot()
 })
}

// Keep the normal autosave and allow the GL commands to finish before
// reading the timer. Check the return trip through all 48 history slots.
export async function editProfile(page){
 const session=page.context().browser().browserType().name()==='chromium'?await page.context().newCDPSession(page):null
 await loadBricks(page)
 await page.evaluate(()=>{
  creator.stopHelp()
  window.buildFrames=new Map()
 })
 const rows=[]
 for(const phase of ['build','lift','undo','redo']){
  const rounds=phase==='build'?1:4
  for(let round=0;round<rounds;round++){
   const report=await page.evaluate(async({phase,round})=>{
    const {ed,view}=creator
    const {projector}=view.display
    const gl=view.renderer.getContext(),pixel=new Uint8Array(4)
    const elapsed=[],edit=[]
    const renders=phase==='build'?1:12
    for(let i=0;i<renders;i++){
     const start=performance.now()
     if(phase==='lift'){
      const b=ed.model[ed.model.length-1-i]
      ed.update([{...b,pos:[b.pos[0],b.pos[1]+1.2,b.pos[2]]}])
     }else if(phase!=='build')ed.restoreEdit(phase==='undo')
     edit.push(performance.now()-start)
     view.draw()
     gl.readPixels(0,0,1,1,gl.RGBA,gl.UNSIGNED_BYTE,pixel)
     elapsed.push(performance.now()-start)
     if(gl.getError())throw Error('WebGL failed on '+phase)
    }
    const {surface}=projector
    const digest=async data=>Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',data))).join(',')
    const state=new TextEncoder().encode(JSON.stringify([ed.model,ed.selection]))
    const fields=await Promise.all([state,surface.pixels,surface.depth.words,surface.overlay.words].map(digest))
    const at=ed.history.length
    if(phase==='build'||phase==='lift')buildFrames.set(at,fields)
    else{
     const original=buildFrames.get(at)
     const mismatch=fields.findIndex((f,i)=>f!==original?.[i])
     if(mismatch!==-1)throw Error('Different '+['build','picture','depth','visible depth'][mismatch]+' after '+phase+' at '+at)
    }
    return {phase,round,at,future:ed.future.length,edit,elapsed}
   },{phase,round})
   const at=phase==='build'?0:phase==='undo'?36-12*round:12+12*round
   assert.equal(report.at,at)
   assert.equal(report.future,phase==='undo'||phase==='redo'?48-at:0)
   if(session){
    await session.send('HeapProfiler.collectGarbage')
    const {usedSize,backingStorageSize}=await session.send('Runtime.getHeapUsage')
    report.heapMiB=Math.round(usedSize/10485.76)/100
    report.buffersMiB=Math.round(backingStorageSize/10485.76)/100
   }
   rows.push(report)
  }
 }
 await session?.detach()
 const median=times=>Math.round(times.slice().sort((a,b)=>a-b)[times.length>>1]*10)/10
 for(const phase of ['lift','undo','redo']){
  const results=rows.filter(row=>row.phase===phase)
  console.log(phase,'48 updates on 8,000 bricks, median edit',median(results.flatMap(r=>r.edit)),'ms, with display',median(results.flatMap(r=>r.elapsed)),'ms')
 }
 if(session)console.log('JavaScript heap after each group of 12 edits, in MiB',rows.map(r=>r.heapMiB))
 await writeTiming(page,'profile-edits',rows)
}

// Regression fingerprints of the original browser scene. The CD
// comparisons use the separate Windows captures in desktop-check.
const expectedBricks={
 800: {
  w: 475,
  h: 354,
  totals: {
   display: '6846fc73ba09d12cc6cba361b4c2dfe0dc607ca9fbe62158eb4067ac63de8282',
   depth: 'b1793d9afe2e9496d22098ada61ffcfb690c3f254a0bf380367a6d07e27ef3fa',
   visible: '99433fc2bfdbe9c8c39bc28967450de570afedd4527ad4bddaaa2127690874d1',
   order: '619bfa77639a68fc4d76fa8f89e04502a834a604a54ce24a5e13e7efd7e804fb'
  }
 },
 1024: {
  w: 608,
  h: 453,
  totals: {
   display: '96e88becae2729b2144ed7a7420febe9db89d8e783a6422a6f39a43abe8fc0b6',
   depth: '9cbc483f20085bce513828c146ca1ea9d65194a6b5dbe52863dd8b287b6f3bd8',
   visible: 'd3ae8a88fc8a1f4edd2ca2b51cae074a4b9746bc89e4a167b81523572c890fdc',
   order: '7732a030b60cff3b5fcae5535cffe02a8482a93436662045a9bd91c68c81e120'
  }
 }
}
export async function stressFrames(page,large){
 await loadBricks(page)
 const result=await page.evaluate(async()=>{
  const {view}=creator,{projector}=view.display
  const gl=view.renderer.getContext()
  const {w,h}=projector.surface
  const rgba=new Uint8Array(w*h*4)
  const hash=async bytes=>Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',bytes)))
  const hex=bytes=>bytes.map(n=>n.toString(16).padStart(2,'0')).join('')
  const frames=[]
  for(let i=0;i<10;i++){
   if(!i)view.restore(view.savePose)
   view.orbit(.004,0)
   view.presentSetup()
   const {surface,list,used}=projector
   const order=new Int32Array(11*used)
   let index=0
   function record(entries){
    for(const e of entries){
     order.set(e.bounds,index)
     index+=6
     order[index++]=e.flags
     order[index++]=e.mask
     order[index++]=e.mask?e.from:0
     order[index++]=e.mask?e.to:0
     order[index++]=e.children.length
     record(e.children)
    }
   }
   record(list)
   if(index!==order.length)throw Error('Incomplete display tree')
   gl.readPixels(0,0,w,h,gl.RGBA,gl.UNSIGNED_BYTE,rgba)
   if(gl.getError())throw Error('Cannot read the large scene')
   frames.push(await Promise.all([rgba,surface.depth.words,surface.overlay.words,order].map(hash)))
  }
  const totals={}
  for(const [i,name] of ['display','depth','visible','order'].entries()){
   totals[name]=hex(await hash(new Uint8Array(frames.flatMap(row=>row[i]))))
  }
  return {w,h,totals}
 })
 console.log('Ten large build frames',result)
 await writeTiming(page,'stress-frames',result)
 assert.deepEqual(result,expectedBricks[large?1024:800])
}

// Isolate the work of rotating a large build in the native-size console.
// CDP sampling excludes loading, mesh creation and the first draw.
export async function stressProfile(page){
 const sample=page.context().browser().browserType().name()==='chromium'&&!process.argv.includes('--no-sample')
 const session=sample?await page.context().newCDPSession(page):null
 await session?.send('Profiler.enable')
 await session?.send('Profiler.setSamplingInterval',{interval:250})
 await loadBricks(page)
 await session?.send('Profiler.start')
 const timing=await page.evaluate(async stages=>{
  const {view}=creator
  const gl=view.renderer.getContext(),p=new Uint8Array(4)
  const ms=[],parts={},projector=view.display.projector
  // Use a handful of marks per frame, even when the draw tree is deep.
  // Time the root sort separately to see the cost of the spatial index.
  const marks={}
  if(stages){
   const {OrderIndex}=await import('/src/order-index.js')
   const wrap=(object,name,first,last,active=()=>true)=>{
    const f=object[name]
    object[name]=function(...args){
     if(!active(...args))return f.apply(this,args)
     if(first)marks[first]=performance.now()
     const result=f.apply(this,args)
     if(last)marks[last]=performance.now()
     return result
    }
   }
   wrap(view.studs,'update',null,'studs')
   wrap(projector,'begin',null,'setup')
   wrap(projector,'draw','collect','paint',list=>list===projector.list)
   wrap(OrderIndex.prototype,'sort',null,'sort',list=>list===projector.list)
   wrap(projector,'scene',null,'scene')
  }
  for(let i=0;i<50;i++){
   if(!(i%10))view.restore(view.savePose)
   view.orbit(.004,0)
   const start=performance.now()
   view.draw()
   gl.readPixels(0,0,1,1,gl.RGBA,gl.UNSIGNED_BYTE,p)
   const end=performance.now()
   ms.push(end-start)
   if(stages&&i>=10){
    let prev=start
    for(const name of ['studs','setup','collect','sort','paint','scene','display']){
     const stamp=name==='display'?end:marks[name]??prev
     parts[name]=(parts[name]||0)+(stamp-prev)/40
     prev=stamp
    }
   }
  }
  return {ms,parts,total:projector.used,faces:projector.surface.count,glError:gl.getError()}
 },process.argv.includes('--stages'))
 const result=await session?.send('Profiler.stop')
 assert.equal(timing.glError,0)
 const times=timing.ms.slice(10).sort((a,b)=>a-b)
 console.log('8000 bricks',timing.total,'records',timing.faces,'faces. Median',times[20],'ms, p90',times[35])
 await writeTiming(page,'profile-stress',{...timing,sample,median:times[20],p90:times[35]})
 if(Object.keys(timing.parts).length)console.log('Mean milliseconds by stage',timing.parts)
 if(!session)return
 const {profile}=result
 const ordered=await page.evaluate(()=>creator.view.display.projector.list.map(e=>Array.from(e.bounds)))
 await writeFile('analysis/frames/large-build-order.json',JSON.stringify(ordered))
 await session.detach()
 const sums={}
 for(const node of profile.nodes){
  const frame=node.callFrame
  const label=(frame.url.split('/').at(-1)?.split('?')[0]||'browser')+' '+frame.functionName
  sums[label]=(sums[label]||0)+node.hitCount
 }
 const total=Object.values(sums).reduce((s,v)=>s+v,0)
 console.table(Object.entries(sums).sort((a,b)=>b[1]-a[1]).slice(0,25).map(([label,n])=>({label,n,percent:Math.round(n*1000/total)/10})))
 await mkdir('analysis/frames',{recursive:true})
 await writeFile('analysis/frames/large-build.cpuprofile',JSON.stringify(profile))
}
