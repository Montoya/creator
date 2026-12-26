import {readFile} from 'node:fs/promises'
import assert from 'node:assert/strict'
import {event} from './scan-codes.mjs'
import {dispatchOrder} from './drive-input.mjs'

export async function gamepadCheck(page){
 const routes=JSON.parse(await readFile('analysis/cad/gamepad-play.json'))
 const totals=[0,0]
 let steps=0,changes=0
 await page.mouse.click(5,5)
 for(const [key,driver,order,frames]of routes){
  const actualOrder=await page.evaluate(async([key,driver])=>{
   const {scene,observeDriver}=await import('/scripts/drive-input.mjs')
   const items=scene(key)
   creator.stopHelp()
   creator.ed.commit(items,[])
   // Each guest trace starts with a fresh set of SCL locals.
   creator.joystickReadings=[0,0,0]
   creator.switch()
   const p=creator.play
   p.paused=true
   const route=window.route=observeDriver(p,driver,items)
   Object.defineProperty(navigator,'getGamepads',{configurable:true,value:()=>[null,route.pad]})
   return route.order
  },[key,driver])
  assert.deepEqual(actualOrder,dispatchOrder(order,driver))
  let held=[],joy=1
  const press=(type,scan)=>page.keyboard[type](scan===57?'Space':event(scan).key)
  // Send actual browser key events. Batch only steps whose key
  // combination is unchanged, including taps between device polls.
  for(let start=0;start<frames.length;){
   const scans=frames[start][0]
   for(const scan of held)if(!scans.includes(scan))await press('up',scan)
   for(const scan of scans)if(!held.includes(scan))await press('down',scan)
   held=scans
   let end=start+1
   while(end<frames.length&&String(frames[end][0])===String(scans))end++
   const actual=await page.evaluate(([start,axes])=>axes.map((a,i)=>route.step(start+i+1,a)),
    [start,frames.slice(start,end).map(f=>f[1])])
   for(const [i,values]of actual.entries()){
    assert.deepEqual(values,frames[start+i].slice(2),key+' '+driver+' step '+(start+i+1))
    const active=values.at(-1)[1]
    if(active!==joy)changes++
    joy=active
    steps++
   }
   start=end
  }
  for(const scan of held)await press('up',scan)
  const counts=await page.evaluate(()=>{
   const counts=route.counts()
   delete navigator.getGamepads
   delete window.route
   creator.switch()
   return counts
  })
  counts.forEach((n,k)=>totals[k]+=n)
  console.log(key,driver,frames.length,'steps including',counts[0],'controller reads passed')
 }
 assert.deepEqual([steps,...totals,changes],[1280,1149,108,224])
 console.log(changes,'changes between controller and keyboard,',totals[1],'disconnected reads verified')
}
