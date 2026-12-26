// frmWiz and the VB5 help dispatcher share a HelpMode flag until
// narration ends. Use ordinary mouse events and the supplied WAVs.
import {mkdir} from 'node:fs/promises'
import assert from 'node:assert/strict'
import {comparePose} from './desktop-pose.mjs'
import {holdPlay,measureMotion} from './desktop-motion.mjs'

export async function captureWand(page){
 const browser=page.context().browser().browserType().name()
 const w=page.viewportSize().width
 const native=w===800?'wandstop':'wandstopwide'
 const dest='analysis/frames/'+(browser==='chromium'?'':browser+'/')+'wand-'+w+'/'
 await mkdir(dest,{recursive:true})
 const click=async(x,y)=>{
  const point=[x,y].map(n=>Math.round(n*w/800))
  await page.mouse.move(...point,{steps:4})
  await page.mouse.click(...point,{delay:85})
 }
 const shot=async(name,ref)=>{
  await page.mouse.move(1,1,{steps:4})
  await page.waitForFunction(()=>!creator.view.navigator&&[...document.images].every(im=>im.complete))
  await page.waitForTimeout(230)
  await page.screenshot({path:dest+name+'.png'})
  if(ref&&process.argv.includes('--inspect-wand'))await comparePose(page,native+'/'+ref)
 }
 const zoom=()=>click(355,435),wizard=()=>click(95,69)
 const home=()=>click(736,422),play=()=>click(241,90)
 async function help(interrupt){
  const pose=()=>page.evaluate(()=>creator.view.snapshot())
  const before=await pose()
  await wizard()
  assert(await page.evaluate(()=>creator.ask))
  await zoom()
  await page.waitForFunction(()=>creator.explaining&&[...creator.audio.clips].some(c=>c.src.endsWith('/10014.wav')&&c.currentTime>.15))
  const tip=page.locator('.context-help')
  assert.equal(await tip.getAttribute('data-topic'),'10014')
  await interrupt()
  assert.deepEqual(await pose(),before)
  assert.equal(await tip.count(),0)
  assert(await page.evaluate(()=>!creator.ask&&!creator.explaining&&!creator.play&&!creator.view.navigator&&
   ![...creator.audio.clips].some(c=>c.src.endsWith('/10014.wav'))))
 }
 await help(zoom)
 await shot('cancel')
 if(w===800)await page.evaluate(async()=>{
  // 02209 and 02327 read vrtime twice within the same frame.
  // The first small-screen Zoom spans a millisecond boundary.
  const {Script}=await import('/src/scl.js')
  const run=Script.prototype.run
  Script.prototype.run=function(time){
   if(this.me!==936||this.markers[6]!==3)return run.call(this,time)
   Script.prototype.run=run
   let reads=0
   this.host.vrtime=()=>time+Math.min(reads++,1)
   try{return run.call(this,time)}finally{delete this.host.vrtime}
  }
 })
 await zoom()
 await shot('zoom',127)
 await home()
 await shot('home',136)
 await help(wizard)
 await shot('dismiss')
 await zoom()
 await shot('again',151)
 await home()
 await page.waitForFunction(()=>!creator.view.navigator)
 await help(play)
 await shot('stay',174)
 const measure=process.argv.includes('--measure-play')
 await holdPlay(page,measure||w===1024?5200:552576)
 await play()
 await page.waitForFunction(()=>!!creator.play)
 if(measure){
  await page.evaluate(period=>creator.play.frameMs=period,Number(process.argv.find(s=>s.startsWith('--period='))?.slice(9)||40))
  return measureMotion(page,native,[181,182,183,184,185,186,187,188,189,190],210)
 }

 // Several elapsed-time histories can yield the same integer dish
 // angles and the same sequence of three lamps. Replay one of them.
 // Entries count ticks at each duration (ms). The small-screen car
 // starts moving in the last two ticks. No transforms are injected.
 const times=w===800?[
  [[4,58],[2,80],[2,114]],[[4,80],[7,114]],[[11,80]],[[1,58],[12,80]],
  [[13,80]],[[5,58],[9,80],[2,74]]
 ]:[
  [[1,80],[2,114],[3,58]],[[4,114],[5,58],[6,80]],[[2,58],[8,80]],[[13,80],[1,114]],
  [[1,58],[11,80]],[[1,58],[11,80]],[[10,80],[1,114]]
 ]
 for(const [i,intervals] of times.entries()){
  await page.evaluate(intervals=>{
   const {play,view}=creator
   for(const [count,ms] of intervals){
    play.frameMs=ms
    for(let j=0;j<count;j++)play.step()
   }
   view.shadows.play(play.casters)
   view.draw()
  },intervals)
  const frame=182+i
  await shot(frame===187?'play':'phase-'+frame)
 }
 await click(190,90)
 await page.waitForFunction(()=>!creator.play)
 await shot('build',203)
}
