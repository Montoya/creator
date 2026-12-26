import {spec,bounds,dims,sum} from './data.js'
import {properties} from './figures.js'
import {selection} from './structure.js'
import {selectionGraph,selectBodies,owners} from './body-selection.js'
import {linkForPlay} from './coverage.js'

// LegoMode(1), CAD 10009d70. Visit connected components in CAD table
// order. The first 0x20 controller in Select(5) order receives the
// driving flag. 0x1020 walkers each get a later Select(0) of their own.
export function components(pieces,net){
 let blocked=false
 const bodies=net?null:selectionGraph(pieces,{grid:true,onBlock:()=>{blocked=true}})
 // Only a rejected AddBrick can leave a valid contact unrecorded.
 const link=blocked&&linkForPlay(bodies,pieces)
 const seen=new Set(),result=[]
 for(const item of pieces){
  if(seen.has(item)||!dims(item)[1])continue
  const first=bodies?.get(item).parts[0]
  const selected=first&&selectBodies(first,'group')
  const members=net?selection(item,pieces,'group',null,net):selected?owners(selected):[item]
  if(link&&selected&&!members.some(b=>(spec(b.key).kind==='aerial'||spec(b.key).controller)&&properties(b).TYPE>1))link(selected)
  for(const b of members)seen.add(b)
  result.push(members)
 }
 if(bodies)result.bodies=bodies
 return result
}

export function controllerGroups(pieces,types,net,parts){
 const groups=[]
 if([...types.values()].some(type=>type>1)){
  for(const members of parts??components(pieces,net)){
   const driver=members.find(b=>types.get(b)>1)
   if(driver)groups.push([driver,members])
  }
 }
 for(const item of pieces)if(types.get(item)===1)groups.push([item,[item]])
 return groups
}

// 10009f9b assigns the controller's pivot to a newly created vehicle
// group. Without a rotation property it uses half the local extents.
export function steeringPivot({pos,pivot,size}){
 return sum(pos,pivot||size.map(v=>Math.trunc(v/2)))
}

function heading(item){
 const meta=spec(item.key)
 const face=(meta.controller||meta.root).children?.[3]?.children?.[0]
 return Math.PI+item.rot*Math.PI/2+(face?.rot?.[1]||0)*2*Math.PI/65536
}

// Catalogue objects with camera and figure flags get a view even if they
// are passengers on another object. Only one controller drives each assembly.
export function actors(items,view,parts){
 const pieces=items.filter(b=>!spec(b.key).scenery&&!spec(b.key).road.length)
 const found=[],used=new Map()
 const order=new Map(pieces.map((b,i)=>[b,i]))
 const visible=pieces.filter(b=>spec(b.key).controller||spec(b.key).parts.some(n=>n.flags?.[0]&(0x20|0x2000)))
 const candidates=visible.map(item=>{
  const {controller,kind,parts}=spec(item.key)
  const aerial=kind==='aerial'
  const camera=parts.some(n=>n.flags?.[0]&0x2000)
  const props=properties(item)
  const isPilot=props.TYPE===3,walker=props.TYPE===1
  const type=aerial?'Aerial':camera&&!controller?'Camera':isPilot?'Pilot':props.TYPE===2?'Driver':walker?'Walker':'Minifigure'
  const builtIn=controller&&controller.kind!=='minifig_town'
  return {item,aerial,camera,isPilot,walker,props,type,builtIn}
 })
 const byItem=new Map(candidates.map(a=>[a.item,a]))
 const types=new Map(candidates.map(a=>[a.item,a.props.TYPE]))
 for(const [controller,members] of controllerGroups(pieces,types,undefined,parts)){
  const a=byItem.get(controller)
  const list=a.walker?members:members.filter(b=>types.get(b)!==1)
  // LegoMode sets bit 3 on the linked parent, including a lone
  // type-6 driver or pilot. CAD 10016D50 visits it for shadows even
  // when it has no vehicle to move (e.g. the opening driver #2303).
  a.castsShadow=true
  if(!a.walker&&!a.builtIn&&list.length===1)continue
  for(const p of list)used.set(p,a)
  a.movable=true
  a.pieces=list
  // AttachChassisLoads temporarily unparents the fixed plate and
  // selects from it. A light on a trike can precede the trike in a
  // save, so the earlier whole-component walk can start at the light.
  if(a.builtIn&&list.length>1){
   const plate=parts?.bodies?.get(controller)?.parts.find(p=>(p.body.node.flags?.[0]&0x68)===64)
   if(plate)a.loadOrder=new Map(owners(selectBodies(plate,'group')).map((b,k)=>[b,k]))
  }
 }
 for(const a of candidates){
  const {item,props}=a
  const list=a.pieces||[item]
  const {mid:origin,size}=bounds(list)
  const yaw=heading(item)
  const group=list.map(b=>{
   const mesh=view.items.get(b.id)
   return {b,mesh,order:order.get(b),base:mesh.position.toArray(),rot:mesh.rotation.y}
  })
  found.push({...a,hasView:a.camera||a.aerial||props.TYPE>0,passenger:!!used.get(item)&&used.get(item)!==a,
   origin,pos:[...origin],group,size,yaw,initialYaw:yaw,
   road:!!props['FOLLOW ROADS'],active:false,speed:0})
 }
 return found
}
