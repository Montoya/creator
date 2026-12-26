// VISIMG writes an indexed, bottom-up DIB. The catalogue also has
// uncompressed pictures, including three with 24-bit colour. Decode
// only the small pictures that can go into a Creator shelf slot.
function check(ok){
 if(!ok)throw Error('Choose the matching Creator preview picture.')
}

export function previewPixels(bytes){
 check(bytes.length>=54&&bytes[0]===66&&bytes[1]===77)
 const d=new DataView(bytes.buffer,bytes.byteOffset,bytes.byteLength)
 const u16=p=>d.getUint16(p,true),u32=p=>d.getUint32(p,true)
 const width=u32(18),height=u32(22),bits=u16(28),compression=u32(30)
 const start=u32(10),palette=14+u32(14)
 check((width===97||width===98)&&(height===68||height===71))
 check(u16(26)===1&&palette>=54&&palette<=start&&start<bytes.length)
 check((bits===8||bits===24)&&(!compression||compression===1&&bits===8))
 const rgba=new Uint8ClampedArray(width*height*4)
 const stride=((width*(bits/8)+3)&~3)
 const colours=u32(46)||256
 if(bits===8)check(colours<=256&&palette+4*colours<=start)
 let p=start
 const indices=new Uint8Array(stride*height)
 if(compression){
  // Runs include the two padding pixels at the right of a saved
  // 98-pixel image. Literal packets have independent word padding.
  let x=0,y=0
  for(;;){
   check(p+2<=bytes.length)
   const n=bytes[p++],v=bytes[p++]
   if(!n&&v===1)break
   if(!n&&v===0){
    check(++y<=height)
    x=0
    continue
   }
   if(!n&&v===2){
    check(p+2<=bytes.length)
    x+=bytes[p++];y+=bytes[p++]
    check(x<=stride&&y<height)
    continue
   }
   const count=n||v,i=y*stride+x
   check(y<height&&x+count<=stride)
   if(n)indices.fill(v,i,i+n)
   else{
    check(p+count<=bytes.length)
    indices.set(bytes.subarray(p,p+count),i)
    p+=count+(count&1)
   }
   x+=count
  }
 }else check(start+stride*height<=bytes.length)
 for(let y=0;y<height;y++)for(let x=0;x<width;x++){
  const row=(height-1-y)*stride
  let from=start+row+3*x
  if(bits===8){
   const index=compression?indices[row+x]:bytes[start+row+x]
   check(index<colours)
   from=palette+4*index
  }
  const to=4*(y*width+x)
  rgba[to]=bytes[from+2]
  rgba[to+1]=bytes[from+1]
  rgba[to+2]=bytes[from]
  rgba[to+3]=255
 }
 return {width,height,rgba}
}

export function importPicture(bytes){
 const {width,height,rgba}=previewPixels(bytes)
 const canvas=document.createElement('canvas')
 canvas.width=width
 canvas.height=height
 canvas.getContext('2d').putImageData(new ImageData(rgba,width,height),0,0)
 return canvas.toDataURL()
}
