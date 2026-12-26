import {switchRocker} from './rocker-check.mjs'
import {checkArtwork} from './form-check.mjs'
import assert from 'node:assert/strict'

async function checkTools(page,find){
 const width=page.viewportSize().width
 for(const label of ['Turn','Copy','Trash','Building instructions'])assert(await find(label).isDisabled(),label)
 await checkArtwork(page,'frmPDAEditmain',{
  But_LEGOBOX:'BUT_#_LEGOBOX',BUT_MYLEGO:'BUT_#_MYBOX',
  But_tutor:'BUT_#_TUTORMAN',But_Tools:'BUT_#_TOOLMAN'
 })
 const choose=find('Choose')
 await choose.hover()
 await page.waitForFunction(()=>!document.querySelector('#tools button[title="Choose"] img').anim)
 assert.equal(await page.evaluate(()=>creator.ed.mode),'single')
 await choose.click({button:'right'})
 const up=await find('Triangle up').boundingBox()
 assert.deepEqual(up,width===1024?{x:160,y:644,width:17,height:16}:{x:119,y:499,width:17,height:16})
 // Compare the entire hit map, including the small overlaps. VB stores
 // PictureBoxes front-to-back and the browser paints in the other order.
 const hits=await page.evaluate(width=>{
  const rects=creator.timers.controls[width].frmButsEd
  const names={1:'Rectangle up',2:'Rectangle down',3:'Triangle up',4:'Triangle down',6:'Same colour'}
  const expected=new Map()
  for(const [key,[left,top,w,h]]of Object.entries(rects)){
   if(!key.startsWith('advanced_select('))continue
   const title=names[key.slice(-2,-1)]
   for(let y=0;y<h;y++)for(let x=0;x<w;x++){
    const i=left+x+width*(top+y+(width===800?499:639))
    if(!expected.has(i))expected.set(i,title)
   }
  }
  for(const [i,title]of expected){
   const x=i%width,y=Math.floor(i/width)
   const actual=document.elementFromPoint(x,y)?.closest('button')?.title
   if(actual!==title)return {x,y,title,actual}
  }
  return expected.size
 },width)
 assert.equal(hits,width===800?1493:1516)
 await page.keyboard.press('Escape')
 assert.equal(await find('Triangle up').count(),1)
 await choose.click({button:'right'})
 assert.equal(await find('Triangle up').count(),0)
 await switchRocker(page)
 await checkArtwork(page,'frmPDAEditmain',{
  'Playpdabut(0)':'BUT_#_CAMERA','Playpdabut(1)':'BUT_#_TUTORMAN','Playpdabut(2)':'BUT_#_TOOLMAN'
 })
 const clock=find('Time of day')
 const b=await clock.boundingBox()
 for(const [x,y,mode]of [[.24,.21,'NIGHT'],[.78,.3,'DAY'],[.21,.63,'NIGHT'],[.8,.72,'DAY'],[.2,.72,'REAL'],[.5,.81,'REAL'],[.8,.37,'DAY']]){
  await clock.click({position:{x:x*b.width,y:y*b.height}})
  const result=await clock.evaluate(el=>[el.firstChild.getAttribute('src'),creator.play.daylight.props['Real-Time']])
  assert.deepEqual(result,['./art/BUT_'+width+'_TIME_'+mode+'.png',+(mode==='REAL')])
 }
 const original=page.viewportSize()
 await page.setViewportSize({width:original.width*2,height:original.height*2})
 await page.waitForFunction(()=>document.querySelector('main').getBoundingClientRect().width===innerWidth)
 const rect=await clock.boundingBox()
 // The second output pixel of an enlarged source pixel must keep
 // the original mode, even at the boundary of two wedges.
 const edges=width===800?[[12,32,'NIGHT'],[12,33,'REAL'],[12,34,'NIGHT']]:[[49,12,'NIGHT'],[50,12,'DAY'],[49,63,'REAL']]
 for(const [x,y,mode]of edges){
  await page.mouse.click(rect.x+x*2+1,rect.y+y*2+1)
  assert.equal(await clock.evaluate(()=>creator.play.day),mode)
 }
 await page.setViewportSize(original)
 await page.waitForFunction(()=>document.querySelector('main').getBoundingClientRect().width===innerWidth)
 for(const [x,y,mode,indicator] of [[.24,.21,'NIGHT','NIGHT'],[.5,.81,'REAL','CLOCK']]){
  await clock.click({position:{x:x*b.width,y:y*b.height}})
  for(const action of ['Settings','Accept settings']){
   await find(action).click()
   const state=await clock.evaluate(el=>[creator.play.day,el.firstChild.getAttribute('src'),el.previousElementSibling.getAttribute('src')])
   assert.deepEqual(state,[mode,'./art/BUT_'+width+'_TIME_'+mode+'.png','./art/LED_'+width+'_TIME_'+indicator+'.png'])
  }
 }
 await switchRocker(page)
 console.log(width,'toolbar, right-click menu and ten native and scaled time-of-day targets passed')
}

export async function checkToyBox(page){
 const find=name=>page.getByRole('button',{name,exact:true})
 const click=name=>find(name).click()
 await checkTools(page,find)
 const categories=['Worlds','Models','Bricks','Colours','Vehicles','Kits','Action bricks','Minifigures']
 await click('LEGO Toy Box')
 for(const second of [false,true,false,true]){
  const pageNames=categories.slice(second?4:0,second?8:4)
  for(const name of pageNames){
   await click(name)
   const {keys,expected}=await page.evaluate(async()=>{
    const {categories,lib}=await import('/src/data.js')
    const keys=Array.from(document.querySelectorAll('.thumb'),b=>b.dataset.key)
    return {keys,expected:lib.categories[categories[creator.panel.topic]].slice(0,4)}
   })
   assert.deepEqual(keys,expected)
  }
  await click(second?'Earlier categories':'More categories')
 }
 await click('Bricks')
 await checkArtwork(page,'frmPDAEditmain',{
  'TopicSelector(0)':'BUT_#_WARE_WORLD','TopicSelector(1)':'BUT_#_WARE_MODEL',
  'TopicSelector(2)':'BUT_#_WARE_BRICK_ON','TopicSelector(3)':'BUT_#_WARE_PALETTE',
  'But_Topicscroll(0)':'WARE_#_TOPICUP','But_Topicscroll(1)':'WARE_#_TOPICDN'
 })
 const first=()=>page.evaluate(()=>creator.panel.starts.bricks)
 // A release within the same event turn cancels the first 1 ms
 // timer. A cancelled press must also leave no repetition running.
 const arrow=find('Scroll down')
 for(const event of ['pointerup','pointercancel']){
  await arrow.evaluate((button,event)=>{
   button.addEventListener('pointerdown',e=>{
    button.dispatchEvent(new PointerEvent(event,{bubbles:true,pointerId:e.pointerId}))
   },{once:true})
  },event)
  await arrow.click({delay:75})
  assert.equal(await first(),0,event)
 }
 const down=await arrow.boundingBox()
 await page.mouse.move(down.x+down.width/2,down.y+down.height/2)
 await page.mouse.down()
 await page.waitForFunction(()=>creator.panel.starts.bricks===1)
 await page.waitForTimeout(220)
 assert.equal(await first(),1)
 await page.waitForFunction(()=>creator.panel.starts.bricks>=3)
 await page.mouse.up()
 const after=await first()
 await page.waitForTimeout(130)
 assert.equal(await first(),after)
 const bar=await find('Scroll toy box').boundingBox()
 await page.mouse.move(bar.x+bar.width/2,bar.y+bar.height/2)
 const large=page.viewportSize().width===1024
 assert.deepEqual(bar,large?{x:272,y:285,width:57,height:234}:{x:213,y:222,width:45,height:183})
 await page.mouse.down()
 assert.equal(await first(),after,'Pressing the strip alone does not scroll')
 const positions=await page.evaluate(()=>{
  const slider=document.querySelector('button[title="Scroll toy box"]')
  const {x,y,height}=slider.getBoundingClientRect()
  const sound=creator.audio.control
  creator.audio.control=()=>{}
  const out=[]
  for(let i=0;i<height;i++){
   slider.dispatchEvent(new PointerEvent('pointermove',{pointerId:1,clientX:x+5,clientY:y+i,buttons:1,bubbles:true}))
   out.push(creator.panel.starts.bricks)
  }
  creator.audio.control=sound
  return out
 })
 const extent=large?185:142
 const thumb=large?50:43
 const scale=Math.fround(extent/249)
 assert.deepEqual(positions,Array.from({length:bar.height},(_,i)=>{
  const offset=Math.max(i-thumb/2,0)
  return offset>bar.height-thumb?249:Math.floor(offset/scale)
 }))
 await page.mouse.move(bar.x+10,bar.y+bar.height+20)
 assert.equal(await first(),249)
 await page.mouse.move(bar.x+10,bar.y-10)
 await page.mouse.up()
 assert.equal(await first(),0)
 await click('Main menu')
 console.log('Both Toy Box banks, all eight categories, scrollbar capture and hold delay passed')
}
