import {switchRocker} from './rocker-check.mjs'
// Repeat the standard menu sequence and keep the exact control bounds
// alongside each frame so shifts can be localized to a VB5 form.
import {mkdir,readFile,writeFile} from 'node:fs/promises'
import assert from 'node:assert/strict'
import {pressCommand} from './keyboard-check.mjs'
import {placementPlan,placements,saveBeforeShelf,selectionSaves} from './desktop-build.mjs'
export {placementPlan,saveBeforeShelf}

function startOrbitBetweenTicks(){
 // SCL 157 samples the system clock, independently of the 25 Hz
 // display timer. Exercise the other Windows outcome with the first
 // elapsed time halfway through the interval, then every 40 ms.
 const view=creator.view,navigate=view.navigate
 view.navigate=function(...args){
  delete this.navigate
  const nav=navigate.apply(this,args),step=nav.step.bind(nav)
  nav.step=ms=>step(ms?ms-20:0)
  return nav
 }
}

async function repeatedTargets(page,engine){

 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'target-repeat/'
 await mkdir(dest,{recursive:true})
 const mouse=(x,y,button='left')=>page.mouse.click(x,y,{button,delay:85})
 const armed=()=>page.evaluate(()=>creator.ed.targeting)
 async function shot(name){
  await page.mouse.move(22,76)
  await page.waitForTimeout(260)
  await page.waitForFunction(()=>!creator.view.navigator)
  await page.waitForTimeout(320)
  const pose=await page.evaluate(()=>{
   const {view,ed}=creator
   return [ed.targeting,view.range,...view.focus,ed.selection.length]
  })
  console.log(name,pose)
  assert.equal(pose[0],false,name)
  assert.equal(pose.at(-1),0,name)
  if(name==='escape'||name==='truck')assert.equal(pose[1],15.9375,name)
  await page.screenshot({path:dest+name+'.png'})
 }
 for(const [name,x,y,b1,b2,button]of [
  ['truck',614,305,'left','left','left'],
  ['house',382,190,'right','right','right'],
  ['grass',532,336,'middle','left','left'],
  ['escape',614,305,'left']
 ]){
  for(const b of [b1,b2].filter(Boolean)){
   await mouse(658,446,b)
   await page.waitForTimeout(280)
   assert.equal(await armed(),true)
  }
  if(name==='escape'){
   await page.keyboard.press('Escape',{delay:185})
   assert(await armed(),'Escape leaves Target waiting for a pick')
  }
  await page.mouse.move(x,y)
  await page.waitForTimeout(300)
  await mouse(x,y,button)
  await shot(name)
  if(name==='escape'){
   await page.evaluate(()=>{
    const home=creator.home.bind(creator)
    window.homeClicks=0
    creator.home=()=>{homeClicks++;home()}
   })
   await page.keyboard.down('Control')
   await mouse(734,421)
   await page.keyboard.up('Control')
   await page.waitForFunction(()=>!creator.view.navigator)
   assert.deepEqual(await page.evaluate(()=>[homeClicks,creator.view.range]),[1,125])
   break
  }
  if(name==='house'){
   await page.evaluate(startOrbitBetweenTicks)
   await mouse(423,439)
   await shot('orbit')
   await page.keyboard.down('Shift')
   await mouse(734,421)
   await page.keyboard.up('Shift')
   await shot('shift')
  }else{
   await mouse(354,434)
   await shot(name==='truck'?'near':'zoom')
   await page.keyboard.press(name==='truck'?'Home':'F2',{delay:156})
   await shot(name==='truck'?'home':'reset')
  }
 }
}

export async function captureNavigation(page){
 const engine=page.context().browser().browserType().name()
 if(process.argv.includes('--repeat-target'))return repeatedTargets(page,engine)
 const targets=process.argv.includes('--desktop-target')
 const large=page.viewportSize().width===1024
 const early=process.argv.includes('--orbit-phase')
 const group=early?'early-orbit':targets?'targets':'navigation'
 const stride=Number(process.argv.find(s=>s.startsWith('--step-batch='))?.split('=')[1]||0)
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+group+(stride?'-batch'+stride:'')+(large?'-1024':'')+(process.argv.includes('--stored-eye')?'-disc':'')+'/'
 await mkdir(dest,{recursive:true})
 // A loaded browser can receive up to five ticks at once. Batch them
 // after release so the pointer duration and command stay the same.
 if(stride)await page.evaluate(async stride=>{
  const {FrameClock}=await import('/src/time.js')
  const original=FrameClock.prototype.consume
  FrameClock.prototype.consume=function(ms){
   const due=original.call(this,ms)
   return due&&creator.view.navigator&&!creator.view.navigator.held?stride:due
  }
 },stride)
 const aiming=[
  ['arm',658,446],['truck',614,305],['near',354,434],
  ['turn',423,439],['back',423,439,'right'],['home','Home'],
  ['next',658,446],['house',382,190],['orbit',423,439],['home-key','F2'],
  ['last',658,446],['grass',532,336],['zoom',354,434],
  ['around',423,439,'right'],['reset',734,421]
 ]
 for(const [name,u,v,button='left']of targets?aiming:[
  ['zoom',354,434],['out',354,459],['up',658,414],
  ['right',694,446],['down',660,480],['left',627,447],
  ['examine',423,439],['back',423,439,'right'],['home',734,421],
  ['target',658,446],['truck',614,305],['close',354,434],
  ['turn',423,439],['home-key','Home'],['far',354,459],
  ['f2','F2'],['clockwise',423,439,'right'],['twice',423,439,'right'],
  ['reset',734,421],
 ]){
  const [x,y]=large&&v?[Math.round(u*1.28),Math.round(v*1.28)]:[u,v]
  if(early&&name==='orbit')await page.evaluate(startOrbitBetweenTicks)
  if(targets&&await page.evaluate(()=>creator.ed.targeting)){
   await page.mouse.move(x,y,{steps:4})
   await page.waitForTimeout(320)
  }
  if(y)await page.mouse.click(x,y,{button,delay:85})
  else await page.keyboard.press(x,{delay:110})
  await page.waitForTimeout(280)
  await page.waitForFunction(()=>!creator.view.navigator)
  await page.waitForTimeout(320)
  const pose=await page.evaluate(()=>{
   creator.stopHelp()
   const {view,ed}=creator
   return [ed.targeting,...view.focus,view.range,view.azimuth,view.pitch].map(v=>typeof v==='number'?+v.toFixed(5):v)
  })
  assert.equal(pose[0],['arm','next','last','target'].includes(name),name)
  assert(pose.slice(1).every(Number.isFinite)&&pose[4]>=1.25,name)
  if(['home','home-key','f2','reset'].includes(name))assert.equal(pose[4],125,name)
  if(name==='truck')assert.equal(pose[4],15.9375)
  else if(name==='house')assert.equal(pose[4],26.2)
  else if(name==='grass')assert.equal(pose[4],12.5125)
  if(!early&&pose[0]){
   // frmViz flashes the crosshair every 100 ms. The reference was
   // taken on the OFF frame. Wait for a full transition into it.
   for(const state of ['ON','OFF'])await page.waitForFunction(s=>{
    const image=creator.targetButton.firstChild
    return image.complete&&image.src.includes('TARGET-'+s)
   },state)
  }
  if(!early||name==='orbit')await page.screenshot({path:dest+name+'.png'})
  if(early&&name==='orbit')return
  if(process.argv.includes('--measure-eye')){
   const reference=targets?{near:53,turn:57,house:83,orbit:87,around:116}:{examine:71,'home-key':104,far:109,f2:114,reset:131}
   if(reference[name]){
    const {comparePose}=await import('./desktop-pose.mjs')
    const guest=targets?(large?'aimhd':'targetcheck'):(large?'navhd':'navigation')
    await comparePose(page,guest+'/'+String(reference[name]).padStart(3,'0'))
   }
  }
 }
}

const vehiclePair=test=>['pairride','pairturn','pairmodel'].includes(test)
const dualLayout=test=>placements.includes(test)

export async function placementAction(page,test,width,event,u,v){
 if(event==='key')await page.keyboard.press(u,{delay:v||80})
 else if(event==='hold'||event==='release')await page.keyboard[event==='hold'?'down':'up'](u)
 else if(event==='down'||event==='up')await page.mouse[event]({button:u||'left'})
 else{
  const [x,y]=[u,v].map(n=>dualLayout(test)?Math.round(n*width/800):n)
  await page.mouse.move(x,y,{steps:event==='jump'?1:4})
  if(event==='click')await page.mouse.click(x,y,{delay:saveBeforeShelf(test)?218:dualLayout(test)?85:0})
 }
}

// Each guest sampled a different phase of the flashing Action button.
// Observe a complete transition and keep every pixel in the comparison.
export async function captureActionPhase(page,test,name,path){
 const small=page.viewportSize().width===800
 let on
 if(test==='painted'&&['shelf','models','model-saved','placed','again','face','worlds','world-saved'].includes(name)){
  on=['shelf','model-saved','again','face','worlds'].includes(name)
 }else if(test==='carry'&&['arrival','over','near','truck','turn','undo','redo','final','point','take'].includes(name)){
  on=['truck','turn','undo'].includes(name)||small&&['redo','final'].includes(name)
 }else if(test==='pairturn'&&['own','away','save','shelf'].includes(name)){
  on=!small&&name==='save'
 }else if(test==='pairmodel'&&['driver','fourth','four','road','world','end'].includes(name)){
  on=!['four','road'].includes(name)
 }else return false
 const lit=state=>[...document.images].some(i=>i.complete&&i.src.endsWith('_PROPERTY_'+(state?'ON':'OFF')+'.png'))
 for(let i=0;i<6;i++){
  await page.waitForFunction(lit,!on,{timeout:4000})
  await page.waitForFunction(lit,on,{timeout:4000})
  await page.screenshot({path})
  if(await page.evaluate(lit,on))return true
 }
 throw Error('Action lamp changed during capture of '+name)
}

// The selection order is the reverse of the clicks. Each driving
// script still owns a separate route, in walking then flying order.
async function checkVehicles(page,test,name,state){
 const [,ids,parts]=state
 const routes=await page.evaluate(()=>creator.guides.targets.map(b=>b.id))
 const figure=(count,id,expected,pos)=>{
  assert.equal(ids.length,count)
  assert.equal(ids[0],id)
  assert.deepEqual(routes,expected)
  if(pos)assert.deepEqual(parts[0].slice(0,4),pos)
 }
 if(name==='van')figure(14,6,[6])
 if(name==='pilot')figure(31,74,[72])
 if(test==='pairmodel'){
  if(['solo','own','models','first','one','more'].includes(name))figure(31,74,[72])
  if(['add','all','both','second','two','undo','single'].includes(name))figure(45,6,[6,72],[92.5,3.2,110.5,0])
  if(['rotate','third','three'].includes(name)){
   figure(45,6,[6,72],[117,3.2,151.5,3])
   assert.ok(parts.every(b=>b[3]===3))
  }
  if(['driver','fourth','four','road','world','end'].includes(name))figure(1,6,[6],[92.5,3.2,110.5,0])
 }else if(test==='pairride'){
  if(['heli','take','drag','undo'].includes(name))figure(45,74,[6,72],[85.5,33.2,168.5,0])
  if(['release','moved','redo','own','shelf'].includes(name))figure(45,74,[6,72],[74,33.2,170,0])
 }else{
  if(['combo','stay','back'].includes(name))figure(45,6,[6,72],[92.5,3.2,110.5,0])
  if(name==='rotate'){
   figure(45,6,[6,72],[117,3.2,151.5,3])
   assert.ok(parts.every(b=>b[3]===3))
  }
  if(['driver','pull','air','return','own','shelf'].includes(name))figure(1,6,[6],[92.5,3.2,110.5,0])
  if(name==='pull'&&page.viewportSize().width===1024){
   // At this pixel Windows reports the driver's arm to the cursor,
   // but the next queued secondary command hits the anonymous line.
   const values=await page.evaluate(()=>{
    const {view,ed,pointer}=creator
    const cursor=view.hit(pointer)
    return [cursor.object,cursor.face,view.hitList.lastFloorY,
     view.hit(pointer,[],'held').object??0,ed.rightObjects.get(cursor.brick.id)?.get(cursor.object)]
   })
   assert.deepEqual(values,[2292,17,446,0,false])
  }
  if(['free','park'].includes(name))figure(1,6,[],[92.5,12.8,110.5,0])
 }
 if(name==='shelf')assert.deepEqual(state.slice(4),[3,test==='pairride'?0:1])
}

// Hold a read-only Toy Box transaction for the screen Windows shows
// during a save. The writer naturally waits for it. This also works on
// the unmodified Finder build, without any game or clock test hooks.
export async function placeWithSave(page,test,width,name,event,x,y,dest,shot){
 await savePlacement(page,test,name,dest)
 const act=()=>placementAction(page,test,width,event,x,y)
 if(test!=='copybranch'||!['before','first','second','world','again'].includes(name))return act()
 const hold=await page.evaluateHandle(async()=>{
  const db=await new Promise((resolve,reject)=>{
   const request=indexedDB.open('creator-saves')
   request.onerror=()=>reject(request.error)
   request.onsuccess=()=>resolve(request.result)
  })
  const tx=db.transaction('cards')
  const cards=tx.objectStore('cards')
  const until=performance.now()+10000
  let active=true
  function read(){
   if(active&&performance.now()<until)cards.get('pending').onsuccess=read
  }
  tx.oncomplete=tx.onabort=()=>db.close()
  read()
  return ()=>{active=false}
 })
 try{
  await act()
  await page.waitForFunction(()=>document.querySelector('#panel').inert&&
   [...document.images].every(i=>i.complete)&&!document.querySelector('[data-pending]'))
  await shot('writing-'+name)
 }finally{
  await hold.evaluate(release=>release())
  await hold.dispose()
 }
 await page.waitForFunction(()=>!document.querySelector('#panel').inert)
}

export async function capturePlacement(page){
 const engine=page.context().browser().browserType().name()
 const test=process.argv.find(a=>a.startsWith('--place-run='))?.split('=')[1]??'place'
 const {width}=page.viewportSize()
 const both=dualLayout(test)
 const path=both?test+width+(process.argv.includes('--stored-eye')?'-disc':''):test==='place'?'placement':test
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+path+'/'
 await mkdir(dest,{recursive:true})
 for(const [name,,event,u,v]of placementPlan(test,width)){
  if(both&&name==='target')await page.evaluate(holdTargetLamp)
  // The first SaveWorld precedes SavePic. The small console changes
  // a distant detail bit, so capture the ZIP before visiting the shelf.
  await placeWithSave(page,test,width,name,event,u,v,dest,
   label=>page.screenshot({path:dest+label+'.png'}))
  if(both){
   if(name==='open')await page.waitForFunction(()=>creator.ed.current==='world/world_000')
   if(name==='target')await page.evaluate(()=>{blinkTarget();blinkTarget()})
   if(name==='far'&&test==='roadcopy')await page.evaluate(()=>blinkTarget())
   if(name==='aim')await page.waitForFunction(()=>!creator.view.navigator)
  }
  await page.waitForFunction(()=>[...document.images].every(img=>img.complete)&&!document.querySelector('[data-pending]'))
  // Master Controller's repeat gate is 350 ms. The matching Windows
  // clicks are several seconds apart, so do not merge Undo and Redo.
  await page.waitForTimeout(event==='key'||['copy','undo','redo'].includes(name)?530:both?390:245)
  const state=await page.evaluate(both=>{
   const {ed,panel}=creator
   const parts=both?ed.selected.map(b=>[...b.pos,b.rot,b.color]):ed.model.slice(89).map(b=>b.pos)
   return [panel.page,ed.selected.map(b=>b.id),parts,ed.held?.next?.[0]?.pos,ed.history.length,ed.future.length]
  },both)
  console.log(name,JSON.stringify(state))
  if(process.argv.includes('--pick-map')&&['hover','placed','held','second','over','link','truck'].includes(name)){
   const [x,y]=[u,v].map(n=>both?Math.round(n*width/800):n)
   console.log('Pick',JSON.stringify(await page.evaluate(([x,y])=>{
    const {view,ed}=creator
    const map=[]
    for(let j=y-3;j<=y+3;j++){
     const row=[]
     for(let i=x-3;i<=x+3;i++){
      const p=view.hit({clientX:i,clientY:j})
      row.push(p.object==null?'.':p.object+'-'+p.face)
     }
     map.push(row.join(' '))
    }
    return {map,hits:[...ed.hitObjects].map(([n,list])=>[n,...list])}
   },[x,y])))
  }
  if(vehiclePair(test))await checkVehicles(page,test,name,state)
  if(test==='copytrash'||test==='copybranch'){
   const trashed=test==='copytrash'
   if(!trashed&&['before','first','second','world','redoaim','redo','keyredo','back','real','again'].includes(name)){
    const history=await page.evaluate(()=>{
     const {ed,panel}=creator,redo=document.querySelector('button[title="Redo"]')
     return [ed.history.length,ed.future.length,panel.canUndo,!redo.disabled,
      !redo.firstChild.src.includes('DEADBUT'),ed.cleanFlag]
    })
    // Returning to the shelf can enable a Redo with an empty buffer.
    // Hover repaints it. Click still reaches the handler (FormSaved=0).
    const empty=['redoaim','redo','keyredo'].includes(name)
    const restored=['world','again'].includes(name)
    const changed=['before','back'].includes(name)
    const newer=name==='first'?2:3
    const entries=name==='before'?1:name==='back'?2:newer
    assert.deepEqual(history.slice(0,5),[entries,+changed,changed?3:1,
     changed||empty||restored,changed||restored],name+' history buttons')
    if(empty)assert.equal(history[5],name==='redoaim'?-1:0)
   }
   if(['undo','deleted','first','second','world'].includes(name)){
    const slots=await page.evaluate(()=>{
     const {ed}=creator
     return [ed.selected.map(b=>b.liveSlots),ed.detached.map(b=>b.liveSlots)]
    })
    if(name==='deleted')assert.deepEqual(slots,[[],[[0,1,2]]])
    else if(name==='undo')assert.deepEqual(slots,[[[0,1,2]],[[3,4,5]]])
    else{
     const first=name==='first'
     assert.deepEqual(slots,[[first===trashed?[3,4,5]:[6,7,8]],trashed?[[0,1,2]]:[]])
     assert.deepEqual(state[2][0].slice(0,3),[65,first?1.2:2.4,118])
    }
   }
  }
  if(test==='deleteafter'&&['deleted','after','over','redo','keyredo','back'].includes(name)){
   const tools=await page.evaluate(()=>{
    const enabled=title=>!document.querySelector('button[title="'+title+'"]').disabled
    return ['Turn','Copy','Trash','Building instructions','Undo','Redo'].map(enabled)
   })
   const active=name!=='deleted'
   assert.deepEqual(tools,[active,active,active,active,true,active])
   assert.equal(state[1].length,+(name==='back'))
   assert.deepEqual(state.slice(4),name==='back'?[1,1]:[2,0])
  }
  if(test==='solomodel'){
   const slot=['first','second','third','fourth'].indexOf(name)
   if(slot>=0){
    assert.deepEqual(state[2],[[65,slot<2?0:1.2,118,slot?3:0,slot===3?1:undefined]])
    assert.deepEqual(state.slice(4),[slot+1,0])
    assert.equal(await page.evaluate(()=>creator.panel.saved.models.length),slot+1)
   }
  }
  if(test==='arena'){
   const small=width===800
   if(name==='limit')assert.deepEqual(state[3],small?[75,0,395]:[73,0,394])
   if(name==='edge')assert.deepEqual(state[3],small?[73,0,399]:[72,0,397])
   // At 800, the first quarter turn would run into the far wall.
   // F6 continues to the first orientation that fits.
   if(['blocked-turn','forward'].includes(name))assert.deepEqual(state[2][0].slice(0,4),small?[73,0,399,1]:[74,0,395,2])
   if(['back-two','undo'].includes(name))assert.deepEqual(state[2],[small?[73,0,395,1,1]:[74,0,391,2,1]])
   if(['turn','redo','own'].includes(name))assert.deepEqual(state[2],[small?[75,0,393,0,1]:[72,0,393,1,1]])
  }
  if(test==='carry'){
   const small=width===800
   if(name==='lifted')assert.deepEqual(state[2][0].slice(0,3),small?[75.5,12.8,109.5]:[75,12.8,110])
   if(['high','carried','on-top','over','near'].includes(name)){
    const truck=name==='over'||name==='near'
    assert.equal(await page.evaluate(()=>creator.view.shadows.n),truck?62:13)
   }
   if(['truck','turn','undo','redo'].includes(name)){
    const turned=name==='turn'||name==='redo'
    assert.equal(state[2].length,13)
    assert.ok(state[2].every(b=>b[3]===(turned?3:0)))
   }
   if(name==='dropped'||name==='own'){
    assert.deepEqual(state[2][0].slice(0,3),[small?92:91,12.8,119])
    assert.deepEqual(state.slice(4),[6,0])
   }
  }
  if(test==='roadcopy'){
   const small=width===800
   const first=small?[60,0,349]:[59,0,318]
   const copy=small?[60,0,2149]:[59,0,350]
   const expected={
    place:[first,1,0],copy:small?[first,1,1]:[copy,2,0],
    redo:[copy,2,0],undo:[first,1,1],again:[copy,2,0]
   }[name]
   if(expected)assert.deepEqual([state[2][0].slice(0,3),state[4],state[5]],expected)
  }
  if(test==='puttwo'){
   const [pageName,,,preview]=state
   if(name==='held')assert.deepEqual(preview,[56,0,129])
   if(name==='undo')assert.equal(state[2].length,2)
   if(['copy','redo','own'].includes(name))assert.deepEqual(state[2],[[65,0,118],[56,0,129],[56,1.2,129]])
   if(name==='own')assert.equal(pageName,'own')
  }
  const path=dest+name+'.png'
  if(!await captureActionPhase(page,test,name,path))await page.screenshot({path})
  if(!saveBeforeShelf(test)&&name===(both?'shelf':'own'))await saveWorld(page,dest+'placed.zip')
 }
}

async function cameraWorld(page,width,dest){
 const file='analysis/frames/camera-800/scene.zip'
 if(process.argv.includes('--prepare-camera')){
  assert.equal(width,800)
  await page.evaluate(async()=>{
   const {make,world}=await import('/src/data.js')
   const model=world('world/world_000')
   // A manually operated camera surrounded by stationary landmarks.
   // No moving pieces, lamps, audio triggers or random delays.
   model.push({...make('action/010_camera',[75,0,120]),changes:{Mode:0}})
   for(const [x,z,h,c]of [[69,101,5,2],[77,98,2,1],[79,106,3,0],[72,111,1,4],[77,141,4,3],[62,137,6,0]]){
    for(let i=0;i<h;i++)model.push({...make('bricks/00020203_l300300',[x,1.2*i,z]),color:(i+c)%5})
   }
   for(const [x,z]of [[58,82],[91,102],[49,121],[72,155]]){
    model.push(make('bricks/20050519_l347100',[x,0,z]))
   }
   creator.ed.commit(model,[])
  })
  await page.waitForTimeout(300)
  await page.screenshot({path:dest+'before.png'})
  await saveWorld(page,file)
  return
 }
 await enterSavedWorld(page,file)
 await page.waitForTimeout(430)
 await page.screenshot({path:dest+'open.png'})
}

// Keep local saves on their own path. Reload the page before picking the
// first card so the test starts from the browser's persisted copy.
export async function openLocalWorld(page){
 const press=(x,y)=>page.mouse.click(x,y,{delay:86})
 await page.mouse.move(11,75)
 await page.waitForTimeout(480)
 await press(153,369)
 await press(69,348)
 await page.waitForFunction(()=>!creator.panel.writing&&creator.panel.saved.world.length)
 await page.evaluate(()=>creator.ed.store())
 await page.reload({waitUntil:'networkidle'})
 await page.waitForFunction(()=>window.creator?.ed)
 await page.evaluate(()=>creator.stopHelp())
 await press(153,369)
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 await click('World 1')
 await page.waitForFunction(()=>creator.ed.held?.saved)
 await page.mouse.move(595,135)
 await page.waitForFunction(()=>!creator.ed.held)
 await press(594,135)
 await click('Main menu')
}

export async function enterSavedWorld(page,file,{home=true}={}){
 const width=page.viewportSize().width
 const press=(x,y)=>page.mouse.click(Math.round(x*width/800),Math.round(y*width/800),{delay:85})
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 await page.keyboard.press('?')
 const pick=page.waitForEvent('filechooser')
 await click('Add to My Toy Box')
 await (await pick).setFiles(file)
 await click('World 1')
 await page.waitForFunction(()=>creator.ed.held?.saved)
 await page.mouse.move(595*width/800,135*width/800)
 await page.waitForFunction(()=>!creator.ed.held)
 await press(594,135)
 if(home)await click('Main menu')
 await page.mouse.move(11,75)
}

export async function captureTower(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width,scale=width/800
 const fixed=process.argv.includes('--desktop-camera')
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+(fixed?'camera-':'tower-')+width+(process.argv.includes('--stored-eye')?'-disc':'')+'/'
 await mkdir(dest,{recursive:true})
 const scenes=JSON.parse(await readFile(new URL('desktop-tower.json',import.meta.url)))
 // PDA cards keep their native 97 by 68 pixel size on both screens.
 const at=(x,y)=>[Math.round(x*scale),width===1024&&y===437?522:Math.round(y*scale)]
 if(fixed){
  await cameraWorld(page,width,dest)
  if(process.argv.includes('--prepare-camera'))return
 }else for(const [x,y,move] of [[152,274],[237,418],[237,418],[158,437],[552,254,true],[11,68,true],[235,166],[11,70,true]]){
  await page.mouse.move(...at(x,y),{steps:4})
  if(!move)await page.mouse.click(...at(x,y),{delay:85})
  if(x===552)await page.waitForFunction(()=>creator.ed.current==='world/world_005')
  await page.waitForTimeout(340)
 }
 const measure=process.argv.includes('--measure-motion')
 const {holdPlay,advancePlay,measureMotion,captureFade}=await import('./desktop-motion.mjs')
 if(!fixed)await holdPlay(page,width===800?64:72)
 for(const [name,,x,y,panel,mode] of scenes){
  const fade=name==='night-track'||name==='sun'
  if(fade)await page.evaluate(()=>{creator.play.paused=true})
  await page.mouse.click(...at(x,y),{delay:85})
  await page.mouse.move(...at(11,75))
  await page.waitForFunction(expected=>creator.panel.page===expected,panel)
  if(measure){
   await measureMotion(page,width===800?'towercam':'towerlarge',[61,62,63,64])
   return
  }
  if(name==='run'&&!fixed){
   // The two flashing lights, barrier beacon, flags and dish use
   // different timers. The first 40 frames take 50 ms each in this
   // reconstruction. That adds 400 ms to the remaining 40 ms ticks.
   await page.evaluate(()=>{creator.play.frameMs=50})
   await advancePlay(page,40)
   await page.evaluate(()=>{creator.play.frameMs=40})
   const ticks=width===800?[94,152,239]:[221]
   for(const tick of ticks){
    await advancePlay(page,tick+10)
    await page.screenshot({path:dest+'tick-'+tick+'.png'})
   }
   if(process.argv.includes('--tower-ticks'))return
   await page.evaluate(()=>{creator.play.paused=false})
  }
  if(fade)await captureFade(page,dest,name==='night-track',fixed)
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(780)
  const status=await page.evaluate(()=>{
   const {play:p,panel}=creator
   return [!!p,panel.page,p?.subject?p.mode:0,p?.monitors?.length||0,p?.daylight.props.level]
  })
  console.log(name,status)
  assert.deepEqual(status.slice(0,3),[name!=='build',panel,mode],name)
  if(panel==='views')assert.equal(status[3],2)
  await page.screenshot({path:dest+name+'.png'})
 }
}

export function stockActions(index){
 const scroll=Array.from({length:Math.max(0,index-3)},(_,i)=>['scroll'+(i+1),237,418])
 return [['box',152,274],...scroll,['pending',158,197+80*Math.min(index,3)],['enter',552,254],['opened',11,68],
  ['menu',235,166],['own',153,369],['shelf',11,72],['save',69,348],['away',11,75]]
}

// Use the actual upper Toy Box, including row scrolling and the
// move into the world that commits the pending selection.
export async function enterSample(page,index){
 const width=page.viewportSize().width
 const at=(x,y)=>[Math.round(x*width/800),width===1024&&y===437?522:Math.round(y*width/800)]
 for(const [name,x,y]of stockActions(index)){
  await page.mouse.move(...at(x,y),{steps:4})
  if(!['enter','opened'].includes(name))await page.mouse.click(...at(x,y),{delay:85})
  if(name==='enter')await page.waitForFunction(n=>creator.ed.current==='world/world_00'+n,index)
  if(name==='menu')break
 }
 await page.mouse.move(1,1)
 await page.waitForFunction(()=>creator.panel.page==='main'&&[...document.images].every(i=>i.complete))
}

export async function captureStock(page,index){
 assert(Number.isInteger(index)&&index>=0&&index<10)
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'stock'+index+(process.argv.includes('--stored-eye')?'-disc':'')+'/'
 await mkdir(dest,{recursive:true})
 for(const [name,x,y]of stockActions(index)){
  await page.mouse.move(x,y,{steps:4})
  if(!['enter','opened','shelf','away'].includes(name))await page.mouse.click(x,y,{delay:85})
  if(name==='enter')await page.waitForFunction(n=>creator.ed.current==='world/world_00'+n,index)
  if(name==='away')await page.waitForFunction(()=>!creator.panel.writing&&creator.panel.saved.world.length>0,null,{timeout:15000})
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(380)
  await page.screenshot({path:dest+name+'.png'})
  if(name==='shelf')await saveWorld(page,dest+'world.zip')
 }
 console.log('World',index,await page.evaluate(()=>[creator.ed.current,creator.ed.model.length,creator.ed.editable.length]))
}

export async function captureCharges(page){
 const single=process.argv.includes('--single')
 const scene=single?'single-charge':'charges'
 const wide=page.viewportSize().width===1024
 const unlit=process.argv.includes('--unlit')
 const direct=process.argv.includes('--direct')
 const engine=page.context().browser().browserType().name()
 const disc=process.argv.includes('--stored-eye')
 const target=unlit?'unlit':direct?'chargepoint':scene+(wide?'-1024':'')
 const folder='analysis/frames/'+(engine==='chromium'?'':engine+'/')+target+(disc?'-disc':'')+'/'
 await mkdir(folder,{recursive:true})
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 async function shot(name){
  await page.mouse.move(8,7)
  await page.waitForFunction(()=>[...document.images].every(img=>img.complete))
  await page.waitForTimeout(270)
  await page.screenshot({path:folder+name+'.png'})
 }
 if(process.argv.includes('--prepare-charges')){
  await page.evaluate(async single=>{
   const {world,make}=await import('/src/data.js')
   const mines=Array.from({length:8},(_,color)=>({...make('action/990_destructa',[27*color,0,120]),color}))
   const tower=Array.from({length:5},(_,i)=>({...make('bricks/00020203_l300300',[81,.4+1.2*i,120]),color:[2,0,1,3,4][i]}))
   const model=single?[mines[3]]:[...mines,...tower]
   creator.ed.commit([...world('world/world_000'),...model],[])
  },single)
  await shot('before')
  await saveWorld(page,folder+'scene.zip')
  return
 }
 await page.keyboard.press('?')
 const pick=page.waitForEvent('filechooser')
 await click('Add to My Toy Box')
 await (await pick).setFiles('analysis/frames/'+scene+'/scene.zip')
 await click('World 1')
 await page.waitForFunction(()=>creator.ed.held?.saved)
 await page.mouse.move(...(wide?[762,173]:[595,135]))
 await page.waitForFunction(()=>!creator.ed.held)
 await page.mouse.click(...(wide?[760,173]:[594,135]),{delay:90})
 await click('Main menu')
 await shot('opened')
 await switchRocker(page)
 await shot('play')
 if(!unlit){
  if(direct)await page.mouse.click(552,316,{delay:85})
  else{
   await click('Detonators')
   await shot('panel')
   await click('Explode Green')
  }
  await page.waitForFunction(()=>creator.play.explosives.counters[24]===0)
  // The last piece may take several seconds to leave the scene.
  // Wait for the game to return all the spinning parents to stock.
  await page.waitForFunction(()=>!creator.play.explosives.fragments.active.length,null,{timeout:18000})
  await shot('exploded')
  if(!direct){
   await click('Main menu')
   if(single&&disc)await shot('closed')
  }
 }
 await switchRocker(page)
 await shot('build')
 const fields=await page.evaluate(()=>creator.ed.editable.map(b=>b.playFields||null))
 assert.equal(fields.length,single?1:13)
 assert(fields.every(f=>!f?.EXPLODE))
 await saveWorld(page,folder+'after.zip')
}

export async function captureSettings(page){
 const engine=page.context().browser().browserType().name()
 const {width}=page.viewportSize()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'sliders-'+width+'/'
 await mkdir(dest,{recursive:true})
 const point=(x,y)=>[Math.round(x*width/800),Math.round(y*width/800)]
 const values=[]
 for(const [label,x,y] of [
  ['play',246,53],['build',194,55],['settings',208,313],
  ['decrease',406,365],['detail',493,365],['slow',606,365],
  ['increase',700,365],['drag',606,365],['accept',731,311],
  ['reopen',208,313],['low',420,366],['fast',685,364],
  ['done',736,314],['home','F2']
 ]){
  if(label==='drag'){
   await page.mouse.move(...point(x,y))
   await page.mouse.down()
   await page.mouse.move(...point(673,365),{steps:4})
   await page.mouse.up()
  }else if(typeof x==='string')await pressCommand(page,x)
  else if(label==='decrease'||label==='increase'){
   // The first Windows press delivered one Timer1 event and the
   // second delivered three. Replay those steps without relying on
   // identical wall-clock timing across the guest and three browsers.
   const n=label==='decrease'?1:3
   for(let i=0;i<n;i++)await page.mouse.click(...point(x,y))
  }else await page.mouse.click(...point(x,y),{delay:85})
  await page.mouse.move(11,106)
  await page.waitForTimeout(label==='home'?1300:420)
  if(label==='play')continue
  const state=await page.evaluate(()=>[creator.detail,creator.speed,creator.panel.page])
  values.push([label,...state])
  await page.screenshot({path:dest+label+'.png'})
 }
 console.log(width,JSON.stringify(values))
 const pick=key=>values.find(row=>row[0]===key).slice(1,3)
 assert.deepEqual(pick('decrease'),[49,80])
 assert.deepEqual(pick('detail'),pick('decrease'))
 assert.deepEqual(pick('slow'),pick('decrease'))
 assert.deepEqual(pick('drag'),[49,width===800?87:75])
 for(const name of ['accept','reopen','low','fast','done'])assert.deepEqual(pick(name),pick('drag'))
 await writeFile(dest+'values.json',JSON.stringify(values))
}

async function savePlacement(page,test,name,dest){
 if((test==='copybranch'||test==='deleteafter')&&name==='before')await saveWorld(page,dest+'before-world.zip')
 if(test==='deleteafter'&&name==='after')await saveWorld(page,dest+'world.zip')
 if(selectionSaves(test)){
  if(test==='copybranch'&&name==='again')await saveWorld(page,dest+'world-again.zip')
  const slot=['first','second','third','fourth'].indexOf(name)+1
  if(slot)await saveWorld(page,dest+'snapshot'+slot+'.zip',true)
  if(name==='world')await saveWorld(page,dest+'world.zip')
 }else if(vehiclePair(test)&&name==='save')await saveWorld(page,dest+'placed.zip')
}

export async function saveWorld(page,path,selection=false){
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 await page.keyboard.press('?')
 await click('Save to file')
 // The first export loads templates and writes a real download. Allow
 // for browser file handling without changing the input or frame timing.
 const download=page.waitForEvent('download',{timeout:15000})
 await click(selection?'Selection with preview (.zip)':'World with preview (.zip)')
 const zip=await download
 assert.match(zip.suggestedFilename(),selection?/^m\d{14}\.zip$/:/^w\d{14}\.zip$/)
 await zip.saveAs(path)
 await zip.delete()
}

export async function captureReturn(page){
 const engine=page.context().browser().browserType().name()
 const dir='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'reopen-play/'
 await mkdir(dir,{recursive:true})
 await page.mouse.move(17,83)
 // The PC clock started the first car and left the other three waiting.
 // Use one reproducible stream and let the actual SCL control all four.
 const state=await page.evaluate(async()=>{
  const {scriptRandom}=await import('/src/random.js')
  scriptRandom.seed(1323528)
  const {ed}=creator
  creator.switch()
  const {play}=creator
  cancelAnimationFrame(play.frame)
  for(let i=0;i<80;i++)play.step()
  creator.switch()
  await ed.store()
  return [ed.model.length,ed.dirty,ed.savedPieces.filter(b=>b.resumed!=null).length]
 })
 assert.deepEqual(state,[89,false,1])
 await page.waitForTimeout(400)
 await page.screenshot({path:dir+'back.png'})
 await saveWorld(page,dir+'resaved.zip')
 await page.reload({waitUntil:'networkidle'})
 await page.waitForFunction(()=>window.creator?.ed?.restored)
 await page.mouse.move(17,83)
 await page.waitForTimeout(400)
 await page.screenshot({path:dir+'restored.png'})
 assert.deepEqual(await page.evaluate(()=>{
  const {ed}=creator
  return [ed.model.length,ed.dirty,ed.savedPieces.filter(b=>b.resumed!=null).length]
 }),state)
 await saveWorld(page,dir+'restored.zip')
}

// Switch twice, edit the truck, return with a selection and check the
// original undo branch. Reading ed.selected here would itself call Unlink.
export async function captureRepeat(page){
 const engine=page.context().browser().browserType().name()
 const dir='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'repeat-play/'
 await mkdir(dir,{recursive:true})
 async function shot(label){
  await page.mouse.move(16,84)
  await page.waitForTimeout(470)
  await page.screenshot({path:dir+label+'.png'})
  const state=await page.evaluate(()=>{
   const {ed}=creator
   return [ed.selection.length,ed.history.length,ed.future.length,ed.model.length]
  })
  console.log(label,...state)
 }
 async function trip(label){
  if(label==='first')await page.evaluate(async()=>{
   const {scriptRandom}=await import('/src/random.js')
   scriptRandom.seed(1323528)
  })
  await switchRocker(page)
  if(label==='first')await page.evaluate(()=>{
   const {play}=creator
   cancelAnimationFrame(play.frame)
   while(play.elapsed<3200)play.step()
  })
  else await page.waitForTimeout(600)
  await switchRocker(page)
  await shot(label)
 }
 await trip('first')
 await trip('second')
 await page.mouse.click(614,305,{delay:85})
 await shot('select')
 await pressCommand(page,'F7')
 await shot('paint')
 await trip('return')
 for(const [key,label]of [['F3','undo'],['F4','redo'],['F3','again']]){
  await pressCommand(page,key)
  await shot(label)
 }
 await page.mouse.click(514,335,{delay:85})
 await shot('clear')
 await saveWorld(page,dir+'saved.zip')
}

// The Mac shortcuts share the PC actions. Run the same recordings
// with browser keyboard events for Command and keep separate captures.
const macEdits=process.argv.includes('--mac-edits')
const editKey=key=>macEdits?({
 Control:'Meta','Control+ArrowRight':'Meta+ArrowRight',F3:'Meta+z',F4:'Meta+Shift+z'
}[key]??key):key

export async function captureReopened(page,truck){
 const engine=page.context().browser().browserType().name()
 const folder='analysis/frames/'+(engine==='chromium'?'':engine+'/')
 const multiple=truck&&process.argv.includes('--desktop-multiple')
 const studs=process.argv.includes('--desktop-studs')
 const width=page.viewportSize().width
 const large=width===1024
 // Keep each command, frame folder and replay together. All the
 // stack recordings open the same saved world from My Toy Box.
 const route=!truck&&[
  ['--desktop-instruction-keys','instruction-keys-'+width,captureInstructionKeys],
  ['--desktop-instructions',large?'instructions-1024-16':'instructions',captureInstructions],
  ['--desktop-static-play','static-play',captureStaticPlay],
  ['--desktop-pin',studs?'studs':'pins',(page,shot)=>capturePins(page,shot,studs)],
  ['--desktop-key-timing','key-timing',captureKeyTiming],
  ['--desktop-key-change','key-change',captureChangeKeys],
  ['--desktop-key-motion','key-motion',captureKeyMotion],
  ['--desktop-key-paint','key-paint',capturePaintMove],
  ['--copy-priority','key-priority-'+width,captureCopyPriority],
  ['--copy-stack',large?'copy-stack-1024':'copy-stack',stackRepeatCheck],
  ['--desktop-modifiers','key-modifiers',captureModifierKeys],
  ['--desktop-overlap','key-overlap',captureOverlappingKeys],
  ['--desktop-drag','drag',captureDrag],
  ['--desktop-stacklock','stacklock',(p,s)=>captureMouse(p,s,'stacklock')],
  ['--desktop-stackshift','stackshift',(p,s)=>captureMouse(p,s,'stackshift')],
  ['--desktop-buttons','stackbuttons',(p,s)=>captureMouse(p,s,'stackbuttons')],
  ['--desktop-target-keys','target-keys',captureTargetKeys],
  ['--desktop-right-edits','right-edits',captureRightEdits],
  ['--desktop-advanced','advanced-'+width,captureAdvancedReturn],
  ['--desktop-climb','climb',captureClimb]
 ].find(([option])=>process.argv.includes(option))
 const scenario=route?route[1]:multiple?'multiple':truck?'reopen-truck':'reopen-stack'
 if(macEdits)assert(['multiple','climb','stacklock','instruction-keys-1024'].includes(scenario),scenario)
 const dest=folder+(macEdits?'mac/':'')+scenario+'/'
 const archive=folder+(truck?'vehicle-800-32/glass.zip':'combined/combined.zip')
 await mkdir(dest,{recursive:true})
 const button=name=>page.getByRole('button',{name,exact:true})
 const click=name=>button(name).click()
 async function shot(label,keepPointer=false){
  if(!keepPointer)await page.mouse.move(1,1)
  await page.waitForTimeout(510)
  await page.evaluate(async()=>{
   creator.stopHelp()
   await Promise.all([...document.images].filter(x=>x.src).map(x=>x.decode()))
  })
  await page.screenshot({path:dest+label+'.png'})
 }
 await page.keyboard.press('?')
 const pick=page.waitForEvent('filechooser')
 await click('Add to My Toy Box')
 await (await pick).setFiles(archive)
 // Let the browser finish reading the archive, saving both files and
 // repainting the shelf before measuring the next user interaction.
 await button('World 1').waitFor({timeout:15000})
 await shot('shelf')
 await click('World 1')
 await page.waitForFunction(()=>creator.ed.held?.saved)
 await page.mouse.move(...(large?[762,173]:[595,135]))
 await page.waitForFunction(()=>!creator.ed.held)
 await page.mouse.click(...(large?[760,173]:[594,135]),{delay:90})
 const size=()=>page.evaluate(()=>creator.ed.model.length)
 const expected=await size()
 if(truck)assert.equal(expected,89)
 else assert.equal(await page.evaluate(()=>creator.ed.editable.length),4)
 await shot('opened')
 if(truck){
  await page.mouse.move(577,145)
  await page.mouse.click(581,160,{delay:90})
  await page.mouse.move(597,133)
  await shot('road')
 }
 await click('Main menu')
 await shot('menu')
 if(route)return route[2](page,shot,large)
 await click('My Toy Box')
 await shot('back')
 // SaveWorld precedes SavePic. Its 98 x 68 camera visits additional
 // distance chains, so writing the first file AFTER the picture would
 // actually test the second generation of the visibility bits.
 if(!multiple)await saveWorld(page,dest+'resaved.zip')
 await click('Save')
 await page.waitForFunction(()=>creator.panel.saved.world.length===2)
 await shot('saved')
 if(multiple){
  await saveWorld(page,dest+'resaved.zip')
  await click('Save')
  await page.waitForFunction(()=>creator.panel.saved.world.length===3)
  await shot('twice')
 }
 await click('Main menu')
 await shot('return')
 await page.mouse.click(...(truck?[614,305]:[561,326]),{delay:85})
 await shot('select')
 assert.equal(await page.evaluate(()=>creator.ed.selection.length),1)
 if(multiple){
  await page.keyboard.down(editKey('Control'))
  await page.mouse.click(581,160,{delay:85})
  await page.keyboard.up(editKey('Control'))
  await page.mouse.move(597,133)
  await shot('multi')
  const selection=()=>page.evaluate(()=>[creator.ed.selection.length,creator.ed.model.length])
  assert.deepEqual(await selection(),[2,expected])
  await pressCommand(page,'F8')
  await shot('copy')
  assert.deepEqual(await selection(),[2,expected+2])
  await pressCommand(page,editKey('F3'))
  await shot('undo')
  assert.deepEqual(await selection(),[2,expected])
  console.log(editKey('Control'),'click, Copy and Undo retained both selected objects')
  return
 }
 await pressCommand(page,truck?'F7':'F8')
 await shot(truck?'colour':'copy')
 assert.equal(await size(),truck?expected:expected+1)
 await pressCommand(page,truck?'F6':'F3')
 await shot(truck?'turn':'undo')
 assert.equal(await size(),expected)
 console.log('Reopened',archive,'and edited',expected,'pieces')
}

async function capturePins(page,shot,close){
 const from=[562,322],to=[517,306]
 const expected=close?{
  pin4:[2,2],release:[2,0],ground:[2,2],place:[3,2],done:[3,0],undo:[2,0],redo:[3,0]
 }:{
  pin:[1,2],blocked:[2,2],align:[2,2],join:[3,1],release:[3,0],undo:[2,0],redo:[3,0],
  second:[4,2],move:[4,1],try:[4,1],last:[4,0],restore:[3,0]
 }
 const capture=async name=>{
  await shot(name,true)
  if(!expected[name])return
  const state=await page.evaluate(()=>{
   const {ed,view}=creator
   return [ed.history.length,view.pinGroup.children.length,ed.selected[0].pos,ed.marker?.vm.locals[5]]
  })
  assert.deepEqual(state.slice(0,2),expected[name],name)
  const joined=!close&&['join','release','redo','restore'].includes(name)
  const base=!close&&['second','move','try','last'].includes(name)
  assert.deepEqual(state[2],joined?[74,2.4,121]:[83,base?0:1.2,116],name)
  if(name==='align'||name==='blocked')assert.equal(state[3],Number(name==='align'))
 }
 const move=(x,y)=>page.mouse.move(x,y,{steps:4})
 const click=(x,y)=>page.mouse.click(x,y,{delay:85})
 if(close){
  await click(658,446)
  await move(...from)
  await page.waitForTimeout(320)
  await click(...from)
  await page.waitForFunction(()=>!creator.view.navigator)
  await capture('close')
  const points=await page.evaluate(()=>[[83.5,2.4,116.5],[84.5,2.4,117.5],[84.5,1.2,119.5],[84.5,1.2,118.5],[86,0,119]].map(p=>Object.values(creator.view.project(p)).map(Math.round)))
  assert.deepEqual(points,[[504,195],[536,183],[533,193],[534,203],[571,226]])
  await click(...points[0])
  await capture('pick')
  await page.keyboard.down('Shift')
  await capture('hover')
  for(const [i,pos]of points.entries()){
   await move(...pos)
   await capture('above'+i)
   await click(...pos)
   await capture('pin'+i)
  }
  await page.keyboard.up('Shift')
  await capture('release')
  await move(506,183)
  await page.keyboard.down('Shift')
  await move(623,293)
  await capture('ground')
  await click(623,293)
  await capture('place')
  await page.keyboard.up('Shift')
  await capture('done')
  await pressCommand(page,'F3')
  await capture('undo')
  await pressCommand(page,'F4')
  return capture('redo')
 }
 await click(...from)
 await capture('pick')
 await page.keyboard.down('Shift')
 await capture('hover')
 await click(...from)
 await capture('pin')
 await move(541,299)
 await capture('out')
 await move(...to)
 await capture('other')
 await click(...to)
 await capture('blocked')
 await move(517,305)
 await capture('align')
 await click(517,305)
 await capture('join')
 await page.keyboard.up('Shift')
 await move(506,250)
 await capture('release')
 await pressCommand(page,'F3')
 await capture('undo')
 await pressCommand(page,'F4')
 await capture('redo')
 await move(562,322)
 await click(562,322)
 await capture('another')
 await page.keyboard.down('Shift')
 await click(562,322)
 await capture('second')
 await move(516,305)
 await capture('move')
 await click(516,305)
 await capture('try')
 await page.keyboard.up('Shift')
 await move(410,193)
 await capture('last')
 await pressCommand(page,'F3')
 await capture('restore')
}

async function captureStaticPlay(page,shot){
 for(const [name,x,y,level]of [
  ['day',245,57,0],['night',291,524,200],['sun',321,524,0],
  ['detonators',399,535],['stay',255,56],['replay',255,56],
  ['settings',212,303],['inside',540,363],['escape','Escape'],['end',255,56]
 ]){
  if(y)await page.mouse.click(x,y,{delay:85})
  else await page.keyboard.press(x,{delay:120})
  await page.mouse.move(1,1)
  if(level!==undefined){
   await page.waitForFunction(expected=>creator.play?.daylight.props.level===expected,level,{timeout:60000})
  }
  await shot(name)
  const status=await page.evaluate(()=>[!!creator.play,creator.panel.page,creator.daylight.props.level])
  const settings=['settings','inside','escape','end'].includes(name)
  assert.deepEqual(status,[true,settings?'settings':'main',name==='night'?200:0],name)
 }
}

// F5 and F8 write one marker. F8 has the higher scan. The extended
// Delete key, on the other hand, wins over F8 and Insert. The repeat
// deadline for Delete is shared with Copy.
async function captureCopyPriority(page,shot,large){
 const {keyboard}=page
 const scale=n=>Math.round(n*(large?1.28:1))
 const hit=(x,y)=>page.mouse.click(scale(x),scale(y),{delay:85})
 await hit(562,323)
 await shot('pick')
 await pressCommand(page,'Delete')
 await shot('remove')
 await hit(562,326)
 await shot('ready')
 const start=await page.evaluate(()=>creator.ed.history.length)
 const check=async(label,n)=>{
  await shot(label)
  const offset=await page.evaluate(()=>creator.ed.history.length)
  assert.equal(offset-start,n,label)
 }
 await keyboard.down('F8')
 await keyboard.press('F5')
 await keyboard.up('F8')
 await check('copy',1)
 await pressCommand(page,'F3')
 await check('back',0)
 const key=large?'F8':'Insert'
 await page.evaluate(()=>{
  const {audio}=creator,original=audio.pair
  window.emptyDeletes=0
  audio.pair=function(name,...args){
   if(name==='B0005')window.emptyDeletes++
   return original.call(this,name,...args)
  }
 })
 await keyboard.down(key)
 await keyboard.down('Delete')
 await page.waitForFunction(n=>creator.ed.history.length===n,start+2)
 await keyboard.up(key)
 // keypriority2 reaches the next Delete deadline with no selection.
 // Script 913 plays B0005 twice in stereo and leaves history alone.
 if(large)await page.waitForFunction(()=>window.emptyDeletes>0)
 await keyboard.up('Delete')
 assert.equal(await page.evaluate(()=>window.emptyDeletes),large?1:0)
 await check('delete',2)
 for(const [op,label,n] of [['F3','undo-delete',1],['F3','undo-copy',0],['F4','redo-copy',1],['F4','redo-delete',2],['F3','undo-last',1]]){
  await pressCommand(page,op)
  await check(label,n)
 }
}

// Hold F8 well beyond the second repeat, then hold F3 for the same
// number of edits. Run on the same stack used by the Windows tests.
// Keep these timings outside the original-screen comparison.
async function stackRepeatCheck(page){
 const click=(x,y)=>page.mouse.click(Math.round(x*page.viewportSize().width/800),Math.round(y*page.viewportSize().width/800))
 await click(562,323)
 await pressCommand(page,'Delete')
 await click(562,326)
 await page.mouse.move(1,1)
 const before=await page.evaluate(()=>{
  const {ed}=creator
  window.beforeCopies=ed.model
  return [ed.history.length,ed.model.length,ed.selected[0].id]
 })
 const snapshot=()=>page.evaluate(()=>{
  const {ed}=creator
  return [ed.history.length,ed.model.length,ed.selected[0].id]
 })
 const run=async(key,delta)=>{
  const start=Date.now()
  await page.keyboard.down(key)
  try{
   await page.waitForFunction(n=>creator.ed.history.length===n,before[0]+delta,{timeout:12000})
  }finally{await page.keyboard.up(key)}
  console.log(key,Date.now()-start,'ms')
 }
 await run('F8',12)
 const [history,size,top]=await snapshot()
 assert.deepEqual([history,size],[before[0]+12,before[1]+12])
 assert.notEqual(top,before[2])
 await run('F3',0)
 assert.deepEqual(await snapshot(),before)
 assert(await page.evaluate(()=>creator.ed.model===window.beforeCopies))
 console.log('Twelve copies and twelve Undo operations restored the complete model and selection')
}

async function captureModifierKeys(page,shot){
 const {keyboard}=page
 await page.mouse.click(562,323,{delay:85})
 await shot('pick')
 await pressCommand(page,'Delete')
 await shot('remove')
 await page.mouse.click(562,326,{delay:85})
 await shot('ready')
 const offset=await page.evaluate(()=>creator.ed.history.length)
 const point=async n=>page.waitForFunction(count=>creator.ed.history.length===count,offset+n)
 const snapshot=async(label,n)=>{
  await shot(label)
  const length=await page.evaluate(()=>creator.ed.history.length)
  assert.equal(length-offset,n,label)
 }
 for(let i=1;i<=4;i++){
  await pressCommand(page,'Enter')
  await snapshot('turn-'+i,i*2-1)
  await pressCommand(page,'F7')
  await snapshot('paint-'+i,i*2)
 }
 // An isolated Ctrl release has no effect on a pressed letter.
 for(const [letter,n,desc] of [['z',4,'undo'],['y',8,'redo']]){
  await keyboard.down('Control')
  await keyboard.down(letter)
  await keyboard.up('Control')
  await point(n)
  await keyboard.up(letter)
  await snapshot(desc,n)
 }
 await keyboard.down('Control')
 await keyboard.press('z')
 await page.waitForTimeout(470)
 await keyboard.up('Control')
 await snapshot('letter-first',7)
 await pressCommand(page,'F4')
 await snapshot('redo-again',8)
 // Y has a lower scan than Z. Redo takes effect when Z comes up.
 await keyboard.down('Control')
 await keyboard.down('z')
 await point(6)
 await keyboard.down('y')
 await point(3)
 await keyboard.up('z')
 await point(7)
 await keyboard.up('y')
 await keyboard.up('Control')
 await snapshot('both',7)
 for(let i=1;i<=4;i++){
  await pressCommand(page,'F3')
  await snapshot('back-'+i,7-i)
 }
}

// The four holds in keyover are separated by long idle gaps in Windows.
// Synchronize on the number of completed edit frames. The expected
// order comes from the Turn and Colour vrtime sites in the guest.
async function captureOverlappingKeys(page,shot){
 const {keyboard}=page
 await page.mouse.click(562,323,{delay:85})
 await shot('pick')
 await pressCommand(page,'Delete')
 await shot('remove')
 await page.mouse.click(562,326,{delay:85})
 await shot('ready')
 const log=()=>page.evaluate(()=>window.edits.slice())
 await page.evaluate(()=>{
  const {ed}=creator,commit=ed.commit
  window.edits=[]
  ed.commit=function(...args){
   const before=this.selected[0],value=commit.apply(this,args),after=this.selected[0]
   window.edits.push(before.rot!==after.rot?'R':before.color!==after.color?'C':'?')
   return value
  }
 })
 const until=async n=>page.waitForFunction(n=>window.edits.length>=n,n)
 async function check(label,expected){
  await shot(label)
  const actual=await log()
  console.log(label,actual.join(''))
  assert.equal(actual.join(''),expected)
 }
 await keyboard.down('F7')
 await until(3)
 await keyboard.press('Enter')
 await until(6)
 await keyboard.press('F6')
 await until(9)
 await keyboard.up('F7')
 let sequence='C'.repeat(9)
 await check('colour',sequence)

 await keyboard.down('F6')
 await until(11)
 await keyboard.press('F7')
 await until(17)
 await keyboard.up('F6')
 sequence+='RRCRRRRR'
 await check('resume',sequence)

 await keyboard.down('Tab')
 await until(19)
 await keyboard.down('Enter')
 await until(24)
 await keyboard.up('Enter')
 await until(27)
 await keyboard.up('Tab')
 sequence+='CCRRRRRCCC'
 await check('switch',sequence)

 await keyboard.down('Enter')
 await until(29)
 await keyboard.down('F6')
 await until(31)
 await keyboard.up('Enter')
 await until(34)
 await keyboard.up('F6')
 sequence+='RRRRRRR'
 await check('aliases',sequence)

 for(let i=1;i<=5;i++){
  await pressCommand(page,'F3')
  await shot('undo-'+i)
 }
}

// Feed the two clocks independently, with real keydown and keyup
// events at the observed gaps. The game owns both repeat delays.
async function setupMotion(page,shot){
 await page.mouse.click(562,323,{delay:85})
 await shot('pick')
 await pressCommand(page,'Delete')
 await shot('remove')
 await page.mouse.click(562,326,{delay:85})
 await shot('ready')
 const base=await page.evaluate(async()=>{
  const {StepMovement,CommandHold}=await import('/src/commands.js')
  window.due={step:0,repeat:0}
  for(const [name,Type]of [['step',StepMovement],['repeat',CommandHold]]){
   const advance=Type.prototype.advance
   Type.prototype.advance=function(){
    if(!window.due[name])return false
    --window.due[name]
    return advance.call(this,40)
   }
  }
  return creator.ed.history.length
 })
 async function ticks(step,repeat=0){
  await page.evaluate(t=>window.due=t,{step,repeat})
  await page.waitForFunction(()=>!window.due.step&&!window.due.repeat)
 }
 return {base,ticks}
}

// A brief overlap can leave the original marker pending, or replace
// it before the initial 250 ms delay expires. Keep the second key
// down past that boundary to verify the following group as well.
async function captureChangeKeys(page,shot){
 const {keyboard}=page
 const {base,ticks}=await setupMotion(page,shot)
 const check=async(label,expected)=>{
  await shot(label)
  const actual=await page.evaluate(()=>{
   const {ed}=creator
   return [ed.history.length,...ed.selected[0].pos,!!ed.stepping]
  })
  console.log(label,actual)
  assert.deepEqual(actual,[base+expected[0],...expected.slice(1),false])
 }
 const origin=[0,83,0,116],left=[1,81,0,116],tap=[1,82,0,116]
 const lift=[1,83,.4,116],across=[2,85,.4,116],more=[3,86,.4,116],back=[4,84,.4,116]
 for(const [name,expected,release,keep]of [
  ['resume',left,'ArrowRight','ArrowLeft'],
  ['reverse',tap,'ArrowLeft','ArrowRight']
 ]){
  await keyboard.down('ArrowLeft')
  await ticks(2)
  await keyboard.down('ArrowRight')
  await ticks(2)
  await keyboard.up(release)
  await ticks(2)
  await keyboard.up(keep)
  if(name==='resume')await ticks(1)
  await check(name,expected)
  for(const [key,tag,pose]of [['F3','undo',origin],['F4','redo',expected],['F3','back',origin]]){
   await pressCommand(page,key)
   await check(name+'-'+tag,pose)
  }
 }
 for(const [name,first,second,old,mid,last]of [
  ['rise','PageUp','ArrowRight',origin,lift,across],
  ['return','ArrowRight','ArrowLeft',across,more,back]
 ]){
  await keyboard.down(first)
  await ticks(3)
  await keyboard.down(second)
  await ticks(3)
  await keyboard.up(first)
  await ticks(7)
  await keyboard.up(second)
  await ticks(2)
  await check(name,last)
  for(const [key,tag,pose]of [['F3','one',mid],['F3','two',old],['F4','redo',mid],['F4','both',last]]){
   await pressCommand(page,key)
   await check(name+'-'+tag,pose)
  }
 }
}

// In keypaint the third F7 tick lands between two calls to MoveBy.
async function capturePaintMove(page,shot){
 const {keyboard}=page
 const {base,ticks}=await setupMotion(page,shot)
 const state=()=>page.evaluate(()=>{
  const {ed}=creator,b=ed.selected[0]
  return [ed.history.length,b?.pos??null,b?.color??0]
 })
 const check=async(label,edits)=>{
  await shot(label)
  const row=await state()
  console.log(label,...row)
  assert.equal(row[0],base+edits)
  return row
 }
 await keyboard.down('F7')
 await ticks(0,12)
 await keyboard.down('PageUp')
 await ticks(4,4)
 await keyboard.up('PageUp')
 await ticks(2,2)
 await ticks(1,1)
 await page.waitForFunction(()=>!creator.ed.stepping)
 await ticks(0,17)
 await keyboard.up('F7')
 const last=await check('held',5)
 for(let i=1;i<=6;i++){
  await pressCommand(page,'F3')
  await check('undo-'+i,5-i)
 }
 for(let i=1;i<=6;i++){
  await pressCommand(page,'F4')
  const row=await check('redo-'+i,i-1)
  if(i===6)assert.deepEqual(row,last)
 }
 await keyboard.down('PageUp')
 // The capture at 315 delayed delivery of the other key and
 // key-up. 941 executed five MoveBy calls, the last four after Tab.
 await ticks(6,0)
 await keyboard.press('Tab')
 await ticks(4,0)
 await keyboard.up('PageUp')
 const both=await check('together',6)
 assert.equal(both[1][1],last[1][1]+2)
 assert.notEqual(both[2],last[2])
 for(const [key,name,expected]of [['F3','back',last],['F4','again',both],['F3','final',last]]){
  await pressCommand(page,key)
  await shot(name)
  assert.deepEqual(await state(),expected)
 }
}

// In keymotion, 941 called MoveBy twice, then 911 turned the
// selection immediately before the third of eight moves. Delay the
// next viewer tick until the corresponding physical key is delivered.
async function captureKeyMotion(page,shot){
 const {keyboard}=page
 const {ticks:frames}=await setupMotion(page,shot)
 const state=()=>page.evaluate(()=>{
  const {ed}=creator
  const b=(ed.stepping?.op.items||ed.selected)[0]
  return [ed.history.length,b?.pos??null,b?.rot??null]
 })
 const start=await state()
 await keyboard.down('ArrowUp')
 await frames(7)
 assert.equal((await state())[1][2],start[1][2]+2)
 await keyboard.press('F6')
 assert.equal((await state())[0],start[0])
 await frames(6)
 await keyboard.up('ArrowUp')
 await shot('turned')
 const end=await state()
 console.log('Move and turn',start,end)
 assert.equal(end[0],start[0]+1)
 assert.equal(end[2],(start[2]+3)%4)
 for(const [key,label,expected] of [
  ['F3','undo',start],['F3','clear'],['F4','pick-again',start],['F4','redo',end],
  ['F3','back',start],['F3','deselect']
 ]){
  await pressCommand(page,key)
  await shot(label)
  if(expected)assert.deepEqual(await state(),expected)
  else assert.equal((await state())[1],null)
 }
}

async function captureKeyTiming(page,shot){
 await page.mouse.click(562,323,{delay:85})
 await shot('pick')
 await pressCommand(page,'Delete')
 await shot('remove')
 await page.mouse.click(562,326,{delay:85})
 await shot('red')
 await pressCommand(page,'Enter')
 await shot('turn')
 const state=()=>page.evaluate(()=>[creator.ed.history.length,...creator.ed.selected[0].pos])
 const begin=await state()
 for(const [name,key,delay] of [
  ['tap','PageUp',0],['repeat','PageUp',110],['forward','ArrowUp',110]
 ]){
  await page.keyboard.press(key,{delay})
  await shot(name)
  const moved=await state()
  console.log(name,...moved)
  assert.equal(moved[0],begin[0]+1)
  if(key==='PageUp')assert.equal(moved[2],delay?0.8:0.4)
  if(key==='ArrowUp')assert.equal(moved[3]-begin[3],2)
  await pressCommand(page,'F3')
  await shot(name+'-undo')
  assert.deepEqual(await state(),begin)
 }
 for(const [key,name] of [['PageUp','two'],['PageDown','floor'],['F3','back'],['F3','restore']]){
  if(key==='F3')await pressCommand(page,key)
  else await page.keyboard.press(key,{delay:110})
  await shot(name)
 }
 assert.deepEqual(await state(),begin)
}

async function captureInstructionKeys(page,shot,large){
 const point=n=>Math.round(n*(large?1.28:1))
 const state=()=>page.evaluate(()=>{
  const {ed,steps,view}=creator
  return [ed.history.length,ed.future.length,steps?.step??null,view.items.size,...ed.selected.map(b=>b.pos)]
 })
 let held
 for(const [name,x,y]of [
  ['choose',169,535],['group',561,326],['steps',628,533],
  ...large?[
   ['lift','PageUp'],['previous',89,266],['higher','PageUp'],['forward','ArrowUp'],
   ['diagonal','Control+ArrowRight'],['down','PageDown'],['undo','F3'],
   ['next',216,266],['finish',78,449],
   ...Array.from({length:6},(_,i)=>['undo-'+(i+1),'F3']),['redo','F4']
  ]:[
   ['left','ArrowLeft'],['right','ArrowRight'],['previous',89,266],['move','ArrowRight'],
   ['tab','Tab'],['turn','F6'],['copy','F8'],['delete','Delete'],['undo','F3'],
   ['escape','Escape'],['finish',78,449],['redo','F4']
  ]
 ]){
  if(large&&['previous','next'].includes(name)){
   await page.mouse.move(point(x),point(y))
   await page.mouse.down()
   await page.waitForFunction(step=>creator.steps.step===step,name==='previous'?1:2)
   await shot(name+'-held',true)
   await page.mouse.up()
  }else if(y)await page.mouse.click(point(x),point(y),{delay:85})
  else await page.keyboard.press(editKey(x),{delay:120})
  await shot(name)
  const row=await state()
  // The two bricks move together even on the page showing just one.
  if(name==='steps')assert.deepEqual(row,[1,0,2,2,[83,1.2,116],[83,0,116]])
  if(name==='move'||name==='down'){
   assert.deepEqual(row,large?[6,0,1,1,[84,2,117],[84,.8,117]]:[4,0,1,1,[85,1.2,116],[85,0,116]])
   held=row
  }
  if(['tab','turn','copy','delete','undo','escape'].includes(name))assert.deepEqual(row,held)
  if(name==='next')assert.deepEqual(row,[6,0,2,2,...held.slice(4)])
  if(name==='finish')assert.deepEqual(row,[held[0],0,null,8,...held.slice(4)])
  if(name==='undo-5')assert.deepEqual(row,[1,5,null,8,[83,1.2,116],[83,0,116]])
  console.log(name,JSON.stringify(row))
 }
}

async function captureInstructions(page,shot,large){
 const px=n=>Math.round(n*(large?1.28:1))
 const hit=(x,y,button='left')=>page.mouse.click(px(x),px(y),{button,delay:85})
 const state=()=>page.evaluate(()=>{
  const {ed,view,steps}=creator
  return [ed.mode,ed.selection.length,steps?.step,view.items.size]
 })
 for(const [name,x,y,button]of [
  ['choose',169,535],['group',561,326],['steps',628,533],
  ['previous',89,266],['next',216,266],['finish',78,449],
  ['advanced',169,535,'right'],
  ...large?[['base',562,330],['colour',167/1.28,719/1.28]]:[
   ['above',111,537],['base',562,330],['again',169,535,'right'],['closed',129,569]
  ],
  ['yellow',562,323]
 ]){
  await hit(x,y,button)
  await shot(name)
  console.log(name,await state())
 }
 await pressCommand(page,'F7')
 await shot('paint')
 await pressCommand(page,'F3')
 await shot('undo')
}

// Match the two observed phases of the original 100 ms lamp.
// Drive the actual Timer callback independently of disk and
// browser latency. A second click must keep it running.
function holdTargetLamp(){
 const real=window.setInterval
 window.setInterval=(tick,ms,...args)=>{
  if(ms!==creator.timers.TARGET.ms)return real(tick,ms,...args)
  window.setInterval=real
  window.blinkTarget=tick
  return real(tick,60000,...args)
 }
}

async function captureTargetKeys(page,shot){
 const orbits=process.argv.includes('--check-orbits')
 const file='analysis/windows/'
 const traces=orbits&&JSON.parse(await readFile(file+'frames/targetreopen/timing.json','utf8'))
 const refs=orbits&&JSON.parse(await readFile('scripts/desktop-frames.json','utf8'))['800-target-keys']
 const run=orbits&&JSON.parse(await readFile(file+'targetreopen.json','utf8'))
 for(const [name,x,y,armed=false]of [
  ['pick',562,323],['target',658,446,true],
  ['turn','F6',138,true],['colour','F7',152,true],
  ['copy','F8',136,true],['trash','Delete',121,true],
  ['move','ArrowRight',136,true],['escape','Escape',182,true],
  ['floor',532,332],['home','Home',134],['undo','F3',129],
  ['again',658,446,true],['redo','F4',148,true],
  ['ground',540,330],['reset','F2',151],['restore','F3',155]
 ]){
  const arm=name==='target'||name==='again'
  if(arm)await page.evaluate(holdTargetLamp)
  if(typeof x==='number'){
   await page.mouse.move(x,y)
   await page.waitForTimeout(230)
   await page.mouse.click(x,y,{delay:85})
   await page.mouse.move(26,78)
  }else await page.keyboard.press(x,{delay:y})
  await page.waitForFunction(()=>!creator.ed.stepping&&!creator.view.navigator)
  if(arm)await page.evaluate(()=>{blinkTarget();blinkTarget()})
  await shot(name,true)
  const status=await page.evaluate(()=>{
   const {ed,view}=creator
   return [ed.targeting,ed.history.length,ed.future.length,ed.selection.length,ed.selected[0]?.pos,view.range]
  })
  console.log(name,status)
  const moved=['move','escape','floor','home','redo','ground','reset'].includes(name)
  const undone=['undo','again','restore'].includes(name)
  const close=name==='floor'||name==='ground'
  // Marker 13 keeps the initial 9,999-unit orbit distance until
  // the first world pick. Home from the floor returns to 10,000.
  const first=['pick','target','turn','colour','copy','trash','move','escape'].includes(name)
  const range=first?9999/80:close?12.5125:125
  assert.deepEqual(status,[armed,moved?2:1,undone?1:0,1,[moved?85:83,1.2,116],range],name)
  if(orbits){
   const until=refs[name][1]*run.interval*1000
   assert(traces.frames.at(-1)[0]>=until,'Incomplete Windows recording')
   const step=traces.navigation.findLast(row=>row[0]<=until)
   const eye=await page.evaluate(async()=>{
    const {origin,unit,lib}=await import('/src/data.js')
    const {x,y,z}=creator.view.camera.position
    return [x,y,-z].map((v,i)=>Math.round(v*unit)+origin[i]-lib.view.size[i]/2)
   })
   assert.deepEqual([status[5]*80,...eye],[step[6],...step.slice(8,11)],name+' script position and range')
  }
 }
 if(orbits)console.log('16 original orbit distances and eye coordinates matched after loading a save')
}

async function captureRightEdits(page,shot){
 const commands=[
  ['mode',169,535],['shape',111,537],['tower',562,330,'left'],['turn',244,533],
  ['undo',404,533],['redo',479,533],['copy',322,533],['bin',552,533],
  ['restore',404,533],['before',404,533],['pick',562,330,'left'],['steps',628,533],
  ['prev',89,265],['next',216,265],['ok',78,449],['choose',169,535],
  ['target',659,445],['again',659,445]
 ]
 const expected={
  turn:[2,0,2],undo:[1,1,2],redo:[2,0,2],copy:[3,0,2],
  bin:[4,0,0],restore:[3,1,2],before:[2,2,2]
 }
 for(const [name,x,y,button='right']of commands){
  if(name==='target')await page.evaluate(holdTargetLamp)
  await page.mouse.click(x,y,{button,delay:85})
  await page.mouse.move(284,486)
  const aiming=name==='target'||name==='again'
  if(aiming)await page.evaluate(()=>blinkTarget())
  await shot(name,true)
  const state=await page.evaluate(()=>{
   const {ed,steps}=creator
   return [ed.mode,ed.history.length,ed.future.length,ed.selection.length,steps?.step,!!ed.targeting]
  })
  if(expected[name])assert.deepEqual(state.slice(1,4),expected[name],name)
  if(name!=='mode')assert.equal(state[0],'above',name)
  // The two step arrows check Button = 1 and ignore the right button.
  assert.equal(state[4],['steps','prev','next'].includes(name)?2:undefined,name)
  assert.equal(state[5],aiming,name)
  console.log(name,state)
 }
 await page.keyboard.press('Escape')
 assert.equal(await page.evaluate(()=>creator.ed.targeting),true)
}

async function captureAdvancedReturn(page,shot,large){
 const point=(x,y)=>[x,y].map(n=>Math.round(n*(large?1.28:1)))
 const changes=[
  ['advanced',169,535,'right'],['above',111,537],['tower',562,330],
  ['steps',628,533],['colour',129,567],['ok',78,449],['play',246,53],['back',194,55],
  ['pick',562,323],['toggle',169,535,'right'],['next',169,535,'right'],
  ['simple',169,535],['finish',562,323],['settings',208,313],['below',116,553],['accept',736,318]
 ]
 const coords=large?{above:[151,684],colour:[167,719],below:[155,698]}:{}
 for(const [key,x,y,button='left']of changes){
  await page.mouse.click(...(coords[key]||point(x,y)),{button,delay:85})
  await page.mouse.move(...point(284,486))
  await shot(key,true)
  console.log(key,await page.evaluate(()=>{
   const {ed,panel,play}=creator
   return [ed.mode,panel.page,ed.selection.length,!!play,document.querySelectorAll('.modes button').length]
  }))
 }
}

async function captureClimb(page,shot){
 const move=(x,y)=>page.mouse.move(x,y,{steps:4})
 const state=async name=>{
  await shot(name,true)
  console.log(name,await page.evaluate(()=>{
   const {ed,view}=creator
   return [ed.mode,ed.history.length,ed.future.length,!!ed.drag?.climb,...ed.selection.map(id=>view.items.get(id)?.userData.brick.pos)]
  }))
 }
 await page.mouse.click(562,323,{delay:85})
 await state('pick')
 await page.keyboard.down(editKey('Control'))
 await page.mouse.down()
 await page.waitForTimeout(180)
 await move(586,324)
 await state('lift')
 await move(607,326)
 await state('far')
 await page.keyboard.up(editKey('Control'))
 await page.keyboard.press('Escape')
 await state('escape')
 await page.mouse.up()
 await move(616,288)
 await state('release')
 await pressCommand(page,editKey('F4'))
 await state('redo')
 await pressCommand(page,editKey('F3'))
 await state('undo')
 for(const [name,x,y,button='left']of [
  ['advanced',169,535,'right'],['colour',129,567],['same',562,323],
  ['below',116,553],['low',562,323],['up',128,507],['tall',562,330],
  ['down',116,521],['short',562,323],['basic',169,535],['close',169,535,'right']
 ]){
  await page.mouse.click(x,y,{delay:85,button})
  // Avoid passing over the animated web button between these clicks.
  await page.mouse.move(284,486)
  await state(name)
 }
}

async function captureMouse(page,shot,scenario){
 const cases=JSON.parse(await readFile(new URL('desktop-mouse.json',import.meta.url),'utf8'))
 const home=[83,1.2,116],other=[74,1.2,121],joined=[74,2.4,121]
 // History, current button, and selected positions. Several different
 // input states give exactly the same pixels until the next mouse-up.
 const expected={
  stackbuttons:{
   raised:[2,null,[86,1.2,144]],lowered:[1,null,home],
   'pull-right':[2,2,[87.5,1.2,115.5]],'pull-done':[3,null,[87.5,1.6,115.5]],
   restore:[2,null,[87.5,1.2,115.5]],'middle-alone':[4,null,[85,0,116]],
   'middle-undo':[3,null,[83,0,116]]
  },
  stacklock:{
   join:[2,null,joined],one:[2,null,joined],up:[2,null,joined],undo:[1,null,home],redo:[2,null,joined],
   mixed:[1,0,home],add:[2,null,other,home],second:[1,2,home],'right-add':[2,null,other,home],
   lost:[1,0,home],only:[2,null,other],return:[1,null,home]
  },
  stackshift:{
   pin:[1,null,home],ground:[2,null,home],up:[3,null,home],undo:[2,null,home],
   'side-up':[2,null,home],done:[4,null,home],restore:[3,null,home],redo:[4,null,home]
  }
 }[scenario]
 for(const [name,op,x,y,button='left']of cases[scenario]){
  if(name==='target')await page.evaluate(holdTargetLamp)
  if(op==='move'||op==='jump')await page.mouse.move(x,y,{steps:op==='jump'?1:4})
  else if(op==='down'||op==='up')await page.mouse[op]({button:x||'left'})
  else if(op==='click')await page.mouse.click(x,y,{button,delay:85})
  else if(op==='hold')await page.keyboard.down(editKey(x))
  else if(op==='release')await page.keyboard.up(editKey(x))
  else if(op==='key')await pressCommand(page,editKey(x))
  else throw new Error(op)
  if(name==='target')await page.evaluate(()=>{blinkTarget();blinkTarget()})
  if(name==='close')await page.waitForFunction(()=>!creator.view.navigator)
  await shot(name,true)
  if(expected[name])assert.deepEqual(await page.evaluate(()=>{
   const {ed,view}=creator
   return [ed.history.length,ed.drag?.button??null,...ed.selection.map(id=>view.items.get(id).userData.brick.pos)]
  }),expected[name],scenario+' '+name)
 }
}

async function captureDrag(page,shot){
 const move=(x,y)=>page.mouse.move(x,y,{steps:4})
 const capture=async name=>{
  await shot(name,true)
  console.log(name,await page.evaluate(()=>{
   const {ed,view}=creator
   return [ed.history.length,ed.selection.length,ed.drag?.button,...ed.selection.map(id=>view.items.get(id)?.userData.brick.pos)]
  }))
 }
 await page.mouse.click(562,323,{delay:85})
 await capture('picked')
 await page.mouse.down({button:'right'})
 await page.waitForTimeout(200)
 await move(562,285)
 await capture('lift')
 await move(562,249)
 await capture('high')
 await page.mouse.up({button:'right'})
 await move(608,216)
 await capture('raised')
 await pressCommand(page,'F3')
 await capture('lowered')
 for(const cancel of [true,false]){
  await move(562,323)
  await page.mouse.down()
  await page.waitForTimeout(200)
  await move(cancel?581:586,324)
  await capture(cancel?'pull':'pullAgain')
  if(cancel)await move(610,319)
  else await move(607,326)
  await capture(cancel?'far':'again')
  if(cancel){
   await page.keyboard.press('Escape')
   await capture('escape')
  }
  await page.mouse.up()
  if(cancel)await move(628,275)
  else await move(623,265)
  await capture(cancel?'released':'drop')
 }
 for(const [key,label]of [
  ['F3','undo'],['F4','redo'],['F3','restore'],['Enter','turn'],
  ['PageUp','up'],['PageDown','down'],['Delete','trash'],['F3','return']
 ]){
  if(key==='PageUp'||key==='PageDown')await page.keyboard.press(key,{delay:key==='PageUp'?110:104})
  else await pressCommand(page,key)
  await capture(label)
 }
}

export async function shortcutSteps(page,shot,press){
 await page.mouse.click(614,305,{delay:85})
 await shot('truck')
 for(const [key,label]of [
  ['F7','paint'],['F6','turn'],['Escape','escape'],['Tab','tab'],
  ['F3','undo'],['F4','redo'],['PageUp','up'],['PageDown','down'],['Delete','delete'],
  ['F3','restore'],['F8','copy'],['F3','undo-copy']
 ]){
  await press(page,key)
  await shot(label)
 }
 await page.mouse.click(154,272,{delay:85})
 await shot('toy')
 await press(page,'Escape')
 await shot('escape-toy')
 await page.mouse.click(231,162,{delay:85})
 await shot('menu')
 await page.mouse.click(344,336,{delay:85})
 await shot('clear')
 await page.mouse.click(614,305,{delay:85})
 await shot('select')
 await press(page,'Escape')
 await shot('exit')
 await press(page,'F7')
 await shot('next')
}

export async function captureShortcuts(page){
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'shortcuts/'
 await mkdir(dest,{recursive:true})
 async function shot(label){
  await page.mouse.move(1,1)
  await page.waitForTimeout(580)
  const result=await page.evaluate(()=>{
   creator.stopHelp()
   const {ed,panel}=creator
   return [ed.model.length,ed.selected.map(b=>[b.pos,b.rot,b.color]),panel.page,ed.history.length]
  })
  await page.screenshot({path:dest+label+'.png'})
  if(label==='escape')assert.deepEqual(result,[89,[[[92.5,4.4,115.5],2,5]],'main',3])
  if(label==='delete')assert.deepEqual(result,[88,[],'main',7])
  if(label==='copy')assert.deepEqual(result,[90,[[[92.5,8,115.5],2,6]],'main',7])
  if(label==='escape-toy')assert.equal(result[2],'toy')
  if(label==='exit')assert.equal(result[1].length,1)
  console.log(label,JSON.stringify(result))
 }
 await shortcutSteps(page,shot,pressCommand)
}

export async function captureCombined(page){
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'combined/'
 await mkdir(dest,{recursive:true})
 const button=name=>page.getByRole('button',{name,exact:true})
 const click=name=>button(name).click()
 const importCard=async(...files)=>{
  await page.keyboard.press('?')
  const pick=page.waitForEvent('filechooser')
  await click('Add to My Toy Box')
  await (await pick).setFiles(files.map(f=>typeof f==='string'?'analysis/windows/saves/'+f:f))
 }
 async function shot(label){
  await page.mouse.move(1,1)
  await page.waitForTimeout(440)
  await page.evaluate(async()=>{
   creator.stopHelp()
   await Promise.all([...document.images].filter(x=>x.src).map(x=>x.decode()))
  })
  await page.screenshot({path:dest+label+'.png'})
 }
 const count=()=>page.evaluate(()=>creator.ed.editable.length)
 const saved=()=>page.evaluate(()=>[creator.panel.saved.world.length,creator.panel.saved.models.length])
 // The guest clock in this comparison runs behind the machine that
 // exported w.zip. Its second world sorts before the imported world.
 await page.clock.setFixedTime(new Date(2000,0,1))
 await importCard('w.zip')
 await button('World 1').waitFor()
 await importCard('m.zip')
 await button('Model 1').waitFor()
 assert.deepEqual(await saved(),[1,1])
 assert.equal(await page.evaluate(()=>creator.ed.model.length),89)
 await page.reload({waitUntil:'networkidle'})
 await page.waitForFunction(()=>window.creator?.ed.model.length===89)
 await click('My Toy Box')
 await shot('worlds')
 await click('World 1')
 await page.waitForFunction(()=>creator.ed.held?.saved)
 await page.mouse.move(525,192)
 await page.waitForFunction(()=>!creator.ed.held)
 await page.mouse.click(525,192,{delay:85})
 assert.equal(await count(),2)
 await shot('selected')
 await click('Main menu')
 await shot('world')
 await click('My Toy Box')
 await click('Saved models')
 await shot('models')
 await click('Model 1')
 await page.waitForFunction(()=>creator.ed.held?.group?.length===2)
 await page.mouse.move(561,320)
 await page.waitForTimeout(200)
 await page.mouse.move(561,326)
 await page.waitForTimeout(250)
 await page.mouse.click(561,326,{delay:85})
 await shot('placed')
 assert.equal(await count(),4)
 const order=()=>page.evaluate(()=>creator.ed.savedPieces.filter(b=>creator.ed.editable.some(e=>e.id===b.id))
   .map(b=>[b.pos,b.savedAssembly?.children.length||0]))
 const before=await order()
 assert.deepEqual(before,[[[83,1.2,116],2],[[83,0,116],0],[[74,1.2,121],2],[[74,0,121],0]])
 await pressCommand(page,'F3')
 assert.equal(await count(),2)
 await pressCommand(page,'F4')
 assert.equal(await count(),4)
 assert.deepEqual(await order(),before)
 await click('Saved worlds')
 await shot('back')
 await click('Save')
 await page.waitForFunction(()=>creator.panel.saved.world.length===2)
 await shot('saved')
 await saveWorld(page,dest+'combined.zip')
 await click('Main menu')
 await page.keyboard.press('Escape')
 await shot('menu')
 await pressCommand(page,'F8')
 await shot('copy')
 assert.equal(await count(),6)
 await pressCommand(page,'F3')
 assert.deepEqual(await order(),before)
 const unchanged=await page.evaluate(()=>[creator.ed.current,creator.ed.history.length,creator.ed.selected.map(b=>b.id)])
 await importCard('native-start.bmp','native-combined.lca')
 await page.locator('output').filter({hasText:'Select a matching .lca'}).waitFor()
 const bad=await readFile('analysis/windows/saves/native-combined.bmp')
 bad.writeUInt32LE(4096,18)
 await importCard({name:'native-combined.bmp',mimeType:'image/bmp',buffer:bad},
   {name:'native-combined.lca',mimeType:'application/octet-stream',buffer:await readFile('analysis/windows/saves/native-combined.lca')})
 await page.locator('output').filter({hasText:'Choose the matching Creator preview'}).waitFor()
 assert.deepEqual(await saved(),[2,1])
 assert.deepEqual(await page.evaluate(()=>[creator.ed.current,creator.ed.history.length,creator.ed.selected.map(b=>b.id)]),unchanged)
 assert.deepEqual(await order(),before)
 await importCard('native-combined.bmp','native-combined.lca')
 await button('World 3').waitFor()
 assert.deepEqual(await saved(),[3,1])
 await click('World 3')
 await page.waitForFunction(()=>creator.ed.held?.saved)
 await page.mouse.move(525,192)
 await click('OK')
 await page.waitForFunction(()=>creator.ed.current==='native-combined.lca')
 await click('Main menu')
 await shot('native')
 assert.equal(await count(),4)
 console.log('Imported two archives, assembled four bricks and reopened the original Windows save')
}

export async function captureDesktop(page){
 const {width}=page.viewportSize()
 const depth=Number(new URL(page.url()).searchParams.get('depth')||32)
 assert.ok([8,15,16,32].includes(depth))
 const engine=page.context().browser().browserType().name()
 const folder='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'game-'+width+'-'+depth
 await mkdir(folder,{recursive:true})
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 const shot=async name=>{
  await page.mouse.move(1,1)
  const controls=await page.evaluate(async()=>{
   creator.stopHelp()
   await Promise.all([...document.images].filter(el=>el.isConnected&&el.src).map(el=>el.decode()))
   await new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r)))
   const bounds=el=>{
    const {x,y,width,height}=el.getBoundingClientRect()
    return [x,y,width,height]
   }
   return [...document.querySelectorAll('img,button,canvas')].filter(el=>el.offsetWidth!==0&&el.offsetHeight!==0).map(el=>[
    el.tagName,el.getAttribute('aria-label')??el.getAttribute('src')??el.id,...bounds(el)
   ])
  })
  assert(controls.length>20)
  await page.screenshot({path:folder+'/'+name+'.png'})
  await writeFile(folder+'/'+name+'.json',JSON.stringify(controls))
 }
 await shot('build')
 if(process.argv.includes('--previews')){
  await saveWorld(page,folder+'/start.zip')
  const raw=await page.evaluate(()=>creator.view.thumbnail())
  await writeFile(folder+'/preview.png',Buffer.from(raw.split(',')[1],'base64'))
  await page.reload({waitUntil:'networkidle'})
  await page.waitForFunction(()=>window.creator?.ed?.model?.length===89)
 }
 await click('LEGO Toy Box')
 await shot('toy')
 await click('Main menu')
 await click('My Toy Box')
 await shot('own')
 await click('Main menu')
 // The Windows panels runs open Settings on the original Build list.
 // The separate Play reference starts before the camera is resized.
 await click('Settings')
 await shot('settings')
 await click('Accept settings')
 await shot('accept')
 await page.reload({waitUntil:'networkidle'})
 await page.waitForFunction(()=>window.creator?.ed?.model?.length===89)
 const {firstPlay}=await import('./desktop-start.mjs')
 await firstPlay(page,shot)
 await click('Viewpoints')
 await shot('monitors')
 for(const [name,x,y]of [['monitor-zoom',354,423],['monitor-right',693,450]]){
  await page.mouse.move(Math.round(x*width/800),Math.round(y*width/800))
  await page.mouse.down()
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.screenshot({path:folder+'/'+name+'.png'})
  await page.mouse.up()
 }
 await click('Standard viewpoint')
 await switchRocker(page)
 await shot('return')
 console.log('Captured desktop comparison frames in',folder)
}

// Open real saves via the file picker. Never write into the original
// emulator overlay or reuse the user's browser storage.
export async function captureTransfers(page){
 const root='analysis/windows/saves/'
 const high=process.argv.includes('--depth16')
 const dest='analysis/frames/'+(high?'transfers-16':'transfers')+'/'
 await mkdir(dest,{recursive:true})
 const expected=[[null,89],['native-start.lca',89],['native-model-world.lca',91],['w.zip',null]]
 for(const [file,n] of expected){
  if(file){
   const chooser=page.waitForEvent('filechooser')
   await page.keyboard.press('?')
   await page.getByRole('button',{name:'Open file',exact:true}).click()
   await (await chooser).setFiles(root+file)
   await page.waitForFunction(name=>creator.ed.current===name,file)
  }
  await page.mouse.move(1,1)
  const count=await page.evaluate(async()=>{
   creator.stopHelp()
   const {ed,view}=creator
   view.draw()
   await new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r)))
   return [ed.model.length,ed.editable.length]
  })
  if(n)assert.equal(count[0],n)
  else assert.equal(count[1],2)
  const stem=file?.split('.')[0]||'opening'
  await page.screenshot({path:dest+stem+'.png'})
  const preview=await page.evaluate(async()=>{
   const {photoBitmap}=await import('/src/bitmap.js')
   return creator.thumbnail(creator.ed.model,false,canvas=>({
    raw:canvas.toDataURL(),bmp:[...photoBitmap(canvas)]
   }))
  })
  await writeFile(dest+stem+'.bmp',Buffer.from(preview.bmp))
  await writeFile(dest+stem+'-preview.png',Buffer.from(preview.raw.split(',')[1],'base64'))
  const reference=high?'native-16':file?stem:'native-start'
  if(n&&(!high||n===89))assert(Buffer.from(preview.bmp).equals(await readFile(root+reference+'.bmp')),
    'Windows indexed preview does not match '+stem)
  if(n===91&&process.argv.includes('--desktop-pairs')){
   // Feed an entire Windows world back through the browser exporter.
   // Trigger the actual menu command to test native filenames and DIBs.
   await saveWorld(page,root+(high?'complete16.zip':'complete.zip'))
  }
  console.log('Opened',file||'opening world',count[0],'placements and',count[1],'editable objects')
  if(file!==expected.at(-1)[0]){
   await page.reload({waitUntil:'networkidle'})
   await page.waitForFunction(()=>!!window.creator)
  }
 }
}

// Repeat the guest's edits from a clean import using only the mouse,
// shortcuts and menu. Keep a still after each command has settled.
export async function editTransfer(page){
 const engine=page.context().browser().browserType().name()
 const {width}=page.viewportSize()
 const point=(x,y)=>[x,y].map(p=>Math.round(p*width/800))
 const depth=process.argv.includes('--depth16')?16:32
 const profile=width===800&&depth===32?'edits':'edits-'+width+'-'+depth
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+profile+'/'
 await mkdir(dest,{recursive:true})
 const chooser=page.waitForEvent('filechooser')
 await page.keyboard.press('?')
 await page.getByRole('button',{name:'Open file',exact:true}).click()
 await (await chooser).setFiles('analysis/windows/saves/native-model-world.lca')
 await page.waitForFunction(()=>creator.ed.model.length===91)
 async function shot(label){
  await page.mouse.move(1,1)
  await page.waitForTimeout(650)
  const result=await page.evaluate(async()=>{
   creator.stopHelp()
   const {ed}=creator
   const {dims}=await import('/src/data.js')
   await Promise.all([...document.images].filter(x=>x.src).map(x=>x.decode()))
   return {count:ed.model.length,selected:ed.selected.map(b=>[b.pos,dims(b),b.rot,b.color])}
  })
  await page.screenshot({path:dest+label+'.png'})
  console.log(label,JSON.stringify(result))
  return result
 }
 await shot('loaded')
 if(process.argv.includes('--desktop-shelf')){
  const click=name=>page.getByRole('button',{name,exact:true}).click()
  await click('My Toy Box')
  await click('Saved worlds')
  await click('Save')
  await page.waitForFunction(()=>creator.panel.saved.world.length===1)
  await shot('saved')
  await page.reload({waitUntil:'networkidle'})
  await page.waitForFunction(()=>window.creator?.ed.model.length===91)
  await click('My Toy Box')
  await shot('shelf')
  await click('World 1')
  await page.waitForFunction(()=>creator.ed.held?.saved?.model.length===91)
  await page.mouse.move(...point(593,135))
  await page.waitForFunction(()=>!creator.ed.held)
  await shot('shelf-selected')
  await click('Main menu')
  await shot('from-shelf')
 }
 await page.mouse.click(...point(562,319),{delay:85})
 const start=await shot('select')
 assert.equal(start.selected.length,1)
 for(const [key,label]of [['F7','paint'],['F6','turn'],['ArrowUp','move'],['F3','undo-move'],
   ['F3','undo-turn'],['F3','undo-paint'],['F8','copy'],['F3','undo-copy']]){
  await pressCommand(page,key)
  const result=await shot(label)
  assert.equal(result.count,label==='copy'?92:91)
  if(label==='undo-paint'||label==='undo-copy')assert.deepEqual(result,start)
 }
 if(process.argv.includes('--desktop-detail')){
  await page.mouse.click(...point(614,305),{delay:85})
  await shot('truck')
  for(const [key,label]of [['F7','truck-paint'],['F6','truck-turn'],['F3','truck-undo-turn'],['F3','truck-undo-paint']]){
   await pressCommand(page,key)
   await shot(label)
  }
  await page.mouse.click(...point(332,257),{delay:85})
  await shot('small')
 }
}

// Select the same vehicle part as in the isolated glasscase run. Save
// through the actual download menu before and after the colour/turn.
export async function captureVehicle(page){
 const width=page.viewportSize().width,depth=process.argv.includes('--depth16')?16:32
 const profile='vehicle-'+width+'-'+depth
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+profile+'/'
 await mkdir(dest,{recursive:true})
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 const shot=async label=>{
  await page.mouse.move(1,1)
  await page.waitForTimeout(450)
  await page.evaluate(()=>creator.stopHelp())
  await page.screenshot({path:dest+label+'.png'})
 }
 const save=label=>saveWorld(page,dest+label+'.zip')
 if(process.argv.includes('--previews')){
  await save('start')
  const raw=await page.evaluate(()=>creator.view.thumbnail())
  await writeFile(dest+'preview.png',Buffer.from(raw.split(',')[1],'base64'))
  await page.reload({waitUntil:'networkidle'})
  await page.waitForFunction(()=>window.creator?.ed.model.length===89)
 }
 const x=Math.round(614*width/800),y=Math.round(305*width/800)
 const picks=await page.evaluate(([clientX,clientY])=>{
  const e={clientX,clientY}
  const {view}=creator
  const {brick,object,body,face}=view.hit(e),cad=view.pick(e)
  return {brick:brick?.key,object,body,face,cad:cad.brick?.key,node:cad.info?.node?.id}
 },[x,y])
 assert.deepEqual(picks,{brick:'start#27.6',object:1280,body:undefined,face:17,cad:'start#27.1',node:1246})
 await page.mouse.click(x,y,{delay:85})
 await shot('truck')
 const location=await page.evaluate(()=>creator.ed.selected.map(b=>b.pos))
 assert.deepEqual(location,[[92.5,4.4,115.5]])
 await pressCommand(page,'F7')
 await shot('paint')
 await pressCommand(page,'F6')
 await shot('turn')
 assert.deepEqual(await page.evaluate(()=>{
  const {ed}=creator
  const b=ed.selected[0]
  return [b.color,b.rot,ed.savedPieces[0].id===b.id,ed.savedPieces.find(b=>b.savedAssembly?.id===1227)?.savedAssembly.children.length]
 }),[5,2,true,11])
 await save('glass')
 await page.reload({waitUntil:'networkidle'})
 await page.waitForFunction(()=>window.creator?.ed.model.length===89)
 await shot('reload')
 assert.deepEqual(await page.evaluate(()=>creator.ed.model[0].pos),location[0])
 const chooser=page.waitForEvent('filechooser')
 await page.keyboard.press('?')
 await click('Open file')
 await (await chooser).setFiles(dest+'glass.zip')
 await page.waitForFunction(()=>creator.ed.current==='glass.zip')
 await shot('import')
 await page.mouse.click(Math.round(614*width/800),Math.round(305*width/800),{delay:85})
 await shot('again')
 assert.deepEqual(await page.evaluate(()=>creator.ed.selected.map(b=>b.pos)),location)
 await switchRocker(page)
 await page.waitForFunction(()=>creator.play?.elapsed>=5*creator.play?.frameMs)
 await switchRocker(page)
 await page.waitForFunction(()=>!creator.play)
 assert.equal(await page.evaluate(()=>creator.ed.model.length),89)
 console.log('Saved, reloaded, reselected and played the edited truck in',profile)
}

export async function cardSteps(click,shot,saved){
 await click('My Toy Box')
 await click('Save')
 await saved?.()
 await shot('save')
 await click('Main menu')
 await shot('menu')
 await click('LEGO Toy Box')
 await shot('toy')
 for(const [button,label] of [['Bricks','bricks'],['Colours','colours'],['More categories','more'],
    ['Action bricks','action'],['Minifigures','figures'],['More categories','earlier'],['Bricks','bricks-return']]){
  await click(button)
  await shot(label)
 }
}

// Compare the loaded catalogue and the native 98 x 68 shelf card after
// SavePic has resized and restored the Superscape window.
export async function captureCards(page){
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'cards-1024-16/'
 assert.equal(page.viewportSize().width,1024)
 assert(process.argv.includes('--depth16'))
 await mkdir(dest,{recursive:true})
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 const shot=async label=>{
  await page.mouse.move(1,1)
  await page.waitForTimeout(450)
  await page.evaluate(async()=>{
   creator.stopHelp()
   await Promise.all([...document.images].filter(el=>el.src).map(el=>el.decode()))
   await new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r)))
  })
  await page.screenshot({path:dest+label+'.png'})
 }
 await cardSteps(click,shot,()=>page.waitForFunction(()=>creator.panel.saved.world.length===1))
 console.log('Captured the two catalogue pages and saved thumbnail in',dest)
}
