// GRMIX.DEV 1000D460. Preserve convex polygons as submitted. Splitting
// them into triangles changes edge coverage at the artificial diagonals.
import {indexedBlend,indexedInk} from './indexed.js'
import {rasterLine} from './outline-projection.js'

// Colours are written in texture byte order (R first) including opaque
// alpha. The high byte of a *source* colour is instead its transparency.
export function paintPixel(source,bg,mode=null){
 const alpha=source>>>24
 if(!alpha)return mode==='indexed'?indexedInk(source):source|0xff000000
 if(alpha===255)return bg
 const weight=Math.fround(1-alpha*Math.fround(1/255))
 if(mode==='indexed')return indexedBlend(source,bg,weight)
 if(mode==='rgb555'||mode==='rgb565'){
  // Quantize both contributions before adding them. Preserve the byte layout so
  // WebGL can expand the final value for the modern display.
  const r=((source&255)*weight&248)+(((bg>>3)&31)*alpha>>8<<3)
  const g=mode==='rgb565'?((source>>8&255)*weight&252)+(((bg>>10)&63)*alpha>>8<<2):
    ((source>>8&255)*weight&248)+(((bg>>11)&31)*alpha>>8<<3)
  const b=((source>>16&255)*weight&248)+(((bg>>19)&31)*alpha>>8<<3)
  return 0xff000000|r|g<<8|b<<16
 }
 const r=((source&255)*weight|0)+((bg&255)*alpha>>8)
 const g=((source>>8&255)*weight|0)+((bg>>8&255)*alpha>>8)
 const b=((source>>16&255)*weight|0)+((bg>>16&255)*alpha>>8)
 return 0xff000000|r|g<<8|b<<16
}

// 10016CD0. Depth uses 28 working bits. The software path stores
// the top 16 at each pixel. Solid faces truncate the input distance,
// lines keep the original float, and texture edges use FISTP.
export class Depth{
 constructor(width,height,near,far){
  this.near=near
  this.far=far
  this.words=new Uint16Array(width*height)
  this.visible=null
  this.test=true
  this.factor=near*268435456/(far-near)
  this.scale=Math.fround(this.factor)
 }
 encode(z,line=false){
  return z<=this.near?0xfffffff:((this.far-z)*(line?this.factor:this.scale)/z)|0
 }
}

// Gouraud colours have the same eight fractional bits as the X
// coordinates. Preserve the fraction accumulated down each edge
// before dividing across a row of pixels.
class ColourEdge{
 set(a,b,height){
  this.r=(a&255)<<8
  this.g=a&0xff00
  this.b=(a>>8)&0xff00
  this.dr=((((b&255)<<8)-this.r)/height)|0
  this.dg=(((b&0xff00)-this.g)/height)|0
  this.db=((((b>>8)&0xff00)-this.b)/height)|0
 }
 next(){
  this.r+=this.dr
  this.g+=this.dg
  this.b+=this.db
 }
}
const left=new ColourEdge(),right=new ColourEdge()

function shadedRow(pixels,start,end,z,dz,depth,mode){
 const width=end-start
 let {r,g,b}=left
 const dr=((right.r-r)/width)|0,dg=((right.g-g)/width)|0,db=((right.b-b)/width)|0
 for(let k=start;k<end;k++,z+=dz,r+=dr,g+=dg,b+=db){
  if(depth){
   const n=z>>12
   if(depth.test&&n<depth.words[k])continue
   depth.words[k]=n
   if(depth.visible)depth.visible[k]=n
  }
  const pixel=0xff000000|(r>>8)|(g&0xff00)|((b&0xff00)<<8)
  pixels[k]=mode==='indexed'?indexedInk(pixel,true):pixel
 }
 left.next()
 right.next()
}

// The edge walker divides once per edge using 8 fractional bits and
// truncates each increment towards zero. Bottom and right are excluded.
export function solidFace(pixels,stride,ring,colour,count=ring.length,depth=null,smooth=false,mode=null,viewport=null){
 if(!count||(colour>>>24)===255)return
 if(count<3){
  const a=ring[0],b=ring[count-1]
  let z=0,step=0
  if(depth){
   const l=depth.encode(a[2],true),r=depth.encode(b[2],true)
   z=b[1]<a[1]?r:l
   step=((l+r-2*z)/Math.max(Math.abs(a[0]-b[0]),Math.abs(a[1]-b[1])))|0
  }
  rasterLine(a[0],a[1],a[2],b[0],b[1],b[2],(x,y)=>{
   const i=y*stride+x
   if(x<0||x>=stride||y<0||i>=pixels.length){
    // The line path in 1000EA10 includes points exactly on the
    // projection boundary. In a subwindow they land on the bezel.
    if(viewport?.edge&&(x===stride||y*stride===pixels.length))
     viewport.edge(x+viewport.consoleX,y+viewport.consoleY,paintPixel(colour,0,mode))
    return
   }
   if(depth){
    const word=z>>12
    z+=step
    if(depth.test&&word<depth.words[i])return
    depth.words[i]=word
    if(depth.visible)depth.visible[i]=word
   }
   pixels[i]=paintPixel(colour,pixels[i],mode)
  })
  return
 }
 let first=0,y=ring[0][1],bottom=y
 for(let k=1;k<count;k++){
  const h=ring[k][1]
  if(h<y){first=k;y=h}
  if(h>bottom)bottom=h
 }
 let l=first,r=first,xl=0,xr=0,dl=0,dr=0
 let zl=0,zr=0,dzl=0,dzr=0
 const word=mode==='indexed'?indexedInk(colour):colour|0xff000000
 const opaque=depth&&!depth.test&&!depth.visible&&!smooth&&!(colour>>>24)
 for(let i=y*stride;y<bottom;){
  while(y>=ring[l][1]){
   const p=ring[l]
   if(++l===count)l=0
   const q=ring[l]
   if(smooth)left.set(p[5],q[5],q[1]-p[1])
   if(depth){
    zl=depth.encode(p[2]|0)
    dzl=((depth.encode(q[2]|0)-zl)/(q[1]-p[1]))|0
   }
   xl=p[0]<<8
   dl=(((q[0]-p[0])<<8)/(q[1]-p[1]))|0
  }
  while(y>=ring[r][1]){
   const p=ring[r]
   if(--r<0)r=count-1
   const q=ring[r]
   if(smooth)right.set(p[5],q[5],q[1]-p[1])
   if(depth){
    zr=depth.encode(p[2]|0)
    dzr=((depth.encode(q[2]|0)-zr)/(q[1]-p[1]))|0
   }
   xr=p[0]<<8
   dr=(((q[0]-p[0])<<8)/(q[1]-p[1]))|0
  }
  // Until the next vertex both edges keep the same slopes. On the
  // opaque painter's pass no background or prior depth has to be read.
  const last=Math.min(ring[l][1],ring[r][1])
  if(opaque){
   const words=depth.words
   for(;y<last;y++,i+=stride){
    const a=i+(xl>>8),b=i+(xr>>8)
    if(a>b)return
    const dz=((zr-zl)/(b-a))|0
    for(let k=a,z=zl;k<b;k++,z+=dz){
     words[k]=z>>12
     pixels[k]=word
    }
    xl+=dl;xr+=dr;zl+=dzl;zr+=dzr
   }
   continue
  }
  for(;y<last;y++,i+=stride){
   const a=i+(xl>>8),b=i+(xr>>8)
   if(a>b)return
   if(smooth){
    shadedRow(pixels,a,b,zl,((zr-zl)/(b-a))|0,depth,mode)
    zl+=dzl
    zr+=dzr
   }else if(depth){
    const dz=((zr-zl)/(b-a))|0
    for(let k=a,z=zl;k<b;k++,z+=dz){
     const n=z>>12
     if(!depth.test||n>=depth.words[k]){
      depth.words[k]=n
      if(depth.visible)depth.visible[k]=n
      pixels[k]=paintPixel(colour,pixels[k],mode)
     }
    }
    zl+=dzl
    zr+=dzr
   }else if(colour>>>24){
    for(let k=a;k<b;k++)pixels[k]=paintPixel(colour,pixels[k],mode)
   }else{
    for(let k=a;k<b;k++)pixels[k]=word
   }
   xl+=dl;xr+=dr
  }
 }
}
