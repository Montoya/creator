// Keep these tests separate from the normal Windows comparison. The
// reference guest has an experimental x87 tag correction. Replay the
// actual pointer paths on an ordinary browser without a Windows guest.
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'
import {enterSavedWorld} from './desktop-web.mjs'

export async function panelReplay(page){
 const engine=page.context().browser().browserType().name()
 const root='analysis/frames/'+(engine==='chromium'?'':engine+'/')
 const disc=process.argv.includes('--stored-eye')
 assert.equal(page.viewportSize().width,800)
 await enterSavedWorld(page,'analysis/frames/single-charge/scene.zip')
 for(const name of ['directvalue','movevalue','green']){
  const {actions}=JSON.parse(await readFile('analysis/windows/'+name+'.json'))
  const folder=root+'panel-'+name+(disc?'-disc/':'/')
  await mkdir(folder,{recursive:true})
  const steps=actions.filter(([time])=>time>=247)
  for(const frame of [60,64,69,73,78,81,83,85]){
   while(steps.length&&steps[0][0]<=frame*4){
    const [time,kind,x,y]=steps.shift()
    await page.mouse.move(x,y,{steps:kind==='jump'?1:4})
    if(kind!=='click')continue
    await page.mouse.click(x,y,{delay:85})
    if(time===247)await page.waitForFunction(()=>creator.play)
    if(time===267)await page.waitForFunction(()=>creator.panel.page==='detonators')
    if(time===283)await page.waitForFunction(()=>{
     const p=creator.play.explosives
     return p.counters[24]===0&&!p.fragments.active.length
    },null,{timeout:18000})
    if(time===308)await page.waitForFunction(()=>creator.panel.page==='main')
    if(time===319)await page.waitForFunction(()=>!creator.play)
   }
   await page.waitForFunction(()=>[...document.images].every(image=>image.complete))
   await page.waitForTimeout(180)
   const state=await page.evaluate(()=>[!!creator.play,creator.panel.page,creator.play?.explosives.counters[24]??null])
   const play=frame>60&&frame<81
   assert.deepEqual(state,[play,frame===69||frame===73?'detonators':'main',play?+(name!=='green'||frame<73):null])
   await page.screenshot({path:folder+frame+'.png'})
  }
 }
 console.log('Three detonator paths restored the original build')
}
