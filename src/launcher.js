import {soundBindings} from './mixer.js'
import {Vector3} from 'three'
import {attachment} from './attachment.js'
import {Script,field} from './scl.js'
import {lib,unit,sub,origin} from './data.js'
import {ProjectilePool} from './projectiles.js'

const degrees=360/65536

// A launcher has a separate SCL program on its reusable projectile. Keep
// both programs' object IDs local, including in a nested kit or vehicle.
export class Launcher{
 constructor(play,pose,control){
  this.pose=pose;this.play=play;this.control=control
  const part=control.range.node
  this.sounds=new Map();this.serial=0
  this.armed=part.children.length===9
  const pool=this.armed?(play.projectiles??=new ProjectilePool(play)):null
  const nodes={1:part}
  const positions={}
  const objects={}
  const heights={}
  const parts=[]
  for(const [index,n] of part.children.entries()){
   const key=index+2
   nodes[key]=n
   positions[key]=[...n.pos]
   heights[key]=n.size[1]
   const range=control.child(index)
   if(range)parts.push({key,n,range,oldY:n.pos[1],height:n.size[1]})
  }
  this.parts=parts;this.positions=positions;this.heights=heights
  const activate=key=>{
   // Activate and ActChild consume the click flag at the object they
   // read. Some saved platforms still carry clicks from an earlier run.
   const n=nodes[key]
   if(n&&(n.flags?.[4]&1||play.app?.ed?.hitObjects?.get(pose.b.id)?.has(n.id))){
    this.consumed??=new Set()
    this.consumed.add(n.id)
   }
   const yes=this.clicked
   this.clicked=false
   return +!!yes
  }
  const absolute=(key,point)=>attachment(pose,control.child(key-2),point)
  const host={
   clockBase:play.clockBase,
   me:1,markers:{1:1},objects,
   actchild:activate,activate,
   mouseb:()=>+!!this.pressed,
   Mouse3D:(mode,target,x,y,z)=>{x.write(0);y.write(mode===3?0:this.pull||0);z.write(0);return 1},
   child:key=>key===975?pool.stock[0]||0:2,
   adopt:(_,id)=>{
    const shot=this.shot=pool.take(pose)
    objects[id]=shot.props
    positions[id]=shot.pos
    nodes[id]=lib.projectile
    return 1
   },
   unkill:()=>{this.shot.dead=false},'dead?':()=>+!!this.shot?.dead,
   'vis?':key=>key===this.shot?.id?+this.shot.mesh.visible:+!this.fired,
   vis:()=>{this.fired=false;pose.visible(control.child(0),true)},
   invis:()=>{this.fired=true;pose.visible(control.child(0),false);this.shot.draw()},
   ...soundBindings(play,this),
   ypos:key=>field(positions[key],1,99),
   xpos:key=>field(positions[key],0,99),
   zpos:key=>field(positions[key],2,99),
   ysize:key=>field(heights,key,99),
   // SS3D reads initial size from attribute 15 and position from 21.
   // All five shipped springs lack 21. Their iypos reference reads zero,
   // even when the current local Y is 343, so the height can be negative.
   iysize:key=>nodes[key].size[1],iypos:()=>0,
   xcent:key=>nodes[key].pivot[0],ycent:key=>nodes[key].pivot[1],zcent:key=>nodes[key].pivot[2],
   xrot:()=>field(this.shot.angles,0,98),yrot:()=>field(this.shot.angles,1,98),zrot:()=>field(this.shot.angles,2,98),
   apos:(x,y,z,key,tx,ty,tz)=>{
    const p=absolute(key,[x,y,z]).absolute
    tx.write(p[0]);ty.write(p[1]);tz.write(p[2])
   },
   orient:(key,x,y,z)=>{
    const a=absolute(key).angles
    x.write(a[0]*degrees);y.write(a[1]*degrees);z.write(a[2]*degrees)
   },
  }
  this.script=new Script(this.armed?'catapult':'forklift',host)
 }
 soundPoint(){
  const {pivot}=attachment(this.pose,this.control.range)
  return new Vector3(...sub(pivot,origin))
 }
 begin(e,info){
  if(this.fired)return false
  const index=info?.path[this.control.range.path.length]
  if(!(this.armed?[0,5,6]:[4,5]).includes(index))return false
  this.pressed=this.clicked=true
  this.pull=0
  this.move(e)
  return true
 }
 move({clientX,clientY}){
  if(this.pressed)this.pointer={clientX,clientY}
 }
 update(t){
  if(this.pressed&&this.pointer){
   // CFG picks on the press. Mouse3D(3) in the spring script takes
   // the drag origin on its next visit, after any intervening move.
   if(this.clicked){
    const node=this.control.child(this.armed?5:4).node
    this.anchor=this.play.view.movingPoint(this.pointer,this.play,{pose:this.pose,node})
   }
   const y=this.play.view.vertical(this.pointer,this.anchor)
   this.pull=Math.round((y-this.anchor[1])*unit)
  }
  this.script.run(Math.round(t*1000))
  for(const piece of this.parts){
   const {key,n,range}=piece
   const y=this.positions[key][1],height=this.heights[key]
   if(piece.oldY===y&&piece.height===height)continue
   piece.oldY=y;piece.height=height
   if(key===2&&this.fired)continue
   this.pose.lift(range,y-n.pos[1],height/n.size[1])
  }
 }
 stop(){
  for(const clip of this.sounds.values())this.play.audio.stop(clip)
  this.sounds.clear()
 }
}
