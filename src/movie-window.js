// JUGGLER.EXE moves the MCI control to 640 x 480. Its one-pixel
// frame leaves a 638 x 478 destination. MCI samples the centre of
// each destination pixel, taking the lower source pixel on a tie.
function axis(source,destination){
 return Uint16Array.from({length:destination},(_,i)=>Math.floor(((2*i+1)*source-1)/(2*destination)))
}

export class MovieWindow {
 constructor(ctx,film){
  this.x=axis(film.width,638)
  this.y=axis(film.height,478)
  this.small=ctx.createImageData(film.width,film.height)
  this.large=ctx.createImageData(640,480)
  this.source=new Uint32Array(this.small.data.buffer)
  this.pixels=new Uint32Array(this.large.data.buffer)
  this.width=film.width
  const bytes=this.large.data
  for(let i=0;i<bytes.length;i+=4){
   // The 32-bit MCI window frame is neutral grey. The desktop filter
   // converts it to (156,157,156) in 16-bit mode.
   bytes[i]=bytes[i+1]=bytes[i+2]=158
   bytes[i+3]=255
  }
 }
 paint(ctx,film,frame){
  const {x,y,source,pixels,small,large,width}=this
  film.rgba(frame,small.data)
  for(let row=0;row<y.length;row++){
   const src=y[row]*width
   let out=(row+1)*640+1
   for(let col=0;col<x.length;col++)pixels[out++]=source[src+x[col]]
  }
  ctx.putImageData(large,0,0)
 }
}

// Present the Windows forms, opening films and splash in the same
// colour depth as the viewer. Reapplying the conversion to pixels
// that already came from the 3D surface preserves their values.
export function desktopColours(parent,rgb565){
 const svg=document.createElementNS('http://www.w3.org/2000/svg','svg')
 svg.setAttribute('width','0')
 svg.setAttribute('height','0')
 // Place each value inside its byte interval so both truncating and
 // rounding filter implementations retain the intended 8-bit value.
 const table=(levels,expand)=>Array.from({length:levels+1},(_,n)=>Math.min(1,(expand(n)+.25)/255)).join(' ')
 const five=table(31,n=>8*n+(n>>2))
 const desktop=levels=>rgb565?table(levels,n=>Math.floor(n*255/levels)):five
 const filter=document.createElementNS(svg.namespaceURI,'filter')
 filter.id='desktop-colour'
 filter.setAttribute('color-interpolation-filters','sRGB')
 const transfer=document.createElementNS(svg.namespaceURI,'feComponentTransfer')
 for(const channel of ['R','G','B']){
  const lookup=document.createElementNS(svg.namespaceURI,'feFunc'+channel)
  lookup.setAttribute('type','discrete')
  lookup.setAttribute('tableValues',desktop(channel==='G'?63:31))
  transfer.append(lookup)
 }
 filter.append(transfer)
 svg.append(filter)
 // Classic Windows picture controls expand RGB555 into a 565 desktop,
 // copying the top bit of green to the new low bit. The movies and
 // DirectDraw surface use all six bits from the start.
 if(rgb565){
  const picture=filter.cloneNode(true)
  picture.id='picture-555'
  picture.querySelector('feFuncG').setAttribute('tableValues',five)
  svg.append(picture)
  parent.classList.add('high-colour')
 }
 parent.append(svg)
 parent.style.filter='url(#desktop-colour)'
}
