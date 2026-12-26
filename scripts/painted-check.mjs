// Check the first F7 after a world load, then after a selection load.
import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'
import {saveWorld,openLocalWorld,enterSavedWorld,captureActionPhase} from './desktop-web.mjs'

const input='analysis/frames/painted-800/'
const park=page=>page.mouse.move(11,75)
async function build(page){
 const size=await page.evaluate(async()=>{
  const {base,paintedWorld}=await import('/scripts/painted-world.mjs')
  const items=paintedWorld()
  creator.ed.replaceWorld(items,base)
  creator.view.home()
  creator.view.presentSetup()
  return items.length
 })
 assert.equal(size,153)
}
export async function paintedCheck(page,prepare){
 await page.evaluate(()=>creator.stopHelp())
 if(prepare){
  await mkdir(input,{recursive:true})
  await build(page)
  await park(page)
  await page.waitForTimeout(480)
  await page.screenshot({path:input+'before.png'})
  // Put this original after the new world in the Toy Box for both runs.
  await page.clock.setFixedTime(new Date(2034,0,1))
  await saveWorld(page,input+'scene.zip')
  return
 }
 const local=process.argv.includes('--local-card')
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+
  (local?'painted-local/':'')+'game-800-painted/'
 await mkdir(dest,{recursive:true})
 if(local){
  await build(page)
  await openLocalWorld(page)
 }else await enterSavedWorld(page,input+'scene.zip')
 await page.clock.setFixedTime(new Date(2000,0,1))
 const colours={selected:0,red:1,turned:1,blue:2,green:3,placed:0,again:1,face:1}
 await route(page,dest,async name=>{
  await page.waitForTimeout(480)
  await page.waitForFunction(()=>!creator.view.navigator&&!creator.ed.stepping&&!creator.panel.writing)
  if(name in colours){
   const value=await page.evaluate(async()=>{
    const {paintOptions}=await import('/src/commands.js')
    const {ed}=creator
    return [ed.model.length,ed.selected.length,paintOptions(ed.selected).current]
   })
   const placed=['placed','again','face'].includes(name)
   assert.deepEqual(value,[placed?154:153,1,colours[name]],name)
  }
  const path=dest+name+'.png'
  if(!await captureActionPhase(page,'painted',name,path))await page.screenshot({path})
 })
}

export async function releasePainted({page,click,shot,dest}){
 await page.keyboard.press('?')
 const pick=page.waitForEvent('filechooser')
 await click('Add to My Toy Box')
 await (await pick).setFiles(input+'scene.zip')
 await click('World 1')
 await page.waitForSelector('#world[data-mode=holding]')
 await page.mouse.move(595,135)
 await page.waitForFunction(()=>document.querySelector('#world').dataset.mode!=='holding')
 await page.mouse.click(594,135,{delay:95})
 await click('Main menu')
 await route(page,dest,name=>shot(name,560,false))
}

async function route(page,dest,shot){
 const press=(x,y)=>page.mouse.click(x,y,{delay:95})
 const capture=async name=>{
  await park(page)
  await shot(name)
 }
 const key=async (k,name)=>{
  await page.keyboard.press(k,{delay:114})
  await capture(name)
 }
 const waitCard=name=>page.getByRole('button',{name,exact:true}).waitFor()
 await capture('opened')
 await press(487,324)
 await capture('selected')
 await key('F7','red')
 await key('F6','turned')
 await key('F7','blue')
 await key('F7','green')
 await press(153,369)
 await capture('shelf')
 await press(65,279)
 await capture('models')
 await press(69,348)
 await waitCard('Model 1')
 await capture('model-saved')
 await saveWorld(page,dest+'model.zip',true)
 await press(159,282)
 await page.waitForSelector('#world[data-mode=holding]')
 await page.mouse.move(670,309)
 await page.waitForTimeout(380)
 await page.mouse.move(662,325)
 await page.waitForTimeout(360)
 await press(662,325)
 await capture('placed')
 await key('F7','again')
 await key('F6','face')
 await press(69,213)
 await capture('worlds')
 await press(69,348)
 await waitCard('World 2')
 await capture('world-saved')
 await saveWorld(page,dest+'world.zip')
 await press(235,165)
 await capture('done')
}
