import {screen,highColour,rgb565,ratio} from './display.js'
import {layer,formButton,add} from './controls.js'

// MS Sans Serif bold, used only by frmPDAEditmain.legomedia. Each
// Label1 caption uses the same raster strike in both desktop layouts.
// A glyph starts with its advance, then one bit mask per row of ink.
const letters={
 '0':[10,120,204,204,390,390,390,390,390,390,204,204,120],
 '1':[10,48,240,48,48,48,48,48,48,48,48,48,48],
 '4':[10,28,28,60,60,108,108,204,204,396,510,12,12],
 '5':[10,510,384,384,384,504,460,390,6,390,390,204,120],
 '7':[10,510,6,12,12,24,24,48,48,96,96,192,192],
 '8':[10,120,204,390,390,204,120,204,390,390,390,204,120],
 '9':[10,120,204,390,390,390,390,206,126,6,390,204,120],
 ' ':[5],
 ',':[5,0,0,0,0,0,0,0,0,0,0,0,6,12],
 '.':[5,0,0,0,0,0,0,0,0,0,0,0,6],
 'A':[12,96,96,240,240,408,408,780,1020,1542,1542,3075,3075],
 'C':[12,252,390,771,1536,1536,1536,1536,1536,1536,771,390,252],
 'D':[13,2032,1560,1548,1542,1542,1542,1542,1542,1542,1548,1560,2032],
 'E':[12,1022,768,768,768,768,1016,768,768,768,768,768,1022],
 'F':[11,511,384,384,384,384,508,384,384,384,384,384,384],
 'G':[14,496,792,1548,3078,3072,3072,3072,3134,3078,1550,798,502],
 'H':[13,1548,1548,1548,1548,1548,2044,1548,1548,1548,1548,1548,1548],
 'I':[6,12,12,12,12,12,12,12,12,12,12,12,12],
 'L':[10,192,192,192,192,192,192,192,192,192,192,192,255],
 'M':[14,3084,3084,3612,3612,3900,3900,3564,3564,3276,3276,3084,3084],
 'N':[12,780,908,908,972,972,876,876,828,828,796,796,780],
 'O':[13,496,792,1548,3078,3078,3078,3078,3078,3078,1548,792,496],
 'P':[11,508,390,387,387,387,390,508,384,384,384,384,384],
 'R':[13,2032,1560,1548,1548,1548,1560,2032,1560,1548,1548,1548,1542],
 'S':[12,504,780,1542,1536,768,504,12,6,6,1542,780,504],
 'T':[10,1023,48,48,48,48,48,48,48,48,48,48,48],
 'V':[12,3075,3075,1542,1542,780,780,408,408,240,240,96,96],
 'Y':[12,3075,1542,780,408,240,96,96,96,96,96,96,96],
 'b':[10,384,384,384,504,460,390,390,390,390,390,460,504],
 'e':[10,0,0,0,120,204,390,510,384,384,390,204,120],
 'm':[14,0,0,0,7992,7660,6342,6342,6342,6342,6342,6342,6342],
 'p':[10,0,0,0,504,460,390,390,390,390,390,460,504,384,384,384,384],
 'r':[6,0,0,0,31,28,24,24,24,24,24,24,24],
 't':[6,0,12,12,63,12,12,12,12,12,12,12,7]
}

const width=text=>Array.from(text).reduce((w,ch)=>w+letters[ch][0],0)
function label(ctx,text,left,top,w){
 // VB keeps trailing spaces on a wrapped line, including the two
 // spaces after OF. The date can overhang the left edge by one pixel.
 let line=''
 function draw(){
  let x=left+Math.floor((w-width(line))/2)
  for(const ch of line){
   const [advance,...rows]=letters[ch]
   for(let i=0;i<rows.length;i++){
    for(let j=0;j<advance;j++){
     if(rows[i]&(1<<(advance-j-1)))ctx.fillRect(x+j,top+4+i,1,1)
    }
   }
   x+=advance
  }
  top+=20
  line=''
 }
 for(const word of text.match(/\S+ */g)){
  if(line&&width(line+word.trimEnd())>w+1)draw()
  line+=word
 }
 draw()
}

export function showVersion(panel,parent){
 const {controls,version}=panel.app.timers
 const form=controls[screen.width].frmPDAEditmain
 const [left,top,w,h]=form.legomedia
 const [,,pw,ph]=form.Warepane
 const box=layer(parent,left/ratio,top/ratio,Math.min(w,pw-left)/ratio,Math.min(h,ph-top)/ratio)
 box.className='fixed-layout version-panel'
 box.style.overflow='hidden'
 box.setAttribute('role','group')
 box.setAttribute('aria-label','LEGO Media')
 box.onwheel=e=>{e.preventDefault();e.stopPropagation()}
 const canvas=add(box,'canvas',0,0)
 canvas.width=w
 canvas.height=h
 canvas.setAttribute('aria-hidden','true')
 const ctx=canvas.getContext('2d')
 const rect=(colour,x,y,width,height)=>{
  ctx.fillStyle=colour
  ctx.fillRect(x,y,width,height)
 }
 const grey=highColour?(rgb565?'#a4a5a4':'#a4a4a4'):'#a6a6a6'
 rect('red',0,0,w,h)
 rect('white',0,5,w,h-5)
 rect(grey,0,5,w-1,h-6)
 rect('white',1,6,w-3,h-8)
 rect('red',2,7,w-4,h-9)
 ctx.fillStyle='white'
 const dismiss=()=>{
  panel.versionVisible=false
  box.remove()
 }
 // Label1_Click hides the frame. The empty space and Escape leave it open.
 for(const [key,text]of Object.entries(version)){
  const [x,y,width,height]=form[key]
  const child=formButton(box,text,x-left,y-top,dismiss,null,null,width,height)
  child.removeAttribute('title')
  label(ctx,text,x-left,y-top,width)
 }
}
