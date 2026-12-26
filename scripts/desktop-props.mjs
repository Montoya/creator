import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'
import {enterSavedWorld,saveWorld} from './desktop-web.mjs'

const objects=[
 ['010_mug',75,142],['010_pizza',77,142],
 ['030_klaxxon',70,144],['040_ladder',55,126],
 ['500_010203_rectlamp',73,141],['500_010203_wedgelamp',76,146]
]
export async function captureProps(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 // Keep exploratory sound runs at other colour depths separate from
 // the 800/32 and 1024/16 images used for Windows comparisons.
 const depth=[8,15,16].find(n=>process.argv.includes('--depth'+n))||32
 const variant=depth===(width===800?32:16)?'':'-'+depth
 const folder='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'props-'+width+variant+'/'
 await mkdir(folder,{recursive:true})
 async function shot(name){
  await page.mouse.move(1,1)
  await page.waitForFunction(()=>[...document.images].every(img=>img.complete))
  await page.waitForTimeout(380)
  await page.screenshot({path:folder+name+'.png'})
 }
 const scale=width/800
 const press=(x,y)=>page.mouse.click(Math.round(x*scale),Math.round(y*scale),{delay:85})
 if(process.argv.includes('--prepare-props')){
  assert.equal(width,800)
  await page.evaluate(async items=>{
   const {make,world}=await import('/src/data.js')
   const parts=items.map(([key,x,z])=>make('action/'+key,[x,0,z]))
   creator.ed.commit([...world('world/world_000'),...parts],[])
  },objects)
  await shot('before')
  await saveWorld(page,folder+'scene.zip')
  return
 }
 await enterSavedWorld(page,'analysis/frames/props-800/scene.zip')
 await shot('opened')
 const step=async(count,period=40)=>page.evaluate(([count,period])=>{
  const {play:p,view:v}=creator
  const prior=p.frameMs
  p.frameMs=period
  for(let i=0;i<count;i++)p.step()
  p.frameMs=prior
  v.shadows.play(p.casters)
  v.draw()
  const states={}
  for(const pose of p.poses.values())for(const {runtime:r} of pose.controls){
   if(r.key==='mug')states.mug=[r.script.locals[2],r.heights[0],r.distance()]
   if(r.key==='ladder')states.ladder=[r.script.locals[0],r.script.locals[13]]
   if(r.key==='pizza')states.pizza=r.script.locals[2]
   if(r.key==='lamp'){
    if(r.props.FLASHING)states.flash=[r.props.ON,r.flashColour]
    else states.solid=[r.props.ON,r.flashColour]
   }
  }
  return states
 },[count,period])
 const action=async(point,ticks=2)=>{
  const [x,y]=point
  await page.mouse.move(x,y,{steps:4})
  await page.mouse.down()
  const state=await step(ticks)
  await page.mouse.up()
  return state
 }
 const [mug,ladder,close,horn,light,flash,pizza]=width===800?
  [[521,258],[451,266],[521,209],[425,184],[460,222],[554,176],[590,219]]:
  [[669,329],[578,340],[668,267],[545,235],[590,284],[711,224],[757,280]]
 const check=async(name,ticks=55)=>{
  const state=await step(ticks)
  const consumed=name==='eaten'?9:name.startsWith('slice')?Number(name.slice(5)||1)-1:0
  const distant=['running','far','long','short'].includes(name)
  assert.deepEqual(state.ladder,name==='long'?[2,1000]:[0,0],name+' ladder')
  assert.equal(state.pizza,consumed,name+' pizza')
  assert.deepEqual(state.mug.slice(0,2),name==='empty'?[2,18]:[0,96],name+' contents')
  assert.equal(state.mug[2]>=2000,distant,name+' camera distance')
  const off=consumed>0||name==='slice'||name==='wedge'||name==='again'
  assert.deepEqual(state.solid,off||name==='lamp'?[0,0]:[1,15],name+' steady light')
  assert.equal(state.flash[0],+!off,name+' blinking light')
  const phase=light=>name+(state.flash[0]&&!light?'-blink':'')
  await shot(phase(state.flash[1]))
  if(state.flash[0]){
   for(let n=0;n<30;n++){
    const next=(await step(1)).flash[1]
    if(next!==state.flash[1]){
     await shot(phase(next))
     return state
    }
   }
   throw Error(name+' failed to blink')
  }
  return state
 }
 const {holdPlay,finishFrozenTravel}=await import('./desktop-motion.mjs')
 await holdPlay(page,64)
 await press(243,55)
 await page.waitForFunction(()=>!!creator.play)
 await page.evaluate(()=>{
  // Tap the interpreter calls while leaving the sound driver live.
  const p=creator.play
  p.cues=[];p.levels=[]
  for(const pose of p.poses.values())for(const c of pose.controls){
   const h=c.runtime.script.host,emit=h.sound
   h.sound=(id,...args)=>{
    p.cues.push(id)
    const handle=emit(id,...args)
    const voice=c.runtime.sounds.get(handle)
    if(voice){
     // DirectSound expresses attenuation in hundredths of a dB.
     const db=node=>Math.round(2000*Math.log10(node.gain.value*voice.owner.output.gain.value))
     p.levels.push([voice.file,voice.pitch,db(voice.left),db(voice.right)])
    }
    return handle
   }
  }
 })
 await check('running')
 await action(mug)
 await check('far')
 assert.deepEqual(await page.evaluate(()=>creator.play.cues),[])
 // Windows samples each movement twice. The extension is measured
 // directly from the rendered ladder. Each 40 ms step adds 18 units.
 // Use a single adjusted interval for the remainder. As in the tower
 // test, the pauses choose the observed phase of the unrelated lamp.
 const wide=width===1024
 const travel=async(name,from,to)=>{
  const d=Math.abs(to-from)
  const n=Math.floor(d/18)-1
  await step(n)
  const state=await step(1,Math.ceil((d-n*18)*2160/1000))
  assert.equal(state.ladder[1],to)
  await shot(name)
 }
 await step(wide?17:3)
 await action(ladder)
 if(process.argv.includes('--measure-props'))return measure(page,width,'ladder')
 await step(1)
 await travel('extend',0,wide?169:144)
 await travel('extending',wide?169:144,wide?835:793)
 await check('long',76)
 if(!wide)await step(1)
 await action(ladder)
 await step(1)
 await travel('retract',1000,946)
 await travel('retracting',946,wide?390:404)
 await check('short',76)
 // The CD uses a strict 500 ms cut-off for a ladder click.
 await action(ladder,14)
 assert.deepEqual((await step(60)).ladder,[0,0])
 await press(658,446)
 await page.mouse.click(...mug,{delay:85})
 await finishFrozenTravel(page)
 await page.waitForTimeout(560)
 await page.waitForFunction(()=>!creator.view.navigator)
 await check('near')
 const free=await page.evaluate(()=>creator.view.snapshot())
 assert.deepEqual((await action(close,14)).mug.slice(0,2),[0,96])
 if(process.argv.includes('--measure-mug'))return measure(page,width,'mug')
 // The first update after release starts the clock. Three more ticks
 // lower the surface by floor(78 * 120 / 1000) viewer units.
 assert.deepEqual((await step(4)).mug.slice(0,2),[1,87])
 await shot('sip')
 await check('empty')
 await action(close)
 await check('filled')
 await action(horn)
 await check('horn')
 await action(light)
 await check('lamp')
 await action(flash)
 await check('wedge')
 await action(pizza)
 await check('slice',1)
 for(let i=2;i<=9;i++)await check('slice'+i,8)
 await check('eaten')
 assert.deepEqual(await page.evaluate(()=>creator.play.cues),[53,53,77,81,59,...Array(9).fill(82)])
 const levels=JSON.parse(await readFile('scripts/desktop-levels.json','utf8'))
 const expected=levels.flatMap(({clip,repeat,left,right})=>Array(repeat).fill([clip+'.wav',64,left,right]))
 assert.deepEqual(await page.evaluate(()=>creator.play.levels),expected,'stereo levels from the Windows recording')
 await press(175,55)
 await page.waitForFunction(()=>!creator.play)
 assert.deepEqual(await page.evaluate(()=>creator.view.snapshot()),free)
 await shot('build')
 await holdPlay(page,64)
 await press(243,55)
 await page.waitForFunction(()=>!!creator.play)
 await check('again')
}

// Optional calibration for a new Windows capture. Sweep the full
// range in units of 1/80 of a stud. The replay uses normal intervals
// and the complete screen, including the separate blinking lamp.
async function measure(page,width,kind){
 const folder=width===800?'propsmall':'propwide'
 const ids=kind==='ladder'?[147,148,168,169]:[214]
 const images=await Promise.all(ids.map(async n=>{
  const f=await readFile('analysis/windows/frames/'+folder+'/'+n+'.png')
  return 'data:image/png;base64,'+f.toString('base64')
 }))
 const result=await page.evaluate(async({images,kind})=>{
  const {view:v,play:p}=creator
  const {x,y,width:w,height:h}=v.viewport
  const scale=innerWidth/800
  const mask=innerWidth===800?0xffffff:0xf8fcf8
  const area=kind==='ladder'?[423,227,473,309]:[496,181,545,245]
  const [x1,y1,x2,y2]=area.map(c=>Math.round(c*scale))
  const targets=await Promise.all(images.map(async url=>{
   const pic=new Image()
   pic.src=url
   await pic.decode()
   const cv=document.createElement('canvas')
   cv.width=w;cv.height=h
   const ctx=cv.getContext('2d')
   ctx.drawImage(pic,-x,-y)
   return new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer)
  }))
  const best=targets.map(()=>({wrong:Infinity,dist:[]}))
  const projector=v.display.projector
  const [,yaw,,pitch,,roll]=projector.angles
  const sky=v.floor.material.uniforms.sky.value.image.data
  const runtime=[...p.poses.values()].flatMap(pose=>pose.controls).find(c=>c.runtime.key===kind).runtime
  // 4 * 1000 / 2160 truncates to exactly one distance unit per step.
  p.frameMs=kind==='ladder'?4:10
  for(let i=0;i<=(kind==='ladder'?1000:100);i++){
   p.step()
   const distance=kind==='ladder'?runtime.script.locals[13]:runtime.heights[0]
   if(kind==='ladder'&&distance!==i)throw Error('Unexpected ladder position '+distance)
   v.shadows.play(p.casters)
   const {pixels}=projector.scene(v,v.camera,0,[pitch,yaw,roll],sky)
   for(let k=0;k<targets.length;k++){
    let wrong=0
    const goal=targets[k]
    for(let u=y1-y;u<y2-y;u++)for(let j=u*w+x1-x,end=u*w+x2-x;j<end;j++){
     if((goal[j]^pixels[j])&mask)wrong++
    }
    if(wrong<best[k].wrong)best[k]={wrong,dist:[]}
    if(wrong===best[k].wrong)best[k].dist.push(distance)
   }
  }
  return best
 },{images,kind})
 console.log(folder,JSON.stringify(Object.fromEntries(ids.map((n,i)=>[n,result[i]]))))
}
