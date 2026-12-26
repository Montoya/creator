// SCL 1125, Minifigure / Camera List. Project the editable VRT trees onto
// the hierarchy visited by this controller. Handles refer to instances,
// since two copies of a kit may contain the very same authored node IDs.
import {Script,field} from './scl.js'
import {lib} from './data.js'
import {localPoint} from './numeric.js'
import {mount,aim,freeCamera} from './viewpoint.js'
import {viewport} from './display.js'
const handle=4096

export class Monitors{
 constructor(play){
  this.play=play
  const nodes=this.nodes=new Map()
  const list=this.list={...lib.systems[1125]}
  const viewpoint=this.viewpoint={...lib.systems[1024]}
  const objects={1024:viewpoint,1125:list}
  const globals={1024:{6:[0,0,0],18:[0,0]},1026:play.daylight.script.locals,979:lib.scl.programs.terrain.fields.map(([,v])=>Array.isArray(v)?v.slice():v)}
  const root={id:0,children:[],flags:0,parent:0}
  nodes.set(0,root)
  const add=(parent,body)=>{
   const siblings=parent.children,id=nodes.size+handle
   const n={...body,id,parent:parent.id,children:[],index:siblings.length}
   siblings.push(id)
   nodes.set(id,n)
   return n
  }
  const actors=new Map(play.units.map(a=>[a.item,a]))
  const append=(pose,container,carrier)=>{
   const actor=actors.get(pose.b)
   const chassis=carrier?.runtime?.loads
   const base=chassis?.base.b===pose.b
   const charge=pose.controls.find(c=>c.action==='destructa')?.runtime
   const main=pose.ranges[0]
   // Other branches cannot emit a view, a detonator colour or terrain.
   if(!actor&&!charge&&!base&&main?.node.kind!=='terrain')return
   const tree=[container]
   const sections=base?new Map(chassis.sections.map(s=>[s.range,s])):null
   for(const range of pose.ranges){
    const {node,path}=range
    const parent=tree[path.length]
    if(!parent)continue
    let flags=node.flags?.[0]||0
    if(node.kind==='minifig_town'||node.kind==='aerial'){
     flags=actor?.props.TYPE?flags|32:flags&~32
    }
    if(range===actor?.eye.source&&!actor.passenger&&actor.props.TYPE&&!actor.builtIn)flags|=128
    if(!path.length&&(base||actor?.walker||actor?.builtIn||actor?.props.TYPE===2&&!actor.passenger&&!actor.movable))flags|=8
    const n=add(parent,{range,flags,pose,actor:base?carrier:actor,charge})
    tree[path.length+1]=n
    if(node.props)objects[n.id]={...node.props,'VB DIALOGUE':node.kind}
    if(actor&&range===actor.eye.source)objects[n.id]={...objects[n.id],...actor.props}
    const section=sections?.get(range)
    if(section)for(const part of section.mounted.order)append(part.pose,n,carrier)
   }
  }
  const visit=(entry,parent)=>{
   if(entry.children){
    const group=add(parent,{flags:entry.node.flags[0],actor:entry.actor})
    for(const child of entry.children)visit(child,group)
   }else if(entry.pose)append(entry.pose,parent,entry.actor)
  }
  for(const entry of play.scene)visit(entry,root)
  const frames=this.frames=Array.from({length:8},()=>({offset:[0,0,0],rotation:[0,0,0]}))
  const sibling=(id,step=1)=>{
   const n=nodes.get(id)
   return n?nodes.get(n.parent).children[n.index+step]||0:0
  }
  const position=(id)=>{
   const n=nodes.get(id)
   if(!n?.actor)return
   const current=frames[this.vp]
   if(current.lens!==id){
    current.lens=id
    current.actor=n.actor
    current.target=mount(n.actor,n.range)
   }
   return current.target
  }
  this.vp=this.console=1
  this.images={}
  const host={
   clockBase:play.clockBase,
   me:1125,first:true,budget:50000+nodes.size*400,
   markers:{1:1},objects,globals,counters:play.explosives.counters,
   child:id=>nodes.get(id)?.children[0]||0,parent:id=>nodes.get(id)?.parent||0,
   sibling:id=>sibling(id),gsibling:sibling,numsibs:id=>nodes.get(nodes.get(id)?.parent)?.children.length||0,
   'dead?':id=>+(!!nodes.get(id)?.actor?.destroyed||!!nodes.get(id)?.pose?.debris),
   dflags:id=>field(nodes.get(id)||root,'flags'),
   'attr?':(id,type)=>+(type===13?!!nodes.get(id)?.actor?.builtIn:type===31&&!!objects[id]),
   ColBrick:id=>nodes.get(id)?.charge?.colour()??-1,
   xconsize:()=>play.view.screen?.rx??((viewport.width-1)>>1),
   getcons:()=>this.console,setcons:c=>{this.console=c},
   setvp:n=>{this.vp=n},
   instr:i=>field(this.images,i),update:()=>{},palette:()=>{},
   apos:(x,y,z,id,a,b,c)=>{
    const t=position(id)
    if(!t)return
    ;[a,b,c].forEach((v,i)=>v?.write(t.absolute[i]))
   },
   arot:(id,x,y,z)=>y?.write(-(position(id)?.yaw||0)),
   fireevnt:(event,value)=>{
    if(event===7)this.colourMask=value
    if(event===4)this.selectionType=value
    if(event===5){this.owner=nodes.get(value);this.propertyOwner=this.owner?.actor}
   }
  }
  for(const [i,k] of ['x','y','z'].entries()){
   host[k+'size']=id=>nodes.get(id)?.range?.node.size[i]||0
   host[k+'voff']=()=>field(frames[this.vp]?.offset||[],i,99)
   host[k+'vroff']=()=>field(frames[this.vp]?.rotation||[],i,98)
  }
  this.vm=new Script('cameraList',host)
  this.vm.run(0)
 }
 run(){
  for(const frame of this.frames){frame.actor=null;frame.lens=0}
  return this.vm.run(Math.round(this.play.t*1000))
 }
 request(){
  const {pos,rotation}=freeCamera(this.play.standard)
  this.vm.globals[1024]={6:pos,18:rotation}
  this.list['DISPLAY VIEWPOINTS']=1
 }
 // An isolated inspection of the list, outside the Play scheduler.
 // A live request resumes at 01382 on two successive viewer ticks.
 open(){
  this.request()
  this.run();this.run();this.run()
 }
 get index(){return this.list['STARTING VIEWPOINT']}
 get count(){return this.list.MINIFIGURES+this.list.CAMERAS}
 scroll(dir){
  this.vm.markers[16]=dir
  this.run()
 }
 // The UI can close between ticks. Until the viewer reaches 1125:03214,
 // earlier scripts still see the last console in the suite.
 get activeConsole(){return this.beforeSelection??this.console}
 select(i){
  this.beforeSelection??=this.console
  this.chosen=true
  // Returning to Standard also executes SetVP before object 1024
  // restores the saved position. Keep the old parent for this pass.
  this.previous=this.suspended
  this.propertyOwner=this.owner=null
  this.vm.markers[3]=i+1
  this.run()
  const frame=this.frames[i+2]
  return this.nodes.get(this.viewpoint.ATTACHED)?.actor||frame.actor
 }
 // 0042B387 reads 0058BB16, the cached position of the active
 // console. SetVP restores the original lens during the script pass.
 // The next render composes its new position. The last monitor's eye
 // then survives into the start of the following update.
 sample(){
  const view=this.play.view
  const opening=this.list['DISPLAY VIEWPOINTS']===1
  if(this.list['DISPLAY VIEWPOINTS'])this.run()
  const open=this.list['DISPLAY VIEWPOINTS']===2
  if(!open&&!this.showing&&!this.chosen)return false
  this.showing=open
  this.chosen=false
  this.beforeSelection=null
  const n=open?this.vp:1
  const {offset,rotation}=lib.viewpoints[n-1]
  const eye=view.scriptCamera=this.cachedEye??=view.camera.clone()
  const angles=rotation.map(x=>x*360/65536)
  if(n===1){
   const standard=freeCamera(this.play.standard)
   const rig=this.play.rig||this.previous
   // SetVP reloads the original lens, including XVROff. The parent
   // retains its angle. A repeated selection of the same head does
   // not take 1024's reset branch at 02870.
   if(this.previous&&rig===this.play.rig){
    rig.rot.splice(0,3,...angles)
    rig.offs.splice(0,3,...offset)
   }
   this.previous=null
   const pos=rig?.pos||standard.pos
   // The disc lens is not centred on the 100-unit parent. SetVP
   // transforms its small offset by the parent's retained heading.
   // Vdist can read that position before 1024 moves the camera.
   const yaw=rig?.yaw[0]??standard.rotation[1]
   aim(eye,localPoint(offset,pos,[50,50,50],[0,yaw,0]),angles,yaw)
  }else aim(eye,offset,angles)
  return opening&&open
 }
 present(){
  const view=this.play.view
  if(!this.showing){view.scriptCamera=null;return}
  if(this.vp===7)this.preview(view.scriptCamera,5)
 }
 blank(camera){
  // SCL 1125:02424 assigns viewpoint 8 to every unused console.
  const {offset,rotation}=lib.viewpoints[7]
  aim(camera,offset,rotation.map(x=>x*360/65536))
 }
 preview(camera,i){
  const frame=this.frames[i+2]
  aim(camera,frame.offset,frame.rotation)
 }
}
