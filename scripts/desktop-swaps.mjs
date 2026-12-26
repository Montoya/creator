// Stay on the saved-world shelf. Visit two copies of the opening
// world with the disc Target card between them. Compare the five
// downloaded worlds and the five previews independently of autosave.
import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'
import {saveWorld} from './desktop-web.mjs'

async function visit({page,dest,shot,check}){
 const scale=page.viewportSize().width/800
 async function point(name,x,y,press=false){
  const u=Math.round(x*scale),v=Math.round(y*scale)
  await page.mouse.move(u,v,{steps:4})
  if(press)await page.mouse.click(u,v,{delay:85})
  if(name.startsWith('save'))await page.getByRole('button',{name:'Save',exact:true}).waitFor()
  if(name.startsWith('save'))await page.waitForFunction(()=>!document.querySelector('.writing'))
  await shot(name,410,false)
 }
 async function snapshot(i){
  // SaveWorld runs before the 98 x 68 SavePic pass. The latter
  // can change a distant tile's stored choice of detail.
  await saveWorld(page,dest+'world'+i+'.zip')
  await point('save'+i,69,348,true)
  await point('card'+i,11,72)
  if(check)await check(i)
 }
 await point('box',152,364,true)
 await point('away',1,1)
 await snapshot(1)
 for(const [i,y]of [[2,268],[3,210],[4,268],[5,348]]){
  await point('pick'+i,145,y,true)
  await point('enter'+i,595,135)
  await point('click'+i,594,135,true)
  await point('load'+i,11,76)
  await snapshot(i)
 }
}
export {visit as releaseSwaps}

export async function swapCards(page){
 const {width}=page.viewportSize()
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'swaps'+width+'/'
 await mkdir(dest,{recursive:true})
 const shot=async name=>{
  if(name.startsWith('enter'))await page.waitForFunction(()=>!creator.ed.held)
  await page.waitForFunction(()=>!creator.panel.saving&&[...document.images].every(i=>i.complete))
  await page.waitForTimeout(290)
  await page.screenshot({path:dest+name+'.png'})
 }
 const check=async i=>{
  const state=await page.evaluate(()=>{
   const {ed,panel}=creator
   return [ed.current,ed.model.length,ed.model.filter(b=>b.viewerSlot!=null).length,
    ed.model.filter(b=>b.liveSlots).length,panel.saved.world.length]
  })
  const count=i===3?223:89
  assert.deepEqual(state,[i===3?'myworlds/u0001-target':'start',count,i===1?0:count,[0,0,223,70,74][i-1],i])
 }
 await visit({page,dest,shot,check})
 console.log('Saved five worlds across four My Toy Box changes at',width)
}
