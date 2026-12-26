// The small object scripts in the brick library manipulate other WLD
// objects by number. Give each placed copy its own coordinate registers,
// palette state and properties, including copies inside an imported kit.
import {Box3,Matrix4,Vector3} from 'three'
import {lib,unit,origin,spec,sub} from './data.js'
import {mousePixels} from './display.js'
import {localMatrix} from './geometry.js'
import {Script,field,frameRate} from './scl.js'
import {soundBindings,viewDistance} from './mixer.js'
import {asNumbers,readActivation} from './action.js'

const degrees=360/65536
const handle=n=>n.templateId??n.id
const contains=(range,path)=>range.path.every((v,i)=>path[i]===v)
const coord=['x','y','z']
const point=new Vector3()
const meshScale=m=>{
 m.elements[12]/=unit
 m.elements[13]/=unit
 m.elements[14]/=unit
 return m
}

class Parts{
 constructor(play,pose){
  this.pose=pose
  this.nodes=new Map()
  this.properties={}
  this.flags={}
  // SCL 113 reserves marker 60 for the section being bent. Other
  // palms see the same marker until that script releases the mouse.
  this.markers=play.cursor.markers
  const ranges=new Map(pose.ranges.map(r=>[r.node.id,r]))
  const add=(n,parent)=>{
   const id=handle(n)
   const range=ranges.get(n.id)
   const pos=parent?n.pos.slice():[0,0,0]
   const rot=n.rot?n.rot.map(v=>v*degrees):[0,0,0]
   const part={id,parent,range,node:n,pos,rot,size:n.size.slice(),cell:1,
    center:n.pivot||n.size.map(v=>Math.trunc(v/2)),
    ipos:pos.slice(),irot:rot.slice(),isize:n.size.slice(),children:[]}
   this.nodes.set(id,part)
   this.properties[id]=asNumbers(parent?n.props:{...n.props,...pose.b.changes})
   this.flags[id]=n.flags?.[0]||0
   part.children=(n.children||[]).map(c=>add(c,part))
   return part
  }
  this.root=add(spec(pose.b.key).root,null)
  this.properties[1026]=play.daylight.props
  this.properties[913]=lib.systems[913]
 }
 get(id){return this.nodes.get(id)}
 matrix(part){
  const pos=part===this.root&&this.base?sub(part.pos,this.base):part.pos
  const local=localMatrix({pos,rot:part.rot.map(a=>a/degrees),pivot:part.node.pivot},false)
  return part.parent?this.matrix(part.parent).multiply(local):local
 }
 absolute(p,part){
  return p.applyMatrix4(this.matrix(part)).multiplyScalar(1/unit)
   .applyMatrix4(this.pose.mesh.matrix).multiplyScalar(unit)
 }
 moving(part){
  if(!part?.range)return
  const range=part.range
  if(part.parent){
   part.pivot=part.center
   ;(this.pose.displayBodies??=new Map()).set(part.node.id,part)
  }
  const moving={part,movableRange:range,motion:new Matrix4(),previous:new Matrix4(),inverse:range.matrix.clone().invert()}
  ;(this.pose.motions??=[]).push(moving)
  return moving
 }
 transform(piece){
  return this.matrix(piece.part).multiply(piece.inverse)
 }
}

export class Mechanism {
 constructor(play,pose,control){
  this.play=play
  this.pose=pose
  this.control=control
  this.kind=control.kind
  this.serial=0
  this.sounds=new Map()
  const parts=this.parts=pose.parts??=new Parts(play,pose)
  const get=id=>parts.get(id)
  const me=handle(control.range.node)
  this.body=get(me)
  this.props=parts.properties[me]
  const code=lib.scl.programs[control.program].code
  const links=code.filter(([op])=>op===239).map(([,id])=>id)
  // A door rotates its leaf, leaving the frame fixed. The digger and
  // palm have several independently driven child joints. A lever rotates
  // itself and communicates with another object through a shared property.
  const moving=['door','drawer','palm','digger','jack'].includes(this.kind)?links:
   ['dish','lever','barrier'].includes(this.kind)?[me]:[]
  this.moving=moving.map(id=>parts.moving(get(id))).filter(Boolean)
  this.flag=this.kind==='pennant'?get(links[0]):null
  this.px=this.py=0
  const host={
   clockBase:play.clockBase,
   me,markers:parts.markers,objects:parts.properties,
   parent:id=>get(id)?.parent?.id||0,
   child:id=>get(id)?.children[0]?.id||0,
   numchild:id=>get(id)?.children.length||0,
   gsibling:(id,n)=>{
    const body=get(id)
    const list=body?.parent?.children
    return list?.[list.indexOf(body)+n]?.id||0
   },
   dflags:id=>field(parts.flags,id),
   'dead?':()=>+!!this.dead,kill:()=>{this.dead=true},
   actchild:(id,button)=>this.click(id,button),settrig:()=>{},
   mouseb:()=>this.pressed?this.buttons:0,mousex:()=>this.px,mousey:()=>this.py,
   ccel:id=>field(get(id),'cell',99),
   apos:(x,y,z,id,...out)=>{
    const v=parts.absolute(point.set(x,y,z),get(id))
    out.forEach((ref,i)=>ref?.write(origin[i]+Math.round(v.getComponent(i))))
   },
   Intersct:id=>this.collision(id),
   vdist:()=>this.distance(),
   setcols:(color,start,count,id)=>{
    const target=get(id)
    if(target?.range&&target.colour!==color){
     pose.setColour(target.range,color)
     target.colour=color
    }
   },
   'palette?':()=>Math.round(play.view.uniforms.paletteIndex.value)+1,
   ...soundBindings(play,this)
  }
  for(const [index,axis] of coord.entries()){
   for(const name of ['pos','size','rot','ipos','isize','irot']){
    const key=name[0]==='i'?'i'+axis+name.slice(1):axis+name
    // SCL evaluates both sides of &&. The first palm segment therefore
    // reads the rotation of object zero while comparing to its predecessor.
    host[key]=id=>field(id?get(id)[name]:[0,0,0],index,name.endsWith('rot')?98:99)
   }
   host[axis+'cent']=id=>get(id).center[index]
   // 42c5c2 returns the current viewpoint offset (58bb22), not the
   // effective camera eye at 58bb16.
   host[axis+'voff']=()=>play.rig?.offs[index]??(lib.view.size[index]>>1)
  }
  this.script=new Script(control.program,host)
 }
 // The digger extends its parent box towards the ground on entering
 // Play. Its SCL code compensates each child by exactly the same amount.
 // Measure from the new CAD parent, which may be a vehicle or a hinge.
 mountDigger(pos){
  const root=this.parts.root
  this.parts.base=pos.slice()
  root.pos=pos.slice()
  root.pivot=root.node.pivot||[0,0,0]
  const display=this.pose.displayBodies??=new Map()
  for(const part of [root,...root.children]){
   part.pivot??=part.center
   display.set(part.node.id,part)
  }
  this.update(0,0)
 }
 soundPoint(){return this.parts.absolute(point.fromArray(this.body.center),this.body)}
 distance(){
  return viewDistance(this.play.view,this.soundPoint())
 }
 collision(id){
  const space=this.play.space
  if(!space)return 0
  const target=this.parts.get(id)
  if(!target?.range)return 0
  // 10013640 tests the containing box BEFORE descending to a moving
  // leaf. A door's box includes the space it sweeps into. At small angles
  // a corner of the leaf extends a unit or two into the adjacent wall.
  const box=this.envelope??=new Box3()
  const matrix=this.trial??=new Matrix4()
  box.min.setScalar(0)
  box.max.fromArray(target.size).multiplyScalar(1/unit)
  box.applyMatrix4(matrix.multiplyMatrices(this.pose.mesh.matrix,meshScale(this.parts.matrix(target))))
  const ignore=other=>{
   if(other.pose===this.pose)return true
   const bounds=other.current.bounds
   return coord.some(k=>box.max[k]<=bounds.min[k]+1e-6||box.min[k]>=bounds.max[k]-1e-6)
  }
  let ground=false
  for(const part of this.moving){
   if(!part.solid||!contains(target.range,part.movableRange.path))continue
   const motion=meshScale(this.parts.transform(part))
   const trial=part.solid.trial.set(matrix.multiplyMatrices(this.pose.mesh.matrix,motion))
   const hit=space.query(trial,ignore)
   if(hit)return hit.node.id||-1
   if(trial.bounds.min.y<0&&trial.parts.some(v=>(v.contact||v).min[1]<0))ground=true
  }
  return ground?-1:0
 }
 click(id,button){
  const body=this.parts.get(id)
  if(button===0)readActivation(this,body?.node)
  if(!this.hit||button!==this.hit.button||!body?.range||!contains(body.range,this.hit.path))return 0
  this.hit=null
  return 1
 }
 pick(e,info){
  this.hit={path:info.path,button:e.button===2?13:0}
 }
 begin(e,info){
  this.pick(e,info)
  this.buttons=e.button===2?2:1
  this.pressed=true
  this.move(e)
  // Capture the initial position even when down and move arrive within
  // the same display frame. The script itself waits for button release.
  this.update(this.play.t,0)
 }
 move(e){
  if(e.buttons!=null)this.buttons=e.buttons&7
  ;[this.px,this.py]=mousePixels(this.play.view,e)
 }
 update(t,dt){
  if(this.dead)return
  this.script.host.fps=frameRate(dt)
  this.script.run(Math.round(t*1000))
  this.hit=null
  if(this.flag&&this.flag.cell!==this.cell){
   this.cell=this.flag.cell
   this.pose.frame(this.flag.range,this.cell)
  }
  for(const piece of this.moving){
   const transform=this.parts.transform(piece)
   if(piece.previous.equals(transform))continue
   piece.previous.copy(transform)
   this.pose.transform(piece.movableRange,transform)
   meshScale(piece.motion.copy(transform))
  }
 }
 stop(){
  for(const clip of this.sounds.values())this.play.audio.stop(clip)
  this.sounds.clear()
 }
}
