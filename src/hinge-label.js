import {add} from './controls.js'
import {px} from './display.js'

// The four frmHinge labels share a GDI font at both resolutions.
// Bearings, advances and 4-bit coverage of the 15 letters used by
// messages 101–104, recovered from the CD game's English form.
// The desktop filter applies the additional RGB565 conversion.
const intensity=[0,104,124,140,154,167,178,189,199,208,217,225,233,240,248,255]
const alphabet={
 a:[0,11,5,'0019efc400/02ffffff90/0dfa105ff3/3fd00007f9/5fa00003fb/3fd00006fb/0efa105ffc/03fffffffc/001afeb7fc'],
 d:[0,11,0,'00000003fc/00000003fc/00000003fc/00000003fc/00000003fc/0019eeb7fc/02fffffffc/0dfa105ffc/3fd00007fb/5fa00003fb/4fd00007f9/0efa105ff4/03ffffff90/001aefc500'],
 e:[0,10,5,'001aefc500/03ffffff90/0ef6003cf4/3ffffffff8/5fffffffd2/4fe0000000/0efb105ff1/02ffffff70/001aefc400'],
 g:[0,11,5,'001aefc400/03ffffff70/0efa105ff2/4fd00007f8/5fa00003fb/3fd00006fc/0dfa105ffc/03fffffffc/001aefc8fc/00000003fc/09f60006fa/05fe303ef6/00bfffffc0/0006dfd700'],
 i:[1,4,2,'be3/be3/000/cf3/cf3/cf3/cf3/cf3/cf3/cf3/cf3/cf3'],
 l:[1,4,0,'cf3/cf3/cf3/cf3/cf3/cf3/cf3/cf3/cf3/cf3/cf3/cf3/cf3/cf3'],
 m:[1,13,5,'07efb5bfe70/6fffffffff7/cf60cfd05fe/ef107f800ff/ef107f800ff/ef107f800ff/ef107f800ff/ef107f800ff/ef107f800ff'],
 n:[1,10,5,'02bfe900/1fffffd0/afb02ef6/df3007f9/ef1006fa/ef1005fa/ef1005fa/ef1005fa/ef1005fa'],
 o:[0,10,5,'0019efc500/02ffffff90/0efa105ff5/4fd00006fb/5fa00002fd/4fd00006fb/0efa105ff5/03ffffff90/001aefc500'],
 p:[1,11,5,'007dfd700/0dfffffc0/9fd203df9/ff10002ff/ff00000ff/ff10002ff/ffd203df8/fffffffc0/ff6cfd700/ff0000000/ff0000000/ff0000000/ff0000000/ff0000000'],
 r:[1,6,5,'04cf/3fff/bfa0/df20/ef10/ef10/ef10/ef10/ef10'],
 s:[0,8,5,'01aefd3/0effff4/2fd0010/0ff6100/04dffc1/00029fa/03004fd/1fffff7/0cefd70'],
 t:[0,6,2,'07f800/07f800/07f800/fffff6/fffff6/07f800/07f800/07f800/07f800/05fd10/00eff6/001bf6'],
 u:[1,10,5,'ef1005fa/ef1005fa/ef1005fa/ef1005fa/ef1006fa/df3007f9/bfb02df5/2fffffd0/02bfe900'],
 x:[0,8,5,'9f902ff1/0ff2bf80/07fdfe00/00dff600/008ff000/00eff900/08faff20/1ff07fb0/af900ef4'],
 ' ':[0,5,0,'']
}

export function hingeLabel(panel,rect,caption){
 const letters=Array.from(caption,c=>alphabet[c])
 if(letters.some(c=>!c)){
  const label=add(panel,'strong',...rect)
  label.className='designer-label'
  label.textContent=caption
  return
 }
 const canvas=add(panel,'canvas',...rect)
 canvas.width=px(rect[2])
 canvas.height=px(rect[3])
 canvas.setAttribute('role','img')
 canvas.setAttribute('aria-label',caption)
 const ctx=canvas.getContext('2d')
 let x=Math.floor((canvas.width-letters.reduce((w,c)=>w+c[1],0))/2)
 for(const [left,advance,top,bitmap] of letters){
  let y=5+top
  for(const row of bitmap.split('/')){
   let i=x+left
   for(const digit of row){
    const value=intensity[parseInt(digit,16)]
    if(value){
     ctx.fillStyle='rgb('+value+','+value+','+value+')'
     ctx.fillRect(i,y,1,1)
    }
    i++
   }
   y++
  }
  x+=advance
 }
}
