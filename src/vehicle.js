import {Box3,Euler,Matrix4,Quaternion,Vector3} from 'three'
import {lib,spec,origin,scale,sum,sub,dims,center,unit,clamp} from './data.js'
import {field,Script,frameRate} from './scl.js'
import {axisValue,driveCursor} from './input.js'
import {soundBindings,viewDistance} from './mixer.js'
import {vertexOffset,localPoint} from './numeric.js'
import {asNumbers} from './action.js'
import {localMatrix,motionMatrix} from './geometry.js'
import {dress,properties} from './figures.js'
import {Chassis,attachRider} from './chassis.js'
import {steeringPivot} from './motion.js'

const degree=Math.PI/180
const units=p=>p.map(n=>Math.round(n*unit))
const absolute=p=>sum(units(p),origin)
const fromAbsolute=p=>scale(sub(p,origin),1/unit)
const zeros=()=>[0,0,0]
const vector=new Vector3()
const routines={978:'speed',980:'wheels',982:'position',979:'terrain',983:'height',971:'land',1128:'down',1133:'pitch',937:'jet',1138:'track',1139:'road',1142:'police',1225:'explodeGroup',793:'correction',888:'cursor',976:'couple',977:'angle',1143:'findDriver'}
const axisNames=['x','y','z']

// RoadSeg returns a 20-bit path mask, with groups of four rotations per
// pattern. The shipped SCL Track and Path routines handle lane capture,
// junction choices, curve speed and steering.
export function roadData(items,view){
 const roads=[],terrain=[]
 for(const b of items){
  const {road,kind}=spec(b.key)
  if(!road.length&&kind!=='terrain')continue
  const mesh=view.items.get(b.id)
  mesh.updateMatrix()
  for(const {node,matrix} of mesh.geometry.userData.ranges){
   if(node.shape==null)continue
   const shape=lib.meshes[node.shape]
   const paths=shape.spec?.match(/ROAD:\s*\{([^}]+)\}/i)?.[1]
   const world=mesh.matrix.clone()
   world.elements[12]*=unit;world.elements[13]*=unit;world.elements[14]*=unit
   world.multiply(matrix)
   const p=new Box3(new Vector3(),new Vector3(...node.size)).applyMatrix4(world).min
   const pos=sum(p.round().toArray(),origin)
   if(paths){
    const q=Math.round(new Euler().setFromRotationMatrix(world,'YXZ').y/(90*degree))
    const mask=paths.trim().split(/\s+/).reduce((m,id)=>m|(1<<((id&~3)+((id-q)&3))),0)
    roads.push({pos,mask,size:node.size})
   }else if(kind==='terrain'&&shape.points?.length>20)terrain.push({pos,size:node.size,shape})
  }
 }
 return {roads,terrain}
}
const angle=v=>(Math.round(v*65536/360)&~7)*(2*Math.PI/65536)
function rotation(rot){
 return new Quaternion().setFromEuler(new Euler(-angle(rot[0]),angle(rot[1]),-angle(rot[2]),'YXZ'))
}
function frame(body){
 return motionMatrix(new Matrix4(),body.rot,body.pivot,sum(body.pivot,body.pos))
}
function baseBody(id,parent=0,size=zeros(),pos=zeros()){
 return {id,parent,size,pos:[...pos],pivot:size.map(v=>v>>1),rot:zeros(),flags:0,children:[]}
}

export class Vehicle{
 constructor(play,actor,roads,defer=false){
  this.play=play;this.actor=actor;this.time=0
  if(actor.passenger){
   this.carrier=actor.eye.pose.actor
   this.seat=this.carrier?.group.find(entry=>entry.b===actor.item)
  }
  this.sounds=new Map();this.serial=0
  this.bodies=new Map()
  this.globals={}
  this.scripts={}
  this.objects={}
  this.flags={}
  this.markers=play.cursor?.markers??{1:1}
  this.counters=play.cursor?.counters??{}
  this.segments=[]
  this.terrain=[]
  this.animated=[]
  for(const [id,props]of Object.entries(lib.systems))this.objects[id]=asNumbers(props)
  const root=this.root=baseBody(1,0,units(actor.size),absolute(sub(actor.origin,scale(actor.size,.5))))
  this.initialCorner=[...root.pos]
  this.bodies.set(0,baseBody(0))
  this.bodies.set(1,root)
  this.flags[1]=8
  let serial=10000
  function add(body,bodies,flags){
   bodies.set(body.id,body)
   flags[body.id]=body.flags
   if(body.parent)bodies.get(body.parent).children.push(body.id)
  }
  for(const entry of actor.group){
   const {b}=entry
   const pose=play.poses.get(b.id)
   const {root:part,controller}=spec(b.key)
   const byPath=new Map(pose.ranges.map(r=>[r.path.join('.'),r]))
   const visit=(node,parent,path)=>{
    const driver=node===controller&&actor.item===b
    if(node===controller)node=dress(node,b.changes)
    const id=++serial
    const pos=path.length?node.pos:sub(absolute(b.pos),root.pos)
    const body=baseBody(id,parent,node.size,pos)
    body.node=node
    if(!path.length)entry.body=body
    body.pivot=node.pivot||body.pivot
    body.rot=scale(node.rot||zeros(),360/65536)
    body.flags=node.flags?.[0]||0
    if(driver||(actor.aerial&&actor.item===b&&path.length===0)){
     this.driver=body
     body.flags|=128
     this.objects[id]=asNumbers({...lib.catalog['minifig/minifig_0'].props,...actor.props,'VB DIALOGUE':node.kind})
    }else if(node.props){
     const c=pose.controls.find(c=>c.range.node===node)
     const props=c?.runtime?.props||asNumbers(b.playFields&&!path.length?properties(b):node.props)
     props['VB DIALOGUE']=node.kind
     this.objects[id]=props
    }
    body.range=byPath.get(path.join('.'))
    body.pose=pose
    body.initial=body.rot.slice()
    body.initialPos=body.pos.slice()
    if(body.range&&((body.flags&16)||(parent===this.driver?.id&&(path.at(-1)===3||actor.walker&&path.at(-1)>3))))this.animated.push(body)
    add(body,this.bodies,this.flags)
    node.children?.forEach((c,i)=>visit(c,id,[...path,i]))
   }
   visit(part,root.id,[])
  }
  // CAD 10008bc0 visits the selection in order. Reparent (10018080)
  // links each member at the front of the new vehicle group. Wheel and
  // engine scripts traverse those siblings, and use the first motor.
  root.children.reverse()
  for(const entry of [...roads.roads,...roads.terrain]){
   const id=++serial
   const body=baseBody(id,0,entry.size,entry.pos)
   body.shape=entry.shape
   body.mask=entry.mask
   add(body,this.bodies,this.flags)
   if(body.shape)this.terrain.push(id)
   else this.segments.push(id)
  }
  this.collider=++serial
  this.bodies.set(this.collider,baseBody(this.collider))
  this.objects[this.collider]={}
  let me=this.driver.children[actor.walker?0:actor.isPilot?2:1]
  if(actor.builtIn||actor.walker){
   // Select reuses the type-6 group for a lone rider or a walker.
   // The minifigure's mouse rotation and gait now address the same root.
   if(actor.builtIn)me=this.body(this.driver.children[0]).children[1]
   this.driver.parent=0
   if(actor.builtIn&&actor.group.length>1)this.riderLoad=attachRider(this)
   if(this.riderLoad){
    this.driver.pos=absolute(actor.item.pos)
    this.initialCorner=this.driver.pos.slice()
   }else{
    this.driver.pos=[...this.root.pos]
    this.driver.size=this.root.size
   }
   this.root=this.driver
   this.flags[this.driver.id]|=8
  }else if(actor.movable){
   this.root.pivot=steeringPivot(this.driver)
  }
  this.head=this.body(this.driver.children[3]).children[0]
  this.props=this.objects[this.driver.id]
  const host=this.host=this.bind()
  // A face or radio aerial gets its own SCL callback. The camera can
  // also be attached to a different brick in the same moving assembly.
  const face=lib.versions[this.body(this.head).node?.record]
  if(face)this.face=new Script(face,{...host,me:this.head,call:id=>{
   if(id!==1024)return
   // The face calls Viewpoint after motion. In Play it uses the
   // same 1024 instance that just visited the camera, so nUser can
   // change only once. A second reset here would erase this frame's
   // joystick input on vehicles scheduled after the camera.
   if(this.play.rig){
    this.play.rig.resample=true
    return
   }
   // A standalone vehicle simulation has no camera. Execute just
   // its control handoff (SCL 1024, offsets 2987–3048).
   const user=this.objects[1024]['USER-CONTROL']
   if(user!==(this.previousUser||0)){
    this.markers[8]=this.markers[9]=0
    this.counters[10]=this.counters[11]=this.counters[12]=0
    this.previousUser=user
   }
  }})
  for(const [id,name]of Object.entries(routines)){
   const vm=name==='cursor'&&play.cursor||new Script(name,{...host,me:+id,first:name==='road'})
   if(name==='speed'&&play.input)vm.locals[5]=play.input.nJoy
   this.globals[id]=vm.locals
   this.scripts[id]=vm
  }
  this.globals[979][3]=this.terrain.length
  this.globals[979][2]=this.terrain
  if(!actor.builtIn&&!actor.aerial){
   this.figure=new Script(lib.versions[this.driver.node.record]||'minifigure',{...host,me:this.driver.id})
   // The initial property pass belongs to Build. Running this with
   // Play enabled consumes two extra random draws before the first step.
   this.figure.locals[2]=0
   this.markers[1]=0
   this.figure.run(0)
   // Reinitialising a killed parent in Build restores the speeds
   // calculated by 869 at 01234 and 01455. Its bearing survives.
   this.initialSpeed={'TOP SPEED':this.props['TOP SPEED'],SPEED:this.props.SPEED}
   this.markers[1]=1
   // Minifigure 869 builds its tool sound list at 04832 inside
   // prpchng?. Loading a figure holding a tool only sets nTool. Its
   // default voice remains active until the first property edit.
   const edited=play.parts?.originals.get(actor.item.id)?.b||actor.item
   if(edited.changes){
    const vars=this.figure.locals
    const tools=['RIGHT HAND TOOL','LEFT HAND TOOL'].map(k=>vars[18][this.props[k]]).filter(Boolean)
    vars[7]=tools.length
    vars[17]=tools
   }
  }
  let name=lib.versions[this.body(me).node?.record]||(actor.walker?'walk':actor.isPilot?'fly':'drive')
  if(actor.aerial){
   new Script('aerial',{...host,me:this.driver.id}).run(0)
   name=actor.isPilot?'radioFly':'radioDrive'
  }
  if(actor.builtIn){
   name=lib.riders[this.body(me).node.record]||'trike'
   const rider=lib.riders[this.driver.node.record]
   if(rider)this.figure=new Script(rider,{...host,me:this.driver.id})
   const flame=Array.from(this.bodies.values()).find(b=>lib.riders[b.node?.record]==='exhaust')
   if(flame){
    const show=(id,on)=>{
     const body=this.body(id)
     if(!body.range||on===!!body.shown)return
     body.shown=on
     body.pose.mask(body.range,!on)
    }
    this.exhaust=new Script('exhaust',{...host,me:flame.id,
     'vis?':id=>+!!this.body(id).shown,vis:id=>show(id,true),invis:id=>show(id,false)})
   }
  }
  const base=actor.group.find(e=>e.body.node.kind==='vehicle'&&lib.chassis?.[e.body.node.record])
  if(base&&actor.type==='Driver'&&!actor.builtIn&&actor.movable){
   this.chassis=new Chassis(this,base)
   this.root=this.chassis.root
   this.props=this.chassis.props
   me=this.root.id
   name=this.chassis.name
  }
  // The viewer also reads wheels marked as alternate detail levels.
  // These have an SCL body even when no independent mesh range exists.
  for(const body of this.bodies.values()){
   if(!body.pose)continue
   if(body===this.root||body.flags&16||this.animated.includes(body)||this.chassis?.sections.includes(body)){
    const targets=body.pose.displayBodies??=new Map()
    targets.set(body.node.id,body)
   }
  }
  this.loads=this.chassis??this.riderLoad
  if(actor.movable&&!this.chassis)actor.origin=this.position()
  // The driver's group already owns all passenger collision volumes,
  // including any assignment to an articulated section.
  this.solids=actor.passenger?[]:play.space.assemble(actor,this.chassis,this.animated)
  this.motion=new Matrix4()
  // The SS3D current object remains the caller when a movement
  // program calls the engine pitch helper. Its pivot can differ from
  // the enclosing figure that supplies the voice and collision sounds.
  const motionAudio=soundBindings(play,this,{play,soundPoint:()=>this.soundPoint(me)})
  for(const id of [937,1133])Object.assign(this.scripts[id].host,motionAudio)
  // Drive, Fly and the rider programs call actchild(parent(me), 0).
  // On a chassis, 02912 explicitly names the MINIFIGURE instead.
  // A wheel can belong to this actor without being under that node.
  this.clickTarget=actor.builtIn?this.body(this.body(me).parent):this.driver
  const vm=this.program=new Script(name,{...host,...motionAudio,me,handles:this.chassis?.handles})
  this.globals[me]=vm.locals
  if(!defer)this.start()
 }
 acceptsClick(pose,info){
  const target=this.clickTarget
  if(target.pose!==pose)return false
  return target.range.path.every((v,i)=>info?.path?.[i]===v)
 }
 start(deferFigure=false){
  // 980 walks the connected tree from its first leaf. An activated
  // hinge can draw a later sound brick ahead of another motor. The
  // full relative offsets are already in the bodies (including Y).
  const {linkedParts}=this.actor
  if(linkedParts&&!this.chassis&&this.root!==this.driver){
   const bodies=new Map(this.actor.group.map(e=>[e.b.id,e.body.id]))
   const children=linkedParts.map(id=>bodies.get(id))
   if(children.length===this.root.children.length&&children.every(Boolean))this.root.children=children
  }
  this.scripts[1138].run(0)
  if(deferFigure)this.moveChassis(0,0,null)
  else this.update(0,0,null)
 }
 body(id){return this.bodies.get(id)||this.bodies.get(0)}
 rotation(rot){return rotation(rot)}
 soundPoint(id=this.driver.id){return vector.fromArray(sub(this.absolutePoint(id,this.body(id).pivot),origin))}
 absolutePoint(id,point){
  if(id===this.collider&&this.obstacle){
   return sum(origin,vector.fromArray(point).applyMatrix4(this.obstacle).round().toArray())
  }
  while(id){
   if(id===this.driver.id&&this.carrier?.runtime&&this.seat?.body){
    return this.carrier.runtime.absolutePoint(this.seat.body.id,point)
   }
   const body=this.body(id)
   point=localPoint(point,body.pos,body.pivot,body.rot)
   id=body.parent
  }
  return point
 }
 distance(id){
  const body=this.body(id)
  if(!id)return viewDistance(this.play.view,this.soundPoint())
  const p=this.absolutePoint(id,body.pivot)
  return viewDistance(this.play.view,vector.fromArray(sub(p,origin)))
 }
 position(){
  if(this.actor.passenger)return fromAbsolute(this.absolutePoint(this.driver.id,this.driver.pivot))
  return fromAbsolute(sum(this.root.pos,this.root.pivot))
 }
 bind(){
  const host={
   clockBase:this.play.clockBase,
   markers:this.markers,counters:this.counters,globals:this.globals,objects:this.objects,
   'dead?':()=>+!!this.actor.destroyed,
   kill:id=>{if(id===this.driver.id)this.retired=true},
   unkill:id=>{if(id===this.driver.id)this.retired=false},'vis?':()=>1,
   'prpchng?':()=>0,settrig:()=>{},vis:()=>{},invis:()=>{},
   mouseb:()=>+!!this.pressed,mousex:()=>this.mouseX||0,
   xview:()=>origin[0]+(this.play.view.scriptCamera||this.play.view.camera).position.x*unit,
   zview:()=>origin[2]-(this.play.view.scriptCamera||this.play.view.camera).position.z*unit,
   'attr?':(id,key)=>+(key===31&&!!this.objects[id]),
   dflags:id=>field(this.flags,id),
   actchild:id=>{
    // On start, 226 and 231 clear the activation buffer of the
    // chassis, including loads in both sections (02463).
    if(this.chassis&&id===this.root.id)this.clearedLoad=true
    // Drive and Fly drain only their parent figure's activation bits
    // on ignition. A walker reads the same subtree from its own SCL.
    if(id===this.driver.id)this.clearedDriver=this.driver
    // SCL 02912 on a bike or trike addresses its inner section.
    // The rider and the other sections keep their activation flags.
    else if(id===this.clickTarget?.id)this.clearedDriver??=this.clickTarget
    const clicked=this.clicked
    this.clicked=false
    return +!!clicked
   },
   child:id=>this.body(id).children[0]||0,
   parent:id=>this.body(id).parent,
   'inside?':(id,parent)=>this.chassis?.inside(id,parent)||0,
   ixsize:id=>field(this.body(id).initialSize,0,99),
   izsize:id=>field(this.body(id).initialSize,2,99),
   Wrap:()=>this.chassis?.wrap(),
   gsibling:(id,n)=>{
    const list=this.body(this.body(id).parent).children
    return list[list.indexOf(id)+n]||0
   },
   sibling:id=>host.gsibling(id,1),
   numsibs:id=>this.body(this.body(id).parent).children.length,
   apos:(x,y,z,id,a,b,c)=>{
    const p=this.absolutePoint(id,[x,y,z].map(Math.trunc))
    a?.write(Math.round(p[0]));b?.write(Math.round(p[1]));c?.write(Math.round(p[2]))
   },
   offset:(id,i,x,y,z)=>{
    const b=this.body(id)
    const point=vertexOffset(b.shape?.points[i]||zeros(),b.size)
    x?.write(point[0]);y?.write(point[1]);z?.write(point[2])
   },
   RoadSeg:(n,paths)=>{
    const id=this.segments[n]
    paths.write(this.body(id).mask||0)
    return id||0
   },
   call:id=>{
    const vm=this.scripts[id]
    if(!vm)throw Error('Unmapped vehicle procedure '+id)
    vm.host.fps=this.program.host.fps
    vm.run(this.time)
    // 978:00521–00553 samples buttons only in the USER branch.
    // Preserve the script's decision for the next keyboard scan.
    if(id===978&&this.play.input)this.play.input.joystick=!!this.objects[978].Joystick
   },
   vdist:id=>this.distance(id),
   Intersct:()=>this.collision(),
   Explode:(id,r)=>{
    const target=id===this.collider?this.hitPose:this.play.poses.get(this.actor.item.id)
    // 10001A25 calls Apos on the centre of the named CAD record.
    // Flight 878 passes parent(me), the pilot, for the first blast.
    if(target)this.play.explosives.impactObject(target,r)
    else this.play.explosives.impact(this.position(),r)
    this.crashed=true
   },
   fireevnt:(id,value)=>{
    if(id===4&&value===6&&this.play.app.panel.page==='follow')this.play.app.panel.show('main')
   },
   Joystick:(x,y,z,buttons)=>{
    // The last USER step can run after the camera has detached.
    const pad=this.input??this.play.input?.readPad()
    if(!pad?.connected)return
    x.write(axisValue(pad.padX))
    y.write(axisValue(pad.padY))
    buttons.write(pad.buttons)
   },
   ...soundBindings(this.play,this)
  }
  for(const [i,axis]of axisNames.entries()){
   host[axis+'pos']=id=>field(this.body(id).pos,i,99)
   host[axis+'cent']=id=>this.body(id).pivot[i]
   host[axis+'size']=id=>this.body(id).size[i]
   host[axis+'rot']=id=>{
    const body=this.body(id)
    if(i===1&&this.actor.walker&&body===this.driver)return field(this.root.rot,1,98)
    return field(body.rot,i,98)
   }
  }
  return host
 }
 collision(){
  const {actor,play}=this
  motionMatrix(this.motion,this.root.rot,actor.origin,this.position())
  this.chassis?.update()
  const hit=play.space.moving(this,this.motion)
  if(!hit)return 0
  if(hit===-1)return -1
  const {node,pose,transform}=hit
  this.hitPose=pose
  // Walk 03112 measures the top of the struck component before deciding
  // whether to climb it. Fly 06780 also checks the object's height.
  const obstacle=this.body(this.collider)
  obstacle.size=node.size
  obstacle.pivot=node.pivot||node.size.map(n=>n>>1)
  const m=this.obstacle??=new Matrix4()
  m.copy(transform)
  for(const i of [12,13,14])m.elements[i]*=unit
  const range=pose.ranges.find(r=>r.node===node||r.node.id===node.id)
  if(range)m.multiply(range.matrix)
  const control=pose.controls.find(c=>c.action==='destructa'&&(c.range.node===node||!c.range.path.length))
  const props=control?.runtime?.props||asNumbers(node.props)
  props['VB DIALOGUE']=control?'destructa':node.kind||''
  this.objects[this.collider]=props
  // Drive tests the speed before sounding sample 41. Walk supplies its
  // own voice and pitch. Intersct itself only reports the hit object.
  return this.collider
 }
 apply(move=true){
  const {root,actor}=this
  const q=rotation(root.rot)
  actor.pos=this.position()
  actor.yaw=actor.initialYaw+root.rot[1]*degree
  actor.attitude=q
  actor.speed=this.props.SPEED
  actor.active=this.props['TOP SPEED']!==0
  actor.road=!!this.props['FOLLOW ROADS']
  if(move&&!this.chassis)motionMatrix(this.motion,root.rot,actor.origin,actor.pos)
  if(move&&this.chassis)this.chassis.apply()
  else if(move)for(const {mesh,base,rot} of actor.group){
   mesh.quaternion.setFromAxisAngle(new Vector3(0,1,0),rot).premultiply(q)
   mesh.position.fromArray(base).applyMatrix4(this.motion)
   mesh.updateMatrixWorld()
  }
  this.play.space.updateVehicle(this)
  for(const body of this.animated){
   const {pose,range,initial,initialPos}=body
   if(pose.debris)continue
   const state=[...body.rot,...body.pos]
   if(body.previous&&body.previous.every((v,i)=>v===state[i]))continue
   body.previous=state
   const original=frame({...body,pos:initialPos,rot:initial})
   const parent=range.matrix.clone().multiply(original.clone().invert())
   const m=parent.multiply(frame(body)).multiply(range.matrix.clone().invert())
   if(body.section)m.premultiply(body.section.local)
   pose.transform(range,m)
  }
 }
 attachment(subject){
  if(!subject||this.play.rig?.awaitingList)return 0
  if(subject===this.actor)return this.head
  if(subject.eye.pose.actor!==this.actor)return 0
  if(this.lens!==subject.eye){
   this.lens=subject.eye
   this.lensID=Array.from(this.bodies.values()).find(b=>b.pose===this.lens.pose&&b.range===this.lens.range)?.id||0
  }
  return this.lensID
 }
 prepareFrame(t,dt,input,scheduled){
  this.time=Math.round(t*1000)
  this.input=input
  const camera=this.objects[1024]
  if(!input)this.previousUser=0
  camera.ATTACHED=input?this.head:this.attachment(this.play.subject)
  camera['USER-CONTROL']=+!!input
  // 005A4439 only clears USER-CONTROL. The driver still runs one
  // final USER step before 07516 restores AUTOMATIC, and 978 reads
  // the current joystick setting on that step.
  this.objects[978].Joystick=+!!(input?input.pad:this.play.input?.joystick)
  if(input&&!scheduled)driveCursor(this.scripts[888],input,this.time)
  this.program.host.fps=frameRate(dt)
 }
 moveChassis(t,dt,input){
  this.prepareFrame(t,dt,input,true)
  this.program.run(this.time)
 }
 update(t,dt,input,scheduled=false){
  // At a scheduled truck's driver slot the parent script has already
  // run. Standalone replays advance both in the same order.
  if(!this.chassis||!scheduled){
   this.prepareFrame(t,dt,input,scheduled)
   if(this.chassis)this.program.run(this.time)
  }
  if(this.figure){
   this.figure.host.fps=this.program.host.fps
   this.figure.run(this.time)
  }
  if(!this.actor.movable){this.face?.run(this.time);this.apply(false);return}
  if(!this.chassis)this.program.run(this.time)
  this.face?.run(this.time)
  this.exhaust?.run(this.time)
  if(this.root.pos[1]<0&&this.actor.isPilot&&!this.crashed){
   this.root.pos[1]=0
   this.play.explosives.impact(this.position(),Math.abs(this.props.SPEED)*50,this.play.poses.get(this.actor.item.id))
  }
  this.root.rot[1]%=360
  this.apply()
 }
 // The hit flag belongs to the figure. One final call runs the
 // figure's idle behaviour before its movement child clears 0x4000,
 // restores the limbs and kills the parent. A suspended ignition loop
 // can take another frame to reach the cleanup.
 struck(pose){
  if(this.driver.pose!==pose||!this.figure||this.actor.builtIn)return false
  this.flags[this.driver.id]|=0x4000
  this.cleanup=true
  return true
 }
 finishHit(){
  if(!this.cleanup||this.hitTime===this.play.elapsed)return
  this.hitTime=this.time=this.play.elapsed
  // The final idle sound draw at 869:05717 still reads the current
  // frmrate(). A collision can change the next frame period sharply.
  this.program.host.fps=this.figure.host.fps=frameRate(this.play.frameMs/1000)
  this.figure.run(this.time)
  // The truck program belongs to the chassis, ahead of this driver.
  if(!this.chassis)this.program.run(this.time)
  // 884:00050 still calls 1024 on its last visit. When a spinning
  // parent has moved the figure to the front of the walk, this sees
  // the new rotation before 913 has advanced the trajectory.
  const {rig,subject,mode}=this.play
  const sampled=rig?.resample
  this.face?.run(this.time)
  if(subject&&!sampled&&rig?.resample)rig.update(subject,mode,true)
  // A suspended waitf can run to the end of the script without
  // revisiting its hit test. PC 0 starts the next traversal. Only
  // the handler at 875:00948 (or its equivalent) retires the figure.
  this.cleanup=!this.chassis&&!!(this.flags[this.driver.id]&0x4000)
  if(!this.cleanup)this.stop(true)
 }
 returnToBuild(){
  // Changing modes clears marker 1 before a pending WAITF resumes.
  // Finish ignition (Fly 03017 to 03253, Drive 03072 to 03291)
  // without turning the rotors again. The chassis also drains actchild
  // for its attached loads when no wait was pending (08031 or 08118).
  if(this.actor.destroyed||!this.chassis&&!this.program.pc)return
  const old=this.markers[1]
  this.markers[1]=0
  try{this.program.run(this.time)}
  finally{this.markers[1]=old}
 }
 stop(loopsOnly=false){
  for(const clip of this.sounds.values())if(!loopsOnly||clip.loop)this.play.audio.stop(clip)
  this.sounds.clear()
 }
}
