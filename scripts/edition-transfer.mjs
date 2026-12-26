// Transfer a real mixed construction between the double-click file
// and the Mac launcher. Both use clean production browser profiles.
import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'
import {resolve} from 'node:path'
import {pathToFileURL} from 'node:url'
import {gunzipSync} from 'node:zlib'
import {unzipSync} from 'three/addons/libs/fflate.module.js'
import {records,compareImage} from './save-comparison.mjs'
import {install,spec,startViewer} from '../src/data.js'
import {installTemplates} from '../src/lca.js'
import {readBackup} from '../src/backup.js'
import {quietPage} from './quiet-page.mjs'
import {localCreator,htmlFolder} from './serve-check.mjs'

const storageKey='creator-scene-2'
const pause=page=>page.evaluate(()=>new Promise(resolve=>{
 requestAnimationFrame(()=>requestAnimationFrame(()=>resolve()))
}))
async function edition(browser,url,errors){
 const page=await quietPage(browser,{viewport:{width:800,height:600}})
 page.on('pageerror',e=>errors.push(e.message))
 page.setDefaultTimeout(30000)
 const button=name=>page.getByRole('button',{name,exact:true})
 const click=name=>button(name).click()
 const boot=async()=>{
  await click('Wizard help')
  await page.keyboard.press('Escape')
  assert.equal(await page.evaluate(()=>typeof window.creator),'undefined')
 }
 await page.goto(url+'?skip',{waitUntil:'networkidle'})
 await boot()
 const reload=async()=>{
  await page.reload({waitUntil:'networkidle'})
  await boot()
 }
 const saved=async name=>{
  await page.waitForFunction(([key,name])=>JSON.parse(localStorage.getItem(key))?.current===name,[storageKey,name])
  await pause(page)
 }
 async function open(file,shelf=false){
  await page.keyboard.press('?')
  const chooser=page.waitForEvent('filechooser')
  await click(shelf?'Add to My Toy Box':'Open file')
  await (await chooser).setFiles(file)
  if(shelf){
   await button('World 1').waitFor()
   // Load from the committed card in a new page, after closing the
   // current scene. The file input and original memory are gone.
   await reload()
   await click('My Toy Box')
   await click('Saved worlds')
   await click('World 1')
   await page.mouse.move(595,135,{steps:3})
  }
  await saved(file.name.endsWith('.json')?JSON.parse(file.buffer).current:file.name)
  if(shelf)await click('Main menu')
 }
 async function save(choice){
  await page.keyboard.press('?')
  await click('Save to file')
  const event=page.waitForEvent('download')
  await click(choice)
  const download=await event
  const name=download.suggestedFilename(),buffer=await readFile(await download.path())
  await download.delete()
  return {name,buffer,mimeType:name.endsWith('.zip')?'application/zip':'application/json'}
 }
 const json=()=>save('Browser backup (.json)')
 const world=()=>save('World with preview (.zip)')
 const view=async()=>{
  await page.mouse.move(11,75)
  await pause(page)
  return page.locator('#world').screenshot()
 }
 return {page,open,json,world,view,reload}
}
function state(file){
 const {model,camera}=readBackup(file.buffer.toString())
 const rows=model.map(b=>[b.pos,spec(b.key).root.size,b.rot,b.color??null,b.key])
 return {rows,camera}
}
function pair(file){
 const contents=Object.entries(unzipSync(file.buffer,{
  filter:e=>!file.windows||/\/myworlds\/w\d{14}\.(lca|bmp)$/i.test(e.name)
 }))
 assert.equal(contents.length,2)
 const part=ext=>contents.find(([key])=>key.toLowerCase().endsWith(ext))[1]
 const bmp=Buffer.from(part('.bmp'))
 assert.equal(bmp.toString('ascii',0,2),'BM')
 const lca=part('.lca')
 return {lca,bmp,objects:records(lca)}
}
function checkWindows(saved,expected){
 assert.equal(saved.objects.length,expected.objects.length)
 compareImage(expected.lca,saved.lca,expected.objects.length)
 assert(saved.bmp.equals(expected.bmp),'Windows preview differs')
 for(const [i,o] of expected.objects.entries())assert.deepEqual(saved.objects[i],o,'Windows object '+i)
}
export async function editionTransfer(browser){
 const table=async key=>JSON.parse(gunzipSync(await readFile('public/art/'+key+'.bin')))
 install(await table('library'))
 startViewer()
 installTemplates(await table('native'))
 // The first save after import relights six face tables and updates
 // two stud decals. Windows performs this too. Compare against that save.
 const expected=pair({windows:true,buffer:await readFile('analysis/windows/display2-overlay.zip')})
 const errors=[]
 const server=await localCreator()
 const http=server.resolvedUrls.local[0]
 assert(http.startsWith('http:'))
 const html=pathToFileURL(resolve(htmlFolder,'Play Creator.html')).href
 const input={name:'display2.zip',mimeType:'application/zip',buffer:await readFile('analysis/frames/display-800/display2.zip')}
 const close=async(url,run)=>{
  const ui=await edition(browser,url,errors)
  try{return await run(ui)}finally{await ui.page.close()}
 }
 try{
  for(const [start,finish]of [[http,html],[html,http]]){
   const source=await close(start,async ui=>{
    await ui.open(input)
    const backup=await ui.json()
    return {backup,view:await ui.view(),data:state(backup)}
   })
   const fromBackup=await close(finish,async ui=>{
    await ui.open(source.backup)
    await ui.reload()
    const copy=await ui.json()
    assert.deepEqual(state(copy),source.data)
    assert((await ui.view()).equals(source.view),'JSON changed the Build view')
    return ui.world()
   })
   const archive=pair(fromBackup)
   checkWindows(archive,expected)
   await close(start,async ui=>{
    await ui.open(fromBackup,true)
    const before=state(await ui.json())
    assert.equal(before.rows.length,source.data.rows.length)
    const original=await ui.view()
    await ui.reload()
    const after=state(await ui.json())
    assert.deepEqual(before,after)
    assert(original.equals(await ui.view()),'shelf view changed on reload')
    const returned=pair(await ui.world())
    checkWindows(returned,expected)
   })
   console.log(start===http?'Launcher to offline and back':'Offline to launcher and back',
    source.data.rows.length,'placements,',archive.objects.length,'objects and',archive.bmp.length,'preview bytes')
  }
  assert.deepEqual(errors,[])
 }finally{await server.close()}
}
