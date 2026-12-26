import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'

export async function trainerCheck(page,dir){
 await mkdir(dir,{recursive:true})
 await page.getByRole('button',{name:'Wizard Trainer',exact:true}).click()
 await page.locator('[data-scene="Contents"]').waitFor()
 const loaded=await page.evaluate(()=>[...document.fonts].find(f=>f.family==='HoratioDMed')?.status)
 assert.equal(loaded,'loaded','Trainer font at lesson startup')
 await page.screenshot({path:dir+'/trainer.png'})
 const {transitionDisplay}=await import('./transition-display.mjs')
 await transitionDisplay(page)
 const metrics=await page.evaluate(async()=>{
  const t=creator.trainer
  const voices=[...t.files].filter(f=>f.endsWith('.wav'))
  const missing=Object.values(t.book.wav).filter(f=>!voices.includes(f))
  const {pcmBuffer}=await import('/src/wave.js')
  const ctx=new OfflineAudioContext(1,1,22050)
  const failed=[]
  const photos=[...new Set([...Object.values(t.book.bmp),...Object.values(t.book.scenes).flat().flatMap(n=>[n.bitmap,n.highBitmap]).filter(Boolean)])]
  const [face]=await document.fonts.load('19px HoratioDMed')
  const font=face?.status
  // Bound the number of in-flight image requests. Keep a reference
  // to each Image until its decode promise has resolved in Firefox.
  const images=photos.values()
  await Promise.all(Array.from({length:6},async()=>{
   for(const id of images){
    const img=new Image()
    img.src='./art/trainer/images/'+id+'.png'
    try{await img.decode()}
    catch(err){throw Error('Cannot decode '+img.src+' ('+err.message+')')}
   }
  }))
  const next=voices.values()
  let total=0
  await Promise.all(Array.from({length:6},async()=>{
   for(const file of next){
    try{
     const bytes=await fetch('./art/trainer/'+file).then(r=>r.arrayBuffer())
     const clip=pcmBuffer(ctx,bytes)
     total+=clip.duration
    }catch{failed.push(file)}
   }
  }))
  return {font,missing,failed,audio:voices.length,seconds:Math.round(total),images:photos.length}
 })
 console.log(metrics)
 assert.equal(metrics.font,'loaded')
 assert.equal(metrics.images,249)
 assert.deepEqual(metrics.missing,[])
 assert.deepEqual(metrics.failed,[])
 const pixels=await page.evaluate(async()=>{
  const t=creator.trainer
  const saved={later:t.later,voice:t.voice}
  t.later=(ms,fn)=>{if(!(ms>3500))fn()}
  t.voice=()=>{}
  try{
   t.go('object_forward')
   t.transitions(t.epoch+3500)
   const line=t.items.get('line 3')
   const canvas=line.el.querySelector('canvas')
   const data=canvas.getContext('2d').getImageData(0,0,canvas.width,canvas.height).data
   const pixel=(x,y)=>Array.from(data.slice((y*canvas.width+x)*4,(y*canvas.width+x)*4+4))
   await Promise.all([...t.frame.querySelectorAll('img')].map(i=>i.decode()))
   return [pixel(18,57),pixel(22,53),pixel(37,38),pixel(57,18)]
  }finally{Object.assign(t,saved)}
 })
 assert.deepEqual(pixels,[[255,0,0,255],[255,255,255,255],[255,0,0,255],[0,0,0,0]])
 await page.screenshot({path:dir+'/trainer-lesson.png'})
 const result=await page.evaluate(()=>{
  const t=creator.trainer
  const events=[],lost=[],overflow=[],seen=new Set(),covered=new Set()
  let timeline=[],clock=0,auto=0,links=0,triggers=0,frames=0
  const originals={voice:t.voice,movie:t.movie,later:t.later}
  t.voice=(name,ch)=>{events.push([name,ch,clock])}
  t.movie=(name,x,y)=>{if(!t.files.has(t.book.avi[name.toLowerCase()]))lost.push(name)}
  t.later=(ms,fn)=>ms>0?timeline.push({time:clock+ms,fn}):fn()
  const advance=ms=>{
   for(;;){
    timeline.sort((a,b)=>a.time-b.time)
    if(!timeline[0]||timeline[0].time>ms)break
    const {time,fn}=timeline.shift()
    clock=time
    fn()
   }
   clock=ms
   t.transitions(t.epoch+ms)
  }
  const start=(name)=>{
   clock=0
   timeline=[]
   events.length=0
   t.vars={}
   t.go(name)
  }
  const hittable=el=>{
   const r=el.getBoundingClientRect()
   for(const fx of [.5,.15,.85])for(const fy of [.5,.15,.85]){
    const hit=document.elementFromPoint(r.left+r.width*fx,r.top+r.height*fy)
    if(el.contains(hit))return true
   }
   return false
  }
  const compareHint=click=>{
   start('build_mode')
   advance(1500)
   if(click)t.items.get('h_playbuild').el.click()
   advance(6500)
   return events.filter(([,ch])=>!ch).map(([s])=>s)
  }
  const slow=compareHint(false),fast=compareHint(true)
  for(const [idx,name] of t.order.entries()){
   start(name)
   const duration=t.items.get('b_exit').leave
   for(const n of t.items.values()){
    if(n.blit||n.designSize){
     const s=n.el.querySelector('img').style
     const rect=[s.left,s.top,s.width,s.height].map(parseFloat)
     const bounds=n.blit||[0,0,...n.box.slice(2)]
     if(rect.some((v,i)=>v!==bounds[i]))lost.push(name+'/'+n.name+' bounds')
    }
    if(n.animation){
     const a=n.el.querySelector('img').getAnimations()[0]
     const timing=a?.effect.getTiming()
     const [speed,nframes]=n.animation
     const period=Math.floor(10000/speed)
     // Firefox converts the millisecond delay via seconds.
     if(!timing||Math.abs(timing.delay-(n.start||0))>1e-6||timing.duration!==nframes*period){
      lost.push([name,n.name,timing?.delay,n.start,timing?.duration,nframes*period])
      continue
     }
     const hidden=n.el.hidden
     n.el.hidden=false
     a.pause()
     const img=n.el.querySelector('img')
     for(let i=0;i<nframes;i++){
      a.currentTime=(n.start||0)+period*(i+.5)
      const x=new DOMMatrix(getComputedStyle(img).transform).m41
      if(Math.abs(x+i*n.box[2])>.01)lost.push([name,n.name,i,x])
      frames++
     }
     n.el.hidden=hidden
    }
   }
   const controls=[...t.items.values()].filter(n=>n.kind===3||n.kind===5)
   const interactive=n=>n.events?.[4]||n.events?.[7]||n.events?.[19]?.some(([a])=>a===188)
   for(const n of controls)if(interactive(n))seen.add(name+'/'+n.name)
   for(const n of t.items.values())if(n.kind===2){
    const h=n.el.hidden
    n.el.hidden=false
    if(n.el.scrollHeight>n.el.clientHeight+1||n.el.scrollWidth>n.el.clientWidth+1)overflow.push([name,n.name])
    n.el.hidden=h
   }
   advance(duration-1)
   // Visit each reachable action once. Restore the other buttons after
   // testing an alternative (for example, any one of six yellow bricks).
   const visit=()=>{
    const entries=[...t.items.values()]
    const available=controls.filter(n=>interactive(n)&&!n.el.disabled&&!n.el.hidden&&hittable(n.el))
    const before=entries.map(({enabled,visible})=>({enabled,visible}))
    const vars={...t.vars}
    for(const n of available){
     const key=name+'/'+n.name
     if(covered.has(key))continue
     covered.add(key)
     const route=n.events?.[4]?.find(([a])=>a===124||a===180||a===181||a===123)
     if(route){
      const [code,value]=route
      const title=code===123?'main':code===124?value:t.order[idx+(code===180?1:-1)]
      let target
      const go=t.go,show=t.app.panel.show
      t.go=t.app.panel.show=page=>{target=page}
      n.el.click()
      t.go=go
      t.app.panel.show=show
      if(target!==title||code!==123&&!t.order.some(p=>p.toLowerCase()===title?.toLowerCase()))lost.push(key)
      links++
     }else{
      n.el.dispatchEvent(new PointerEvent('pointerenter'))
      if(n.events?.[4])n.el.click()
      else if(n.events?.[7])n.el.dispatchEvent(new MouseEvent('contextmenu',{cancelable:true}))
      n.el.dispatchEvent(new PointerEvent('pointerleave'))
      triggers++
      visit()
     }
     entries.forEach((n,i)=>t.update(Object.assign(n,before[i])))
     t.vars={...vars}
    }
   }
   visit()
   if(duration<30000){
    advance(duration)
    auto++
    if(t.page!==t.order[idx+1])lost.push(name)
   }
  }
  Object.assign(t,originals)
  t.vars={}
  t.go('Contents')
  return {slow,fast,auto,links,triggers,frames,lost,overflow,total:seen.size,untested:[...seen].filter(k=>!covered.has(k))}
 })
 console.log(result)
 assert.ok(result.slow.includes('T2003'))
 assert.ok(!result.fast.includes('T2003'))
 assert.deepEqual(result.lost,[])
 assert.deepEqual(result.overflow,[])
 assert.deepEqual(result.untested,[])
 // Exercise a real audio completion, including cleanup of the AVI
 // window and the previously covered still. Navigation can replace it.
 await page.evaluate(()=>creator.trainer.go('admove_home'))
 await page.locator('[data-trainer="h_home"]').click()
 await page.waitForFunction(()=>{
  const p=creator.trainer.player
  return p?.track.currentTime>.05&&p.canvas.isConnected&&!p.canvas.hidden
 })
 await page.waitForFunction(()=>!creator.trainer.player,null,{timeout:10000})
 assert.equal(await page.locator('.trainer .film').count(),0)
 assert(await page.locator('[data-trainer="G_home_end"]').isVisible())
 assert(await page.locator('[data-trainer="g_home"]').isHidden())
 await page.locator('[data-trainer="h_home"]').click()
 await page.waitForFunction(()=>creator.trainer.player?.track.currentTime>.05)
 await page.locator('[data-trainer="H_NextScreen"]').click()
 assert.equal(await page.evaluate(()=>creator.trainer.player),null)
 await page.locator('[data-trainer="B_Exit"]').click()
 assert.equal(await page.evaluate(()=>creator.trainer.effects.size),0)
}
