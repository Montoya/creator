// GRMIX.DEV 1000C7B0 and 1000CA10. Play traverses the projected
// display list in draw order. The CAD pointer used in Build has a
// separate three-dimensional intersection test.
import {DEPTH} from './draw-order.js'

const f=Math.fround
function line(a,b){
 const vertical=Math.abs(a[1]-b[1])>Math.abs(a[0]-b[0])
 const k=+vertical
 if(a[k]<b[k])[a,b]=[b,a]
 const [x,y,z]=a,[u,v,w]=b
 return vertical?
 [[x-1,y+1,z],[x+1,y+1,z],[u+1,v-1,w],[u-1,v-1,w]]:
 [[x+1,y-1,z],[x+1,y+1,z],[u-1,v+1,w],[u-1,v-1,w]]
}

function depthAt(points,count,x,y,near,span){
 if(count===1){
  const v=points[0]
  return Math.abs(x-v[0])<=1&&Math.abs(y-v[1])<=1?1-near/v[2]:null
 }
 if(count===2){
  points=line(points[0],points[1])
  count=4
  span.lo=points[2][2]
 }
 let found=0
 for(let i=0;i<count;i++){
  const a=points[i],b=points[i+1===count?0:i+1]
  if(a[1]>y&&b[1]>y||a[1]<y&&b[1]<y)continue
  const dz=1-near/b[2]
  if(a[1]===b[1]){
   if((a[0]<=x&&b[0]>=x)||(a[0]>=x&&b[0]<=x)){
    // The horizontal-edge branch accepts the hit without replacing
    // either endpoint of the current span (1000CC90).
    found=3
    break
   }
   continue
  }
  // The endpoint is the base of the integer division. Swapping the
  // two endpoints can change a hit along a sloping edge by one pixel.
  const n=y-b[1],d=a[1]-b[1]
  const at=b[0]+Math.trunc((a[0]-b[0])*n/d)
  const z=f(dz+(near/b[2]-near/a[2])*n/d)
  if(at<=x){span.left=at;span.lo=z;found|=1}
  if(at>=x){span.right=at;span.hi=z;found|=2}
  if(found===3)break
 }
 if(found!==3)return null
 const {left,right,lo,hi}=span
 return left===right?lo:lo+(hi-lo)*(x-left)/(right-left)
}

export function pickFace(projector,x,y,omit=[],sample='cursor'){
 const {surface}=projector
 const near=surface.lib.display.near
 let hit=null,distance=1,skip=false
 // SS3DLEGO 0047F260 repeats the button command on a different
 // stack from the cursor test. In a settled Build frame the first
 // Y of ProjectFloor's last clipped polygon (LEGOCAD 1000F3E0)
 // occupies the outer list's left X. A horizontal edge can read it
 // before any non-horizontal edge replaces that endpoint.
 // The first Play button pass also leaves the console height in
 // the inner list's right X slot. The horizontal edge at (321,326)
 // reads left=313 and right=453 with right depth zero. A repeated
 // command at that pixel starts with right X zero instead.
 const spans=sample==='press'?[{left:0,right:0,lo:0,hi:0},{left:0,right:surface.h,lo:0,hi:0}]:
  sample==='held'?[{left:projector.lastFloorY??0,right:0,lo:0,hi:0}]:(projector.pickSpans??=[])
 function test(entry,pass,level){
  const span=spans[level]
  // Recursive lists share the original picker's work area. Its left
  // depth overlaps the flags of a nested face and the right depth of a
  // child is reset by a face in the parent.
  if(level)spans[level-1].lo=0
  for(let i=entry.from;i<entry.to;i++){
   const {face,ring,count,shade}=surface.commands[i]
   if((face.flags&32)!==pass)continue
   // 1000C9AF saves EDI (the zero-based face ordinal) over the
   // next recursive stack frame's left X before clipping the face.
   if(spans[level+1]){
    spans[level+1].left=i-entry.from
    spans[level+1].hi=0
   }
   if(!shade)continue
   if(skip){skip=false;continue}
   // Expanding a two-point line writes two more corners into this
   // same workspace, resetting the outer lists' right depth.
   if(count===2&&level){
    spans[level-1].hi=0
    if(level>1)spans[level-2].hi=0
   }
   const z=depthAt(ring,count,x,y,near,span)
   if(z==null)continue
   if(face.flags&8){skip=true;continue}
   if(!(face.flags&4)&&((entry.flags&DEPTH)||face.depth)){
    if(z>distance)continue
    distance=f(z)
   }
   const {record:r}=entry
   hit={brick:r.stud?r.brick:entry.mesh.userData.brick,info:r.range?.element||r.range,
    object:r.node.id,body:r.bodyId,face:face.id,stud:r.stud===true,depth:distance}
  }
 }
 // LEGOCAD 1000FC50 wraps a highlighted object's list with an
 // anonymous line object. A hit on this outline still reaches CAD,
 // but the viewer has no world object to receive its click bit.
 function outline(entry,lines,level){
  const span=spans[level]
  let i=0
  for(const points of lines){
   // The line list uses the same TestProjectedFaces call as a
   // polygon. The saved registers overlap the next level's span.
   if(spans[level+1]){
    spans[level+1].left=i
    spans[level+1].hi=0
   }
   i++
   if(skip){skip=false;continue}
   if(level){
    spans[level-1].lo=spans[level-1].hi=0
    if(level>1)spans[level-2].hi=0
   }
   const z=depthAt(points,2,x,y,near,span)
   if(z==null)continue
   if(entry.flags&DEPTH){
    if(z>distance)continue
    distance=f(z)
   }
   hit=null
  }
 }
 function visit(list,level=0){
  spans[level]??={left:0,right:0,lo:0,hi:0}
  skip=false
  for(const e of list){
   if(!e.mesh){visit(e.children,level+1);continue}
   const brick=e.record.stud?e.record.brick:e.mesh.userData.brick
   if(!brick&&!e.record.stud||e.mesh.userData.debris||omit.includes(brick?.id))continue
   const wrap=e.outline
   if(wrap){
    outline(e,wrap.before,level)
    spans[level+1]??={left:0,right:0,lo:0,hi:0}
    skip=false
   }
   const depth=level+Number(!!wrap)
   if(e.mask&2)test(e,32,depth)
   if(e.children.length)visit(e.children,depth+1)
   if(e.mask&1)test(e,0,depth)
   if(wrap)outline(e,wrap.after,level)
  }
 }
 visit(projector.list)
 return hit
}
