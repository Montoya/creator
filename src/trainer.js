import {readAsset,imageURL} from './resources.js'
import {drawArrow} from './lesson-arrow.js'
import {SceneTransition} from './transitions.js'
import {Track} from './track.js'
import {Player} from './player.js'
import {ui,picture,button,layer,add,notice} from './controls.js'
import {overlayOrigin,ratio,large,highColour} from './display.js'
import {lessonText,LessonLabels,loadTypeface} from './lettering.js'
const clips=[
 ['home','Home view'],['zoom','Zoom'],['leftmou_2','Move a brick'],['rightmou_2','Lift a brick'],
 ['join1_2','Join bricks 1'],['join2','Join bricks 2'],['join3_2','Join bricks 3'],['joincomplete_2','Complete a join'],
 ['shiftpart2a','Choose a stud'],['shiftpart2b_2','Link two studs'],['antistud_2','Choose a socket'],['antistud2_2','Join a socket'],
 ['normalview','Normal view'],['cameraview','Camera view'],['headview','Head view'],['figureview_cam','Minifigure view'],
 ['figureview_grnd','Ground view'],['figureview_norm','Follow view'],['road','Follow roads'],['explode','Destructa bricks'],
 ['ident','Opening film'],['lego','LEGO film']
]
const base='./art/trainer/'
const captions={
 b_exit:'Exit trainer',b_introscreen:'Contents',h_howtouse:'How to use the trainer',h_master:'Master Tasks',h_apprentice2:'Apprentice Tasks',
 h_nextscreen:'Next lesson',h_previousscreen:'Previous lesson',h_repeatscene:'Repeat lesson'
}
function arrow(el,n){
 const c=add(el,'canvas',0,0)
 c.width=n.box[2];c.height=n.box[3]
 c.style.imageRendering='pixelated'
 drawArrow(c,n)
}
function fitText(el,n,nodes){
 el.textContent=n.text.replaceAll('\r','')
 el.style.textAlign=n.align===2?'center':'left'
 el.style.fontWeight=n.bold?'bold':'normal'
 el.style.color=n.colour
 // DemoShield's text sizes are in points. Keep its original rectangles
 // even where browser kerning and GDI measurements differ.
 const [x,y,w,h]=n.box
 let height=h
 for(const m of nodes){
  if(m.kind!==1||m.hidden)continue
  const [left,top,width]=m.box
  if(top>y+n.font*2&&left<x+w&&left+width>x&&top<y+height)height=top-y
 }
 el.style.height=height+'px'
 let px=Math.round(n.font*96/72)
 do{
  el.style.fontSize=px+'px'
  px-=.25
 }while(px>=11&&(el.scrollHeight>height+1||el.scrollWidth>w+1))
}

export class Trainer {
 constructor(app,files){
  this.app=app
  this.list=clips.filter(([id])=>files.includes(id+'.film'))
  this.files=new Set(files)
  this.index=0
  this.timers=new Set()
  this.effects=new Map()
  this.channels=[]
 }
 stop(){
  if(!this.frame)return
  this.clear(true)
  this.frame=null
  this.cover?.remove()
  this.cover=null
  this.app.pause(false)
  this.app.stopHelp?.()
  ui.tools.inert=ui.controls.inert=false
 }
 transitions(now){
  for(const [item,anim]of this.effects){
   const elapsed=now-anim.start
   if(elapsed>=anim.duration){
    anim.reset()
    this.effects.delete(item)
   }else anim.paint(elapsed,anim.duration)
  }
 }
 animate(item,enter){
  const event=item.events?.[enter?16:18]?.find(([id])=>id===100||id===101||id>=110&&id<=119||id===172||id===173)
  const duration=enter?item.enter-(item.start||0):item.finish
  if(!event||!duration||duration<=0)return
  this.effects.get(item)?.reset()
  const now=performance.now()
  const anim=new SceneTransition(item,event[0],enter,this.book.patterns,Math.trunc(now))
  anim.start=this.epoch+(enter?item.start||0:item.leave)
  anim.duration=duration
  this.effects.set(item,anim)
  anim.paint(now-anim.start,duration)
  if(this.frameId==null){
   const frame=t=>{
    if(!this.waiting)this.transitions(t)
    this.frameId=this.effects.size?requestAnimationFrame(frame):null
   }
   this.frameId=requestAnimationFrame(frame)
  }
 }
 clear(all=false){
  if(this.labels)this.labels.items=null
  cancelAnimationFrame(this.frameId)
  this.frameId=null
  this.effects.clear()
  this.waiting=null
  for(const t of this.timers)clearTimeout(t.id)
  this.timers.clear()
  for(const [i,a]of this.channels.entries())if(a&&(all||!i))a.pause()
  this.player?.destroy()
  this.player=null
  this.frame.replaceChildren()
 }
 schedule(task){
  task.due=performance.now()+task.ms
  task.id=setTimeout(()=>{
   this.timers.delete(task)
   task.fn()
  },task.ms)
 }
 later(ms,fn){
  if(!(ms>0))return fn()
  const task={ms,fn}
  this.timers.add(task)
  if(!this.waiting)this.schedule(task)
 }
 // 0040BF40 plays with MCI_WAIT. The lesson clock pauses while
 // that child window is on screen. Keep the browser responsive so
 // navigation can still discard the lesson and its pending callbacks.
 waitForMovie(clip,done){
  const start=performance.now()
  this.waiting=clip
  for(const task of this.timers){
   clearTimeout(task.id)
   task.ms=Math.max(0,task.due-start)
  }
  const animations=this.frame.getAnimations({subtree:true}).filter(a=>a.playState==='running')
  for(const a of animations)a.pause()
  clip.onended=clip.onerror=()=>{
   if(this.waiting!==clip)return
   this.waiting=null
   const duration=performance.now()-start
   this.epoch+=duration
   for(const anim of this.effects.values())anim.start+=duration
   for(const a of animations)a.play()
   for(const task of this.timers)this.schedule(task)
   done()
  }
 }
 closeMovie(clip){
  if(this.player!==clip)return
  this.player=null
  clip.destroy()
 }
 async open(){
  this.cover=picture(ui.overlay,this.app.play?'bgplay800':'bgbuild800',-overlayOrigin.x/ratio,-overlayOrigin.y/ratio)
  this.cover.className='lesson-cover'
  this.app.pause(true)
  // frmTutlauncher.Form_Load passes the window's top-left to
  // demo32.exe. Its one-pixel frame surrounds a fixed 480x353 client.
  const x=large?429:279,y=large?91:32
  const frame=this.frame=layer(ui.overlay,(x-overlayOrigin.x)/ratio,(y-overlayOrigin.y)/ratio,480/ratio,353/ratio)
  frame.className='trainer fixed-layout'
  ui.tools.inert=ui.controls.inert=true
  this.app.stopHelp()
  this.vars={}
  try{
   const [book]=await Promise.all([
    this.book??readAsset(base+'scenes.json').then(r=>r.json()),
    loadTypeface().catch(()=>{})
   ])
   if(frame!==this.frame)return
   this.book=book
   this.order=Object.keys(book.scenes)
   const {width,height,first}=book.stage
   frame.style.width=width+'px'
   frame.style.height=height+'px'
   // The scene property streams on the disc all select Intro_back.
   if(!this.paper){
    this.paper=new Image()
    this.paper.src=imageURL(base+'images/'+book.bmp[book.flow[first].background]+'.png')
   }
   await this.paper.decode()
   if(frame!==this.frame)return
   frame.style.backgroundImage='url("'+this.paper.src+'")'
   this.go(first)
  }catch(err){
   if(frame===this.frame)notice('Unable to load the Wizard Trainer. Check the disc import.')
   console.error(err)
  }
 }
 go(title){
  const page=this.order.find(k=>k.toLowerCase()===title?.toLowerCase())
  if(!page||!this.frame)return
  this.clear()
  this.page=page
  this.frame.dataset.scene=page
  const nodes=this.book.scenes[page]
  this.items=new Map()
  const labels=this.labels=new LessonLabels(this.items,this.paper)
  this.groups=new Map()
  const {duration,next}=this.book.flow[page]
  for(const n of nodes){
   // A hidden hotspot can be enabled later without showing a graphic.
   const item={...n,visible:!n.hidden,enabled:!n.disabled&&!(n.kind===5&&n.hidden),entered:!n.start}
   this.items.set(n.name.toLowerCase(),item)
   if(n.group){
    const key=n.group.toLowerCase()
    if(!this.groups.has(key))this.groups.set(key,[])
    this.groups.get(key).push(item)
   }
   if([7,8,11].includes(n.kind))continue
   const hot=n.kind===5||n.kind===3
   const [x,y,w,h]=n.box
   let el
   if(hot){
    const caption=captions[n.name.toLowerCase()]||nodes.find(m=>m.kind===2&&m.group===n.group&&Math.abs(m.box[1]-y)<4&&Math.abs(m.box[0]-x)<5)?.text||n.name.replace(/^[HB]_?/i,'').replaceAll('_',' ')
    el=button(this.frame,caption,x,y,()=>this.fire(item,4),null,null,w,h)
    el.removeAttribute('title')
    el.oncontextmenu=e=>{e.preventDefault();this.fire(item,7)}
    el.onpointerenter=()=>this.fire(item,19)
    el.onpointerleave=()=>this.fire(item,20)
   }else el=layer(this.frame,x,y,w,h)
   el.dataset.trainer=n.name
   item.el=el
   if(n.kind===0)arrow(el,n)
   if(n.kind===2&&!lessonText(item)){
    fitText(el,n,nodes)
    if(page==='Contents'){
     const red=[...this.items.values()].find(it=>it!==item&&it.group===n.group&&it.text===n.text)
     if(red){
      item.under=red.el
      red.el.style.fontSize=el.style.fontSize
     }
    }
   }
   if(n.resource){
    const image=highColour&&n.highBitmap||n.bitmap||this.book.bmp[n.resource.toLowerCase()]
    const path='trainer/images/'+image
    const [speed,count]=n.animation||[0,1]
    const [left,top,width,height]=n.blit||[0,0,w,h]
    const img=picture(el,path,left,top,width*count,height)
    item.picture=img
    if(!img.complete)img.addEventListener('load',()=>labels.refresh(),{once:true})
    // 0040AAF0 counts frames from the object's own start time.
    if(count>1)img.animate([{transform:'translateX(0)'},{transform:'translateX(-100%)'}],
      {delay:n.start||0,duration:count*Math.floor(10000/speed),easing:'steps('+count+')',iterations:Infinity})
   }
  }
  this.epoch=performance.now()
  for(const item of this.items.values()){
   this.update(item)
   this.later(item.start,()=>{
    item.entered=true
    this.update(item)
    // DemoShield disables pending reminders once the requested action
    // is completed. They must not interrupt the next spoken instruction.
    if(item.kind===7&&!item.enabled)return
    if(item.kind===8){
     // 0041A980 closes the movie object at its scheduled removal,
     // even when it finished playing on an earlier lesson tick.
     const clip=this.movie(item.resource,item.box[0],item.box[1])
     if(clip)this.waitForMovie(clip,()=>{
      this.later(item.leave-item.start,()=>this.closeMovie(clip))
     })
    }
    this.fire(item,item.condition&&this.vars[item.condition]?17:16)
    if(item.el){
     this.animate(item,true)
     if(item.kind!==5&&item.leave>0&&item.leave<duration){
      this.later(item.leave-(item.start||0),()=>{
       this.animate(item,false)
       this.later(item.finish,()=>{item.visible=false;this.update(item)})
      })
     }
    }
   })
  }
  // Scene property 4 chooses a named destination, the following
  // page or a pause for input at the end of the demonstration.
  if(next)this.later(duration,()=>this.go(next))
 }
 update(item){
  if(!item.el)return
  item.el.hidden=!item.entered||(!item.visible&&item.kind!==5)
  if(item.under)item.under.style.visibility=item.el.hidden?'visible':'hidden'
  if(item.el.tagName==='BUTTON')item.el.disabled=!item.enabled||!item.entered
  if(item.caption||item.picture)this.labels.refresh()
 }
 fire(item,when){
  if([4,7,19,20].includes(when)&&(!item.enabled||!item.entered))return
  const commands=item.events?.[when]
  if(!commands)return
  // The click action at 00438820 paints the AVI over the last
  // presented scene. Home and Zoom reuse a visible picture. The
  // driver, walking and detonator clips open a new TV frame first.
  // The navigation flash and next narration wait for the AVI.
  const at=commands.findIndex(([code])=>code===189)
  if(at<0)return this.run(commands)
  if(this.waiting)return
  this.channels[0]?.pause()
  const before=[],after=[]
  const opensWindow=commands.slice(0,at).some(([code,key])=>code===143&&key.toLowerCase()==='g_window')
  for(const [i,cmd]of commands.entries()){
   if(i===at)continue
   if(i<at&&(cmd[0]===188||opensWindow&&cmd[1]!=='An_next_flash'))before.push(cmd)
   else after.push(cmd)
  }
  this.run(before)
  const clip=this.movie(...commands[at][1])
  if(!clip)return this.run(after)
  this.waitForMovie(clip,()=>{
   this.closeMovie(clip)
   this.run(after)
  })
 }
 run(commands){
  let dest,quit=false
  for(const [code,value,ms] of commands){
   switch(code){
    case 131:case 132:case 133:case 143:{
     const target=this.items.get(value.toLowerCase())
     this.change(target,code===131||code===143?'visible':'enabled',code===143||code===132,ms)
     break
    }
    case 145:{
     const [key,v]=value
     this.vars[key]=Number(v)
     if(key==='Number2(Global)')this.app.wizardGesture(Number(v))
     break
    }
    case 188:this.voice(...value);break
    case 180:case 181:dest=this.order[this.order.indexOf(this.page)+(code===180?1:-1)];break
    case 124:dest=value;break
    case 123:quit=true;break
   }
  }
  if(quit)this.app.panel.show('main')
  else if(dest)this.go(dest)
 }
 // DEMO32 00439420 and 00439550 queue the inverse operation on
 // the scene clock. An unchanged property does not start a new timer.
 change(target,field,value,ms){
  const group=target.kind===11
  if(!group&&target[field]===value)return
  for(const entry of group?this.groups.get(target.group.toLowerCase()):[target]){
   entry[field]=value
   this.update(entry)
  }
  if(ms)this.later(ms,()=>this.change(target,field,!value))
 }
 movie(name,x,y){
  const file=this.book.avi[name.toLowerCase()]
  if(!this.files.has(file))return
  return this.showMovie(file,x,y,false)
 }
 showMovie(file,x,y,controls){
  this.player?.destroy()
  const video=this.player=new Player(this.frame,file,x,y,{controls,muted:!this.app.audio.enabled})
  video.play().catch(err=>{
   if(this.player!==video)return
   if(err.name!=='NotAllowedError')notice('Cannot play this movie.')
   video.onerror?.()
  })
  return video
 }
 voice(name,channel){
  if(!this.app.audio.enabled)return
  this.channels[channel]?.pause()
  const a=new Track(base+this.book.wav[name.toLowerCase()])
  this.channels[channel]=a
  a.play().catch(()=>{})
 }
 movies(){
  this.app.pause(true)
  const p=ui.panel
  picture(p,'BACKGROUND_PDA1_800')
  this.app.panel.back()
  button(p,'Lesson contents',54,17,()=>this.app.panel.show('trainer'),'BUT_800_TUTORMAN')
  const list=layer(p,52,88,196,246)
  list.className='lessons'
  const frame=this.frame=layer(ui.overlay)
  frame.className='backdrop film-gallery'
  const show=i=>{
   this.index=i
   this.showMovie(this.list[i][0]+'.film',0,0,true)
   Array.from(list.children).forEach((el,j)=>el.classList.toggle('current',j===i))
   list.children[i].scrollIntoView({block:'nearest'})
  }
  this.list.forEach(([,title],i)=>{
   const b=button(list,title,null,null,()=>show(i))
   b.textContent=title
  })
  const manual=button(list,'Game manual',null,null,()=>window.open('./art/trainer/manual.pdf','_blank','noopener'))
  manual.textContent='Game manual'
  if(this.list.length)show(this.index)
 }
}
