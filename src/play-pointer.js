// In Play, SCL 913 resolves a Mouse3D hit against the tree created by
// LegoMode. Duplicate parts share catalogue nodes but never object handles.
import {Script} from './scl.js'

export class PlayPointer{
 constructor(scene){
  const records=this.records=[]
  const hits=this.hits=new Map()
  const objects={913:{ViewXRot:-91,Save:0}}
  // Reserve the disc's fixed system-object bank.
  records.length=4096
  const attach=(id,parent)=>{
   const p=records[parent]
   if(!p)return
   if(p.last)records[p.last].sibling=id
   else p.child=id
   p.last=id
  }
  const add=(node,parent,pose,hinge)=>{
   const id=records.length
   const moving=hinge?.joint.node.children?.[0]===node
   const control=node===hinge?.range.node?hinge:null
   const flags=(node.flags?.[0]||0)|(moving?0x800:0)
   records.push({parent,pose,control,flags,dialogue:node.kind})
   attach(id,parent)
   if(pose){
    hits.get(pose).set(node,id)
    if(control)objects[id]=control.runtime.props
    if(node.kind)(objects[id]??={})['VB DIALOGUE']=node.kind
    for(const child of node.children||[])add(child,id,pose,hinge)
   }
   return id
  }
  const visit=(entry,parent=0)=>{
   // Only an ActHinge branch can match 0x804. Leave all other
   // assemblies out of the lookup, even in very large towns.
   if(!parent&&!entry.joint){
    for(const s of entry.actor?.runtime?.loads?.sections||[])for(const c of s.mounted.children)visit(c)
    entry.children?.forEach(child=>visit(child))
    return
   }
   const pose=entry.pose
   if(pose)hits.set(pose,new Map())
   const hinge=pose?.controls.find(c=>c.action==='hinge'&&!c.locked)
   const id=add(entry.node,parent,pose,hinge)
   entry.children?.forEach(child=>visit(child,id))
  }
  for(const entry of scene)visit(entry)
  const vm=this.script=new Script('master',{
   me:913,objects,markers:{1:1},counters:{1:350},globals:{889:[0]},
   MouseB:()=>this.buttons,mouseb:()=>this.buttons,KbdShift:()=>0,
   mousex:()=>this.x,mousey:()=>this.y,
   Mouse3D:(mode,out)=>{
    const {pose,info}=this.hit||{}
    const ids=hits.get(pose)
    const id=!pose?.debris&&ids?.get(info?.node??pose?.ranges[0].node)
    out.write(id||0)
    return id?6:0
   },
   'attr?':(id,kind)=>+(kind===31&&!!records[id]?.dialogue),
   dflags:id=>records[id]?.flags||0,
   parent:id=>records[id]?.parent||0,
   child:id=>records[id]?.child||0,
   sibling:id=>records[id]?.sibling||0,
   HingeRot:(id,axis,angle)=>records[id].control.turn(angle),
   // Each invocation corresponds to the existing Destructa update.
   Explode:()=>{}
  })
  vm.locals[25]=1
 }
 frame(hit,buttons,x,y){
  this.hit=hit
  this.x=x
  this.y=y
  this.buttons=buttons
  this.pending=false
  this.script.run()
  const control=this.script.pc?this.records[this.script.locals[0]]?.control:null
  this.control=control
  return control
 }
 begin(hit,x,y){
  return this.frame(hit,1,x,y)?this:null
 }
 move(x,y){
  this.x=x
  this.y=y
  this.pending=true
 }
 advance(){this.frame(null,1,this.x,this.y)}
 end(){
  if(this.pending)this.advance()
  const c=this.control
  this.frame(null,0,this.x,this.y)
  return c?.runtime.props.LastRot
 }
}
