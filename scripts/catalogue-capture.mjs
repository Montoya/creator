// Reopen a build containing a mixed subset of the CD catalogue. The
// browser and Windows tests share the same input archive for each set.
import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'
import {saveWorld,enterSavedWorld} from './desktop-web.mjs'
import {displayCount} from './catalogue-world.mjs'
import {clockSeed} from '../src/random.js'
import {returnTiming} from './catalogue-timing.mjs'
export {returnTiming}
const input='analysis/frames/display-800/'
// Compare the very first Build view of the PC game to select the
// stored camera, or the one-unit shift caused by Home at startup.
export const usesStoredEye=i=>[6,20,21,31,36].includes(i)
export {displayCount}

export async function prepareDisplays(page,folder=input){
 await mkdir(folder,{recursive:true})
 await page.evaluate(()=>creator.stopHelp())
 for(const i of [...Array(displayCount).keys(),null]){
  const name=i==null?'all':'display'+i
  const info=await page.evaluate(async i=>{
   const {catalogueDisplay,displayBase}=await import('/scripts/catalogue-world.mjs')
   const {items,entries}=catalogueDisplay(i??undefined)
   creator.ed.replaceWorld(items,displayBase)
   creator.view.home()
   creator.view.presentSetup()
   return [items.length,entries.length]
  },i)
  console.log(name,info[0],'pieces from',info[1],'catalogue entries')
  await page.mouse.move(11,75)
  await page.waitForTimeout(420)
  await page.screenshot({path:folder+name+'.png'})
  // Use different filenames and a stable order relative to the guest.
  await page.clock.setFixedTime(new Date(2034,1,1,0,0,i??displayCount))
  await saveWorld(page,folder+name+'.zip')
 }
}

export const afterStoredEye=i=>[3,26].includes(i)
export const savedLater=i=>[22,23,24,25,26,28,29,30,31,32,33,34,35,36,38,39].includes(i)
async function visitPlay(page,i){
 const [date,steps]=returnTiming(i)
 const timing=[clockSeed(date),steps]
 await page.evaluate(async([seed,steps])=>{
  const {scriptRandom}=await import('/src/random.js')
  scriptRandom.seed(seed)
  creator.switch()
  const {play}=creator
  cancelAnimationFrame(play.frame)
  for(let t=0;t<steps;t++)play.step()
  creator.switch()
  await creator.ed.store()
 },timing)
}

export async function captureDisplay(page,which,source=input,after=false){
 const engine=page.context().browser().browserType().name()
 assert(which==='all'||/^\d+$/.test(which)&&Number(which)<displayCount)
 const file=which==='all'?'all':'display'+which
 const name=after?'displayplay'+which:file
 const dir='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'game-800-'+name+'/'
 await mkdir(dir,{recursive:true})
 const press=(x,y)=>page.mouse.click(x,y,{delay:95})
 const shot=async key=>{
  await page.mouse.move(11,75)
  await page.waitForFunction(()=>!creator.view.navigator&&!creator.panel.writing)
  await page.waitForTimeout(500)
  await page.screenshot({path:dir+key+'.png'})
 }
 await page.evaluate(()=>creator.stopHelp())
 await enterSavedWorld(page,source+file+'.zip',{home:after})
 if(after){
  await visitPlay(page,Number(which))
  await shot('build')
 }else{
  await shot('opened')
  await page.getByRole('button',{name:'Main menu',exact:true}).click()
 }
 // Keep the two dates in the same order as the guest.
 await page.clock.setFixedTime(new Date(after&&savedLater(Number(which))?2099:2000,0,1))
 await press(153,369)
 await page.waitForTimeout(450)
 // SaveWorld precedes SavePic. The preview has a wider view and
 // can change the detail level retained for the next save.
 await saveWorld(page,dir+'world.zip')
 await press(69,348)
 await page.waitForFunction(()=>!creator.panel.writing&&creator.panel.saved.world.length===2)
 await shot('saved')
 await press(235,165)
 await shot('home')
 if(!after&&which==='15'&&process.argv.includes('--save-again')){
  await page.clock.setFixedTime(new Date(2000,0,2))
  await press(153,369)
  await page.waitForTimeout(450)
  await saveWorld(page,dir+'second.zip')
  await press(69,348)
  await page.waitForFunction(()=>!creator.panel.writing&&creator.panel.saved.world.length===3)
  await shot('second')
  await press(235,165)
  await shot('returned')
 }
}

// A camera turn changes the projected spring without changing the
// orientation that a player will get when the file opens again.
export async function captureSpringAngles(page){
 const engine=page.context().browser().browserType().name()
 const folder='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'game-800-springangles/'
 await mkdir(folder,{recursive:true})
 const press=async(x,y)=>{
  await page.mouse.click(x,y,{delay:95})
  await page.mouse.move(11,75)
  await page.waitForTimeout(400)
  await page.waitForFunction(()=>!creator.view.navigator&&!creator.panel.writing)
 }
 const shot=async name=>{
  await page.waitForTimeout(400)
  await page.screenshot({path:folder+name+'.png'})
 }
 await page.evaluate(()=>creator.stopHelp())
 await enterSavedWorld(page,'analysis/frames/springs-800/scene.zip')
 await shot('opened')
 for(let i=1;i<=3;i++){
  await press(419,434)
  await shot('turn-'+i)
  if(i===2)continue
  const slot=i===1?1:2
  // The guest created both of these after the imported scene.
  // Its card list is ordered by the date encoded in the filename.
  await page.clock.setFixedTime(new Date(2099,0,slot))
  await press(153,369)
  await press(69,348)
  await page.waitForFunction(n=>!creator.panel.writing&&creator.panel.saved.world.length===n,slot+1)
  await shot('saved-'+slot)
  await saveWorld(page,folder+'world-'+slot+'.zip')
  await press(235,165)
  const yaw=await page.evaluate(async()=>{
   const {cameraWords}=await import('/src/numeric.js')
   return cameraWords(creator.view.camera)[1]
  })
  console.log('Spring view',slot,'camera Y',yaw)
 }
}
