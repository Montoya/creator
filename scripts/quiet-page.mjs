// Isolate speaker output in the automated browser only. The game, films,
// Wizard and Windows guest all use live AudioContexts. Keep their clocks
// and onended callbacks. OfflineAudioContext still renders exact samples.
import assert from 'node:assert/strict'
import {mkdir,readFile,writeFile} from 'node:fs/promises'
import {dirname,resolve,sep} from 'node:path'

// Always take a new picture. Rewriting an identical PNG would break
// copy-on-write sharing across several gigabytes of local comparisons.
const frameRoot=resolve('analysis/frames')+sep
function recordFrames(page){
 const capture=page.screenshot.bind(page)
 page.screenshot=async(options={})=>{
  const {path,...settings}=options
  if(!path?.endsWith('.png')||!resolve(path).startsWith(frameRoot))return capture(options)
  const png=await capture(settings)
  try{
   if(png.equals(await readFile(path)))return png
  }catch(error){
   if(error.code!=='ENOENT')throw error
   await mkdir(dirname(path),{recursive:true})
  }
  await writeFile(path,png)
  return png
 }
}

function isolateSpeakers(){
 const Context=globalThis.AudioContext||globalThis.webkitAudioContext
 if(!Context)return
 const sinks=new WeakMap()
 // A local, unconsumed stream pulls the audio graph, including guest
 // worklets, without connecting to the actual speaker destination.
 Object.defineProperty(Context.prototype,'destination',{
  get(){
   if(!sinks.has(this)){
    const gate=this.createGain()
    gate.gain.value=0
    const stream=this.createMediaStreamDestination()
    gate.connect(stream)
    sinks.set(this,{gate,stream})
   }
   return sinks.get(this).gate
  }
 })
 // Fail closed if the browser cannot install the test sink.
 Object.defineProperty(globalThis,'creatorSilentOutput',{
  value:context=>sinks.get(context)?.gate===context.destination&&
   sinks.get(context)?.gate.gain.value===0&&!!sinks.get(context)?.stream
 })
}

export async function quietPage(browser,options){
 const page=await browser.newPage(options)
 await page.context().addInitScript(isolateSpeakers)
 // Check that this engine supports the replacement before navigating
 // to any game or guest content, even on the first page of a suite.
 await page.evaluate(isolateSpeakers)
 recordFrames(page)
 return page
}

export async function verifyQuietOutput(browser){
 const page=await quietPage(browser)
 await page.goto('data:text/html,<button>Start a silent clock</button>')
 for(const step of ['initial','reload']){
  if(step==='reload')await page.reload()
  await page.locator('button').click()
  const result=await page.evaluate(async()=>{
   const ctx=new AudioContext()
   const out=ctx.destination
   if(out instanceof AudioDestinationNode||!window.creatorSilentOutput(ctx))
    throw Error('Test sink missing. Refusing to schedule a buffer.')
   const source=ctx.createBufferSource()
   source.buffer=ctx.createBuffer(1,2205,22050)
   source.connect(out)
   await ctx.resume()
   const start=ctx.currentTime
   const finished=new Promise(resolve=>source.onended=()=>resolve(true))
   source.start()
   const ended=await Promise.race([finished,new Promise(resolve=>setTimeout(()=>resolve(false),4000))])
   const live=ctx.currentTime>start
   await ctx.close()
   const offline=new OfflineAudioContext(1,512,22050)
   const note=offline.createBufferSource()
   const pcm=offline.createBuffer(1,512,22050)
   pcm.getChannelData(0).fill(.25)
   note.buffer=pcm
   note.connect(offline.destination)
   note.start()
   const buffer=await offline.startRendering()
   return [out.gain.value,ended,live,buffer.getChannelData(0)[256]]
  })
  assert.deepEqual(result,[0,true,true,.25],step)
 }
 console.log('No speaker connection. Live clock, silent playback, reload and offline rendering passed')
}
