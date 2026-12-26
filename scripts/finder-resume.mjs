// Restart the browser process with its own temporary profile. Exercise
// the same launcher, controls and file picker as a normal Finder user.
// Two simultaneous sets of 24,129 objects wouldn't fit in a VRT.
import assert from 'node:assert/strict'
import {mkdtemp,readFile,rm} from 'node:fs/promises'
import {tmpdir} from 'node:os'
import {join} from 'node:path'
import {gunzipSync} from 'node:zlib'
import {quietPage} from './quiet-page.mjs'
import {makeLarge} from './finder-edits.mjs'
import {localCreator} from './serve-check.mjs'
import {install,startViewer,walk} from '../src/data.js'
import {readLca,installTemplates} from '../src/lca.js'

export async function finderResume(engine,launch){
 const data=async name=>JSON.parse(gunzipSync(await readFile('public/art/'+name+'.bin')))
 install(await data('library'))
 startViewer()
 installTemplates(await data('native'))
 const sample=makeLarge()
 const top=sample.model.at(-1)
 top.color=top.rot=2
 top.pos[1]=10.4
 const file={name:'restart.json',mimeType:'application/json',buffer:Buffer.from(JSON.stringify(sample))}
 const pieces=model=>model.map(({key,pos,color,rot})=>[key,...pos,rot,color??null])
 const wanted=JSON.stringify(pieces(sample.model))
 const server=await localCreator()
 const url=server.resolvedUrls.local[0]+'?skip'
 const dir=await mkdtemp(join(tmpdir(),'creator-resume-'))
 const errors=[]
 let prior
 try{
  for(let run=1;run<=3;run++){
   const context=await engine.launchPersistentContext(dir,{...launch,headless:true,viewport:{width:1024,height:768}})
   try{
    const page=await quietPage(context)
    page.setDefaultTimeout(45000)
    page.on('pageerror',e=>errors.push(e.message))
    const button=name=>page.getByRole('button',{name,exact:true})
    const click=name=>button(name).click()
    const download=async name=>{
     await page.keyboard.press('?')
     await click('Save to file')
     const event=page.waitForEvent('download')
     await click(name)
     const item=await event,bytes=await readFile(await item.path())
     await item.delete()
     return bytes
    }
    const check=async label=>{
     const saved=JSON.parse(await download('Browser backup (.json)'))
     assert.equal(saved.model.length,8004,label)
     assert(JSON.stringify(pieces(saved.model))===wanted,label+' misplaced or changed a brick')
     console.log(engine.name(),run,label,'verified all 8,004 placements, colours and turns')
    }
    await page.goto(url,{waitUntil:'networkidle'})
    assert.equal(await page.evaluate(()=>typeof window.creator),'undefined')
    await click('Wizard help')
    await page.keyboard.press('Escape')
    if(run===1){
     await page.keyboard.press('?')
     const wait=page.waitForEvent('filechooser')
     await click('Open file')
     await (await wait).setFiles(file)
     await page.waitForFunction(()=>JSON.parse(localStorage.getItem('creator-scene-2'))?.model?.length===8004)
    }
    await check(run===1?'opened':'after quitting the browser')
    if(run===3){
     const native=await download('World (.lca)')
     const ids=Array.from(walk(readLca(native)),n=>n.id)
     assert.equal(ids.length,24129)
     assert.equal(new Set(ids).size,ids.length)
     assert.equal(ids.find(n=>n<1||n>=32768),undefined)
     console.log(engine.name(),'restored all',ids.length,'native objects with distinct handles')
     break
    }
    await click('My Toy Box')
    if(run===1){
     await click('Saved worlds')
     await click('Save')
     await button('World 1').waitFor()
     await page.waitForFunction(()=>!document.querySelector('.writing'))
    }
    prior=await page.evaluate(()=>JSON.parse(localStorage.getItem('creator-scene-2')).revision)
    await click('World 1')
    await page.mouse.move(760,160,{steps:4})
    await page.waitForFunction(revision=>{
     const s=JSON.parse(localStorage.getItem('creator-scene-2'))
     return s?.revision!==revision&&s?.model?.length===8004&&s.model.every(b=>b.viewerSlot!=null)
    },prior)
    await check('after reopening the shelf card')
    await page.goto('about:blank')
   }finally{await context.close()}
  }
  assert.deepEqual(errors,[])
 }finally{
  await server.close()
  await rm(dir,{recursive:true,force:true})
 }
}
