// Exercise the actual monitor hit rectangles and the independent camera
// and control switches. The simulation stays on a controlled frame clock.
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'
import {finishFrozenTravel,holdPlay} from './desktop-motion.mjs'
import {enterSavedWorld,saveWorld} from './desktop-web.mjs'

// Keep the four characters far enough apart to test all controllers
// without a collision changing the monitor roster halfway through.
async function cabinWorld(page,dest,width){
 const file='analysis/frames/cabin-800/scene.zip'
 if(process.argv.includes('--prepare-cabin')){
  assert.equal(width,800)
  await page.evaluate(async()=>{
   const {world,spec}=await import('/src/data.js')
   const items=world('start').filter(b=>/^start#(0|3|4|7|8|9|10|28\..+)$/.test(b.key))
   const walker=world('world/world_001').find(b=>b.key==='world/world_001#30')
   items.push({...walker,pos:[79,0,137]})
   for(const b of items)if(spec(b.key).controller)b.changes={'MAXIMUM SPEED':1,'MAXIMUM ACCELERATION':.15,'FOLLOW ROADS':false}
   for(const b of items){
    if(b.key==='start#4')b.pos=[25,0,95]
    if(/^start#(0|3|7|8|9|10)$/.test(b.key))b.pos=[b.pos[0]-18,b.pos[1],b.pos[2]-82]
   }
   const scene=[...world('world/world_000'),...items]
   creator.ed.commit(scene,[])
  })
  await page.waitForTimeout(300)
  await page.screenshot({path:dest+'before.png'})
  await saveWorld(page,file)
  return
 }
 await enterSavedWorld(page,file)
 await page.waitForTimeout(420)
 await page.screenshot({path:dest+'open.png'})
}

// Switch directly from an attached camera to Build. A zoom in
// Standard before boarding distinguishes the starting eye from
// the last free eye and the camera that follows the subject.
export async function captureRide(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const fixed=process.argv.includes('--fixed')
 const target=process.argv.includes('--target')
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+(fixed?'fixedback-':target?'driverback-':'rideback-')+width+'/'
 await mkdir(dest,{recursive:true})
 await enterSavedWorld(page,'analysis/frames/'+(fixed?'camera':'cabin')+'-800/scene.zip')
 const steps=JSON.parse(await readFile(new URL(target?'desktop-driverback.json':'desktop-ride.json',import.meta.url)))
 const start=await page.evaluate(()=>creator.view.snapshot())
 let zoomed
 if(target)await holdPlay(page,5232)
 for(const [name,,x,y,panel] of steps){
  if(name==='jump'){
   // The recording catches the slow walker mid-turn. With this seed
   // longer viewer intervals allow the script to advance across whole
   // units. The camera still receives an ordinary Target click.
   const kind=await page.evaluate(([x,y])=>{
    const {view,play}=creator,period=play.frameMs
    for(const [n,ms] of [[100,80],[11,110],[44,101],[1,90]]){
     play.frameMs=ms
     for(let i=0;i<n;i++)play.step()
    }
    play.frameMs=period
    view.shadows.play(play.casters)
    view.draw()
    return view.aimAt({clientX:x,clientY:y},play).pose?.actor?.type
   },[x,y])
   assert.equal(kind,'Walker')
  }
  const v=fixed&&name.endsWith('attach')?145:y
  await page.mouse.click(Math.round(x*width/800),Math.round(v*width/800),{delay:85})
  await page.mouse.move(4,76)
  const stopped=name==='leave'||name==='end'
  await page.waitForFunction(([p,s])=>creator.panel.page===p&&!!creator.play!==s&&
   [...document.images].every(i=>i.complete),[panel,stopped])
  await page.waitForTimeout(760)
  if(name==='jump')await finishFrozenTravel(page)
  await page.waitForFunction(()=>!creator.view.navigator)
  const state=await page.evaluate(()=>[creator.view.snapshot(),creator.play?.mode])
  if(name==='zoom'||name==='jump'){
   zoomed=state[0]
   assert.notDeepEqual(zoomed,start)
   if(target)await page.evaluate(()=>{creator.play.paused=false})
  }
  if(panel==='follow')assert.equal(state[1],name==='eyes'?2:name==='turn'?3:1)
  if(stopped)assert.deepEqual(state[0],zoomed)
  await page.screenshot({path:dest+name+'.png'})
 }
}

// The PC records a frame every two host seconds. The number of VB
// 100 ms events delivered in that time varies between runs. Unwrap
// the moving hand (0.1 radians per event) to get columns 8 and 9
// of desktop-gauges.json. Advance the real VM to the timer boundary.
async function flightTime(page,target){
 await page.evaluate(target=>{
  const p=creator.play,clock=p.instrumentClock
  const prior=p.frameMs
  // With the low speed in this scene, slower viewer frames move the
  // aircraft down whole units during manual flight, as in the guest.
  if(p.controlled)p.frameMs=84
  while(p.elapsed<clock.start+100*target)p.step()
  p.frameMs=prior
 },target)
}

export async function capturePanels(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const gauge=['pilot','walker'].find(g=>process.argv.includes('--'+g))
 const cabin=!!gauge||process.argv.includes('--cabin')
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+(cabin?'cabin-':'dash-')+width+'/'
 await mkdir(dest,{recursive:true})
 if(cabin){
  await cabinWorld(page,dest,width)
  if(process.argv.includes('--prepare-cabin'))return
 }
 // In the small recording the two yellow cars crash with the list
 // still open. The next list has only three occupants. At 1024 all
 // five are still present. As in the dial tests below these clocks
 // and seeds are inferred, not read from the legacy guest.
 const reduced=!cabin&&width===800
 await holdPlay(page,cabin?64:reduced?1075890368:1821168320)
 const file=gauge?'gauges':cabin?'cabin':'dash'
 const steps=JSON.parse(await readFile(new URL('desktop-'+file+'.json',import.meta.url)))
 if(gauge==='walker')steps[2].splice(2,2,661,145)
 if(reduced){
  // From pilot through list, all presses fall on the blank feed
  // or the disabled dashboard. Only Standard closes the panel.
  for(const row of steps.slice(steps.findIndex(r=>r[0]==='pilot'),steps.findIndex(r=>r[0]==='free')))row.splice(4,row.length,'views')
 }
 for(const row of steps){
  const [name,,x,y,panel]=row
  const [kind=null,mode=1,manual=false]=gauge?
   [panel==='follow'?gauge==='pilot'?3:1:null,...row.slice(5)]:row.slice(5)
  const target=gauge==='pilot'&&row[width===800?7:8]
  if(target&&name.startsWith('manual'))await flightTime(page,target-38)
  // The legacy panel recording predates the guest clock trace.
  // Include the last period(s) of Automatic before the button press.
  // These time estimates reproduce the subsequent deceleration on
  // the VB dial, independent of the fully timed camera tests.
  if(!cabin&&name==='manual')await page.evaluate(n=>{
   const p=creator.play,prior=p.frameMs
   p.frameMs=145
   for(let i=0;i<n;i++)p.step()
   p.frameMs=prior
  },width===800?2:1)
  if(target&&(name==='auto'||name==='auto3'))await flightTime(page,target-3)
  await page.mouse.click(Math.round(x*width/800),Math.round(y*width/800),{delay:85})
  await page.mouse.move(4,76)
  await page.waitForFunction(p=>creator.panel.page===p,panel)
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  const opening={run:94,views:76,spectator:54,again:38,drive:width===800?48:44,pilot:35,auto:0}
  let stepsToRun=cabin?name==='run'?600:5:opening[name]??5
  if(target){
   await flightTime(page,target)
   stepsToRun=0
  }
  if(gauge==='walker'&&width===1024&&name==='run'){
   // The large recording starts part way through an automatic turn.
   // At the normal 40 ms period this very slow walker rounds each
   // displacement to zero and never reaches the random-turn branch.
   await page.evaluate(()=>{
    const p=creator.play,prior=p.frameMs
    for(let i=0;i<600;i++)p.step()
    p.frameMs=87
    for(let i=0;i<211;i++)p.step()
    p.frameMs=132
    p.step()
    p.frameMs=prior
   })
   stepsToRun=0
  }
  if(gauge==='walker'&&name.startsWith('manual')){
   await page.evaluate(([second,large])=>{
    const p=creator.play,prior=p.frameMs
    for(let i=0;i<4;i++)p.step()
    p.frameMs=large?80:second?103:88
    for(let i=0;i<(second?2:large?1:3);i++)p.step()
    p.frameMs=prior
   },[name==='manual2',width===1024])
  }
  const status=await page.evaluate(async ticks=>{
   const {play:p,view,panel}=creator
   if(p){
    for(let i=0;i<ticks;i++)p.step()
    view.shadows?.play(p.casters)
    if(panel.page==='follow'){
     const inst=p.instruments
     if(inst.horizons)await Promise.all([...inst.horizons,inst.glass].map(im=>im.decode()))
     inst.update(p.elapsed)
    }
    view.draw()
   }
   await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)))
   const props=p?.subject?.runtime?.props
   return [!!p,panel.page,p?.subject?p.suite.selectionType:null,p?.subject?p.mode:0,!!p?.controlled,
    props?.SPEED,props?.ROLL,props?.PITCH,p?.instrumentClock.tick,props?.BEARING,p?.subject?.item.key,p?.suite.count]
  },stepsToRun)
  console.log(name,JSON.stringify(status))
  assert.deepEqual(status.slice(0,5),[name!=='build',panel,kind,kind==null?0:mode,manual],name)
  if(target)assert.equal(status[8],target)
  if(!cabin&&name==='drive')assert.equal(status[10],reduced?'start#5':'start#3')
  if(!cabin&&name==='again')assert.equal(status[11],reduced?3:5)
  // The dial shows the absolute speed. Preserve recording order as
  // the truck slows down through zero and backs up. The large-layout
  // car follows a road and hands the throttle back at a different rate.
  if(!cabin&&name==='auto'){
   const readings=reduced?
    [['auto',29,1],['middle',78,1],['low',130,1],['reverse',179,-1],['coast',225,-1]]:
    [['coast',64,-1],['auto',80,-1]]
   let previous=0
   for(const [label,tick,direction]of readings){
    const result=await page.evaluate(n=>{
     const {play:p,view}=creator
     for(let i=0;i<n;i++)p.step()
     p.instruments.update(p.elapsed)
     view.shadows?.play(p.casters)
     view.draw()
     return [p.subject.item.key,p.subject.runtime.props.SPEED]
    },tick-previous)
    previous=tick
    console.log(label,JSON.stringify(result))
    assert.equal(result[0],reduced?'start#5':'start#3')
    assert.equal(Math.sign(result[1]),direction)
    await page.screenshot({path:dest+label+'.png'})
   }
  }else await page.screenshot({path:dest+(gauge?gauge+'-':'')+name+'.png'})
 }
}
