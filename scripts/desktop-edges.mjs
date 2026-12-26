// The VB5 Image controls use the loaded artwork's dimensions.
// Replay pairs of clicks at adjacent screen pixels. Confirm each
// result from the game screen, including changes to the history.
import {mkdir} from 'node:fs/promises'
import {cameraClock} from './desktop-examine.mjs'

export async function captureControlEdges(page){
 const width=page.viewportSize().width
 const scale=width/800
 const xy=(x,y)=>[Math.round(x*scale),Math.round(y*scale)]
 const engine=page.context().browser().browserType().name()
 const folder='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'edgecontrols'+width+'/'
 await mkdir(folder,{recursive:true})
 await cameraClock(page)
 const shot=async name=>{
  await page.mouse.move(...xy(14,78))
  await page.clock.runFor(1200)
  const status=await page.evaluate(async()=>{
   const {ed,panel,view}=creator
   await Promise.all([...document.images].filter(i=>i.src).map(i=>i.decode()))
   await afterPaint()
   return [panel.page,ed.mode,ed.selection.length,ed.history.length,ed.future.length,view.range]
  })
  console.log(name,status)
  await page.screenshot({path:folder+name+'.png'})
 }
 const press=async(name,[x,y],button='left')=>{
  await page.mouse.move(x,y)
  await page.clock.runFor(300)
  await page.mouse.down({button})
  await page.clock.runFor(200)
  await page.mouse.up({button})
  await page.clock.runFor(300)
  await shot(name)
 }
 const large=width===1024
 const [tx,ty]=large?[224,344]:[174,266]
 const [cx,cy]=large?[219,725]:[169,566]
 const [ux,uy]=large?[560,680]:[437,531]
 const [rx,ry]=large?[657,680]:[513,531]
 await shot('start')
 await press('toy-edge',[tx,ty])
 await press('first-close',xy(232,164))
 await press('toy-last',[tx-1,ty])
 await press('second-close',xy(232,164))
 await press('choose-edge',[cx,cy],'right')
 await press('choose-last',[cx,cy-1],'right')
 await press('choose-above',[cx,cy-2],'right')
 await press('truck',xy(614,305))
 await page.keyboard.down('F7')
 await page.clock.runFor(105)
 await page.keyboard.up('F7')
 await shot('paint')
 await press('undo-edge',[ux,uy])
 await press('undo-last',[ux-1,uy])
 await press('redo-edge',[rx,ry])
 await press('redo-last',[rx-1,ry])
 await press('undo-bottom',[ux-27,cy])
 await press('redo-bottom',[rx-27,cy-1])
 await press('again',xy(614,305))
 await press('home',xy(734,421))
}
