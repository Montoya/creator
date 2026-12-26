import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'

export async function switchRocker(page){
 const button=page.getByRole('button',{name:'Build / Play',exact:true})
 const play=await button.getAttribute('aria-pressed')!=='true'
 const {width,height}=await button.boundingBox()
 // The first press can also initialise the viewer and audio device.
 await button.click({position:{x:width*(play?.75:.25),y:height/2},timeout:12000})
 assert.equal(await button.getAttribute('aria-pressed'),String(play))
}

export async function checkRocker(page){
 const width=page.viewportSize().width
 const engine=page.context().browser().browserType().name()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'rocker-'+width+'/'
 await mkdir(dest,{recursive:true})
 const edge=width===800?222:284,ratio=width/800
 const measure=process.argv.includes('--measure-rocker')
 const {holdPlay,measureMotion}=await import('./desktop-motion.mjs')
 // The lamps and dish constrain the time since the switch. The
 // recording does not identify the generator seed or individual delays.
 await holdPlay(page,5200)
 const y=Math.round(56*ratio)
 const button=page.getByRole('button',{name:'Build / Play',exact:true})
 for(const [label,x,play]of [
  ['left',edge,false],['right',edge+1,true],['again',edge+1,true],['back',edge,false]
 ]){
  await page.mouse.click(x,y,{delay:85})
  await page.mouse.move(5,5)
  await page.waitForTimeout(450)
  assert.equal(await button.getAttribute('aria-pressed'),String(play),label)
  if(measure&&label==='right')return measureMotion(page,'rocker'+width,[43,44,45,46,47,53],168)
  if(label==='right'){
   await page.evaluate(ticks=>{
    const {play,view}=creator
    const original=play.frameMs
    play.frameMs=50
    for(let i=0;i<ticks;i++)play.step()
    play.frameMs=original
    view.shadows.play(play.casters)
    view.draw()
   },width===800?12:10)
   await page.screenshot({path:dest+'first.png'})
   await page.evaluate(()=>{creator.play.paused=false})
  }
  await page.screenshot({path:dest+label+'.png'})
 }
 // The Click handler uses the side saved on MouseDown, even if the
 // pointer crossed the divider on the way to MouseUp.
 for(const play of [false,true]){
  await page.mouse.move(edge+Number(play),y)
  await page.mouse.down()
  await page.mouse.move(edge+Number(!play),y)
  await page.mouse.up()
  assert.equal(await button.getAttribute('aria-pressed'),String(play))
 }
 // Space belongs to the PC driving controls in Play. Activation by
 // assistive software sends Click with no pointer coordinates.
 await button.press('Space')
 assert.equal(await button.getAttribute('aria-pressed'),'true')
 await button.evaluate(el=>el.click())
 assert.equal(await button.getAttribute('aria-pressed'),'false')
 console.log(width,'Build and Play divider, repeated presses, crossovers and assistive activation passed')
}
