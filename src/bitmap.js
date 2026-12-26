import {fadeColours} from './palette.js'
import {lib} from './data.js'
import {Script} from './scl.js'
import {indexed} from './display.js'

// SCL 1124 derives the two names from one date and probes for a matching
// .BMP. Its file handles are confined to a set of names in this session.
export function nativeNames(mode,now=new Date(),existing=new Set()){
 const paths={SavePic:''}
 const vm=new Script('filename',{
  me:1124,objects:{1124:paths},
  date(d,m,y){d.write(now.getDate());m.write(now.getMonth()+1);y.write(now.getFullYear()-1900)},
  time(h,m,s){h.write(now.getHours());m.write(now.getMinutes());s.write(now.getSeconds())},
  fopen:name=>existing.has(name.read())?1:-1,
  fclose:()=>0
 })
 vm.locals[0]=mode
 vm.run()
 if(!paths.SavePic)throw Error('Cannot determine a free file name.')
 return {picture:paths.SavePic,save:paths.SaveStruct||paths.SaveWorld}
}

// SavePic (10013b60 and 10013d10) converts the view to an indexed
// Windows DIB. The 98 x 68 world thumbnails use bottom-up BI_RLE8 with
// each scanline padded to a multiple of four before run encoding.
export function bitmap(width,height,pixels,palette){
 const stride=(width+3)&~3
 const start=54+256*4
 const result=new Uint8Array(start+height*(stride*2+2)+2)
 let p=start
 const row=new Uint8Array(stride)
 const literal=(x,n)=>{
  if(n<3){
   for(let i=0;i<n;i++){result[p++]=1;result[p++]=row[x+i]}
  }else{
   result[p++]=0
   result[p++]=n
   result.set(row.subarray(x,x+n),p)
   p+=n+(n&1)
  }
 }
 for(let y=height-1;y>=0;y--){
  row.set(pixels.subarray(y*width,(y+1)*width))
  let x=0
  // VISIMG 416B80 measures runs within fixed blocks of 255 bytes,
  // including row padding. Even a repeating colour starts a new run
  // at each boundary.
  while(x<stride){
   const end=Math.min(x+255,stride)
   while(x<end){
    const left=x
    if(x+1<end&&row[x]===row[x+1]){
     while(x<end&&row[x]===row[left])x++
     result[p++]=x-left;result[p++]=row[left]
    }else{
     do{x++}while(x<end&&(x+1===end||row[x]!==row[x+1]))
     literal(left,x-left)
    }
   }
  }
  result[p++]=0;result[p++]=0
 }
 result[p++]=0;result[p++]=1
 const view=new DataView(result.buffer)
 const dword=(at,value)=>view.setUint32(at,value,true)
 result[0]=66;result[1]=77
 dword(2,p);dword(10,start);dword(14,40)
 dword(18,width);dword(22,height)
 result[26]=1;result[28]=8
 dword(30,1);dword(34,p-start);dword(46,256);dword(50,256)
 for(let i=0;i<256;i++)dword(54+4*i,palette[i])
 return result.slice(0,p)
}

// CAD 10013b60 uses BitBlt into an eight-bit DIB. The 16- and 32-bit
// GDI runs both use the centres of 5-bit RGB cells, including green.
// Ties and duplicate entries keep the first matching palette index.
export function paletteIndices(data,palette,cube){
 const matches=new Map()
 const pixels=new Uint8Array(data.length/4)
 for(let i=0;i<pixels.length;i++){
  const rgb=data[4*i]<<16|data[4*i+1]<<8|data[4*i+2]
  const pixel=cube?(rgb&0xf8f8f8)|0x040404:rgb
  let index=matches.get(pixel)
  if(index==null){
   const r=pixel>>16,g=pixel>>8&255,b=pixel&255
   let nearest=Infinity
   for(let j=0;j<256;j++){
    const rgb=palette[j]
    const d=(r-(rgb>>16))**2+(g-(rgb>>8&255))**2+(b-(rgb&255))**2
    if(d<nearest){nearest=d;index=j}
   }
   matches.set(pixel,index)
  }
  pixels[i]=index
 }
 return pixels
}

export function photoBitmap(canvas,bank=0){
 const {width,height}=canvas
 const data=canvas.getContext('2d').getImageData(0,0,width,height).data
 const palette=fadeColours(lib.palettes,bank)
 return bitmap(width,height,paletteIndices(data,palette,!indexed),palette)
}

// Use the same reduced palette for local My Toy Box cards as for a
// paired Windows save. PNG keeps the card readable in every browser.
export function shelfPicture(canvas,bank=0){
 const context=canvas.getContext('2d')
 const image=context.getImageData(0,0,canvas.width,canvas.height)
 const {data}=image
 const palette=fadeColours(lib.palettes,bank)
 const pixels=paletteIndices(data,palette,!indexed)
 for(let i=0;i<pixels.length;i++){
  const rgb=palette[pixels[i]]
  data[4*i]=rgb>>>16
  data[4*i+1]=rgb>>>8&255
  data[4*i+2]=rgb&255
  data[4*i+3]=255
 }
 context.putImageData(image,0,0)
 return canvas.toDataURL()
}
