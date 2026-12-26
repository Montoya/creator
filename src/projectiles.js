import {Mesh,Vector3,Matrix4} from 'three'
import {Script,field} from './scl.js'
import {lib,origin,sub,sum,unit} from './data.js'
import {viewHandle} from './handles.js'
import {geometryFor,motionMatrix} from './geometry.js'
import {rotationWords,rotatePoint} from './numeric.js'
import {flightFrame} from './debris.js'
import {projectileBody} from './play-collision.js'

const radians=Math.PI/180
const pivot=new Vector3()

// A world saved with a loose projectile can still contain the stopped
// round. SCL 042 at 00884 returns it to the head of 975 on its first
// Play pass. The original target world has one such root. Its three
// object handles remain in use after the next LoadWorld.
export function recoverShots(play){
 if(!lib.viewer)return
 for(const {node,b,pose}of play.scene){
  if(!b||!node.script||node.kind!=='unused'||node.props?.LAUNCH!==0)continue
  if(b.viewerSlot==null&&!b.liveSlots||node.flags?.[3]&0x2000)continue
  const pool=play.projectiles??=new ProjectilePool(play)
  const id=viewHandle(b)
  if(pool.stock.includes(id))continue
  pool.stock.unshift(id)
  // Adopt changes the viewer tree, but the CAD list already contains
  // this projectile between the other pieces of the current world.
  if(pose)pool.owners.set(id,pose)
  play.recovered??=new Set()
  play.recovered.add(b.id)
 }
 if(play.recovered)play.scene=play.scene.filter(e=>!play.recovered.has(e.b?.id))
}

// The dormant children of object 975 have the same shape and properties.
// Each gets its own SCL locals and can outlive the launcher that fired it.
export class ProjectilePool{
 constructor(play){
  this.play=play
  const prior=play.app.ed.recoveredShots||[]
  this.stock=prior.map(b=>viewHandle(b)).concat(lib.projectileStock)
  this.active=new Map()
  this.owners=new Map()
 }
 take(pose){
  const id=this.stock.shift()
  if(!id)return
  this.geometry??=geometryFor({}, {root:lib.projectile})
  const shot=new Projectile(this,id,pose)
  shot.owner=this.owners.get(id)
  this.active.set(id,shot)
  return shot
 }
 // Adopt moves a launched brick to the front of the world. On the
 // launch pass 4220D0 still visits it in 975's original stock. On
 // later passes the newest shot runs before the launchers and 913.
 begin(){
  if(!this.active.size)return
  for(const shot of Array.from(this.active.values()).reverse()){
   shot.fresh=false
   shot.update(this.play.elapsed)
   if(this.play.explosives.queue.length)this.play.explosives.flush()
  }
 }
 update(ms,stockOnly=false){
  for(const shot of this.active.values())if(!stockOnly||shot.fresh){
   shot.fresh=false
   shot.update(ms)
  }
 }
 put(shot){
  shot.mesh.removeFromParent()
  this.active.delete(shot.id)
  this.stock.unshift(shot.id)
 }
 stop(){
  for(const shot of this.active.values())shot.mesh.removeFromParent()
  this.active.clear()
  this.geometry?.dispose()
 }
}

class Projectile{
 constructor(pool,id,source){
  this.pool=pool
  this.id=id
  this.source=source
  this.fresh=true
  this.pos=[0,0,0]
  this.angles=[0,0,0]
  this.props={...lib.projectile.props}
  this.body=projectileBody(this)
  this.bounds=this.body.solids[0].trial
  this.motion=new Matrix4()
  this.rest=lib.projectile.pivot.map(n=>n/unit)
  this.mesh=new Mesh(pool.geometry,pool.play.view.material)
  this.frame={pos:this.pos,size:lib.projectile.size,pivot:lib.projectile.pivot}
  this.mesh.userData.flight=flightFrame(this.frame)
  pool.play.view.objects.add(this.mesh)
  const host={
   me:id,markers:{1:1},objects:{[id]:this.props},
   parent:()=>0,'dead?':()=>+!!this.dead,
   adopt:()=>{pool.put(this);return 1},ixpos:()=>0,vis:()=>{},
   Intersct:()=>this.collision(),
   Explode:(_,radius)=>{
    this.draw()
    pool.play.explosives.impact(this.point().toArray(),radius,null,this)
   }
  }
  for(const [i,k]of ['x','y','z'].entries()){
   host[k+'pos']=()=>field(this.pos,i,99)
   host[k+'rot']=()=>field(this.angles,i,98)
  }
  this.flight=new Script('projectile',host)
 }
 point(){
  return new Vector3(...sub(sum(this.pos,lib.projectile.pivot),origin)).multiplyScalar(1/unit)
 }
 draw(){
  const [x,y,z]=this.angles
  this.frame.rot=this.angles.map(n=>Math.round(n*65536/360)<<16>>16)
  this.mesh.rotation.set(-x*radians,y*radians,-z*radians,'YXZ')
  this.mesh.position.copy(this.point()).sub(pivot.fromArray(lib.projectile.pivot).multiplyScalar(1/unit).applyQuaternion(this.mesh.quaternion))
  this.mesh.updateMatrix()
  motionMatrix(this.motion,this.angles,this.rest,this.point().toArray())
  this.bounds.set(this.motion)
 }
 collision(){
  this.draw()
  // Intersct uses the same hierarchy, terrain and recent-contact
  // order for a launched brick as it does for a vehicle.
  const hit=this.hit=this.pool.play.space.moving(this.body,this.motion)
  if(hit===-1)return -1
  if(hit)return hit.pose===this.source?1:2
  for(const other of this.pool.active.values()){
   if(other!==this&&!other.dead&&this.bounds.hit(other.bounds))return 2
  }
  return 0
 }
 explode(now,point){
  // Explode includes the shot itself in the CAD debris list. The game
  // kills its script immediately and hides the mesh when its arc ends.
  this.dead=true
  const node=lib.projectile
  const {size,pivot}=node
  const rot=this.frame.rot
  const center=sum(this.pos,pivot)
  const pos=sum(center,rotatePoint(rotationWords(rot),pivot.map(v=>-v)))
  this.debris=this.pool.play.explosives.fragments.launch(this.mesh,now,point,{
   pos,size,center,child:{node,size,pivot,pos,rot}
  })
 }
 update(ms){
  if(this.dead)return
  this.flight.run(ms)
  if(this.props.LAUNCH)this.draw()
 }
}
