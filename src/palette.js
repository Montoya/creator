// SS3DLEGO 0042AD47 fades the original PAL triples channel by channel.
// Signed division truncates the delta before adding it to the base.
// The pattern table only changes when SCL explicitly selects a palette.
export function fadeColours(rows,bank){
 const a=Math.floor(bank),p=Math.round((bank-a)*100)
 const from=rows[a],to=rows[a+1]
 if(!p)return from
 const colours=new Uint32Array(256)
 for(let i=0;i<colours.length;i++){
  let value=0
  for(let shift=0;shift<24;shift+=8){
   const c=from[i]>>>shift&255,d=to[i]>>>shift&255
   value|=(c+Math.trunc((d-c)*p/100))<<shift
  }
  colours[i]=value
 }
 return colours
}

// GRMIX 10007980 reduces a 2 x 2 pattern to a single true-colour entry.
// Byte order in a WLD vertex is red, green, blue, destination weight.
export function applyPatterns(target,row,patterns){
 for(let i=0;i<256;i++){
  const pattern=patterns[i]
  let r=0,g=0,b=0,a=0
  if(pattern){
   for(let j=0;j<4;j++){
    const c=row[pattern[j]]
    r+=c>>>16
    g+=c>>>8&255
    b+=c&255
    a+=pattern[j+4]
   }
   target[i]=(r>>2)|((g>>2)<<8)|((b>>2)<<16)|((a>>2)<<24)
  }else{
   const c=row[i]
   target[i]=(c>>>16)|(c&0xff00)|((c&255)<<16)
  }
 }
 return target
}
