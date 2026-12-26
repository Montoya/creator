// 40E5FD calls 421E20 once per viewer tick. 4220D0 snapshots the
// object links before any program runs. A disabled branch is skipped
// entirely. A disabled script does not suppress its children's scripts.
import {lib} from './data.js'

function visitRanges(ranges,visit,section){
 let hidden=-1
 for(const range of ranges){
  const {node,path}=range
  if(hidden>=0&&path.length>hidden)continue
  hidden=-1
  const flags=node.flags?.[3]||0
  if(flags&0x2000){hidden=path.length;continue}
  if(node.script&&!(flags&0x40))visit(range)
  section?.(range)
 }
}

export function buildOrder(items,view){
 const order=[]
 for(const b of items)visitRanges(view.items.get(b.id).geometry.userData.ranges,r=>order.push(r.node.id))
 return order.concat(lib.scl.systemOrder)
}

// Links are stable during Play. Keep the instance and range together
// because copies of a catalogue model share node IDs and geometry.
export function schedule(play){
 const order=[]
 const actors=new Map()
 for(const a of play.units)if(a.runtime){
  actors.set(a.item.id,a)
  a.linkedParts=[]
 }
 function visit(b,pose,carrier){
  pose?.actor?.linkedParts?.push(b.id)
  const actor=actors.get(b.id)
  const chassis=carrier?.runtime?.loads
  const base=chassis?.base.b===b
  const sections=base?new Map(chassis.sections.map(s=>[s.range,s])):null
  const controls=new Map()
  if(pose)for(const c of pose.controls){
   if(!c.runtime)continue
   // A lamp can have a separate Flash child. Food and the extending
   // ladder expose the movable mesh below the object owning the SCL.
   const at=c.range.node.script?c.range:c.runtime.anchor?.node.script?c.runtime.anchor:c.runtime.flash
   controls.set(at,c)
  }
  const ranges=pose?.ranges||play.view.items.get(b.id).geometry.userData.ranges
  visitRanges(ranges,range=>{
   const entry={id:range.node.id,pose}
   if(actor?.runtime.driver.range===range)entry.actor=actor
   // The truck is the scripted parent of the cab section. It can
   // run several controls before visiting the figure in that section.
   if(base&&carrier.runtime.chassis&&chassis.root.range===range)entry.chassis=carrier
   entry.control=controls.get(range)
   order.push(entry)
  },sections?range=>{
   const section=sections.get(range)
   if(section)for(const part of section.mounted.order)visit(part.b,part.pose,carrier)
  }:null)
 }
 function walk(entry){
  if(entry.children)for(const child of entry.children)walk(child)
  else visit(entry.b,entry.pose,entry.actor)
 }
 // CAD appends newly allocated compound roots *after* the system
 // objects. Re-used chassis and static groups retain their positions.
 let pending=true
 function systems(){
  for(const id of lib.scl.systemOrder)order.push({id,system:true})
  pending=false
 }
 for(const entry of play.scene){
  if(pending&&entry.node.id==null)systems()
  walk(entry)
 }
 if(pending)systems()
 return order
}
