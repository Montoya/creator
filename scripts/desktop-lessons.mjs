// Replay the exercise at a controlled lesson clock. The timers, the
// flashing Next arrow and the imported transitions share the same time.
// A click uses stage coordinates and must hit the intended hotspot.
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'

function lessonClock(){
 const t=creator.trainer
 const {transitions,clear}=t
 const pending=[]
 let elapsed=0
 t.clear=function(...args){
  elapsed=0
  pending.length=0
  clear.apply(this,args)
 }
 t.later=(ms,fn)=>{
  if(ms>0)pending.push({time:elapsed+ms,fn})
  else fn()
 }
 // Do not let real animation frames repaint the test clock.
 t.transitions=()=>{}
 // A movie consumes its own clock while the lesson waits. The
 // optional fifth column samples the AVI in milliseconds. Advance
 // subsequent scene timers only after the audio completion event.
 async function seek(player,time){
  await player.ready
  await player.track.ready
  player.track.pause()
  player.track.currentTime=time==null?player.track.duration:time/1000
  const target=String(player.next)
  for(let n=0;player.canvas.dataset.frame!==target;n++){
   if(n>100)throw Error('Could not seek to frame '+target+' of '+player.name)
   await new Promise(resolve=>requestAnimationFrame(resolve))
  }
  if(time==null)player.track.onended?.()
 }
 window.advanceLesson=async([scene,ms,x,y,film])=>{
  const current=t.page
  if(elapsed>ms||!Number.isInteger(ms))throw Error('Unexpected lesson time '+[scene,ms])
  for(;;){
   if(t.waiting){
    if(film!=null){
     if(ms!==elapsed)throw Error('Unexpected movie time in '+scene)
     await seek(t.waiting,film)
     break
    }
    await seek(t.waiting,null)
   }
   pending.sort((a,b)=>a.time-b.time)
   if(!pending.length||pending[0].time>ms)break
   const {time,fn}=pending.shift()
   elapsed=time
   fn()
   if(current!==t.page){
    if(ms!==time)throw Error('Automatic scene change at '+time+' in '+current)
    break
   }
  }
  if(film!=null&&!t.waiting)throw Error('Expected a movie in '+scene)
  if(current===t.page)elapsed=ms
  if(t.page!==scene)throw Error('Expected '+scene+' at '+ms+' but found '+t.page)
  await Promise.all([...t.frame.querySelectorAll('img')].map(async img=>{
   try{await img.decode()}
   catch(e){throw Error('Failed to decode '+img.src+' in '+scene+': '+e.message)}
  }))
  // On a new page Chrome can still have a play task queued for the
  // strip. Finish transferring the animation to the paused timeline
  // before seeking it. Check the computed position of each visible strip.
  const strips=[]
  for(const item of t.items.values()){
   if(!item.animation||item.el.hidden)continue
   const [anim]=item.picture.getAnimations()
   if(!anim)throw Error('No animation for '+scene+'/'+item.name)
   anim.pause()
   strips.push({item,anim})
  }
  await Promise.all(strips.map(({anim})=>anim.ready))
  for(const {anim} of strips)anim.currentTime=elapsed
  transitions.call(t,t.epoch+elapsed)
  for(const {item} of strips){
   const [speed,count]=item.animation
   const frame=Math.floor((elapsed-(item.start||0))/Math.floor(10000/speed))%count
   const x=-(item.blit?.[2]||item.box[2])*frame
   const style=getComputedStyle(item.picture).transform
   const actual=style==='none'?0:new DOMMatrixReadOnly(style).m41
   if(Math.abs(x-actual)>.01)throw Error('Frame offset '+actual+', expected '+x+' in '+scene+'/'+item.name)
  }
  await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)))
  if(x==null)return
  return document.elementFromPoint(x,y)?.closest('button')?.dataset.trainer?.toLowerCase()
 }
}

export async function lessonTour(page,name){
 const book=JSON.parse(await readFile(new URL('./desktop-lessons.json',import.meta.url)))
 const route=book[name]
 assert(route)
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+name+'-'+width+'/'
 await mkdir(dest,{recursive:true})
 await page.evaluate(lessonClock)
 await page.getByRole('button',{name:'Wizard Trainer',exact:true}).click()
 await page.waitForSelector('[data-scene="Contents"]')
 const origin=await page.locator('.trainer').boundingBox()
 assert.deepEqual([origin.width,origin.height],[480,353])
 const unique=new Set()
 let presses=0
 for(const [key,rows]of Object.entries(route)){
  const scene=key.split('#')[0]
  for(const [ms,arg,x,y,option]of rows){
   const px=x==null?null:origin.x+x,py=y==null?null:origin.y+y
   const target=await page.evaluate(input=>window.advanceLesson(input),[scene,ms,px,py,x==null?option:null])
   if(x!=null){
    assert.equal(target,arg,scene+' at '+ms+' ms')
    await page.mouse.click(px,py,{button:option||'left',delay:85})
    await page.mouse.move(origin.x+3,origin.y+2)
    presses++
   }else if(arg){
    assert(!unique.has(arg))
    unique.add(arg)
    await page.screenshot({path:dest+arg+'.png'})
   }
  }
 }
 assert.equal(await page.evaluate(()=>creator.panel.page),'main')
 console.log(name,presses,'interactive lesson presses and',unique.size,'full screens')
}
