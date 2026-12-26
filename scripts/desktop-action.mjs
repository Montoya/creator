// Exercise the action forms using a browser-built world on both systems.
import {mkdir,readFile} from 'node:fs/promises'
import {saveWorld} from './desktop-web.mjs'
import {compareGuide,settleAction} from './desktop-guides.mjs'
import assert from 'node:assert/strict'

const pieces=[
 ['400_040403_l9260',55,114],
 ['400_010206_l453100',68,115],
 ['990_destructa',81,115],
 ['001_aerial',93,115]
]

export async function captureAction(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const folder='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'action-'+width+'/'
 await mkdir(folder,{recursive:true})
 const button=name=>page.getByRole('button',{name,exact:true})
 const click=name=>button(name).click()
 async function shot(name){
  await page.mouse.move(9,21)
  await page.waitForFunction(()=>[...document.images].every(img=>img.complete))
  await page.waitForTimeout(290)
  if(process.argv.includes('--guide-motion'))await compareGuide(page,name)
  await settleAction(page,name)
  await page.screenshot({path:folder+name+'.png'})
 }
 if(process.argv.includes('--prepare-actions')){
  assert.equal(width,800)
  await page.evaluate(async pieces=>{
   const {make,world}=await import('/src/data.js')
   const items=pieces.map(([key,x,z])=>make('action/'+key,[x,0,z]))
   creator.ed.commit([...world('world/world_000'),...items],[])
  },pieces)
  await shot('before')
  await saveWorld(page,folder+'scene.zip')
  return
 }
 await page.keyboard.press('?')
 const pick=page.waitForEvent('filechooser')
 await click('Add to My Toy Box')
 await (await pick).setFiles('analysis/frames/action-800/scene.zip')
 await click('World 1')
 await page.waitForFunction(()=>creator.ed.held?.saved)
 const scale=width/800
 const press=(x,y)=>page.mouse.click(Math.round(x*scale),Math.round(y*scale),{delay:85})
 await page.mouse.move(595*scale,135*scale)
 await page.waitForFunction(()=>!creator.ed.held)
 await press(594,135)
 await click('Main menu')
 await click('LEGO Toy Box')
 if(process.argv.includes('--inspect-only')){
  assert.equal(width,800)
  await saveWorld(page,folder+'untouched.zip')
  await press(430,331)
  await click('Action')
  await page.waitForFunction(()=>!!creator.guides.advance)
  await click('Finish action')
  await saveWorld(page,folder+'inspected.zip')
  return
 }
 await shot('open')
 const {edits,wide}=JSON.parse(await readFile(new URL('./desktop-actions.json',import.meta.url)))
 const point=(x,y)=>[Math.round(x*scale),Math.round(y*scale)]
 for(const [name,x,y,to,end]of edits){
  const start=width===1024&&wide[name]||point(x,y)
  if(to!=null){
   await page.mouse.move(...start)
   await page.mouse.down()
   await page.mouse.move(...point(to,end),{steps:4})
   await page.mouse.up()
  }else await page.mouse.click(...start,{delay:85})
  await shot(name)
  const state=await page.evaluate(()=>[creator.panel.page,creator.ed.selected.map(b=>[b.key,b.changes])])
  console.log(name,JSON.stringify(state))
  if(['spin','hinge','charge','radio'].includes(name))assert.equal(state[0],'properties')
  if(name==='own'){
   assert.equal(state[0],'own')
   await saveWorld(page,folder+'edited.zip')
   const hits=await page.evaluate(async()=>{
    await creator.ed.store()
    return creator.ed.savedPieces.filter(b=>b.hitIds).map(b=>[b.key,b.hitIds])
   })
   assert(hits.length>0)
   await page.reload({waitUntil:'networkidle'})
   await page.waitForFunction(()=>window.creator?.ed?.restored)
   assert.deepEqual(await page.evaluate(()=>creator.ed.savedPieces.filter(b=>b.hitIds).map(b=>[b.key,b.hitIds])),hits)
   await saveWorld(page,folder+'reloaded.zip')
   break
  }
 }
}
