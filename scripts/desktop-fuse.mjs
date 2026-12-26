// Ten-second clock, a separate random fuse and direct firing on
// three different colours. The timer images change in one-second
// increments. The last countdown value is followed by an explosion.
import {mkdir,readFile} from 'node:fs/promises'
import assert from 'node:assert/strict'
import {enterSavedWorld} from './desktop-web.mjs'
import {holdPlay} from './desktop-motion.mjs'

export async function captureFuses(page){
 const width=page.viewportSize().width,small=width===800
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'fuse-'+width+'/'
 await mkdir(dest,{recursive:true})
 const shot=async name=>{
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete&&!i.anim))
  await page.waitForTimeout(135)
  await page.screenshot({path:dest+name+'.png'})
 }
 const press=(x,y)=>page.mouse.click(Math.round(x*width/800),Math.round(y*width/800),{delay:85})
 const advance=async frames=>page.evaluate(frames=>{
  const {play,view}=creator
  for(let i=0;i<frames;i++)play.step()
  view.shadows.play(play.casters)
  view.draw()
  const {counters,rows,fragments}=play.explosives
  return [rows[3].clock,rows.filter(r=>r.hidden).map(r=>r.col),counters,fragments.active.length]
 },frames)
 await enterSavedWorld(page,'analysis/frames/charges/scene.zip')
 await shot('opened')
 await holdPlay(page,small?208:24)
 await press(244,55)
 await page.waitForFunction(()=>creator.play?.paused)
 await advance(10)
 await shot('running')
 await press(398,534)
 await page.waitForFunction(()=>creator.panel.page==='detonators')
 await shot('panel')
 await press(171,280)
 for(let sec=0;sec<10;sec++){
  const [clock,hidden]=await advance(sec===0?0:25)
  assert.deepEqual(hidden,[])
  assert.equal(clock,Math.max(0,sec-1))
  await shot('clock-'+clock)
 }
 const pending=await advance(24)
 assert(!pending[1].length)
 console.log('Time out',await advance(1))
 if(process.argv.includes('--measure-fuse'))return measureFuse(page,width)
 const schedule=JSON.parse(await readFile(new URL('./desktop-fuse.json',import.meta.url)))[width]
 if(process.argv.includes('--measure-impacts'))return measureImpacts(page,width,schedule)
 // Interpolate the recorded frame clock between screen and impact
 // times. Only a screen row consumes a Windows picture number.
 let previous=[0,0],frame=216
 for(const boundary of schedule){
  const impacts=await page.evaluate(([[n,t],[count,time]])=>{
   const {view,play}=creator
   const pool=play.explosives.fragments
   const period=play.frameMs,base=play.elapsed-t,events=[]
   const order=window.shards??=pool.active.slice()
   for(let i=n+1;i<=count;i++){
    const now=t+Math.round((i-n)*(time-t)/(count-n))
    play.frameMs=base+now-play.elapsed
    play.step()
    for(const [id,f]of order.entries())if(f.start===play.elapsed)events.push([id,i,now])
   }
   play.frameMs=period
   view.shadows.play(play.casters)
   view.draw()
   return events
  },[previous,boundary])
  console.log('Impacts',frame,JSON.stringify(impacts))
  previous=boundary
  if(boundary[2]!=='impact')await shot('flight-'+frame++)
 }
 let status=await advance(440)
 console.log('Green',status)
 assert.deepEqual(status[1],[3])
 await shot('green')
 await press(232,220)
 status=await advance(1)
 console.log('Random',status)
 await shot('random')
 status=await advance(640)
 assert.deepEqual(status[1],[1,3])
 await shot('red')
 await press(110,250)
 status=await advance(430)
 assert.deepEqual(status[1],[1,2,3])
 await shot('blue')
 await press(71,458)
 await page.waitForFunction(()=>creator.panel.page==='main')
 await shot('closed')
 await press(205,58)
 await page.waitForFunction(()=>!creator.play)
 assert.equal(await page.evaluate(()=>creator.ed.editable.length),13)
 await shot('build')
}

// Measure the interval between the green charge firing and the
// earliest recorded airborne frame. Linear motion reads milliseconds,
// but the parent spins once for each full viewer update.
async function measureFuse(page,width){
 const images=await Promise.all([216,217,218,230].map(async n=>
  'data:image/png;base64,'+(await readFile('analysis/windows/frames/fuse'+width+'/'+n+'.png')).toString('base64')))
 const result=await page.evaluate(async images=>{
  const {view:v,play}=creator
  const {rgb565}=await import('/src/display.js')
  const {advance}=await import('/src/debris.js')
  const {x,y,width:w,height:h}=v.viewport
  const mask=rgb565?0xf8fcf8:0xffffff
  const canvas=document.createElement('canvas')
  canvas.width=w;canvas.height=h
  const ctx=canvas.getContext('2d',{willReadFrequently:true})
  const frames=[]
  for(const src of images){
   const img=new Image()
   img.src=src
   await img.decode()
   ctx.drawImage(img,-x,-y)
   frames.push(new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer))
  }
  const idle=frames.pop()
  const p=v.display.projector
  v.draw()
  const [,yaw,,pitch,,roll]=p.angles
  const sky=v.floor.material.uniforms.sky.value.image.data
  const active=play.explosives.fragments.active
  const trace=active.map(f=>[f.pos,f.velocity,f.spin,f.start])
  function test(target,n0,n1,t0,t1){
   let best=1e8,examples=[]
   const samples=[]
   for(let i=0;i<idle.length;i++)if((target[i]^idle[i])&mask)samples.push(i)
   for(let t=t0;t<t1;t++){
    for(const f of active){
     const probe={...f,velocity:f.velocity.slice(),spin:f.spin.slice()}
     if(!advance(probe,f.start+t,()=>0))throw Error('Impact before sample')
    }
    for(let n=n0;n<=n1;n++){
     for(const f of active){
      f.frame.parent.rot=f.spin.map(rate=>(rate*n)<<16>>16)
      f.draw()
     }
     const {pixels}=p.scene(v,v.camera,0,[pitch,yaw,roll],sky)
     let diff=0
     for(const i of samples)if((pixels[i]^target[i])&mask)diff++
     if(diff<best){examples=[];best=diff}
     if(diff===best&&examples.length<5)examples.push([t,n])
    }
   }
   return [best,samples.length,examples]
  }
  return {trace,first:test(frames[0],1,12,100,300),
   second:test(frames[1],17,35,1040,1330),third:test(frames[2],38,61,2050,2330)}
 },images)
 console.log('Flight',JSON.stringify(result))
}

// Each bounce starts a new parabola on an integer frame. Sample
// alternative frame clocks from the same launch and compare the
// complete view. The recorded replay above always uses play.step().
async function measureImpacts(page,width,schedule){
 const indices=[216,217,218,219,220,221,222]
 const images=await Promise.all(indices.map(async n=>
  'data:image/png;base64,'+(await readFile('analysis/windows/frames/fuse'+width+'/'+n+'.png')).toString('base64')))
 const results=await page.evaluate(async({images,schedule})=>{
  const {view:v,play}=creator
  const {rgb565}=await import('/src/display.js')
  const {advance}=await import('/src/debris.js')
  const {x,y,width:w,height:h}=v.viewport
  const mask=rgb565?0xf8fcf8:0xffffff
  const canvas=document.createElement('canvas')
  canvas.width=w;canvas.height=h
  const ctx=canvas.getContext('2d',{willReadFrequently:true})
  const frames=[]
  for(const src of images){
   const img=new Image()
   img.src=src
   await img.decode()
   ctx.drawImage(img,-x,-y)
   frames.push(new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer))
  }
  const p=v.display.projector
  v.draw()
  const [,yaw,,pitch,,roll]=p.angles
  const sky=v.floor.material.uniforms.sky.value.image.data
  const active=play.explosives.fragments.active
  const visits=[]
  function compare(target,knots){
   const times=[]
   let n=0,t=0
   for(const [count,end]of knots){
    for(let i=n+1;i<=count;i++)times.push(t+Math.round((i-n)*(end-t)/(count-n)))
    n=count;t=end
   }
   const hits=[]
   for(const [id,f] of active.entries()){
    const r=f.frame.parent.rot
    r.fill(0)
    const state={start:0,pos:f.pos,velocity:f.velocity.slice(),current:f.current,spin:f.spin.slice()}
    let visible=true
    for(let i=0;i<times.length;i++){
     for(let j=0;j<3;j++)r[j]=(r[j]+state.spin[j])<<16>>16
     if(!advance(state,times[i],()=>0)){visible=false;break}
     if(state.start===times[i])hits.push([id,i+1,times[i]])
    }
    f.mesh.visible=visible
    f.draw()
   }
   const {pixels}=p.scene(v,v.camera,0,[pitch,yaw,roll],sky)
   let diff=0,left=w,right=0
   const regions=[0,0,0]
   for(let i=0;i<target.length;i++)if((pixels[i]^target[i])&mask){
    diff++
    const col=(x+i%w)*800/window.innerWidth
    regions[col<450?0:col<545?1:2]++
    left=Math.min(left,i%w);right=Math.max(right,i%w)
   }
   return {diff,bounds:diff?[x+left,x+right]:[],hits,regions}
  }
  const knots=[]
  for(const row of schedule){
   if(row[2]==='impact'){knots.push(row);continue}
   const i=visits.length
   const [n,t]=row
   const base=compare(frames[i],[...knots,row])
   const fits=[],local=[[],[],[]]
   function sample(clock,...args){
    const {diff,bounds,regions}=compare(frames[i],clock)
    fits.push([diff,...args,...bounds])
    regions.forEach((v,k)=>local[k].push([v,...args]))
   }
   if(base.diff){
    for(let count=n-3;count<=n+2;count++){
     for(let ms=t-90;ms<=t+42;ms++){
      sample([...knots,[count,ms]],count,ms)
     }
    }
    fits.sort((a,b)=>a[0]-b[0])
    const [,,anchor]=fits[0]
    const [lastN]=knots.at(-1)||[0,0]
    for(const [id,step,time]of base.hits){
     if(step<=lastN||step>=n||(i>2&&![0,2,5].includes(id)))continue
     for(let z=-8;z<=8;z++)for(let ms=anchor-1;ms<=anchor+1;ms++){
      const count=fits[0][1]
      if(step>=count)continue
      sample([...knots,[step,time+z],[count,ms]],count,ms,[id,step,time+z])
     }
    }
    fits.sort((a,b)=>a[0]-b[0])
   }
   visits.push([216+i,base,fits.slice(0,5),local.map(samples=>samples.sort((a,b)=>a[0]-b[0]).slice(0,5))])
   knots.push(row)
  }
  return visits
 },{images,schedule})
 console.log('Bounces',JSON.stringify(results))
}
