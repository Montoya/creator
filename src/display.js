// Like the VB form loader, choose a layout once at startup. Coordinates
// passed to controls are in 800-mode units. Convert at the DOM boundary
// so the original pixel sizes survive and only the final screen scales.
const display=new URLSearchParams(typeof window==='undefined'?'':window.location?.search)
const requested=display.get('resolution')
export const rgb565=display.get('depth')==='16'
export const highColour=rgb565||display.get('depth')==='15'
export const indexed=display.get('depth')==='8'
// Module startup at 005AE1B5 and 005AE1C0 tests both dimensions
// in device-independent pixels. The browser viewport is the game window.
export function largeLayout(width,height,choice){
 return choice==='1024'||choice!=='800'&&width>=1024&&height>=768
}
export const large=largeLayout(globalThis.innerWidth,globalThis.innerHeight,requested)
export const ratio=large?1.28:1
export const px=n=>Math.round(n*ratio)
export const units=(small,big)=>large?big/ratio:small
export const screen=large?{width:1024,height:768,panel:180}:{width:800,height:600,panel:140}
// The VB artwork and the child window have different origins. Preserve
// the one-pixel frame around the Superscape client area. The smaller
// form has no additional inset at the left edge.
export const overlayOrigin=large?{x:362,y:40}:{x:283,y:31}
export const viewport=large?{x:363,y:41,width:608,height:453}:{x:283,y:32,width:475,height:354}

// Form_Load moves controls in their own coordinate systems before the
// parent forms are assembled. Positions in #panel are panel-relative,
// while the tool strip and navigation buttons share the full screen.
export function formControls(app,owner){
 const boxes=app.timers.controls[screen.width][owner]
 const left=owner==='frmViz'?(large?350:273):0
 const top=owner==='frmButsEd'?(large?639:499):0
 const rect=name=>{
  const [x,y,w,h]=boxes[name]
  return [(x+left)/ratio,(y+top)/ratio,w/ratio,h/ratio]
 }
 return {
  rect,
  xy:name=>rect(name).slice(0,2),
  size:name=>rect(name).slice(2),
 }
}

// MouseX and MouseY return integer viewport pixels. Quantise each
// endpoint before subtracting, including on a scaled or resized form.
export function mousePixels(view,event,rect=view.canvas.getBoundingClientRect()){
 const {width,height}=view.viewport||viewport
 return [Math.floor((event.clientX-rect.left)*width/rect.width),Math.floor((event.clientY-rect.top)*height/rect.height)]
}

const alternate={
 BUT_800_MINIPLAY:'PDA_1024_MINIPLAY',
 BUT_800_MINIBUILD:'PDA_1024_MINIBUILD',
 BUT_800_MINIFIG:'BUT_1024_WARE_MINIFIG',
 BUT_800_MINIFIG_ON:'BUT_1024_WARE_MINIFIG_ON',
 BUT_800_TOPICDN:'WARE_1024_TOPICDN',
 bgbuild800:'bgbuild1024',bgplay800:'bgplay1024',
 views2:'views1'
}
export const resource=name=>large?(alternate[name]||name.replace('_800','_1024')):name
