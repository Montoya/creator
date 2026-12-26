// Time the production build without the game's test interface or a
// simulated clock. No pixel readback, screenshots or logging in timed runs.
import assert from 'node:assert/strict'
import {mkdir,writeFile,stat} from 'node:fs/promises'
import {resolve,sep} from 'node:path'
import {fileURLToPath} from 'node:url'
import {localCreator,offline,gameRoot,htmlFolder} from './serve-check.mjs'
import {switchRocker} from './rocker-check.mjs'
import {quietPage} from './quiet-page.mjs'

// In software mode console-display.js presents the scene with one
// indexed full-screen rectangle. Count submissions to that canvas. The
// browser may still composite or display the frame at a later time.
function observeWorld(){
 const gl=WebGL2RenderingContext.prototype
 const draw=gl.drawElements
 const samples=[]
 gl.drawElements=function(...args){
  const result=draw.apply(this,args)
  if(this.canvas.id==='world'&&args[0]===this.TRIANGLES&&args[1]===6)
   samples.push(performance.now())
  return result
 }
 window.worldFrames=samples
}

// Firefox does not forward file: requests to the browser driver.
// Observe the page too. Offline data scripts remove themselves at load.
function observeFiles(){
 const loaded=new Set([location.href])
 document.addEventListener('load',e=>{
  const path=e.target?.currentSrc||e.target?.src||e.target?.href
  if(typeof path==='string'&&path.startsWith('file:'))loaded.add(path)
 },true)
 window.loadedFiles=()=>[...loaded,...performance.getEntriesByType('resource')
  .map(e=>e.name).filter(url=>url.startsWith('file:'))]
}

// Count each local resource only once, including the entry page. Use
// its actual file size, independent of transport encoding and caching.
// Defer disk reads until after the timed part of the test.
async function resourceSize(requests){
 const root=resolve(offline?htmlFolder:gameRoot+'/dist')
 const paths=new Set()
 for(const href of requests){
  const url=new URL(href)
  const file=offline?fileURLToPath(url):resolve(root,decodeURIComponent(url.pathname.slice(1))||'index.html')
  assert(file.startsWith(root+sep),href)
  paths.add(file)
 }
 let bytes=0
 for(const file of paths)bytes+=(await stat(file)).size
 return {files:paths.size,bytes}
}

export async function releaseSpeed(browser,large){
 const edition=offline?'file':'server',engine=browser.browserType().name()
 const viewport=large?{width:1024,height:768}:{width:800,height:600}
 const server=await localCreator()
 try{
  const page=await quietPage(browser,{viewport})
  const errors=[]
  page.on('pageerror',e=>errors.push(e.message))
  const origin=server.resolvedUrls.local[0]
  const local=new Set()
  page.on('request',request=>{
   const href=request.url()
   if(!/^(https?|file):/.test(href))return
   if(offline?!href.startsWith('file:'):!href.startsWith(origin))errors.push(href)
   else local.add(href)
  })
  await page.addInitScript(observeWorld)
  if(offline)await page.addInitScript(observeFiles)
  const collect=async()=>{
   if(offline)for(const url of await page.evaluate(()=>window.loadedFiles()))local.add(url)
  }
  const load=async()=>{
   await page.goto(origin+'?skip',{waitUntil:'commit'})
   await page.waitForFunction(()=>worldFrames.length&&!document.querySelector('main').hidden)
   return page.evaluate(()=>worldFrames[0])
  }
  const ms=n=>Math.round(n*10)/10
  const first=ms(await load())
  await page.getByRole('button',{name:'Build / Play',exact:true}).waitFor()
  await collect()
  const reopened=ms(await load())
  assert.equal(await page.evaluate(()=>typeof window.creator),'undefined')
  assert.equal(await page.evaluate(()=>document.querySelector('main').offsetWidth),viewport.width)
  const click=async name=>{
   await page.getByRole('button',{name,exact:true}).click()
   await page.waitForFunction(()=>!document.querySelector('[data-pending]'))
  }
  const measure=async(duration)=>{
   const sample=await page.evaluate(async duration=>{
    const visible=!document.hidden
    const start=performance.now()
    const i=worldFrames.length
    await new Promise(resolve=>setTimeout(resolve,duration))
    const elapsed=performance.now()-start
    return {visible:visible&&!document.hidden,elapsed,frames:worldFrames.slice(i)}
   },duration)
   assert(sample.visible)
   const {frames,elapsed}=sample
   const intervals=frames.slice(1).map((t,i)=>t-frames[i]).sort((a,b)=>a-b)
   const percentile=k=>intervals.length?ms(intervals[Math.ceil(intervals.length*k)-1]):null
   return {elapsed:ms(elapsed),frames:frames.length,hz:ms(1000*frames.length/elapsed),
    medianGap:percentile(.5),p95Gap:percentile(.95),longestGap:percentile(1)}
  }
  await page.waitForTimeout(600)
  const idle=await measure(2000)
  await collect()
  const buildFiles=new Set(local)
  await switchRocker(page)
  await page.waitForTimeout(1200)
  const auto=await measure(10000)
  // Drivers can collide and disappear from the camera list while
  // travelling under script control. Restore their starting positions
  // before choosing the same driver for the two keyboard samples.
  await switchRocker(page)
  await switchRocker(page)
  await click('Viewpoints')
  await click('Driver 1')
  await click('User control')
  await page.keyboard.down('ArrowUp')
  await page.waitForTimeout(1200)
  const travel=await measure(10000)
  await page.keyboard.down('ArrowRight')
  await page.waitForTimeout(240)
  const turn=await measure(10000)
  await page.keyboard.up('ArrowRight')
  await page.keyboard.up('ArrowUp')
  await switchRocker(page)
  await page.waitForTimeout(750)
  const returned=await measure(2000)
  assert.equal(await page.evaluate(()=>document.querySelector('#world').getContext('webgl2').getError()),0)
  assert.deepEqual(errors,[])
  for(const run of [auto,travel,turn])assert(run.frames>1,'No continuous Play output')
  await collect()
  const resources={build:await resourceSize(buildFiles),throughPlay:await resourceSize(local)}
  assert(resources.build.files>1&&resources.throughPlay.files>=resources.build.files,'Incomplete resource observations')
  const report={engine,version:browser.version(),edition,viewport,first,reopened,idle,auto,travel,turn,returned,resources}
  console.log(JSON.stringify(report,null,2))
  const path='analysis/frames/'+(engine==='chromium'?'':engine+'/')
  await mkdir(path,{recursive:true})
  await writeFile(path+'profile-'+edition+'-'+viewport.width+'.json',JSON.stringify(report,null,2)+'\n')
  await page.close()
 }finally{await server.close()}
}
