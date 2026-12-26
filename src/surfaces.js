// Superscape shape comments describe ordered operations on a half-stud
// lattice. The names are in LEGO CAD's table at 1001b700. For example,
// an interior space surrounded by studs provides a level-4 connection.
const types='VOID RECONE RECTWO RECTHREE RECEPTOR STUD REJECTOR SINGLE DOUBLE THIN'.split(' ')
const cache=new WeakMap()
export function patterns(shape){
 if(cache.has(shape))return cache.get(shape)
 const list=[]
 const blocks=shape.spec?.split(/(?=\b(?:TOP|BOT|TUBE|COL|ROAD|VOL)\s*:)/i)||[]
 for(const block of blocks){
  const m=block.match(/^(TOP|BOT|TUBE):\s*(-?\d+)/i)
  if(!m)continue
  const surface={side:({TOP:'top',BOT:'bottom',TUBE:'tubes'})[m[1].toUpperCase()],level:+m[2],ops:[]}
  for(const [,op,name,x,z,w,d,depth] of block.matchAll(/Type:\s*([+-]?)(\w+)\s+Pos:\s*(-?\d+)\s+(-?\d+)\s+Size:\s*(\d+)\s+(\d+)(?:[ \t]+(\d+))?/gi)){
   const code=types.indexOf(name.toUpperCase())
   if(code<0)continue
   surface.ops.push({op,code,x:+x,z:+z,w:+w,d:surface.side==='tubes'&&depth?+depth:+d,h:+d})
  }
  if(surface.ops.length)list.push(surface)
 }
 cache.set(shape,list)
 return list
}

// 10007570. Opposite parity means that a stud has been positioned
// across a wall. Edge and corner values add up across compound pieces.
export function sample(ops,x,z){
 const first=ops[0],oddX=(x-first.x)&1,oddZ=(z-first.z)&1
 if([5,7,8].includes(first.code)&&oddX!==oddZ)return 255
 let value=0
 for(const r of ops){
  const dx=x-r.x,dz=z-r.z
  if(dx<0||dz<0||dx>=r.w||dz>=r.d)continue
  const edgeX=dx===0||dx===r.w-1,edgeZ=dz===0||dz===r.d-1
  let v=r.code
  if(v===5&&!(oddX&&oddZ))v=(edgeX?1:2)*(edgeZ?1:2)
  else if(v===7||v===8){
   const barred=v===8&&(((x&3)===0&&(z&3)===2)||((x&3)===2&&(z&3)===0))
   v=edgeX||edgeZ||barred?6:4
  }else if(v===9&&oddX===oddZ)v=0
  else if(v===10||v===11){
   // Tubes are stored as 10/11 by 100060e1. Both use the odd
   // positions. DOUBLE keeps only alternate diagonal cells.
   v=oddX&&oddZ&&(v===10||!(((x-first.x)^(z-first.z))&3))?10:0
  }
  value=r.op==='+'?value+v:r.op==='-'?value-v:v
 }
 return value
}

// 10018560 scans the first rectangle in each section and applies all
// Type operations at each candidate. THIN visits both half-stud parities.
export function displayPoints({ops,level,side}){
 const {x,z,w,d,code,h}=ops[0]
 const tube=side==='tubes'
 const desired=tube?(code===9?9:10):5
 const step=desired===9?1:2
 const operations=tube?ops.map(op=>op.code===7||op.code===8?{...op,code:op.code+3}:op):ops
 const points=[]
 for(let i=x+step-1;i<x+w;i+=step)for(let j=z+step-1;j<z+d;j+=step){
  if(sample(operations,i,j)!==desired)continue
  const p=[i*40,level*32,j*40]
  if(tube)p.push(h*16,desired===9?32:64)
  points.push(p)
 }
 return points
}

export function mask(pattern){
 if(pattern.cells)return pattern.cells
 const {ops,level,side}=pattern
 const {x,z,w,d}=ops[0]
 const cells=[]
 for(let u=x;u<x+w;u++)for(let v=z;v<z+d;v++){
  const code=sample(ops,u,v)
  if(code<4||side==='top'&&code!==4&&code!==5&&code!==255)continue
  cells.push([u*40,level*32,v*40,code])
 }
 return pattern.cells=cells
}
