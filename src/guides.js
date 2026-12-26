// The guide objects are hidden in the startup world. Their SCL programs
// place individual straight sections, corners, hinge indicators and pointers.
import * as T from 'three'
import {lib,scale,spec,unit,origin,sum,memberOrder} from './data.js'
import {geometryFor} from './geometry.js'
import {properties} from './figures.js'
import {asNumbers} from './action.js'
import {Script,field} from './scl.js'
import {FrameClock} from './time.js'
import {hingeSides} from './hinges.js'
import {connectionBodies} from './coverage.js'
import {nearby} from './spatial.js'
import {localPoint} from './numeric.js'
import {model as displayModel} from './display-tree.js'

const zero=()=>[0,0,0]
const deg=Math.PI/180
const native=new T.Vector3(unit,unit,unit)
const selected=20000
function transform(body){
 const m=new T.Matrix4().makeRotationFromEuler(new T.Euler(-body.rot[0]*deg,body.rot[1]*deg,-body.rot[2]*deg,'YXZ'))
 const pivot=new T.Vector3(...body.pivot)
 return m.setPosition(pivot.clone().applyMatrix4(m).negate().add(pivot).add(new T.Vector3(...body.pos)))
}
export function calculateGuide(item,changes={},attached=false,active=1){
 const meta=spec(item.key)
 const controller=meta.controller||meta.root
 const hinge=meta.kind==='hinge'
 const props=asNumbers({...properties(item),...changes,'VB DIALOGUE':controller.kind})
 const eight=props['FIGURE-OF-EIGHT']
 const me=hinge?922:eight?1007:998
 const bodies={}
 let serial=selected
 // Apos uses an integer pivot. A one-unit road guide has its
 // centre at zero, including when it receives a moving shadow.
 function add(node,parent,id){
  const body=bodies[id]={...node,id,parent,children:[],pos:[...node.pos],size:[...node.size],
    rot:scale(node.rot||zero(),360/65536),pivot:node.pivot?.slice()||node.size.map(v=>v>>1),shown:!!parent}
  if(node.colors)body.colors=node.colors.slice()
  if(parent)bodies[parent].children.push(id)
  for(const child of node.children||[])add(child,id,id>=selected?++serial:child.id)
  return body
 }
 const path=add(lib.guides[me],0,me)
 const line=hinge?null:add(lib.guides[eight?1121:1122],0,eight?1121:1122)
 const target=add(controller,0,selected)
 target.pos=sum(scale(item.pos,unit),origin).map(Math.round)
 // The editor stores rotation on the whole part. Its original CAD
 // equivalent rotates the child geometry and moves the pivot with it.
 for(let i=0;i<item.rot;i++){
  const [x,y,z]=target.pivot
  target.pivot=[z,y,target.size[0]-x]
  target.size=[target.size[2],target.size[1],target.size[0]]
 }
 for(const body of Object.values(bodies))if(body.id>selected)body.rot[1]+=item.rot*90
 const host={
  me,first:true,globals:{889:[selected]},markers:{12:1},objects:{[me]:{CHANGE:1},[selected]:props},
  'attr?':id=>+(id===selected),'prpchng?':()=>0,
  LinkedTo:()=>+attached,ActHinge:()=>active,
  vis:id=>{bodies[id].shown=true},invis:id=>{bodies[id].shown=false},
  child:id=>bodies[id]?.children[0]||0,
  parent:id=>bodies[id]?.parent||0,
  gsibling:(id,n)=>{
   const siblings=bodies[bodies[id]?.parent]?.children||[]
   return siblings[siblings.indexOf(id)+n]||0
  },
  sibling:id=>host.gsibling(id,1),
  gchild:(id,depth)=>{
   while(depth--&&host.child(id))id=host.child(id)
   return id
  },
  apos:(x,y,z,id,...refs)=>{
   let point=[x,y,z]
   while(id){
    const b=bodies[id]
    point=localPoint(point,b.pos,b.pivot,b.rot)
    id=b.parent
   }
   refs.forEach((r,i)=>r?.write(point[i]))
  },
  setcol:(col,i,id)=>host.setcols(col,i,i,id),
  setcols:(col,first,last,id)=>{
   const b=bodies[id]
   b.colors??=lib.meshes[b.shape].colors.slice()
   b.colors.fill(col,Math.max(0,first-1),Math.max(0,last))
  }
 }
 for(const [i,axis] of ['x','y','z'].entries()){
  for(const [prop,key] of [['pos','pos'],['rot','rot'],['size','size'],['cent','pivot']])
   host[axis+prop]=id=>field(bodies[id][key],i,key==='rot'?98:99)
 }
 const vm=new Script(hinge?'hingePath':eight?'eightPath':'standardPath',host)
 vm.run(0)
 if(!hinge)vm.run(0)
 return {path,line,vm,bodies,hinge}
}

// Both route scripts search the Unlink tree in depth-first order.
// Each stops on its own first match. LinkedTo(body, 0, 1) tests the
// lower stud list of a leg or the aerial base, skipping flat plates.
function supported(item,model){
 const meta=spec(item.key),controller=meta.controller||meta.root
 if(controller.kind!=='minifig_town'&&controller.kind!=='aerial')return true
 const children=controller.children
 const bodies=controller.kind==='aerial'?[children[4]]:[children[7],children[8]]
 const parts=connectionBodies(nearby(model)(item)).get(item)?.parts||[]
 return parts.some(p=>bodies.some(body=>body?.id===p.body.node.id)&&
  p.below.some(other=>other.body.size[1]>0))
}
export function routeTargets(selection,model,changes){
 const targets=[]
 for(const item of memberOrder(selection)){
  const {kind,controller}=spec(item.key)
  if(!controller&&kind!=='aerial')continue
  const props={...properties(item),...changes}
  const index=+!!props['FIGURE-OF-EIGHT']
  if(targets[index]||!(props.TYPE>1)||props['FOLLOW ROADS']||!supported(item,model))continue
  targets[index]=item
  if(targets[0]&&targets[1])break
 }
 return targets.filter(Boolean)
}

export class Guides{
 constructor(view){
  this.view=view
  view.guides=this
  this.targets=[]
  this.meshes=[]
  this.moving=[]
  this.layer=new T.Group()
  this.layer.scale.set(1/unit,1/unit,-1/unit)
  view.scene.add(this.layer)
  this.lineMaterial=new T.LineBasicMaterial({color:lib.palettes[0][15]})
  this.discMaterial=new T.LineBasicMaterial({color:lib.palettes[0][9]})
 }
 // Guide objects live alongside the construction in the viewer's
 // object list. Use its projected lines, face colours and Z tests.
 // The optional higher resolution display uses the Three.js layer.
 display(root,bodies,hinge){
  const build=body=>{
   const flags=body.flags?.slice()||[0,0,0,0,0]
   flags[3]&=~0xc000
   return {...body,flags,rot:body.rot.map(a=>Math.round(a*65536/360)),
    children:body.children.map(id=>bodies[id]).filter(b=>b.shown).map(build)}
  }
  const mesh=new T.Mesh(geometryFor({},{root:build(root)}),this.view.material)
  mesh.position.fromArray(root.pos.map((n,i)=>(n-origin[i])/unit))
  this.meshes.push(mesh)
  if(!hinge)return
  const visit=r=>{
   if(r.node.id!==930&&r.node.id!==root.id)this.moving.push([r,bodies[r.node.id]])
   r.children.forEach(visit)
  }
  displayModel(mesh).forEach(visit)
 }
 // 998 and 1007 look up the selected driver once, then position its
 // path on every display tick. A horizontal drag translates the same
 // geometry. A turn or a lift can also change the vertical flight line.
 follow(group){
  if(!this.targets.length||this.preview||this.advance)return
  const old=this.targets,next=old.map(item=>group.find(b=>b.id===item.id))
  if(!next.every(Boolean)||next.every((b,i)=>b===old[i]))return
  const dx=next[0].pos[0]-old[0].pos[0],dz=next[0].pos[2]-old[0].pos[2]
  if(next.some((b,i)=>b.rot!==old[i].rot||b.pos[1]!==old[i].pos[1]||b.changes!==old[i].changes||
    b.pos[0]-old[i].pos[0]!==dx||b.pos[2]-old[i].pos[2]!==dz)){
   this.set(next,group)
   return
  }
  this.targets=next
  this.model=group
  for(const mesh of this.meshes){
   mesh.position.x+=dx
   mesh.position.z+=dz
  }
  this.layer.position.x+=dx
  this.layer.position.z-=dz
 }
 select(group,model,action){
  if(action&&spec(action.key).kind==='hinge')return this.show(action,model,true)
  this.set(routeTargets(group,model),model)
 }
 show(item,model,action,changes){
  const hinge=item&&spec(item.key).kind==='hinge'
  const targets=!item?[]:hinge?action?[item]:[]:routeTargets([item],model,changes)
  this.set(targets,model,changes)
 }
 set(targets,model,changes){
  if(this.model===model&&!changes&&!this.preview&&this.targets.length===targets.length&&
   targets.every((item,i)=>item===this.targets[i]))return
  this.targets=targets;this.model=model;this.preview=changes
  cancelAnimationFrame(this.frame)
  this.advance=null
  for(const mesh of this.meshes)mesh.geometry.dispose()
  this.meshes.length=this.moving.length=0
  this.layer.traverse(c=>c.geometry?.dispose())
  this.layer.clear()
  this.layer.position.set(-origin[0]/unit,.02,origin[2]/unit)
  this.view.invalidate()
  for(const item of targets)this.add(item,model,changes)
 }
 add(item,model,changes){
  const hinge=spec(item.key).kind==='hinge'
  const active=hinge?hingeSides(item,model).active:1
  const {path,line,bodies,vm}=calculateGuide(item,changes,!hinge,active)
  if(!path.shown)return
  this.display(path,bodies,hinge)
  if(line?.shown)this.display(line,bodies,false)
  function animateObject(body,object){
   object.matrix.copy(transform(body))
   if(body.shape!=null)object.matrix.scale(native)
   object.matrixAutoUpdate=false
   object.matrixWorldNeedsUpdate=true
  }
  const arrows=[]
  const add=(body,parent)=>{
   if(!body.shown)return
   const group=new T.Group()
   animateObject(body,group)
   parent.add(group)
   if(hinge&&body!==path&&body.id!==930)arrows.push([body,group])
   if(body.shape!=null){
    const geo=geometryFor({},{root:{...body,rot:null,flags:null,children:null}})
    if(geo.userData.lines.length){
     const lines=new T.BufferGeometry()
     lines.setAttribute('position',new T.Float32BufferAttribute(geo.userData.lines,3))
     group.add(new T.LineSegments(lines,hinge?this.discMaterial:this.lineMaterial))
    }
    if(geo.index.count)group.add(new T.Mesh(geo,this.view.material))
    else geo.dispose()
   }
   for(const id of body.children)add(bodies[id],group)
  }
  add(path,this.layer)
  if(line?.shown)add(line,this.layer)
  if(!hinge)return
  // Hinge Path 922 reads vrtime on each viewer tick. A property
  // change resets nStTime, so the phase is local to this preview.
  this.advance=ms=>{
   vm.run(ms)
   for(const [record,body]of this.moving){
    for(let i=0;i<3;i++)record.rot[i]=Math.round(body.rot[i]*65536/360)
    record.box=null
   }
   for(const [body,object] of arrows)animateObject(body,object)
   this.view.invalidate()
  }
  const clock=new FrameClock()
  let last=performance.now(),elapsed=0
  const update=now=>{
   const frames=clock.consume(now-last)
   last=Math.max(last,now)
   if(frames)this.advance(elapsed+=frames*clock.period)
   this.frame=requestAnimationFrame(update)
  }
  this.frame=requestAnimationFrame(update)
 }
}
