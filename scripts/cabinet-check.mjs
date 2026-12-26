// Include all moving cupboard parts and place them in different orientations.
// Also exercise the same doors in two vehicles, a model and disc scenery.
import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'
import {openReleaseCard} from './release-card.mjs'
import {saveWorld,enterSavedWorld,openLocalWorld} from './desktop-web.mjs'

const input='analysis/frames/cabinets-800/'
async function buildCabinets(page){
 await page.evaluate(()=>creator.stopHelp())
 const count=await page.evaluate(async()=>{
  const {base,cabinetWorld}=await import('/scripts/cabinet-world.mjs')
  const items=cabinetWorld()
  creator.ed.replaceWorld(items,base)
  creator.view.home()
  creator.view.presentSetup()
  return items.length
 })
 assert.equal(count,92)
}

export async function prepareCabinets(page){
 await mkdir(input,{recursive:true})
 await buildCabinets(page)
 await page.mouse.move(11,75)
 await page.waitForTimeout(450)
 await page.screenshot({path:input+'before.png'})
 await saveWorld(page,input+'scene.zip')
}

export async function captureCabinets(page){
 const engine=page.context().browser().browserType().name()
 const early=process.argv.includes('--early-camera')
 const local=process.argv.includes('--local-card')
 const folder=early?'game-800-cabinet-early/':'game-800-cabinets/'
 const dir='analysis/frames/'+(engine==='chromium'?'':engine+'/')+(local?'cabinet-local/':'')+folder
 await mkdir(dir,{recursive:true})
 const capture=async name=>{
  await page.mouse.move(11,75)
  await page.waitForFunction(()=>!creator.view.navigator&&!creator.ed.stepping)
  await page.waitForTimeout(480)
  if(early&&name!=='turn-7')return
  await page.screenshot({path:dir+name+'.png'})
 }
 const press=(x,y)=>page.mouse.click(x,y,{delay:86})
 if(local){
  await buildCabinets(page)
  await openLocalWorld(page)
  assert.deepEqual(await page.evaluate(()=>{
   const m=creator.ed.model
   return [m.length,m.filter(b=>b.shelfTurn).length,m.filter(b=>b.definition).length]
  }),[92,88,6])
 }else await enterSavedWorld(page,input+'scene.zip')
 await compareCabinets(page,press,capture,dir,early,false)
}

// Run the release with the real clock. Give the imported pair a later
// date than the one written on this Mac to match the order in Windows.
// The two input files keep exactly the bytes used in the guest.
export async function releaseCabinets({page,click,shot,dest}){
 await openReleaseCard({page,click},input+'scene.zip')
 const press=(x,y)=>page.mouse.click(x,y,{delay:86})
 const capture=async name=>{
  await page.mouse.move(11,75)
  if(name==='saved')await page.getByRole('button',{name:'World 2',exact:true}).waitFor()
  await shot(name,name==='home'||name==='aimed'?1950:name.startsWith('turn-')?1200:525,false)
 }
 await compareCabinets(page,press,capture,dest,false,true)
}

async function compareCabinets(page,press,capture,dir,early,release){
 await capture('opened')
 await press(657,445)
 await press(483,326)
 await capture('aimed')
 // The last turn in two Windows recordings differs by four pixels.
 // A 39 ms first step brings the parent into view at the closer threshold.
 // Exercise that timing without changing any camera pose or detail level.
 if(early)await page.evaluate(async()=>{
  const {Navigation}=await import('/src/camera.js')
  const advance=Navigation.prototype.advance
  let t0
  Navigation.prototype.advance=function(ms){
   if(this.vm.markers[6]===9){
    t0??=ms
    if(ms>t0){
     Navigation.prototype.advance=advance
     return advance.call(this,ms-1)
    }
   }
   return advance.call(this,ms)
  }
 })
 for(let i=1;i<=7;i++){
  await press(419,434)
  await capture('turn-'+i)
 }
 if(early)return
 await press(735,421)
 await capture('home')
 await press(483,326)
 await capture('selected')
 if(!release)assert.equal(await page.evaluate(()=>creator.ed.selected.length),1)
 for(const [key,name]of [['F6','f6'],['F6','f6-again'],['F3','f3'],['F3','f3-again']]){
  await page.keyboard.press(key,{delay:114})
  await capture(name)
 }
 await press(153,369)
 await capture('toy-box')
 // The guest clock is behind the Mac that exported the first card.
 // Put the new card before that import in the same filename ordering.
 if(!release)await page.clock.setFixedTime(new Date(2000,0,1))
 await press(69,348)
 await capture('saved')
 await saveWorld(page,dir+'world.zip')
}
