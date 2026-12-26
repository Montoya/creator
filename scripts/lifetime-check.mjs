// Reload models and change modes on a single page. Count objects after
// leaving the scene, after any image and toolbar callbacks have settled.
import assert from 'node:assert/strict'

export async function lifetimeCheck(page){
 const chromium=page.context().browser().browserType().name()==='chromium'
 const session=chromium?await page.context().newCDPSession(page):null
 const each=process.argv.includes('--each-world')
 const worlds=await page.evaluate(async()=>{
  const {audio}=creator
  creator.stopHelp()
  audio.enabled=false
  window.pastSessions=[]
  const {lib}=await import('/src/data.js')
  return ['start',...lib.categories.world,...lib.categories.myworlds]
 })
 if(process.argv.includes('--reverse'))worlds.reverse()
 const phase=+(process.argv.find(s=>s.startsWith('--phase='))?.slice(8)||0)
 console.log('Loading',worlds.join(', '),'with camera phase',phase)
 const cycles=+(process.argv.find(s=>s.startsWith('--cycles='))?.slice(9)||4)
 assert(Number.isInteger(cycles)&&cycles>=2)
 async function collect(){
  await page.evaluate(()=>new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve))))
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  // Ask each engine to collect. A WeakRef read retains its target for the
  // rest of the JS task, so perform it in a separate evaluation.
  await page.requestGC()
 }
 const rows=[]
 for(let round=0;round<cycles;round++){
  for(const [index,key]of worlds.entries()){
   await page.evaluate(async([key,index])=>{
    const {view,ed,panel}=creator
    const {scriptRandom}=await import('/src/random.js')
    scriptRandom.seed(5200)
    ed.load(key)
    view.draw()
    creator.switch()
    const {play}=creator
    if(!creator.audio.inPlay)throw Error('Missing Play audio state in '+key)
    play.paused=true
    pastSessions.push(new WeakRef(play))
    const advance=n=>{
     for(let j=0;j<n;j++){
      play.step()
      view.shadows.play(play.casters)
      view.draw()
     }
    }
    advance(3)
    panel.show('views')
    advance(4)
    const pane=document.querySelector('.monitor-panel')
    if(!pane||!view.drawMonitors)throw Error('Viewpoints did not open in '+key)
    if(index%3!==2){
     play.selectView(index%3===1&&play.monitors.length>1?play.monitors[1].i:0)
     advance(2)
    }
    creator.switch()
    view.draw()
    if(creator.play||view.playScene||view.drawMonitors||view.lastMonitors||
       view.obstructed||view.scriptCamera||document.querySelector('.monitor-panel'))
      throw Error('Stale Play state after opening '+key)
    if(creator.audio.inPlay||creator.audio.effects.size||creator.audio.clips.size)
      throw Error('Active Play audio after returning to Build in '+key)
    if(view.studs.stock.some(r=>r.owner))throw Error('Used stud still attached after '+key)
    const gl=view.renderer.getContext()
    gl.readPixels(2,2,1,1,gl.RGBA,gl.UNSIGNED_BYTE,new Uint8Array(4))
    if(gl.getError())throw Error('WebGL error loading '+key)
   },[key,(index+phase)%3])
   if(each){
    await collect()
    const live=await page.evaluate(()=>pastSessions.flatMap((s,i)=>s.deref()?[i]:[]))
    if(live.length)console.log(key,round,'still reachable',live)
    if(session)assert.deepEqual(live,[],key)
   }
  }
  if(!each)await collect()
  const stats=await page.evaluate(()=>{
   const {view}=creator
   return {...view.renderer.info.memory,programs:view.renderer.info.programs.length,
    cached:view.cache.size,parts:view.items.size,elements:document.querySelectorAll('*').length,
    pending:pastSessions.map((ref,i)=>ref.deref()?i:-1).filter(i=>i>=0)}
  })
  if(session){
   const {usedSize,backingStorageSize}=await session.send('Runtime.getHeapUsage')
   Object.assign(stats,{heapMiB:+(usedSize/1048576).toFixed(2),buffersMiB:+(backingStorageSize/1048576).toFixed(2)})
  }
  console.log('Cycle',round+1,JSON.stringify(stats))
  rows.push(stats)
 }
 const first=rows[0],last=rows.at(-1)
 assert.equal(last.parts,first.parts)
 assert.equal(last.cached,first.cached)
 assert.equal(last.geometries,first.geometries)
 assert.equal(last.elements,first.elements)
 assert.equal(last.textures,first.textures)
 assert.equal(last.programs,first.programs)
 if(session){
  if(process.argv.includes('--inspect-retained')&&last.pending.length){
   const {createWriteStream}=await import('node:fs')
   const {finished}=await import('node:stream/promises')
   const stream=createWriteStream('analysis/play.heapsnapshot')
   session.on('HeapProfiler.addHeapSnapshotChunk',({chunk})=>stream.write(chunk))
   await session.send('HeapProfiler.takeHeapSnapshot',{reportProgress:false})
   stream.end()
   await finished(stream)
  }
  await session.detach()
  assert.equal(last.pending.length,0)
 }
 console.log(worlds.length*cycles,'world, Play, viewpoint and Build cycles passed')
}

// Exercise the actual file import path, including custom definitions
// created for the current per-piece distance flags. The previous scene
// may have been the same file with different local import keys.
export async function fileLifetime(page){
 await page.evaluate(async()=>{
  const {ed,view,audio}=creator
  creator.stopHelp()
  audio.enabled=false
  const {partRoot}=await import('/src/data.js')
  const {loadTemplates,writeLca,sceneFromLca}=await import('/src/lca.js')
  const {rememberDetail}=await import('/src/detail.js')
  await loadTemplates()
  const sample=writeLca(rememberDetail(ed.savedPieces,view.items))
  const refs=[]
  let held
  function record(){
   const {model}=sceneFromLca(sample)
   for(const b of model)if(b.definition)refs.push([b.key,new WeakRef(b.definition)])
   ed.replaceWorld(model,'sample.lca')
   view.draw()
  }
  window.fileProbe={
   bin(){
    record()
    const entry=ed.editable.find(b=>b.definition)
    if(!entry)throw Error('Expected a customised piece')
    held=entry.key
    ed.select(entry)
    ed.remove()
    return !ed.model.some(b=>b.key===held)&&!!partRoot(held)
   },
   undo(){
    ed.travel(true)
    view.draw()
    const back=ed.model.find(b=>b.key===held)
    if(!back?.definition||partRoot(held)!==back.definition)return false
    const file=writeLca(ed.savedPieces)
    return sceneFromLca(file).model.length===ed.model.length
   },
   exercise(){
    for(let i=0;i<6;i++){
     record()
     ed.select(ed.editable.find(b=>b.definition))
     ed.remove()
     // Isolate retention from the keyboard's 350 ms repeat gate.
     ed.restoreEdit(true)
     view.draw()
    }
    // More than 200 meshes leave the small Build cache as well.
    ed.load('myworlds/u0001-target')
    view.draw()
   },
   counts(){
    let living=0,found=0
    for(const [key,ref]of refs){
     if(ref.deref())living++
     if(partRoot(key))found++
    }
    return [refs.length,living,found,view.cache.size]
   }
  }
 })
 assert(await page.evaluate(()=>fileProbe.bin()))
 await page.requestGC()
 assert(await page.evaluate(()=>fileProbe.undo()),'Undo lost an imported definition')
 for(let batch=1;batch<=3;batch++){
  await page.evaluate(()=>fileProbe.exercise())
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.evaluate(()=>new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve))))
  await page.requestGC()
  // Let one display tick run without touching the WeakRefs.
  await page.evaluate(()=>new Promise(resolve=>requestAnimationFrame(()=>resolve())))
  await page.requestGC()
  const [all,alive,found,cache]=await page.evaluate(()=>fileProbe.counts())
  console.log('Imported definitions',all,'surviving',alive,'resolved',found,'display cache',cache)
  assert(all>=batch*6)
  assert.equal(alive,found)
  assert.equal(cache,223)
  // Collection can be deferred. Keeping every old file would
  // retain more than 1,000 definitions by the third pass.
  assert(alive<=all/(batch*6+1))
  if(page.context().browser().browserType().name()==='chromium')assert.equal(alive,0)
 }
}
