// Repeat several trips through the Play rocker on the same car. Compare
// the actual picked part independently of the ignition clock and motion.
import {readFile,mkdir} from 'node:fs/promises'
import assert from 'node:assert/strict'
import {enterSavedWorld} from './desktop-web.mjs'
import {holdPlay} from './desktop-motion.mjs'
import {switchRocker} from './rocker-check.mjs'
import {recordPicks,checkPicks} from './desktop-picks.mjs'

export async function ignition(page){
 const option=process.argv.find(v=>v.startsWith('--desktop-ignition='))
 const name=option.split('=')[1]
 assert(/^ignition[1-9]$/.test(name))
 const measure=process.argv.includes('--measure-ignition')
 const observed=measure||process.argv.includes('--check-picks')
 const engine=page.context().browser().browserType().name()
 const base='analysis/windows/frames/'+name+'/'
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+name+'/'
 const path=measure?'analysis/'+name+'-test.json':new URL('./desktop-times/'+name+'.json',import.meta.url)
 const rows=JSON.parse(await readFile(path))
 const logs=observed&&JSON.parse(await readFile(base+'timing.json'))
 await mkdir(dest,{recursive:true})
 await enterSavedWorld(page,'analysis/frames/street-800/scene.zip')
 let steps=0,readings=0
 for(const [n,rec]of rows.entries()){
  await holdPlay(page,null)
  await page.evaluate(async r=>{
   const {recordedClock}=await import('/scripts/desktop-clock-input.mjs')
   window.carClock=recordedClock(r,creator.audio.bank)
  },rec)
  await switchRocker(page)
  await page.waitForFunction(()=>creator.play?.paused)
  await page.evaluate(()=>{
   carClock.bind(creator.play)
   window.carTick=0
  })
  if(observed&&rec.press)await recordPicks(page)
  const photos=[]
  if(measure){
   for(const [image,tick]of rec.pictures){
    const bytes=await readFile(base+image+'.png')
    photos.push({image,tick,url:'data:image/png;base64,'+bytes.toString('base64')})
   }
   await page.evaluate(async samples=>{
    const {x,y,width,height}=creator.view.viewport
    const work=document.createElement('canvas')
    work.width=width;work.height=height
    const ctx=work.getContext('2d',{willReadFrequently:true})
    window.carSamples=[]
    for(const {image,tick,url}of samples){
     const pic=new Image()
     pic.src=url
     await pic.decode()
     ctx.drawImage(pic,-x,-y)
     carSamples.push({image,tick,target:new Uint32Array(ctx.getImageData(0,0,width,height).data.buffer),
      error:Infinity,best:-1})
    }
   },photos)
  }
  const advance=t=>page.evaluate(async({t,measure})=>{
   const {view,play}=creator
   const {rgb565}=await import('/src/display.js')
   const mask=rgb565?0xf8fcf8:0xffffff
   const p=view.display.projector
   if(t<carTick)throw Error('Out of order '+carTick+' -> '+t)
   view.draw()
   const [,yaw,,pitch,,roll]=p.angles
   const sky=view.floor.material.uniforms.sky.value.image.data
   while(carTick<t){
    play.step()
    carTick++
    if(!measure)continue
    const samples=carSamples.filter(s=>Math.abs(carTick-s.tick)<=12)
    if(!samples.length)continue
    view.shadows.play(play.casters)
    const {pixels}=p.scene(view,view.camera,0,[pitch,yaw,roll],sky)
    for(const s of samples){
     let error=0
     for(let i=0;i<s.target.length;i++)if((s.target[i]^pixels[i])&mask)error++
     if(error<s.error||error===s.error&&Math.abs(carTick-s.tick)<Math.abs(s.best-s.tick)){
      s.error=error
      s.best=carTick
     }
    }
   }
   view.shadows.play(play.casters)
   view.draw()
   await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)))
  },{t,measure})
  const events=[]
  if(rec.press){
   const [first,end,x,y]=rec.press
   events.push([first-1,async()=>{await page.mouse.move(x,y);await page.mouse.down()}])
   events.push([end-1,async()=>{await page.mouse.up();await page.mouse.move(4,76)}])
  }
  if(!measure)for(const [image,t] of rec.pictures)events.push([t,()=>page.screenshot({path:dest+image+'.png'})])
  events.push([rec.frames.length-1,()=>{}])
  for(const [t,act]of events.sort(([a],[b])=>a-b)){
   await advance(t)
   await act()
  }
  const stats=await page.evaluate(()=>carClock.finish())
  steps+=stats.steps;readings+=stats.readings
  console.log(name,n,JSON.stringify(stats))
  if(measure)console.log('Ignition',n,JSON.stringify(await page.evaluate(()=>carSamples.map(({image,best,error})=>[image,best,error]))))
  assert.deepEqual(stats.errors,[])
  if(observed&&rec.press)await checkPicks(page,logs.picks,[rec.interval],true)
  await switchRocker(page)
  await page.waitForFunction(()=>!creator.play)
 }
 console.log(name,rows.length,'starts',steps,'ticks',readings,'clock readings')
}
