// Windows tests for Target without picking, clicks on a different
// control after leaving the viewer and picking with a long press.
import assert from 'node:assert/strict'
import {mkdir,readFile,writeFile} from 'node:fs/promises'
import {cameraClock,compareEyes} from './desktop-examine.mjs'

export async function clockInputs(page){
 await page.evaluate(async()=>{
  const {Navigation}=await import('/src/camera.js')
  const advance=Navigation.prototype.advance
  window.cameraTiming=[]
  window.timerReads=0
  Navigation.prototype.advance=function(t){
   const times=cameraTiming.shift()
   if(!times)return advance.call(this,t)
   let i=0
   const host=this.vm.host
   host.vrtime=()=>times[i++]
   try{
    const r=advance.call(this,t)
    if(i!==times.length)throw Error('Expected '+times.length+' clock calls, got '+i+' at '+t)
    window.timerReads+=i
    return r
   }finally{
    delete host.vrtime
   }
  }
 })
}

export async function captureTargetButtons(page){
 const width=page.viewportSize().width
 const edge=process.argv.includes('--desktop-target-edge')
 if(!edge)assert.equal(width,800)
 const run=edge?'targetedge'+width:'targetbuttons'
 const engine=page.context().browser().browserType().name()
 const dir='analysis/frames/'+(engine==='chromium'?'':engine+'/')+run+'/'
 const {actions,timing}=JSON.parse(await readFile('scripts/desktop-times/'+run+'.json','utf8'))
 await mkdir(dir,{recursive:true})
 await cameraClock(page)
 await clockInputs(page)
 const poses={}
 const shot=async(name,held=false,flashing=false)=>{
  const row=await page.evaluate(async()=>{
   const {view,ed,targetButton}=creator
   const {origin,unit}=await import('/src/data.js')
   const {x,y,z}=view.camera.position
   const eye=[x,y,-z].map((v,i)=>Math.round(v*unit)+origin[i])
   await Promise.all([...document.images].filter(el=>el.src).map(el=>el.decode()))
   await afterPaint()
   return [eye,view.azimuth,view.range,ed.targeting,view.navigator?.vm.offset||0,
    targetButton.firstChild.src.endsWith('-ON.png'),cameraTiming.length]
  })
  if(flashing&&!row[5])name+='-flash'
  assert(!poses[name],name+' repeated lamp phase')
  if(!flashing)assert(row[5],name+' light reset')
  console.log(name,JSON.stringify(row))
  assert.equal(row[3],false,name+' picking')
  assert.equal(row[4],held?2080:0,name+' navigation')
  assert.equal(row[6],0,name+' clock')
  poses[name]=row
  await page.screenshot({path:dir+name+'.png'})
 }
 // The original 100 ms timer runs independently of the 3D display.
 // Exercise both phases wherever VB is still waiting for event 6.
 const flash=async(name,held=false)=>{
  await shot(name,held,true)
  await page.clock.runFor(100)
  await shot(name,held,true)
  assert.deepEqual(poses[name].slice(0,5),poses[name+'-flash'].slice(0,5),name)
 }
 const cases=edge?['first-exit','never-inside','sky','second-pick','left-edge','right-edge']:
  ['examine','zoom','move','clockwise','hold-left','hold-right']
 let i=0
 for(const [t,op,x,y,button='left'] of actions){
  const name=cases[i]
  if(timing[t])await page.evaluate(rows=>window.cameraTiming=rows,timing[t])
  if(op==='jump'||op==='move'){
   await page.mouse.move(x,y,{steps:op==='jump'?1:4})
   await page.clock.runFor(180)
   continue
  }
  if(op==='down'){
   await page.mouse.down({button:x})
   await page.clock.runFor(1400)
   await flash(name,true)
   continue
  }
  if(op==='up'){
   await page.mouse.up({button:x})
   await page.clock.runFor(140)
   await page.mouse.move(16,72)
   await shot(name+'-released')
   continue
  }
  assert.equal(op,'click')
  await page.mouse.move(x,y)
  await page.mouse.down({button})
  await page.clock.runFor(85)
  await page.mouse.up({button})
  if(x===Math.round(658*width/800)){
   await page.clock.runFor(330)
   assert(await page.evaluate(()=>creator.ed.targeting),name+' armed')
  }else{
   await page.mouse.move(14,70)
   await page.clock.runFor(1350)
   const home=x===Math.round(734*width/800)
   if(!home&&timing[t])await flash(name)
   else await shot(name+(home?'-home':''))
   if(home)i++
  }
 }
 const reads=await page.evaluate(()=>timerReads)
 assert.equal(reads,Object.values(timing).flat(2).length)
 assert.equal(i,cases.length)
 console.log(run,actions.length,'actions,',reads,'clock calls')
 await writeFile(dir+'eyes.json',JSON.stringify(poses,null,2))
 if(process.argv.includes('--check-eyes'))await compareEyes(width+(edge?'-targetedge':'-targetbuttons'),poses)
}
