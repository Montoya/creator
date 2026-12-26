import assert from 'node:assert/strict'

// Module entry 005AE1B5. Test both sides of each threshold. Preserve the
// selected form set on resize, including scaling down below 800 x 600.
export async function resolutionCheck(page,origin){
 const rows=[
  [1024,767,'',800],[1023,768,'',800],[1280,720,'',800],[1024,768,'',1024],
  [1280,900,'800',800],[704,536,'1024',1024],[660,420,'',800]
 ]
 async function verify(layout){
  const details=await page.evaluate(()=>{
   const main=document.querySelector('main')
   const canvas=creator.view.canvas
   const {left,top,width,height}=main.getBoundingClientRect()
   const box=canvas.getBoundingClientRect()
   const err=Math.max(Math.abs(left*2+width-innerWidth),Math.abs(top*2+height-innerHeight))
   return {form:[main.offsetWidth,main.offsetHeight],canvas:[canvas.width,canvas.height],
    inside:box.x>=0&&box.y>=0&&box.right<=innerWidth&&box.bottom<=innerHeight,
    error:Math.max(err,Math.abs(Math.min(innerWidth-width,innerHeight-height)),Math.abs(width*.75-height))}
  })
  assert.deepEqual(details.form,[layout,.75*layout])
  assert.deepEqual(details.canvas,layout===800?[475,354]:[608,453])
  assert.ok(details.inside&&details.error<=1,JSON.stringify(details))
 }
 for(const [width,height,resolution,layout]of rows){
  await page.setViewportSize({width,height})
  await page.goto(origin+'?test&resolution='+resolution)
  await page.waitForFunction(()=>!!window.creator)
  await verify(layout)
  await page.setViewportSize({width:layout===800?1280:708,height:layout===800?960:500})
  await page.evaluate(()=>new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(()=>resolve()))))
  await verify(layout)
  const {x,y,id}=await page.evaluate(async()=>{
   const {world,make}=await import('/src/data.js')
   const {view,ed}=creator
   const brick=make('bricks/00020403_l300100',[72,0,120],3)
   ed.commit([...world('world/world_000'),brick],[])
   view.restore({focus:[74,1,121],azimuth:0,pitch:.42,range:12})
   view.draw()
   return {...view.project([74,1.2,121]),id:brick.id}
  })
  await page.mouse.click(x,y)
  assert.deepEqual(await page.evaluate(()=>creator.ed.selection),[id])
  await page.mouse.down({button:'right'})
  const pending=await page.evaluate(({x,y})=>{
   const {view,ed,buildPointer}=creator
   for(const dy of [15,25,40])view.canvas.dispatchEvent(new PointerEvent('pointermove',{clientX:x,clientY:y-dy,buttons:2}))
   const active=!!ed.drag?.items&&buildPointer.frame!=null
   window.dispatchEvent(new Event('blur'))
   return [active,!!ed.drag,buildPointer.frame]
  },{x,y})
  assert.deepEqual(pending,[true,false,null])
  await page.mouse.up({button:'right'})
  await page.waitForTimeout(80)
  assert.deepEqual(await page.evaluate(()=>creator.ed.editable[0].pos),[72,0,120])
 }
 console.log(rows.length,'layout choices, resizes, scaled picks and interrupted lifts passed')
}
