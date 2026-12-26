// Exchange a Play save with the original Windows program through the
// release UI. Leave the real clock and the real random stream running.
import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'
import {unzipSync} from 'three/addons/libs/fflate.module.js'
import {switchRocker} from './rocker-check.mjs'
import {saveWorld} from './desktop-web.mjs'

export async function releaseTraffic({page,click,shot,dest},roles=false){
 const open=async (name,files)=>{
  await page.keyboard.press('?')
  const pick=page.waitForEvent('filechooser')
  await click(name)
  await (await pick).setFiles(files)
 }
 const world=page.locator('#world')
 const load=async label=>{
  await click(label)
  await page.waitForSelector('#world[data-mode=holding]')
  await page.mouse.move(595,135)
  await page.waitForFunction(()=>document.querySelector('#world').dataset.mode!=='holding')
  await page.mouse.click(594,135,{delay:94})
  await click('Main menu')
  await page.mouse.move(11,75)
 }
 const saved=roles?'roles-800/scene.zip':'neighbour1return/world.zip'
 await open('Add to My Toy Box','analysis/frames/'+saved)
 await load('World 1')
 if(!roles){
  await click('My Toy Box')
  await page.mouse.move(11,78)
  await saveWorld(page,dest+'reopened.zip')
  await page.mouse.click(69,348,{delay:94})
  await page.mouse.move(1,1)
  await page.getByRole('button',{name:'World 2',exact:true}).waitFor()
  await click('Main menu')
 }
 await shot('loaded',475)
 // A different ignition time is expected here. Require movement,
 // return to Build and export the result, including its preview.
 await switchRocker(page)
 await page.mouse.move(1,1)
 await page.waitForTimeout(370)
 const first=await world.screenshot()
 for(let attempt=0;;attempt++){
  await page.waitForTimeout(610)
  if(!(await world.screenshot()).equals(first))break
  assert(attempt<10,'No movement after switching to Play')
 }
 await page.waitForTimeout(940)
 await switchRocker(page)
 await page.mouse.move(1,1)
 if(roles)await shot('build',380)
 await saveWorld(page,dest+'live.zip')
 if(roles)return
 // Transfer the Windows re-save through the two-file import, including
 // the PC thumbnail. IDB must return a new card for the second visit.
 const zip=await readFile('analysis/windows/neighbour1reload-overlay.zip')
 const entries=unzipSync(zip,{filter:f=>/\/myworlds\/w\d{14}\.(bmp|lca)$/i.test(f.name)})
 const names=Object.keys(entries).sort()
 assert.equal(names.length,4)
 const files=names.slice(0,2).map(k=>({name:k.split('/').at(-1),buffer:Buffer.from(entries[k]),mimeType:'application/octet-stream'}))
 await open('Add to My Toy Box',files)
 await load('World 3')
 await saveWorld(page,dest+'imported.zip')
}
