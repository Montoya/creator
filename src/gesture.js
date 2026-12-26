// Run Master Controller 913 for one Build mouse press. The program owns
// the two-pixel threshold, button and modifier sampling, select/paint
// order, horizon tilt, drag loops, link sounds and the button-up test.
import {DragLoop} from './drag.js'
import {adjustHorizon} from './camera.js'
import {mousePixels} from './display.js'
import {linkedGroup,canPlace,CollisionHistory} from './connections.js'
import {bounds,spec} from './data.js'

export class Gesture{
 constructor(ed,button){
  this.button=button
  this.seeking=true
  this.collisions=new CollisionHistory()
  const loop=this.loop=new DragLoop('master',null,null,null,(...args)=>ed.audio.play(...args),this.collisions)
  const vm=loop.script
  const {host,globals,objects}=vm
  vm.me=913
  globals[889]=[ed.selection[0]||0,0]
  globals[887]=[]
  globals[1038]=[0,1,2,3,4,5,6]
  objects[913]={ViewXRot:-91,Save:0,DefaultColour:-1}
  vm.locals[25]=vm.markers[1]=ed.paint==null?0:2
  const project=host.Mouse3D
  Object.assign(host,{
   MouseB:()=>this.buttons,mouseb:()=>this.buttons,
   mousex:()=>this.x,mousey:()=>this.y,KbdShift:()=>this.modifiers,
   Mouse3D:(mode,...args)=>{
    if(!this.items){
     const {brick,point,info}=this.hit??{}
     if(!brick||spec(brick.key).scenery)return 0
     this.brick=brick
     this.node=info?.node
     this.start=point
     loop.hit=this.hit
    }else if(mode===3){
     loop.hit=ed.view.pick(this.event,ed.selection,bounds(loop.items).size)
    }else{
     const grab=loop.grab
     const point=mode===1?[grab[0],ed.view.vertical(this.event,grab),grab[2]]:ed.view.ground(this.event,grab[1])
     loop.hit={point}
    }
    return project(mode,...args)
   },
   Selected:oid=>+ed.selection.includes(oid),
   IsLinked:()=>{
    // Both operands of 01084 are evaluated, including on a click.
    // Only a live DragMode opens a motion history record.
    if(!vm.locals[21])return 0
    if(!this.items){
     this.items=ed.selected
     this.rest=loop.rest=ed.rest
     loop.assign(this.items)
     // The drag's LegoUndo(Start) consumes the redo branch before
     // release. FinishMotion keeps the whole move in one undo record.
     ed.future=[]
     ed.sync()
    }
    return +linkedGroup(loop.items,loop.rest)
   },
   call:oid=>{
    if(oid===889){
     ed.select(this.brick,!!(globals[889][1]&0x1800),this.node)
     globals[889][0]=ed.selection[0]||0
    }else if(oid===918){
     ed.paintSelection(ed.paint)
     ed.drag=this
    }else if(oid===887){
     globals[887][3]=+!!adjustHorizon(ed.view,this.start)
    }
   },
   // The editor brackets the whole gesture with one history record.
   LegoUndo:()=>0,HiLite:()=>{},fireevnt:()=>{}
  })
 }
 frame(ed,event,hit,release=false){
  const {loop}=this
  const vm=loop.script
  const rect=ed.view.canvas.getBoundingClientRect()
  const inside=ed.inWindow(event,rect)
  if(!inside&&!release&&!this.items)return
  vm.objects[885].Mouse=+inside
  this.event=event
  this.hit=hit
  this.buttons=release?0:event.buttons??(this.button===2?2:1)
  this.modifiers=event.ctrlKey||event.metaKey?4:0
  ;[this.x,this.y]=mousePixels(ed.view,event,rect)
  if(this.items)loop.assign(this.next||this.items)
  const before=loop.items
  const finished=vm.run()
  if(vm.markers[13])ed.marker13=1
  this.seeking=!this.brick
  this.px=vm.locals[18]
  this.py=vm.locals[19]
  this.waiting=vm.offset===4937
  this.contact=vm.locals[30]===2
  if(!release){
   this.climb=vm.locals[21]===3
   this.vertical=vm.locals[21]===1
  }
  if(this.items&&loop.items!==(before||this.items)&&canPlace(loop.items,this.rest)){
   this.next=loop.items
   ed.show([...this.rest,...this.next])
  }
  return finished&&!!this.brick
 }
}
