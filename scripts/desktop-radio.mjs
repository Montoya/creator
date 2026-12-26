// Use the two aerial programs without a minifigure. Save the scenes
// with the ordinary web exporter, then load each save in Windows.
import {mkdir} from 'node:fs/promises'
import {saveWorld,enterSavedWorld} from './desktop-web.mjs'
import assert from 'node:assert/strict'

async function radioWorld(flying){
 const {make,spec,world}=await import('/src/data.js')
 const model=world('world/world_000')
 if(flying){
  const air=world('world/world_002').filter(b=>/^world\/world_002#(4|5|6|7|8)$/.test(b.key))
  for(const b of air){
   b.pos=[b.pos[0]+3,b.pos[1]+15.2,b.pos[2]+36]
   if(spec(b.key).kind==='aerial')b.changes={TYPE:3,'MAXIMUM SPEED':.42,'MAXIMUM ACCELERATION':1.5,
    'PATH LENGTH':120,'PATH WIDTH':120,'FIGURE-OF-EIGHT':false,'FOLLOW ROADS':false}
  }
  model.push(...air)
  for(let z=59;z<=143;z+=12){
   for(const x of [71,77])model.push({...make('bricks/05061201_l302800',[x,0,z]),color:7})
   model.push({...make('bricks/05020401_l302000',[76,.4,z+4]),color:4})
  }
 }else{
  const car=world('start').filter(b=>/^start#(0|7|8|9|10)$/.test(b.key))
  for(const b of car)b.pos=[b.pos[0]+6,b.pos[1],b.pos[2]-24]
  const aerial=make('action/001_aerial',[75.5,3.2,170.5])
  aerial.changes={TYPE:2,'MAXIMUM SPEED':.36,'MAXIMUM ACCELERATION':1.5,
   'PATH LENGTH':120,'PATH WIDTH':120,'FOLLOW ROADS':false}
  model.push(...car,aerial)
 }
 for(const [x,z,h,c] of [[62,152,4,1],[86,152,5,2],[64,138,8,4],[84,141,2,3],[63,121,5,0],[87,121,7,3]]){
  for(let i=0;i<h;i++)model.push({...make('bricks/00020203_l300300',[x,1.2*i,z]),color:(i+c)%5})
 }
 for(const [x,z] of [[55,106],[94,116],[55,149],[94,162]])model.push(make('bricks/20050519_l347100',[x,0,z]))
 creator.ed.commit(model,[])
}

export async function prepareRadio(page,flying){
 assert.equal(page.viewportSize().width,800)
 const path='analysis/frames/'+(flying?'radioair':'radiocar')+'-800/'
 await mkdir(path,{recursive:true})
 await page.evaluate(radioWorld,flying)
 await page.screenshot({path:path+'before.png'})
 await saveWorld(page,path+'scene.zip')
 const reload=async()=>{
  await page.reload({waitUntil:'networkidle'})
  await page.waitForFunction(()=>!!window.creator)
 }
 await reload()
 await enterSavedWorld(page,path+'scene.zip')
 await page.screenshot({path:path+'opened.png'})
 const result=await page.evaluate(()=>{
  creator.switch()
  const p=creator.play
  p.paused=true
  const [unit]=p.units
  return [p.units.length,unit.type,unit.movable,unit.group.length,unit.runtime.program.name]
 })
 assert.deepEqual(result,[1,'Aerial',true,flying?5:6,flying?'radioFly':'radioDrive'])
 console.log(path+'scene.zip',result)
}
