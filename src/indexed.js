// GRMIX 10006219 builds the Windows logical palette. With the supplied
// world's flag 0200h, flat colours use the 6x6x6 cube. Textures can
// also reach the reserved and game-specific entries via 1000BA00.
function swap(v){
 return (v&255)<<16|(v&0xff00)|v>>16&255
}

export function indexedPalette(row,reserved){
 const desktop=new Uint32Array(256)
 for(let i=0;i<10;i++){
  desktop[i]=swap(reserved[i])
  desktop[246+i]=swap(reserved[10+i])
 }
 for(let i=10;i<226;i++){
  const n=i-10
  desktop[i]=(Math.floor(n/36)*51)|(Math.floor(n/6)%6*51)<<8|(n%6*51)<<16
 }
 for(let i=226;i<246;i++)desktop[i]=swap(row[i])
 const ramps=new Uint8Array(2048)
 const words=new Uint32Array(2048)
 for(let k=0;k<2048;k++){
  const source=row[k&255],scale=9+(k>>8)
  const r=(source>>16)*scale>>4,g=(source>>8&255)*scale>>4,b=(source&255)*scale>>4
  let best=0,dist=768
  for(let i=0;i<256;i++){
   const v=desktop[i]
   const d=Math.abs((v&255)-r)+Math.abs((v>>8&255)-g)+Math.abs((v>>16)-b)
   if(d>=dist)continue
   best=i
   dist=d
   if(!d)break
  }
  ramps[k]=best
  words[k]=desktop[best]|0xff000000
 }
 return {desktop,ramps,words}
}

const cube=Uint8Array.from({length:256},(_,n)=>Math.floor(n/51)*51)

// 100279D8. The table-based Gouraud and blend paths deliberately
// return the penultimate level for input 255, unlike integer division.
const lookup=cube.slice()
lookup[255]=204

export function indexedInk(v,table=false){
 const levels=table?lookup:cube
 return 0xff000000|levels[v&255]|levels[v>>8&255]<<8|levels[v>>16&255]<<16
}

export function indexedBlend(source,bg,weight){
 const back=((1-weight)*255)|0
 const ink=indexedInk(((source&255)*weight|0)|((source>>8&255)*weight<<8)|((source>>16&255)*weight<<16))
 const r=(ink&255)+((bg&255)*back>>8)
 const g=(ink>>8&255)+((bg>>8&255)*back>>8)
 const b=(ink>>16&255)+((bg>>16&255)*back>>8)
 return indexedInk(r|g<<8|b<<16,true)
}
