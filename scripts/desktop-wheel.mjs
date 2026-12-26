// Compare the whole dashboard, including the view through the windscreen.
// Give the disc's yellow car a nonzero top speed below one unit of
// displacement per update. This isolates the cameras and ground shadows
// from random engine start times. The regular driving tests use full speed.
import {mkdir,readFile} from 'node:fs/promises'
import assert from 'node:assert/strict'
import {holdPlay} from './desktop-motion.mjs'
import {enterSavedWorld,saveWorld} from './desktop-web.mjs'

async function parkingTest(){
 const {make,spec,world}=await import('/src/data.js')
 const model=world('world/world_000')
 const car=world('start').filter(b=>/^start#(0|3|7|8|9|10)$/.test(b.key))
 for(const b of car){
  b.pos=[b.pos[0]+6,b.pos[1],b.pos[2]-64]
  if(spec(b.key).controller)b.changes={'MAXIMUM SPEED':.05,'MAXIMUM ACCELERATION':.15,'FOLLOW ROADS':false}
 }
 model.push(...car)
 for(const [x,z,h,c] of [[70,108,4,1],[79,108,5,2],[68,101,3,4],[81,101,2,3],[69,139,2,0],[77,141,5,3]]){
  for(let i=0;i<h;i++)model.push({...make('bricks/00020203_l300300',[x,1.2*i,z]),color:(i+c)%5})
 }
 for(const [x,z] of [[56,95],[91,100],[51,121],[74,157]])model.push(make('bricks/20050519_l347100',[x,0,z]))
 creator.ed.commit(model,[])
}

export async function captureWheel(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'wheel-'+width+'/'
 const file='analysis/frames/wheel-800/scene.zip'
 await mkdir(dest,{recursive:true})
 const shot=async name=>{
  await page.mouse.move(4,76)
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(180)
  await page.screenshot({path:dest+name+'.png'})
 }
 if(process.argv.includes('--prepare-wheel')){
  assert.equal(width,800)
  await page.evaluate(parkingTest)
  await shot('before')
  await saveWorld(page,file)
  return
 }
 await enterSavedWorld(page,file)
 await shot('open')
 await holdPlay(page,64)
 const actions=JSON.parse(await readFile(new URL('desktop-wheel.json',import.meta.url)))
 for(const [label,,x,y,panel,mode=0,manual=false] of actions){
  if(typeof x==='string')await page.keyboard.press(x)
  else await page.mouse.click(Math.round(x*width/800),Math.round(y*width/800),{delay:85})
  await page.waitForFunction(tab=>creator.panel.page===tab,panel)
  const state=await page.evaluate(async label=>{
   const {play:p,view,panel}=creator
   if(!p)return null
   const ticks=label==='night'||label==='sun'?420:label==='run'?350:70
   for(let j=0;j<ticks;j++)p.step()
   view.shadows.play(p.casters)
   if(panel.page==='views'){
    p.monitorTime=-1
    p.refreshMonitors()
   }
   if(panel.page==='follow')p.instruments.update(p.elapsed)
   view.draw()
   const r=p.units[0].runtime
   return [p.subject?p.mode:0,!!p.controlled,p.suite.selectionType,p.daylight.props.level,r.root.pos,r.props.SPEED,r.props['MAXIMUM SPEED'],r.root.rot]
  },label)
  console.log(label,JSON.stringify(state))
  if(label==='build')assert.equal(state,null)
  else{
   assert.deepEqual(state.slice(0,2),[mode,manual],label)
   if(panel==='follow')assert.equal(state[2],2,label)
   assert.deepEqual(state[4],[2005880,0,2010040],'Car left its starting position')
   assert.deepEqual(state[7],[0,0,0],'Unexpected turn')
   assert.equal(state[6],Math.fround(.05))
   const dark=['night','dark-follow','dark-track','views2','free'].includes(label)
   assert.equal(state[3],dark?200:0,label)
  }
  await shot(label)
 }
}
