// Test the clock at the transition from Build to Play. Each row
// uses a different period, with a rotating beam beside the lights.
import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'
import {enterSavedWorld,saveWorld} from './desktop-web.mjs'
import {holdPlay} from './desktop-motion.mjs'

async function arrange(){
 const {world,make,lib}=await import('/src/data.js')
 const lamps=lib.categories.action.filter(k=>k.includes('lamp'))
 const model=world('world/world_000')
 for(const [j,rate]of [500,2000,8000,20000].entries()){
  for(const [i,key]of lamps.entries()){
   const b=make(key,[59+4*i,0,120+6*j])
   b.color=16+(i+j)%5
   b.changes={'FLASHING RATE':rate,FLASHING:true}
   model.push(b)
  }
 }
 const motor=make('action/400_040403_l9260',[94,0,130])
 motor.changes={Mode:3,Period:12000}
 model.push(motor,{...make('bricks/00020603_l245600',[95,1.2,132]),color:1})
 creator.ed.commit(model,[])
}

export async function captureLamps(page){
 const engine=page.context().browser().browserType().name(),width=page.viewportSize().width
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'lamps-'+width+'/'
 const file='analysis/frames/lamps-800/scene.zip'
 await mkdir(dest,{recursive:true})
 const shot=async label=>{
  await page.mouse.move(2,2)
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(96)
  await page.screenshot({path:dest+label+'.png'})
 }
 if(process.argv.includes('--prepare-lamps')){
  assert.equal(width,800)
  await page.evaluate(arrange)
  await shot('before')
  await saveWorld(page,file)
  return
 }
 await enterSavedWorld(page,file)
 await shot('open')
 // The Windows viewer has been open in Build for over 20 seconds.
 // Start at the same side of every timer threshold without sleeping.
 await page.evaluate(()=>creator.viewerStart=performance.now()-30000)
 await holdPlay(page)
 const click=async x=>page.mouse.click(Math.round(x*width/800),Math.round(55*width/800),{delay:85})
 await click(243)
 await page.waitForFunction(()=>creator.play?.paused)
 const initial=await page.evaluate(()=>{
  const {clockBase,schedule}=creator.play
  return schedule.flatMap(({control:c})=>{
   if(c?.action!=='lamp')return []
   const vars=c.runtime.script.locals
   return [[c.runtime.props['FLASHING RATE'],vars[3],vars[7]-clockBase]]
  })
 })
 assert.deepEqual(initial,[500,2000,8000,20000].flatMap(r=>Array(8).fill([r,1,0])))
 // The beam turns once in twelve seconds. Its angle constrains the
 // elapsed time independently of the lights' random flash lengths.
 const samples=width===800?[[91,7],[94,25],[97,44]]:[[91,8],[94,29],[96,41]]
 for(const [n,step]of samples){
  const lampStates=await page.evaluate(step=>{
   const {play,view}=creator
   while(play.elapsed<step*play.frameMs)play.step()
   view.shadows.play(play.casters)
   view.draw()
   return play.schedule.flatMap(({control:c})=>c?.action==='lamp'?[c.runtime.script.locals[3]]:[])
  },step)
  const phases=n===91?[2,1,1,1]:n===94?[0,2,1,1]:[2,2,1,1]
  assert.deepEqual(lampStates,phases.flatMap(i=>Array(8).fill(i)))
  await shot('lamp-'+n)
 }
 await click(175)
 await page.waitForFunction(()=>!creator.play)
 await shot('return')
}
