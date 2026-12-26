import {Vector3} from 'three'
import {attachment} from './attachment.js'
import {cameraWords,orientation,vectorAngles} from './numeric.js'
import {Script,field} from './scl.js'
import {displace,moveLens} from './proportional.js'
import {lib,unit,scale,sum,sub,origin} from './data.js'

const deg=Math.PI/180
const vec=p=>new Vector3(p[0],p[1],-p[2])
const pathIs=(path,parent)=>path.length===parent.length&&parent.every((n,i)=>n===path[i])
const positions=p=>sum(origin,scale(p,unit)).map(Math.round)
const world=p=>scale(sub(p,origin),1/unit)
const step=360/65536
const word=v=>Math.round(v/step)<<16>>16


// 1125 uses two different anchors on a bike. Its small monitor is
// attached to the rider's face. Full-size first person uses the mount on
// the bike. A camera in a compound part may turn with its parent script.
export function locateEye(pose,actor){
 const {ranges,mesh}=pose
 const camera=actor.type==='Camera'
 const control=pose.controls.find(c=>camera?c.action==='hinge'&&c.range.node.flags?.[0]&8192:c.action.startsWith('minifig'))
 const source=ranges.find(r=>r.node.flags?.[0]&(camera?0x2000:0x20))||control?.range||ranges[0]
 const first=actor.builtIn?control.range.path:source.path
 const select=path=>ranges.find(r=>pathIs(r.path,path))
 const path=[...first,...(camera?[1,0,0]:[3,0])]
 const range=select(path)||source
 // The lens can see the underside of the driver's hat at the top
 // of the windscreen. Let GRMIX's near plane clip the head normally.
 actor.eye={mesh,range,control,pose,source,lenses:new Map()}
}

// Arot subtracts the local angles. Orient composes the matrices. These
// are distinct when a seated pilot banks or a walker tilts its head.
function movingLens(actor,range){
 const {lenses,pose}=actor.eye
 const vehicle=pose.actor?.runtime||actor.runtime
 if(!vehicle||pose.hinge||actor.camera||pose.debris)return
 if(!lenses.has(range)){
  const part=Array.from(vehicle.bodies.values()).find(body=>body.pose===pose&&body.range===range)
  lenses.set(range,part)
 }
 let body=lenses.get(range)
 if(!body)return
 const absolute=vehicle.absolutePoint(body.id,range.node.size.map(v=>v>>1))
 const pivot=vehicle.absolutePoint(body.id,body.pivot)
 const chain=[]
 while(body.id){
  chain.push(body.rot.map(word))
  body=vehicle.body(body.parent)
 }
 const yaw=chain.reduce((angle,rot)=>angle+rot[1],0)<<16>>16
 return {absolute,pivot,angles:orientation(chain),yaw:yaw*step}
}

export function mount(actor,range=actor.eye.range){
 return movingLens(actor,range)||attachment(actor.eye.pose,range,undefined,actor.eye.control)
}

export function aim(camera,position,rotation,yaw=0){
 const p=world(position)
 const [x,y,z]=rotation
 // 40F343 subtracts the viewpoint's yaw before applying the local
 // view rotation. Keep all 16 bits through the GRMIX projection.
 camera.position.copy(vec(p))
 camera.rotation.set(-x*deg,(y-yaw)*deg,z*deg,'YXZ')
 camera.userData.skyParentYaw=word(-yaw)
 camera.updateMatrixWorld()
}

// The free camera's 100-unit parent is stored by its lower corner.
// Only the full view adds the offset to its centre. SCL 1125 sends the
// saved parent location itself to viewport 2 (02354–02407).
export function freeCamera(camera){
 const {x,y,z}=camera.position
 const pos=sub(positions([x,y,-z]),[50,50,50])
 const [pitch,yaw]=cameraWords(camera)
 return {pos,rotation:[pitch*step,-yaw*step]}
}
export class Viewpoint{
 constructor(play,fromPreview=false){
  this.play=play
  this.awaitingList=fromPreview
  const {pos,rotation}=freeCamera(play.view.camera)
  this.pos=pos
  this.offs=[50,50,50]
  this.rot=[25,0,0]
  this.yaw=[0]
  this.type=39
  this.props={...lib.systems[1024],ATTACHED:2,'USER-CONTROL':0}
  const host={
   me:1024,markers:{1:1},objects:{1024:this.props,953:lib.arena,1125:lib.systems[1125]},
   'vis?':()=>+this.visible,Intersct:()=>0,
   setvp:()=>{},getvp:()=>1,vtype:()=>this.type,setvtype:n=>{this.type=n},
   parent:id=>id===1024?1023:0,
   yrot:()=>field(this.yaw,0,98),
   orient:(id,x,y,z)=>{
    const angles=this.target.angles
    ;[x,y,z].forEach((slot,i)=>slot?.write(angles[i]*step))
   },
   arot:(id,x,y)=>y.write(-this.target.yaw),
   apos:(x,y,z,id,tx,ty,tz)=>{
    const p=id===this.props.ATTACHED?this.target.absolute:sum(this.pos,[x,y,z])
    tx?.write(p[0]);ty?.write(p[1]);tz?.write(p[2])
   },
   angle3d:(a,b,elevation)=>{
    const [pitch,yaw]=vectorAngles(...sub(this.target.pivot,sum(this.pos,[50,50,50])).map(Math.trunc))
    elevation.write(pitch*step)
    return yaw*step
   }
  }
  for(const [i,name] of ['x','y','z'].entries()){
   host[name+'pos']=()=>field(this.pos,i,99)
   host[name+'size']=id=>id===this.props.ATTACHED?this.size[i]:100
   host[name+'cent']=()=>50
   host[name+'voff']=()=>field(this.offs,i,99)
   host[name+'vroff']=()=>field(this.rot,i,98)
  }
  this.script=new Script('viewpoint',host)
  if(fromPreview){
   // The VB forms set TYPE to Follow before opening the list. SCL
   // 1024 has already visited the free camera with this type. Keep its
   // position and heading so the first update takes the distance and
   // angular offsets into account (01884–02147), even for a still lens.
   this.rot[0]=rotation[0]
   this.yaw[0]=rotation[1]
   this.script.locals[4]=1
  }else{
   // A direct attachment without the preview has no previous mode.
   this.script.locals[4]=-1
  }
 }
 move(input,speed){
  if(this.type===35)return moveLens(this.offs,this.rot,input,speed)
  const angle=[this.rot[0],this.yaw[0]]
  if(!displace(this.pos,angle,input,speed,this.type))return
  this.rot[0]=angle[0]
  this.yaw[0]=angle[1]
 }
 update(a,mode,defer=false){
  // The instrument panel closes on SCLEvent(4,6). Object 1024
  // follows the adopted head until vis? fails on the last frame.
  const {pose}=a.eye
  this.visible=pose.debris?pose.mesh.visible:!a.destroyed
  if((a.destroyed||pose.debris)&&this.play.app.panel.page==='follow')this.play.app.panel.show('main')
  if(this.visible)this.target=mount(a)
  this.size=a.eye.range.node.size
  this.props.TYPE=[0,1,0,2][mode]
  this.props['USER-CONTROL']=+this.play.controlled
  if(a.runtime){
   this.script.counters=a.runtime.counters
   this.script.markers=a.runtime.markers
  }
  this.script.run(Math.round(this.play.t*1000))
  if(!this.props.ATTACHED){if(!defer)this.play.free();return}
  if(!defer)this.present()
 }
 present(){
  aim(this.play.view.camera,sum(this.pos,this.offs),this.rot,this.yaw[0])
 }
}
