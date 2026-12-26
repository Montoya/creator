// Optional reference capture. Keep Windows and the disc in a disposable
// browser, completely separate from the web game and its save origin.
import {quietPage} from './quiet-page.mjs'
import {createServer} from 'node:http'
import {constants,createReadStream,createWriteStream} from 'node:fs'
import {copyFile,readFile,mkdir,stat,writeFile} from 'node:fs/promises'
import {resolve,extname,join} from 'node:path'
import assert from 'node:assert/strict'

const local=resolve('analysis/windows')
const web=join(local,'Boxedwine-26R2-Web-build28','www')
const types={'.html':'text/html','.js':'text/javascript','.wasm':'application/wasm','.css':'text/css','.zip':'application/zip'}
const headers={'Cross-Origin-Opener-Policy':'same-origin','Cross-Origin-Embedder-Policy':'require-corp','Cache-Control':'no-store'}
async function serve(req,res){
 const {pathname}=new URL(req.url,'http://127.0.0.1')
 // Do not expose arbitrary files from the project to the guest.
 const name=pathname==='/data/Creator.iso'?resolve('Creator.iso'):
  /^\/(st|st-jit|mt|mt-jit|data)\/[a-zA-Z0-9_.-]+\.(wasm|zip|js|html|css)$/.test(pathname)?join(web,pathname):null
 if(!name||!['GET','HEAD'].includes(req.method))return res.writeHead(404).end()
 const size=(await stat(name)).size
 const range=/^bytes=(\d+)-(\d*)$/.exec(req.headers.range||'')
 const start=+(range?.[1]||0),end=Math.min(+(range?.[2]||size-1),size-1)
 if(start>end)return res.writeHead(416).end()
 res.writeHead(range?206:200,{...headers,'Accept-Ranges':'bytes','Content-Type':types[extname(name)]||'application/octet-stream','Content-Length':end-start+1,...(range?{'Content-Range':'bytes '+start+'-'+end+'/'+size}:{})})
 if(req.method==='HEAD')return res.end()
 const stream=createReadStream(name,{start,end})
 res.on('close',()=>stream.destroy())
 stream.on('error',()=>res.destroy())
 stream.pipe(res)
}

export async function desktopCheck(browser){
 const run=process.argv.find(s=>s.startsWith('--desktop='))?.slice(10)
 assert.match(run,/^[a-z0-9_-]+$/)
 const plan=JSON.parse(await readFile(join(local,run+'.json'),'utf8'))
 const correctTag=process.argv.includes('--operand-tag')
 const math=correctTag||process.argv.includes('--watch-math')
 const sound=process.argv.includes('--measure-audio')
 const wizard=process.argv.includes('--measure-wizard'),target=process.argv.includes('--measure-target')
 assert(!(wizard&&target))
 const output=join(local,'frames',(correctTag?'tag-':math?'math-':'')+(wizard?'wizard-':target?'lamp-':'')+(sound?'mix-':'')+run)
 await mkdir(output,{recursive:true})
 const {mode='st-jit',bpp=16,width=800,setup=false,overlay=['mfc','installed'],trace='',duration=180,interval=4,actions=[]}=plan
 assert.ok(['st','mt','st-jit','mt-jit'].includes(mode)&&[8,16,32].includes(bpp)&&[800,1024].includes(width))
 assert.ok(overlay.every(s=>/^[a-zA-Z0-9_-]+$/.test(s))&&/^[+-\w,]*$/.test(trace))
 if(setup)assert.ok(process.argv.includes('--installer'),'Use --installer only for a reviewed CD installation sequence')
 const port=createServer((req,res)=>serve(req,res).catch(()=>res.writeHead(404).end()))
 await new Promise(r=>port.listen(0,'127.0.0.1',r))
 const origin='http://127.0.0.1:'+port.address().port
 const page=await quietPage(browser,{viewport:{width:1280,height:1024},serviceWorkers:'block'})
 const log=createWriteStream(join(output,'windows.log'))
 let saved=false
 try{
  await page.route('**/*',r=>r.request().url().startsWith(origin+'/')?r.continue():r.abort())
  const samples=sound&&await (await import('./desktop-sound-log.mjs')).soundLog(page,output)
  const faces=(wizard||target)&&await (await import('./desktop-wizard-log.mjs')).controlLog(page,output,width,bpp,target)
  if(sound||wizard||target)assert.ok(!actions.some(([,op])=>op==='overlay'))
  if(math){
   // Only this run uses the diagnostic interpreter. Keep the normal
   // overlays, game, event timing and original reference logs intact.
   assert.equal(mode,'st')
   assert.ok(!actions.some(([,op])=>op==='overlay'))
   const path=join(local,correctTag?'operand-tag.wasm':'watch-arithmetic.wasm')
   await stat(path)
   await page.route(origin+'/st/boxedwine.wasm',r=>r.fulfill({path,headers,contentType:'application/wasm'}))
   await page.addInitScript(()=>{
    const start=performance.now()
    const threads=new Map()
    const hex=n=>(n>>>0).toString(16).padStart(8,'0')
    let changes=0
    const report=(cpu,pc,op,before,after,...previous)=>{
     if(++changes>50000)return
     if(!threads.has(cpu))threads.set(cpu,threads.size+1)
     console.log(['x87',Math.round(performance.now()-start),threads.get(cpu),hex(pc),op,hex(before),hex(after),...previous.map(hex)].join(' '))
    }
    for(const key of ['instantiateStreaming','instantiate']){
     const create=WebAssembly[key]
     WebAssembly[key]=function(source,imports){
      if(imports?.env)imports.env.creatorArithmetic=report
      return create.call(this,source,imports)
     }
    }
   })
  }
  if(plan.timing==='order'||plan.timing==='traffic'){
   const {observeOrder}=await import('./desktop-order.mjs')
   await page.addInitScript(observeOrder,plan.timing)
  }
  if(plan.timing){
   const {traceFrameTime}=await import('./desktop-time-log.mjs')
   await page.addInitScript(traceFrameTime,plan.timing)
  }
  if(plan.layers||wizard)await page.addInitScript(()=>{
   // The Windows desktop and DirectDraw are separate canvas layers.
   // Only opt in to preserving the WebGL buffer in capture runs.
   const getContext=HTMLCanvasElement.prototype.getContext
   HTMLCanvasElement.prototype.getContext=function(type,options,...rest){
    if(/webgl/.test(type))options={...options,preserveDrawingBuffer:true}
    return getContext.call(this,type,options,...rest)
   }
  })
  if(trace)await page.addInitScript(()=>{
   // File tracing during Wine startup can generate megabytes of unrelated
   // library lookups. Keep guest activity specific to the title.
   const log=console.log
   console.log=(...args)=>{
    const s=args[0]
    if(typeof s==='string'){
     if(s.includes(':trace:file:')&&!/NtCreateFile.*(lego|creator|\.ocx|\.vrt|ss3d|\.cfg|\.dev|\.spr|\.rsc|\.msg)/i.test(s))return
     if(s.includes(':trace:win:')&&!/CreateWindow|DestroyWindow|ShowWindow|SetParent|SetWindowText/i.test(s))return
    }
    log(...args)
   }
  })
  page.on('console',e=>{
   const s=e.text()
   if(s.startsWith('[WASM JIT'))return
   if(s.includes(':trace:file:')&&!/NtCreateFile.*(lego|creator|\.ocx|\.vrt|ss3d|\.cfg|\.dev|\.spr|\.rsc|\.msg)/i.test(s))return
   if(log.bytesWritten<30e6)log.write(s.slice(0,1400)+'\n')
  })
  page.on('pageerror',e=>log.write('Page error '+e.stack+'\n'))
  page.on('dialog',async e=>{log.write('Dialog '+e.message()+'\n');await e.dismiss()})
  const program=setup?'install':plan.program||'launch'
  assert.ok(/^[a-z0-9_-]+$/.test(program)&&(setup||program!=='install'))
  const url=origin+'/'+mode+'/boxedwine.html?root=TinyCore15Wine11.0-web.zip&app='+program+'.zip&p='+program+'.bat&auto=true&wine-override=nomono&resolution='+width+'x'+(width*3/4)+'&bpp='+bpp+'&rootBase=../data/&appBase=../data/&cdrom=e:Creator.iso&cdromBase=../data/'
   +(overlay.length===0?'':'&overlay='+overlay.map(s=>s+'.zip').join(';')+'&overlayBase=../data/')
   +(trace?'&env=%22WINEDEBUG:'+trace+'%22':'')
  await page.goto(url,{waitUntil:'domcontentloaded'})
  const canvas=page.locator('#canvas')
  const start=Date.now()
  let frame=0,previousCapture
  const record=async last=>{
   // Size the common parent so BoxedWine's separate GL compositor and
   // software canvas remain registered, with integer screenshot bounds.
   await canvas.evaluate((e,width)=>{
    const style=e.parentElement.style
    style.setProperty('width',width+'px','important')
    style.setProperty('height',(width*3/4)+'px','important')
    style.setProperty('flex','none','important')
    style.setProperty('border','none','important')
   },width)
   const clip=await canvas.boundingBox()
   if(!clip)return
   const file=String(++frame).padStart(3,'0')+'.png'
   // Chromium can briefly lose the screenshot surface when the guest
   // changes windows. Preserve frame numbers and log actual capture time.
   for(let attempt=0;;attempt++){
    try{
     // The guest can spend minutes on the same image. Keep one
     // independent file per capture, sharing unchanged data on APFS
     // or another copy-on-write volume. Always sample the real frame.
     const bytes=await page.screenshot({clip,timeout:12000})
     const path=join(output,file)
     if(previousCapture&&bytes.equals(previousCapture.bytes)){
      await copyFile(previousCapture.path,path,constants.COPYFILE_FICLONE)
     }else{
      await writeFile(path,bytes)
      previousCapture={bytes,path}
     }
     break
    }catch(e){
     if(attempt>=2||!e.message.includes('Page.captureScreenshot): Unable to capture screenshot'))throw e
     log.write('Retry '+file+' after a missing browser surface\n')
     await page.waitForTimeout(100)
    }
   }
   const captured=(Date.now()-start)/1000
   if(plan.layers&&Date.now()-start>=1000*(plan.layerStart??55)){
    const surfaces=await page.evaluate(()=>[...document.querySelectorAll('canvas')].map(c=>{
     const style=getComputedStyle(c)
     const box=c.getBoundingClientRect()
     let png
     try{png=c.toDataURL('image/png').split(',')[1]}catch{}
     return {id:c.id,pixels:[c.width,c.height],display:[box.x,box.y,box.width,box.height],visible:style.visibility,png}
    }))
    for(const [i,{png,...details}]of surfaces.entries()){
     log.write('Layer '+i+' '+file+' '+JSON.stringify(details)+'\n')
     if(png)await writeFile(join(output,'layer'+i+'-'+file),Buffer.from(png,'base64'))
    }
   }
   // Save partial batches too. A 397-second run otherwise stops
   // recording the guest clock at screenshot 395. Serialising the
   // trace can be slow, so timestamp the screenshot before doing it.
   if(plan.timing&&(last||frame%5===0)){
    const clocks=await page.evaluate(()=>JSON.stringify(window.readCreatorTime()))
    await writeFile(join(output,'timing.json'),clocks)
   }
   log.write(file+' '+JSON.stringify(clip)+' '+captured.toFixed(1)+'s\n')
  }
  const timeline=actions.slice()
  assert.ok(duration>0&&interval>=1)
  for(let i=interval;i<=duration;i+=interval)timeline.push([i,'frame'])
  timeline.sort(([a],[b])=>a-b)
  let shift=0,ready=false
  const sync=[]
  for(const [time,op,x,y,button='left']of timeline){
   if(target&&plan.timing==='navigation'&&!ready&&time>=90){
    // Wait for the actual lit Target artwork and active 936 locals.
    // A busy guest can still be opening the game at the nominal time
    // of the first press. Shift only the remaining test inputs and
    // capture schedule. Leave the game clock and logged times alone.
    const crc=width===800&&bpp===32?3699163671:width===1024&&bpp===16?2626258699:0
    assert(crc,'Missing ready-state image for this layout')
    await page.waitForFunction(crc=>{
     const control=window.readCreatorControl(),log=window.readCreatorTime()
     return control.frames.at(-1)?.[1]===crc&&log.navigation?.length&&log.frames.length>6
    },crc,{timeout:180000,polling:200})
    shift=Math.max(0,Date.now()-start+2900-90000)
    ready={shift,crc,sync}
    log.write('Ready for control input. Schedule shifted by '+shift+' ms\n')
    await writeFile(join(output,'ready.json'),JSON.stringify(ready))
   }
   const wait=start+time*1000+shift-Date.now()
   if(wait>0)await page.waitForTimeout(wait)
   if(op==='sync'){
    // Wait for a number of real viewer updates, never an expected
    // camera pose. Retain the actual guest time and all the frames.
    assert(ready&&plan.timing==='navigation'&&x>0)
    const until=await page.evaluate(n=>window.readCreatorTime().frames.length+n,x)
    await page.waitForFunction(n=>window.readCreatorTime().frames.length>=n,until,{timeout:75000,polling:40})
    shift=Math.max(shift,Math.ceil(Date.now()-start-time*1000))
    sync.push([time,shift])
    await writeFile(join(output,'ready.json'),JSON.stringify(ready))
   }else if(op==='frame'){
    const last=time+interval>duration
    await record(last)
    if(samples)await samples(last)
    if(faces)await faces(last)
   }
   else if(op==='key')await page.keyboard.press(x,{delay:y||80})
   else if(op==='hold')await page.keyboard.down(x)
   else if(op==='release')await page.keyboard.up(x)
   else if(op==='move'||op==='click'||op==='double'||op==='jump'){
    const box=await canvas.boundingBox()
    const xy=[box.x+x,box.y+y]
    await page.mouse.move(...xy,{steps:op==='jump'?1:4})
    if(op==='click'||op==='double')await page.mouse.click(...xy,{button,delay:plan.clickDelay??85,clickCount:op==='double'?2:1})
   }else if(op==='down')await page.mouse.down({button:x||'left'})
   else if(op==='up')await page.mouse.up({button:x||'left'})
   else if(op==='overlay'){
    const dl=page.waitForEvent('download',{timeout:100000})
    await page.evaluate(()=>saveOverlay())
    await(await dl).saveAs(join(local,run+'-overlay.zip'))
    saved=true
   }else throw Error('Unexpected reference action '+op)
  }
  console.log('Desktop reference',run,frame,'frames',saved?'with overlay':'')
 }finally{
  await page.close()
  log.end()
  port.close()
 }
}
