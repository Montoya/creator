import assert from 'node:assert/strict'
export async function daylightDisplay(page,folder){
 const clock=page.getByRole('button',{name:'Time of day'})
 const label=()=>clock.evaluate(el=>[creator.play.day,el.firstChild.src.split('_TIME_').at(-1),el.previousElementSibling.src.split('_TIME_').at(-1)])
 const toggle=async()=>page.evaluate(()=>{
  creator.switch()
  if(creator.play)cancelAnimationFrame(creator.play.frame)
  creator.view.draw()
  return [creator.view.uniforms.paletteIndex.value,creator.view.patternBank,creator.daylight.props.level]
 })
 const frames=async count=>page.evaluate(n=>{
  const {play,view}=creator
  for(let i=0;i<n;i++)play.daylight.update((play.elapsed+=40)/1000,false)
  view.draw()
  return [view.uniforms.paletteIndex.value,view.patternBank,play.daylight.props.level]
 },count)
 const click=async(x,y)=>{
  const rect=await clock.boundingBox()
  await clock.click({position:{x:rect.width*x,y:rect.height*y}})
 }
 await page.evaluate(()=>{creator.ed.load('start');creator.audio.enabled=false})
 const suffix=await page.evaluate(()=>creator.high?'-hardware':'')
 assert.deepEqual(await toggle(),[0,0,0])
 await click(.25,.2)
 assert.deepEqual(await frames(276),[1.38,0,138])
 await page.screenshot({path:folder+'/dusk'+suffix+'.png'})
 assert.deepEqual(await toggle(),[0,0,0])
 assert.deepEqual(await toggle(),[1.38,0,138])
 assert.deepEqual(await label(),['NIGHT','NIGHT.png','NIGHT.png'])
 assert.deepEqual(await frames(150),[2,0,200])
 await page.screenshot({path:folder+'/night'+suffix+'.png'})
 const camera=await page.evaluate(()=>{
  const {play,view}=creator
  play.daylight.update((play.elapsed+=40)/1000,true)
  view.draw()
  return [view.uniforms.paletteIndex.value,view.patternBank]
 })
 assert.deepEqual(camera,[3,3])
 await page.screenshot({path:folder+'/night-vision'+suffix+'.png'})
 assert.deepEqual(await frames(2),[2,3,200])
 await click(.75,.2)
 assert.deepEqual(await frames(404),[0,3,0])
 assert.deepEqual(await toggle(),[0,0,0])
 assert.deepEqual(await toggle(),[0,0,0])
 await click(.5,.81)
 await toggle()
 await toggle()
 assert.deepEqual(await label(),['REAL','REAL.png','CLOCK.png'])
 const state=await page.evaluate(()=>[creator.daylight.props['Real-Time'],creator.view.renderer.getContext().getError()])
 assert.deepEqual(state,[1,0])
 console.log('Day, Night, Real, interrupted transitions and camera palettes across Build and Play passed')
}
