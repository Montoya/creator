// Round-trip a large construction using the normal Finder launcher,
// file picker and editor controls. Use fresh browser storage for each
// import. This test never needs the development game API.
import {readFile,mkdir,writeFile} from 'node:fs/promises'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,make,spec,world,unit} from '../src/data.js'
import {restorePieces} from '../src/backup.js'
import {colourProfile,defaultColour} from '../src/colours.js'
import {localCreator} from './serve-check.mjs'
import {quietPage} from './quiet-page.mjs'

export const makeLarge=()=>{
 const model=world('world/world_000')
 const key='bricks/00020203_l300300'
 for(let i=0;i<7999;i++){
  const pos=[42+i%32*2,Math.floor(i/1024)*1.2,95+Math.floor(i/32)%32*2]
  model.push({...make(key,pos),color:Math.floor(i/32)%4})
 }
 model.push({...make(key,[74,9.6,123]),color:0})
 return {version:1,current:'world/world_000',model,camera:{focus:[75,10.2,124],pitch:.58,azimuth:0,range:30}}
}

export async function finderEdits(browser){
 install(JSON.parse(gunzipSync(await readFile('public/art/library.bin'))))
 const engine=browser.browserType().name()
 const folder='analysis/frames/finder-edits-'+engine+'/'
 await mkdir(folder,{recursive:true})
 const sample=makeLarge()
 const first={name:'build.json',mimeType:'application/json',buffer:Buffer.from(JSON.stringify(sample))}
 const server=await localCreator()
 const url=server.resolvedUrls.local[0]+'?skip'
 const errors=[]
 const timings=[]
 async function open(file,fn){
  const page=await quietPage(browser,{viewport:{width:1024,height:768}})
  page.setDefaultTimeout(30000)
  page.on('pageerror',e=>errors.push(e.message))
  const button=name=>page.getByRole('button',{name,exact:true})
  const click=name=>button(name).click()
  const save=async name=>{
   await page.keyboard.press('?')
   await click('Save to file')
   const download=page.waitForEvent('download')
   await click(name)
   const d=await download
   const buffer=await readFile(await d.path())
   await d.delete()
   return {name:d.suggestedFilename(),buffer,mimeType:name.includes('.json')?'application/json':'application/octet-stream'}
  }
  const backup=()=>save('Browser backup (.json)')
  const start=async()=>{
   await button('Wizard help').waitFor()
   await click('Wizard help')
   await page.keyboard.press('Escape')
   assert.equal(await page.evaluate(()=>typeof window.creator),'undefined')
  }
  try{
   await page.goto(url,{waitUntil:'networkidle'})
   await start()
   await page.keyboard.press('?')
   const wait=page.waitForEvent('filechooser')
   await click('Open file')
   await (await wait).setFiles(file)
   await page.waitForFunction(()=>{
    const scene=JSON.parse(localStorage.getItem('creator-scene-2'))
    return scene?.model?.length===8004||scene?.database
   })
   await page.evaluate(()=>new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(()=>resolve()))))
   await fn({page,button,backup,save,start})
  }finally{await page.close()}
 }
 const state=file=>JSON.parse(file.buffer)
 const check=file=>{
  const {model}=state(file)
  assert.equal(model.length,8004)
  const top=model.filter(b=>b.pos[1]>9)
  assert.equal(top.length,1)
  return top[0]
 }
 // World files store the turned and painted faces with the part.
 // Check each one at its native coordinates, independent of object
 // numbers, generated names, ordering and the representation of turns.
 const pieces=file=>{
  const rows=new Map()
  for(const b of restorePieces(state(file).model)){
   const key=b.pos.map(v=>Math.round(v*unit)).join(',')
   const {root,scenery}=spec(b.key)
   const facing=(b.rot+(colourProfile(root).primary?.orientation||0))%4
   assert(!rows.has(key),'Duplicate piece at '+key)
   rows.set(key,scenery?root.size:[...root.size,facing,defaultColour(b)])
  }
  assert.equal(rows.size,8004)
  return rows
 }
 try{
  let json,native,done
  await open(first,async({page,button,backup,save,start})=>{
   await page.screenshot({path:folder+'open.png'})
   await page.mouse.click(667,267)
   await page.waitForSelector('button[aria-label="Turn"]:enabled')
   for(const key of ['PageUp','F6','F7','PageUp','F6','F7']){
    await page.evaluate(()=>{
     const before=localStorage.getItem('creator-scene-2')
     const t=performance.now()
     window.keyTimer=new Promise((resolve,reject)=>{
      const changed=()=>{
       if(performance.now()-t>4000)return reject(Error('Edit did not reach autosave'))
       if(before===localStorage.getItem('creator-scene-2'))return requestAnimationFrame(changed)
       requestAnimationFrame(()=>resolve(performance.now()-t))
      }
      requestAnimationFrame(changed)
     })
    })
    await page.keyboard.press(key)
    const ms=await page.evaluate(()=>window.keyTimer)
    timings.push([key,Math.round(ms)])
    await page.waitForTimeout(195)
   }
   await page.screenshot({path:folder+'edited.png'})
   await page.reload({waitUntil:'networkidle'})
   await start()
   json=await backup()
   done=check(json)
   console.log(engine,'after reload',done.pos,done.rot,done.color,timings)
   assert.deepEqual(done.pos,[74,10.4,123])
   assert.equal(done.rot,2)
   assert.equal(done.color,2)
   native=await save('World (.lca)')
   assert(native.buffer.length>5008)
   console.log('Browser backup and native save in bytes',json.buffer.length,native.buffer.length)
  })
  const expected=pieces(json)
  for(const file of [json,native])await open(file,async({page,backup,start})=>{
   const restored=async step=>{
    const loaded=await backup(),result=check(loaded)
    assert.deepEqual(result.pos,done.pos)
    const observed=pieces(loaded)
    for(const [pos,brick]of expected)assert.deepEqual(observed.get(pos),brick,file.name+' at '+pos)
    console.log(engine,file.name,step,observed.size,'positions, sizes, colours and turns matched')
   }
   await restored('import')
   await page.mouse.move(0,0)
   const screen=()=>page.locator('#world').screenshot({path:folder+'after-'+file.name+'.png'})
   const before=await screen()
   await page.reload({waitUntil:'networkidle'})
   await start()
   await restored('autosave')
   await page.mouse.move(0,0)
   const after=await screen()
   assert(before.equals(after),file.name+' appearance changed after a reload')
  })
  assert.deepEqual(errors,[])
  await writeFile(folder+'timings.json',JSON.stringify(timings))
  console.log('Finder opened 8,000 bricks plus scenery and restored edits from both formats')
 }finally{await server.close()}
}
