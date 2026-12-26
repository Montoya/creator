// Validate the part rules against both authored assemblies and negative cases.
import fs from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,lib,spec,make,world,expand,center,dims} from '../src/data.js'
import {blocked,collision,canPlace,contact,settle,rotate,localStuds} from '../src/connections.js'
import {selection,buildingOrder,graph} from '../src/structure.js'
import {outline,Highlight} from '../src/highlight.js'
import {CommandHold,StepMovement} from '../src/commands.js'
install(JSON.parse(gunzipSync(fs.readFileSync('public/art/library.bin'))))
for(const hz of [5,10,15,20,24,25,30,50,60,75,120,144,240]){
 for(const command of [1,2,8,9,21,22]){
  const held=new CommandHold(command),times=[]
  const delta=1000/hz
  for(let t=0;t<1440-1e-6;t+=delta){
   if(held.advance(Math.min(delta,1440-t)))times.push(held.fired)
  }
  assert.deepEqual(times,command===9?[720,1440]:[360,720,1080,1440])
 }
}
let count=0
for(const k of [...lib.categories.models,'start',...lib.categories.world,...lib.categories.myworlds]){
 const items=k.startsWith('models/')?expand(make(k)):world(k).filter(b=>!spec(b.key).scenery)
 count+=items.length
 for(const a of items)for(const b of items)if(a.id>b.id){
  assert(!blocked(a,b),k+' invalid stud overlap '+a.key+' '+b.key)
  assert(!collision(a,b),k+' collision '+a.key+' '+b.key)
 }
 const order=buildingOrder(items)
 assert.equal(order.length,items.length)
 assert.deepEqual(new Set(order),new Set(items))
}
console.log('Assembly checks passed for',count,'parts')
import {pick} from '../src/picking.js'
import {DragLoop,seed} from '../src/drag.js'
import {origin,unit} from '../src/data.js'
{
 const tile=world('world/world_008').find(b=>spec(b.key).kind==='terrain')
 const brick=make('bricks/00020403_l300100')
 const eye=[183,60,61].map((v,i)=>v*unit+origin[i])
 const hit=pick({eye,ray:[0,-1,0]},[tile],[],dims(brick))
 assert.equal(hit.brick,tile)
 const placed=seed([brick],hit.point,[tile])
 const loop=new DragLoop('dragFree',placed,[tile],null,()=>{})
 brick.pos=loop.sample(placed,hit)[0].pos
 assert.deepEqual(brick.pos,[182,12,59])
 assert(canPlace([brick],[tile]))
 assert(contact(tile,brick))
 brick.pos[1]-=.4
 assert(!canPlace([brick],[tile]))
}
const helicopter=expand(make('models/6330-cargo helicopter'))
for(const wheel of [22,23,24,41])assert(contact(helicopter[wheel],helicopter[40]))
const pole=expand(make('models/msc09'))
assert(contact(pole[1],pole[0]))
const small='bricks/01010103_l300500',square='bricks/00020203_l300300',long='bricks/00020403_l300100'
// The CD viewer sets the movement marker again if another keyboard
// frame arrives before release. The program consumes it after 250 ms.
for(const ms of [0,20,39,40,80,110,180,230,279,280,320,400]){
 const op=new StepMovement([make(long,[4,0,5])],[],{arrow:9,azimuth:0,play(){}})
 for(let i=0;i<ms;i+=10)op.advance(Math.min(ms-i,10))
 op.release()
 assert.equal(op.pending,ms>=40&&ms<280)
 if(ms<280)assert.equal(op.items[0].pos[1],.4)
 for(let i=0;i<40;i++)op.advance(10)
 assert(!op.pending)
 const steps=ms<40?1:2+Math.max(0,Math.floor((ms-280)/40))
 assert.equal(Math.round(op.finish()[0].pos[1]*80),32*steps)
}
{
 for(const [arrow,end]of [[1,[4,0,10]],[5,[9,0,10]],[9,[4,2,5]],[10,undefined]]){
  for(const hz of [10,25,30,60,72,90,100,120,144]){
   const op=new StepMovement([make(long,[4,0,5])],[],{arrow,azimuth:0,play(){}})
   let elapsed=0
   while(elapsed<399.9999){
    const dt=Math.min(400-elapsed,1000/hz)
    op.advance(dt)
    elapsed+=dt
    if(arrow===1&&elapsed<279.999)assert.equal(op.items[0].pos[2],6)
   }
   assert.deepEqual(op.finish()?.[0].pos,end)
  }
 }
}
// Reproduce the quick changes from the keychange run at other
// refresh rates. Dispatch each physical transition at the same time.
// A delayed browser frame may span the close of the old undo group,
// plus the first one or more ticks of the next one.
for(const hz of [5,10,20,25,30,50,60,75,90,120,144,240]){
 const run=(first,timeline)=>{
  const groups=[]
  const makeStep=(items,arrow)=>new StepMovement(items,[],{arrow,azimuth:0,play(){}})
  let op=makeStep([make(long,[4,0,5])],first),now=0
  for(const [end,next]of timeline){
   while(now<end-1e-6){
    const dt=Math.min(end-now,1000/hz)
    op.advance(dt)
    if(op.restart!=null){
     const old=op
     const items=old.finish()
     groups.push(items[0].pos)
     op=makeStep(items,old.input)
     op.advance(old.restart)
    }
    now+=dt
   }
   if(next)op.hold(next)
   else op.release()
  }
  groups.push(op.finish()[0].pos)
  return groups
 }
 assert.deepEqual(run(4,[[80,3],[180,4],[240,0],[360,0]]),[[2,0,5]],hz+' resume')
 assert.deepEqual(run(4,[[80,3],[240,0],[360,0]]),[[3,0,5]],hz+' reverse')
 assert.deepEqual(run(9,[[120,3],[533,0],[675,0]]),[[4,.4,5],[6,.4,5]],hz+' rise')
 assert.deepEqual(run(9,[[120,3],[692,0]]),[[4,.4,5],[8,.4,5]],hz+' keep moving')
}
{
 const row=Array.from({length:100},(_,i)=>[80*i,0,0,80,32,80])
 assert.equal(outline([[0,0,0,80,0,80]]).length,4)
 assert.equal(outline([...row,[0,32,0,8000,32,80]]).length,214)
 const line=new Highlight()
 line.selection([make(square),make(square,[2,0,0])])
 assert.equal(line.geometry.drawRange.count,32)
 const attr=line.geometry.attributes.position
 const version=attr.version
 line.selection([make(square,[-1,1.2,3]),make(square,[1,1.2,3])])
 assert.deepEqual(line.position.toArray(),[-1,1.2,-3])
 assert.equal(line.geometry.attributes.position,attr)
 assert.equal(attr.version,version)
 line.selection([])
 assert.equal(line.visible,false)
}
const base=make(square),round=make('bricks/04010101_l614100',[.5,1.2,.5])
assert(canPlace([round],[base])&&contact(base,round))
assert(!canPlace([make(small,[.5,1.2,.5])],[base]))
assert(!canPlace([make(small,[.5,1.2,0])],[base]))
assert(!canPlace([make(small,[0,.8,0])],[base]))
assert(!canPlace([make(small,[0,0,0])],[base]))
assert(canPlace([make(small,[0,1.2,0])],[base]))
assert(canPlace([make(small,[0,0,2])],[base]))
assert(canPlace([make(small,[0,1.6,0])],[base]))
assert.equal(settle([make(small)],[base])[0].pos[1],1.2)
const right=make(square,[0,0,2]),bridge=make(long,[0,1.2,0]),top=make(square,[0,2.4,0])
const loose=make(small,[0,4.8,0])
base.color=right.color=top.color=loose.color=0
bridge.color=1
const group=[base,right,bridge,top]
const choose=(b,mode,expected)=>assert.deepEqual(new Set(selection(b,[...group,loose],mode,x=>x.color)),new Set(expected),mode)
choose(base,'single',[base])
choose(base,'group',group)
choose(base,'colour',[base,top,right])
choose(base,'above',group)
choose(base,'up',[base,bridge,top])
choose(top,'down',group)
choose(bridge,'below',[base,right,bridge])
assert.deepEqual(buildingOrder(group),[right,base,bridge,top])
const net=graph(group)
assert.equal(net.get(bridge).below.size,2)
let piece=make(long,[5,0,9])
const original=piece
for(let turn=0;turn<4;turn++){
 ;[piece]=rotate([piece])
 const data=localStuds(piece.key,piece.rot)
 assert.equal(data.top.length,8)
 assert.equal(data.bottom.length,8)
 assert(data.boxes.length>0)
}
assert.deepEqual(piece,original)
// A fixed first pivot can repeatedly select the same side of an
// odd-width box. Check the whole selection moves by the same amount.
const displacement=new Map()
for(const section of ['bricks','transport','action','models','minifig','scenery']){
 for(const key of lib.categories[section]){
  const start=expand(make(key,[70,0,120]))
  let turn=start
  for(let i=0;i<4;i++)turn=rotate(turn)
  const delta=turn[0].pos.map((x,j)=>x-start[0].pos[j])
  displacement.set(String(delta),(displacement.get(String(delta))||0)+1)
  for(const [i,b]of turn.entries()){
   assert.deepEqual(b.pos,start[i].pos.map((v,j)=>v+delta[j]),key+' spacing after a full turn')
   assert.equal(b.rot,start[i].rot)
  }
 }
}
assert.deepEqual(Object.fromEntries(displacement),{'0,0,0':431,'2,0,1':53,'2,0,2':37})
console.log('Stud, anti-stud, wheel, collision, rotation, selection and instruction checks passed')

const {dress}=await import('../src/figures.js')
const hero=spec('minifig/minifig_0').controller
const originalPose=JSON.stringify(hero)
const dressed=dress(hero,{SEATED:true,HEADGEAR:7,'RIGHT HAND TOOL':0,'LEFT HAND TOOL':0})
const driver=spec('models/6327-turbo car#6').controller
assert.deepEqual(dressed.size,driver.size)
for(let i=3;i<13;i++){
 const a=dressed.children[i],b=driver.children[i]
 assert.deepEqual(a.pos,b.pos,'Minifigure slot '+i)
 assert.deepEqual(a.size,b.size)
 assert.deepEqual(a.rot?.map(v=>v+0),b.rot)
 if(i!==5)assert.deepEqual(a.volumes?.[0]?.slice(0,6),b.volumes?.[0]?.slice(0,6),'Collision slot '+i)
}
assert.equal(JSON.stringify(hero),originalPose)
for(const k of lib.categories.minifig){
 const node=spec(k).root
 for(let i=0;i<31;i++){
  const changes={HEADGEAR:i,SEATED:i%2===0,BACKPACK:i%3,FACE:i%9,'RIGHT HAND TOOL':i%19,'LEFT HAND TOOL':(i+1)%19}
  const d=dress(node,changes)
  assert.equal(d.children[3].children.filter(c=>!(c.flags[3]&32768)).length,2)
  assert.deepEqual(dimsFor(k,changes),d.size)
  assert.equal(d.children[7].size[1],changes.SEATED?88:152)
 }
}
function dimsFor(key,changes){return dims({key,changes,rot:0}).map(v=>Math.round(v*80))}
console.log('Matched the seated driver and tested all helmets on 48 figures')

let riders=0
for(const key of [...lib.categories.models,...lib.categories.transport]){
 const n=spec(key).controller
 if(n?.kind!=='minifig_driver')continue
 const original=JSON.stringify(n)
 for(let i=0;i<31;i++){
  const changes={FACE:i%9,HEADGEAR:i,BACKPACK:i%3,'LEG COLOUR':i%15,'ARM COLOUR':(3+i)%15,'BODY TEXTURE':i}
  const dressed=dress(n,changes)
  const head=dressed.children[0].children[3]
  const visible=head.children.map(c=>!(c.flags[3]&32768))
  assert.equal(visible.filter(Boolean).length,2)
  assert.equal(visible[lib.scl.programs.rider.fields[15][1][i]],true)
  assert.equal(dressed.props.FACE,i%9)
  assert.equal(dressed.props.HEADGEAR,i)
  riders++
 }
 assert.equal(original,JSON.stringify(n))
}
assert.equal(riders,248)
console.log('Tested',riders,'rider appearance variants on bicycles and trikes')

import {inputs,ProportionalCamera} from '../src/proportional.js'
assert.deepEqual(inputs({x:39,y:-39},80),[0,0,396,0,-688,0])
assert.deepEqual(inputs({right:true,x:-55,y:45},80),[-396,-396,0,0,0,0])
assert.deepEqual(inputs({tilt:65},80),[0,0,0,-410,0,0])
const standard=()=>({
 focus:[80,40-125*Math.sin(25*Math.PI/180),100+125*Math.cos(25*Math.PI/180)],
 camera:{position:{x:80,y:40,z:-100}},pitch:25*Math.PI/180,azimuth:0,range:125,update(){}
})
let turn
for(const fps of [10,25,30,60,120,144]){
 const v=standard()
 const camera=new ProportionalCamera(v)
 for(let i=0;i<fps;i++)camera.advance({x:39,y:-39,right:true},80,1/fps)
 assert.equal(camera.pos[0],2006350+25*396)
 assert.equal(camera.pos[1],3150+25*396)
 assert.equal(camera.pos[2],2007950)
 for(let i=0;i<fps*10;i++)camera.advance({tilt:25},80,1/fps)
 assert(v.pitch*180/Math.PI<=75&&v.pitch*180/Math.PI>=72)
 for(let i=0;i<fps*10;i++)camera.advance({tilt:-25},80,1/fps)
 assert(v.pitch*180/Math.PI>=-60&&v.pitch*180/Math.PI<=-57)
 for(let i=0;i<fps*10;i++)camera.advance({right:true,x:39,y:39},80,1/fps)
 assert(camera.pos[0]<=lib.arena['Maximum X']+lib.arena.Gap)
 assert.equal(camera.pos[1],0)
 const curve=new ProportionalCamera(standard())
 for(let i=0;i<fps;i++)curve.advance({x:39,y:-39},80,1/fps)
 assert.equal(curve.angle[1],25*688*360/65536)
 turn??=curve.pos
 assert.deepEqual(curve.pos,turn)
}
console.log('Proportional axes, curved paths, tilt and arena limits passed from 10 to 144 Hz')
