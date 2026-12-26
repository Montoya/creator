import {soundBindings,viewDistance} from './mixer.js'
import {turnMatrix} from './geometry.js'
import {rotateJoint} from './hinges.js'
import {Script,reference,field,frameRate} from './scl.js'
import {lib,origin,sub,walk} from './data.js'
import {attachment} from './attachment.js'
import {defaultColour} from './colours.js'
import {Matrix4,Vector3} from 'three'

export const asNumbers=props=>Object.fromEntries(Object.entries(props||{}).map(([k,v])=>[k,typeof v==='boolean'?+v:v]))
const childOf=(node,parent)=>parent.every((n,i)=>node[i]===n)
const typeMap={eat:'pizza',drink:'mug',extend:'ladder',unused:'miniradar',sound:'klaxxon',destructa:'detonate',lamp:'lamp',hinge:'hinge'}

// ActChild(node, 0) drains the primary activation in that subtree.
// A CD save can carry clicks even when no mouse input arrived during
// the current session. Remember only flags the next save must clear.
export function readActivation(runtime,node){
 if(!node)return
 const visited=runtime.activationReads??=new Set()
 if(visited.has(node))return
 visited.add(node)
 const {pose,play}=runtime
 const hit=play.app?.ed?.hitObjects?.get(pose.b.id)
 for(const n of walk(node))if(n.flags?.[4]&1||hit?.has(n.id)){
  const consumed=runtime.consumed??=new Set()
  consumed.add(n.id)
 }
}

// A host maps SCL object properties to an individual instance, never to
// catalogue data. Animated vertices are applied in the object's own frame.
export class Action {
 constructor(play,pose,c){
  this.pose=pose
  this.play=play
  this.control=c
  this.serial=0;this.sounds=new Map()
  const key=typeMap[c.action]
  this.key=key
  if(!key)return
  const {range}=c
  this.props=asNumbers(c.props)
  const root=key==='mug'||key==='pizza'?range.path.slice(0,-1):key==='ladder'?range.path.slice(0,-2):range.path
  this.children=pose.ranges.filter(r=>r.path.length===root.length+1&&childOf(r.path,root))
  const flash=key==='lamp'?pose.ranges.find(r=>childOf(r.path,root)&&r.node.script&&lib.meshes[r.node.shape]?.name?.startsWith('Flash')):null
  this.flash=flash
  this.anchor=pose.ranges.find(r=>r.path.length===root.length&&childOf(r.path,root))||range
  const poseProps=this.props
  const properties={1:poseProps,913:{'Speed of Sound':730},1026:play.daylight.props,1024:play.daylight.camera}
  const position=this.children[0]?.node.pos.slice()||[0,0,0]
  const size=this.children[0]?.node.size[1]||0
  const heights=[size]
  if(key==='ladder'){
   this.body=pose.displayBody(this.children[0])
   this.body.pos=position
  }
  if(key==='miniradar'){
   this.body=pose.displayBody(c.joint)
   c.movableRange=c.joint
   c.motion=new Matrix4()
   this.centering=new Matrix4().makeTranslation(-c.pivot.x,-c.pivot.y,-c.pivot.z)
  }
  if(key==='mug')this.body=pose.displayBody(c.range)
  const rotations={5:0}
  if(key==='ladder'){
   rotations[2]=(this.children[0].node.children?.[0].rot?.[1]||0)*360/65536
   c.motion=new Matrix4()
  }
  const anchors={}
  const flags=this.flags=[0,0,0]
  const visibility=this.children.map(r=>!r.hidden)
  const visible=(id,on)=>{
   const idx=id-2
   if(this.children[idx]&&visibility[idx]!==on){
    visibility[idx]=on
    if(key==='pizza')pose.mask(this.children[idx],!on)
    else pose.visible(this.children[idx],on)
   }
  }
  this.position=position;this.rotations=rotations;this.heights=heights
  const host={
   clockBase:play.clockBase,
   me:key==='lamp'?2:1,objects:properties,globals:anchors,
   markers:key==='detonate'?play.explosives.markers:{1:1},
   counters:key==='detonate'?play.explosives.counters:undefined,
   child:()=>2,parent:()=>1,sibling:n=>n+1,gsibling:(n,index)=>n+index,numchild:()=>this.children.length,
   dead:()=>0,'dead?':()=>+!!this.dead,kill:()=>{this.dead=true},dflags:id=>field(flags,id),
   xpos:()=>field(position,0,99),zpos:()=>field(position,2,99),
   iysize:()=>size,ysize:()=>field(heights,0,99),
   yrot:id=>field(rotations,id,98),vdist:()=>this.distance(),
   actchild:(id,button)=>{
    if(button===0)readActivation(this,(id===1?this.anchor:this.children[id-2])?.node)
    const clicked=this.clicked
    this.clicked=false
    return +!!clicked
   },
   mouseb:()=>+!!this.pressed,getcons:()=>play.suite?.activeConsole??1,
   vis:id=>visible(id,true),invis:id=>visible(id,false),'vis?':id=>+(visibility[id-2]??true),
   setcols:colour=>{
    if(flash&&colour!==this.flashColour){
     this.flashColour=colour;pose.setColour(flash,colour)
    }
   },
   'palette?':()=>Math.round(play.view.uniforms.paletteIndex.value)+1,
   ColBrick:()=>this.colour(),
   ...soundBindings(play,this),
   fireevnt:(event,value)=>{
    if(key==='detonate'&&event===3)play.explosives.hide(value-1)
   },
   HingeRot:(_,axis,angle)=>{c.angle=c.locked?0:angle;return c.angle},
   Intersct:()=>this.collision(),
   Explode:(_,radius)=>play.explosives.detonate(this,radius),
   call:id=>{if(id===1144)this.hinge?.run(this.time)}
  }
  if(key==='hinge'){
   const variant=lib.versions[range.node.record]||(range.node.flags?.[0]&8192?'camera':range.node.flags?.[0]&32768?'radar':null)
   if(!c.props.Mode)c.angle=0
   // 1065 and the camera/radar variants call 1144 with the caller's
   // own first eleven variables, including the previous mode marker.
   // Only the Remember branch reads PhysRMin and PhysRRange.
   this.hinge=new Script('hinge',host)
   this.script=new Script(variant||'hingeOwner',host)
   anchors[1]=this.script.locals
  }else this.script=new Script(key,host)
  if(key==='lamp'&&range.node.script)this.siren=new Script('wedgelamp',{...host,me:1})
 }
 collision(){
  const {play,pose,control:c,key}=this
  if(!play.space||key!=='ladder'&&key!=='miniradar')return 0
  if(key==='miniradar')return play.space.intersectPart(pose,c,this.radarTurn())
  return +play.space.blocked(pose,c,this.slide())
 }
 radarTurn(){
  // The mini radar rotates only child 5. The script tries the new
  // absolute yaw, calls Intersct, then restores the previous word if
  // obstructed. Keep the display and collision transforms in sync.
  const {pivot,motion}=this.control
  const angle=(this.rotations[5]||0)*65536/360
  return turnMatrix([0,angle,0],motion).setPosition(pivot).multiply(this.centering)
 }
 slide(){
  const p=this.position,origin=this.children[0].node.pos
  return this.control.motion.makeTranslation((p[0]-origin[0])/80,0,(p[2]-origin[2])/80)
 }
 colour(){
  const col=this.pose.b.color
  if(col!=null)return col
  if(this.key==='lamp'){
   const part=this.pose.ranges.find(r=>childOf(r.path,this.anchor.path)&&r.node.shape!=null&&r!==this.flash)
   const values=part?.node.colors||lib.meshes[part?.node.shape]?.colors
   const shade=values?.find(v=>v>=136&&v<184)
   if(shade!=null)return (shade-16)>>3
  }
  return defaultColour(this.pose.b)
 }
 soundPoint(){
  // Sound and vdist(me) use the pivot of the object running the
  // program. The ladder top, liquid and first slice are child meshes.
  const {pivot}=attachment(this.pose,this.anchor)
  return new Vector3(...sub(pivot,origin))
 }
 distance(){
  return viewDistance(this.play.view,this.soundPoint())
 }
 update(t,dt){
  if(!this.script)return
  this.time=Math.round(t*1000)
  this.script.host.fps=frameRate(dt)
  // The parent siren reads ON before the flash child can toggle it.
  this.siren?.run(this.time)
  this.script.run(this.time)
  const {pose,key,control:c}=this
  if(key==='hinge'){
   rotateJoint(pose,c)
   c.resolve?.()
  }else if(key==='mug'&&this.heights[0]!==this.height){
   this.height=this.heights[0]
   if(this.height>0){
    this.body.size[1]=this.height
    pose.resizeY(c.range,this.height/c.range.node.size[1])
   }
  }else if(key==='ladder'){
   const delta=new Vector3().setFromMatrixPosition(this.slide())
   if(!this.lastSlide?.equals(delta)){
    this.lastSlide=delta
    pose.shift(this.children[0],delta)
   }
  }else if(key==='miniradar'){
   this.radarTurn()
   this.body.rot[1]=this.rotations[5]||0
   pose.rotate(c.joint,this.body.rot[1]*Math.PI/180,1,c.pivot)
  }
 }
 returnToBuild(){
  // Destructor Brick 00061–00242 must see the falling edge of
  // marker 1 before its properties are read. This defuses a pending
  // random explosion even if the Detonators form is already closed.
  // A retired charge no longer runs this handler. Another script
  // can still write EXPLODE on that object after a collision.
  if(this.key!=='detonate'||this.dead)return
  this.script.markers[1]=0
  this.script.markers[4]=0 // Module.sub_5B6940, 005B7079
  this.script.run(this.time)
 }
 stop(){for(const clip of this.sounds.values())this.play.audio.stop(clip);this.sounds.clear()}
}
