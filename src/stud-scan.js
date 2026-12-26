// The CAD extension scans attachment regions in X then Z. Its coordinates
// are native units (80 per stud), with positive Z facing the viewer's target.
import {patterns,displayPoints} from './surfaces.js'

const profiles=new WeakMap()
export function profilesFor(shape){
 if(profiles.has(shape))return profiles.get(shape)
 const profilesByType=[]
 for(const side of ['top','tubes'])for(const surface of shape[side]??patterns(shape)){
  if(surface.side?surface.side!==side:!surface.first)continue
  const {x,z,w,d,code,h}=surface.ops[0]
  const step=code===9?1:2
  const height=side==='top'?20:h*16
  const points=displayPoints({side,ops:surface.ops,level:surface.level})
  const columns=[]
  for(const p of points){
   const previous=columns.at(-1)
   if(!previous||previous[0][0]!==p[0])columns.push([p])
   else previous.push(p)
  }
  if(points.length)profilesByType.push({
    side,columns,height,y:surface.level*32,
    x:(x+step-2)*40,z:(z+step-2)*40,w:(w-step+1)*40,d:(d-step+1)*40
  })
 }
 profiles.set(shape,profilesByType)
 return profilesByType
}

// 10017DC0 transforms the eight corners, computes the squared range
// from the two diagonal endpoints, then 10017F30 combines six clip bits.
// The low byte rejects a region, a zero high byte accepts the whole box.
const f=Math.fround
const clip={distance:0,flags:0}
function bounds(m,params,x,y,z,w,h,d){
 let any=0,all=63,cx=0,cy=0,cz=0
 for(let i=0;i<8;i++){
  const a=i&1?x+w:x,b=i&2?y+h:y,c=i&4?z+d:z
  const u=f(m[0]*a+m[4]*b+m[8]*c+m[12])
  const v=f(m[1]*a+m[5]*b+m[9]*c+m[13])
  const depth=f(m[2]*a+m[6]*b+m[10]*c+m[14])
  if(i===0||i===7){cx+=u;cy+=v;cz+=depth}
  const right=f(u*params.sx),up=v*params.sy,limit=depth*params.sz
  const mask=(depth>params.far?32:0)|(limit<0?16:0)|(right< -limit?8:0)|
    (right>limit?4:0)|(up< -limit?2:0)|(up>limit?1:0)
  any|=mask
  all&=mask
 }
 clip.flags=all|(any<<8)
 clip.distance=f((cx*cx+cy*cy+cz*cz)*.25)
}

export function inRange(m,size,params,extra=0){
 // The nearest corner in Z can rule out all eight corners at once.
 // Match bounds()'s transform order and final single-precision result.
 if(m[14]>params.far){
  const nearest=Math.min(0,m[2]*size[0])+Math.min(0,m[6]*(size[1]+extra))+Math.min(0,m[10]*size[2])
  if(f(nearest+m[14])>params.far)return false
 }
 bounds(m,params,0,0,0,size[0],size[1]+extra,size[2])
 return !(clip.flags&255)
}

// A camera can revisit a large Build many times without an edit. Bound
// adjoining roots in their existing order so a distant run can skip its
// individual stud tests. Keep the two rounded translations separate.
// The origin uses transform's X,Z,Y order, the nearest corner X,Y,Z.
export class StudExtent{
 constructor(){
  this.lo=[Infinity,Infinity,Infinity]
  this.hi=[-Infinity,-Infinity,-Infinity]
  this.size=[0,0,0]
 }
 add(pos,size){
  for(let k=0;k<3;k++){
   this.lo[k]=Math.min(this.lo[k],pos[k])
   this.hi[k]=Math.max(this.hi[k],pos[k])
   this.size[k]=Math.max(this.size[k],size[k])
  }
 }
 distant(m,far){
  const {lo,hi,size}=this
  const x=m[2],y=m[6],z=m[10]
  const depth=f(x*(x<0?hi:lo)[0]+z*(z<0?hi:lo)[2]+y*(y<0?hi:lo)[1]+m[14])
  if(!(depth>far))return false
  const nearest=Math.min(0,x*size[0])+Math.min(0,y*(size[1]+16))+Math.min(0,z*size[2])
  return f(nearest+depth)>far
 }
}

// 10018560. Unobstructed rows on the outer surface share synthetic
// group objects. Each group consumes a slot in the 750-object pool.
// emit(8) records a group. Other indices are the original stud shapes.
export function scanProfile(region,view,params,group,clear,blocked,emit,capacity){
 const {x,y,z,w,d,columns,side}=region
 // The DLL default is 20. The Master Controller sets it to 16 in
 // LegoInit(40,32,16,...), including for the bounding box test.
 const height=side==='top'?params.studHeight??region.height:region.height
 if(!clear&&side==='tubes')return 0
 bounds(view,params,x,y,z,w,height,d)
 if(clip.flags&255)return 0
 const whole=!clip.flags
 const levels=params.levels
 let slots=0,members=0,wasBlocked=false
 for(const column of columns){
  let added=false
  for(const point of column){
   if(blocked?.(point)){
    members=0
    wasBlocked=true
    continue
   }
   if(slots>=capacity)return slots
   if(!whole){
    bounds(view,params,point[0]-40,y,point[2]-40,80,height,80)
    if(clip.flags&255){
     if(added)break
     continue
    }
   }
   const dist=clip.distance
   let i=0
   while(i<levels.length&&dist>=levels[i])i++
   if(i===levels.length)continue
   const size=side==='top'?Math.trunc(height*(1-dist/levels.at(-1))):height
   emit(i+(clear?levels.length:0),point,size,point[4]??48,group&&!members)
   slots++
   if(group&&!members++){
    emit(8)
    slots++
   }
   added=true
  }
  if(members>8||wasBlocked&&members){
   members=0
   wasBlocked=false
  }
 }
 return slots
}
