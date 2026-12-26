// LEGO CAD builds a second list of contacts for stud visibility. A
// bottom rectangle can hide part of the top even without a connection.
import {Vector3} from 'three'
import {lib,origin,spec,unit,sum} from './data.js'
import {turnedTree} from './parts.js'
import {cadMatrix} from './volumes.js'
import {patterns,sample} from './surfaces.js'
import {dress} from './figures.js'
import {bodyColour,colourProfile,paintOf} from './colours.js'
import {nearby} from './spatial.js'
import {localPoint} from './numeric.js'

const layouts=new WeakMap()
const grid=[40,32,40]
const zero=[0,0,0]
const truncate=p=>p.map((v,i)=>Math.trunc(v/grid[i]))
function rectangles(b){
 const {root:source,controller}=spec(b.key)
 const changed=controller&&b.changes
 if(!layouts.has(source))layouts.set(source,[])
 const cache=layouts.get(source)
 if(!changed&&cache[b.rot])return cache[b.rot]
 const root=b.rot?turnedTree(source,b.rot,b.changes):source
 const bodies=[]
 const profile=colourProfile(source)
 function shapes(n,body,group){
  const shape=lib.meshes[n.shape]
  if(!shape){
   const shift=sum(group,n.pos.map((v,i)=>v-v%grid[i]))
   for(const child of n.children||[])shapes(child,body,shift)
   return
  }
  if(!shape.spec)return
  const plane=cadMatrix(body.node,n,true,group)
  for(const pattern of patterns(shape)){
   const ops=[]
   for(const op of pattern.ops){
    const first=new Vector3(op.x*40,pattern.level*32,op.z*40).applyMatrix4(plane)
    const last=new Vector3((op.x+op.w-1)*40,pattern.level*32,(op.z+op.d-1)*40).applyMatrix4(plane)
    const row={
     x:Math.round(Math.min(first.x,last.x)/40),
     z:Math.round(Math.min(first.z,last.z)/40),
     right:Math.round(Math.max(first.x,last.x)/40)+1,
     back:Math.round(Math.max(first.z,last.z)/40)+1,
     level:Math.round(first.y/32),first:op===pattern.ops[0],code:op.code,op:op.op,h:op.h
    }
    row.w=row.right-row.x
    row.d=row.back-row.z
    if(row.first)row.ops=ops
    ops.push(row)
    body[pattern.side].push(row)
   }
  }
 }
 function visit(n,path,pos){
  if(!b.rot&&n.kind?.startsWith('minifig'))n=dress(n,changed)
  const type=n.flags?.[0]&7
  if(type===2||!path.length&&!type){
   // AddBrick uses apos(0,0,0), including the pivot displacement of
   // the bent limbs and torso of a seated minifigure.
   if(n.rot?.some(Boolean))pos=localPoint(zero,pos,n.pivot,n.rot.map(v=>v*360/65536))
   const body={node:n,part:profile.byPath.get(path.join('.')),top:[],bottom:[],tubes:[],pos,size:truncate(n.size)}
   bodies.push(body)
   // Unlike display, AddBrick parses all detail levels.
   for(const child of n.children||[])shapes(child,body,zero)
  }else n.children?.forEach((child,i)=>visit(child,[...path,i],sum(pos,child.pos)))
 }
 visit(root,[],zero)
 if(!changed)cache[b.rot]=bodies
 return bodies
}

export const bodyCount=b=>rectangles(b).length

// 1000BD30 keeps a single remaining rectangle. It can shorten an
// entire edge, but cannot split the exposed area into several pieces.
function covered(top,overlays){
 let {x,z,right,back}=top
 for(const p of overlays){
  if(p.clear)continue
  if(p.x<=x&&p.right>=right&&p.z<=z&&p.back>=back)return true
  const a=p.right<right?p.right:x,c=p.back<back?p.back:z
  if(+(p.right<right)+(p.x>a)+(p.back<back)+(p.z>c)!==1)continue
  if(p.x>a)right=p.x
  if(p.z>c)back=p.z
  x=a;z=c
 }
 return false
}
// 10008810 tests each pair of surfaces before registering a single
// rectangle. If the new part rejects a connection, the rest of its
// contacts to earlier parts are skipped, even in a saved model.
function acceptable(low,high,dx,dy,dz,add){
 let joined=false
 for(const q of high.body.bottom){
  if(!q.first)continue
  for(const p of low.body.top){
   if(!p.first||p.level!==q.level+dy)continue
   const x=Math.max(p.x,q.x+dx),z=Math.max(p.z,q.z+dz)
   const right=Math.min(p.right,q.right+dx),back=Math.min(p.back,q.back+dz)
   if(x>=right||z>=back)continue
   if(!add){
    for(let i=x;i<right;i++)for(let j=z;j<back;j++){
     const a=sample(p.ops,i,j)
     if(a!==5&&a!==255&&a!==4)continue
     const b=sample(q.ops,i-dx,j-dz)
     if(a===5&&b>4||a===255&&b===4)return false
     if(b===4)joined=true
    }
   }else for(const r of q.ops){
    const x0=Math.max(x,r.x+dx),z0=Math.max(z,r.z+dz)
    const x1=Math.min(right,r.right+dx),z1=Math.min(back,r.back+dz)
    if(x0<x1&&z0<z1)low.overlays.push({id:high.body.node.id,owner:high.owner,x:x0,z:z0,right:x1,back:z1,clear:high.order<low.order?high.painted:high.clear,level:p.level,code:r.code,op:r.op,first:r.first})
   }
  }
 }
 return joined?2:1
}

// The synthetic CAD body at object 0 spans the entire floor. Its
// connector grid is anchored in world coordinates, even for a new kit
// that has no neighbours. At most four parities occur per footprint.
const plane={first:true,x:0,z:0,right:53687092,back:53687092,w:53687092,d:53687092,code:5,level:0,op:'+'}
const floor={body:{top:[{...plane,ops:[plane]}]}}
function rejectedByFloor({body,x,y,z}){
 if(y||!body.bottom.length)return false
 const cache=body.floor??=[]
 const key=(x&1)+2*(z&1)
 return cache[key]??=!acceptable(floor,{body},x,0,z,false)
}
// IsLinked checks each bottom surface's own level, including rims
// without a socket. See 100083C0, called after checking external links.
export function touchesFloor(b){
 if(b.pos[1]>=32/unit)return false
 const y=Math.round(b.pos[1]*unit)+origin[1]
 return rectangles(b).some(body=>{
  const level=Math.trunc((y+body.pos[1])/32)
  return body.bottom.some(q=>q.level+level===0)
 })
}
export function floorMismatch(b){
 if(b.pos[1]>=32/unit)return false
 const base=b.pos.map((v,i)=>Math.round(v*unit)+origin[i])
 return rectangles(b).some(body=>{
  const [x,y,z]=truncate(sum(base,body.pos))
  return rejectedByFloor({x,y,z,body})
 })
}
function relation(next,prev){
 const dx=next.x-prev.x,dz=next.z-prev.z,dy=next.y-prev.y
 const [w,h,d]=next.body.size,[width,height,depth]=prev.body.size
 if(dx>=width||dz>=depth||dx+w<=0||dz+d<=0||dy>height||dy+h<0)return
 const above=acceptable(prev,next,dx,dy,dz,false)
 const below=above&&acceptable(next,prev,-dx,-dy,-dz,false)
 if(!below)return false
 return {prev,dx,dy,dz,above:above===2,below:below===2}
}

// 10008810 truncates each body's absolute grid origin independently.
// Shift-link can test a proposal which is half a plate away from a
// neighbour before MoveBy snaps it back onto a whole plate.
function gridBodies(b){
 const base=b.pos.map((v,i)=>Math.round(v*unit)+origin[i])
 return rectangles(b).map(body=>{
  const [x,y,z]=truncate(sum(base,body.pos))
  return {x,y,z,body}
 })
}
// 10013230 uses the first parsed TOP rectangle. The shape's origin
// and rectangle coordinates are truncated separately at half a stud.
export function onBoard(items){
 for(const b of items){
  const first=gridBodies(b).find(r=>r.body.top.length)
  if(!first)continue
  const rect=first.body.top[0]
  return 1-((first.x+rect.x ^ first.z+rect.z)&1)
 }
 return 1
}
// Link(2) records the same half-stud rectangles as Link(1). The
// following IsLinked looks at these links even for unsnapped poses.
export function linkedOnGrid(a,b){
 const left=gridBodies(a),right=gridBodies(b)
 for(const x of left)for(const y of right){
  const pair=relation(x,y)
  if(pair&&(pair.above||pair.below))return true
 }
 return false
}
export function blockedOnGrid(a,b){
 const left=gridBodies(a),right=gridBodies(b)
 for(const x of left)for(const y of right)if(relation(y,x)===false)return true
 return false
}
function attach(next,others,onBlock){
 if(rejectedByFloor(next)){
  onBlock?.(next.body.node.id,0)
  return
 }
 const pairs=[]
 for(const other of others)for(const prev of other.parts){
  if(prev===next)break
  const pair=relation(next,prev)
  if(pair===false){
   onBlock?.(next.body.node.id,prev.body.node.id)
   return
  }
  if(pair)pairs.push(pair)
 }
 for(const {prev,dx,dy,dz,above,below}of pairs){
  if(next.above){
   if(above){prev.above.push(next);next.below.push(prev)}
   if(below){next.above.push(prev);prev.below.push(next)}
   continue
  }
  acceptable(prev,next,dx,dy,dz,true)
  acceptable(next,prev,-dx,-dy,-dz,true)
 }
}

// Link(2) can add a previously rejected pair. Remember the two body
// numbers and their relative grid coordinates, so an unrelated part
// left behind after an edit cannot acquire the old connection.
function pairKey(low,high){
 return [low.body.node.id,high.body.node.id,high.x-low.x,high.y-low.y,high.z-low.z].join(',')
}
function restoreLinks(items,groups,find){
 for(const item of items){
  if(!item.cadLinks)continue
  // ClipCoveredSurface clips one edge at a time. A middle row
  // encountered before the two outer rows may not hide the decal.
  const pairs=new Map(item.cadLinks.split('|').map(key=>[key,null]))
  for(const b of find(item)){
   if(b===item)continue
   const other=groups.get(b)
   if(!other)continue
   for(const low of groups.get(item).parts)for(const high of other.parts){
    const key=pairKey(low,high)
    if(pairs.has(key))pairs.set(key,{low,high})
   }
  }
  for(const contact of pairs.values()){
   if(!contact)continue
   const {low,high}=contact
   const pair=relation(high,low)
   if(!pair?.above)continue
   if(low.above){
    if(low.above.includes(high))continue
    low.above.push(high)
    high.below.push(low)
   }else if(!low.overlays.some(r=>r.owner===high.owner&&r.id===high.body.node.id)){
    acceptable(low,high,pair.dx,pair.dy,pair.dz,true)
   }
  }
 }
}

// Keep every link under the body that owns it. Select expands the
// containing assembly only after testing the height of the new body.
export function connectionBodies(items,onBlock){
 const result=new Map()
 const find=nearby(items)
 for(const b of items){
  const parts=gridBodies(b)
  result.set(b,{parts})
  const others=find(b).map(other=>result.get(other)).filter(Boolean)
  for(const part of parts){
   part.above=[];part.below=[]
   attach(part,others,onBlock)
  }
 }
 restoreLinks(items,result,find)
 return result
}

// CAD 100084E0, Link(2). A static selection tries all external
// contacts again before the next selection. A bad fit rejects the
// entire pass. Internal links keep their existing traversal order.
export function linkForPlay(groups,items){
 const near=nearby(items)
 return selected=>{
  const inside=new Set(selected)
  const pending=[]
  for(const next of selected){
   if(rejectedByFloor(next))return
   for(const b of near(next.item))for(const prev of groups.get(b).parts){
    if(inside.has(prev))continue
    const pair=relation(next,prev)
    if(pair===false)return
    if(pair?.above)pending.push([prev,next])
    if(pair?.below)pending.push([next,prev])
   }
  }
  for(const [low,high]of pending){
   if(low.above.includes(high))continue
   low.above.push(high)
   high.below.push(low)
   const group=groups.get(low.item)
   const links=group.links??=new Set(low.item.cadLinks?.split('|'))
   links.add(pairKey(low,high))
  }
 }
}

// ColBrick visits the selection in order. When rewriting side decals,
// a component sees already painted neighbours in their new colours.
export function paintCoverage(items,selected,colour){
 const order=new Map(selected.map((b,i)=>[b,i]))
 return coverage(items,undefined,undefined,{order,colour})
}
// Reparenting in the viewer never reorders the CAD contact list. Its
// sequence matters for partially covered tops with overlapping masks.
export function contactOrder(items){
 if(!items.some(b=>b.cadOrder!=null))return items
 return items.slice().sort((a,b)=>(a.cadOrder??Infinity)-(b.cadOrder??Infinity))
}
// TurnObject (10005060) turns the internal contact rectangles along
// with the selection. It does not set the 0x02000000 relink flag on
// those contacts. ClipCoveredSurface can give a different answer if
// called again after a quarter turn. Remember only such disagreements
// and expire them as soon as a contact or its opacity changes.
const contactKey=rows=>rows.map(r=>[r.id,r.x,r.z,r.right,r.back,+r.clear].join(',')).join('|')
export function keepTurnCovers(items,prior){
 coverage(items,(b,body,hidden,rows)=>{
  if(rows.length<2||body.top.length!==1)return
  const child=body.node.children?.find(n=>n.tex)
  if(!child)return
  const before=!!prior.get(b.id)?.has(child.id)
  if(before!==hidden)(b.studCovers??={})[body.node.id]=[before,contactKey(rows)]
 })
}
// 10008810 appends contacts when a piece is linked back into the world.
// For instance, after lifting a driver, the feet rejoin the seat after
// its existing covers. Undo also goes through Link. Save only orders
// that differ from a fresh AddBrick pass. Local rectangle coordinates
// avoid storing transient instance handles in a browser backup.
// Store overlaps in the body's unturned grid. The half-open end
// coordinate rotates one cell past the last occupied grid location.
function rowKey(r,body,rot){
 let {x,z,right,back}=r
 let [w,,d]=body.size
 for(let i=0;i<rot;i++){
  ;[x,z,right,back]=[d+1-back,x,d+1-z,right]
  ;[w,d]=[d,w]
 }
 return [r.id,x,z,right,back].join(',')
}
const orderKey=(rows,body,rot)=>rows.map(r=>rowKey(r,body,rot)).join('|')
function orderRows(order,rows,body,rot){
 if(!order||rows.length<2)return
 const ranks=new Map()
 order.split('|').forEach((key,i)=>{
  if(!ranks.has(key))ranks.set(key,[])
  ranks.get(key).push(i)
 })
 const indices=new Map()
 for(const r of rows)indices.set(r,ranks.get(rowKey(r,body,rot))?.shift()??Infinity)
 rows.sort((a,b)=>indices.get(a)-indices.get(b))
}

// For a large model, only newly adjacent parts and the few parts
// with saved cover state can change order. Include all contacts of
// each candidate and the neighbours that might reject those contacts
// in attach(). Keep the CAD traversal order in this smaller set.
function contactRegion(items,moved,remembered,before){
 if(items.length<192||moved.size+remembered.size>items.length/6)return items
 const find=nearby(items,before)
 const region=new Set(remembered)
 for(const b of items){
  if(!moved.has(b.id))continue
  for(const other of find(b)){
   if(moved.has(other.id))continue
   region.add(b)
   region.add(other)
  }
  if(region.size>items.length/6)return items
 }
 if(!region.size)return []
 let layer=region
 for(let pass=0;pass<2;pass++){
  const next=new Set()
  for(const b of layer)for(const other of find(b))if(!region.has(other))next.add(other)
  for(const b of next)region.add(b)
  if(region.size>items.length/2)return items
  layer=next
 }
 return items.filter(b=>region.has(b))
}

export function relinkStuds(from,to){
 if(from===to||!from.length||!to.length)return to
 const was=new Map(from.map(b=>[b.id,b]))
 const moved=new Set(),remembered=new Set()
 let common=false
 for(const b of to){
  const old=was.get(b.id)
  if(old){
   common=true
   if(old.studCovers||old.studOrder||b.studCovers||b.studOrder)remembered.add(b)
  }
  if(!old||b.rot!==old.rot||b.pos.some((v,i)=>v!==old.pos[i]))moved.add(b.id)
 }
 if(!common||!remembered.size&&(!moved.size||moved.size===to.length))return to
 const region=contactRegion(to,moved,remembered,from)
 if(!region.length)return to
 const orders=new Map(),covers=new Map()
 const put=(map,b,id,value)=>{
  if(!map.has(b))map.set(b,{})
  map.get(b)[id]=value
 }
 // A local relink already queried the construction. Reuse that index
 // instead of sorting a new tree for a single visit to its neighbours.
 // A saved contact order takes priority over construction order.
 const ordered=contactOrder(region)
 const find=ordered===region&&region.length>=48?nearby(to,from):nearby(ordered)
 scanContacts(ordered,find,undefined,undefined,undefined,(b,body,rows)=>{
  const id=body.node.id
  const old=was.get(b.id)
  if(!old||rows.length<2)return
  const order=old.studOrder?.[id]
  const held=(old.rot===b.rot?old:b).studCovers?.[id]
  const fixed=moved.has(b.id)
  const added=r=>moved.has(r.owner)!==fixed
  if(order||rows.some(added)){
   const initial=orderKey(rows,body,b.rot)
   orderRows(order,rows,body,b.rot)
   rows.sort((a,b)=>Number(added(a))-Number(added(b)))
   const key=orderKey(rows,body,b.rot)
   if(initial!==key)put(orders,b,id,key)
  }
  if(held&&held[1]===contactKey(rows))put(covers,b,id,held)
 })
 let result
 for(let i=0;i<to.length;i++){
  const b=to[i]
  if(!was.has(b.id))continue
  const order=orders.get(b),held=covers.get(b)
  if(!order&&!held&&!b.studOrder&&!b.studCovers)continue
  if(JSON.stringify(order)===JSON.stringify(b.studOrder)&&JSON.stringify(held)===JSON.stringify(b.studCovers))continue
  const next={...b}
  if(order)next.studOrder=order
  else delete next.studOrder
  if(held)next.studCovers=held
  else delete next.studCovers
  ;(result??=to.slice())[i]=next
 }
 return result||to
}
export function coverage(items,observe,onBlock,painting,relink){
 items=contactOrder(items)
 return scanContacts(items,nearby(items),observe,onBlock,painting,relink)
}

function scanContacts(items,find,observe,onBlock,painting,relink){
 const sources=new Map()
 for(const b of items){
  const base=b.pos.map((v,i)=>Math.round(v*unit)+origin[i])
  const sequence=painting?.order.get(b)
  const parts=rectangles(b).map((body,i)=>{
   const colour=paintOf(b,body.part)??(body.part||bodyColour(body.node))?.current
   const [x,y,z]=truncate(sum(base,body.pos))
   const invisible=!!(body.node.flags?.[3]&32768)
   const clear=colour>=15||invisible
   const part={body,x,y,z,colour,overlays:[],clear,owner:b.id}
   if(sequence!=null){
    part.order=sequence*65536+i
    part.painted=body.part?.choices.has(painting.colour)?invisible||painting.colour>=15:clear
   }
   return part
  })
  sources.set(b,{parts})
  const others=find(b).map(other=>sources.get(other)).filter(Boolean)
  for(const part of parts)attach(part,others,onBlock)
 }
 restoreLinks(items,sources,find)
 const result=new Map()
 for(const [b,low]of sources){
  let mask
  for(const part of low.parts){
   const {body,overlays}=part
   if(relink)relink(b,body,overlays)
   else if(b.studOrder)orderRows(b.studOrder[body.node.id],overlays,body,b.rot)
   const held=b.studCovers?.[body.node.id]
   const hidden=held&&held[1]===contactKey(overlays)?held[0]:body.top.length===1&&covered(body.top[0],overlays)
   if(hidden){
    mask??=new Set()
    for(const child of body.node.children||[])if(child.tex)mask.add(child.id)
   }
   if(observe)observe(b,body,hidden,overlays,part)
  }
  if(mask?.size)result.set(b,mask)
 }
 return result
}

// Build edits replace changed pieces. For a local edit, a changed
// body can affect both its neighbours and their other connections:
// attach() rejects all earlier contacts if any single one is blocked.
// Recompute those two layers, with two more layers as inputs so every
// candidate and potential blocker is present. The tests inside attach()
// only read body geometry. They never consult existing overlays.
function affectedContacts(items,previous,find){
 if(items.length<256||previous.length<256||items.some(b=>b.link)||previous.some(b=>b.link))return
 const region=new Set()
 let removed
 if(items.length===previous.length&&items.every((b,i)=>b.id===previous[i].id)){
  removed=new Set()
  for(let i=0;i<items.length;i++)if(items[i]!==previous[i]){
   removed.add(previous[i])
   region.add(items[i])
  }
 }else{
  // Preserve the traversal order of unchanged pieces. A reorder can
  // change which overlapping neighbours are visited first.
  removed=new Set(previous)
  let at=0
  for(const b of items){
   if(!removed.delete(b)){region.add(b);continue}
   while(at<previous.length&&previous[at]!==b)at++
   if(at===previous.length)return
   at++
  }
 }
 if(region.size+removed.size>items.length/8)return
 let layer=[...removed,...region],changed
 for(let n=0;n<4;n++){
  const next=[]
  for(const b of layer){
   for(const other of find(b))if(!region.has(other)){
    region.add(other)
    next.push(other)
   }
   if(region.size>items.length/2)return
  }
  if(n===1)changed=new Set(region)
  layer=next
 }
 return {region,changed,removed}
}

// Keep the clipped rectangles after a Build edit so the stud allocator
// never has to repeat the connection search during a camera movement.
export function displayCoverage(items,before,previous,inPlace=false){
 items=contactOrder(items)
 const find=nearby(items,before)
 const patch=previous&&affectedContacts(items,contactOrder(before),find)
 // Query the full spatial index even when the local list is too
 // short for its own index. attach() still visits in CAD order.
 const subset=patch?items.filter(b=>patch.region.has(b)):items
 const parts=new Map()
 const masks=scanContacts(subset,find,(b,body,hidden,overlays,part)=>{
  if(!body.top.length&&!body.tubes.length&&!body.bottom.length)return
  if(!parts.has(b))parts.set(b,new Map())
  parts.get(b).set(body.node.id,part)
 })
 if(!patch)return {masks,parts}
 // The viewer owns these two lookup tables and only queries them by
 // brick. Other callers can retain an ordered snapshot for comparison.
 if(inPlace){
  for(const b of patch.removed){
   previous.masks.delete(b)
   previous.parts.delete(b)
  }
  for(const b of patch.changed){
   if(masks.has(b))previous.masks.set(b,masks.get(b))
   else previous.masks.delete(b)
   if(parts.has(b))previous.parts.set(b,parts.get(b))
   else previous.parts.delete(b)
  }
  return previous
 }
 const next={masks:new Map(),parts:new Map()}
 for(const b of items){
  const fresh=patch.changed.has(b)
  const mask=(fresh?masks:previous.masks).get(b)
  const contact=(fresh?parts:previous.parts).get(b)
  if(mask)next.masks.set(b,mask)
  if(contact)next.parts.set(b,contact)
 }
 return next
}
