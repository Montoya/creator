import {switchRocker} from './rocker-check.mjs'
import {checkArtwork} from './form-check.mjs'
import assert from 'node:assert/strict'

export async function viewpoints(page,folder){
 const click=async name=>{
  await page.getByRole('button',{name,exact:true}).click()
  if(name==='Viewpoints')await page.waitForSelector('.monitor-panel')
 }
 const snap=async name=>{
  await page.evaluate(()=>new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(()=>resolve()))))
  await page.screenshot({path:folder+'/'+name+'.png'})
 }
 const load=key=>page.evaluate(key=>{
  if(creator.play)creator.switch()
  creator.ed.load(key)
  creator.switch()
 },key)
 await load('world/world_005')
 const free=await page.evaluate(()=>{
  creator.view.orbit(.5,-.1)
  return creator.view.snapshot()
 })
 await click('Viewpoints')
 await snap('tower-monitors')
 assert(await page.evaluate(()=>document.getElementById('tools').inert&&!document.getElementById('controls').inert))
 for(const name of ['Zoom in','Zoom out','Move up','Move down','Move left','Move right']){
  const control=page.getByRole('button',{name,exact:true})
  await control.hover()
  await page.mouse.down()
  const src=()=>control.locator('img').getAttribute('src')
  assert.match(await src(),/-ON\.png$/)
  await page.mouse.up()
  assert.match(await src(),/-OFF\.png$/)
 }
 assert.deepEqual(await page.evaluate(()=>creator.view.snapshot()),free)
 await page.mouse.click(244,53)
 await page.keyboard.press('Escape')
 assert(await page.evaluate(()=>creator.play&&creator.panel.page==='views'))
 assert.equal(await page.locator('.monitor-panel [data-console]').count(),2)
 await click('Camera 1')
 await snap('tower-follow')
 await click('First person')
 await snap('tower-lens')
 assert.deepEqual(await page.evaluate(()=>creator.play.subject.eye.range.path),[0,1,0,0])
 await click('Track')
 await snap('tower-track')
 await click('Viewpoints')
 await click('Standard viewpoint')
 assert(await page.evaluate(()=>!creator.play.subject))
 assert.deepEqual(await page.evaluate(()=>creator.view.snapshot()),free)
 await load('world/world_001')
 await click('Viewpoints')
 await snap('multi-monitors')
 assert.equal(await page.locator('.monitor-panel [data-console]').count(),6)
 const roster=()=>page.locator('.monitor-panel [data-console]').evaluateAll(els=>els.map(el=>el.getAttribute('aria-label')||el.title))
 const first=await roster()
 await click('More views')
 await snap('more-monitors')
 assert.deepEqual(await page.evaluate(()=>[creator.play.suite.index,creator.play.suite.count]),[1,9])
 const second=await roster()
 // LoadWorld prepends the outer children in file order. The walkers
 // therefore enter the camera list in reverse order in the viewer.
 assert.deepEqual(first,['Standard viewpoint','Camera 5','Driver 2','Driver 1','Walker 9','Walker 8'])
 assert.deepEqual(second.slice(1,5),first.slice(2))
 assert.equal(second[5],'Walker 7')
 await click(second[5])
 assert.equal(await page.evaluate(()=>creator.play.subject.eye.range.node.id),3261)
 await snap('walker-follow')
 await load('start')
 await click('Viewpoints')
 await click('Driver 2')
 await page.waitForFunction(()=>creator.play.rig?.target)
 assert.deepEqual(await page.evaluate(()=>{
  const {play,panel}=creator
  return [play.suite.selectionType,play.subject?.index,play.mode,play.controlled,panel.page]
 }),[0,1,1,false,'main'])
 assert.equal(await page.getByRole('button',{name:'User control',exact:true}).count(),0)
 await click('Viewpoints')
 await click('Pilot 4')
 const lamps=manual=>checkArtwork(page,'frmWalker',{
  'led_radio(0)':'LED_#_RADIO_BIG-'+(manual?'OFF':'ON'),
  'led_radio(1)':'LED_#_RADIO_BIG-'+(manual?'ON':'OFF'),
  'but_playpda2':'BUT_#_MINICAM'
 })
 await lamps(false)
 await click('User control')
 await lamps(true)
 assert(await page.evaluate(()=>creator.play.controlled))
 await snap('pilot-follow')
 await click('First person')
 await snap('pilot-first')
 assert(await page.evaluate(()=>creator.play.controlled))
 await lamps(true)
 await click('Track')
 await lamps(true)
 await click('Automatic control')
 await lamps(false)
 await click('User control')
 await click('Viewpoints')
 assert(!await page.evaluate(()=>creator.play.controlled||creator.play.subject))
 await click('Driver 1')
 await click('User control')
 const bands=await page.evaluate(()=>{
  const p=creator.play
  p.paused=true
  const {ctx}=p.instruments
  const x=ctx.canvas.width>240?40:33
  const strip=()=>{
   const data=ctx.getImageData(x,0,1,ctx.canvas.height).data
   const counts=[0,0]
   for(let n=0;n<data.length;n+=4){
    if(data[n]===255)counts[0]++
    if(data[n+2]===255)counts[1]++
   }
   return counts
  }
  const states=[]
  for(const value of [0,160,-160]){
   p.subject.runtime.counters[10]=value
   p.elapsed+=100
   p.instruments.update(p.elapsed)
   states.push(strip())
  }
  return states
 })
 const expected=page.viewportSize().width===1024?[43,29]:[33,22]
 assert.deepEqual(bands,[expected,expected,expected])
 await snap('dashboard')
 await switchRocker(page)
 console.log('Fixed tower lens, tracking, camera order, paging, walking and flight views passed')
 await destroyedViewpoints(page)
 await reopenViewpoints(page)
}

async function reopenViewpoints(page){
 // Script 1125 compacts its two arrays on entry, before clamping the
 // offset of a scrolled page. Alternate the two exits across deletions.
 const button=name=>page.getByRole('button',{name,exact:true})
 const click=async name=>{
  await button(name).click()
  if(name==='Viewpoints')await page.evaluate(()=>{
   const p=creator.play
   for(let i=0;i<3;i++)p.step()
   creator.view.draw()
  })
 }
 await page.evaluate(()=>{
  creator.ed.load('world/world_001')
  creator.switch()
  creator.play.paused=true
 })
 await click('Viewpoints')
 const advance=ms=>page.evaluate(ms=>{
  const p=creator.play
  p.elapsed+=ms
  p.t=p.elapsed/1000
 },ms)
 // The disc tests vrtime() > nTime, and ignores a second press even
 // exactly 500ms later. Keep the world paused while testing this clock.
 await advance(40)
 await click('More views')
 await advance(500)
 await click('More views')
 assert.equal(await page.evaluate(()=>creator.play.suite.index),1)
 for(const name of ['More views','More views','More views','Previous views','More views']){
  await advance(520)
  await click(name)
 }
 assert(await button('More views').isDisabled())
 for(const exit of ['Return from viewpoints','Standard viewpoint','Return from viewpoints']){
  const before=await page.evaluate(()=>creator.play.suite.count)
  assert.equal(await page.evaluate(()=>creator.play.suite.index),Math.max(0,before-5))
  await click(exit)
  const after=await page.evaluate(()=>{
   const p=creator.play
   if(p.suite.list['DISPLAY VIEWPOINTS']||creator.view.drawMonitors)throw Error('Console still active')
   const last=p.monitors.at(-1).a
   p.explosives.impactObject(last.eye.pose,0)
   for(let n=0;n<5;n++)p.step()
   if(p.suite.activeConsole!==1)throw Error('Main viewer did not regain input')
   return p.units.filter(a=>!a.destroyed&&!a.eye.pose.debris).length
  })
  await click('Viewpoints')
  const [offset,count,alive]=await page.evaluate(()=>{
   const p=creator.play
   return [p.suite.index,p.suite.count,p.monitors.every(({a})=>!a||(!a.destroyed&&!a.eye.pose.debris))]
  })
  assert(count<before&&alive,JSON.stringify({exit,offset,count,before,after,alive}))
  assert.equal(offset,Math.max(0,count-5))
  assert.equal(await page.locator('.monitor-panel [data-console]').count(),Math.min(count,5)+1)
  assert(await button('More views').isDisabled())
 }
 await click('Standard viewpoint')
 await switchRocker(page)
 console.log('Returning to a scrolled monitor list after destruction passed')
}

async function destroyedViewpoints(page){
 // Follow each type through the same explosion path as a collision.
 // The head can invoke 1024 before the charge goes off on this tick.
 const result=await page.evaluate(()=>{
  const rows=[]
  for(const [type,key] of [['Camera','world/world_005'],['Walker','world/world_001'],['Pilot','start'],['Driver','start']]){
   creator.ed.load(key)
   creator.switch()
   const p=creator.play
   p.paused=true
   creator.view.orbit(.14,-.05)
   const eye=creator.view.snapshot()
   const start=creator.view.camera.position.clone()
   const a=p.units.find(u=>u.type===type&&(u.movable||type==='Camera'))
   p.choose(a)
   p.mode=2
   if(a.movable)p.takeControl()
   p.step()
   const before=p.suite.count
   p.explosives.impactObject(a.eye.pose,0)
   let ticks=0
   // Event 4/6 closes the dashboard, but the camera script detaches
   // only after the last visible frame of the launched figure.
   while(p.subject&&ticks<3){ticks++;p.step()}
   const tracking=p.subject===a&&!!a.eye.pose.debris&&a.eye.pose.mesh.visible
   const hidden=creator.panel.page==='main'
   const inFlight=creator.view.camera.position.clone()
   while(p.subject&&ticks<450){ticks++;p.step()}
   const returned=creator.view.camera.position.distanceTo(start)<1e-10&&!a.eye.pose.mesh.visible
   const moved=inFlight.distanceTo(start)>0.1
   const released=!p.controlled&&!p.subject&&!p.rig
   const restored=JSON.stringify(creator.view.snapshot())===JSON.stringify(eye)
   const main=creator.panel.page==='main'
   creator.panel.show('views')
   for(let i=0;i<3;i++)p.step()
   const after=p.suite.count
   rows.push({type,ticks,hidden,tracking,moved,returned,released,restored,main,before,after,shown:p.monitors.some(m=>m.a===a)})
   creator.panel.show('main')
   creator.switch()
  }
  return rows
 })
 for(const r of result){
  assert(r.hidden&&r.tracking&&r.moved,JSON.stringify(r))
  assert(r.returned&&r.released&&r.restored&&r.main&&r.ticks<450,JSON.stringify(r))
  assert(!r.shown&&r.after<r.before,JSON.stringify(r))
 }
 console.log('Viewpoint release and monitor cleanup',result.map(r=>[r.type,r.ticks,r.before,r.after]))
}
