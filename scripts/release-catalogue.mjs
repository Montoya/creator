// Play the mixed catalogue and camera tests through the public controls
// of the packaged game. Only the Play return sets the browser clock.
import {saveWorld} from './desktop-web.mjs'
import {openReleaseCard} from './release-card.mjs'

const input='analysis/frames/'
function controls({page,shot}){
 const press=async(x,y)=>{
  await page.mouse.click(x,y,{delay:95})
  await page.mouse.move(11,75)
 }
 const capture=(name,wait=560)=>shot(name,wait,false)
 const store=async slot=>{
  // Keep the recorded mouse position. A missed press and a failed
  // storage transaction both used to report only a missing thumbnail.
  const trace=await page.evaluateHandle(()=>{
   const events=[]
   const clicks=e=>events.push([e.type,e.target.closest('button')?.title,e.clientX,e.clientY])
   const types=['pointerdown','pointerup','click']
   for(const type of types)document.addEventListener(type,clicks,true)
   const notice=document.querySelector('output')
   const observer=new MutationObserver(()=>events.push(['notice',notice.textContent]))
   observer.observe(notice,{childList:true,subtree:true})
   return {events,end(){
    for(const type of types)document.removeEventListener(type,clicks,true)
    observer.disconnect()
   }}
  })
  try{
   await press(69,348)
   await page.getByRole('button',{name:'World '+(slot+1),exact:true}).waitFor()
  }catch(error){
   console.error('My Toy Box save',slot+1,await trace.evaluate(t=>t.events))
   throw error
  }finally{
   await trace.evaluate(t=>t.end())
   await trace.dispose()
  }
 }
 return {press,capture,store}
}

export async function releaseDisplay(ctx,index){
 const {page,click,dest}=ctx
 const {press,capture,store}=controls(ctx)
 await openReleaseCard(ctx,input+'display-800/display'+index+'.zip',{menu:false})
 await capture('opened')
 await click('Main menu')
 // Windows writes the world before drawing its preview. The preview
 // changes the detail setting of one object on the second save of #15.
 for(let slot=1;slot<=(index===15?2:1);slot++){
  await press(153,369)
  await page.waitForTimeout(450)
  await saveWorld(page,dest+(slot===1?'world':'second')+'.zip')
  await store(slot)
  await capture(slot===1?'saved':'second')
  await press(235,165)
  await capture(slot===1?'home':'returned')
 }
}


// These extra recordings control the browser's clock at launch and
// around the rocker. Build, Play and both saves use only the game UI.
export async function prepareReturn(page,index){
 const {returnTiming}=await import('./catalogue-capture.mjs')
 const [start]=returnTiming(index)
 await page.clock.install({time:new Date(start.getTime()-60000)})
 await page.clock.pauseAt(start)
}

export async function releaseReturn(ctx,index){
 const {page,click,dest}=ctx
 const {savedLater,returnTiming}=await import('./catalogue-capture.mjs')
 const [start,steps]=returnTiming(index)
 const {press,capture,store}=controls(ctx)
 await openReleaseCard(ctx,input+'display-800/display'+index+'.zip',{first:savedLater(index)})
 const rocker=page.getByRole('button',{name:'Build / Play',exact:true})
 await rocker.waitFor()
 await page.clock.pauseAt(new Date(start.getTime()+3600000))
 await page.mouse.click(243,51)
 if(await rocker.getAttribute('aria-pressed')!=='true')throw Error('Play switch did not engage')
 // Browser animation callbacks arrive every 16 ms. Stop between the
 // requested 40 ms game step and the next one, even on an odd step.
 if(steps)await page.clock.runFor(steps*40+16)
 await page.mouse.click(191,50)
 if(await rocker.getAttribute('aria-pressed')!=='false')throw Error('Build switch did not engage')
 await page.clock.resume()
 await page.mouse.move(11,75)
 await capture('build')
 await press(153,369)
 await page.waitForTimeout(450)
 await saveWorld(page,dest+'world.zip')
 await store(1)
 await capture('saved')
 await click('Main menu')
 await capture('home')
}

export async function releaseSpringAngles(ctx){
 const {page,dest}=ctx
 const {press,capture,store}=controls(ctx)
 await openReleaseCard(ctx,input+'springs-800/scene.zip',{first:true})
 await capture('opened')
 for(let step=1;step<=3;step++){
  await press(419,434)
  await capture('turn-'+step,1280)
  if(step===2)continue
  const slot=step===1?1:2
  await press(153,369)
  await page.waitForTimeout(430)
  await store(slot)
  await capture('saved-'+slot)
  await saveWorld(page,dest+'world-'+slot+'.zip')
  await press(235,165)
  await page.waitForTimeout(430)
 }
}
