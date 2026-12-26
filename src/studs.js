// LEGOCAD 10017A50. The game borrows objects from the WLD pool,
// attaches them to existing shapes or temporary groups, then draws
// those same objects in viewer order. WebGL uses instanced copies.
import * as T from 'three'
import {lib,origin,unit,clamp,dims,sub,sum} from './data.js'
import {Script,field} from './scl.js'
import {geometryFor} from './geometry.js'
import {bodyColour} from './colours.js'
import {detailDistance,detailCentre,chooseLevel} from './detail.js'
import {model,currentDisplay,assemblyAt} from './display-tree.js'
import {identity,cameraFrame,objectFrame,transform} from './driver.js'
import {profilesFor,scanProfile,inRange,StudExtent} from './stud-scan.js'

const zero=[0,0,0], one=identity()
const matrix=new T.Matrix4(), point=[0,0,0]
const assemblyPos=new Float64Array(3),centre=new T.Vector3()
const assemblyKey=Symbol('assembly')
const front=(a,b)=>b.rank-a.rank
const rot=r=>r?.rot?.[1]||0
const turned=r=>r.rot&&(r.rot[0]|r.rot[1]|r.rot[2])
function parentFor(frame,profile,pool){
 const r=frame.record
 // 100187e1. Below the body's upper edge, try each rotated child
 // bounding box and attach to the first shape containing the region.
 const {x,y,z,w,d,height,side}=profile
 const h=side==='top'?16:height
 for(const child of r.children){
  const {node,pos,size,pivot}=child
  if(node.flags?.[3]&32768||node.flags?.[1]&4096)continue
  let [a,b,c]=pos,[width,high,depth]=size
  if(y<b||y+h>b+high)continue
  const [u,,v]=pivot
  switch(rot(child)){
   case 16384:a+=u-v;c+=v+u-width;[width,depth]=[depth,width];break
   case -32768:a+=2*u-width;c+=2*v-depth;break
   case -16384:a+=u+v-depth;c+=v-u;[width,depth]=[depth,width];break
  }
  if(x<a||x+w>a+width||z<c||z+d>c+depth)continue
  // 10019110 picks the same distance-chain member as the viewer,
  // using the last displayed state inside the hysteresis interval.
  if(child.detail==null)return child
  const mesh=frame.owner
  const levels=mesh.geometry.userData.distanceParts[child.detail].levels
  const previous=mesh.userData.detail?.history?.[0]?.[child.detail]??-1
  const path=[child]
  for(let up=frame;up;up=up.parent){
   const {record,pos}=up
   path.push(record.pos===pos?record:{...record,pos})
  }
  detailCentre(path,centre)
  const [ex,ey,ez]=pool.eye
  const distance=Math.abs(centre.x-ex)+Math.abs(centre.y-ey)+Math.abs(centre.z-ez)
  const level=chooseLevel(levels,detailDistance(distance,pool.detail),previous)
  if(!level)return child
  if(child.levels[level-1])return child.levels[level-1]
 }
 return r
}

function inverseCorner(child,x,y,z,radius){
 const u=x-child.pos[0],v=y-child.pos[1],w=z-child.pos[2]
 const [a,,b]=child.pivot
 switch(rot(child)){
  case -16384:return [a+w-b-radius,v,b+a-u-radius]
  case -32768:return [2*a-u-radius,v,2*b-w-radius]
  case 16384:return [a+b-w-radius,v,b+u-a-radius]
  default:return [u-radius,v,w-radius]
 }
}

// 10007695 substitutes the ground's contacts for the moving carpet.
// For normal bodies the rectangles are already clipped by AddBrick.
function blockedBy(covers,p,u=0,v=0){
 const x=p[0]/40+u,z=p[2]/40+v,y=p[1]/32
 let mask=0
 for(const c of covers){
  if(c.first&&mask)return true
  if(c.clear||y!==c.level||x<c.x||x>=c.right||z<c.z||z>=c.back)continue
  const bits=c.code?255:0
  mask=c.op==='+'?mask+bits:c.op==='-'?mask-bits:bits
 }
 return !!mask
}

export class StudPool{
 constructor(view){
  this.view=view
  this.pool=new Map()
  this.stock=[]
  this.attachments=new Map()
  this.roots=[]
  this.group=new T.Group()
  this.group.scale.z=-1
  this.view.scene.add(this.group)
  this.maximum=lib.studStock.length-2
  this.tick=0
  this.display=new Script('studDisplay',{
   me:951,objects:{951:{SPEED:50}},'prpchng?':()=>1,
   StudInit:(n,templates,d)=>{
    this.levels=d.read().slice(0,n).map(k=>k*k)
    this.far=Math.sqrt(this.levels.at(-1))/unit
   },
   StudDisp:mode=>{this.mode=mode},detail:()=>field(this,'detail',97)
  })
  const {pos,size,id,children}=lib.floor
  const pos3=this.pos=[...pos]
  this.floor=new Script('floor',{
   me:id,objects:{953:lib.arena},
   xview:()=>this.eye[0],zview:()=>this.eye[2],
   xpos:()=>field(pos3,0,99),zpos:()=>field(pos3,2,99),
   xsize:()=>size[0],zsize:()=>size[2]
  })
  this.tiles=children.map(node=>({
   pos:node.pos,profiles:profilesFor(lib.meshes[node.shape])
  }))
  this.floorColour=bodyColour(lib.floor).current
  this.limit=50
 }
 mesh(level,colour,turn,orientation){
  const node=lib.studs[level],shape=lib.meshes[node.shape]
  const pose=shape.frames?orientation:0
  const key=level+(colour<<3)+(turn<<8)+(pose<<10)
  let mesh=this.pool.get(key)
  if(mesh)return mesh
  const tex=level<4&&colour<15?{2:[121+colour,...lib.studPrototype.tex[2].slice(1)]}:null
  // 10005c9c copies the directional SHP list and replaces every hue,
  // including the small bottom face. Keep the template's original UVs.
  const colors=shape.colors.map((v,i)=>16+8*colour+((shape.lit?.[turn*shape.colors.length+i]??v)&7))
  const root={...node,tex,pose,size:[unit,unit,unit],pos:zero,colors}
  const geo=geometryFor({rot:0},{root})
  mesh=new T.InstancedMesh(geo,this.view.material,this.maximum)
  mesh.renderOrder=1
  mesh.instanceMatrix.setUsage(T.DynamicDrawUsage)
  mesh.count=0
  mesh.frustumCulled=false
  mesh.userData.stud=true
  this.pool.set(key,mesh)
  this.group.add(mesh)
  return mesh
 }

 slot(level){
  const i=this.used++
  const r=this.stock[i]??={node:{id:lib.studStock[i]},children:[],pivot:zero,stud:true}
  r.level=level
  r.children.length=0
  r.box=null
  return r
 }
 // EndOverlay (10003450) calls 100179A0 after each console. It
 // returns the pool to its original parent, so each next attachment
 // goes to the head of its list, even on an unchanged camera. Keep
 // the last drawing's geometry and picking information until update.
 endOverlay(){
  for(let i=0;i<this.used;i++){
   const r=this.stock[i]
   // A Play parent can point through a vehicle to the entire running
   // world. Once the rank expires, attach() will replace that parent
   // unconditionally. Keep the hit data, release the previous owner.
   r.rank=0
   r.owner=null
  }
  this.tick=0
 }
 // Reparenting inserts at the head of the sibling list. A recycled
 // object at the same parent keeps its place (10018080).
 attach(r,owner,key,parentId,children){
  if(!r.rank||r.owner!==owner||r.parentKey!==key){
   r.rank=++this.tick
   r.owner=owner
   r.parentKey=key
  }
  r.parentId=parentId
  if(!owner)children=this.roots
  else if(!children){
   let byNode=this.attachments.get(owner)
   if(!byNode)this.attachments.set(owner,byNode=new Map())
   children=byNode.get(key)
   if(!children)byNode.set(key,children=[])
  }
  children.push(r)
 }
 children(owner,id){
  return this.attachments.get(owner)?.get(id)
 }
 assemblyChildren(mesh){return this.children(mesh,assemblyKey)}
 fit(group){
  if(!group)return
  let x=Infinity,z=Infinity,end=-Infinity,back=-Infinity,h=0
  for(const r of group.children){
   x=Math.min(x,r.pos[0]);z=Math.min(z,r.pos[2])
   end=Math.max(end,r.pos[0]+r.size[0])
   back=Math.max(back,r.pos[2]+r.size[2])
   h=Math.max(h,r.size[1])
  }
  group.size=[end-x,h,back-z]
  group.pos[0]+=x;group.pos[2]+=z
  for(const r of group.children){r.pos[0]-=x;r.pos[2]-=z}
  group.children.sort(front)
 }
 profile(frame,profile,colour,turn,blocked){
  const {record:r,owner}=frame
  const grouped=profile.y>=r.size[1]
  const direct=grouped?null:parentFor(frame,profile,this)
  let group
  const emit=(level,p,height,width,first)=>{
   if(level===8)return
   const slot=this.slot(level)
   const [x,y,z]=p
   const radius=width/2
   slot.size=[width,height,width]
   slot.colour=colour
   // The extension keeps a separate stud-to-body map at 1003B9D8
   // so a click on a stud still operates the piece underneath it.
   slot.brick=owner?.userData?.brick
   slot.bodyId=r.node?.id??r.id
   slot.range=r.range
   slot.orientation=turn
   if(grouped){
    if(first){
     this.fit(group)
     group=this.slot(8)
     group.virtual=true
     group.binding=group.model=null
     // 10018fa3 moves protruding groups up until they fit in
     // a containing object or meet a rotated parent.
     let up=frame.parent
     group.pos=sum(frame.pos,[0,y,0])
     while(up&&!turned(up.record)&&group.pos[1]+16>up.record.size[1]){
      group.pos=sum(group.pos,up.pos)
      up=up.parent
     }
     if(up!==frame.parent)group.rank=0
     this.attach(group,up?.owner,up?.key,up?.record.node.id??0)
    }
    slot.pos=[x-radius,0,z-radius]
    this.attach(slot,group,group.node.id,group.node.id,group.children)
   }else{
    slot.pos=direct===r?[x-radius,y,z-radius]:inverseCorner(direct,x,y,z,radius)
    if(direct!==r)slot.orientation=(turn+(rot(direct)>>14))&3
    this.attach(slot,owner,direct.node.id,direct.node.id)
   }
   const batch=this.mesh(level,colour,turn,slot.orientation)
   const record=model(batch)[0]
   slot.virtual=false
   slot.model=record.model
   slot.node.tex=record.node.tex
   slot.node.colors=record.node.colors
   slot.node.shape=record.node.shape
   slot.binding={mesh:batch,geometry:batch.geometry,instance:batch.count,animations:record.node.pose?[record.model.shape.points]:null}
   slot.basis=0
   this.count++
   if(!height)return
   const world=frame.world
   transform(world,x-radius,y,z-radius,point)
   matrix.fromArray(world)
   const e=matrix.elements
   for(let i=0;i<3;i++){
    e[i]*=width/unit;e[4+i]*=height/unit;e[8+i]*=width/unit
    e[12+i]=point[i]/unit
   }
   batch.setMatrixAt(batch.count++,matrix)
  }
  scanProfile(profile,frame.camera,this.params,grouped,colour>=15,blocked,emit,this.maximum-this.used)
  this.fit(group)
 }
 visit(r,parent,owner,pos=r.pos,key=r.node.id,contacts=owner?.userData?.contacts){
  if(this.used>=this.maximum)return
  if(r.binding){
   owner=r.binding.mesh
   if(!owner.visible||owner.userData.debris)return
   contacts=owner.userData.contacts
  }
  if(r.virtual)owner=r
  const a=r.node.flags
  if(a?.[3]&32768||a?.[1]&4096)return
  const part=contacts?.get(r.node.id)
  if(!part&&!r.children.length)return
  // A top-level body with no rotation shares the camera's axes.
  // Descendants still receive their own matrices while visiting it.
  let camera
  if(!parent&&!turned(r)){
   camera=this.rootFrame
   transform(this.camera,pos[0],pos[1],pos[2],camera,12)
  }else camera=objectFrame(parent?.camera||this.camera,pos,r.rot,r.pivot)
  if(!inRange(camera,r.size,this.params,part?16:0))return
  const world=objectFrame(parent?.world||one,parent?pos:sub(pos,origin),r.rot,r.pivot)
  const frame={record:r,parent,owner,pos,key,camera,world}
  if(part&&part.colour!=null&&this.mode&(a?.[0]&1?2:4)){
   const {body,overlays,colour}=part
   const turn=body.part?(body.part.orientation-owner.userData.brick.rot)&3:bodyColour(body.node)?.orientation||0
   const blocked=overlays.length?p=>blockedBy(overlays,p):null
   for(const profile of profilesFor(body)){
    this.profile(frame,profile,colour,turn,blocked)
    if(this.used>=this.maximum)return
   }
  }
  for(const child of r.children)this.visit(child,frame,owner,child.pos,child.node.id,contacts)
 }

 build(objects){
  const pos=[0,0,0]
  const {extents}=this
  let run=null,limit=0
  for(let i=0;i<objects.length&&this.used<this.maximum;){
   if(extents&&i>=limit){
    const saved=extents[i]
    if(saved){
     limit=saved.end
     if(saved.box?.distant(this.camera,this.params.far)){i=limit;continue}
     run=null
    }else{
     limit=i+64
     run={box:new StudExtent(),end:i}
     extents[i]=run
    }
   }
   const mesh=objects[i]
   const {brick:b,contacts}=mesh.userData
   const group=assemblyAt(objects,i,assemblyPos)
   if(group){
    const {node}=group,pos=Array.from(assemblyPos)
    if(run){
     run.end=i+node.children.length
     run.box?.add(pos,node.size)
    }
    const camera=objectFrame(this.camera,pos)
    if(inRange(camera,node.size,this.params)){
     const world=objectFrame(one,sub(pos,origin))
     const parent={record:{node,size:node.size},pos,owner:mesh,key:assemblyKey,camera,world}
     for(let j=0;j<node.children.length;j++){
      const part=objects[i+j]
      if(!part.userData.contacts?.size)continue
      const r=model(part)[0]
      if(r)this.visit(r,parent,part,node.children[j].pos)
     }
    }
    i+=node.children.length
    continue
   }
   i++
   if(run)run.end=i
   if(!mesh.visible||!contacts?.size||!b||mesh.userData.debris)continue
   const r=model(mesh)[0]
   if(!r)continue
   // Each visit finishes its child and attachment lists before returning.
   for(let j=0;j<3;j++)pos[j]=origin[j]+Math.round(unit*b.pos[j])+r.pos[j]
   if(run?.box){
    if(turned(r))run.box=null
    else run.box.add(pos,r.size)
   }
   this.visit(r,null,mesh,pos)
  }
 }
 carpet(objects){
  if(!(this.mode&2)||this.eye[1]>this.far*unit+16||this.used>=this.maximum)return
  this.floor.run()
  const floorFrame=objectFrame(this.camera,this.pos)
  if(!inRange(floorFrame,lib.floor.size,this.params,16))return
  const covers=[]
  for(const mesh of objects){
   const b=mesh.userData.brick
   if(!b||!mesh.visible||b.pos[1]!==0||mesh.userData.debris)continue
   const size=dims(b)
   if(!size[1]&&mesh.userData.contacts){
    const x=b.pos[0]*2,z=b.pos[2]*2
    covers.push({x,z,right:x+size[0]*2,back:z+size[2]*2,first:true,code:255,level:0})
   }
   for(const part of mesh.userData.contacts?.values()||[]){
    if(part.clear||part.y)continue
    for(const r of part.body.bottom){
     if(r.level||!r.code)continue
     const x=part.x-origin[0]/40,z=part.z-origin[2]/40
     covers.push({x:x+r.x,z:z+r.z,right:x+r.right,back:z+r.back,first:r.first,code:r.code,op:r.op,level:0})
    }
   }
  }
  for(const tile of this.tiles){
   const pos=sum(this.pos,tile.pos)
   const camera=objectFrame(this.camera,pos)
   const offset=sub(pos,origin),world=objectFrame(one,offset)
   const blocked=covers.length?p=>blockedBy(covers,p,offset[0]/40,offset[2]/40):null
   for(const profile of tile.profiles){
    this.profile({record:lib.floor,pos,world,camera},profile,this.floorColour,0,blocked)
    if(this.used>=this.maximum)return
   }
  }
 }
 update(angles,eye=this.view.camera){
  const v=this.view
  for(const mesh of this.pool.values())mesh.count=0
  this.roots.length=0
  this.attachments.clear()
  this.used=this.count=this.groundCount=0
  const speed=clamp(Math.round(100-this.limit),0,100)
  if(this.speed!==speed){
   this.display.objects[951].SPEED=this.speed=speed
   this.display.run()
  }
  if(!(this.mode&6)){this.group.visible=false;return}
  this.group.visible=true
  const {position,rotation}=eye
  this.eye=[position.x,position.y,-position.z].map((v,i)=>Math.round(v*unit)+origin[i])
  const [pitch,yaw,roll]=angles||[-rotation.x,rotation.y,rotation.z].map(v=>Math.round(v*32768/Math.PI)<<16>>16)
  this.camera=cameraFrame(this.eye,[0,yaw,0,pitch,0,roll])
  this.rootFrame=this.camera.slice()
  const {sx,sy,sz}=eye.userData.screenScale||v.screen
  this.params={studHeight:16,sx:sx/16384,sy:sy/16384,sz:sz/16384,levels:this.levels,far:this.far*unit}
  const objects=v.objects.children
  if(v.playScene){
   const display=currentDisplay(v.playScene)
   for(const r of display.roots)this.visit(r,null,null)
  }else this.build(objects)
  const before=this.count
  this.carpet(objects)
  this.groundCount=this.count-before
  this.roots.sort(front)
  for(const nodes of this.attachments.values())for(const children of nodes.values())children.sort(front)
  for(const batch of this.pool.values())if(batch.count)batch.instanceMatrix.needsUpdate=true
 }
}
