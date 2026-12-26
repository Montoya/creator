// SCL 1144 reads vrtime() independently on each hinge. A free turn,
// a hinged plate, a radar sweep and two levers share a four-second
// period. The turntable carries a beam and a second brick on its end.
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'
import {enterSavedWorld,saveWorld} from './desktop-web.mjs'
import {holdPlay} from './desktop-motion.mjs'

async function create(){
 const {world,make}=await import('/src/data.js')
 const items=world('world/world_000')
 const add=(key,pos,changes,r=0)=>{
  const brick=make('action/'+key,pos,r)
  brick.changes={Period:4000,...changes}
  items.push(brick)
  return brick
 }
 add('400_040403_l9260',[59,0,119],{Mode:3})
 const beam=make('bricks/00020603_l245600',[60,1.2,121])
 beam.color=0
 items.push(beam)
 const load=make('bricks/00020203_l300300',[60,2.4,125])
 load.color=1
 items.push(load)
 add('400_010206_l453100',[76,0,120],{Mode:2,Phase:0})
 add('400_010203_l393700',[94,0,120],{Mode:2,AutoRRange:90})
 add('110_radar',[59,0,140],{Mode:2,AutoRRange:180,AutoRMin:-90})
 add('400_050504_rotorwh',[74,0,138],{Mode:3})
 add('400_010206_l453100_bk',[94,0,139],{Mode:2,Phase:.25},1)
 creator.ed.commit(items,[])
}

export async function capturePowered(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'powered-'+width+'/'
 await mkdir(dest,{recursive:true})
 const shot=async name=>{
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(120)
  await page.screenshot({path:dest+name+'.png'})
 }
 if(process.argv.includes('--prepare-powered')){
  assert.equal(width,800)
  await page.evaluate(create)
  await shot('before')
  await saveWorld(page,dest+'scene.zip')
  return
 }
 await enterSavedWorld(page,'analysis/frames/powered-800/scene.zip')
 await shot('opened')
 await holdPlay(page)
 const press=async x=>{
  await page.mouse.click(Math.round(x*width/800),Math.round(55*width/800),{delay:85})
  await page.mouse.move(1,1)
 }
 await press(243)
 await page.waitForFunction(()=>creator.play?.paused)
 const state=await page.evaluate(()=>{
  const {play}=creator
  return [play.elapsed,...play.hinges.joints.map(({c,children})=>[c.props.Mode,c.props.Period,c.props.Phase,c.angle,children.length])]
 })
 console.log('Powered',JSON.stringify(state))
 assert.equal(state.length,7)
 assert.equal(state[1][4],2)
 assert(state.slice(1).every(a=>a[1]===4000))
 if(process.argv.includes('--measure-powered'))return measurePowered(page,width)
 await replayPowered(page,width,shot)
 await press(175)
 await page.waitForFunction(()=>!creator.play)
 await shot('restored')
}

// Estimate Windows times from rotating faces. Use only the pixels that
// changed between two or more guest frames for the search. The final
// regression compares every pixel of each screen independently.
async function measurePowered(page,width){
 const guest=width===800?'powerlow':'powerhigh'
 const frames={}
 for(let i=179;i<=246;i++){
  const name='analysis/windows/frames/'+guest+'/'+i+'.png'
  try{frames[i]='data:image/png;base64,'+(await readFile(name)).toString('base64')}
  catch(e){if(e.code!=='ENOENT')throw e;break}
 }
 assert(Object.keys(frames).length>=3)
 const results=await page.evaluate(async frames=>{
  const {view:v,play}=creator
  const {rgb565}=await import('/src/display.js')
  const mask=rgb565?0xf8fcf8:0xffffff
  const {x,y,width:w,height:h}=v.viewport
  const canvas=document.createElement('canvas')
  canvas.width=w;canvas.height=h
  const ctx=canvas.getContext('2d',{willReadFrequently:true})
  const changes=new Uint8Array(w*h)
  const images=[]
  let first
  for(const [index,url]of Object.entries(frames)){
   const img=new Image()
   img.src=url
   await img.decode()
   ctx.drawImage(img,-x,-y)
   const pixels=new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer)
   first??=pixels
   for(let i=0;i<changes.length;i++)if((pixels[i]^first[i])&mask)changes[i]=1
   images.push({frame:+index,pixels,best:1e9})
  }
  const offsets=[]
  for(let i=0;i<changes.length;i++)if(changes[i])offsets.push(i)
  if(!offsets.length)throw Error('Windows images are static')
  for(const rec of images){
   rec.samples=Uint32Array.from(offsets,i=>rec.pixels[i])
   delete rec.pixels
  }
  const p=v.display.projector
  v.draw()
  const [,yaw,,pitch,,roll]=p.angles
  const sky=v.floor.material.uniforms.sky.value.image.data
  const parts=Array.from({length:6},()=>[])
  for(let j=0;j<offsets.length;j++){
   const column=800*(x+offsets[j]%w)/window.innerWidth
   const line=800*(y+Math.floor(offsets[j]/w))/window.innerWidth
   parts[(line<278?0:3)+(column<500?0:column<561?1:2)].push(j)
  }
  const timeline=[]
  const step=play.frameMs
  play.frameMs=1
  let key,distinct=0
  const sample=new Uint32Array(offsets.length)
  for(let t=0;t<4000;t++){
   if(t)play.step()
   const pos=play.hinges.joints.map(({c})=>c.angle).join(',')
   if(pos===key)continue
   key=pos
   distinct++
   v.shadows.play(play.casters)
   const {pixels}=p.scene(v,v.camera,0,[pitch,yaw,roll],sky)
   for(let i=0;i<offsets.length;i++)sample[i]=pixels[offsets[i]]
   timeline.push([t,sample.slice()])
   for(const rec of images){
    let n=0
    for(let i=0;i<sample.length&&n<=rec.best;i++)if((sample[i]^rec.samples[i])&mask)n++
    if(n<rec.best){rec.best=n;rec.t=t}
   }
  }
  play.frameMs=step
  const ranges=images.map(rec=>parts.map(group=>{
   let low=1e9,first=0,end=0
   for(let i=0;i<timeline.length;i++){
    const [t,sample]=timeline[i]
    const delta=(t-rec.t+6000)%4000-2000
    if(Math.abs(delta)>120)continue
    let n=0
    for(const j of group)if((sample[j]^rec.samples[j])&mask)n++
    const last=delta+(timeline[i+1]?.[0]??4000)-t-1
    if(n<low){first=delta;end=last;low=n}
    else if(n===low){first=Math.min(delta,first);end=Math.max(end,last)}
   }
   return [low,first,end]
  }))
  return {distinct,offsets:offsets.length,frames:images.map((r,i)=>[r.frame,r.t,r.best,ranges[i]])}
 },frames)
 console.log('Phases',JSON.stringify(results))
}

async function replayPowered(page,width,shot){
 const {offsets,samples}=JSON.parse(await readFile(new URL('./desktop-powered.json',import.meta.url)))[width]
 // The first rotation starts at 1144:00516. SS3D reads its clock
 // once for each piece. Replay relative start times on the individual
 // clocks and keep the actual script, collisions and renderer running.
 await page.evaluate(offsets=>{
  creator.play.hinges.joints.forEach(({c},i)=>{
   const action=c.runtime
   action.hinge.host.vrtime=()=>action.time-offsets[i]+(action.clockOffset||0)
  })
 },offsets)
 for(const [index,t,fraction]of samples){
  const angles=await page.evaluate(([t,fraction])=>{
   const {view,play}=creator
   const period=play.frameMs
   while(play.elapsed<t){
    play.frameMs=Math.min(t-play.elapsed,period)
    play.hinges.joints.forEach(({c},i)=>{
     c.runtime.clockOffset=play.elapsed+play.frameMs===t?fraction?.[i]??0:0
    })
    play.step()
   }
   play.frameMs=period
   if(play.elapsed!==t)throw Error('Non-monotone sample time')
   view.shadows.play(play.casters)
   view.draw()
   return play.hinges.joints.map(({c})=>c.angle)
  },[t,fraction])
  console.log(index,t,angles.join(','))
  await shot('phase-'+index)
 }
}
