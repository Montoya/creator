import {line2} from './gdi.js'

// DemoShield 00420690 / 00420B60. Object attribute 14 selects the
// endpoint, pen width and back notch. The third vertex is the tip.
export function arrowHead(line,flags){
 const [x,y,u,v]=line
 const start=!!(flags&4)
 const [a,b,dx,dy]=start?[x,y,x-u,y-v]:[u,v,u-x,v-y]
 const sx=Math.sign(dx)
 const sy=Math.sign(dy)
 const length=Math.max(12,(flags>>8)*4)
 const half=length>>1
 const notch=!!(flags&32)
 const slope=dx/dy
 if(!dx||Math.abs(slope)<.085){
  const z=b-(notch?sy*half:0)
  return [a,b,a+half,z,a,b+sy*length,a-half,z]
 }
 if(!dy||Math.abs(slope)>12){
  const z=a-(notch?sx*half:0)
  return [a,b,z,b+half,a+sx*length,b,z,b-half]
 }
 // The viewer truncates one leg to an integer before solving the
 // other. Applying sin/cos to a normalized vector can move a point.
 const project=(r,f)=>Math.trunc(Math.sqrt(r*r/(1+f*f)))
 const leg=(r,n)=>Math.trunc(Math.sqrt(r*r-n*n))
 const ty=project(length,slope)
 const tx=leg(length,ty)
 const wy=project(half,dy/dx)
 const wx=leg(half,wy)
 const inset=notch?half>>1:0
 const ny=project(inset,slope)
 const nx=leg(inset,ny)
 const cx=a-sx*nx,cy=b-sy*ny
 const side=sx*sy*wy
 return [a,b,cx+wx,cy-side,a+sx*tx,b+sy*ty,cx-wx,cy+side]
}

// A one-pixel GDI polygon edge resolves an exact halfway point
// toward the smaller coordinate in either direction of travel.
function edge(ctx,x,y,u,v){
 const dx=Math.abs(u-x),dy=Math.abs(v-y)
 const sx=Math.sign(u-x),sy=Math.sign(v-y)
 let err=dx-dy
 for(;;){
  ctx.fillRect(x,y,1,1)
  if(x===u&&y===v)break
  const test=2*err
  if(test>-dy||test===-dy&&sx<0){err-=dy;x+=sx}
  if(test<dx||test===dx&&sy<0){err+=dx;y+=sy}
 }
}

export function drawArrow(canvas,item){
 const ctx=canvas.getContext('2d')
 const points=arrowHead(item.line,item.tip)
 ctx.fillStyle=item.colour
 if((item.tip>>8)===2)line2(ctx,...item.line)
 else edge(ctx,...item.line)
 ctx.fillStyle=item.fill
 const ys=points.filter((_,i)=>i%2)
 for(let y=Math.min(...ys);y<Math.max(...ys);y++){
  const bounds=[]
  for(let i=0;i<8;i+=2){
   const j=(i+2)%8
   const a=points[i+1],b=points[j+1]
   if((y<a)===(y<b))continue
   bounds.push(Math.ceil(points[i]+(y-a)*(points[j]-points[i])/(b-a)))
  }
  bounds.sort((a,b)=>a-b)
  for(let i=0;i<bounds.length;i+=2)ctx.fillRect(bounds[i],y,bounds[i+1]-bounds[i],1)
 }
 ctx.fillStyle=item.colour
 for(let i=0;i<8;i+=2){
  const j=(i+2)%8
  edge(ctx,points[i],points[i+1],points[j],points[j+1])
 }
}
