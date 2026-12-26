import assert from 'node:assert/strict'
import {pressCommand} from './keyboard-check.mjs'

// A local LCA opened through the file picker comes in through a different
// path from a world on the catalogue. Keep the two orders of the loaded
// roots, the private shape attributes and all script data across reload.
export async function worldFiles(page){
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 const save=async()=>{
  await page.keyboard.press('?')
  await click('Save to file')
  const ready=page.waitForEvent('download',{timeout:15000})
  await click('World (.lca)')
  const download=await ready
  const parts=[]
  for await(const chunk of await download.createReadStream())parts.push(chunk)
  await download.delete()
  return Buffer.concat(parts)
 }
 const summary=()=>page.evaluate(()=>{
  const {ed}=creator
  return [ed.current,ed.model.map(b=>[b.viewerSlot,b.cadOrder,b.pos,b.rot])]
 })
 let total=0
 for(let i=0;i<10;i++){
  const name='world_00'+i+'.lca'
  await page.keyboard.press('?')
  const picker=page.waitForEvent('filechooser')
  await click('Open file')
  await (await picker).setFiles('analysis/game/content/world/'+name)
  await page.waitForFunction(n=>creator.ed.current===n,name,{timeout:12000})
  const before=await summary()
  const data=await save()
  await page.reload({waitUntil:'networkidle'})
  await page.waitForFunction(()=>window.creator?.ed)
  assert.deepEqual(await summary(),before,name+' autosave')
  const after=await save()
  assert(data.length>0&&data.equals(after),name+' export after browser restart')
  total+=data.length
  console.log(name,before[1].length,'pieces,',data.length,'bytes')
 }
 console.log('All ten file imports reopened and re-exported identically,',total,'bytes')
}

export async function importBrowser(page){
 const start=async()=>{
  await page.mouse.move(45,130)
  return page.evaluate(async()=>{
   const {make}=await import('/src/data.js')
   const {ed,view}=creator
   ed.replaceWorld([make('bricks/00020403_l300100',[72,0,120],3)],'test')
   view.restore({focus:[75,2,121],azimuth:0,pitch:.42,range:14.5})
   view.draw()
   ed.pick('bricks/00020203_l300300')
   window.samples=[]
   return Object.values(view.project([74,1.2,121]))
  })
 }
 const object=()=>page.evaluate(()=>creator.ed.model.at(-1))
 await page.evaluate(async()=>{
  const {ImportLoop}=await import('/src/drag.js')
  const frame=ImportLoop.prototype.frame
  ImportLoop.prototype.frame=function(...args){
   const value=frame.apply(this,args)
   samples.push([this.script.offset,this.file.Load,performance.now()])
   return value
  }
 })
 for(const action of ['left','right','Escape','Delete']){
  const point=await start()
  await page.mouse.move(...point)
  await page.waitForFunction(()=>creator.ed.held?.next?.length===1&&creator.buildPointer.frame===null)
  const {block,events}=await page.evaluate(()=>({block:creator.ed.held.next[0],events:samples}))
  assert.deepEqual(events.slice(0,5).map(row=>row.slice(0,2)),[[6146,0],[6146,0],[6188,1],[6209,0],[7939,0]])
  assert(events[4][2]-events[0][2]>=140)
  assert.deepEqual(block.pos,[73,1.2,120])
  if(['Escape','Delete'].includes(action)){
   await pressCommand(page,action)
   assert.equal(await page.evaluate(()=>creator.ed.model.length),1)
   assert.equal(await page.evaluate(()=>samples.at(-1)[0]),0)
   await pressCommand(page,'F4')
  }else{
   await page.mouse.down({button:action})
   await page.mouse.up({button:action})
   assert.deepEqual(await page.evaluate(()=>samples.slice(-2).map(row=>row[0])),[9542,0])
  }
  assert.deepEqual(await object(),block)
  await pressCommand(page,'F3')
  assert.equal(await page.evaluate(()=>creator.ed.model.length),1)
 }
 const position=await start()
 // Windows keeps the brick in hand if the mouse is already down
 // when the viewer first samples the import. Move, then press to place.
 await page.mouse.click(...position)
 assert.equal(await page.evaluate(()=>creator.ed.model.length),1)
 assert.ok(await page.evaluate(()=>creator.ed.held?.earlyPress))
 await page.mouse.move(position[0]+1,position[1])
 await page.mouse.move(...position)
 await page.waitForFunction(()=>creator.ed.held?.next?.length===1&&creator.buildPointer.frame===null)
 await page.mouse.click(...position)
 assert.deepEqual((await object()).pos,[73,1.2,120])
 assert.equal(await page.evaluate(()=>creator.ed.model.length),2)
 console.log('Import waits, left and right placement, quick click, Escape, Delete, Undo and Redo passed')
}
