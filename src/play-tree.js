// LegoMode(1) changes the scene graph before the camera and vehicle
// scripts start. Separate placement and identity from the viewer's order.
import {assemblyOf,memberMatches,spec,unit,dims,origin,scale,sub,sum} from './data.js'
import {occupiedSlots,parentSlot,handleAt} from './handles.js'

function originalGroup(poses,originals,start){
 const first=originals[start]
 const changed=poses[start].mesh?.userData.assembly
 const group=changed??assemblyOf(first)
 if(!group||start+group.children.length>poses.length)return
 for(let j=1;j<group.children.length;j++){
  const b=originals[start+j],node=group.children[j]
  if(!changed&&!memberMatches(node,b))return
  for(let k=0;k<3;k++)if(Math.round((b.pos[k]-first.pos[k])*unit)!==node.pos[k]-group.children[0].pos[k])return
 }
 return group
}

export function playTree(play,components){
 const poses=play.app.ed.arranged?.map(b=>play.poses.get(b.id)).filter(Boolean)||[...play.poses.values()]
 // A rotated part has a temporary geometry for Play. Its Build
 // object still owns its viewer handles and assembly membership.
 const originals=poses.map(p=>play.parts.originals.get(p.b.id)?.b??p.b)
 const owners=new Map(),front=[],roots=[]
 const actorByItem=new Map(play.units.filter(a=>a.movable).map(a=>[a.item,a]))
 for(let i=0;i<poses.length;){
  const group=originalGroup(poses,originals,i)
  const parts=poses.slice(i,i+(group?.children.length||1))
  const entry={group,parts,remaining:parts.length}
  for(const pose of parts)owners.set(pose.b,entry)
  roots.push(entry)
  i+=parts.length
 }
 // CreateSelectionAssembly allocates the new parent *before* moving
 // any children. The last child releases the old parent's slot, so
 // successive switches do not assign the same handles to each vehicle.
 // Terrain has no animated pose, but its viewer slots stay occupied.
 const occupied=occupiedSlots(play.app.ed.model,false,play.app.ed.detached)
 for(const {group}of roots)if(group?.viewerSlot!=null)occupied.add(parentSlot(group))
 let free=0
 function allocate(){
  while(occupied.has(free))free++
  occupied.add(free)
  return free++
 }
 function adopt(b){
  const prior=owners.get(b),slot=prior.created?prior.viewerSlot:parentSlot(prior.group)
  if(!--prior.remaining&&slot!=null){
   occupied.delete(slot)
   free=Math.min(free,slot)
  }
  owners.delete(b)
  return play.poses.get(b.id)
 }
 // 1000A200 attaches loads to the chassis sections first. The chassis
 // itself stays in place until its turn in 10009D70. Moving it earlier
 // reverses it with a loose piece from a preceding model.
 for(const members of components){
  const actor=members.map(b=>actorByItem.get(b)).find(a=>a?.runtime?.loads)
  if(!actor)continue
  const base=actor.runtime.loads.base.b
  actorByItem.set(base,actor)
  for(const b of actor.pieces)if(b!==base)adopt(b)
 }
 // 10008f90 reuses an intact parent for a static assembly, and a
 // type-6 part for a lone rider. New parents are appended at the end.
 const appended=[]
 for(const members of components){
  const group=members.filter(b=>owners.has(b))
  if(!group.length)continue
  const actor=group.map(b=>actorByItem.get(b)).find(a=>a&&!a.walker)
  const source=owners.get(group[0])
  if(group.length===1){
   if(source.group&&(source.remaining>1||(spec(group[0].key).root.flags?.[0]&7)===6)){
    const entry={actor,parts:[adopt(group[0])],remaining:1,front:true}
    front.push(entry)
    owners.set(group[0],entry)
   }
   // A chassis may already own the driver, now inside a section.
   else source.actor??=actor
   continue
  }
  if(!actor&&source.remaining===group.length&&group.every(b=>owners.get(b)===source))continue
  // Link(2) can connect an earlier static part to a later group. It
  // then moves again. Retain the new parent until its last child goes.
  const entry={actor,viewerSlot:allocate(),parts:group.map(adopt).reverse(),created:true,remaining:group.length}
  appended.push(entry)
  for(const b of group)owners.set(b,entry)
 }
 const kept=[...front.reverse(),...roots,...appended].filter(entry=>entry.remaining!==0)
 for(const entry of kept)if(entry.remaining!=null&&entry.remaining!==entry.parts.length){
  // An old parent can survive with just the loose pieces. Keep its
  // first surviving child's original offset for the pivot correction.
  const keep=pose=>owners.get(pose.b)===entry
  if(entry.group)entry.group={...entry.group,children:entry.group.children.filter((_,i)=>keep(entry.parts[i]))}
  entry.parts=entry.parts.filter(keep)
 }
 return kept
}

const units=v=>scale(v,unit).map(Math.round)
function branch(node,children,actor,joint){
 const base=children[0].base.slice(),end=sum(base,children[0].size)
 for(const child of children)for(let k=0;k<3;k++){
  base[k]=Math.min(base[k],child.base[k])
  end[k]=Math.max(end[k],child.base[k]+child.size[k])
 }
 const size=sub(end,base)
 let pivot=actor?.runtime?.root.pivot
 if(joint)pivot=sub(sum(origin,units(sum(joint.pose.b.pos,joint.c.pivot.toArray()))),base)
 else if(!pivot&&node?.pivot)pivot=sum(node.pivot,sub(sub(children[0].base,base),node.children[0].pos))
 return {node:node||{flags:[joint?0x804:actor?12:4,joint||actor?0x4080:0x4000]},actor,joint,base,size,pivot,children}
}

// 10008D10 collects both halves into a group with a pivot on their
// common axis. Nested joints already processed travel with their load.
// Keep the original placement for each leaf so Build can restore it.
export function sceneTree(play){
 const records=new Map(),front=[],tail=[],leaves=new Map()
 const parents=new Map()
 const root={children:[]}
 const leaf=(b,pose,mesh)=>{
  const node=spec(b.key).root
  const entry={node,b,mesh,pose,base:sum(origin,units(b.pos)),size:units(dims(b)),pivot:node.pivot}
  if(pose)leaves.set(pose,entry)
  return entry
 }
 for(const e of play.tree){
  const children=e.parts.map(p=>leaf(p.b,p,p.mesh))
  const entry=e.created||e.group?branch(e.group,children,e.actor):children[0]
  if(entry.children)for(const child of children)parents.set(child,entry)
  else entry.actor=e.actor
  if(e.created){entry.viewerSlot=e.viewerSlot;tail.push(entry)}
  else if(e.front)front.push(entry)
  else records.set(e.parts[0].b.id,entry)
 }
 root.children.push(...front)
 for(const b of play.app.ed.arranged||play.app.ed.model){
  const entry=records.get(b.id)
  if(entry)root.children.push(entry)
  else if(!play.poses.has(b.id))root.children.push(leaf(b,null,play.view.items.get(b.id)))
 }
 root.children.push(...tail)
 for(const child of root.children)parents.set(child,root)
 // A truck or rider carries its own child list. ActHinge wraps a
 // mounted load inside its section, before the original plate.
 const sections=[]
 for(const actor of play.units){
  const loads=actor.runtime?.loads
  if(!loads||loads.vehicle.actor!==actor)continue
  for(const section of loads.sections){
   const base=section.original||sum(sum(origin,units(loads.base.b.pos)),section.pos)
   const mounted=section.mounted={base,children:[]}
   sections.push(section)
   for(const id of section.children){
    const {pose}=loads.body(id)
    if(!pose||pose===section.pose)continue
    const child=leaf(pose.b,pose,pose.mesh)
    mounted.children.push(child)
    parents.set(child,mounted)
   }
  }
 }
 const joints=new Map(play.hinges.joints.map(j=>[j.pose,j]))
 for(const pose of play.poses.values()){
  const joint=joints.get(pose)
  if(!joint)continue
  const parent=parents.get(leaves.get(pose))
  if(!parent)continue
  const parts=new Set()
  for(const member of joint.moving){
   let entry=leaves.get(member)
   while(parents.get(entry)?.joint&&parents.get(entry)!==parent)entry=parents.get(entry)
   if(entry&&parents.get(entry)===parent)parts.add(entry)
  }
  const children=[...parts].reverse()
  const entry=branch(null,children,null,joint)
  for(const child of children)parents.set(child,entry)
  parents.set(entry,parent)
  parent.children=parent.children.filter(child=>!parts.has(child))
  if(parent===root)parent.children.push(entry)
  else parent.children.unshift(entry)
 }
 for(const section of sections){
  const order=section.mounted.order=[]
  function append(entry){
   if(entry.children)entry.children.forEach(append)
   else order.push(entry)
  }
  section.mounted.children.forEach(append)
 }
 for(const [pose,entry] of leaves){
  for(const c of pose.controls)if(c.kind==='digger'){
   const base=parents.get(entry)?.base
   c.runtime.mountDigger(base?sub(entry.base,base):entry.base)
  }
 }
 return root.children
}

// Returning through LegoMode(0) first restores the fragments (10002700),
// then removes the hinge wrappers (1000B040) and detaches section loads
// (1000A380). Adopt always prepends. The car parent itself survives with
// its motion flag cleared, its steering pivot and a new initial position.
export function buildTree(play){
 const {fragments}=play.explosives
 // A loose load reached the root when the truck came apart. A
 // spinning load reached it on landing. Sort these insertions together
 // before RestoreFragments moves any remaining spinning children.
 const order=id=>play.poses.get(id).debris.frame.order
 const released=fragments.returned.filter(id=>order(id)<0)
 for(const f of fragments.active)if(f.pose&&!f.wrapped&&f.frame.order<0)released.push(f.pose.b.id)
 released.sort((a,b)=>order(b)-order(a))
 for(const f of fragments.active)if(f.pose&&f.wrapped)released.push(f.pose.b.id)
 const detached=new Set(released)
 const roots=[],front=released.slice()
 function leaves(group){
  const ids=[],moved=[]
  for(const child of group.children){
   if(child.joint)moved.push(...leaves(child))
   else if(!detached.has(child.b.id))ids.push(child.b.id)
  }
  return moved.reverse().concat(ids)
 }
 for(const entry of play.scene){
  if(entry.joint){front.push(...leaves(entry));continue}
  if(!entry.children){
   if(!detached.has(entry.b.id))roots.push({ids:[entry.b.id]})
   continue
  }
  let source=entry.node
  if(entry.viewerSlot!=null){
   // LegoMode creates a new Object[n] label for this parent.
   source={viewerSlot:entry.viewerSlot,objectName:handleAt(entry.viewerSlot),flags:[4,entry.node.flags[1],0,0,0],
    pivot:entry.pivot,initialPosition:!!entry.actor}
  }
  const ids=leaves(entry)
  if(ids.length)roots.push({ids,source})
 }
 for(const actor of play.units){
  const chassis=actor.runtime?.loads
  if(!chassis||chassis.vehicle.actor!==actor)continue
  for(const s of chassis.sections)front.push(...leaves(s.mounted))
 }
 return front.reverse().map(id=>({ids:[id]})).concat(roots)
}
