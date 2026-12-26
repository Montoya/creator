import {quietPage} from './quiet-page.mjs'
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'

export async function openingCheck(page){
 const browser=page.context().browser()
 const fresh=await quietPage(browser,{viewport:page.viewportSize()})
 fresh.setDefaultTimeout(6000)
 try{
  const {origin}=new URL(page.url())
  await fresh.goto(origin)
  await fresh.locator('.opening').waitFor()
  await fresh.keyboard.press('Escape')
  await fresh.locator('.opening').waitFor({state:'detached'})
  await fresh.reload()
  await fresh.locator('#world').waitFor()
  assert.equal(await fresh.locator('.opening').count(),0)
  await fresh.goto(origin+'/?intro')
  await fresh.locator('.opening').waitFor()
  assert.equal(await fresh.evaluate(()=>typeof window.creator),'undefined')
 }finally{await fresh.close()}
 const verifyFrames=process.argv.includes('--film-frames')
 const format=page.viewportSize().width+'-'+(process.argv.includes('--depth16')?'16':'32')
 const captureDir='analysis/frames/intro-'+format
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 const playing=name=>page.waitForFunction(file=>[...creator.audio.clips].some(clip=>clip.src.endsWith('/'+file+'.wav')),name)
 const interrupt=async()=>{
  assert(await page.evaluate(()=>creator.explaining))
  await click('Wizard help')
  assert(await page.evaluate(()=>!creator.explaining&&!creator.ask&&
   ![...creator.audio.clips].some(c=>/\/(?:1\d{4}|I100\d)\.wav$/.test(c.src))))
 }
 await mkdir('analysis/frames',{recursive:true})
 await page.keyboard.press('?')
 await click('Replay opening')
 const hasMovie=await page.evaluate(()=>creator.media.includes('ident.film'))
 if(hasMovie){
  try{
   await page.waitForFunction(()=>+document.querySelector('.opening canvas')?.dataset.frame>0)
  }catch(e){
   console.error('Opening failed',await page.evaluate(()=>{
    const player=creator.opening?.video
    return {title:document.querySelector('.opening')?.getAttribute('aria-label'),film:player?.film?.count,visible:!player?.canvas.hidden,
     seconds:player?.track.currentTime,duration:player?.track.duration,frame:player?.next,
     state:player?.track.node?.context.state,activated:navigator.userActivation?.hasBeenActive}
   }))
   throw e
  }
  await page.evaluate(()=>{
   const track=creator.opening.video.track
   track.pause()
   track.currentTime=2.3
  })
  await page.waitForFunction(()=>document.querySelector('.opening canvas')?.dataset.frame==='34')
  const film=await page.locator('.opening canvas').evaluate(node=>{
   const root=node.parentElement
   return [node.offsetLeft,node.offsetTop,node.offsetWidth,node.offsetHeight,root.offsetWidth,root.offsetHeight,root.firstElementChild.hidden]
  })
  assert.deepEqual(film,film[4]===1024?[192,144,640,480,1024,768,true]:[80,60,640,480,800,600,true])
  await page.screenshot({path:'analysis/frames/ident'+(film[4]===1024?'-1024':'')+'.png'})
  if(verifyFrames){
   const captures=JSON.parse(await readFile(new URL('./opening-frames.json',import.meta.url),'utf8'))
   await mkdir(captureDir,{recursive:true})
   for(const id of Object.keys(captures[format].film).map(Number)){
    await page.evaluate(index=>{
     const player=creator.opening.video
     player.track.currentTime=(index+.25)/player.film.fps
    },id)
    await page.waitForFunction(i=>+document.querySelector('.opening canvas')?.dataset.frame===i,id)
    await page.screenshot({path:captureDir+'/'+id+'.png'})
   }
  }
  await page.evaluate(()=>{
   const track=creator.opening.video.track
   track.currentTime=track.duration-.2
   return track.play()
  })
 }
 await page.waitForSelector('.opening canvas[hidden]',{state:'attached'})
 const sprite=()=>page.locator('.opening img').last().getAttribute('src')
 const first=await sprite()
 await page.waitForFunction(src=>document.querySelector('.opening img:nth-child(2)')?.getAttribute('src')!==src,first)
 const splash=await page.locator('.opening div').evaluate(el=>{
  const sprite=el.lastElementChild
  return [el.offsetLeft,el.offsetTop,el.offsetWidth,el.offsetHeight,sprite.offsetLeft,sprite.offsetTop,el.parentElement.offsetWidth]
 })
 assert.deepEqual(splash,splash[6]===1024?[112,84,800,600,683,0,1024]:[0,0,800,600,683,0,800])
 await page.screenshot({path:verifyFrames?captureDir+'/splash.png':'analysis/frames/juggler'+(splash[6]===1024?'-1024':'')+'.png'})
 await page.waitForSelector('.opening',{state:'detached'})
 await playing('I0013')
 const wizardFace=page.getByRole('button',{name:'Wizard help',exact:true}).locator('img')
 assert.match(await wizardFace.getAttribute('src'),/WIZ_(800|1024)-13\.png$/)
 assert(!await page.evaluate(()=>[...creator.audio.clips].some(c=>c.src.includes('/I200'))))
 await page.waitForFunction(()=>[...creator.audio.clips].some(c=>c.src.includes('/I200')))
 assert(!await page.evaluate(()=>[...creator.audio.clips].some(c=>c.src.includes('/I0013'))))
 await click('Wizard help')
 await playing('I1001')
 assert.match(await page.getByRole('button',{name:'Build / Play'}).evaluate(el=>getComputedStyle(el).cursor),/wand\.png.*2 2/)
 const tip=page.locator('.context-help')
 const rocker=page.getByRole('button',{name:'Build / Play',exact:true})
 const split=page.viewportSize().width===1024?67:53
 await rocker.click({position:{x:split-1,y:30}})
 await playing('10045')
 assert.equal(await tip.getAttribute('data-topic'),'10045')
 assert.match(await tip.textContent(),/build your 3D world/)
 assert.equal(await tip.evaluate(e=>getComputedStyle(e).color),'rgb(0, 0, 128)')
 await page.screenshot({path:'analysis/frames/wizard-help-'+page.viewportSize().width+'.png'})
 assert(await page.evaluate(()=>!creator.play&&!creator.ask))
 await interrupt()
 await click('Wizard help')
 await playing('I1002')
 await click('Wizard help')
 await playing('10047')
 assert(await page.evaluate(()=>!creator.ask))
 await interrupt()
 await click('Wizard help')
 await page.getByRole('button',{name:'Choose',exact:true}).click({button:'right'})
 await playing('10001')
 assert.equal(await tip.getAttribute('data-topic'),'10001')
 const bounds=await tip.boundingBox()
 assert(bounds.y>0&&bounds.y+bounds.height<page.viewportSize().height)
 assert.equal(await page.locator('.modes').count(),0)
 await page.keyboard.press('Escape')
 assert.equal(await tip.count(),0)
 assert(!await page.evaluate(()=>creator.explaining))
 // frmWiz.Wizard_Click wraps the six questions without advancing
 // when the Wizard itself is the subject of the help query.
 for(const voice of [4,5,6,1]){
  await click('Wizard help')
  await playing('I100'+voice)
  await click('Wizard help')
  await playing('10047')
  assert.match(await tip.textContent(),/What, me!\?\nIf you click.*I’ll/)
  await interrupt()
 }
 await click('Wizard help')
 await rocker.click({position:{x:split,y:30}})
 await playing('10046')
 assert.equal(await tip.getAttribute('data-topic'),'10046')
 assert(await page.evaluate(()=>!creator.play))
 await page.evaluate(()=>{creator.stopHelp();creator.audio.enabled=false})
 await click('Wizard help')
 await page.getByRole('button',{name:'Look up or down',exact:true}).click()
 assert.equal(await tip.getAttribute('data-topic'),'10016')
 assert.match(await tip.textContent(),/look up and down/)
 await page.evaluate(()=>{creator.stopHelp();creator.audio.enabled=true})
 await page.evaluate(()=>creator.welcome())
 await playing('I0013')
 assert.match(await wizardFace.getAttribute('src'),/WIZ_(800|1024)-13\.png$/)
 await click('Wizard help')
 await playing('I1004')
 await page.waitForTimeout(1300)
 assert(!await page.evaluate(()=>[...creator.audio.clips].some(c=>c.src.includes('/I200'))))
 await page.evaluate(()=>creator.stopHelp())
 const greetings=await page.evaluate(async()=>{
  const previous=localStorage.getItem('Wizgreeting')
  const image=document.querySelector('[aria-label="Wizard help"] img')
  const frames=[]
  const observer=new MutationObserver(()=>frames.push(Number(image.src.match(/-(\d+)\.png$/)[1])))
  observer.observe(image,{attributes:true,attributeFilter:['src']})
  const result=[]
  try{
   localStorage.setItem('Wizgreeting','9')
   for(const n of [9,1]){
    frames.length=0
    creator.welcome()
    for(let i=0;i<150;i++){
     if(localStorage.getItem('Wizgreeting')!==String(n))break
     await new Promise(resolve=>setTimeout(resolve,20))
    }
    result.push([...creator.audio.clips].some(clip=>clip.src.endsWith('/I200'+n+'.wav')),localStorage.getItem('Wizgreeting'),frames.slice(0,14))
    creator.stopHelp()
    await Promise.resolve()
   }
  }finally{
   observer.disconnect()
   if(previous==null)localStorage.removeItem('Wizgreeting')
   else localStorage.setItem('Wizgreeting',previous)
  }
  return result
 })
 const entry=Array.from({length:14},(_,i)=>i+1)
 assert.deepEqual(greetings,[true,'1',entry,true,'2',entry])
 await page.keyboard.press('?')
 await click('Replay opening')
 await page.keyboard.press('Escape')
 assert(await page.evaluate(()=>!creator.opening&&!creator.play))
 console.log('Opening, splash, spoken prompts and Wizard help passed')
}
