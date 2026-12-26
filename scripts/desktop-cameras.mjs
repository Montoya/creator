// When a driver moves, each camera draws a different view, and each
// console can affect visibility on the next. Draw them in sequence even
// on ticks where we need no screenshot.
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'

export async function replayCameras(page,folder,rec,actions,shots,until){
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+folder+'/'
 const large=['lampglass','salvohi'].includes(folder)||folder.startsWith('bullseye')&&folder!=='bullseye'
 const scale=page.viewportSize().width/(large?1024:800)
 const lenses=(process.argv.includes('--check-eyes')||process.argv.includes('--check-fragments'))?await import('./desktop-lenses.mjs'):null
 if(lenses){
  assert(!shots.length&&until===rec.frames.length-1)
  await lenses.recordEyes(page,folder)
 }
 const ticks=new Map()
 let previousPanel='main'
 for(const [observed,...input] of actions){
  // The recordings mark the first draw of the six consoles. Submit
  // the request before both waitf calls, with the main eye active.
  const [,,panel]=input
  const tick=observed-(panel==='views'&&previousPanel!==panel?2:0)
  previousPanel=panel
  assert(Number.isInteger(tick)&&tick>=0&&tick<rec.frames.length)
  // A stalled viewer can receive both the press and the next mouse
  // position before the catapult script runs its first instruction.
  const prior=ticks.get(tick)
  if(prior){
   assert(prior.input[5]==='press'&&input[5]==='drag'&&!prior.move)
   prior.move=input.slice(0,2)
  }else ticks.set(tick,{input})
 }
 if(shots.length){
  // During measurement limit the search to nearby wall times. Script
  // clocks run independently of the host's one-second screenshot timer.
  const read=file=>readFile('analysis/windows/frames/'+folder+'/'+file)
  const {frames,draws,reads}=JSON.parse(await read('timing.json'))
  // A guest with a slow message loop can deliver a screenshot seconds
  // after its requested time. Keep the interval over which it was
  // captured. This log is used only while measuring new fixtures.
  const log=await read('windows.log').catch(()=>null)
  const delivery={}
  for(const [,index,seconds]of String(log).matchAll(/^(\d+)\.png .*? ([\d.]+)s$/gm)){
   delivery[+index]=Math.round(Number(seconds)*1000)
  }
  const first=rec.startFrame??(frames.findIndex(r=>r[1]===draws[0][2])-(folder==='steerroad'?1:0))
  const seen=new Set(reads.map(r=>r[0]))
  const times=frames.slice(first).filter(r=>seen.has(r[1])).slice(0,rec.frames.length).map(r=>r[0])
  assert.equal(times.length,rec.frames.length)
  const targets=await Promise.all(shots.map(async n=>[Number(n),'data:image/png;base64,'+(await read(String(n).padStart(3,'0')+'.png')).toString('base64')]))
  const inspect=process.argv.includes('--inspect-motion')
  await page.evaluate(async({targets,times,delivery,inspect})=>{
   const {rgb565}=await import('/src/display.js')
   const mask=rgb565?0xf8fcf8:0xffffff
   const v=creator.view
   const {x,y,width:w,height:h}=v.viewport
   const list=await Promise.all(targets.map(async([n,url])=>{
    const img=new Image()
    img.src=url
    await img.decode()
    const canvas=document.createElement('canvas')
    canvas.width=w;canvas.height=h
    const ctx=canvas.getContext('2d')
    ctx.drawImage(img,-x,-y)
    const ref=new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer)
    canvas.width=x
    canvas.height=y+h
    ctx.drawImage(img,0,0)
    return [n,ref,new Uint32Array(ctx.getImageData(0,0,x,y+h).data.buffer)]
   }))
   const best=window.motionMatches={}
   // The VB timer repaints the needle independently of SS3D. Find the
   // most recent sampled pose that can account for a visible needle.
   // Only record *when* to read the dashboard, never the reading.
   const history=new Map(),messages=new Map()
   const {measureDeck}=await import('/scripts/desktop-deck.mjs')
   const count=measureDeck(x,mask)
   function gauge(tick,near){
    const {play,panel}=creator
    if(panel.page!=='follow'){history.clear();return}
    const d=play.instruments
    if(!d.ctx)return
    const pilot=d.actor.isPilot
    // Sample the real drawing code on every step for this search.
    if(!pilot)d.update(d.clock.start+d.interval*(d.last+1))
    const {canvas}=d.ctx
    const rect=canvas.getBoundingClientRect()
    const {width,height}=canvas
    const px=Math.round(rect.x),py=Math.round(rect.y)
    let pixels
    for(const [n,,reference]of near){
     if(pilot){
      const events=count(d,n,reference)
      if(events==null)continue
      messages.set(n,events)
      d.last=-1
      d.clock.tick=0;d.clock.angle=null;d.clock.dashboardAngle=0
      d.update(d.clock.start+d.interval*events)
      pixels=null
     }
     pixels??=new Uint32Array(d.ctx.getImageData(0,0,width,height).data.buffer)
     let same=true
     for(let j=0;j<height&&same;j++){
      const offset=(py+j)*x+px
      for(let k=0;k<width;k++){
       const c=pixels[j*width+k]
       const bits=pilot&&rgb565?0xf8f8f8:mask
       if(c>>>24&&(c^reference[offset+k])&bits){same=false;break}
      }
     }
     if(same){
      history.set(n,tick)
      // Windows can dispatch frmWalker.Timer after the script pass
      // but before the next 3D buffer has reached the screen.
      const prior=best[n]
      if(prior&&prior.gauge==null&&prior.ticks[0]+1===tick)prior.gauge=tick
     }
    }
   }
   // Keep output limited to per-camera distances and update numbers.
   window.checkFrame=(tick,draw)=>{
    // A slow draw can hold one image for several wall-clock samples.
    // The frame log times the start of the pass, before presentation.
    const near=list.filter(([n])=>{
     const start=Math.min(delivery[n]??Infinity,Math.max(n*1000,delivery[n-1]??0))
     const end=delivery[n]??start
     // The previous buffer survives while the next six views are
     // being drawn. After a stall those passes can take over a second.
     return times[tick]<end+1700&&(times[tick+2]??times.at(-1))>start-1700
    })
    if(!near.length)return draw()
    const p=v.display.projector,scene=p.scene
    gauge(tick,near)
    const perCamera=near.map(()=>[])
    const differences=inspect?near.map(()=>[]):null
    p.scene=function(...args){
     const surface=scene.apply(this,args)
     const rect=v.uniforms.consoleRect.value
     const sx=rect.x,sy=h-rect.y-rect.w
     const {pixels,w:width,h:height}=surface
     if(width!==rect.z||height!==rect.w)throw Error('Unexpected console size '+[width,height,rect.z,rect.w])
     for(const [j,[,ref]]of near.entries()){
      let n=0
      for(let row=0,k=0;row<height;row++){
       const off=(sy+row)*w+sx
       for(let col=0;col<width;col++){
        const value=pixels[k++]
        if(!((value^ref[off+col])&mask))continue
        n++
        if(inspect&&differences[j].length<128){
         differences[j].push([x+sx+col,y+sy+row,ref[off+col]&mask,value&mask])
        }
       }
      }
      perCamera[j].push(n)
     }
     return surface
    }
    try{draw()}finally{p.scene=scene}
    for(const [j,[n]]of near.entries()){
     const distances=perCamera[j]
     if(!distances.length)continue
     const pixels=distances.reduce((a,b)=>a+b)
     const sample=history.get(n)
     const gauge=sample!=null&&times[tick]-times[sample]<=500?sample:null
     // A stopped car can produce the same image for several seconds.
     // Keep the closest matching time, favouring a matching dashboard
     // while the speed needle and power bars are still changing.
     const prior=best[n]
     const distance=i=>Math.abs(times[i]-(delivery[n]??n*1000))
     const closer=prior&&((prior.gauge==null)===(gauge==null)
       ?distance(tick)<distance(prior.ticks[0]):gauge!=null)
     if(!prior||pixels<prior.pixels||pixels===prior.pixels&&closer){
      best[n]={pixels,ticks:[],distances,gauge,events:messages.get(n)}
      if(inspect&&pixels)best[n].differences=differences[j]
     }
     if(inspect){
      const screens=best[n].screens=prior?.screens??[]
      if(distances.length>1)for(const [i,errors]of distances.entries()){
       if(!screens[i]||errors<screens[i][0])screens[i]=[errors,tick]
      }
     }
     if(pixels===best[n].pixels&&best[n].ticks.length<6)best[n].ticks.push(tick)
    }
   }
  },{targets,times,delivery,inspect})
 }else{
  assert(rec.pictures.length||folder==='crosslo')
  await mkdir(dest,{recursive:true})
  let previous=-1
  const images=new Set()
  if(rec.pictures.some(r=>r.length===4)){
   await page.evaluate(()=>{
    // The flight deck has a separate VB timer. Replay only its
    // delivered event counts, never the dial positions or readings.
    const clock=creator.play.instrumentClock
    const advance=clock.advance.bind(clock)
    const select=clock.select.bind(clock)
    clock.events=clock.prior=0
    clock.select=function(actor,ms){
     select(actor,ms)
     this.prior=this.events
    }
    clock.advance=function(ms,period){
     return advance(this.pilot?this.start+(this.events-this.prior)*period:ms,period)
    }
   })
  }
  let count=0
  for(const [tick,n,sample=tick,events]of rec.pictures){
   const opening=sample==='standard'
   const gauge=opening?tick:sample
   if(opening)assert(events==null&&actions.some(([t,,,page])=>t===tick&&page==='views'))
   // The guest can finish linking the vehicles and paint the shadows
   // before it executes any scripts. Capture that buffer as presented.
   if(tick===-1){
    assert(!images.size&&gauge===-1&&events==null&&n>0)
    images.add(n)
    await page.evaluate(()=>Promise.all([...document.images].filter(im=>im.src).map(im=>im.decode())))
    await page.screenshot({path:dest+n+'.png'})
    continue
   }
   assert(Number.isInteger(tick)&&Number.isInteger(n)&&tick<=until)
   assert(tick>previous&&n>0&&!images.has(n))
   const switching=gauge>tick&&ticks.get(gauge)?.input?.[5]==='press'
   assert(Number.isInteger(gauge)&&gauge>previous&&gauge<=until)
   if(switching){
    // A form control (Home or the flight deck) can repaint over
    // the previous 3D frame before SS3D presents the new buffer.
    assert(gauge<=tick+2)
    ticks.get(gauge).present={n,events}
   }else if(gauge>tick)assert(gauge===tick+1&&!actions.some(([step])=>step===gauge))
   assert(!actions.some(([step])=>gauge<step&&step<=tick),'Gauge sample predates the last click')
   images.add(n)
   previous=tick
   if(events!=null){
    assert(Number.isSafeInteger(events)&&events>=count)
    count=events
   }
   const capture=switching?{paint:true}:{n,gauge,events,opening}
   ticks.set(tick,{...ticks.get(tick),...capture})
  }
 }
 if(!ticks.has(until))ticks.set(until,{})
 await page.mouse.move(5,76)
 let done=-1
 async function advance(to,save=false,gauge=to,events){
  if(done>=to)return
  await page.evaluate(async([from,to,save,gauge,events])=>{
   const {view,play,panel}=creator
   if(!play?.paused)throw Error('Expected a paused session')
   const display=view.display,original=display.draw
   const project=(camera,channel,angles)=>{
    const sky=view.floor.material.uniforms.sky.value.image.data
    display.projector.scene(view,camera,channel,angles,sky)
   }
   const draw=()=>view.draw()
   try{
    for(let i=from;i<=Math.max(to,gauge);i++){
     // A timer may have observed this step before the preceding shot.
     // Draw it in sequence and avoid advancing the world twice.
     if(i&&window.pendingStep!==i)play.step()
     window.pendingStep=null
     if(i===gauge&&save&&panel.page==='follow'){
      const d=play.instruments
      if(d.horizons)await Promise.all([...d.horizons,d.glass].map(im=>im.decode()))
      if(events!=null){
       if(!d.actor.isPilot)throw Error('Expected flight deck at step '+i)
       d.clock.events=events
      }
      d.update(play.elapsed)
     }
     if(i>to){window.pendingStep=i;break}
     view.shadows?.play(play.casters)
     display.draw=i===to&&save?original:project
     if(window.checkFrame)window.checkFrame(i,draw)
     else draw()
    }
   }finally{display.draw=original}
   if(save){
    // Switching to the six views can rebuild the form inside play.step.
    // On WebKit img.complete may precede the first visible composition.
    await Promise.all([...document.images].filter(im=>im.src).map(im=>im.decode()))
    await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)))
   }
  },[done+1,to,save,gauge,events])
  done=to
 }
 for(const [tick,{input,move,n,gauge,events,paint,present,opening}] of [...ticks].sort((a,b)=>a[0]-b[0])){
  if(tick>until)break
  if(input){
   await advance(tick-1)
   const [x,y,panel,mode,manual,button,phase]=input
   if(x==='down'||x==='up'){
    await page.keyboard[x](y)
   }else{
    const px=Math.round(x*scale),py=Math.round(y*scale)
    // CFG samples a held pointer before the object scripts read
    // mouseb() and Mouse3D(). A move or release can arrive between
    // the two. Sample the old pointer once, then deliver the event.
    if(phase==='after-pick'){
     assert(['drag','release'].includes(button))
     await page.evaluate(()=>{
      const {play}=creator
      const sample=play.samplePointer
      sample.call(play)
      play.samplePointer=function(){this.samplePointer=sample}
     })
    }
    if(button==='press'){
     await page.mouse.move(px,py)
     await page.mouse.down()
     if(move)await page.mouse.move(...move.map(v=>Math.round(v*scale)))
    }else if(button==='drag')await page.mouse.move(px,py)
    else if(button==='release')await page.mouse.up()
    else await page.mouse.click(px,py,{delay:85})
    if(button!=='press'&&button!=='drag')await page.mouse.move(5,76)
    await page.waitForFunction(()=>[...document.images].every(img=>img.complete))
    // The original inputs leave the entire prompt and explanation
    // time to play. SS3D steps can be accelerated, the audio cannot.
    if(button==='wizard')await page.waitForFunction(()=>{
     const {audio,explaining}=creator
     return !explaining&&![...audio.clips].some(c=>/\/I100[1-6]\.wav$/.test(c.src))
    },undefined,{timeout:15000})
   }
   const status=await page.evaluate(()=>[creator.panel.page,creator.play?.mode,creator.play?.controlled])
   assert.equal(status[0],panel,folder+' step '+tick)
   if(mode!=null)assert.equal(status[1],mode)
   if(manual!=null)assert.equal(status[2],manual)
  }
  if(present){
   await page.evaluate(()=>Promise.all([...document.images].filter(im=>im.src).map(im=>im.decode())))
   if(present.events!=null)await page.evaluate(async events=>{
    const {instruments:d,elapsed}=creator.play
    await Promise.all([...d.horizons,d.glass].map(im=>im.decode()))
    d.clock.events=events
    d.update(elapsed)
   },present.events)
   await page.screenshot({path:dest+present.n+'.png'})
  }
  if(opening)await page.evaluate(()=>{
   // Stop between the two paints without changing the script clock,
   // camera list, GPU buffer or instrument images.
   const {play}=creator
   const reveal=play.revealMonitors
   play.revealMonitors=function(...args){
    delete this.revealMonitors
    window.finishPanel=()=>reveal.apply(this,args)
   }
  })
  if(paint||n||tick===until)await advance(tick,paint||!!n,gauge,events)
  if(n)await page.screenshot({path:dest+n+'.png'})
  if(opening)await page.evaluate(()=>{
   window.finishPanel()
   delete window.finishPanel
  })
 }
 if(lenses)await lenses.checkEyes(page,folder,until+1)
 if(shots.length)console.log('Motion',folder,JSON.stringify(await page.evaluate(()=>window.motionMatches)))
}
