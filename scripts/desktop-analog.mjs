// Replay the middle-button movement bank selected by S3D_DFLT.CFG.
// Windows viewer ticks vary with the rendering load. Only timings
// and physical pointer events enter the browser camera.
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'
import {switchRocker} from './rocker-check.mjs'

// Exercise the live animation clock, normal pointer capture and mode
// changes separately from the fixed-clock desktop comparisons.
export async function liveMouseCamera(page,trackpad=false){
 const down=async button=>{
  if(!trackpad)return page.mouse.down({button})
  await page.keyboard.down('Alt')
  if(button==='middle')await page.keyboard.down('Shift')
  await page.mouse.down()
  if(button==='middle')await page.keyboard.up('Shift')
  await page.keyboard.up('Alt')
 }
 const up=button=>page.mouse.up({button:trackpad?'left':button})
 const [x,y]=page.viewportSize().width===800?[512,200]:[640,280]
 const move=(dx=0,dy=0)=>page.mouse.move(x+dx,y+dy)
 const change=async()=>{
  await move()
  await down('middle')
  await move(-1)
  await up('middle')
  await move()
 }
 const sample=()=>page.evaluate(()=>{
  const {mouseCamera:m,view:v,ed,play}=creator
  return {active:m.active,armed:m.armed,marker:!!m.area?.isConnected,running:m.frame!=null,
   pick:!!play?.pickPoint,selected:ed.selection.length,drag:!!ed.drag,
   yaw:v.azimuth,pitch:v.pitch,eye:v.camera.position.toArray()}
 })
 const active=async on=>{
  const s=await sample()
  assert.equal(s.active,on)
  assert.equal(s.marker,on)
  assert.equal(s.armed,false)
  assert(!s.drag&&!s.pick)
  return s
 }
 const help=async()=>{
  await page.keyboard.press('?')
  await page.waitForSelector('#menu[open]')
  const bounds=await page.locator('#menu').evaluate(menu=>[menu.clientWidth,menu.clientHeight,menu.scrollWidth,menu.scrollHeight])
  assert.deepEqual(bounds.slice(0,2),bounds.slice(2),'Help dialog overflow '+bounds)
  await page.keyboard.press('Escape')
 }
 await help()
 await move()
 await down('middle')
 await page.waitForTimeout(100)
 await up('middle')
 await move(16)
 await active(false)
 await change()
 const start=await active(true)
 await move(6,-6)
 await page.waitForTimeout(180)
 assert.deepEqual(await sample(),start)
 await move(27)
 await page.waitForFunction(yaw=>creator.view.azimuth!==yaw,start.yaw)
 await move()
 const stopped=await active(true)
 assert(!stopped.running)
 await page.waitForTimeout(160)
 assert.deepEqual(await sample(),stopped)
 await page.mouse.down()
 await move(0,18)
 await page.waitForFunction(pitch=>creator.view.pitch!==pitch,stopped.pitch)
 await move()
 await page.mouse.up()
 await down('right')
 await move(15,-20)
 await page.waitForFunction(y=>creator.view.camera.position.y>y,stopped.eye[1])
 await move()
 await up('right')
 assert.equal((await active(true)).selected,start.selected)
 await change()
 await active(false)
 await page.keyboard.press('F2')
 await page.waitForFunction(()=>!creator.view.navigator)
 await switchRocker(page)
 await help()
 await change()
 const initial=await active(true)
 await move(-22)
 await page.waitForFunction(yaw=>creator.view.azimuth!==yaw,initial.yaw)
 await move()
 await change()
 await active(false)
 await page.evaluate(()=>creator.play.choose(creator.play.units.find(u=>u.movable)))
 await page.waitForFunction(()=>creator.play.subject&&creator.play.rig?.props.ATTACHED)
 await change()
 await active(true)
 await page.mouse.down()
 await move(15,17)
 await page.waitForFunction(()=>creator.play.navigation===creator.mouseCamera.control&&creator.mouseCamera.control)
 await page.waitForTimeout(180)
 assert.equal((await active(true)).running,false)
 await move()
 await page.mouse.up()
 assert(!await page.evaluate(()=>!!creator.play.navigation))
 await change()
 await active(false)
 await switchRocker(page)
 await change()
 await move(11,15)
 await page.evaluate(()=>window.dispatchEvent(new Event('blur')))
 assert(!(await active(false)).running)
 console.log('Live mouse camera, dead zone, turns, tilt, lift, Build, Play, Follow, focus loss and help passed')
}

export async function captureMouseCamera(page){
 const width=page.viewportSize().width
 const large=width===1024
 const edge=process.argv.includes('--edge-camera')
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+(edge?'mouse-edge':'mouse-camera-'+width)+'/'
 await mkdir(dest,{recursive:true})
 const plan=JSON.parse(await readFile(new URL('desktop-analog.json',import.meta.url),'utf8'))[edge?'edge':width]
 const [x,y]=edge?[288,235]:large?[640,280]:[512,200]
 const verify=process.argv.includes('--check-eyes')
 await page.evaluate(async verify=>{
  const {ProportionalCamera,mouseInputs}=await import('/src/proportional.js')
  const {cameraWords}=await import('/src/numeric.js')
  const m=creator.mouseCamera,v=creator.view
  if(verify){
   const {Navigation}=await import('/src/camera.js')
   const original=Navigation.prototype.track
   window.motion=[]
   Navigation.prototype.track=function(...args){
    const state=original.apply(this,args)
    const pos=this.pos.map((x,i)=>x+this.half[i])
    const yaw=Math.round(state.azimuth*32768/Math.PI)<<16>>16
    const axes=mouseInputs(m.control.mouse)
    motion.push([m.x,m.y,m.buttons,...m.centre,...axes,...pos,yaw])
    return state
   }
  }
  // Suppress only the real-time clock. Every step below goes
  // through the same movement profile and SCL program as the game.
  m.tick=()=>{}
  window.mouseAdvance=n=>{
   if(n){
    if(!m.active||!m.control)throw new Error('No active mouse motion')
    m.rig??=new ProportionalCamera(v)
    for(let i=0;i<n;i+=5){
     m.rig.advance(m.control,0,.04*Math.min(n-i,5))
     if(i+5<n)v.display.projector.advanceDetail(v,v.camera,cameraWords(v.camera))
    }
   }
   v.draw()
   const p=v.display.projector
   return {active:m.active,buttons:m.buttons,armed:m.armed,origin:m.centre,
    axes:m.control?mouseInputs(m.control.mouse):null,eye:p.eye.slice(),angles:p.angles.slice()}
  }
 },verify)
 const move=(dx=0,dy=0)=>page.mouse.move(x+dx,y+dy)
 const down=(button='left')=>page.mouse.down({button})
 const up=(button='left')=>page.mouse.up({button})
 const shot=async (name,n=0)=>{
  const state=await page.evaluate(n=>window.mouseAdvance(n),n)
  await page.waitForTimeout(70)
  await page.screenshot({path:dest+name+'.png'})
  return state
 }
 await move()
 await shot('before')
 await down('middle')
 await move(-1,0)
 assert((await shot('moving')).armed)
 await up('middle')
 assert(!(await shot('released')).active)
 await move()
 const origin=await shot('anchor')
 assert(origin.active)
 if(!edge){
  await move(6,6)
  assert.equal((await shot('near')).axes,null)
 }
 for(const [name,dx,dy,button,ax,count,samples]of plan){
  if(edge&&(name==='turn'||name==='back')){
   await page.keyboard.press(name==='turn'?'F2':'Home',{delay:153})
   await page.waitForFunction(()=>!creator.view.navigator)
   assert((await shot(name==='turn'?'first':'second')).active)
  }
  if(button==='both'){await down('right');await down()}
  else if(button)await down(button)
  await move(dx,dy)
  const base=await page.evaluate(()=>mouseAdvance(0))
  assert.deepEqual(base.axes,ax,name+' movement axes')
  if(process.argv.includes('--measure-analog'))await measure(page,large,name,count,edge)
  else{
   let n=0
   for(const [t,label]of samples){
    if(label==='press-73'){
     await page.mouse.down()
     await page.mouse.up()
     assert.deepEqual((await page.evaluate(()=>mouseAdvance(0))).axes,ax)
    }
    await shot(label,t-n)
    n=t
   }
   await page.evaluate(n=>mouseAdvance(n),count-n)
  }
  if(edge&&name==='cross')continue
  await move()
  if(button==='both'){await up();await up('right')}
  else if(button)await up(button)
  await shot(name)
 }
 if(edge){
  // One movement sample lands on the way to each rocker press.
  // The viewer keeps the same origin across both form changes.
  for(const [play,mx,my,to,steps,dx,n]of [
   [true,255,99,244,159,12,162],[false,265,189,198,267,11,150]
  ]){
   await page.mouse.move(mx,my)
   await page.evaluate(()=>mouseAdvance(1))
   await page.mouse.move(to,54)
   await page.mouse.down()
   // The 85 ms press spans two viewer updates in the old mode.
   // In particular the second press still checks Play collisions.
   await page.evaluate(()=>mouseAdvance(2))
   await page.mouse.up()
   assert.equal(await page.evaluate(()=>!!creator.play),play)
   await page.evaluate(n=>mouseAdvance(n),steps-2)
   await move()
   if(!play)await shot('build')
   await move(dx,0)
   await page.evaluate(n=>mouseAdvance(n),n)
   await move()
  }
  await shot('restored')
  await down('middle')
  await move(2,0)
  await shot('held')
  await up('middle')
  await shot('release')
  await move()
  assert(!(await shot('stop')).active)
  await move(8,0)
  await shot('still')
  if(verify)await compareMotion(page,'flyexit')
  return
 }
 await down('middle')
 await move(1,0)
 await up('middle')
 await move()
 assert(!(await shot('stop')).active)
 await move(-138,62)
 await shot('after')
 await page.keyboard.press('F2',{delay:207})
 await page.waitForFunction(()=>!creator.view.navigator)
 await move()
 await shot('home')
 if(verify)await compareMotion(page,large?'flywide':'flysmall')
}

// The viewer can clear and recompute the axes during a single frame.
// Keep the pointer at the time it produced the final six values. A
// later WM_MOUSEMOVE can recenter it before the next device poll.
// Check the observations after replay, never passing them to the game.
async function compareMotion(page,folder){
 const {analog,eyes}=JSON.parse(await readFile('analysis/windows/frames/'+folder+'/timing.json','utf8'))
 const sensor=new Map(),view=new Map()
 for(const row of analog){
  if(row[0]<=104000)continue
  const old=sensor.get(row[1])
  if(!old||old[5]!==row[5]||old[6]!==row[6]||old[7]!==row[7])sensor.set(row[1],row)
 }
 for(const row of eyes)view.set(row[0],row)
 const actual=await page.evaluate(()=>motion)
 let count=0
 for(const [tick,row]of sensor){
  const axes=row.slice(5,8).flatMap(word=>[word<<16>>16,word>>16])
  if(!axes.some(Boolean))continue
  const eye=view.get(tick)
  assert(eye,'Missing lens at '+tick)
  const values=[...row.slice(2,5),row[8]&65535,row[8]>>>16,...axes,...eye.slice(5,8),eye[10]]
  assert.deepEqual(actual[count++],values,'Mouse camera at viewer clock '+tick)
 }
 assert.equal(actual.length,count)
 console.log('Matched',count,'mouse positions, button states, six movement axes, eye positions and headings')
}

// Optional timing calibration, like the continuous dial in desktop-ball.
// Use a sparse sample of the scene to locate a camera step for each
// moving guest picture. The normal replay uses only the step counts.
// desktop_pixels.py independently checks every byte including the marker.
async function measure(page,large,name,n,edge){
 const [start,end]=edge?{
  outside:[60,64],inside:[66,69],press:[71,75],again:[77,80],
  turn:[92,95],back:[106,110],cross:[113,116],return:[115,119]
 }[name]:{
  turn:[128,139],travel:[146,155],pitch:[167,179],look:[184,193],
  rise:[213,225],slide:[231,240],both:[249,259],diagonal:[278,288]
 }[name]
 const path='analysis/windows/frames/'+(edge?'flyexit':large?'flywide':'flysmall')+'/'
 const shots=await Promise.all(Array.from({length:end-start-1},async(_,i)=>{
  const frame=start+1+i
  return [frame,'data:image/png;base64,'+(await readFile(path+String(frame).padStart(3,'0')+'.png')).toString('base64')]
 }))
 const found=await page.evaluate(async({shots,n})=>{
  const {rgb565}=await import('/src/display.js')
  const mask=rgb565?0xf8fcf8:0xffffff
  const v=creator.view,p=v.display.projector
  const {x,y,width:w,height:h}=v.viewport
  const [cx,cy]=creator.mouseCamera.centre
  const indices=[]
  for(let j=1;j<w*h;j+=23)if(Math.abs(j%w-cx)>6||Math.abs(Math.floor(j/w)-cy)>6)indices.push(j)
  const refs=await Promise.all(shots.map(async ([,src])=>{
   const im=new Image()
   im.src=src
   await im.decode()
   const canvas=document.createElement('canvas')
   canvas.width=w;canvas.height=h
   const ctx=canvas.getContext('2d')
   ctx.drawImage(im,-x,-y)
   const pixels=new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer)
   return Uint32Array.from(indices,j=>pixels[j])
  }))
  const best=refs.map(()=>[1e6,0,0])
  for(let tick=1;tick<=n;tick++){
   mouseAdvance(1)
   const pixels=p.surface.pixels
   for(let i=0;i<refs.length;i++){
    const ref=refs[i]
    let diff=0
    for(let j=0;j<ref.length&&diff<=best[i][0];j++)if((ref[j]^pixels[indices[j]])&mask)diff++
    if(diff<best[i][0])best[i]=[diff,tick,tick]
    if(diff===best[i][0])best[i][2]=tick
   }
  }
  return best.map(([diff,first,last],i)=>[shots[i][0],diff,first,last])
 },{shots,n})
 console.log('MEASURE',name,JSON.stringify(found))
}
