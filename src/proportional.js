// The frmViz console sends six signed shorts once per original
// frame. The standard camera uses profile 39, "Fly No Z 5 Hi", in CFG.
// The right button engages X and Y instead of yaw and Z.
import {lib,clamp,unit,origin,sum,sub,scale} from './data.js'
import {Navigation,freeViewpoint} from './camera.js'
import {cameraWords,sine,storedDegrees} from './numeric.js'
import {FrameClock} from './time.js'

const tau=Math.PI*2,rad=tau/360
const shortAngle=tau/65536
import {vbRound} from './percent.js'
export const speedValue=setting=>vbRound(3.75*setting)+25
export const speedIcon=setting=>1+Math.floor(setting*4/100)

export function canGrab(x,y,isTilt,right,large){
 if(isTilt)return !right&&Math.abs(y-34)<15
 return Math.abs(x-(large?50:39))<15
}

export function controlOffset(x,y,isTilt,large){
 const half=large?50:39
 const limit=isTilt?(large?35:25):half
 return [isTilt?0:clamp(x,-half,half),clamp(y,-limit,limit)]
}

export function clipPosition(x,y,isTilt,large){
 const start=large?150:116
 return isTilt?[0,(large?55:43)-y]:[start-x,start-y]
}

export function movement({x=0,y=0,tilt=0,right=false,large=false},setting){
 // frmViz.speedslider_Cursormoved, unknown_33 / unknown_34, and
 // Viz_GetMovementValues at 005d24f0. A half-way result rounds to even.
 const speed=speedValue(setting)
 const max=large?50:39,maxTilt=large?35:25
 const dx=clamp(x,-max,max),dy=clamp(vbRound(y),-max,max)
 const raw=[
  right?dx*speed:0,
  right?-dy*speed:0,
  right?0:-dy*speed,
  -clamp(vbRound(tilt),-maxTilt,maxTilt)*(200+speed),
  right?0:dx*(-400-.6*(speed-50)),
  0
 ]
 return raw.map(n=>vbRound(n)||0)
}

// VIS.DEV 10003976. The mouse controller shares the viewpoint's
// six movement actions with the console. Each axis has a dead zone
// measured from the movable centre and a signed power-of-two scale.
export function mouseInputs({x,y,width,height,buttons},type=39){
 const {axes,deadzone,flags}=lib.mouse
 const bank=buttons&1&&flags&128?1:buttons&2&&flags&512?2:0
 const result=[0,0,0,0,0,0]
 for(let i=0;i<2;i++){
  const axis=axes[bank][i],delta=i?y:x
  const offset=Math.abs(delta)-2*deadzone[type][axis]
  if(offset<=0)continue
  const amount=Math.trunc(offset*65536/(i?height:width))
  const shift=lib.sensitivity[type][axis]-12
  const speed=Math.min(32767,shift<0?amount>>-shift:amount<<shift)
  result[axis]=(axis===0?1:-1)*Math.sign(delta)*speed||0
 }
 return result
}

export function inputs(control,setting,type=39){
 if(control.mouse)return mouseInputs(control.mouse,type)
 // SS3DLEGO.EXE 00489880. Each signed value selects one of two actions.
 return movement(control,setting).map((n,i)=>{
  const s=lib.sensitivity[type][i]-12
  const mag=s<0?Math.abs(n)>>(-s):Math.abs(n)<<s
  return Math.sign(n)*Math.min(mag,32767)+0
 })
}
const absolute=v=>sum(scale(v,unit).map(Math.round),origin)

// Profile 35 dispatches View Move actions. 480360 and 480640
// translate the console offset using the existing local yaw. Yaw and
// pitch are dispatched afterwards, before 1024 centres the lens.
export function moveLens(offs,rot,control,setting){
 const [right,up,forward,tilt,turn]=inputs(control,setting,35)
 const yaw=Math.round(rot[1]*rad/shortAngle)
 const s=sine(yaw),c=sine(yaw+16384)
 offs[0]+=Math.floor((right*c-forward*s+8192)/16384)
 offs[1]+=up
 offs[2]+=Math.floor((forward*c+right*s+8192)/16384)
 rot[0]=(Math.round(rot[0]*rad/shortAngle)-tilt<<16>>16)*360/65536
 rot[1]=(yaw+turn<<16>>16)*360/65536
}

export function displace(pos,angle,control,setting,type=39){
 const values=inputs(control,setting,type)
 if(!values.some(Boolean))return false
 const [right,up,forward,tilt,turn]=values
 // 40e35f -> 47f2b8 -> 489860 sends WM_USER+24 once per engine
 // frame. 47f855 turns the viewpoint before 41eeab rotates velocity.
 // Looking down leaves forward movement parallel to the ground.
 if(turn)angle[1]=(Math.round(angle[1]*rad/shortAngle)-turn<<16>>16)*360/65536
 if(tilt)angle[0]=(Math.round(angle[0]*rad/shortAngle)-tilt<<16>>16)*360/65536
 const yaw=Math.round(angle[1]*rad/shortAngle)
 const s=sine(yaw),c=sine(yaw+16384)
 pos[0]+=Math.floor((right*c+forward*s+8192)/16384)
 pos[1]+=up
 pos[2]+=Math.floor((forward*c-right*s+8192)/16384)
 return true
}

export class ProportionalCamera {
 constructor(view){
  this.view=view
  this.time=0
  this.clock=new FrameClock()
  this.half=scale(lib.view.size,.5)
  const {x,y,z}=view.camera.position
  const pos=this.pos=sub(absolute([x,y,-z]),this.half)
  const angle=this.angle=[storedDegrees(view.pitch),storedDegrees(-view.azimuth),0]
  this.script=freeViewpoint(view,pos,angle)
 }
 advance(control,speed,dt){
  const {view,pos,angle}=this
  const frames=this.clock.consume(dt*1000)
  let state
  if(!frames)return
  // 005B81C6 enables collision in Play and 005B716D clears it in
  // Build. A held mouse direction can outlive either mode change.
  const playing=view.playScene?1:0
  this.script.objects[1024].COLLIDING=playing
  this.script.markers[1]=playing
  for(let i=0;i<frames;i++){
   if(!displace(pos,angle,control,speed))return
   this.time+=this.clock.period
   this.script.run(this.time)
   this.navigation??=new Navigation(view,0)
   state=this.navigation.track(this.time,pos,angle)
   // The viewer still visits distance-dependent shapes on intermediate
   // 25 Hz steps when the browser paints only the last step of a batch.
   if(i+1<frames&&view.display&&view.multiplier===1&&!view.playScene){
    view.orient(state)
    view.hitList=null
    view.display.projector.advanceDetail(view,view.camera,cameraWords(view.camera))
   }
  }
  const {focus,pitch,azimuth,range}=state
  Object.assign(view,{focus,pitch,azimuth,range})
  view.update(true)
 }
}
