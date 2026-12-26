import {switchRocker} from './rocker-check.mjs'
import {holdPlay,measureMotion} from './desktop-motion.mjs'
import {readFile,mkdir} from 'node:fs/promises'
import assert from 'node:assert/strict'

// Drive the actual Play switch with the measured seed, script clock
// and frame periods from the Windows session. See desktop_times.py.
export async function clockSession(page){
 const option=key=>process.argv.find(a=>a.startsWith('--'+key+'='))?.slice(key.length+3)
 const [folder,...shots]=(option('frames')||option('desktop-clocks')||'clocksites').split(',')
 assert(/^[\w-]+$/.test(folder))
 const rec=JSON.parse(await readFile(new URL('./desktop-times/'+folder+'.json',import.meta.url)))
 if(folder==='legacyroles'){
  const {enterSavedWorld}=await import('./desktop-web.mjs')
  await enterSavedWorld(page,'analysis/frames/roles-800/scene.zip')
  const engine=page.context().browser().browserType().name()
  const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+folder+'/'
  await mkdir(dest,{recursive:true})
  await page.mouse.move(1,1)
  await page.waitForTimeout(360)
  await page.screenshot({path:dest+'loaded.png'})
 }else if(folder==='neighbour1reload'){
  // Windows installs the prior web export as a shelf card. Save once
  // before Play to capture the decoder independently of the second drive.
  const {enterSavedWorld,saveWorld}=await import('./desktop-web.mjs')
  const engine=page.context().browser().browserType().name()
  const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+folder+'/'
  await mkdir(dest,{recursive:true})
  await enterSavedWorld(page,'analysis/frames/neighbour1return/world.zip')
  const click=(x,y)=>page.mouse.click(x,y,{delay:94})
  await click(153,369)
  await page.mouse.move(11,78)
  await saveWorld(page,dest+'reopened.zip')
  await click(69,348)
  await page.mouse.move(1,1)
  await page.waitForFunction(()=>!creator.panel.saving&&creator.panel.saved.world.length===2)
  await click(235,165)
  await page.mouse.move(1,1)
  await page.waitForTimeout(471)
  await page.screenshot({path:dest+'loaded.png'})
 }else if(/^neighbour[1-6]/.test(folder)){
  const {enterSample}=await import('./desktop-web.mjs')
  await enterSample(page,Number(folder[9]))
 }else if(folder.startsWith('bullseye')){
  const {enterTarget}=await import('./desktop-bullseye.mjs')
  await enterTarget(page)
 }else if(['salvolo','salvohi','crosslo'].includes(folder)){
  const {enterSavedWorld}=await import('./desktop-web.mjs')
  await enterSavedWorld(page,'analysis/frames/springs-800/scene.zip')
 }else if(folder==='lampglass'){
  assert.equal(page.viewportSize().width,1024)
  const {enterSavedWorld}=await import('./desktop-web.mjs')
  await enterSavedWorld(page,'analysis/frames/runway-800/scene.zip')
 }else if(/^cabin(clock|mix|track)\d+$/.test(folder)){
  const {enterSavedWorld}=await import('./desktop-web.mjs')
  await enterSavedWorld(page,'analysis/frames/cabin-800/scene.zip')
 }else if(['steerroad','radioroad','radioflight'].includes(folder)){
  const {enterSavedWorld}=await import('./desktop-web.mjs')
  const world={steerroad:'street',radioroad:'radiocar',radioflight:'radioair'}[folder]
  await enterSavedWorld(page,'analysis/frames/'+world+'-800/scene.zip')
 }
 await holdPlay(page,rec.seed)
 await page.evaluate(async rec=>{
  const {recordedClock}=await import('/scripts/desktop-clock-input.mjs')
  const clock=recordedClock(rec,creator.audio.bank)
  const start=creator.switch
  creator.switch=function(...args){
   start.apply(this,args)
   clock.bind(this.play)
  }
  window.checkTiming=clock.finish
 },rec)
 if(folder.startsWith('rockclock')){
  const large=page.viewportSize().width===1024
  const x=large?284:222,y=large?72:56
  await page.mouse.click(x,y,{delay:85})
  assert.equal(await page.evaluate(()=>!!creator.play),false)
  await page.mouse.click(x+1,y,{delay:85})
 }else await switchRocker(page)
 await page.waitForFunction(()=>creator.play?.paused)
 const controls=JSON.parse(await readFile(new URL('./desktop-camera-actions.json',import.meta.url)))[folder]
 if(controls){
  const {replayCameras}=await import('./desktop-cameras.mjs')
  await replayCameras(page,folder,rec,controls,shots,Math.min(rec.frames.length-1,Number(option('ticks')||Infinity)))
 }else if(shots.length){
  assert(shots.every(n=>/^\d+$/.test(n)))
  await measureMotion(page,folder,shots.map(Number),Math.min(rec.frames.length-1,Number(option('ticks')||Infinity)),rec)
 }else{
  assert(rec.pictures.length)
  const traffic=process.argv.includes('--check-fragments')&&(folder==='legacyroles'||/^neighbour1(order|sort|return|early|before|reload)$/.test(folder))
   ?await import('./desktop-traffic.mjs'):null
  if(traffic)await traffic.watchTraffic(page)
  const engine=page.context().browser().browserType().name()
  const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+folder+'/'
  await mkdir(dest,{recursive:true})
  await page.mouse.move(18,82)
  let before=0
  for(const [tick,n]of rec.pictures){
   assert(tick>=before&&tick<rec.frames.length&&Number.isInteger(n))
   await page.evaluate(async count=>{
    const {view,play}=creator
    const p=view.display.projector
    view.draw()
    const [,yaw,,pitch,,roll]=p.angles
    const sky=view.floor.material.uniforms.sky.value.image.data
    for(let i=0;i<count;i++){
     play.step()
     view.shadows.play(play.casters)
     if(i<count-1)p.scene(view,view.camera,0,[pitch,yaw,roll],sky)
    }
    view.draw()
    await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)))
   },tick-before)
   before=tick
   await page.screenshot({path:dest+n+'.png'})
  }
  await page.evaluate(count=>{
   const {play,view}=creator
   for(let i=0;i<count;i++){
    play.step()
    if(window.traffic)view.draw()
   }
  },rec.frames.length-before-1)
  if(traffic)await traffic.checkTraffic(page,folder,rec.startFrame,rec.frames.length)
 }
 const result=await page.evaluate(()=>window.checkTiming())
 console.log('Drive',folder,JSON.stringify(result))
 if(!shots.length)assert.equal(result.steps,rec.frames.length)
 assert.deepEqual(result.errors,[])
 const saveSample=folder==='legacyroles'||/^neighbour1(return|early|before|reload)$/.test(folder)
 if(!shots.length&&(folder.startsWith('bullseye')||saveSample)){
  // The Windows controls switch one pass before the 3D buffer.
  // Compare the complete Build view once both have returned.
  const engine=page.context().browser().browserType().name()
  const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+folder+'/'
  await switchRocker(page)
  await page.mouse.move(1,1)
  await page.waitForFunction(()=>!creator.play&&[...document.images].every(img=>img.complete))
  await page.waitForTimeout(261)
  await page.screenshot({path:dest+'build.png'})
  if(saveSample){
   assert.equal(await page.evaluate(()=>creator.ed.model.length),folder==='legacyroles'?11:190)
   const {saveWorld}=await import('./desktop-web.mjs')
   await saveWorld(page,dest+'world.zip')
  }else assert.deepEqual(await page.evaluate(()=>[creator.ed.model.length,creator.ed.recoveredShots.length]),[222,1])
 }
}
