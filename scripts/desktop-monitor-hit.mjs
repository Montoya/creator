import {mkdir} from 'node:fs/promises'
import assert from 'node:assert/strict'
import {enterSavedWorld} from './desktop-web.mjs'
import {holdPlay} from './desktop-motion.mjs'
import {switchRocker} from './rocker-check.mjs'

export async function monitorHit(page){
 const width=page.viewportSize().width
 const engine=page.context().browser().browserType().name()
 const returning=process.argv.includes('--monitor-return')
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+(returning?'monitor-return-':'monitor-hit-')+width+'/'
 await mkdir(dest,{recursive:true})
 const snap=async name=>{
  await page.mouse.move(11,75)
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(120)
  await page.screenshot({path:dest+name+'.png'})
 }
 const step=count=>page.evaluate(count=>{
  const {play,view,panel}=creator
  for(let i=0;i<count;i++)play.step()
  view.shadows.play(play.casters)
  view.draw()
  return [panel.page,play.suite.console,play.explosives.fragments.active.length]
 },count)
 await enterSavedWorld(page,'analysis/frames/single-charge/scene.zip')
 await holdPlay(page)
 await switchRocker(page)
 await page.waitForFunction(()=>creator.play?.paused)
 await step(5)
 await snap('play')
 await page.getByRole('button',{name:'Viewpoints',exact:true}).click()
 await step(4)
 await snap('open')
 // On the disc this part is the first script in the scene. The list
 // controller runs later. A click even between two simulation steps
 // is read by the part with the preceding monitor console still active.
 const [x,y,consoleId]=width===800?[412,165,13]:[528,213,7]
 const press=async delay=>{
  await page.mouse.move(x,y)
  await page.mouse.down()
  const hit=await page.evaluate(()=>{
   const {play}=creator
   const charge=play.explosives.rows.flatMap(r=>r.charges)[0]
   return [play.press===charge,charge.clicked,charge.pressed,play.suite.activeConsole]
  })
  assert.deepEqual(hit,[true,true,true,consoleId])
  assert.deepEqual(await step(delay),['main',1,0])
  if(delay){
   // Wait for the GL canvas to reach the compositor. Play is paused
   // so no game step or mouse movement occurs during these paints.
   await page.evaluate(()=>new Promise(done=>requestAnimationFrame(()=>requestAnimationFrame(()=>done()))))
   await page.screenshot({path:dest+'pressed.png'})
  }
  await page.mouse.up()
  assert.equal(await page.evaluate(()=>creator.play.press),null)
  assert.deepEqual(await step(2),['main',1,0])
 }
 const back=async name=>{
  await page.mouse.move(Math.round(306*width/800),Math.round(62*width/800))
  await page.mouse.down()
  assert.deepEqual(await step(4),['main',1,0])
  await snap(name)
  await page.mouse.up()
  assert.deepEqual(await step(2),['main',1,0])
 }
 if(returning)await back('first')
 else await press(7)
 await snap('released')
 await page.getByRole('button',{name:'Viewpoints',exact:true}).click()
 await step(4)
 await snap('again')
 if(returning){
  // The middle camera is empty. Neither it nor a right click on
  // the occupied Standard monitor should select a different view.
  for(const [label,i,j,button]of [['empty',537,151,'left'],['right',x,y,'right']]){
   await page.mouse.move(i,j)
   await page.mouse.down({button})
   assert.deepEqual(await step(7),['views',consoleId,0])
   await page.screenshot({path:dest+label+'.png'})
   await page.mouse.up({button})
   assert.deepEqual(await step(2),['views',consoleId,0])
  }
  await back('back')
 }else{
  await press(0)
  await snap('quick')
 }
 await page.mouse.click(...(width===800?[552,316]:[707,404]))
 assert.deepEqual(await step(2),['main',1,1])
 assert.deepEqual(await step(500),['main',1,0])
 await snap('direct')
 await switchRocker(page)
 await page.waitForFunction(()=>!creator.play)
 assert.equal(await page.evaluate(()=>creator.ed.editable.length),1)
 await snap('build')
}
