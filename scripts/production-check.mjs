import {quietPage} from './quiet-page.mjs'
import {switchRocker} from './rocker-check.mjs'
import {mkdir,readFile,readdir} from 'node:fs/promises'
import {preview} from 'vite'
import {join} from 'node:path'
import {localCreator,gameRoot,offline,htmlFolder} from './serve-check.mjs'
import assert from 'node:assert/strict'

// Test exactly what a player gets from the static files, under a nested
// URL, without dev-server transforms, internal imports or window.creator.
export async function productionCheck(browser,large){
 const launcher=process.argv.includes('--finder')
 assert(!(offline&&launcher))
 const folder=offline?htmlFolder:launcher?join(gameRoot,'dist'):'dist'
 const files=await readdir(folder,{recursive:true})
 assert(!files.some(f=>/\.(iso|exe|ocx|dll|cab|vrt|lca|dbd|asm|mp4|DS_Store)$/i.test(f)))
 const server=offline||launcher?await localCreator():await preview({base:'/creator/',logLevel:'error',preview:{host:'127.0.0.1',port:0}})
 const retina=process.argv.includes('--retina')
 const path='analysis/frames/'+(offline?'offline-'+browser.browserType().name():launcher?'finder':'production')+(large?'-1024':'')+
   (retina?'-retina-'+browser.browserType().name():'')
 await mkdir(path,{recursive:true})
 const size=retina?(large?{width:1512,height:917}:{width:1365,height:731}):
   large?{width:1024,height:768}:{width:800,height:600}
 const p=await quietPage(browser,{viewport:size,deviceScaleFactor:retina?2:1})
 try{
  const origin=server.resolvedUrls.local[0]
  const problems=[]
  p.on('pageerror',error=>problems.push(error.message))
  p.on('response',r=>{if(r.status()>=400)problems.push(r.url())})
  p.on('request',req=>{if(/^https?:/.test(req.url())&&!req.url().startsWith(origin))problems.push(req.url())})
  p.setDefaultTimeout(7000)
  const button=name=>p.getByRole('button',{name,exact:true})
  const click=async name=>{
   await button(name).click()
   await p.waitForFunction(()=>!document.querySelector('[data-pending]'))
  }
  const shot=async name=>{
   await p.waitForFunction(()=>[...document.images].every(i=>i.complete))
   await p.screenshot({path:path+'/'+name+'.png'})
  }
  const fit=async()=>{
   await p.waitForFunction(()=>{
    const r=document.querySelector('main').getBoundingClientRect()
    return Math.abs(r.width*.75-r.height)<1&&Math.min(innerWidth-r.width,innerHeight-r.height)>-1&&
      Math.min(innerWidth-r.width,innerHeight-r.height)<1&&
      Math.abs(r.left*2+r.width-innerWidth)<1&&Math.abs(r.top*2+r.height-innerHeight)<1
   })
   assert.deepEqual(await p.evaluate(()=>[devicePixelRatio,document.querySelector('main').offsetWidth]),
    [retina?2:1,large?1024:800])
  }
  await p.goto(origin+'?test',{waitUntil:'networkidle'})
  assert.equal(await p.evaluate(()=>typeof window.creator),'undefined')
  await p.locator('.opening').waitFor()
  await p.keyboard.press('Escape')
  await p.locator('.opening').waitFor({state:'detached'})
  await fit()
  const stats=await p.evaluate(()=>{
   const canvas=document.querySelector('#world')
   const {width,height}=canvas
   const gl=canvas.getContext('webgl2')
   const data=new Uint8Array(width*height*4)
   gl.readPixels(0,0,width,height,gl.RGBA,gl.UNSIGNED_BYTE,data)
   const requests=performance.getEntriesByType('resource')
   const bytes=requests.reduce((a,r)=>a+r.encodedBodySize,0)
   return {width,height,colours:new Set(new Uint32Array(data.buffer)).size,bytes,count:requests.length,gl:gl.getError()}
  })
  assert(stats.colours>35&&stats.gl===0,JSON.stringify(stats))
  assert.deepEqual([stats.width,stats.height],large?[608,453]:[475,354])
  await shot('opening-world')
  if(process.argv.includes('--all-films')){
   const {releaseMovies}=await import('./release-movies.mjs')
   await releaseMovies(p)
  }
  {
   // Use the shipped menu and the camera's visible centre square.
   // This also covers the scaled canvas on a high-DPI display.
   await p.keyboard.press('?')
   await click('Trackpad shortcuts')
   await click('Enable shortcuts')
   const area=await p.locator('#world').boundingBox()
   const x=area.x+area.width/2,y=area.y+area.height/2
   const marker=p.locator('#world + div > div[style*="13px"]')
   for(const active of [true,false]){
    await p.mouse.move(x,y)
    await p.keyboard.down('Alt')
    await p.keyboard.down('Shift')
    await p.mouse.down()
    await p.mouse.move(x+4,y)
    await p.mouse.up()
    await p.keyboard.up('Shift')
    await p.keyboard.up('Alt')
    await p.mouse.move(x,y)
    await marker.waitFor({state:active?'attached':'detached'})
   }
   await p.keyboard.press('?')
   await click('Trackpad shortcuts')
   await click('Disable shortcuts')
   console.log('Trackpad shortcuts toggled the mouse camera in the packaged game')
  }
  await click('Wizard help')
  await click('LEGO Toy Box')
  const popup=p.locator('.context-help')
  assert.equal(await popup.getAttribute('data-topic'),'10023')
  assert(await popup.evaluate(el=>document.fonts.check('14pt HoratioDMed',el.textContent)))
  await p.keyboard.press('Escape')
  assert.equal(await popup.count(),0)
  await switchRocker(p)
  await click('Viewpoints')
  await click('Driver 1')
  await click('User control')
  await p.keyboard.down('ArrowUp')
  await p.waitForTimeout(480)
  await p.keyboard.up('ArrowUp')
  if(retina){
   await p.setViewportSize({width:889,height:835})
   await fit()
  }
  await shot('driving')
  await switchRocker(p)
  if(retina){
   await p.setViewportSize({width:703,height:518})
   await fit()
  }
  await click('Wizard Trainer')
  await p.waitForSelector('[data-scene="Contents"]')
  await p.locator('[data-trainer="B_Exit"]').click()
  await p.keyboard.press('?')
  await click('Clear world')
  await click('LEGO Toy Box')
  await click('Bricks')
  await p.locator('[data-key="bricks/00020403_l300100"]').click()
  const c=p.locator('#world')
  const r=await c.boundingBox()
  // Enter the 3D view, wait for the visible selection controls, then
  // place the brick. A click before LoadBrick can leave it in hand.
  const x=r.x+r.width*.5,y=r.y+r.height*.75
  await p.mouse.move(x,y)
  await p.waitForSelector('button[aria-label="Turn"]:enabled')
  await p.mouse.click(x,y)
  await p.waitForSelector('#world:not([data-mode="holding"])')
  await click('Turn')
  await p.keyboard.press('PageUp')
  await p.keyboard.press('Tab')
  await p.keyboard.press('F3')
  // Undo and Redo share the same 350 ms SCL deadline.
  await p.waitForTimeout(400)
  await p.keyboard.press('F4')
  await shot('new-brick')
  if(retina){
   await p.setViewportSize(size)
   await fit()
  }
  await p.keyboard.press('?')
  await click('Save to file')
  const wait=p.waitForEvent('download')
  await click('Selection (.lca)')
  const d=await wait
  assert.equal(d.suggestedFilename(),'Creator-model.lca')
  const raw=await readFile(await d.path())
  assert(raw.length>20)
  await d.delete()
  await p.reload({waitUntil:'networkidle'})
  assert.equal(await p.locator('.opening').count(),0)
  await p.keyboard.press('?')
  await click('Save to file')
  const get=p.waitForEvent('download')
  await click('Browser backup (.json)')
  const backup=await get
  const {model}=JSON.parse(await readFile(await backup.path()))
  const part=model.find(b=>b.key==='bricks/00020403_l300100')
  assert(part&&part.rot===3&&part.color===1&&part.pos[1]===.4,JSON.stringify(part))
  await backup.delete()
  assert.deepEqual(problems,[])
  console.log(offline?'Local HTML':launcher?'Finder build':'Nested path build','intro, first drive, trainer, new brick, native export and reload passed',stats)
 }catch(error){
  if(offline)console.error('Local HTML',await p.locator('#loading').textContent().catch(()=>null))
  throw error
 }finally{
  await p.close()
  await server.close()
 }
}
