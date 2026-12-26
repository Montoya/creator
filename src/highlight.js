import * as T from 'three'
import {dims,unit,origin as worldOrigin,lib} from './data.js'
import {outlineMatrix,clipLine,rasterLine} from './outline-projection.js'

// Native HiLite edges. Corner bits select high X, Z and Y respectively.
// The last column is the occupied quadrant around that edge. A flat
// object contributes only the last four (upper) edges of its box.
const sides=[
 [0,1,1],[1,5,2],[0,4,1],[2,3,8],[3,7,4],[2,6,8],
 [0,2,1],[1,3,2],[4,5,2],[6,7,4],[4,6,8],[5,7,4]
]

// 0x10010530 splits both input spans at an overlap. Keep the native
// recycling order for hidden seams but index collinear spans so we
// don't do a quadratic walk through unrelated bricks on each drag.
export function outline(boxes,order){
 const lines=[],tables=Array.from({length:3},()=>new Map()),free=[new Set(),new Set(),new Set()]
 function insert(axis,row,lo,hi,mask,owner,quadrant){
  const vacant=free[axis]
  const limit=lines.length,recycled=row.recycled
  let matched=false,cursor=0
  // Recheck later slots in the original array after recursing. An
  // earlier split can reuse a slot that hasn't been visited yet.
  while(cursor<row.length){
   const i=row[cursor++]
   if(i>=limit)break
   const span=lines[i]
   if(lo>=span.hi||hi<=span.lo)continue
   matched=true
   const {lo:l,hi:h,mask:m,owner:old,quadrant:q}=span
   span.lo=Math.max(l,lo)
   span.hi=Math.min(h,hi)
   span.mask=m|mask
   if(span.mask%3)vacant.delete(i)
   else vacant.add(i)
   if(lo<l)insert(axis,row,lo,l,mask,owner,quadrant)
   if(hi>h)insert(axis,row,h,hi,mask,owner,quadrant)
   if(lo>l)insert(axis,row,l,lo,m,old,q)
   if(hi<h)insert(axis,row,hi,h,m,old,q)
   // Without recycling, recursion already covered the remaining span.
   if(row.recycled===recycled)return
   while(cursor>0&&row[cursor-1]>i)cursor--
   while(cursor<row.length&&row[cursor]<=i)cursor++
  }
  if(matched)return
  let i=-1
  for(const n of vacant)if(n>i)i=n
  if(i>=0){
   vacant.delete(i)
   const prev=lines[i].row
   prev.recycled++
   prev.splice(prev.indexOf(i),1)
  }else i=lines.length
  if(!row.length||row.at(-1)<i)row.push(i)
  else row.splice(row.findIndex(n=>n>i),0,i)
  lines[i]={lo,hi,axis,mask,row,owner,quadrant}
  if(!(mask%3))vacant.add(i)
 }
 for(const [owner,[x,y,z,w,h,d]]of boxes.entries()){
  const corner=Array.from({length:8},(_,i)=>[x+(i&1?w:0),y+(i&4?h:0),z+(i&2?d:0)])
  for(let s=h>0?0:8;s<sides.length;s++){
   const [a,b,mask]=sides[s],p=corner[a],q=corner[b]
   const axis=p[0]!==q[0]?0:p[1]!==q[1]?1:2
   const key=p[(axis+1)%3]+','+p[(axis+2)%3]
   let row=tables[axis].get(key)
   if(!row){
    row=[]
    row.point=p
    row.recycled=0
    tables[axis].set(key,row)
   }
   insert(axis,row,p[axis],q[axis],mask,owner,mask)
  }
 }
 const edges=[]
 for(const {axis,lo,hi,row,mask,owner,quadrant}of lines){
  if(!(mask%3))continue
  const e=[...row.point,...row.point]
  e[axis]=lo
  e[axis+3]=hi
  edges.push(e)
  order?.push({axis,owner,quadrant})
 }
 return edges
}

// CAD 1000FE58 assigns the polygon's 0x20 bit by looking from the
// eye along each edge. The matching quadrant belongs behind the
// *owner*, so GRMIX draws that line before the child display list.
export function behindOwner(axis,quadrant,point,eye){
 const u=axis===0?1:0,v=axis===2?1:2
 const high=point[u]>eye[u]
 return quadrant===(point[v]>eye[v]?(high?4:8):(high?2:1))
}

// One mesh per selection. During a translation only its origin changes.
export class Highlight extends T.LineSegments {
 constructor(){
  super(new T.BufferGeometry(),new T.ShaderMaterial({
   transparent:true,depthWrite:false,
   vertexShader:`void main(){
    vec4 clip=projectionMatrix*modelViewMatrix*vec4(position,1.);
    // Keep coplanar edges visible without enlarging the bounding box.
    clip.z-=max(clip.w*0.0000005,0.004/max(clip.w,0.1));
    gl_Position=clip;
   }`,
   fragmentShader:`void main(){gl_FragColor=vec4(1.);}`
  }))
  const dots=this.dots=new T.Points(new T.BufferGeometry(),new T.ShaderMaterial({
   transparent:true,depthWrite:false,
   uniforms:{consoleSize:{value:new T.Vector2()}},
   vertexShader:`
    uniform vec2 consoleSize;
    void main(){
     vec4 q=projectionMatrix*vec4(0.,0.,-position.z/80.,1.);
     q.xy=((position.xy+.5)*2./consoleSize-1.)*vec2(1.,-1.)*q.w;
     gl_PointSize=1.;
     gl_Position=q;
    }`,
    fragmentShader:`void main(){gl_FragColor=vec4(1.);}`
  }))
  this.add(dots)
  dots.visible=false
  dots.frustumCulled=false
  dots.renderOrder=20
  this.renderOrder=20
  this.frustumCulled=false
  this.visible=false
 }
 project(camera,angles,enabled){
  if(!this.visible)return
  const {dots}=this
  const size=dots.material.uniforms.consoleSize.value
  const {consoleWidth:w,consoleHeight:h}=camera.userData
  dots.visible=!!(enabled&&w&&h)
  this.material.visible=!dots.visible
  if(!dots.visible)return
  const absolute=p=>[p.x,p.y,-p.z].map((x,i)=>Math.round(x*unit)+worldOrigin[i])
  const eye=absolute(camera.position),origin=absolute(this.position)
  const [pitch,yaw,roll]=angles
  const key=[w,h,...eye,...origin,...angles,camera.near].join(',')
  if(key===this.frame)return
  this.frame=key
  const m=outlineMatrix(w,h,eye,[0,yaw,0,pitch,0,roll])
  const a=[0,0,0],b=[0,0,0]
  // CAD 1000FC6C compares the already scaled Z directly with CFG 36.
  const near=lib.display.near
  if(!this.offsets||this.offsets.length<w*h)this.offsets=new Uint32Array(w*h)
  const offsets=this.offsets
  let attr=dots.geometry.attributes.position
  // At most one point per screen pixel, including overlapping edges in
  // large selections. Preserve the nearest depth for the scene test.
  if(!attr||attr.count<w*h){
   dots.geometry.dispose()
   attr=new T.BufferAttribute(new Float32Array(w*h*3),3).setUsage(T.DynamicDrawUsage)
   dots.geometry=new T.BufferGeometry().setAttribute('position',attr)
  }
  let n=0
  offsets.fill(0)
  const put=(x,y,z)=>{
   const k=y*w+x
   if(!offsets[k]){
    attr.setXYZ(n,x,y,z)
    offsets[k]=++n
   }else if(z<attr.getZ(offsets[k]-1))attr.setZ(offsets[k]-1,z)
  }
  const line=[]
  for(const edge of this.edges){
   for(let j=0;j<3;j++){
    a[j]=origin[j]+edge[j]
    b[j]=origin[j]+edge[j+3]
   }
   if(clipLine(m,w,h,near,a,b,line))rasterLine(...line,put)
  }
  size.set(w,h)
  dots.geometry.setDrawRange(0,n)
  attr.clearUpdateRanges()
  if(n)attr.addUpdateRange(0,n*3)
  attr.needsUpdate=true
 }
 // 1000FC50 keeps the edge's original object and quadrant even
 // when adjacent boxes have split it into several disjoint spans.
 // Per-object line lists are reused until the camera or selection moves.
 consoleLines(w,h,eye,angles,scale){
  const p=this.position
  const origin=[p.x,p.y,-p.z].map((x,i)=>Math.round(x*unit)+worldOrigin[i])
  const key=[w,h,...eye,...origin,...angles,scale.sx,scale.sy,scale.sz].join(',')
  if(key===this.consoleFrame)return this.commands
  this.consoleFrame=key
  const m=outlineMatrix(w,h,eye,angles,scale)
  const a=[0,0,0],b=[0,0,0],line=[]
  const commands=this.commands=new Map()
  for(let i=0;i<this.edges.length;i++){
   const edge=this.edges[i],{axis,owner,quadrant}=this.order[i]
   for(let j=0;j<3;j++){
    a[j]=origin[j]+edge[j]
    b[j]=origin[j]+edge[j+3]
   }
   if(!clipLine(m,w,h,lib.display.near,a,b,line))continue
   const brick=this.items[owner]
   let group=commands.get(brick)
   if(!group)commands.set(brick,group={before:[],after:[]})
   const pass=behindOwner(axis,quadrant,a,eye)?group.before:group.after
   pass.push([line.slice(0,3),line.slice(3)])
  }
  return commands
 }
 selection(items){
  // HiLite keeps the box made when the part was picked. Editing a
  // seated figure may change its height without a new selection.
  // The owner references, however, must follow the newly drawn meshes.
  const same=this.items?.length===items.length&&items.every((b,i)=>{
   const prior=this.items[i]
   return b.id===prior.id&&b.key===prior.key&&b.rot===prior.rot
  })
  if(!same)this.sizes=items.map(dims)
  this.items=items
  this.commands=this.consoleFrame=null
  this.visible=!!items.length
  if(!this.visible)return
  const origin=items[0].pos
  this.position.set(origin[0],origin[1],-origin[2])
  const boxes=items.map((b,j)=>[
   ...b.pos.map((x,i)=>Math.round((x-origin[i])*unit)+0),
   ...this.sizes[j].map(v=>Math.round(v*unit))
  ])
  const key=boxes.join(';')
  if(key===this.last)return
  this.last=key
  this.frame=null
  const edges=this.edges=outline(boxes,this.order=[]),size=edges.length*6
  let attr=this.geometry.getAttribute('position')
  if(!attr||attr.array.length<size){
   this.geometry.dispose()
   attr=new T.BufferAttribute(new Float32Array(2**Math.ceil(Math.log2(Math.max(32,size/3)))*3),3)
   attr.setUsage(T.DynamicDrawUsage)
   this.geometry=new T.BufferGeometry().setAttribute('position',attr)
  }
  let p=0
  for(const edge of edges){
   for(let i=0;i<6;i++)attr.array[p++]=edge[i]/(i%3===2?-unit:unit)
  }
  this.geometry.setDrawRange(0,size/3)
  attr.clearUpdateRanges()
  if(size)attr.addUpdateRange(0,size)
  attr.needsUpdate=true
 }
}
