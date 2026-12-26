// Measurement aid for --frames. Infer the count of VB timer messages
// from the line on the right-hand instrument. A complete turn takes
// about 63 messages. Adjacent screenshots are one second apart at
// most, so the earliest match after the previous count resolves this
// ambiguity. The original panel, mask and needle code remain in use.
import {needle,dial} from '../src/instruments.js'
import {large} from '../src/display.js'

export function measureDeck(side,mask){
 // The PictureBox is drawn through the RGB555 image control even
 // when the 3D desktop has a sixth green bit. Only the dial is
 // searched here. The complete screenshot is compared byte for byte.
 if(mask===0xf8fcf8)mask=0xf8f8f8
 const counts=new Map()
 let last=0
 const work=document.createElement('canvas')
 const ctx=work.getContext('2d',{willReadFrequently:true})
 return function find(d,n,ref){
  if(counts.has(n))return counts.get(n)
  const {canvas}=d.ctx
  const image=canvas.previousElementSibling
  if(!image?.naturalWidth)return
  const rect=canvas.getBoundingClientRect()
  const x=Math.round(rect.x),y=Math.round(rect.y)
  const hand=d.controls.dial3
  const coords=hand.coords.map(v=>large?v/15:Math.floor(v/15*.78))
  const [ox,oy]=coords.map(v=>Math.round(v)-22)
  work.width=canvas.width;work.height=canvas.height
  let angle=0
  for(let i=0;i<=last+63;i++,angle+=.1){
   if(i<last)continue
   ctx.drawImage(image,0,0)
   needle(ctx,hand,i?dial(coords,angle,-20):coords)
   const pixels=new Uint32Array(ctx.getImageData(ox,oy,44,44).data.buffer)
   let match=true
   for(let row=0,k=0;row<44&&match;row++){
    const at=side*(y+oy+row)+x+ox
    for(let j=0;j<44;j++)if((pixels[k++]^ref[at+j])&mask){match=false;break}
   }
   if(!match)continue
   counts.set(n,i)
   last=i
   return i
  }
  counts.set(n,null)
 }
}
