import assert from 'node:assert/strict'
import {liveMouseCamera} from './desktop-analog.mjs'

export async function trackpadTest(page){
 const button=name=>page.getByRole('button',{name,exact:true})
 const toggle=async name=>{
  await page.keyboard.press('?')
  await button('Trackpad shortcuts').click()
  await button(name).click()
 }
 const enabled=()=>page.evaluate(()=>creator.trackpad.enabled)
 const reload=async()=>{
  await page.reload({waitUntil:'networkidle'})
  await page.waitForFunction(()=>window.creator)
  await page.evaluate(()=>creator.stopHelp())
 }
 assert.equal(await enabled(),false)
 await toggle('Cancel')
 assert.equal(await enabled(),false)
 await toggle('Enable shortcuts')
 await reload()
 assert.equal(await enabled(),true)
 await liveMouseCamera(page,true)
 const lift=async (option,right=false)=>{
  const [x,y]=await page.evaluate(async()=>{
   const {make,world}=await import('/src/data.js')
   const {view,ed}=creator
   ed.mode='single'
   ed.commit([...world('world/world_000'),make('bricks/00020403_l300100',[72,0,120],3)],[])
   view.restore({focus:[75,2,121],azimuth:0,pitch:.42,range:14.5})
   view.draw()
   return Object.values(view.project([74,1.2,121]))
  })
  const button=right?'right':'left'
  await page.mouse.move(x,y)
  if(option)await page.keyboard.down('Alt')
  await page.mouse.down({button})
  if(option)await page.keyboard.up('Alt')
  await page.mouse.move(x,y-10)
  const vertical=await page.evaluate(()=>!!creator.ed.drag?.vertical)
  await page.mouse.move(x,y-50,{steps:5})
  await page.waitForTimeout(200)
  await page.mouse.up({button})
  await page.waitForFunction(()=>!creator.ed.drag)
  const pos=await page.evaluate(()=>creator.ed.editable[0].pos)
  return {pos,vertical}
 }
 const physical=await lift(false,true)
 assert(physical.vertical&&physical.pos[1]>0,JSON.stringify(physical))
 assert.deepEqual(await lift(true),physical)
 const reverse=async option=>{
  await page.evaluate(()=>creator.view.restore({focus:[75,2,121],azimuth:0,pitch:.42,range:14.5}))
  await button('Examine').click(option?{modifiers:['Alt']}:{button:'right'})
  await page.waitForFunction(()=>!creator.view.navigator)
  return page.evaluate(()=>creator.view.azimuth)
 }
 const angle=await reverse(false)
 assert(angle!==0)
 assert.equal(await reverse(true),angle)
 await page.evaluate(()=>creator.view.restore({focus:[82,3,121],azimuth:0,pitch:.3,range:25}))
 const r=await button('Navigation ball').boundingBox()
 const move=(dx,dy)=>page.mouse.move(r.x+r.width/2+dx,r.y+r.height/2+dy)
 const eye=await page.evaluate(()=>creator.view.camera.position.toArray())
 await move(6,3)
 await page.keyboard.down('Alt')
 await page.mouse.down()
 await page.keyboard.up('Alt')
 await move(33,-22)
 await page.waitForFunction(x=>creator.view.camera.position.x>x+2,eye[0],{timeout:4000})
 await page.mouse.up()
 const after=await page.evaluate(()=>creator.view.camera.position.toArray())
 assert(after[1]>eye[1]&&Math.abs(after[2]-eye[2])<.01)
 await toggle('Disable shortcuts')
 await reload()
 assert.equal(await enabled(),false)
 assert.equal((await lift(true)).vertical,false)
 console.log('Trackpad switching, saved preference, real and simulated lifts, Examine direction and navigation ball passed')
}
