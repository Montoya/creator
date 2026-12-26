import {imageURL} from './resources.js'
import {sliderScale,vbRound} from './percent.js'
import {large,ratio,screen,viewport,overlayOrigin,resource,highColour} from './display.js'
import {promptText} from './lettering.js'
export const $=q=>document.querySelector(q)
const bitmapURL=key=>imageURL('./art/'+key+'.png')
export const art=name=>bitmapURL(resource(name))
export const root=$('main')
export const ui={panel:$('#panel'),frame:$('#frame'),tools:$('#tools'),controls:$('#controls'),overlay:$('#overlay'),canvas:$('#world')}
let bitmapSizes={}
export function layout(sizes={}){
 bitmapSizes=sizes
 root.classList.toggle('large',large)
 root.style.width=screen.width+'px'
 root.style.height=screen.height+'px'
 ui.panel.style.top=screen.panel+'px'
 for(const [el,origin] of [[ui.canvas,viewport],[ui.overlay,overlayOrigin]]){
  el.style.left=origin.x+'px'
  el.style.top=origin.y+'px'
 }
 ui.canvas.style.width=viewport.width+'px'
 ui.canvas.style.height=viewport.height+'px'
 // A mouse release outside the browser need never reach a pressed
 // control. End repeats, grabs and navigation on a focus change as well.
 const captures=new Map()
 window.addEventListener('pointerdown',()=>{formPress=handledClick=null},true)
 root.addEventListener('gotpointercapture',e=>captures.set(e.pointerId,e.target),true)
 document.addEventListener('lostpointercapture',e=>captures.delete(e.pointerId),true)
 window.addEventListener('blur',()=>{
  formPress=handledClick=null
  for(const [id,element] of captures){
   if(!element.hasPointerCapture(id))continue
   element.releasePointerCapture(id)
   element.dispatchEvent(new PointerEvent('pointercancel',{pointerId:id}))
  }
  captures.clear()
 })
}
export function move(el,x,y,w,h){
 const style=el.style
 const factor=large&&!el.closest('.fixed-layout')?ratio:1
 if(x!=null)style.left=Math.round(x*factor)+'px'
 if(y!=null)style.top=Math.round(y*factor)+'px'
 if(w!=null)style.width=Math.round(w*factor)+'px'
 if(h!=null)style.height=Math.round(h*factor)+'px'
 return el
}
export function add(parent,tag,x,y,w,h){
 const el=document.createElement(tag)
 parent.append(el)
 return move(el,x,y,w,h)
}
export const layer=(parent,x=0,y=0,w,h)=>add(parent,'div',x,y,w,h)
export function picture(parent,src,x=0,y=0,w,h){
 const el=add(parent,'img',x,y,w,h)
 sprite(el,src)
 el.draggable=false
 el.alt=''
 return el
}
export function sprite(img,name){
 const key=resource(name)
 const src=bitmapURL(key)
 if(img.getAttribute('src')===src)return
 // An auto-sized button can be zero pixels wide until its image arrives.
 // Use the disc's bitmap dimensions for both new and changing pictures.
 if(img.parentElement?.tagName==='BUTTON'){
  const size=bitmapSizes[key]
  if(size){
   img.width=size[0]
   img.height=size[1]
  }else{
   img.removeAttribute('width')
   img.removeAttribute('height')
  }
 }
 img.src=src
}
export function button(parent,name,x,y,fn,src,help,w,h){
 const b=add(parent,'button',x,y,w,h)
 b.type='button'
 b.title=name
 b.setAttribute('aria-label',name)
 if(help)b.dataset.help=help
 if(fn)b.onclick=fn
 if(src)picture(b,src,0,0,w,h)
 return b
}
// VB5 sends Click on a right or middle release over a form's Image or
// PictureBox. Firefox can deliver both pointer events without an
// auxclick. Match press and release directly so a Wizard query, a
// covered control or a drag off the button cannot trigger a command.
let formPress,handledClick
export function formButton(...args){
 const b=button(...args)
 if(b.onclick)enableFormClicks(b)
 return b
}
function enableFormClicks(b){
 if(b.onauxclick)return
 b.addEventListener('pointerdown',e=>{if(e.button===2||e.button===1||e.ctrlKey)formPress=e})
 b.addEventListener('mousedown',e=>{if(e.button===1)e.preventDefault()})
 b.addEventListener('pointerup',e=>{
  const down=formPress
  formPress=null
  if(!down||down.defaultPrevented||down.target!==e.target||down.pointerId!==e.pointerId||down.button!==e.button||b.disabled)return
  if(e.button===0)handledClick=b
  b.onclick(e)
 })
 // On a Mac, Chromium can omit click after Ctrl + primary press,
 // whereas WebKit sends both contextmenu and click. Deliver the
 // release once, leaving keyboard and scripted clicks alone.
 b.addEventListener('click',e=>{
  if(handledClick!==b||!e.detail)return
  handledClick=null
  e.stopImmediatePropagation()
  e.preventDefault()
 },true)
 b.onauxclick=e=>e.preventDefault()
}

// Display the two OCX end caps and move the source rectangle of the
// center strip. The range input supplies keyboard and assistive access.
export function slider(parent,name,x,y,value,help,{blue=false,onMove,preview,commit,memory,inset=false}={}){
 const scale=sliderScale(blue,large)
 const cap=large?18:14
 const height=(large?30:23)-(blue||inset?1:0)
 const wrap=layer(parent,x,y,(2*cap+scale.width+1)/ratio,height/ratio)
 wrap.className='fixed-layout'
 if(blue||inset)wrap.style.overflow='hidden'
 const stem='SLIDER_'+(blue?'BLUE':'YELLOW')+'_800'
 const clip=layer(wrap,cap,0,scale.width,height)
 clip.style.overflow='hidden'
 const strip=picture(clip,stem)
 const input=add(clip,'input',0,0,scale.width,height)
 Object.assign(input,{type:'range',min:0,max:100,step:1,className:'slider'})
 input.setAttribute('aria-label',name)
 if(help)wrap.dataset.help=help
 let precise,changed=false,sounded=false,drag
 // VB5 resets the movement sound on LostFocus, even if the clip has
 // already ended. All three controls form one focus group.
 wrap.addEventListener('focusout',e=>{
  if(!wrap.contains(e.relatedTarget))sounded=false
 })
 const paint=(percent,pos=scale.toX(percent))=>{
  precise=pos
  input.value=vbRound(percent)
  memory?.set(name,{value:+input.value,pos})
  input.title=name+' '+input.value
  move(strip,-scale.clip(pos),0)
 }
 input.setPercent=percent=>paint(percent)
 const previous=memory?.get(name)
 paint(value,previous?.value===value?previous.pos:undefined)
 const announce=()=>{
  if(!sounded){sounded=true;onMove?.()}
  changed=true
  preview?.(+input.value)
 }
 const update=pos=>{
  const before=input.value
  paint(scale.fromX(pos),pos)
  if(input.value!==before)announce()
 }
 const finish=()=>{
  // A minimum can push the maximum, then return to its initial value.
  // Commit that change too, even though the final percentage is equal.
  if(!changed)return
  changed=false
  commit?.(+input.value)
 }
 input.oninput=()=>{paint(+input.value);announce()}
 input.onchange=finish
 const pointer=e=>update(scale.clamp(vbRound(relative(e,input)[0]*scale.width)))
 input.onpointerdown=e=>{
  if(e.button!==0)return
  e.preventDefault()
  input.focus({preventScroll:true})
  drag=e.pointerId
  input.setPointerCapture(drag)
 }
 // Both picSlider_Click handlers raise the control event only. The
 // position is assigned in MouseMove with Button = vbLeftButton.
 input.onpointermove=e=>{if(e.pointerId===drag&&e.buttons===1)pointer(e)}
 input.onlostpointercapture=input.onpointercancel=e=>{
  if(e.pointerId===drag){drag=null;finish()}
 }
 for(const dir of [-1,1]){
  const left=dir===-1
  const b=button(wrap,(left?'Decrease ':'Increase ')+name,left?0:cap+scale.width,0,null,stem+(left?'_L':'_R'),help)
  // Timer1 advances one pixel per dispatch. Its requested interval
  // of 1 ms is shorter than the VB event loop can service. Two holds
  // in the desktop capture moved 38 and 72 pixels in 3.1 and 5.1 s.
  // Keep a tap useful even when released before the first timeout.
  repeat(b,e=>{
   update(scale.clamp(precise+dir))
   if(e.type==='click')finish()
  },()=>input.focus({preventScroll:true}),finish,75)
 }
 return input
}
export function relative(e,el=e.currentTarget){
 const r=el.getBoundingClientRect()
 return [(e.clientX-r.left)/r.width,(e.clientY-r.top)/r.height]
}
export function repeat(button,fn,start,finish,delay=50,firstDelay=delay,pressDelay=0){
 let timer
 function end(){
  if(timer!=null){clearTimeout(timer);timer=null;finish?.()}
 }
 button.onpointerdown=e=>{
  end()
  button.setPointerCapture(e.pointerId)
  start?.(e)
  let next=firstDelay
  const tick=()=>{
   if(!button.isConnected)return end()
   fn(e)
   if(timer!=null)timer=setTimeout(tick,next)
   next=delay
  }
  if(pressDelay)timer=setTimeout(tick,pressDelay)
  else{
   timer=0
   tick()
  }
 }
 button.onpointerup=button.onlostpointercapture=button.onpointercancel=end
 button.onclick=e=>{if(!e.detail)fn(e)}
 return button
}
export function animate(el,stem,timing,rest,start,done){
 clearInterval(el.anim)
 let i=0
 const {frames,ms}=timing
 // frmButsEd sets Tag to zero on click. The first timer tick invokes
 // the command and shows frame index 1. A final tick resets the LED.
 if(start)el.dataset.pending=''
 el.anim=setInterval(()=>{
  if(!el.isConnected||i>=frames.length){
   clearInterval(el.anim)
   delete el.anim
   delete el.dataset.pending
   if(el.isConnected){
    sprite(el,rest())
    done()
   }
   return
  }
  if(i===0){
   delete el.dataset.pending
   start?.()
  }
  sprite(el,stem+frames[i++])
 },ms)
}
let hide
export function notice(msg,duration=2200){
 const el=$('output')
 clearTimeout(hide)
 el.hidden=!msg
 el.textContent=msg
 hide=setTimeout(()=>el.hidden=true,duration)
}
export const resize=()=>document.documentElement.style.setProperty('--scale',Math.min(innerWidth/screen.width,innerHeight/screen.height))
// frmExit and frmError are independent modeless VB forms. The viewer
// and the other controls keep accepting input while either is open.
function problemForm(){
 let form=$('#website-error')
 if(!form){
  form=$('#confirmation').cloneNode(true)
  form.removeAttribute('open')
  form.id='website-error'
  form.querySelector('p').id='error-reason'
  form.setAttribute('aria-labelledby','error-reason')
  form.classList.add('problem')
  document.body.append(form)
 }
 return form
}
export function confirmation(message,accept,decline,stopHelp){
 const problem=!!stopHelp
 const form=problem?problemForm():$('#confirmation')
 // Viz_BeforeFirstFrame moves both preloaded dialogs. OK unloads
 // frmError. On a later load, ErrorMode is already 2, so Form_Load
 // hides the Exit image and centres both axes using the screen width.
 const reloaded=problem&&form.hasAttribute('data-unloaded')
 const centre=(screen.width-260)/2
 const [left,top]=reloaded?[centre,centre]:problem?(large?[524,123]:[380,73]):(large?[529,125]:[386,76])
 const x=left+(reloaded?130:125)-screen.width/2
 const y=top+(reloaded?104:100)-screen.height/2
 form.style.transform='scale(var(--scale,1)) translate('+x+'px,'+y+'px)'
 form.classList.toggle('high-colour',highColour)
 promptText(form.querySelector('p'),message,problem)
 const [no,yes]=form.querySelectorAll('button')
 no.hidden=reloaded
 no.setAttribute('aria-label',problem?'Exit':'Cancel')
 form.onclick=problem?e=>{if(!e.target.closest('button'))stopHelp()}:null
 const finish=ok=>{
  form.close()
  if(problem)form.setAttribute('data-unloaded','')
  if(ok)accept()
  else decline?.()
 }
 no.onclick=()=>finish(false)
 yes.onclick=()=>finish(true)
 enableFormClicks(no)
 enableFormClicks(yes)
 form.oncontextmenu=e=>e.preventDefault()
 form.oncancel=e=>e.preventDefault()
 if(!form.open)form.show()
 // A second Show on an already visible form brings it to the front.
 for(const alert of document.querySelectorAll('.game-alert'))alert.style.zIndex=alert===form?'2':'1'
}
export function modal(title,lines,buttons,rows=[]){
 const menu=$('#menu')
 menu.replaceChildren()
 add(menu,'h1').textContent=title
 for(const line of lines)add(menu,'p').textContent=line
 function actionButton(parent,[label,action]){
  const b=add(parent,'button')
  b.textContent=label
  b.onclick=()=>{menu.close();action?.()}
 }
 for(const [label,actions]of rows){
  const row=add(menu,'div')
  row.className='sound-row'
  const name=add(row,'span')
  name.title=name.textContent=label
  for(const action of actions)actionButton(row,action)
 }
 for(const entry of buttons)actionButton(menu,entry)
 menu.showModal()
}
