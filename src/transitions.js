// DemoShield builds an integer clip region for each frame of its
// 480 by 353 lesson stage. The stage is scaled after compositing.
export function transitionRects(code,box,time,duration,enter){
 const [x,y,w,h]=box
 const right=x+w,bottom=y+h
 const move=distance=>Math.floor(distance*time/duration)
 // 0043E490. Use the distance to the far edge of the title so the
 // entire title starts or finishes offstage.
 if(code===100||code===101){
  const dx=code===100
   ? enter?move(right)-right:-move(right)
   : enter?480-x-move(480-x):move(480-x)
  return [[x+dx,y,right+dx,bottom]]
 }
 // 0043DDA0. The last strip covers the remainder produced by integer
 // division. Clip it to the object only at paint time.
 if(code===118||code===119){
  const vertical=code===118
  const length=vertical?w:h
  const count=Math.max(5,Math.floor(length/20))
  const pitch=Math.floor(length/count)
  const n=Math.floor(move(length)/count)
  const width=enter?n:pitch-n
  return Array.from({length:count+1},(_,i)=>{
   const a=i*pitch
   return vertical?[x+a,y,x+a+width,bottom]:[x,y+a,right,y+a+width]
  })
 }
 // 0043D640. 114 through 117 wipe in from one of the four corners.
 const dx=move(w),dy=move(h)
 const clip=[x,y,right,bottom]
 if([110,114,116].includes(code))clip[0]=enter?right-dx:x+dx
 if([111,115,117].includes(code))clip[2]=enter?x+dx:right-dx
 if([112,114,115].includes(code))clip[3]=enter?y+dy:bottom-dy
 if([113,116,117].includes(code))clip[1]=enter?bottom-dy:y+dy
 return [clip]
}

// 0043C1A0. GDI's pattern brush repeats at the device origin. Type 172
// uses the PAT bitmap resource. Type 173 walks 64 seeded, distinct bits.
export function transitionTile(code,step,seed,enter,patterns){
 if(code===172)return patterns[enter?step:8-step]
 const rows=Array(8).fill(enter?0:255)
 const occupied=i=>Boolean(rows[i&7]&(128>>(i>>3)))===enter
 for(let n=0;n<Math.min(64,step);n++){
  seed=(Math.imul(214013,seed)+2531011)>>>0
  let i=seed>>>16&63
  while(occupied(i))i=(i+1)&63
  rows[i&7]^=128>>(i>>3)
 }
 return rows
}

function patternUrl(rows){
 const canvas=document.createElement('canvas')
 canvas.width=canvas.height=8
 const ctx=canvas.getContext('2d')
 rows.forEach((bits,y)=>{
  for(let x=0;x<8;x++)if(bits&(128>>x))ctx.fillRect(x,y,1,1)
 })
 return 'url("'+canvas.toDataURL()+'")'
}

export class SceneTransition{
 constructor(item,code,enter,patterns,seed){
  this.item=item
  this.code=code
  this.enter=enter
  this.patterns=patterns
  this.seed=seed
  this.step=-1
 }
 paint(time,duration){
  const {code,item,enter,patterns,seed}=this
  const [x,y]=item.box
  const s=item.el.style
  const t=Math.max(0,Math.min(duration,Math.trunc(time)))
  if(code===172||code===173){
   // 0043B6BA advances one cell before the first frame.
   const steps=code===172?8:64
   const step=Math.min(steps,1+Math.floor(steps*t/duration))
   if(step!==this.step){
    this.step=step
    s.maskPosition=-x+'px '+(-y)+'px'
    s.maskImage=patternUrl(transitionTile(code,step,seed,enter,patterns))
   }
   return
  }
  const rects=transitionRects(code,item.box,t,duration,enter)
  if(code===100||code===101){
   s.transform='translateX('+(rects[0][0]-x)+'px)'
  }else{
   let path=''
   for(const [l,a,r,b] of rects){
    if(r>l&&b>a)path+='M'+(l-x)+' '+(a-y)+'h'+(r-l)+'v'+(b-a)+'H'+(l-x)+'Z'
   }
   s.clipPath=path?'path("'+path+'")':'inset(100%)'
  }
 }
 reset(){
  const s=this.item.el.style
  s.transform=s.maskPosition=s.maskImage=s.clipPath=''
 }
}
