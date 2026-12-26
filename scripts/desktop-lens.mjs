// Compare proportional controls on the same stationary camera in
// Follow, First person and Track. Register a real pointer capture and
// advance SCL 1024 until the drag reaches the observed limit.
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'
import {comparePose} from './desktop-pose.mjs'
import {enterSavedWorld} from './desktop-web.mjs'

export async function captureLens(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const large=width===1024
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'lens-'+width+'/'
 await mkdir(dest,{recursive:true})
 const scales=(x,y)=>[x,y].map(v=>Math.round(v*width/800))
 const shot=async name=>{
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(180)
  await page.screenshot({path:dest+name+'.png'})
  if(process.argv.includes('--inspect-lens')){
   const i={'rise-held':200,track:265,'drop-held':278,follow:330,leave:340}[name]
   if(!i)return
   const ref=large?'lensdelay/'+(i<278?i:i+24):'lenswait/'+(i+24)
   try{await comparePose(page,ref)}
   catch(e){if(e.code!=='ENOENT')throw e}
  }
 }
 const press=async(x,y)=>{
  await page.mouse.move(...scales(x,y),{steps:4})
  await page.mouse.click(...scales(x,y),{delay:85})
  await page.mouse.move(1,1,{steps:4})
 }
 await enterSavedWorld(page,'analysis/frames/camera-800/scene.zip')
 await press(245,57)
 await page.waitForFunction(()=>!!creator.play)
 await press(151,233)
 await page.waitForFunction(()=>creator.play.monitors?.length===2)
 await press(533,145)
 await page.waitForFunction(()=>creator.play.subject?.type==='Camera'&&creator.play.rig?.target)
 await page.waitForTimeout(520)
 await page.evaluate(()=>{creator.play.paused=true})
 await shot('attach')
 const advance=async n=>page.evaluate(n=>{
  const {play,view}=creator
  const {rig}=play
  const state=()=>[...rig.pos,...rig.offs,...rig.rot,...rig.yaw]
  let last,still=0
  for(let i=0;i<n;i++){
   play.step()
   const current=state()
   if(last&&last.every((v,i)=>v===current[i]))still++
   else{
    // A tree can enter one distance band and return to an overlapping
    // band in the same drag. SS3D carries that choice to the next view.
    still=0
    view.draw()
   }
   last=current
  }
  view.shadows.play(play.casters)
  play.instruments?.update(play.elapsed)
  view.draw()
  return [play.mode,rig.type,still,play.navigation,...last]
 },n)
 const controls=JSON.parse(await readFile(new URL('desktop-lens.json',import.meta.url)))
 for(const [name,,op,x,y]of controls){
  if(op==='click'){
   await press(x,y)
   if(name==='leave')assert(!await page.evaluate(()=>creator.play))
   else{
    const state=await advance(50)
    console.log(name,JSON.stringify(state))
    assert.equal(state[0],name==='first'?2:name==='follow'?1:3)
   }
   await shot(name)
   continue
  }
  const tilt=op==='tilt'
  const button=tilt?'left':op
  const [u,v]=tilt?(large?[755,574]:[589,448]):(large?[679,576]:[530,450])
  await page.mouse.move(u,v,{steps:4})
  await page.mouse.down({button})
  await page.waitForFunction(()=>!!creator.play.navigation,null,{timeout:2000})
  await shot(name+'-grab')
  await page.mouse.move(u+x,v+y)
  const state=await advance(210)
  console.log(name,JSON.stringify(state))
  assert.equal(state[3].right,button==='right')
  await shot(name+'-held')
  await page.mouse.up({button})
  await page.mouse.move(1,1,{steps:4})
  assert(!await page.evaluate(()=>creator.play.navigation))
  console.log(name+'-free',JSON.stringify(await advance(60)))
  await shot(name+'-free')
 }
}
