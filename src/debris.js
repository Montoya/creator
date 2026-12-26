import {Euler,Vector3,Quaternion} from 'three'
import {lib,origin,unit} from './data.js'
import {wrapBounds} from './numeric.js'
import {cadRandom as draw} from './random.js'

// The two math paths in LEGO CAD use integer world positions and keep
// the 32-bit constants from the original data segment. Truncating at the
// origin of the editor instead would move some bricks one unit further.
const trunc=n=>Math.trunc(n)+0
const ms=Math.fround(.001), horizontal=Math.fround(-1/600)
export const manhattan=([x,y,z])=>Math.abs(x)+Math.abs(y)+Math.abs(z)
export function impulse(point,pos,size,random=draw){
 // 10002114. The blast point has already been lowered by the reach.
 const delta=pos.map((n,i)=>n+trunc(size[i]/2)-point[i])
 const distance=manhattan(delta)
 const direction=distance?delta.map(v=>trunc(4096*v/distance)):[0,2560,0]
 const speed=128+(random()&127)
 return direction.map((v,i)=>v*speed*(i===1?2:1)+(((random()&16383)-8191)<<6))
}

// 100023c0. An impact resets the arc's launch position and time. Horizontal
// speed survives a bounce. The three angular rates get cycled and halved.
export function advance(f,now,random=draw){
 const t=Math.fround((now-f.start)*ms)
 const [x,y,z]=f.pos, [vx,vy,vz]=f.velocity
 const h=trunc(y+(trunc(vy/600)-800*t)*t)
 const p=f.current
 p[0]=trunc(x-vx*t*horizontal)
 p[1]=h
 p[2]=trunc(z-vz*t*horizontal)
 if(h<0&&vy>15000){
  p[1]=-h
  f.velocity[1]=trunc(vy/2)
  f.pos=p.slice()
  f.start=now
  const [a,b,c]=f.spin
  f.spin=[trunc(b/2),trunc(c/2),trunc(a/2)]
 }else if(h<0&&vy!==0){
  p[1]=0
  f.velocity.fill(0)
  f.spin.fill(0)
  f.pos=p.slice()
  f.start=now-(random()&2047)-7000
 }
 return p[1]>=0&&t<10
}

// Adoption places each new root at the front. A brick already at
// the root without a spare wrapper retains its old position in the list.
let serial=0
export function adoptRoot(){return --serial}
export function flightFrame(child,parent,rank){
 return {child,parent,order:rank??adoptRoot()}
}
const rotation=new Euler(0,0,0,'YXZ')
const offset=new Vector3()
const zero=[0,0,0]
const dt=Math.PI*2/65536
function angles([x,y,z]=zero){
 return rotation.set(-x*dt,y*dt,-z*dt)
}
// The first 50 fragments borrow a spinning parent from WLD object
// 1126. Once empty, further pieces get linear motion only. A released
// parent returns to the pool. CAD updates in launch order, so simultaneous
// impacts always draw their landing timers in that same order.
export class FragmentPool{
 constructor(random=draw){
  this.active=[]
  this.returned=[]
  this.stock=lib.fragmentStock.slice()
  this.random=random
 }
 get available(){return this.stock.length}
 launch(mesh,now,point,box){
  const id=this.stock.shift()
  const wrapped=!!id
  // Apos(0,0,0) is evaluated before adoption. Wrap then fits the
  // rotated child in its new parent before assigning velocity.
  const {child}=box
  if(wrapped){
   const root={pos:[0,0,0]}
   wrapBounds(root,[child],q=>q.rot,false)
   box={...root,child}
  }
  const f=new Debris(mesh,now,point,box,id,this.random)
  this.active.push(f)
  return f
 }
 spin(now){
  for(const f of this.active)f.rotate(now)
 }
 update(now){
  let kept=0
  for(const f of this.active){
   f.update(now,this.random)
   if(f.mesh.visible)this.active[kept++]=f
   else{
    if(f.pose){
     // UpdateFragment moves a wrapped child to the front on landing.
     // An unwrapped brick already belongs to the scene root.
     if(f.wrapped)f.frame.order=adoptRoot()
     this.returned.push(f.pose.b.id)
    }
    if(f.wrapped)this.stock.unshift(f.id)
   }
  }
  this.active.length=kept
 }
}
class Debris {
 constructor(mesh,now,point,{pos,size,child,rank},id,random){
  this.id=id
  const wrapped=this.wrapped=!!id
  this.size=size
  this.mesh=mesh
  this.launched=this.start=now
  this.pos=pos
  this.current=pos.slice()
  this.spin=wrapped?pos.map(()=>(random()&4095)-2048):[0,0,0]
  this.velocity=impulse(point,pos,size,random)
  this.half=size.map(n=>trunc(n/2))
  mesh.userData.debris=true
  // Decomposing the previous 14-bit hinge transform can leave a small
  // non-unit scale. The new parent starts with an identity matrix.
  mesh.scale.set(1,1,1)
  const parent=wrapped?{node:{id,flags:[0,128]},size,pos:this.current,pivot:this.half,rot:[0,0,0]}:null
  this.frame=mesh.userData.flight=flightFrame({...child,pos:parent?child.pos:this.current},parent,rank)
  // Geometry has the catalogue root's rotation already baked in. The
  // reparented part now carries only its own current rotation. A former
  // driver's yaw or a folded hinge must not also rotate the new fragment.
  const rest=child.node.pivot||zero
  const local=new Quaternion().setFromEuler(angles(child.rot))
  this.q=new Quaternion().setFromEuler(angles(child.node.rot)).invert().premultiply(local)
  this.pivot=new Vector3().fromArray(this.half)
  if(parent)this.pivot.sub(offset.fromArray(child.pos))
  this.pivot.sub(offset.fromArray(child.pivot))
  this.pivot.add(offset.fromArray(rest).applyQuaternion(this.q))
  this.pivot.add(offset.fromArray(child.pivot).sub(new Vector3(...rest)).applyQuaternion(local))
  this.pivot.multiplyScalar(1/unit)
  this.draw()
 }
 draw(){
  const {mesh}=this
  angles(this.frame.parent?.rot)
  mesh.quaternion.setFromEuler(rotation).multiply(this.q)
  offset.copy(this.pivot).applyEuler(rotation)
  for(let i=0;i<3;i++)mesh.position.setComponent(i,(this.current[i]+this.half[i]-origin[i])/unit)
  mesh.position.sub(offset)
  mesh.updateMatrix()
 }
 // SS3DLEGO.EXE 0041f222 applies property 5 before the program walk.
 // A truck visited before 913 sees the new spin but the old position.
 rotate(now){
  const {parent}=this.frame
  if(!parent||this.rotationTime===now||now===this.start)return
  this.rotationTime=now
  for(let i=0;i<3;i++)parent.rot[i]=(parent.rot[i]+this.spin[i])<<16>>16
 }
 update(now,random){
  const {mesh}=this
  // A piece launched before the master script was still stationary
  // when the viewer advanced the angular rates at frame start.
  // 100023C0 tests the floor even when the two timer readings
  // coincide. A projectile wrapped just below ground level can
  // already bounce at t = 0 and start its first visible arc there.
  if(!mesh.visible)return
  this.rotate(now)
  if(!advance(this,now,random)){
   mesh.visible=false
   const {child}=this.frame
   // Returning a wrapper detaches the piece. A monitor that was
   // open during the crash still reads the original head position,
   // now in world space without the spinning parent's transform.
   this.frame.parent=null
   if(this.pose)child.pos=this.pose.b.pos.map((n,i)=>Math.round(n*unit)+origin[i])
   return
  }
  this.draw()
 }
}
