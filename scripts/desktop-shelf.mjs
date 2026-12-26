// Repeat the CD's two-bank Toy Box sequence. The 1024 recording
// continues through another close and reopen. Only the deletion test
// uses 1024 coordinates because the confirmation stays at its own size.
import assert from 'node:assert/strict'
import {holdPlay} from './desktop-motion.mjs'
import {saveWorld} from './desktop-web.mjs'
import {mkdir,readFile} from 'node:fs/promises'

const {visits,picks,saved,erase,returnSteps,handtools,handkeys,handfocus}=JSON.parse(await readFile(new URL('desktop-shelf.json',import.meta.url),'utf8'))

async function pendingCommands(page,dest,commands){
 for(const [name,x,y,z] of commands){
  if(x==='key')await page.keyboard.press(y,{delay:121})
  else if(x==='move')await page.mouse.move(y,z,{steps:4})
  else await page.mouse.click(x,y,{delay:90})
  await page.waitForTimeout(350)
  if(x==='move')await page.screenshot({path:dest+name+'-in.png'})
  await page.mouse.move(16,80)
  await page.waitForFunction(()=>[...document.images].every(im=>im.complete))
  await page.waitForTimeout(500)
  const state=await page.evaluate(()=>{
   const {ed,panel}=creator
   return [ed.model.length,ed.visibleSelection.length,ed.pendingImport?'queued':ed.held?'holding':null,panel.page]
  })
  if(commands===handtools){
   const count=['copy','test','pick-undo','redo','pick-trash','undo-again'].includes(name)?90:89
   const selection=['trash','over-again'].includes(name)?0:1
   assert.deepEqual(state,[count,selection,name.startsWith('pick')?'queued':null,name==='truck'?'main':name==='steps'?'steps':'toy'],name)
  }else if(commands===handfocus){
   const waiting=['picked','shelf-mark'].includes(name)?'queued':null
   assert.deepEqual(state,[89,1,waiting,['truck','paint','turn'].includes(name)?'main':'toy'])
  }else{
   assert.equal(state[0],89)
   if(['turn','paint','copy','undo','redo','cancel','bin'].includes(name))assert.equal(state[2],'queued')
   if(name==='over'||name==='over2')assert.equal(state[2],'holding')
   if(name==='leave'||name==='clear')assert.equal(state[2],null)
  }
  await page.screenshot({path:dest+name+'.png'})
 }
}

async function returnShelf(page,dest,scale){
 const at=(x,y)=>[Math.round(x*scale),Math.round(y*scale)]
 // A single random stream spans all three trips through Play.
 // Infer periods from the dish, two lights and the helicopter blades.
 // The middle trip at 800 starts both rotors after a 1,047 ms delay.
 const times=scale===1?{
  play:[[5,114]],live:[[16,66],[2,62]],playhand:[[17,54]]
 }:{
  play:[[13,40]],live:[[24,58]],playhand:[[13,80]]
 }
 for(const [label,x,y] of returnSteps){
  const ticks=times[label]
  if(ticks)await holdPlay(page,label==='play'?5200:null)
  await page.mouse.click(...at(x,y),{delay:100})
  if(ticks)await page.evaluate(intervals=>{
   const {play:p,view:v}=creator
   for(const [count,period]of intervals){
    p.frameMs=period
    for(let i=0;i<count;i++)p.step()
   }
   v.shadows.play(p.casters)
   v.draw()
  },ticks)
  if(label!=='entered')await page.mouse.move(...at(16,80))
  await page.waitForFunction(()=>[...document.images].every(im=>im.complete))
  await page.waitForTimeout(340)
  const state=await page.evaluate(()=>{
   const {ed,panel,play}=creator
   return [panel.page,panel.starts.bricks,ed.visibleSelection.length,ed.held?.group?.length??0,ed.model.length,!!play]
  })
  if(ticks)assert.deepEqual(state.slice(2),[0,0,89,true])
  if(label==='back'||label==='build')assert.deepEqual(state,['toy',1,1,0,89,false])
  if(label==='edit')assert.deepEqual(state,['own',2,1,0,89,false])
  if(['pick','buildhand','entered'].includes(label))assert.deepEqual(state,['toy',0,1,1,89,false])
  await page.screenshot({path:dest+label+'.png'})
  if(ticks&&label!=='playhand')await page.evaluate(()=>{
   const p=creator.play
   p.frameMs=80
   while(p.elapsed<10600)p.step()
  })
 }
}

async function enterWhilePlaying(page,dest,world){
 const move=(x,y)=>page.mouse.move(x,y,{steps:4})
 const park=()=>move(16,80)
 const click=async (x,y)=>{
  await move(x,y)
  await page.mouse.click(x,y,{delay:85})
 }
 const shot=async name=>{
  await page.waitForFunction(()=>[...document.images].every(im=>im.complete))
  await page.waitForTimeout(260)
  await page.screenshot({path:dest+name+'.png'})
 }
 await click(614,305)
 await park()
 if(world)await click(247,533)
 await click(153,269)
 await click(65,world?204:347)
 await click(145,world?270:276)
 await park()
 await shot('pending')
 for(const pass of [1,2]){
  await click(242,52)
  await park()
  await page.waitForFunction(()=>creator.play?.t>.3)
  assert.ok(await page.evaluate(()=>!!creator.ed.suspended))
  if(pass===1){
   await move(525,207)
   await park()
   assert.equal(await page.evaluate(()=>!!creator.ed.suspended),false)
   assert.equal(await page.locator('#confirmation[open]').count(),+world)
  }
  await click(188,54)
  await park()
  await page.waitForFunction(()=>!creator.play)
  assert.equal(await page.evaluate(()=>!!creator.ed.held),pass===2)
  await shot('build'+pass)
  await move(483,236)
  await shot('hover'+pass)
  await click(483,236)
  await park()
  await shot('after'+pass)
  if(pass===1){
   await click(145,276)
   await park()
   await shot('choose-again')
  }
 }
 const state=await page.evaluate(()=>[creator.ed.model.length,creator.ed.current,!!creator.ed.held])
 assert.deepEqual(state,[world?89:90,'start',false])
}

async function placeAfterPlay(page,dest,action){
 const click=(x,y)=>page.mouse.click(x,y,{delay:85})
 const shot=async name=>{
  await page.waitForFunction(()=>[...document.images].every(im=>im.complete))
  await page.waitForTimeout(300)
  await page.screenshot({path:dest+name+'.png'})
 }
 const park=()=>page.mouse.move(16,80)
 for(const [x,y] of [[614,305],[153,269],[65,347],[145,276]])await click(x,y)
 const held=()=>page.evaluate(()=>creator.ed.held?.group[0].key)
 const key='bricks/00020303_l300200'
 assert.equal(await held(),key)
 await park()
 await shot('pending')
 await holdPlay(page,5200)
 await click(242,52)
 await park()
 await page.evaluate(()=>{
  const {play:p,view:v}=creator
  p.frameMs=80
  while(p.elapsed<18000)p.step()
  v.shadows.play(p.casters)
  v.draw()
 })
 await click(188,54)
 await park()
 await page.waitForFunction(()=>!creator.play)
 assert.equal(await held(),key)
 await shot('returned')
 const exits={
  leave:[['outside',16,80],['back',483,236],['shelf',250,303],
   ['turn','F6'],['in',483,236],['colour','F7'],['hide',16,80]],
  left:[['hide',250,303]],
  below:[['hide',508,406]]
 }
 if(exits[action]){
  // A loose brick can travel off screen. F6 still rotates it there.
  // Escape followed by F4 must recover its last pose and colour.
  let hidden
  for(const [name,x,y] of [
   ['hover',483,236],...exits[action],['cancel','Escape'],['redo','F4']
  ]){
   if(typeof x==='string')await page.keyboard.press(x,{delay:202})
   else await page.mouse.move(x,y)
   await shot(name)
   const state=await page.evaluate(()=>{
    const {ed}=creator
    const b=ed.held?.next?.[0]??ed.model.at(-1)
    return [ed.model.length,ed.held?.next?.length??0,b.key,b.pos,b.rot,b.color]
   })
   if(name==='cancel')assert.deepEqual(state.slice(0,2),[89,0])
   else if(name==='redo')assert.deepEqual(state,[90,0,...hidden])
   else assert.deepEqual(state.slice(0,3),[89,1,key])
   if(name==='hide'){
    hidden=state.slice(2)
    const pose={leave:[[-89.5,41.6,181.5],3,1],left:[[13,0,123],0,undefined],below:[[72,0,98],0,undefined]}
    assert.deepEqual(hidden,[key,...pose[action]])
   }
  }
 }else if(action==='click'){
  await click(483,236)
  await shot('entered')
  await park()
  await shot('outside')
 }else{
  await page.mouse.move(483,236)
  await shot('hover')
 }
 if(!exits[action]){
  await page.mouse.move(491,241)
  await shot('moved')
  if(action==='move')await click(491,241)
  await page.mouse.move(483,254)
  await shot('next')
  await click(483,254)
 }
 await park()
 await shot('after')
 const state=await page.evaluate(()=>{
  const {ed}=creator
  const last=ed.model.at(-1)
  return [ed.model.length,last.key,last.pos,!!ed.held]
 })
 // All exports must use the first camera pass. Making a thumbnail
 // can change the next save's distant road visibility bit.
 await saveWorld(page,dest+'world.zip')
 for(const [x,y]of[[232,163],[153,369],[69,204],[69,348]])await click(x,y)
 await park()
 await page.waitForFunction(()=>!creator.panel.saving&&creator.panel.saved.world.length===1)
 await shot('saved')
 if(!exits[action])assert.deepEqual(state,[90,key,action==='click'?[64,0,144]:[65,0,151],false])
}

async function ownShelf(page,dest,scale){
 const point=(x,y)=>[Math.round(x*scale),Math.round(y*scale)]
 for(const [name,x,y] of saved){
  // SaveWorld runs before SavePic visits the 98 × 68 console. Take
  // each file at that point, before a future LoadWorld reassigns IDs.
  if(name.startsWith('save')&&!process.argv.includes('--own-delete')){
   await saveWorld(page,dest+'direct'+name.slice(4)+'.zip')
  }
  await page.mouse.click(...point(x,y),{delay:100})
  await page.mouse.move(...point(12,110))
  await page.waitForFunction(()=>!creator.panel.writing&&!creator.panel.saving&&[...document.images].every(img=>img.complete))
  await page.waitForTimeout(300)
  if(name.startsWith('save')){
   assert.equal(await page.evaluate(()=>creator.panel.saved.world.length),Number(name.slice(4)))
   assert.equal(await page.evaluate(()=>creator.panel.starts.myworlds),0)
  }
  await page.screenshot({path:dest+name+'.png'})
 }
 assert.equal(await page.evaluate(()=>creator.panel.starts.myworlds),0)
 if(process.argv.includes('--own-delete')){
  assert.equal(scale,1.28)
  for(const [name,x,y] of erase){
   await page.mouse.click(x,y,{delay:100})
   await page.mouse.move(15,141)
   await page.waitForFunction(()=>!creator.panel.saving&&!creator.ed.held?.lookup&&[...document.images].every(img=>img.complete))
   await page.waitForTimeout(300)
   const state=await page.evaluate(()=>[creator.panel.starts.myworlds,creator.panel.saved.world.length,creator.ed.held?.saved?.name??null,document.querySelector('#confirmation[open]')?.innerText])
   console.log(name,JSON.stringify(state))
   if(name==='ask')assert.deepEqual(state.slice(0,3),[2,6,null])
   if(name==='erase')assert.deepEqual(state.slice(0,3),[0,5,null])
   if(name==='away')assert.deepEqual(state.slice(0,3),[2,5,'World 2'])
   if(name==='dismiss')assert.deepEqual(state.slice(0,3),[2,5,null])
   await page.screenshot({path:dest+name+'.png'})
  }
  await page.reload({waitUntil:'networkidle'})
  await page.waitForFunction(()=>!!window.creator)
  assert.deepEqual(await page.evaluate(()=>creator.panel.saved.world.map(e=>e.name)),['World 1','World 2','World 3','World 5','World 6'])
  return
 }
 // Boot with only the shelf files, as the second Windows visit did.
 // In this disposable test profile pagehide also saves a camera, so
 // leave Creator before clearing the separate browser autosave.
 const url=page.url().replace('&camera=disc','')
 const blank=new URL('/restart-shelf',url).href
 await page.route(blank,r=>r.fulfill({contentType:'text/html',body:'<link rel="icon" href="data:,">'}),{times:1})
 await page.goto(blank)
 await page.evaluate(()=>localStorage.removeItem('creator-scene-2'))
 await page.goto(url,{waitUntil:'networkidle'})
 await page.waitForFunction(()=>!!window.creator)
 await page.evaluate(()=>creator.stopHelp())
 assert.equal(await page.evaluate(()=>!!creator.ed.restored),false)
 const click=name=>page.getByRole('button',{name,exact:true}).click({delay:100})
 await click('My Toy Box')
 await click('Saved worlds')
 assert.equal(await page.evaluate(()=>creator.saves.cards.world.length),6)
 for(let n=1;n<=6;n++){
  for(let i=3;i<n;i++)await click('Scroll down')
  await click('World '+n)
  await page.waitForFunction(()=>!!creator.ed.held?.saved)
  await page.mouse.move(...point(595,135))
  await page.waitForFunction(()=>!creator.ed.held)
  await page.mouse.click(...point(594,135),{delay:94})
  await page.mouse.move(...point(11,76))
  await saveWorld(page,dest+'save'+n+'.zip')
  await page.mouse.click(...point(69,348),{delay:94})
  await page.mouse.move(...point(11,72))
  await page.waitForFunction(m=>!creator.panel.saving&&creator.panel.saved.world.length===m,6+n)
  assert.equal(await page.evaluate(()=>creator.panel.starts.myworlds),0)
 }
}

async function middleButtons(page,dest){
 async function drag(button,x,y,x2,y2){
  await page.mouse.move(x,y)
  await page.mouse.down({button})
  await page.mouse.move(x2,y2)
  await page.mouse.up({button})
 }
 const snap=async key=>{
  await page.mouse.move(16,96)
  await page.waitForFunction(()=>[...document.images].every(im=>im.complete))
  await page.waitForTimeout(510)
  console.log(key,await page.evaluate(()=>{
   const {ed,play,panel}=creator
   return [panel.page,panel.first,panel.topic,ed.mode,!!play,document.querySelectorAll('.modes button').length]
  }))
  await page.screenshot({path:dest+key+'.png'})
 }
 const hit=async(key,x,y)=>{
  await page.mouse.click(x,y,{button:'middle',delay:85})
  await snap(key)
 }
 await drag('right',195,351,195,462)
 await snap('outside')
 await hit('box',195,351)
 await hit('bricks',82,445)
 await drag('middle',88,210,90,592)
 await snap('cross')
 await hit('topics',88,592)
 await hit('menu',295,207)
 await hit('choose',216,685)
 await hit('colour',167,719)
 await hit('close',216,685)
 await hit('play',315,65)
 await hit('build',243,65)
 await hit('settings',269,394)
 await hit('accept',941,398)
}

async function rightMenus(page,dest,scale){
 const hit=(x,y)=>page.mouse.click(Math.round(x*scale),Math.round(y*scale),{button:'right',delay:85})
 const state=()=>page.evaluate(()=>{
  const {play,panel,ed}=creator
  return [!!play,panel.page,panel.first,panel.topic,panel.savedTopic,ed.mode]
 })
 const open=[
  ['toy',153,269,'toy'],['category',68,349,'toy'],['page',69,167,'toy'],
  ['down',68,462,'toy'],['return',233,162,'main'],['own',154,364,'own'],
  ['models',67,273,'own'],['menu',233,162,'main'],['settings',208,313,'settings']
 ]
 for(const [name,x,y,mode]of open){
  await hit(x,y)
  await page.mouse.move(14,85)
  await page.waitForFunction(()=>[...document.images].every(im=>im.complete))
  await page.waitForTimeout(280)
  const values=await state()
  assert.equal(values[1],mode,name)
  if(name==='category')assert.equal(values[3],2)
  if(name==='models')assert.equal(values[4],1)
  if(name==='page'||name==='down')assert.equal(values[2],name==='page'?4:0)
  await page.screenshot({path:dest+name+'.png'})
 }
 // The guest's 3D window stopped repainting on exit from Settings,
 // but the recorded rocker and the two remaining forms still work.
 await hit(736,318)
 assert.equal((await state())[1],'main')
 await hit(246,53)
 assert.equal((await state())[0],true)
 await hit(194,55)
 assert.equal((await state())[0],false)
 await hit(169,535)
 assert.equal(await page.locator('.modes button').count(),5)
 await hit(129,567)
 assert.equal((await state())[5],'colour')
 await hit(169,535)
 assert.equal(await page.locator('.modes button').count(),0)
 // A help query uses the same secondary press. Its release must
 // not open the box behind the speech. After the second press stops
 // the explanation the third one goes through normally.
 await page.getByRole('button',{name:'Wizard help'}).click()
 await hit(153,269)
 assert.equal(await page.locator('.context-help').getAttribute('data-topic'),'10023')
 assert.equal((await state())[1],'main')
 await hit(153,269)
 assert.equal((await state())[1],'main')
 await hit(153,269)
 assert.equal((await state())[1],'toy')
 await hit(233,162)
 for(const button of ['right','middle']){
  await page.mouse.move(153,269)
  await page.mouse.down({button})
  await page.mouse.move(154,364)
  await page.mouse.up({button})
  assert.equal((await state())[1],'main')
 }
 await page.mouse.click(208,313,{button:'middle'})
 assert.equal((await state())[1],'settings')
 // Settings sizes this button from the decoded image. Opening it
 // and immediately sending the next coordinate can beat the decoder.
 await page.getByRole('button',{name:'Accept settings',exact:true}).waitFor({state:'visible'})
 await page.mouse.click(736,318,{button:'middle'})
 assert.equal((await state())[1],'main')
 console.log('Right-click menus, Play, advanced selection, spoken help and cancelled releases checked')
}

async function versionCheck(page,dest,scale){
 const version=page.getByRole('group',{name:'LEGO Media'})
 const hit=(x,y,button='left')=>page.mouse.click(Math.round(x*scale),Math.round(y*scale),{button,delay:85})
 async function snap(name,visible=false){
  await page.mouse.move(14,83)
  await page.waitForFunction(()=>[...document.images].every(im=>im.complete))
  await page.waitForTimeout(240)
  assert.equal(await version.count(),+visible,name)
  if(visible){
   assert.equal(await version.getByRole('button').count(),3)
   assert.equal(await version.getByRole('button',{name:'LEGO CREATOR V04.5'}).count(),1)
   assert.equal(await version.getByRole('button',{name:'7 September ,1998'}).count(),1)
  }
  await page.screenshot({path:dest+name+'.png'})
 }
 const show=async(y,name)=>{
  await page.keyboard.down('Shift')
  await hit(69,y,'right')
  await page.keyboard.up('Shift')
  await snap(name,true)
 }
 await hit(153,269)
 await snap('shelf')
 await hit(69,167,'right')
 await snap('plain')
 await show(167,'version')
 await hit(128,221)
 await snap('blank',true)
 await page.keyboard.press('Escape')
 await snap('escape',true)
 await hit(148,274)
 await snap('message')
 await show(462,'bottom')
 await hit(154,176)
 await snap('title')
 await show(167,'top')
 await hit(157,452)
 await snap('date')
 await hit(68,463)
 await snap('next')
 assert.equal(await page.evaluate(()=>creator.panel.first),0)
 // Shift alone has VB value 1. An additional modifier must not reveal it.
 for(const key of ['Alt','Control','Meta']){
  await page.keyboard.down('Shift')
  await page.keyboard.down(key)
  await hit(69,167,'right')
  await page.keyboard.up(key)
  await page.keyboard.up('Shift')
  assert.equal(await version.count(),0,key)
 }
 console.log('Toy Box version frame, both triggers and all three labels checked')
}

export async function captureShelf(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width,scale=width/800
 const routes={
  'middle-menu':['middle-menu',middleButtons],
  'right-menu':['right-menu',rightMenus,scale],
  version:['version',versionCheck,scale],
  'own-scroll':['my-box',ownShelf,scale],
  'own-delete':['my-box',ownShelf,scale],
  'return-shelf':['back-shelf',returnShelf,scale],
  'hand-tools':['hand-tools',pendingCommands,handtools],
  'hand-keys':['hand-keys',pendingCommands,handkeys],
  'hand-pass':['hand-pass',enterWhilePlaying,false],
  'hand-world':['hand-world',enterWhilePlaying,true],
  'hand-focus':['hand-focus',pendingCommands,handfocus],
  'hand-click':['hand-click',placeAfterPlay,'click'],
  'hand-move':['hand-move',placeAfterPlay,'move'],
  'hand-out':['hand-out',placeAfterPlay,'leave'],
  'hand-left':['hand-left',placeAfterPlay,'left'],
  'hand-below':['hand-below',placeAfterPlay,'below']
 }
 const pick=process.argv.includes('--shelf-pick')
 const option=Object.keys(routes).find(k=>process.argv.includes('--'+k))
 const [dir,run,argument]=routes[option]??[pick?'shelf-pick':'catalogue']
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+dir+'-'+width+'/'
 await mkdir(dest,{recursive:true})
 if(run)return run(page,dest,argument)
 for(const [name,x,y] of pick?picks:visits.slice(0,width===800?18:visits.length)){
  await page.mouse.click(Math.round(x*scale),Math.round(y*scale),{delay:85})
  await page.mouse.move(14*scale,88*scale)
  await page.waitForFunction(()=>[...document.images].every(im=>im.complete))
  await page.waitForTimeout(260)
  const state=await page.evaluate(()=>{
   const {panel}=creator
   return [panel.page,panel.topic,panel.first,panel.tagFirst,document.querySelector('.thumb')?.dataset.key]
  })
  console.log(name,JSON.stringify(state))
  if(!pick&&['worlds','again'].includes(name))assert.equal(state[4],'world/world_000')
  if(!pick&&name==='reopen')assert.deepEqual(state.slice(0,4),['toy',5,4,0])
  if(name==='models-again')assert.deepEqual(state.slice(0,4),['toy',1,0,0])
  if(name==='vehicles'||name==='last')assert.deepEqual(state.slice(0,4),pick?['toy',2,0,0]:['toy',4,4,4])
  if(pick&&['scroll','scroll-car','scroll-colour'].includes(name)){
   assert.equal(await page.locator('.thumb.chosen').count(),0)
   assert.equal(await page.locator('.thumb.framed').count(),1)
   if(name!=='scroll-colour')assert.ok(await page.evaluate(()=>!!creator.ed.held))
  }
  await page.screenshot({path:dest+name+'.png'})
 }
}
