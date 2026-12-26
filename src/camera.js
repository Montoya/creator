// Navigation Control (world object 936). The VB buttons set marker 6.
// The script handles Target, Home, Examine, zoom, pan, hold delays and
// arena limits. All three position fields describe the corner of the
// 100-unit viewpoint object, whereas Three positions the eye at its centre.
import {Script,field} from './scl.js'
import {lib,spec,origin,unit,scale,sum,sub} from './data.js'
import {structureBox} from './body-selection.js'
import {viewport} from './display.js'
import {storedDegrees} from './numeric.js'
import {screenScale} from './projection.js'

const rad=Math.PI/180
const units=p=>scale(p,unit).map(Math.round)
const absolute=p=>sum(origin,units(p))
const fromAbsolute=p=>scale(sub(p,origin),1/unit)
const angle=v=>((v%360)+360)%360
const toEye=({focus,pitch,azimuth,range})=>{
 const c=Math.cos(pitch)
 return sum(focus,scale([Math.sin(azimuth)*c,Math.sin(pitch),-Math.cos(azimuth)*c],range))
}

// Master Controller invokes object 887 before a horizontal drag. The
// procedure changes the pitch one degree at a time, raising or lowering
// the eye to keep the grabbed point at its original screen position.
export function adjustHorizon(view,point){
 const eye=absolute(toEye(view))
 const {ry,cy}=view.screen||screenScale(viewport.width,viewport.height)
 const state={y:eye[1]-lib.view.size[1]/2,pitch:storedDegrees(view.pitch)}
 const host={
  me:887,budget:250000,
  xview:()=>eye[0],yview:()=>field(eye,1,99),zview:()=>eye[2],
  yviewr:()=>storedDegrees(view.azimuth),xvroff:()=>field(state,'pitch',98),
  ypos:()=>field(state,'y',99),
  yconsize:()=>ry,yconcent:()=>cy,yscale:()=>2,zscale:()=>1
 }
 const vm=new Script('tilt',host)
 vm.locals.splice(0,3,...absolute(point))
 if(Math.abs(view.pitch)>1.35)return
 vm.run()
 if(!vm.locals[3])return
 const pitch=state.pitch*rad
 const offset=toEye({...view,pitch,focus:[0,0,0]})
 view.restore({pitch,focus:sub(fromAbsolute(eye),offset)})
 return true
}

// SCL 1024 checks the free viewpoint after the movement controller.
// Position is the lower corner of the camera parent, in VRT units.
export function freeViewpoint(view,pos,angle){
 const fields={...lib.systems[1024],ATTACHED:0}
 const host={
  me:1024,markers:{1:0},objects:{1024:fields,953:lib.arena,1125:lib.systems[1125]},
  getvp:()=>1,parent:()=>1023,
  Intersct:()=>fields.COLLIDING&&view.obstructed?.(pos)?1:0,
  yrot:()=>field(angle,1,98)
 }
 const offs=scale(lib.view.size,.5),extra=[0,0,0]
 for(const [i,k]of ['x','y','z'].entries()){
  host[k+'pos']=()=>field(pos,i,99)
  host[k+'size']=()=>lib.view.size[i]
  host[k+'voff']=()=>field(offs,i,99)
  host[k+'vroff']=()=>field(i===0?angle:extra,i,98)
 }
 // The standard-view branch of SCL 1024 enforces the pitch, ground
 // and outer arena limits. Initialise its last good position on capture.
 const vm=new Script('viewpoint',host)
 vm.locals[6]=pos.slice()
 vm.locals[18]=angle.slice(0,2)
 return vm
}

// The script's centre, orbit pitch and distance survive between button
// presses. The displayed eye is rounded to world units and the camera
// angles are signed words, so the centre cannot be reconstructed exactly
// from a rendered frame. The idle pass integrates free movement.
const navigationMemory=new WeakMap()
// CREATOR.VRT stores both a viewpoint object and an orbit target.
// The Z coordinate of object 1023 is one unit behind the value
// obtained from the full-precision Home orbit. The original viewer
// can display either before its first navigation command.
export function storedView(view){
 const l=new Script('navigation',{me:936}).locals
 const eye=fromAbsolute(sum(lib.view.pos,scale(lib.view.size,.5)))
 const range=l[12]/unit,pitch=l[26]*rad,azimuth=-l[28]*rad
 const focus=sub(eye,toEye({focus:[0,0,0],range,pitch,azimuth}))
 navigationMemory.set(view,{range,focus:focus.slice(),pitch,azimuth,locals:l})
 return {focus,range,pitch,azimuth}
}
// 03910 clears marker 6 on entry to the camera list. The three
// coordinates already written by Mouse3D are still the next orbit's
// centre. Preserve them separately from the visible eye and range.
export function endTargetPreview(view){
 if(view.targetPoint){
  const {vm}=new Navigation(view,0)
  navigationMemory.set(view,{...view.snapshot(),locals:vm.locals})
 }
 view.clearTarget()
}

export class Navigation {
 constructor(view,action,hit={},held=false){
  this.view=view
  const {focus,range,pitch,azimuth}=view
  const size=lib.view.size
  this.half=scale(size,.5)
  const pos=this.pos=sub(absolute(toEye(view)),this.half)
  const rot=this.rot=[storedDegrees(pitch),storedDegrees(-azimuth)]
  const target=hit.brick
  const dest=absolute(hit.point||focus)
  const flags=[0,target&&spec(target.key).scenery?0x4000:0]
  this.held=held
  this.target=action===11
  this.startRange=range
  const host={
   me:936,markers:{6:action},objects:{885:{Mouse:1},953:lib.arena,1024:{ATTACHED:0},1125:{'DISPLAY VIEWPOINTS':0}},
   vattach:()=>1024,parent:()=>1023,child:()=>1024,
   xvroff:()=>field(rot,0,98),yrot:()=>field(rot,1,98),
   dflags:id=>field(flags,id),
   apos:(x,y,z,id,a,b,c)=>{a.write(x+pos[0]);b.write(y+pos[1]);c.write(z+pos[2])},
   Mouse3D:(_,obj,x,y,z)=>{
    obj.write(+!!target)
    x.write(dest[0]);y.write(dest[1]);z.write(dest[2])
    return 1
   },
   StrucDim:(_,x,y,z,w,h,d)=>{
    // sub_1000c060 temporarily selects the whole linked structure.
    const box=hit.box||(target&&structureBox(target,hit.items||[target],hit.info?.node))||{min:hit.point,size:[0,0,0]}
    const p=absolute(box.min),s=units(box.size)
    x.write(p[0]);y.write(p[1]);z.write(p[2])
    w.write(s[0]);h.write(s[1]);d.write(s[2])
   },
   setmsimg:()=>{},
   // Keep a short pick until the first script pass. At 02076 a long
   // pick also keeps 936 waiting after the camera reaches its target.
   mouseb:()=>+(this.held||this.target||view.worldButtons||0),
   fireevnt:(id,v)=>{
    if(id===6)this.dial=v
   }
  }
  for(const [i,k]of ['x','y','z'].entries()){
   host[k+'pos']=()=>field(pos,i,99)
   host[k+'size']=()=>size[i]
  }
  const vm=this.vm=new Script('navigation',host)
  const l=vm.locals,p=absolute(focus)
  l[3]=p[0];l[4]=p[1];l[5]=p[2];l[12]=Math.round(range*unit)
  l[22]=pos[0];l[23]=pos[1];l[24]=pos[2];l[25]=p
  l[26]=Math.fround(pitch/rad);l[28]=l[39]=l[41]=Math.fround(angle(-azimuth/rad))
  const saved=navigationMemory.get(view)
  if(saved&&pitch===saved.pitch&&azimuth===saved.azimuth&&range===saved.range&&focus.every((x,i)=>x===saved.focus[i])){
   for(const i of [3,4,5,12,26,39,41])l[i]=saved.locals[i]
   l[25]=l.slice(3,6)
   // Idle pass with marker 6 cleared reads back the viewpoint yaw.
   l[28]=rot[1]
  }
  // While Target waits, 00890 writes the Mouse3D result directly
  // to the orbit centre. A command that supersedes the pick uses
  // those three words. nOldXYZ and nDist are still the previous
  // values. Invalid points restored nOldXYZ at 00947–00969.
  if(view.targetPoint){
   if(action<10)l.splice(3,3,...absolute(view.targetPoint))
   view.targetPoint=null
  }
  navigationMemory.delete(view)
 }
 // VB writes marker 6 even inside a long-running command. At waitf
 // the script resumes at its saved instruction with the same locals.
 // Examine reads the new marker on every rotation step (03432).
 // Home and Target finish the current approach and clear it (02162).
 command(code,held=false){
  if(!this.vm.pc)return false
  this.vm.markers[6]=code
  this.held=held
  return true
 }
 // SCL 936, 00561–00750. With marker 6 clear the script tracks
 // changes to the parent position and the yaw of its child. Tilting
 // the eye leaves the pitch of the Examine orbit independent.
 track(ms,pos,angle){
  for(let i=0;i<3;i++)this.pos[i]=pos[i]
  this.rot[0]=angle[0];this.rot[1]=angle[1]
  return this.step(ms)
 }
 // SS3D visits 936 before 1024, even after a waitf in a held button.
 // Only the attempted parent position is rolled back at a collision.
 // The zoom distance and orbit target keep advancing inside 936.
 advance(ms){
  this.guard??=freeViewpoint(this.view,this.pos,this.rot)
  const playing=this.view.playScene?1:0
  this.guard.markers[1]=playing
  this.guard.objects[1024].COLLIDING=playing
  return this.step(ms)
 }
 step(ms){
  const done=this.vm.run(Math.round(ms))
  this.guard?.run(Math.round(ms))
  this.target=false
  const l=this.vm.locals
  const eye=fromAbsolute(sum(this.pos,this.half))
  const pitch=rad*this.rot[0],azimuth=-rad*this.rot[1]
  const goal=fromAbsolute(l.slice(3,6))
  // Only the interpolation at 01970 needs a live distance. By the
  // wait for mouse release at 02079 the script has already stored
  // its integer distance. Another button may have changed marker 6.
  const range=Math.max(1.25,this.vm.offset===1971?Math.hypot(...sub(goal,eye)):l[12]/unit)
  const offset=toEye({focus:[0,0,0],pitch,azimuth,range})
  const focus=sub(eye,offset)
  if(done)navigationMemory.set(this.view,{range,focus:focus.slice(),azimuth,pitch,locals:l})
  return {done,eye,range,focus,azimuth,pitch}
 }
}
