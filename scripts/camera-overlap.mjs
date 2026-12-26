// Re-enter 936 through real form controls while its script is at waitf.
// Use the CD timings in camera_overlap.py. Only the clock and the
// initial camera pose are controlled. The JS hook records the effects.
import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'

export async function overlappingCamera(page){
 const reference=JSON.parse(await readFile('analysis/cad/camera-overlap.json','utf8'))
 const labels=['','Target','Zoom out','Zoom in','Move up','Move down','Move left','Move right','Examine','Examine','Home view']
 const button=async code=>{
  const [x,y]=await page.getByRole('button',{name:labels[code],exact:true}).evaluate(b=>{
   const r=b.getBoundingClientRect()
   return [r.x+r.width/2,r.y+r.height/2]
  })
  const button=code===8?'right':'left'
  await page.mouse.move(x,y)
  await page.mouse.down({button})
  return ()=>page.mouse.up({button})
 }
 const start=new Date(2020,0,1)
 await page.clock.install({time:start})
 await page.clock.pauseAt(new Date(start.getTime()+2000))
 const timers=await page.evaluate(async()=>{
  const {Navigation}=await import('/src/camera.js')
  const {origin,unit}=await import('/src/data.js')
  const angle=r=>Math.round(r*65536/360)<<16>>16
  const step=Navigation.prototype.step
  Navigation.prototype.step=function(...args){
   const result=step.apply(this,args)
   const l=this.vm.locals
   window.eyeFrames.push([this.vm.offset,this.vm.markers[6],...this.pos,...this.rot.map(angle),
     ...l.slice(3,6),l[12],this.dial==null?[]:[[6,this.dial]]])
   return result
  }
  window.startEye=([focus,distance,phi,theta])=>{
   creator.stopHelp()
   creator.view.restore({focus:focus.map((x,i)=>(x-origin[i])/unit),
     range:distance/unit,pitch:phi*Math.PI/32768,azimuth:-theta*Math.PI/32768})
   window.eyeFrames=[]
  }
  return creator.timers.EXAMINE.ms
 })
 let count=0,n=0
 if(process.argv.includes('--exam-release')){
  const late=JSON.parse(await readFile('analysis/cad/camera-late.json','utf8'))
  for(const [args,frames] of late){
   const [first,second,ms,split]=args
   const msg='Quick Examine '+second+' after '+first+' at '+ms+' ms'
   await page.evaluate(a=>startEye(a),args.slice(4,8))
   if(first===11){
    // Use the same ground point as Mouse3D in the native fixture.
    await page.evaluate(async p=>{
     const {origin,unit}=await import('/src/data.js')
     creator.view.jump({point:p.map((x,i)=>(x-origin[i])/unit)})
    },args[8])
   }else{
    const up=await button(first)
    await up()
   }
   await page.clock.runFor(ms+([8,9].includes(first)?timers:0))
   const active=await page.evaluate(()=>!!creator.view.navigator)
   assert(active,msg+' must start before release')
   const up=await button(second)
   await up()
   await page.clock.runFor(920)
   const result=await page.evaluate(()=>[eyeFrames,!!creator.view.navigator])
   assert.equal(result[1],false,msg)
   assert.equal(result[0].length,frames.length,msg+' after '+split+' steps')
   for(const [i,row] of frames.entries())assert.deepEqual(result[0][i],row,msg+' step '+i)
   count+=frames.length
   n++
  }
  // Restoring a different viewpoint explicitly must cancel the timer.
  await page.evaluate(args=>startEye(args.slice(4,8)),late[0][0])
  const up=await button(9)
  await up()
  const saved=await page.evaluate(()=>{
   creator.view.home()
   return creator.view.snapshot()
  })
  await page.clock.runFor(800)
  assert.deepEqual(await page.evaluate(()=>creator.view.snapshot()),saved)
  console.log(n,'quick Examine taps and',count,'camera steps matched SS3D')
  return
 }
 for(const [args,frames] of reference){
  const [first,held,change,second,length]=args
  if(first===11||(first>=8&&held!==1))continue
  const label=labels[first]+' ('+first+') then '+labels[second]+' ('+second+')'
  await page.evaluate(a=>startEye(a),args.slice(5,9))
  const examine=first===8||first===9
  const later=second===8||second===9
  const end=await button(first)
  if(first>=8)await end()
  // A 16 ms animation frame can trail a 40 ms viewer boundary.
  // Place the write just before the following viewer step.
  await page.clock.runFor((examine?timers:0)+40*change-8-(later?timers:0))
  if(first<8)await end()
  const release=await button(second)
  if(length)await page.clock.runFor(length*40+(later?timers:0))
  await release()
  await page.clock.runFor(1650)
  const actual=await page.evaluate(()=>[eyeFrames,creator.ed.targeting,!!creator.view.navigator])
  for(const [i,row] of frames.entries())assert.deepEqual(actual[0][i],row,label+' step '+i)
  assert.equal(actual[0].length,frames.length,label+' updates')
  assert.deepEqual(actual.slice(1),[false,false],label+' end')
  count+=frames.length
  n++
 }
 console.log(n,'button combinations and',count,'camera steps matched the original interpreter')
}

// After Zoom to Target, 936:02076 keeps waiting for MouseB to clear.
// The VB lamp keeps blinking during this wait, then event 6 resets it.
export async function holdTarget(page){
 const start=new Date(2020,0,1)
 await page.clock.install({time:start})
 await page.clock.pauseAt(new Date(+start+1700))
 const ratio=page.viewportSize().width/800
 const xy=(x,y)=>[x,y].map(n=>Math.round(n*ratio))
 const state=()=>page.evaluate(()=>{
  const {view,ed,targetButton}=creator
  return [view.navigator?.vm.offset||0,view.worldButtons||0,ed.targeting,
   targetButton.firstChild.src.endsWith('-ON.png'),view.camera.position.toArray(),view.range]
 })
 let held=0,overlaps=0,rejected=0
 const point=async(button,x=614,y=305)=>{
  await page.evaluate(()=>{creator.stopHelp();creator.view.home()})
  await page.mouse.click(...xy(658,446))
  assert((await state())[2])
  await page.mouse.move(...xy(x,y))
  await page.clock.runFor(200)
  await page.mouse.down({button})
 }
 for(const play of [false,true]){
  if(play){
   await page.mouse.click(...xy(246,51))
   await page.clock.runFor(150)
   assert(await page.evaluate(()=>!!creator.play))
  }
  for(const release of ['left','right','blur','cancel']){
   const button=release==='right'?release:'left'
   await point(button)
   await page.clock.runFor(1260)
   const before=await state()
   assert.deepEqual(before.slice(0,3),[2080,button==='left'?1:2,false],release)
   await page.clock.runFor(100)
   assert.deepEqual(await state(),[...before.slice(0,3),!before[3],...before.slice(4)])
   if(release==='blur')await page.evaluate(()=>window.dispatchEvent(new Event('blur')))
   if(release==='cancel')await page.evaluate(()=>creator.view.canvas.dispatchEvent(new PointerEvent('pointercancel')))
   if(button===release)await page.mouse.up({button})
   await page.clock.runFor(100)
   assert.deepEqual(await state(),[0,0,false,true,...before.slice(4)],release+' finished')
   if(button!==release)await page.mouse.up({button})
   held++
  }
  for(const button of ['left','right']){
   await point(button,594,61)
   await page.clock.runFor(220)
   const a=await state()
   assert.equal(a[0],2080,'Blocked ray should skip interpolation and wait for release')
   assert.equal(a[5],125)
   await page.clock.runFor(100)
   const b=await state()
   assert.notEqual(a[3],b[3],button+' rejected Target light')
   assert.deepEqual(a.slice(4),b.slice(4))
   await page.mouse.up({button})
   await page.clock.runFor(120)
   assert.deepEqual(await state(),[0,0,false,true,...a.slice(4)])
   rejected++
  }
  if(play)break
  let finish
  for(const next of [null,[658,446],[354,434],[694,446],[423,439],[734,421]]){
   await point('left')
   await page.mouse.up()
   await page.clock.runFor(340)
   assert.equal((await state())[0],1971)
   if(next)await page.mouse.click(...xy(...next))
   await page.clock.runFor(1000)
   const row=await state()
   if(next){assert.deepEqual(row,finish,'during approach '+next.join(','));overlaps++}
   else finish=row
  }
 }
 console.log(held,'held Target picks,',rejected,'rejected picks and',overlaps,'overlapping buttons passed')
}

// A click off the world sends event 6, even if the waiting marker
// was never replaced. The next hit can still choose the truck.
export async function outsideTarget(page){
 const start=new Date(2020,0,1)
 await page.clock.install({time:start})
 await page.clock.pauseAt(new Date(+start+1700))
 const ratio=page.viewportSize().width/800
 const xy=(x,y)=>[x,y].map(n=>Math.round(n*ratio))
 const state=()=>page.evaluate(()=>{
  const {view,ed,targetButton,play}=creator
  return [ed.targeting,targetButton.firstChild.src.endsWith('-ON.png'),!!view.navigator,!!play,view.range]
 })
 const delay=n=>page.clock.runFor(n)
 const press=async(x,y,button='left')=>{
  await page.mouse.move(...xy(x,y))
  await delay(180)
  await page.mouse.down({button})
  await delay(180)
  await page.mouse.up({button})
  await delay(370)
 }
 let samples=0
 const still=async(armed,play)=>{
  for(let i=0;i<4;i++){
   const row=await state()
   assert.deepEqual(row.slice(0,4),[armed,true,false,play])
   await delay(100)
   samples++
  }
 }
 for(const [x,y,b,play]of [[14,78,'left',false],[772,362,'right',false],
  [178,533,'left',false],[174,531,'left',false],[146,265,'left',false],[244,55,'left',true]]){
  await page.evaluate(()=>{creator.stopHelp();creator.view.home()})
  await press(658,446)
  const first=await state()
  assert.equal(first[0],true)
  await delay(100)
  assert.notEqual(first[1],(await state())[1])
  await page.mouse.move(...xy(532,336))
  await delay(400)
  await press(x,y,b)
  if(x===146)assert.equal(await page.evaluate(()=>creator.panel.page),'toy')
  await still(true,play)
  await page.mouse.move(...xy(614,305))
  await delay(150)
  await page.mouse.down()
  await delay(1300)
  for(let i=0;i<4;i++){
   const row=await state()
   assert.deepEqual(row.slice(0,4),[false,true,true,play])
   assert(row[4]<25)
   await delay(100)
   samples++
  }
  await page.mouse.up()
  await delay(120)
  await still(false,play)
  if(x===146){
   assert.equal((await state())[4],15.9375,'Target through the open Toy Box')
   await press(236,165)
   assert.equal(await page.evaluate(()=>creator.panel.page),'main')
  }
  if(play){
   await press(658,446)
   await press(194,51)
   await still(true,false)
   await press(614,305)
   await delay(1000)
   await still(false,false)
  }
 }
 console.log(samples,'steady lamp samples and pending Target clicks across the panel and mode switch passed')
}

async function compareOrbits(trial){
 const recorded=process.argv.includes('--check-orbits')
 const base='analysis/windows/frames/lamp-'+trial+'/'
 const timing=recorded&&JSON.parse(await readFile(base+'timing.json','utf8'))
 const setup=recorded&&JSON.parse(await readFile(base+'ready.json','utf8'))
 const vertex=([x,y,z])=>[2000000+Math.round(80*x),Math.round(80*y),2000000+Math.round(80*z)]
 let matched=0
 const compare=(t,pose,preview)=>{
  if(!recorded)return
  const shift=setup.sync?.findLast(([at])=>at<=t)?.[1]??setup.shift
  const time=shift+t*1000
  assert(timing.frames.at(-1)[0]>=time,trial+' incomplete')
  const row=timing.navigation.findLast(r=>r[0]<=time)
  const [x,y,z]=pose.position
  const eye=vertex([x,y,-z]).map(n=>n-50)
  assert.deepEqual([pose.range*80,...eye],[row[6],...row.slice(8,11)],trial+' eye and distance at '+t)
  if(preview)assert.deepEqual(vertex(preview),row.slice(3,6),trial+' centre at '+t)
  matched++
 }
 const finish=()=>{
  if(recorded)console.log(trial,matched,'camera samples matched Windows')
 }
 return {compare,finish}
}

// Click the background, a form control or the other half of the switch.
// Check the pending pick, then the camera after a long press and Home.
// The action list is shared with Windows. No guest state drives the game.
export async function targetPanel(page){
 const {cameraClock}=await import('./desktop-examine.mjs')
 await cameraClock(page)
 const width=page.viewportSize().width
 const trial='targetsettle'+width
 const {actions}=JSON.parse(await readFile('analysis/windows/'+trial+'.json','utf8'))
 const {compare,finish}=await compareOrbits(trial)
 const measured=process.argv.includes('--check-orbits')
 let inputs
 if(measured){
  const {execFileSync}=await import('node:child_process')
  const {clockInputs}=await import('./desktop-targets.mjs')
  inputs=JSON.parse(execFileSync(process.env.PYTHON||'python3',['scripts/desktop_targets.py','--panel',trial]))
  await clockInputs(page)
 }
 const delay=ms=>page.clock.runFor(ms)
 const pose=()=>page.evaluate(()=>{
  const {view,ed,targetButton,panel,play}=creator
  return {pending:ed.targeting,lamp:targetButton.firstChild.src.endsWith('-ON.png'),
   position:view.camera.position.toArray(),centre:view.targetPoint,range:view.range,
   moving:!!view.navigator,page:panel.page,play:!!play}
 })
 let count=0
 for(const [s,op,x,y] of actions){
  if(s<93||op==='sync')continue
  const i=Math.floor((s-99)/23)
  const t=100+23*i,dt=Math.round(100*(s-t))
  if(op==='jump'||op==='move'){
   await page.mouse.move(x,y)
   await delay(190)
  }else if(op==='down'){
   if(dt===0){
    const home=await pose()
    assert(!home.pending&&!home.moving)
    compare(t-2,home)
   }
   if(dt===900){
    const p=await pose()
    assert(p.lamp&&p.pending&&!p.moving)
    assert.equal(p.play,i===6)
    if(i===4)assert.equal(p.page,'toy')
    compare(t+8.99,p,p.centre)
   }
   if(inputs?.[s]){
    await page.evaluate(steps=>{
     if(cameraTiming.length)throw Error('Unconsumed camera readings')
     window.cameraTiming=steps
    },inputs[s])
   }
   await page.mouse.down({button:x})
   await delay(dt===900?Math.max(1350,(inputs?.[s]?.length??0)*40+90):dt===500?550:230)
  }else if(op==='up'){
   await page.mouse.up({button:x})
   await delay(dt===1623?Math.max(1400,(inputs?.[t+16]?.length??0)*40+90):310)
   if(dt===555||dt===1035){
    const p=await pose()
    assert(!p.moving&&p.lamp)
    assert.equal(p.pending,dt===555)
    if(dt===1035){
     console.log('trip',i+1,p.page,p.range,p.position)
     compare(t+14,p)
     count++
    }
   }
  }else assert.fail(op)
 }
 assert.equal(count,7)
 if(measured){
  const n=Object.values(inputs).flat(2).length
  assert.deepEqual(await page.evaluate(()=>[cameraTiming.length,timerReads]),[0,n])
  console.log(n,'clock readings from the Target and Home instructions replayed')
 }
 finish()
 console.log(count,'Target trips across the panel and back passed')
}

// 936:03910 receives a nonzero DISPLAY VIEWPOINTS, clears the pending
// pick and notifies the form. Leaving the list must not arm Target again.
export async function targetViews(page){
 const {cameraClock}=await import('./desktop-examine.mjs')
 await cameraClock(page)
 const width=page.viewportSize().width
 const xy=(x,y)=>[x,y].map(n=>Math.round(n*width/800))
 const delay=ms=>page.clock.runFor(ms)
 const driver=process.argv.includes('--driver-path')
 const trial=driver?'targetdriver'+width:'targetreturn'+width+(width===800?'r':'')
 const {compare,finish}=await compareOrbits(trial)
 const pos=()=>page.evaluate(()=>{
  const {ed,view,panel,play,targetButton}=creator
  return {page:panel.page,pending:ed.targeting,position:view.camera.position.toArray(),
    centre:view.targetPoint,range:view.range,light:targetButton.firstChild.src.endsWith('-ON.png'),
    subject:play?.subject?.type,flight:!!view.navigator}
 })
 const move=async(x,y)=>{
  await page.mouse.move(...xy(x,y))
  await delay(120)
 }
 const click=async(x,y,ms=210)=>{
  await move(x,y)
  await page.mouse.down()
  await delay(ms)
  await page.mouse.up()
  await delay(310)
  await page.mouse.move(...xy(8,81))
  await delay(200)
 }
 await page.evaluate(async()=>{
  const {scriptRandom}=await import('/src/random.js')
  scriptRandom.seed(120)
 })
 await click(245,56)
 compare(109,await pos())
 for(const route of driver?['standard','driver']:['standard','spectator','driver']){
  const start=await pos()
  assert(!start.subject)
  assert.equal(start.page,'main')
  await click(658,446)
  await move(532,336)
  const ready=await pos()
  assert(ready.pending&&ready.centre)
  if(driver)await move(151,234)
  else await move(461,402)
  const point=await page.evaluate(()=>creator.view.targetPoint)
  await click(151,234)
  const views=await pos()
  assert.equal(views.page,'views')
  assert.equal(views.pending,false)
  assert.equal(views.centre,null)
  assert(views.light)
  await delay(100)
  assert((await pos()).light)
  if(route!=='standard'){
   await click(route==='spectator'?531:661,144)
   const follow=await pos()
   console.log(route,follow.page,follow.subject,follow.range)
   assert(follow.subject)
   assert(!follow.pending)
   assert.equal(follow.page,route==='spectator'?'main':'follow')
   if(route==='spectator')await click(151,234)
   else await click(235,165)
   assert.equal((await pos()).page,'views')
  }
  await click(402,144)
  const back=await pos()
  assert.equal(back.page,'main')
  assert(!back.subject&&!back.pending)
  await click(532,336)
  await delay(1100)
  const ground=await pos()
  assert(!ground.pending&&!ground.flight)
  assert.deepEqual(ground.position,back.position)
  assert.equal(ground.range,back.range)
  if(driver||route!=='driver'){
   const t=route==='standard'?131:driver?198:193
   compare(t,ground,point)
  }
  if(driver){
   await click(734,421)
   await delay(1100)
   compare(route==='standard'?147:207,await pos())
   continue
  }
  await click(423,439,115)
  await delay(610)
  const orbit=await pos()
  assert(!orbit.flight)
  assert.notDeepEqual(orbit.position,ground.position)
  if(route!=='driver')compare(route==='standard'?136:199,orbit,point)
  console.log(route,'preview',point,'Examine',orbit.position)
  await click(734,421)
  await delay(1100)
 }
 if(driver){
  await click(658,446)
  await move(532,336)
  await click(186,51)
  assert((await pos()).pending)
  await click(532,336)
  await delay(1200)
  const picked=await pos()
  assert(!picked.pending&&!picked.flight)
  assert.equal(picked.range,12.5125)
  compare(228,picked)
 }
 finish()
 console.log('Pending pick and orbit after switching cameras passed')
}
