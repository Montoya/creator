// Record the original VB confirmations and the separately hosted
// DemoShield lesson controls using the same entry buttons as Windows.
import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'
import {pressCommand} from './keyboard-check.mjs'
import {holdPlay,advancePlay} from './desktop-motion.mjs'

async function captureExtraButtons(page,capture){
 const mouse=page.mouse
 const menu=page.locator('.modes button')
 const prompt=page.locator('#confirmation')
 for(const [button,count]of [['right',5],['middle',0]]){
  await mouse.move(169,535)
  await mouse.down({button})
  assert.equal(await menu.count(),count)
  await capture(button+'-down',true)
  await mouse.move(284,486)
  await mouse.up({button})
  await capture(button+'-away',true)
  assert.equal(await menu.count(),count)
  assert.equal(await page.evaluate(()=>creator.ed.mode),'single')
 }
 await mouse.click(614,305,{delay:85})
 await capture('pick')
 await page.keyboard.press('F7',{delay:138})
 await capture('paint')
 assert(await page.evaluate(()=>creator.ed.dirty))
 for(const button of ['right','middle']){
  await mouse.click(743,548,{button,delay:85})
  await capture(button+'-ask')
  assert(await prompt.isVisible())
  await mouse.click(469,216,{button,delay:85})
  await capture(button+'-cancel')
  assert(!await prompt.isVisible())
 }
 await mouse.click(151,272,{button:'right',delay:85})
 await capture('shelf')
 await mouse.click(158,197,{button:'middle',delay:85})
 await capture('chosen')
 await mouse.move(552,254,{steps:4})
 await page.waitForSelector('#confirmation[open]')
 await capture('replace')
 await mouse.click(469,216,{button:'right',delay:85})
 await capture('keep')
 assert(!await prompt.isVisible())
 assert(await page.evaluate(()=>creator.ed.dirty&&!creator.ed.held))
 console.log('Secondary button presses, releases off Choose, Cancel and world replacement passed')
}

export async function capturePrompt(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const blocked=process.argv.includes('--noweb')
 const background=process.argv.includes('--background')
 const painted=process.argv.includes('--import-paint')
 const extra=process.argv.includes('--extra-buttons')
 const folder=extra?'extra-buttons':painted?'import-paint-'+width:process.argv.includes('--import-live')?'import-live-'+width:process.argv.includes('--import-swap')?'import-swap-'+width:
  background?(blocked?'alert-':'quit-input-')+width:blocked?'noweb-'+width:'prompt-'+width+(process.argv.includes('--stored-eye')?'-disc':'')
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+folder+'/'
 await mkdir(dest,{recursive:true})
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 const capture=async (name,keepPointer=false)=>{
  if(!keepPointer)await page.mouse.move(1,1)
  await page.waitForFunction(()=>[...document.images].every(im=>im.complete))
  await page.waitForTimeout(370)
  await page.screenshot({path:dest+name+'.png'})
 }
 if(extra)return captureExtraButtons(page,capture)
 const confirm=async(name,code)=>{
  await page.waitForSelector('#confirmation[open]')
  const reason=page.locator('#reason')
  assert.equal(await reason.innerText(),await page.evaluate(k=>creator.timers.messages[k],code))
  await capture(name)
  await click('Cancel')
  assert.equal(await page.locator('#confirmation').isVisible(),false)
 }
 const screenClick=(x,y)=>page.mouse.click(Math.round(x*width/800),Math.round(y*width/800),{delay:85})
 if(painted||process.argv.includes('--import-live')||process.argv.includes('--import-swap')){
  const swap=process.argv.includes('--import-swap')
  const home=await page.evaluate(()=>creator.ed.model.map(b=>b.key))
  await screenClick(614,305)
  if(painted)await pressCommand(page,'F7')
  else await screenClick(247,533)
  await page.waitForFunction(()=>creator.ed.dirty)
  await screenClick(152,274)
  await screenClick(158,197)
  await page.mouse.move(552,254)
  const question=page.locator('#confirmation[open]')
  await question.waitFor()
  assert.equal(await page.locator('main.importing').count(),0)
  await capture('replace')
  if(swap){
   await screenClick(158,349)
   await page.mouse.move(6,94)
   await capture('another',true)
   await page.mouse.move(552,216,{steps:4})
   await page.mouse.click(552,216,{delay:85})
   await page.waitForTimeout(450)
   await page.mouse.move(6,94,{steps:4})
   await capture('switched',true)
   // Both Windows saves inside the importswap overlay contain these
   // 29 pieces from the third card, with another question still open.
   assert.deepEqual(await page.evaluate(()=>[creator.ed.current,creator.ed.model.length,!!creator.ed.held,!!document.querySelector('#confirmation[open]')]),['world/world_002',29,false,true])
   return
  }
  await page.keyboard.press('Escape')
  assert.ok(await question.isVisible())
  if(painted)await holdPlay(page,5200)
  else await page.evaluate(async()=>{
   const {scriptRandom}=await import('/src/random.js')
   scriptRandom.seed(5200)
  })
  await screenClick(244,53)
  if(painted){
   // The lamp at the left edge of the dialog and the spinning
   // dish just above it resolve the period to a narrow interval.
   await page.evaluate(()=>creator.play.frameMs=58)
   await advancePlay(page,7)
  }
  await page.waitForFunction(()=>creator.play?.t>0)
  await capture('live')
  await screenClick(552,216)
  await page.waitForFunction(()=>!document.querySelector('#confirmation[open]'))
  const then=await page.evaluate(()=>creator.play.t)
  if(painted)await advancePlay(page,14)
  await page.waitForFunction(t=>creator.play.t>t,then)
  await capture('ok')
  await screenClick(181,51)
  await page.waitForFunction(()=>!creator.play)
  assert.deepEqual(await page.evaluate(()=>creator.ed.model.map(b=>b.key).sort()),home.sort())
  assert.equal(await page.evaluate(()=>creator.panel.page),'toy')
  await capture('still-building')
  return
 }
 const behind=async(message,edit)=>{
  assert.equal(await message.evaluate(el=>el.matches(':modal')),false)
  await page.keyboard.press('Escape')
  assert.ok(await message.isVisible())
  await screenClick(151,272)
  await page.waitForFunction(()=>creator.panel.page==='toy')
  await capture('behind-toy')
  await screenClick(354,434)
  await page.waitForFunction(()=>!creator.view.navigator&&creator.view.range<125)
  await capture('behind-zoom')
  if(edit){
   await pressCommand(page,'F7')
   await capture('behind-paint')
  }
  await screenClick(225,54)
  const t=await page.evaluate(()=>creator.play?.t??-1)
  await page.waitForFunction(t=>creator.play&&!creator.play.paused&&creator.play.t>t,t)
  await page.keyboard.press('Escape')
  assert.ok(await message.isVisible())
  await message.getByRole('button',{name:edit?'Cancel':'OK'}).click()
  assert.ok(!await message.isVisible())
  await page.waitForFunction(()=>creator.play&&!creator.play.paused)
 }
 if(blocked){
  // Intercept the navigation in the browser context, including the
  // first request from the new tab. No test contacts an external site.
  const requests=[]
  await page.context().route(/^https?:\/\/(?!127\.0\.0\.1:|localhost:)/,async route=>{
   requests.push([route.request().url(),route.request().headers().referer||null])
   await route.fulfill({contentType:'text/html',body:'<title>Local test</title>'})
  })
  const popup=page.waitForEvent('popup')
  await click('LEGO website')
  const child=await popup
  await child.waitForURL('https://www.lego.com/')
  assert.equal(await child.title(),'Local test')
  assert.equal(await child.evaluate(()=>window.opener===null),true)
  await child.close()
  await page.bringToFront()
  assert.deepEqual(requests,[['https://www.lego.com/',null]])
  const message=page.locator('#website-error[open]')
  assert.equal(await message.isVisible(),false)
  await page.evaluate(()=>window.open=()=>null)
  const checkFailure=async()=>{
   await message.waitFor()
   assert.equal(await message.locator('p').innerText(),await page.evaluate(()=>creator.timers.messages[107]))
  }
  const fail=async()=>{
   await click('LEGO website')
   await checkFailure()
  }
  // The guest clicks one 100 ms tick into the hover animation. Send
  // the Click at the same transition, even on a busy test machine.
  // A separate trip to the browser here can miss the entire frame.
  await page.mouse.move(1,1)
  const web=page.getByRole('button',{name:'LEGO website'})
  // Restoring the game tab can deliver an extra pointerenter at the
  // previous position. Let its hover cycle finish before measuring
  // a new click. A modeless notice leaves the controls live.
  await page.waitForFunction(()=>!document.querySelector('button[aria-label="LEGO website"] img')?.anim)
  await web.evaluate((button,immediate)=>{
   // The 1024 warning opened before the first hover tick in the
   // recording with live input. Wait for frame 2 in the other runs.
   if(immediate){
    button.addEventListener('pointerenter',()=>button.click(),{once:true})
    return
   }
   const image=button.firstChild
   const watch=new MutationObserver(()=>{
    if(!image.src.endsWith('WWW-2.png'))return
    watch.disconnect()
    button.click()
   })
   watch.observe(image,{attributes:true,attributeFilter:['src']})
  },background&&width===1024)
  await web.hover()
  await checkFailure()
  assert.ok(await web.evaluate(button=>!button.firstChild.anim))
  await capture('blocked')
  if(background){
   await behind(message,false)
   await page.evaluate(()=>window.open=()=>{throw new Error('Popup blocked')})
   await fail()
   const pos=(width-260)/2
   assert.deepEqual(await message.boundingBox(),{x:pos,y:pos,width:260,height:208})
   assert.equal(await message.locator('button:visible').count(),1)
   await message.screenshot({path:dest+'reloaded.png'})
   await message.getByRole('button',{name:'OK'}).click()
   await page.waitForFunction(()=>creator.play&&!creator.play.paused)
   await screenClick(186,54)
   await page.waitForFunction(()=>!creator.play)
  }else{
   await message.getByRole('button',{name:'OK'}).click()
   await capture('return')
   // Exit is present only on the preloaded warning. Load another
   // preloaded instance before testing that action.
   await page.reload({waitUntil:'networkidle'})
   await page.waitForFunction(()=>!!window.creator)
   await page.evaluate(()=>{creator.stopHelp();window.open=()=>null})
   await fail()
   await message.getByRole('button',{name:'Exit'}).click()
   await page.waitForFunction(()=>document.querySelector('#menu[open]')||document.querySelector('#confirmation[open]'))
  }
  assert.equal(requests.length,1)
  return
 }
 if(process.argv.includes('--saved')){
  // These are private copies in a fresh browser storage partition.
  // Cancel clears the import pointer and preserves the stored save.
  const counts=()=>page.evaluate(()=>[creator.panel.saved.world.length,creator.panel.saved.models.length])
  for(const [name,file] of [['World','w.zip'],['Model','m.zip']]){
   await page.keyboard.press('?')
   const pick=page.waitForEvent('filechooser')
   await click('Add to My Toy Box')
   await (await pick).setFiles('analysis/windows/saves/'+file)
   await page.getByRole('button',{name:name+' 1',exact:true}).waitFor()
  }
  await page.reload({waitUntil:'networkidle'})
  await page.waitForFunction(()=>window.creator?.ed.model.length===89,null,{timeout:20000})
  // A reload starts a fresh greeting. These Windows screens were
  // captured after it finished, with the Wizard at rest.
  await page.evaluate(()=>creator.stopHelp())
  await click('My Toy Box')
  for(const [type,name,code] of [['world','World',112],['model','Model',113]]){
   if(type==='model')await click('Saved models')
   await capture(type+'-list')
   await click(name+' 1')
   await page.waitForFunction(()=>creator.ed.held&&!creator.ed.held.lookup)
   await click('Trash saved item')
   await confirm('erase-'+type,code)
   await capture('keep-'+type)
   assert.deepEqual(await page.evaluate(()=>[creator.panel.pendingSave,creator.ed.held,document.querySelectorAll('.thumb.chosen').length]),[null,null,0])
   assert.deepEqual(await counts(),[1,1])
  }
  await page.reload({waitUntil:'networkidle'})
  await page.waitForFunction(()=>window.creator?.ed.model.length===89,null,{timeout:20000})
  assert.deepEqual(await counts(),[1,1])
  await click('My Toy Box')
  await click('World 1')
  await page.waitForFunction(()=>creator.ed.held?.saved)
  await click('Saved models')
  await click('Model 1')
  await page.waitForFunction(()=>creator.ed.held?.group?.length===2)
  return
 }
 if(process.argv.includes('--lessons')){
  await click('Wizard Trainer')
  await page.waitForSelector('[data-scene="Contents"]')
  await capture('contents')
  const origin=await page.locator('.trainer').boundingBox()
  const move=(x,y)=>page.mouse.move(origin.x+x,origin.y+y,{steps:4})
  const press=(x,y)=>page.mouse.click(origin.x+x,origin.y+y,{delay:85})
  assert.deepEqual([origin.width,origin.height],[480,353])
  await move(128,95)
  await capture('first-hover',true)
  await move(308,44)
  await capture('master-hover',true)
  await press(308,44)
  await move(2,2)
  await capture('master',true)
  await move(147,136)
  await capture('joining-hover',true)
  await move(141,99)
  await capture('figure-hover',true)
  await press(141,99)
  const until=(pageName,time)=>page.waitForFunction(([scene,ms])=>{
   const t=creator.trainer
   return t.page===scene&&performance.now()-t.epoch>=ms
  },[pageName,time],{timeout:15000})
  await until('minifig_intro',1600)
  await capture('lesson-title')
  await until('minifig_load',400)
  await capture('lesson')
  await until('minifig_load',5100)
  await capture('second')
  await until('minifig_load',7700)
  await capture('arrow')
  await press(449,323)
  await page.waitForFunction(()=>creator.panel.page==='main')
  return
 }
 await page.mouse.click(Math.round(614*width/800),Math.round(305*width/800),{delay:85})
 if(background&&width===1024){
  await screenClick(247,533)
  await page.waitForFunction(()=>creator.ed.dirty)
 }else await pressCommand(page,'F7')
 const before=await page.evaluate(()=>creator.ed.selection)
 assert.ok(before.length)
 await capture('paint')
 await click('Exit')
 if(background){
  const message=page.locator('#confirmation[open]')
  await message.waitFor()
  return behind(message,true)
 }
 await confirm('quit',109)
 await capture('stay')
 await click('LEGO Toy Box')
 await click('Worlds')
 await page.locator('[data-key="world/world_000"]').click()
 await page.mouse.move(510,200)
 await confirm('replace','import')
 await capture('cancelled')
 assert.deepEqual(await page.evaluate(()=>creator.ed.selection),before)
}
