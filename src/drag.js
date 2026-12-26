// SCL 913. Run one iteration of the original pointer loop. The script
// updates the grabbed point by the actual displacement after MoveBy and
// probes a further ten units for the contact sound. Only the temporary
// position fields change during that probe, never the displayed bricks.
import {onBoard} from './coverage.js'
export {onBoard}
import {bounds,selectionTree,origin,scale,sub,unit} from './data.js'
import {Script,field} from './scl.js'
import {CollisionHistory,canPlace,intersects,linkedGroup,linkTest,move,translate} from './connections.js'
import {buildSound} from './mixer.js'
import {screenScale} from './projection.js'

const native=p=>p.map((v,i)=>Math.round(v*unit)+origin[i])
const relative=p=>scale(sub(p,origin),1/unit)
export function hitFace(normal){
 if(!normal)return 0
 const magnitude=normal.map(Math.abs)
 const i=magnitude.indexOf(Math.max(...magnitude))
 if(!magnitude[i])return 7
 return normal[i]<0?[3,1,2][i]:[4,6,5][i]
}

import {DragHistory} from './history.js'
export class DragLoop{
 constructor(type,items,rest,grab,play,collisions=new CollisionHistory()){
  this.history=new DragHistory()
  this.type=type
  this.rest=rest
  const host={
   globals:{889:[1]},objects:{885:{Mouse:1}},
   Mouse3D:(mode,o,...point)=>{
    if(!this.hit?.point)return 0
    const values=native(this.hit.point)
    if(mode===2||mode===3)o.write(this.hit.brick?.id||0)
    for(let i=0;i<3;i++)if(mode===2||mode===3||(mode===1)===(i===1))point[i].write(values[i])
    return mode===3?hitFace(this.hit.normal):1
   },
   MoveBy:(id,x,y,z)=>{
    this.history.move()
    // A baseplate cannot be lifted, but MoveBy still uses the attempted
    // height when deciding how far to retreat along the other axes.
    this.assign(move(this.items,this.rest,[x,y,z],collisions))
    return 0
   },
   Intersct:()=>{
    const offset=scale(sub(this.pos,this.base),1/unit)
    const probe=offset.some(Boolean)?translate(this.items,offset):this.items
    return +intersects(probe,this.rest,undefined,collisions)
   },
   sound:(...args)=>buildSound(play,...args)
  }
  for(const [i,key] of ['x','y','z'].entries()){
   host[key+'pos']=()=>field(this.pos,i,99)
   host[key+'size']=()=>field(this.size,i,99)
  }
  if(items)this.assign(items)
  this.script=new Script(type,host)
  if(grab)this.script.locals.splice(7,3,...native(grab))
  if(items)this.script.locals.splice(10,3,...this.pos)
 }
 assign(items){
  if(this.items===items)return
  this.items=items
  const {min,size}=bounds(items)
  this.base=native(min)
  this.pos=[...this.base]
  this.size=scale(size,unit).map(Math.round)
 }
 get grab(){return relative(this.script.locals.slice(7,10))}
 // 05462 / 05934 / 07938. The contact sound belongs to the following
 // frame, including when that frame contains the button release.
 resume(){
  if(this.type!=='master'&&this.script.pc)this.script.run()
 }
 sample(items,hit){
  this.resume()
  this.assign(items)
  this.hit=hit
  this.script.run()
  return this.items
 }
}

// SCL 913, 06232–06896. The native mouse loop starts with an imported
// part or a copy. A flat baseplate searches along Z instead of rising.
// The browser defers registration during an import preview. Command
// 8 runs through the rest of 913 immediately, skipping that preview.
function placement(items,point,rest,collisions){
 const {min,size}=bounds(items)
 const base=native(min),pos=[...base],extent=scale(size,unit).map(Math.round)
 const {root:group,nodes,links}=selectionTree(items)
 let current,last
 const trial=()=>{
  if(!last||pos.some((v,i)=>v!==last[i])){
   last=pos.slice()
   current=translate(items,scale(sub(pos,base),1/unit))
  }
  return current
 }
 const host={
  budget:50000+100*nodes.length,
  globals:{889:[group],1038:[0,1,2,3,4,5,6]},
  Mouse3D:(mode,obj,...xyz)=>{
   obj.write(0)
   native(point).forEach((v,i)=>xyz[i].write(v))
   return 6
  },
  LegoUndo:()=>0,Select:()=>items.length,AddBrick:()=>1,
  ...links,
  dflags:id=>(nodes[id].node.flags?.[0]&7)||2,
  OnChkBrd:()=>onBoard(trial()),
  Intersct:()=>+intersects(trial(),rest,undefined,collisions),
  Link:mode=>mode===2?0:linkTest(trial(),rest),
  xpos:()=>field(pos,0,99),ypos:()=>field(pos,1,99),zpos:()=>field(pos,2,99),
  xsize:()=>extent[0],ysize:id=>id===group?extent[1]:nodes[id].node.size[1],zsize:()=>extent[2]
 }
 return {group,nodes,links,trial,host}
}

export function copyPlacement(items,rest,play,reset,collisions=new CollisionHistory()){
 const {group,nodes,links,trial,host}=placement(items,null,rest,collisions)
 const markers={0:8}
 // The duplicate already has its own IDs and no running Play state.
 // Reset_SCL visits each scripted child before resetting the root.
 const resetf=id=>reset?.(nodes[id].node)
 const attr=(id,type)=>+(type===6&&!!nodes[id]?.node.script)
 const restart=new Script('resetScl',{...links,me:818,'attr?':attr,resetf,budget:host.budget})
 host.globals[818]=restart.locals
 let reverted=false
 const vm=new Script('master',{
  ...host,markers,counters:{1:350},me:913,objects:{913:{ViewXRot:-91,Save:0}},
  mouseb:()=>0,MouseB:()=>0,KbdShift:()=>0,
  setmsimg(){},fireevnt(){},HiLite(){},resetf,'attr?':attr,
  dup:()=>group,adopt:()=>0,Unlink:()=>group,
  IsLinked:()=>+linkedGroup(trial(),rest),
  call:id=>{
   if(id===818)restart.run()
   else if(id===1038)reverted=true
   else throw Error('Unexpected copy callback '+id)
  },
  sound:(...args)=>buildSound(play,...args)
 })
 // A blocked copy can call Undo at 08065. The last position still
 // belongs to the edit, even if the copy searched past the far wall.
 const added=vm.run(1)&&markers[13]?trial():undefined
 return {added,reverted}
}

export function seed(items,point,rest,copy,collisions=new CollisionHistory(),play,reset){
 if(copy){
  const {added,reverted}=copyPlacement(items,rest,play,reset,collisions)
  if(!reverted)return added
  return
 }
 const {group,trial,host}=placement(items,point,rest,collisions)
 const vm=new Script('seed',host)
 vm.locals[0]=group
 vm.locals[22]=[1]
 vm.run()
 const result=trial()
 if(canPlace(result,rest))return result
}

// Marker 7. The LCA/catalogue loader hands the decoded hierarchy to
// object 300 at the request made by the master. The two Mouse3D calls
// after loading are distinct. The first finds a safe initial placement,
// the second uses the hit face to move it to the cursor.
export class ImportLoop extends DragLoop{
 constructor(items,rest,play,collisions=new CollisionHistory(),name='BRICK.LCA'){
  super('master',null,rest,null,play,collisions)
  const vm=this.script
  const mouse=vm.host.Mouse3D
  const drag={...vm.host}
  const {host,group,trial}=placement(items,null,rest,collisions)
  const file=this.file={Load:0,LoadFile:'',BRICK:0}
  vm.objects[913]={ViewXRot:-91,Save:0,LoadBrick:name}
  vm.objects[300]=file
  vm.me=913
  vm.markers[0]=7
  vm.counters[1]=350
  Object.assign(vm.globals,host.globals,{889:[0]})
  this.buttons=0
  this.undone=false
  this.waiting=true
  const {globals,...initial}=host
  Object.assign(vm.host,initial,{
   MouseB:()=>this.buttons,mouseb:()=>this.buttons,KbdShift:()=>0,
   Mouse3D:mouse,
   setmsimg(){},HiLite(){},fireevnt(){},'attr?':()=>0,
   adopt:()=>0,
   Unlink:()=>{
    this.assign(trial())
    this.waiting=false
    // Thereafter CAD addresses the live preview in the drag loop.
    for(const key of ['xpos','ypos','zpos','xsize','ysize','zsize','Intersct'])vm.host[key]=drag[key]
    return group
   },
   IsLinked:()=>+(!this.undone&&this.items&&linkedGroup(this.items,rest)),
   call:id=>{
    if(id!==1038)throw Error('Unexpected import callback '+id)
    this.undone=true
    vm.globals[889][0]=0
   }
  })
  this.group=group
 }
 frame(hit,buttons=0,inside=true,command=0){
  const vm=this.script
  if(this.file.Load===1){
   this.file.BRICK=this.group
   this.file.Load=0
  }
  if(command)vm.markers[0]=command
  vm.objects[885].Mouse=+inside
  this.buttons=buttons
  this.hit=hit
  this.finished=vm.run()
  return this.items
 }
 get contact(){return this.script.locals[30]===2}
}

// Controller 885 guards all the drag loops when pointer capture keeps
// delivering events over the surrounding toolbar. It excludes the rim
// pixels with strict comparisons against the integer console bounds.
export function mouseWindow(width,height,screen=screenScale(width,height)){
 const state={}
 const {cx,cy,rx,ry}=screen
 let x,y
 const vm=new Script('window',{
  me:885,objects:{885:state},mousex:()=>x,mousey:()=>y,
  xconcent:()=>cx,yconcent:()=>cy,
  xconsize:()=>rx,yconsize:()=>ry
 })
 return (e,rect)=>{
  x=Math.floor((e.clientX-rect.left)*width/rect.width)
  y=Math.floor((e.clientY-rect.top)*height/rect.height)
  vm.run()
  return !!state.Mouse
 }
}
