// GRMIX software texture mapper. The driver scans the polygon twice.
// First find horizontal span limits with subpixel texture coordinates,
// then run at a slope chosen from the face normal. Along these runs the
// depth change is small and an integer texture step is sufficient.
const f=Math.fround
const fixed=65535

function round(v){
 // x87 FISTP, including the tie-to-even rule.
 const a=Math.floor(v)
 return v-a===.5?a+(a&1):Math.round(v)
}

// Textured surfaces use the source PAL triples and eight brightness
// tables. Entry zero leaves the destination pixel untouched.
export function texturePalette(row,highColour=false,green6=false){
 const pal=new Uint32Array(2048)
 for(let i=1;i<row.length;i++){
  const source=row[i]
  for(let light=0;light<8;light++){
   let word=0xff000000
   for(let k=0;k<3;k++){
    // GRMIX 10009D08. The lighting ramps are built *after* reducing
    // each component to the active display's channel width.
    const shift=highColour?(green6&&k===1?2:3):0
    const c=(source>>(16-k*8)&255)>>shift
    const b=c-((light&4)?0:c>>2)-((light&2)?0:c>>3)-((light&1)?0:c>>4)
    word|=b<<(8*k+shift)
   }
   pal[light*256+i]=word
  }
 }
 return pal
}

// A texture with lighting enabled uses the position of its face
// colour in a PAL type 2 ramp (1001E6E2). The ramp need not be 8 long.
export function textureLight(levels,index){
 let start=index
 while(start>0&&levels[start-1])start--
 const intensity=levels[start]?255+Math.trunc((levels[index]-levels[start])*128/levels[start]):255
 return {start,intensity,level:Math.max(0,(intensity-128)>>4)}
}

class Edge{
 reset(top){
  this.index=top
  this.y=-1
 }
 set(ring,n,step,y,w,h){
  let a,b
  do{
   a=ring[this.index]
   this.index+=step
   if(this.index<0)this.index=n-1
   if(this.index===n)this.index=0
   b=ring[this.index]
  }while(b[1]<=y)
  const len=b[1]-y
  this.y=b[1]
  this.x=a[0]<<8
  this.dx=(((b[0]-a[0])<<8)/len)|0
  this.z=a[2]
  this.recip=f(1/a[2])
  this.dz=f((1/b[2]-this.recip)/len)
  this.u=this.startU=f(a[3]*w)
  this.v=this.startV=f(a[4]*h)
  this.perspective=Math.max(a[2],b[2])/Math.min(a[2],b[2])-1>len*.00005
  const divisor=this.perspective?b[2]-a[2]:len
  const u=(b[3]*w-this.u)/divisor
  const v=(b[4]*h-this.v)/divisor
  this.du=step<0?f(u):u
  this.dv=step<0?f(v):v
 }
 step(){
  this.x+=this.dx
  this.recip=f(this.recip+this.dz)
  if(this.perspective){
   const dz=1/this.recip-this.z
   this.u=f(this.startU+this.du*dz)
   this.v=f(this.startV+this.dv*dz)
  }else{
   this.u=f(this.u+this.du)
   this.v=f(this.v+this.dv)
  }
 }
}

// Information used for the endpoints in a run of constant depth.
class Span{
 set(left,right,stride){
  const x1=Math.max(0,left.x>>8)
  this.x1=x1
  this.x2=Math.min(stride,right.x>>8)
  this.iz=left.recip
  this.dz=f(right.recip-left.recip)
  this.u=left.u
  this.v=left.v
  this.du=right.u-left.u
  this.dv=right.v-left.v
  this.inv=f(1/(this.x2-this.x1))
  this.z=f(1/left.recip)
  this.invZ=f(1/(1/right.recip-1/left.recip))
 }
 point(out,x,depth){
  let t=(x-this.x1)*this.inv
  if(x===this.x1)t=0
  else if(depth&&this.dz)t=(1/(this.iz+this.dz*t)-this.z)*this.invZ
  t=f(t)
  out.u=round(f(this.u+this.du*t))
  out.v=round(f(this.v+this.dv*t))
 }
}

export class TextureRasterizer{
 constructor(limit=1024){
  this.limit=limit
  this.spans=Array.from({length:limit+1},()=>new Span())
  this.offset=new Int32Array(limit+1)
  this.lo=new Int32Array(limit*3+1)
  this.hi=new Int32Array(limit*3+1)
  this.left=new Edge()
  this.right=new Edge()
  this.saved=[]
  this.dist=new Int32Array(limit*3+1)
  this.source=new Int32Array(limit*3+1)
  this.last=new Int32Array(limit*3+1)
  this.a={u:0,v:0}
  this.b={u:0,v:0}
 }

 // 10010CA0 chooses which axis to walk along. The lookup table avoids
 // any division or rounding errors in the inner loop.
 direction(nx,ny,nz,width,height,stride){
  const mul=-16384/Math.sqrt(nx*nx+ny*ny+nz*nz)
  const dx=(ny*mul)|0,dy=(nx*mul)|0
  const sx=dx<0?-1:1,sy=dy<0?-1:1
  const a=Math.abs(dx),b=Math.abs(dy)
  const vertical=b>a
  this.vertical=vertical
  // The original lookup contains max(width,height)+1 steps. A
  // nonzero slope too small to move even once uses affine spans.
  const extent=this.viewport?.windowWidth??stride
  this.depth=vertical||(b!==0&&b*(extent+1)+(a>>1)>=a)
  const major=vertical?b:a,minor=vertical?a:b
  const size=vertical?height:width
  const sign=sx*sy
  // GRMIX draws every live monitor in the same output window.
  // Start the slope at the monitor's absolute pixel, keeping the
  // remainder of the steps to its left (or above it for Y runs).
  const start=vertical?this.viewport?.consoleY:this.viewport?.consoleX
  let e=major>>1
  if(start&&major)e=(e+start*minor)%major
  for(let j=0,x=0;j<=size;j++){
   this.offset[j]=x
   e+=minor
   if(e>=major&&major){
    e-=major
    x+=sign
   }
  }
 }

 
 // 100127A0 inserts an edge sample into a sloping run. When the
 // digitised edge skips cells between two points on the same side the
 // driver saves those pixels and restores them after painting the runs.
 sample(x,y,edge,positive){
  const {spans,offset,lo,hi,limit,vertical,last,source}=this
  if(y>=this.bottom||y<this.top||x<spans[y].x1||x>=spans[y].x2)return
  const p=vertical?y:x
  const k=limit+(vertical?x:y)-offset[p]
  if(k<this.min||k>this.max)return
  if(p<lo[k]){lo[k]=p;this.dist[k]=this.edgeZ}
  if(p>hi[k])hi[k]=p
  if(source[k]===edge){
   const sign=positive?1:-1
   const gap=sign*(p-last[k])
   if(gap>1){
    const adj=p-sign
    const other=k-limit+offset[adj]
    const i=vertical?other:adj,j=vertical?adj:other
    if(j<this.top||j>=this.bottom||i<this.xmin||i>this.xmax||i<spans[j].x1||i>=spans[j].x2){
     const a=Math.min(p,last[k]),b=Math.max(p,last[k])
     for(let t=a+1;t<b;t++){
      const z=k-limit+offset[t]
      const at=vertical?t*this.stride+z:z*this.stride+t
      this.saved.push(at,this.pixels[at],this.depthBuffer?.words[at]||0,this.depthBuffer?.visible?.[at]||0)
     }
    }
   }
  }
  last[k]=p
  source[k]=edge
 }

 // The path follows the rasterised outline using the X coordinates
 // recorded for each row. Horizontal stretches include the first cell.
 outline(ring,count){
  const {spans,bottom}=this
  for(let i=0;i<count;i++){
   const a=ring[i],b=ring[i+1===count?0:i+1]
   const dx=b[0]-a[0],dy=b[1]-a[1]
   const sx=dx>=0?1:-1,sy=dy>=0?1:-1
   const positive=dx>=0
   const backwards=dx*dy<0
   let x=a[0]-(dy<0),y=a[1]
   const stop=b[0]-(dy<0)
   if(!(dx||dy))continue
   const walkX=Math.abs(dx)>Math.abs(dy)
   const inc=walkX?sx:sy
   let nextStep=(walkX?x:y)+inc
   // 10012CF0 counts down the length of the original edge. A row
   // ending in a horizontal stretch can walk past that endpoint.
   let remaining=Math.max(Math.abs(dx),Math.abs(dy))
   let dz=0
   if(this.depthBuffer){
    this.edgeZ=this.depthBuffer.encode(round(a[2]))
    dz=((this.depthBuffer.encode(round(b[2]))-this.edgeZ)/remaining)|0
   }
   for(;;){
    if(y===b[1]&&x===stop)break
    let next=stop
    if(y!==b[1]){
     if(backwards||dx===0){
      this.sample(x,y,i,positive)
      y+=sy
      if(!walkX&&y===nextStep&&remaining){this.edgeZ+=dz;nextStep+=inc;remaining--}
      next=dx===0?x:dy>0?spans[y].x1:spans[y].x2-1
     }else{
      next=dy>0?spans[y+1].x1:spans[y-1].x2-1
     }
    }
    while(sx*(next-x)>0){
     this.sample(x,y===bottom?y-1:y,i,positive)
     x+=sx
     if(walkX&&x===nextStep&&remaining){this.edgeZ+=dz;nextStep+=inc;remaining--}
    }
    if(y===b[1])break
    if(!backwards&&dx!==0){
     this.sample(x,y,i,positive)
     y+=sy
     if(!walkX&&y===nextStep&&remaining){this.edgeZ+=dz;nextStep+=inc;remaining--}
    }
   }
  }
 }
 // 100112E0. The left and right edge calculations have distinct rounding
 // points because one uses floating point registers for its UV slopes.
 draw(pixels,stride,ring,normal,rect,atlas,palette,light=7,repeat=false,count=ring.length,depth=null,border=null){
  if(count<3)return
  let first=0,top=ring[0][1],bottom=top,xmin=ring[0][0],xmax=xmin
  for(let i=1;i<count;i++){
   const v=ring[i]
   if(v[1]<top){first=i;top=v[1]}
   if(v[1]>bottom)bottom=v[1]
   if(v[0]<xmin)xmin=v[0]
   if(v[0]>xmax)xmax=v[0]
  }
  if(top===bottom||xmin===xmax)return
  const width=rect[2],height=rect[3],w=width*fixed,h=height*fixed
  const {left,right,spans,offset,lo,hi,limit,a,b}=this
  this.direction(normal[0],normal[1],normal[2],xmax,bottom,stride)
  const vertical=this.vertical
  left.reset(first)
  right.reset(first)
  let min=limit*3,max=-1
  for(let i=0;i<count;i++){
   const x=ring[i][0],y=ring[i][1]
   const k=limit+(vertical?x-offset[y]:y-offset[x])
   if(k<min)min=k
   if(k>max)max=k
  }
  min--;max++
  lo.fill(limit+1,min,max+1)
  hi.fill(-1,min,max+1)
  for(let y=top;y<bottom;y++){
   if(y>=left.y)left.set(ring,count,1,y,w,h)
   if(y>=right.y)right.set(ring,count,-1,y,w,h)
   const s=spans[y]
   s.set(left,right,stride)
   left.step()
   right.step()
  }
  spans[bottom].x1=left.x>>8
  spans[bottom].x2=right.x>>8
  this.min=min;this.max=max;this.stride=stride
  this.xmin=xmin;this.xmax=xmax;this.top=top;this.bottom=bottom
  this.depthBuffer=depth;this.edgeZ=0
  this.pixels=pixels;this.saved.length=0
  this.source.fill(-1,min,max+1)
  this.outline(ring,count)
  const tile=rect[0]+2048*rect[1]
  const bank=light<<8
  for(let k=min;k<=max;k++){
   const start=lo[k],end=hi[k]
   if(end<start)continue
   const i=k-limit
   if(vertical){
    spans[start].point(a,i+offset[start],true)
    spans[end].point(b,i+offset[end],true)
   }else{
    spans[i+offset[start]].point(a,start,this.depth)
    spans[i+offset[end]].point(b,end,this.depth)
   }
   const z=this.dist[k]>>12
   let du=((b.u-a.u)/(end-start))|0
   let dv=((b.v-a.v)/(end-start))|0
   let u=a.u,v=a.v
   // 10012EA0 retains the high 16 bits for U. The depth-tested
   // loop (1001316C) reserves a carry bit in both fractions.
   if(!repeat){
    if(depth?.test){u&=~1;du&=~1}
    v&=~1
    dv+=dv<0?1:0
    dv&=~1
   }
   for(let p=start;p<=end;p++,u+=du,v+=dv){
    const x=vertical?i+offset[p]:p,y=vertical?p:i+offset[p]
    if(y<0||x<0||x>=stride)continue
    let sx=u>>16,sy=v>>16
    if(repeat){
     sx%=width;sy%=height
     if(sx<0)sx+=width
     if(sy<0)sy+=height
    }else if(sx<0||sx>=width){
     // The original sprite rows are contiguous in memory.
     const delta=Math.floor(sx/width)
     sy+=delta
     sx-=delta*width
    }
    const texel=(sy<0||sy>=height)
     ?border?.[width+1+(sy<0?sy:sy-height)*width+sx]
     :atlas[tile+sy*2048+sx]
    const at=y*stride+x
    if(texel&&(!depth||!depth.test||z>=depth.words[at])){
     pixels[at]=bank<0?0xff000000:palette[bank+texel]
     if(depth){depth.words[at]=z;if(depth.visible)depth.visible[at]=z}
    }
   }
  }
  for(let n=0;n<this.saved.length;n+=4){
   const at=this.saved[n]
   pixels[at]=this.saved[n+1]
   if(depth){depth.words[at]=this.saved[n+2];if(depth.visible)depth.visible[at]=this.saved[n+3]}
  }
  this.depthBuffer=this.pixels=null
 }
}
