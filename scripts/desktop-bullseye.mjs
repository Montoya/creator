// The target game is on the first disc card in My Toy Box. It has a
// rotating base, a second hinge and a catapult on the linked platform.
import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'
import {saveWorld} from './desktop-web.mjs'
import {switchRocker} from './rocker-check.mjs'

const open=[
 ['box',152,364],['away',1,1,false],['choose',145,210],['entered',595,135,false],
 ['click',594,135],['loaded',1,1,false]
]
const returning=[
 ['save',69,348],['first',12,65,false],['menu',231,163],
 ['play',243,55],['build',185,53],['return',11,77,false],
 ['box2',152,364],['shelf',13,64,false],['again',69,348],['second',14,65,false],
 ['reopen',145,268],['import',595,135,false],['finish',594,135],['restored',11,72,false],
 ['last',69,348],['third',1,1,false]
]

async function* targetSteps(page,save){
 const scale=page.viewportSize().width/800
 const route=save?[...open,...returning]:[...open,['menu',231,163],['rest',1,1,false]]
 for(const [name,x,y,press=true]of route){
  const u=Math.round(x*scale),v=Math.round(y*scale)
  await page.mouse.move(u,v,{steps:4})
  if(press)await page.mouse.click(u,v,{delay:85})
  yield name
 }
}
const saveAt=name=>['loaded','shelf','restored'].includes(name)

// The ordinary Finder launch has no test API. Drive it using the
// same coordinates and compare the downloaded files after each visit.
export async function releaseTarget({page,shot,dest}){
 for await(const name of targetSteps(page,true)){
  if(name==='play')await page.waitForTimeout(500)
  else await shot(name,410,false)
  if(saveAt(name))await saveWorld(page,dest+name+'.zip')
 }
}

export async function enterTarget(page,save=false){
 const {width}=page.viewportSize()
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'aimsave'+width+'/'
 if(save)await mkdir(dest,{recursive:true})
 for await(const name of targetSteps(page,save)){
  if(name==='entered'||name==='import')await page.waitForFunction(()=>creator.ed.current==='myworlds/u0001-target'&&!creator.ed.held)
  if(save){
   await page.waitForFunction(()=>!creator.panel.writing&&!creator.panel.saving&&[...document.images].every(img=>img.complete))
   await page.waitForTimeout(222)
   if(name==='play')assert.deepEqual(await stock(page),[11,2744,11])
   if(name==='shelf')assert.deepEqual(await page.evaluate(()=>[creator.ed.model.length,creator.ed.recoveredShots.length]),[222,1])
   if(name!=='play')await page.screenshot({path:dest+name+'.png'})
   if(saveAt(name))await saveWorld(page,dest+name+'.zip')
  }
 }
 const state=await page.evaluate(()=>{
  const {ed}=creator
  return [ed.current,ed.model.length,ed.model.filter(b=>b.savedAssembly?.children).length,ed.model.filter(b=>b.viewerSlot!=null).length]
 })
 assert.deepEqual(state,['myworlds/u0001-target',223,2,223])
 if(!save)return
 // The saved copy has a new round. The earlier one remains in 975.
 await switchRocker(page)
 assert.deepEqual(await stock(page),[12,1699,12])
 await switchRocker(page)
 assert.deepEqual(await page.evaluate(()=>[creator.ed.model.length,creator.ed.recoveredShots.length]),[222,2])
 console.log('Loaded, played and saved Target, then reopened the first card and played again at',width)
}

async function stock(page){
 return page.evaluate(()=>{
  const {stock}=creator.play.projectiles
  return [stock.length,stock[0],new Set(stock).size]
 })
}
