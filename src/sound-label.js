import {large} from './display.js'
import {add,picture} from './controls.js'

// frmMinifig has only six captions. Preserve the little monochrome
// Windows glyphs at each size, including their different bearings.
// Each number is one row of bits. The first two columns are the left
// margin inside Image1 and the width in pixels.
const small=[
 [7,24,0x878e1c,0x841122,0x842041,0x87a341,0x842141,0x841122,0xf7ce1c],
 [17,4,4,12,4,4,4,4,15],
 [16,5,14,2,2,2,4,8,31],
 [16,5,14,18,2,6,1,17,14],
 [16,5,2,6,10,10,18,31,2],
 [16,5,14,8,14,1,1,18,14]
]
const big=[
 [9,26,0x20f1e1e,0x2082121,0x2082021,0x20f2061,0x2082721,0x2082121,0x2083121,0x3ef9e1e],
 [21,5,12,20,4,4,4,4,4,31],
 [21,4,15,9,1,1,2,4,8,15],
 [21,5,30,18,2,12,2,1,18,30],
 [20,6,6,6,10,18,18,63,2,2],
 [21,5,30,16,16,30,18,1,18,30]
]
export function soundLabel(parent,position,label,slot,wrapped){
 // Image1 and the overlaid Label have no click handlers. Only the
 // category button selects another sound.
 // This is an embedded StdPicture, with all six green bits intact.
 picture(parent,'SOUND_800_SLOT',...position).className='sound-frame'
 const canvas=add(parent,'canvas',...position)
 canvas.width=large?43:34
 canvas.height=large?30:23
 canvas.setAttribute('role','img')
 canvas.setAttribute('aria-label',label+' sound '+(slot||'LEGO'))
 const [x,width,...rows]=(large?big:small)[slot]||small[0]
 // The click handler writes a trailing space on wrapping to LEGO
 // (0058B359). Opening the designer again resets the centered label.
 const left=wrapped&&!slot?x-2:x
 const top=large?10:label==='Random'?8:7
 const context=canvas.getContext('2d')
 for(let y=0;y<rows.length;y++)for(let i=0;i<width;i++){
  if(rows[y]&(1<<(width-1-i)))context.fillRect(left+i,top+y,1,1)
 }
}
