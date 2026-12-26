import {readAsset} from './resources.js'
import {rgb565,highColour} from './display.js'

// frmExit and frmError use HoratioDMed labels. Retain the actual string in the
// document. Draw with integer glyph advances so layout doesn't depend
// on the host's font hinting or subpixel rendering.
let fonts

// Load the actual CD face for CSS labels as well as the integer
// glyphs below. Some browsers defer matching a shorthand font until
// an element using it has been laid out.
export async function loadTypeface(){
 const face=Array.from(document.fonts).find(f=>f.family==='HoratioDMed')
 if(face)return face.load()
 return document.fonts.load('19px HoratioDMed')
}

export async function loadLetters(){
 const response=await readAsset('./art/letters.json')
 if(response.ok)fonts=await response.json()
}

function wrap(letters,text,width){
 const measure=s=>Array.from(s).reduce((n,ch)=>n+letters[ch][0],0)
 const lines=[]
 let line=''
 for(const word of text.split(' ')){
  const next=line?line+' '+word:word
  if(line&&measure(next)>width){
   lines.push(line)
   line=word
  }else line=next
 }
 lines.push(line)
 return lines
}

export function promptText(label,text,problem=false){
 label.textContent=text
 const face=fonts?.[problem?8:'dialog']
 const letters=face?.letters
 if(!letters||Array.from(text).some(ch=>!letters[ch]))return
 const canvas=document.createElement('canvas')
 canvas.setAttribute('aria-hidden','true')
 // frmExit.lblReason at 004250da, 2625 x 1170 twips at 96 dpi.
 canvas.width=175
 canvas.height=78
 const ctx=canvas.getContext('2d')
 // At 8 pt the o in "Cannot" overlaps the t. GDI blends the
 // second glyph with the ink already written to the white label.
 const img=ctx.createImageData(canvas.width,canvas.height)
 const pixels=img.data
 pixels.fill(255)
 const rgb=[table(0),table(0,6),table(128)]
 let y=0
 for(const line of wrap(letters,text,canvas.width)){
  let x=0
  for(const ch of line){
   const [advance,left,top,w,digits]=letters[ch]
   for(let i=0;i<digits.length;i++){
    const value=parseInt(digits[i],16)
    if(!value)continue
    const u=x+left+i%w,v=y+top+Math.floor(i/w)
    if(u<0||u>=canvas.width||v<0||v>=canvas.height)continue
    const offset=4*(v*canvas.width+u)
    for(let j=0;j<3;j++)pixels[offset+j]=rgb[j][256*value+pixels[offset+j]]
   }
   x+=advance
  }
  y+=face.height
 }
 ctx.putImageData(img,0,0)
 label.append(canvas)
}

// DemoShield draws each text object in order with a transparent
// background. For instance, Contents has red letters underneath the
// white ones. The blended pixels on the edges depend on both labels.
const light=[0,104,124,140,154,167,178,189,199,208,217,225,233,240,248,255]
const dark=[255,240,233,225,217,208,199,189,178,167,154,140,124,104,77,0]
const blends=new Map()
export function table(ink,bits=5){
 const key=ink+bits*256
 if(blends.has(key))return blends.get(key)
 const channel=c=>!highColour?c:rgb565&&bits===6?(c&252)+(c>>6):(c&248)+(c>>5)
 const data=new Uint8Array(4096)
 const colour=channel(ink)
 for(let i=0;i<16;i++){
  const lo=Math.floor(colour*light[i]/255)
  const hi=colour+Math.floor((255-colour)*dark[i]/255)
  for(let n=0;n<256;n++){
   const b=channel(n)
   const c=b===colour?b:b>colour?
    colour+Math.floor((b-colour)*(hi-colour)/(255-colour)):
    colour-Math.floor((colour-b)*(colour-lo)/colour)
   data[i*256+n]=channel(c)
  }
 }
 blends.set(key,data)
 return data
}

export function lessonText(item){
 const face=fonts?.[item.font+(item.bold?'b':'')]
 if(!face)return false
 const {letters,height}=face
 const [,top,width,h]=item.box
 const text=item.text.replaceAll('\r','')
 if(Array.from(text).some(ch=>ch!=='\n'&&!letters[ch]))return false
 const lines=text.split('\n').flatMap(s=>wrap(letters,s,width))
 const canvas=document.createElement('canvas')
 canvas.width=width
 canvas.height=Math.min(353-top,Math.max(h,lines.length*height))
 canvas.textContent=text
 canvas.setAttribute('role','img')
 canvas.setAttribute('aria-label',text)
 item.el.style.height=canvas.height+'px'
 item.el.append(canvas)
 const rgb=[1,3,5].map(i=>table(parseInt(item.colour.slice(i,i+2),16)))
 const dots=[]
 for(const [row,line]of lines.entries()){
  const advance=Array.from(line).reduce((n,c)=>n+letters[c][0],0)
  let x=item.align===2?Math.floor((width-advance)/2):0
  for(const ch of line){
   const [dx,left,y,w,digits]=letters[ch]
   for(let i=0;i<digits.length;i++){
    const value=parseInt(digits[i],16)
    if(!value)continue
    const u=x+left+i%w,v=height*row+y+Math.floor(i/w)
    if(u>=0&&u<width&&v>=0&&v<canvas.height)dots.push(4*(v*width+u),256*value)
   }
   x+=dx
  }
 }
 item.caption={canvas,rgb,dots}
 return true
}

// A page needs just one composite when its pictures load, when a
// lesson event reveals a caption or when the pointer changes a topic.
// Leave all buttons, scene transitions and movies in their own layers.
export class LessonLabels{
 constructor(items,backdrop){
  this.items=items
  this.backdrop=backdrop
 }
 refresh(){
  if(this.pending||!fonts)return
  this.pending=true
  queueMicrotask(()=>{
   this.pending=false
   if(this.items&&this.backdrop.naturalWidth)this.paint()
  })
 }
 paint(){
  const surface=document.createElement('canvas')
  surface.width=480;surface.height=353
  const ctx=surface.getContext('2d',{willReadFrequently:true})
  ctx.drawImage(this.backdrop,0,0)
  for(const item of this.items.values()){
   if(!item.el||item.el.hidden)continue
   const [x,y,w,h]=item.box
   if(item.picture?.naturalWidth){
    const [dx,dy,width,height]=item.blit||[0,0,w,h]
    ctx.drawImage(item.picture,0,0,width,height,x+dx,y+dy,width,height)
   }
   if(!item.caption)continue
   const {canvas,rgb,dots}=item.caption
   const target=canvas.getContext('2d')
   const ink=target.createImageData(canvas.width,canvas.height)
   const pixels=ctx.getImageData(x,y,canvas.width,canvas.height).data
   for(let i=0;i<dots.length;i+=2){
    const at=dots[i],offset=dots[i+1]
    for(let c=0;c<3;c++){
     ink.data[at+c]=pixels[at+c]=rgb[c][offset+pixels[at+c]]
    }
    ink.data[at+3]=255
   }
   target.putImageData(ink,0,0)
   ctx.drawImage(canvas,x,y)
  }
 }
}
