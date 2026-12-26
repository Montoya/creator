import {sum,sub,origin,unit,spec} from './data.js'
import {turnedTree} from './parts.js'
import {shadowExtents} from './volumes.js'
import {absolutePoint} from './play-target.js'
import {shadowBoxes,shadowBounds,mergeProfiles} from './shadow-boxes.js'

// 10016010 transforms the four bottom corners before calculating
// extents. Taking the bounds of the whole part first would include
// the tops of tilted arms and links of the chain.
const cache=new WeakMap()
const zero=[0,0,0]
export function buildFootprints(b){
 const {root:source,controller}=spec(b.key)
 const changes=controller?b.changes:undefined
 const key=changes||source
 let record=cache.get(key)
 if(record?.source!==source){
  record={source,turns:[]}
  cache.set(key,record)
 }
 if(record.turns[b.rot])return record.turns[b.rot]
 const root=turnedTree(source,b.rot,changes)
 const rotations=new Map(),faces=[]
 function visit(node,path){
  const next=[{pos:node.pos,rot:node.rot,pivot:node.pivot||zero},...path]
  // A standalone part becomes type 2 in AddBrick. Inside an assembly
  // the authored type controls recursion, even for a hidden component.
  const type=node.flags?.[0]&7
  if(type===2||node===root&&!type){
   for(const {lo,size:[w,,d]}of shadowExtents(node)){
    const corners=[[0,0],[w,0],[w,d],[0,d]].map(([x,z])=>
     absolutePoint(next,[lo[0]+x,lo[1],lo[2]+z],rotations))
    faces.push(corners)
   }
  }else for(const child of node.children||[])visit(child,next)
 }
 visit(root,[])
 return record.turns[b.rot]=faces
}

// Like HiLite, merge relative to the first part just once. Dragging the
// assembly rigidly only changes the origin used by ProjectShadowFaces.
export function prepareSelection(items,previous){
 const parts=items.map(b=>({faces:buildFootprints(b),pos:b.pos.map(v=>Math.round(v*unit))}))
 const start=parts[0]?.pos||zero
 for(const part of parts)part.pos=sub(part.pos,start)
 const offset=sum(origin,start)
 if(previous?.parts.length===parts.length&&parts.every(({faces,pos},i)=>{
  const last=previous.parts[i]
  return last.faces===faces&&pos.every((x,k)=>x===last.pos[k])
 }))return {...previous,offset}
 const rows=[]
 for(const {faces,pos}of parts)for(const face of faces){
  const corners=face.map(p=>sum(p,pos))
  rows.push({box:shadowBounds(corners),corners})
 }
 return {parts,offset,profiles:mergeProfiles(rows)}
}

export function projectSelection({profiles,offset}){
 return profiles.map(({box,corners})=>{
  const moved=box.map((x,i)=>x+offset[i%3])
  if(box[1]===box[4])moved[1]=-10
  return {box:moved,corners:corners.map(p=>sum(p,offset))}
 })
}

// CAD 10016D50 walks the linked scene in display order once on entry
// to Play. There is room for 20 casters, including trailer sections.
export function shadowOwners(roots,actors){
 const owners=new Map(),result=[]
 for(const actor of actors){
  if(!actor.castsShadow||!actor.runtime)continue
  const {chassis,driver}=actor.runtime
  owners.set((chassis?.base||driver.pose).mesh,actor)
 }
 function add(root,actor,body){
  if(body&&result.length<20)result.push({root,actor,body})
 }
 function visit(r){
  const actor=r.actor||owners.get(r.binding?.mesh)
  if(actor?.castsShadow&&actor.runtime){
   const {chassis,root,driver}=actor.runtime
   if(chassis){
    for(const child of r.children){
     const section=chassis.sections.find(s=>s.range.node.id===child.node.id)
     add(child,actor,section)
    }
   }else add(r,actor,actor.movable?root:driver)
  }else if(r.virtual){
   for(const child of r.children)visit(child)
  }
 }
 for(const root of roots)visit(root)
 return result
}

// 10016010 transforms just the bottom four points of each body in
// WLD order. Taking a 3D bounding box after a part tilts would include
// its top corners. The difference is visible on arms, seats and hats.
export function shadowInputs(root){
 const rotations=new Map(),rows=[],ids=new Set()
 function visit(r,path){
  if(r.binding)ids.add(r.binding.mesh.userData.brick.id)
  if((r.node.flags?.[0]&7)!==2){
   for(const child of r.children)visit(child,[child,...path])
   return
  }
  for(const {lo,size:[w,,d]} of shadowExtents(r.node)){
   const corners=[[0,0,0],[w,0,0],[w,0,d],[0,0,d]].map(delta=>{
    const p=sub(absolutePoint(path,sum(lo,delta),rotations),root.pivot)
    p[1]=root.size[1]>>1
    return p
   })
   rows.push({node:r.node,corners})
  }
 }
 visit(root,[])
 return {rows,ids}
}

// 10014B80 merges the horizontal rectangles in coordinates relative to
// the caster pivot. 10014D70 adds the pivot back before AbsolutePosition.
export function mergeFootprints(rows){
 const boxes=rows.map(({corners})=>{
  const x=corners.map(p=>p[0]),z=corners.map(p=>p[2])
  const left=Math.min(...x),near=Math.min(...z)
  return [left,corners[0][1],near,Math.max(...x)-left,0,Math.max(...z)-near]
 })
 return shadowBoxes(boxes,false)
}

export function prepareShadows(roots,actors){
 return shadowOwners(roots,actors).map(({root,actor,body})=>{
  const {rows,ids}=shadowInputs(root)
  const faces=mergeFootprints(rows).map(({corners})=>corners.map(p=>sum(p,root.pivot)))
  if(actor.runtime.chassis)ids.add(actor.runtime.chassis.base.b.id)
  return {actor,body,ids,faces}
 })
}
