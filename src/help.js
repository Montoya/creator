import {screen} from './display.js'
import {root} from './controls.js'

// Module 005B06B6 calls WinHelpA with HELP_CONTEXTPOPUP and the same
// context number it subsequently uses to open the spoken WAV.
export function contextHelp({help,controls},cancel){
 const [portraitX,portraitY,portraitW,portraitH]=controls[screen.width].frmWiz.Wizard
 let popup
 function hide(){
  popup?.remove()
  popup=null
 }
 function show(id,event){
  hide()
  const text=help?.topics[id]
  if(!text)return
  const tip=popup=document.createElement('div')
  tip.className='context-help'
  tip.setAttribute('role','status')
  tip.dataset.topic=id
  tip.style.color=help.color
  tip.style.fontFamily=help.font+', Arial, sans-serif'
  tip.style.fontSize=help.points+'pt'
  tip.textContent=text
  root.append(tip)
  const rect=root.getBoundingClientRect()
  const target=event.target.getBoundingClientRect()
  const keyboard=event.type==='click'&&!event.detail&&!event.clientX&&!event.clientY
  const x=keyboard?target.left+target.width/2:event.clientX
  const y=keyboard?target.top+target.height/2:event.clientY
  const left=(x-rect.left)*screen.width/rect.width
  const top=(y-rect.top)*screen.height/rect.height
  const w=tip.offsetWidth,h=tip.offsetHeight
  // Keep the speaker visible. The host OS normally chooses the
  // balloon's position. Use native screen pixels for the browser.
  const y0=Math.max(6,top+h+32<screen.height?top+22:top-h-12)
  const edge=y0<portraitY+portraitH+8?portraitX+portraitW+12:6
  tip.style.left=Math.round(Math.max(edge,Math.min(screen.width-w-10,left-w/2)))+'px'
  tip.style.top=Math.round(y0)+'px'
 }
 document.addEventListener('pointerdown',hide,true)
 document.addEventListener('keydown',e=>{
  if(!popup)return
  hide()
  if(e.key==='Escape'){cancel?.();e.preventDefault();e.stopPropagation()}
 },true)
 window.addEventListener('blur',hide)
 return {show,hide}
}
