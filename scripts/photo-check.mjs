import {switchRocker} from './rocker-check.mjs'
import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'

// Capture the canvas passed to the dialog without issuing a print job.
export async function photoCheck(p,folder){
 await mkdir(folder,{recursive:true})
 const click=name=>p.getByRole('button',{name,exact:true}).click()
 await p.evaluate(()=>{
  window.printed=[]
  window.print=()=>{
   const page=document.getElementById('printout')
   const {width,height}=page
   const ctx=page.getContext('2d')
   const image=ctx.getImageData(0,0,width,height)
   const pixels=new Uint32Array(image.data.buffer)
   printed.push({width,height,colours:new Set(pixels).size,paused:creator.play?.paused??false,
    front:creator.panel.page,hidden:getComputedStyle(page).display==='none'})
   window.lastPrint=page
  }
 })
 const capture=async (title,n)=>{
  await click(title)
  await p.waitForFunction(n=>printed.length>=n,n)
  const frame=await p.evaluate(()=>{
   const copy=lastPrint
   if(copy.isConnected||creator.play?.paused)throw Error('Print state left active')
   document.body.append(copy)
   return printed.at(-1)
  })
  assert(frame.hidden&&frame.colours>4)
  await p.emulateMedia({media:'print'})
  const layout=await p.evaluate(()=>{
   const style=getComputedStyle(lastPrint)
   return [style.objectFit,style.display,getComputedStyle(document.querySelector('main')).display]
  })
  assert.deepEqual(layout,['contain','block','none'])
  await p.screenshot({path:folder+'/print-'+n+'.png'})
  await p.emulateMedia({media:'screen'})
  await p.evaluate(()=>lastPrint.remove())
  return frame
 }
 await click('Target')
 await p.keyboard.press('F2')
 assert(!await p.evaluate(()=>creator.ed.targeting))
 await p.waitForFunction(()=>!creator.view.navigator)
 await switchRocker(p)
 const normal=await capture('Take photo',1)
 assert(normal.paused&&normal.front==='main')
 await click('Viewpoints')
 await p.waitForSelector('.monitor-panel')
 await p.waitForFunction(()=>Array.from(document.querySelectorAll('.monitor-panel img')).every(i=>i.naturalWidth))
 await p.keyboard.press('?')
 const monitors=await capture('Print viewpoints',2)
 assert(monitors.paused&&monitors.front==='views'&&monitors.colours>50)
 await p.keyboard.press('?')
 const download=p.waitForEvent('download')
 await click('Save picture (.png)')
 const result=await download
 assert.equal(result.suggestedFilename(),'Creator.png')
 assert.equal(await result.failure(),null)
 await result.delete()
 await click('Standard viewpoint')
 await switchRocker(p)
 await p.evaluate(async()=>{
  const {make,expand}=await import('/src/data.js')
  const model=expand(make('models/6327-turbo truck and trailer',[72,0,146]))
  creator.ed.commit(model,model.map(b=>b.id))
 })
 const pose=()=>p.evaluate(()=>creator.view.snapshot())
 const before=await pose()
 await click('Building instructions')
 await p.waitForFunction(()=>creator.steps?.step>4)
 assert.deepEqual(await pose(),before)
 const count=await p.evaluate(()=>creator.steps.step)
 const visible=()=>p.evaluate(()=>[creator.steps.step,creator.view.items.size])
 const prev=p.getByRole('button',{name:'Previous step',exact:true})
 await prev.click({button:'right'})
 assert.deepEqual(await visible(),[count,count])
 await prev.hover()
 await p.mouse.down()
 await p.waitForFunction(n=>creator.steps.step<=n-3,count)
 await p.mouse.move(2,2)
 await p.mouse.up()
 const [stage,shown]=await visible()
 assert(stage<=count-3&&stage===shown)
 await p.waitForTimeout(420)
 assert.deepEqual(await visible(),[stage,shown])
 await click('Next step')
 assert.deepEqual(await visible(),[stage+1,stage+1])
 await prev.hover()
 await p.mouse.down()
 await p.waitForFunction(n=>creator.steps.step<n,stage+1)
 await p.evaluate(()=>window.dispatchEvent(new Event('blur')))
 await p.mouse.up()
 const afterBlur=await visible()
 await p.waitForTimeout(420)
 assert.deepEqual(await visible(),afterBlur)
 assert.deepEqual(await pose(),before)
 console.log('Steps',count,'parts, left hold, right click, release outside, quick click and loss of focus passed')
 await click('Examine')
 await p.waitForFunction(()=>!creator.view.navigator)
 const adjusted=await pose()
 assert.notDeepEqual(adjusted,before)
 const step=await capture('Print step',3)
 assert(!step.paused&&step.front==='steps')
 await click('Finish instructions')
 assert.deepEqual(await pose(),adjusted)
 console.log('Verified Home cancels targeting, Play, Viewpoints and Steps print layouts and a PNG download',normal.width,normal.height)
}
