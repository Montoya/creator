// Shift-linking. The disc script chooses the pin, moves the selection and
// assigns the valid / selected / obstructed colour of the mouse marker.
import {lib,unit,origin,sum,sub,scale,bounds,memberOrder} from './data.js'
import {preparePart} from './parts.js'
import {localPoint} from './numeric.js'
import {buildSound} from './mixer.js'
import {Script,field} from './scl.js'
import {CollisionHistory,intersects,linkTest,linkedGroup,translate,move} from './connections.js'
const native=p=>scale(p,unit).map(Math.round)
const absolute=p=>sum(origin,native(p))
const group=10000
const pin=956,marker=962
const pointBody=(pos,size,rot=0)=>({pos:absolute(pos),size:native(size),rot:[0,rot*90,0]})
export class StudLink{
 constructor(items,rest,play,previous){
  this.play=play
  this.collisions=previous?.collisions||new CollisionHistory()
  this.items=items
  this.rest=rest
  this.bodies={}
  const {min,size}=bounds(items)
  const root=this.bodies[group]=pointBody(min,size)
  this.base=root.pos.slice()
  const ids=this.ids=new Map()
  const selected=this.selected=[]
  let handle=group
  root.flags=4
  root.children=[]
  const insert=(node,parent,registry,firstMember=false)=>{
   const id=++handle
   registry.set(node.id,id)
   const flags=node.flags?.[0]||0
   const body=this.bodies[id]={
    parent,size:node.size,pos:node.pos,flags,pivot:node.pivot,
    rot:(node.rot||[0,0,0]).map(word=>word*360/65536)
   }
   if((flags&7)===2||firstMember&&(flags&7)===6)selected.push(id)
   body.children=(node.children||[]).map((child,i)=>insert(child,id,registry,parent===group&&i===0))
   return id
  }
  // A door or rider exposes several separate selectable objects.
  // Keep their SCL handles distinct even for copies of the same part.
  for(const b of items){
   const node=preparePart(b,origin)
   node.pos=sub(node.pos,root.pos)
   const byNode=new Map()
   const id=insert(node,group,byNode)
   ids.set(b.id,{id,byNode})
  }
  root.children=memberOrder(items).map(b=>ids.get(b.id).id)
  for(const id of [pin,marker]){
   const node=lib.guides[id]
   this.bodies[id]={size:node.size.slice(),pos:node.pos.slice(),parent:955,cell:1}
  }
  const body=id=>this.bodies[id]||root
  const host={
   markers:{1:4},globals:{889:[group],1038:[0,1,2,3,4,5,6]},me:955,
   MouseB:()=>+this.down,mouseb:()=>0,
   Mouse3D:(_,o,...p)=>{
    if(!this.hit)return 0
    o.write(this.hit.id)
    this.hit.pos.forEach((v,i)=>p[i].write(v))
    return this.hit.dir
   },
   Selected:id=>+(id>group&&!!(body(id).flags&6)),
   dflags:id=>field(body(id),'flags'),
   'attr?':()=>0,
   child:id=>body(id).children?.[0]||0,
   parent:id=>id===955?953:body(id).parent||0,
   ccel:id=>field(body(id),'cell'),
   adopt:(parent,id)=>{
    body(id).parent=parent
    if(!parent)this.lastGuide=id
   },
   apos:(x,y,z,id,...refs)=>{
    this.absolute(id,[x,y,z]).forEach((v,i)=>refs[i].write(Math.round(v)))
   },
   MakePin:(_,id,x,y,z)=>this.makePin(id,x,y,z),
   MoveBy:(_,x,y,z)=>{
    const changed=move(this.proposal(),this.rest,[x,y,z],this.collisions)
    root.pos=absolute(bounds(changed).min)
    return 0
   },
   Intersct:()=>+intersects(this.proposal(),this.rest,undefined,this.collisions),
   IsLinked:()=>+linkedGroup(this.proposal(),this.rest),
   Link:()=>linkTest(this.proposal(),this.rest),sound:(...args)=>buildSound(play,...args),
   LegoUndo:op=>{if(op===4)this.completedMove=true}
  }
  for(const [i,axis]of ['x','y','z'].entries()){
   host[axis+'pos']=id=>field(body(id).pos,i,99)
   host['i'+axis+'pos']=id=>lib.guides[id].pos[i]
   host[axis+'rot']=id=>field(body(id).rot||[0,0,0],i,98)
   host[axis+'size']=id=>field(body(id).size,i,99)
  }
  host.iysize=id=>lib.guides[id].size[1]
  this.vm=new Script('studLink',host)
  this.pointer=previous?.pointer
  const anchor=previous?.anchor
  if(anchor){
   const owner=ids.get(anchor.brick)?.byNode.get(anchor.node)
   if(owner){
    this.vm.locals[0]=owner
    this.vm.locals[7]=anchor.rotation
    this.vm.locals.splice(17,4,...anchor.offsets)
   }
  }
  this.update()
 }
 // 955 at 02328..02479 hides both objects on release but leaves the
 // chosen pin in its locals. Keep its owner across a handle reorder.
 get anchor(){
  const l=this.vm.locals
  for(const [brick,{byNode}]of this.ids){
   for(const [node,id]of byNode){
    if(id===l[0])return {brick,node,rotation:l[7],offsets:l.slice(17,21)}
   }
  }
 }
 rebind(items){
  if(items.length!==this.items.length||items.some((b,i)=>this.items[i].id!==b.id))return
  return new StudLink(items,this.rest,this.play,this)
 }
 absolute(id,point=[0,0,0]){
  while(id){
   const {pos,pivot,rot,parent}=this.bodies[id]
   point=localPoint(point,pos,pivot,rot)
   id=parent
  }
  return point
 }
 // LEGO CAD MakePin (1000b240) grows the selected column in both
 // directions until neither end touches another selected brick.
 makePin(id,dx,dy,dz){
  const {size}=this.bodies[id]
  const p=this.bodies[pin]
  const [x,y,z]=this.absolute(id,[Math.trunc(size[0]/2)+dx,dy,Math.trunc(size[2]/2)+dz])
  let low=y,high=y,changed
  do{
   changed=false
   for(const part of this.selected){
    const [u,v,w]=this.absolute(part)
    const [width,height,depth]=this.bodies[part].size
    if(x<u||x>u+width||z<w||z>w+depth)continue
    if(v<=high+1&&v+height>high){high=v+height;changed=true}
    if(v<low&&v+height>=low-1){low=v;changed=true}
   }
  }while(changed)
  p.pos=[x-p.size[0]/2,low,z-p.size[2]/2]
  p.size[1]=high-low
 }
 proposal(){return translate(this.items,scale(sub(this.bodies[group].pos,this.base),1/unit))}
 update(hit,down=false){
  this.completedMove=false
  this.down=down
  const selected=this.ids.get(hit?.brick?.id)
  this.hit=hit?.point&&Math.abs(hit.normalY??1)>.7?{
   pos:absolute(hit.point),id:selected?.byNode.get(hit.info?.node?.id)??selected?.id??0,dir:hit.normalY<0?1:6
  }:null
  this.vm.run()
  if(down&&this.hit&&!this.ids.has(hit.brick?.id))return this.vm.locals[5]?this.proposal():null
 }
 get visuals(){
  // When the button is held on a selected stud, 00330 adopts
  // the pin alone. At rest 01601 and 01896 adopt both in order.
  const order=this.lastGuide===pin?[marker,pin]:[pin,marker]
  return order.map(id=>({id,...this.bodies[id]})).filter(b=>b.parent===0)
 }
}
