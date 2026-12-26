// Find the Play ticks that produce the same moving decorations as
// a particular recorded Windows frame. Compare the whole console.
import {readFile} from 'node:fs/promises'
import assert from 'node:assert/strict'

// SCL 1026 uses the integer time from the last successful colour
// change. Step the actual game until it reaches the PAL entries seen
// on the PC. Wall time varies with the speed of the comparison guest.
export async function captureFade(page,dest,night,stationary){
 const small=page.viewportSize().width===800
 // Each pair identifies a light level and the frame within that
 // level. At 25 Hz the disc spends two ticks at each intermediate
 // colour. RGB565 can map several adjacent levels to the same image.
 const dusk=small?[[11,1],[49,1],[85,0],[123,0],[160,0],[198,1]]:[[14,1],[60,1],[107,0],[151,0],[192,1]]
 const dawn=small?[[176,0],[139,1],[101,0],[64,1],[26,0]]:[[177,0],[143,1],[108,0],[74,1],[39,0]]
 const samples=stationary?(night?dusk:dawn):[]
 const end=night?200:0
 for(const [level,within]of [...samples,[end,1]]){
  await page.evaluate(async([level,within])=>{
   const {play,view,panel}=creator
   if(!play.paused)throw Error('Expected a paused Play clock')
   let ticks=0
   while(play.daylight.props.level!==level){
    if(++ticks>500)throw Error('Could not reach light level '+level)
    play.step()
   }
   if(within)play.step()
   if(play.daylight.props.level!==level)throw Error('Unexpected palette change')
   view.shadows?.play(play.casters)
   if(panel.page==='follow')play.instruments?.update(play.elapsed)
   view.draw()
   await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)))
  },[level,within])
  if(level!==end)await page.screenshot({path:dest+(night?'dusk-':'dawn-')+level+'.png'})
 }
 await page.evaluate(()=>{creator.play.paused=false})
}

// A few tests freeze the subject at the measured instant of a
// Target pick. Finish just the 936 camera traversal for that shot.
export async function finishFrozenTravel(page){
 await page.evaluate(()=>{
  const {view,play}=creator
  if(!play?.paused||!view.travelStep)throw Error('Expected a paused camera move')
  for(let i=0;i<80&&view.travelStep;i++)view.travelStep(play.elapsed+i*40)
  if(view.navigator)throw Error('Camera did not reach the target')
  view.draw()
 })
}

export async function holdPlay(page,seed=page.viewportSize().width===800?120:64){
 await page.evaluate(async seed=>{
  // SCL 063 draws a new highlight duration on each flash. These
  // repeatable streams put the two lamps in the observed states at
  // the sampled ticks. The original session seeds are unknown.
  const {scriptRandom}=await import('/src/random.js')
  if(seed!=null)scriptRandom.seed(seed)
  const start=creator.switch
  creator.switch=function(...args){
   delete this.switch
   start.apply(this,args)
   this.play.paused=true
  }
 },seed)
}

export async function advancePlay(page,tick){
 await page.evaluate(async tick=>{
  const {view,play}=creator
  if(!play.paused||play.elapsed>tick*play.frameMs)throw Error('Invalid playback interval')
  const p=view.display.projector
  view.draw()
  const [,yaw,,pitch,,roll]=p.angles
  const sky=view.floor.material.uniforms.sky.value.image.data
  while(play.elapsed<tick*play.frameMs){
   play.step()
   view.shadows?.play(play.casters)
   if(play.elapsed!==tick*play.frameMs)p.scene(view,view.camera,0,[pitch,yaw,roll],sky)
  }
  if(creator.panel.page==='follow')play.instruments?.update(play.elapsed)
  view.draw()
  await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)))
 },tick)
}

export async function measureMotion(page,folder,indices,count=380,record=null){
 assert(/^[\w-]+$/.test(folder))
 let timing=null
 if(record?.startFrame!=null&&(folder.startsWith('neighbour')||folder==='legacyroles')){
  // The beacons and radars can revisit identical frames. Keep matches
  // close to the actual capture, even if the camera stays still.
  const load=name=>readFile('analysis/windows/frames/'+folder+'/'+name,'utf8')
  const {frames,reads}=JSON.parse(await load('timing.json'))
  const active=new Set(reads.map(row=>row[0]))
  const times=frames.slice(record.startFrame).filter(row=>active.has(row[1])).slice(0,record.frames.length).map(r=>r[0])
  assert.equal(times.length,record.frames.length)
  const received=new Map()
  for(const [,index,secs]of (await load('windows.log')).matchAll(/^(\d+)\.png .*? ([\d.]+)s$/gm)){
   received.set(Number(index),Math.round(Number(secs)*1000))
  }
  timing={times,delivery:indices.map(i=>received.get(i)??i*1000)}
 }
 const frames=await Promise.all(indices.map(async i=>{
  const path='analysis/windows/frames/'+folder+'/'+String(i).padStart(3,'0')+'.png'
  return 'data:image/png;base64,'+(await readFile(path)).toString('base64')
 }))
 const samples=await page.evaluate(async({frames,count,timing})=>{
  const {view:v,play}=creator
  if(!play.paused||play.elapsed)throw Error('Expected Play at tick zero')
  const {rgb565}=await import('/src/display.js')
  const mask=rgb565?0xf8fcf8:0xffffff
  // SavePic can leave a 474 × 352 projected image within a larger
  // viewport. Only this rectangle is replaced by an engine step.
  // The full screenshot comparison checks the surrounding strips.
  const {x,y}=v.viewport
  const {consoleWidth:w,consoleHeight:h}=v.camera.userData
  const targets=await Promise.all(frames.map(async url=>{
   const img=new Image()
   img.src=url
   await img.decode()
   const canvas=document.createElement('canvas')
   canvas.width=w;canvas.height=h
   const ctx=canvas.getContext('2d')
   ctx.drawImage(img,-x,-y)
   return new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer)
  }))
  const best=targets.map(()=>({pixels:Infinity,ticks:[]}))
  const p=v.display.projector
  v.draw()
  const [,yaw,,pitch,,roll]=p.angles
  const sky=v.floor.material.uniforms.sky.value.image.data
  for(let tick=0;tick<=count;tick++){
   if(tick)play.step()
   v.shadows?.play(play.casters)
   const {pixels}=p.scene(v,v.camera,0,[pitch,yaw,roll],sky)
   for(const [k,target]of targets.entries()){
    if(timing){
     const {times,delivery}=timing
     if(times[tick]>delivery[k]+1500||(times[tick+2]??times.at(-1))<delivery[k]-1500)continue
    }
    let n=0
    for(let i=0;i<target.length;i++)if((pixels[i]^target[i])&mask)n++
    if(n<best[k].pixels){
     best[k]={pixels:n,ticks:[]}
     if(n>0&&n<=12){
      const points=[]
      for(let i=0;i<target.length;i++)if((pixels[i]^target[i])&mask)points.push([x+i%w,y+(i/w|0)])
      best[k].points=points
     }
    }
    if(n===best[k].pixels&&(timing||best[k].ticks.length<10))best[k].ticks.push(tick)
   }
  }
  if(timing)for(const [k,entry]of best.entries()){
   const lag=i=>Math.abs((timing.times[i+1]??timing.times[i])-timing.delivery[k])
   entry.ticks=entry.ticks.sort((a,b)=>lag(a)-lag(b)).slice(0,10)
   if(!entry.ticks.length)throw Error('No recorded tick for sample '+k)
  }
  return best
 },{frames,count,timing})
 console.log('Motion',folder,JSON.stringify(Object.fromEntries(indices.map((i,j)=>[i,samples[j]]))))
}
