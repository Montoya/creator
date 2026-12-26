// The Win32 rasterizer joins two 2x2 end caps with a filled quadrilateral.
// One edge takes the full pixel offset and the other rounds the normal.
// Fill integer spans so a paused instrument has no translucent pixels.
export function line2(ctx,x,y,u,v){
 const dx=u-x,dy=v-y
 if(!dx||!dy){
  ctx.fillRect(Math.min(x,u)-1,Math.min(y,v)-1,Math.abs(dx)+2,Math.abs(dy)+2)
  return
 }
 ctx.fillRect(x-1,y-1,2,2)
 ctx.fillRect(u-1,v-1,2,2)
 const length=Math.hypot(dx,dy)
 const sign=dx*dy<0?1:-1
 const left=-Math.round(Math.abs(dy)/length)
 const top=-sign*Math.round(Math.abs(dx)/length)
 const corners=[[x+1,y+sign],[u+1,v+sign],[u+left,v+top],[x+left,y+top]]
 for(let row=Math.min(y,v)-1;row<=Math.max(y,v);row++){
  let start=Infinity,end=-Infinity
  for(let i=0;i<4;i++){
   const [a,b]=corners[i],[c,d]=corners[(i+1)&3]
   if((row>=b)===(row>=d))continue
   const at=Math.ceil(a+(row-b)*(c-a)/(d-b))
   start=Math.min(start,at)
   end=Math.max(end,at)
  }
  if(end>start)ctx.fillRect(start,row,end-start,1)
 }
}
