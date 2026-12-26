// The viewer sorts siblings before descending into a child list.
// Mesh instances share the catalogue geometry but have individual
// origins, hinge axes, detail selections and script-controlled poses.
import {sub,sum} from './data.js'
import {wrapBounds} from './numeric.js'
import {jointWords} from './hinges.js'

const zero=[0,0,0]
const words=r=>r.rot
function refit(r){
 const before=r.pos
 wrapBounds(r,r.children,words,!!(r.node.pivot||r.joint||r.actor))
 // A vehicle controller's coordinates refer to its unwrapped group.
 // Keep the accumulated offset for later camera passes and script ticks.
 if(r.actor)r.shift=sum(r.shift||zero,sub(r.pos,before))
 r.box=null
 for(const child of r.children)child.box=null
}
function articulate(group,trial,angle){
 const {c}=group.joint
 const next=(trial===c?angle:c.angle)||0
 if(group.angle===next)return false
 group.angle=next
 const rot=group.rot=jointWords(c,group.angle)
 group.fixed.rot=rot.map(n=>(-n<<16)>>16)
 refit(group.hinge)
 return true
}

function follow(r,body){
 const rot=body.rot
 const x=Math.round(rot[0]*65536/360)<<16>>16
 const y=Math.round(rot[1]*65536/360)<<16>>16
 const z=Math.round(rot[2]*65536/360)<<16>>16
 const pos=r.shift?sum(body.pos,r.shift):body.pos
 const size=r.shift?r.size:body.size
 const pivot=r.shift?sub(body.pivot,r.shift):body.pivot
 const last=r.rot||zero
 const same=(a,b)=>a[0]===b[0]&&a[1]===b[1]&&a[2]===b[2]
 if(last[0]===x&&last[1]===y&&last[2]===z&&same(pos,r.pos)&&same(size,r.size)&&same(pivot,r.pivot))return
 r.pos=pos.slice()
 r.size=size.slice()
 r.pivot=pivot.slice()
 r.rot=[x,y,z]
 r.box=null
}

export function playDisplay(scene,model){
 const meshes=new Set()
 const bindings=[],branches=[],moving=[]
 function connect(r,body){
  moving.push({r,body})
 }
 function copyMoving(source,pose,binding){
  const nodes=pose?.displayBodies
  if(!nodes)return source
  const r={...source}
  const body=nodes.get(r.node.id)
  if(body){
   connect(r,body)
   if(body.range&&body!==pose.actor?.runtime?.root){
    const exact=binding.exact??=[]
    const {firstBasis,lastBasis}=body.range
    for(let j=firstBasis;j<lastBasis;j++)exact[j]=true
   }
  }
  if(source.levels)r.levels=source.levels.map(l=>l&&copyMoving(l,pose,binding))
  if(source.children.length)r.children=source.children.map(c=>copyMoving(c,pose,binding))
  return r
 }
 function piece(mesh,pos,actor,pose){
  if(!mesh)return
  meshes.add(mesh)
  const source=model(mesh)[0]
  if(!source)return
  const binding={mesh,instance:0,base:new Float32Array(16)}
  bindings.push(binding)
  const prepared=copyMoving(source,pose,binding)
  const record=prepared===source?{...source}:prepared
  record.binding=binding
  record.pos=pos.slice()
  record.box=null // Build caches bounds at the catalogue origin.
  const chassis=actor?.runtime?.loads
  if(chassis){
   const sections=new Map(chassis.sections.map(s=>[s.range.node.id,s]))
   record.children=record.children.map(r=>{
    const section=sections.get(r.node.id)
    if(!section)return r
    const {base,children:mounted}=section.mounted
    const children=mounted.map(e=>branch(e,base)).filter(Boolean)
    r.children=children.concat(r.children)
    return r
   })
  }
  return record
 }
 function branch(entry,parent){
  const pos=sub(entry.base,parent)
  if(!entry.children)return piece(entry.mesh,pos,entry.actor,entry.pose)
  const children=entry.children.map(c=>branch(c,entry.base)).filter(Boolean)
  const r={node:entry.node,virtual:true,pos,size:entry.size,pivot:entry.pivot||zero,children}
  if(entry.actor?.runtime){
   r.actor=entry.actor
   connect(r,entry.actor.runtime.root)
  }
  if(entry.joint){
   const {pose,c}=entry.joint
   const hinge=children.find(a=>a.binding?.mesh===pose.mesh)
   if(hinge){
    hinge.children=hinge.children.map(p=>({...p}))
    const fixed=hinge.children.find(child=>child.node.id!==c.joint.node.id)
    if(fixed){
     hinge.binding.articulated=true
     r.hinge=hinge;r.fixed=fixed;r.joint=entry.joint;r.angle=0
    }
   }
  }
  if(r.joint||children.some(child=>child.jointed)){
   r.jointed=true
   branches.push(r)
  }
  return r
 }
 const roots=scene.map(e=>branch(e,zero)).filter(Boolean)
 const path=[],joints=new Map()
 function remember(r,binding){
  binding=r.binding||binding
  path.push(r)
  if(r.joint)joints.set(r.joint.c,path.slice().reverse())
  if(r.detail!=null&&binding){
   const paths=binding.paths??=[]
   paths[r.detail]=path.slice().reverse()
  }
  for(const child of r.children)remember(child,binding)
  path.pop()
 }
 for(const r of roots)remember(r)
 function update(vehicles=true,trial,angle){
  if(vehicles)for(const {r,body}of moving)follow(r,body)
  for(const r of branches){
   r.changed=r.joint&&articulate(r,trial,angle)||r.children.some(child=>child.changed)
   if(r.changed)refit(r)
  }
 }
 return {meshes,bindings,roots,joints,update}
}
