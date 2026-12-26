import {readFileSync} from 'node:fs'
import {gunzipSync,inflateSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,make,expand,spec} from '../src/data.js'
import {makeApp} from './test-play.mjs'
import {scriptRandom} from '../src/random.js'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const reference=JSON.parse(readFileSync('analysis/cad/rider-reference.json'))
const word=x=>Math.round(x*65536/360)<<16>>16
const linked=JSON.parse(readFileSync('analysis/cad/motor-sounds.json'))
assert.equal(linked.length,8)
// A helicopter's half-stud skid offsets affect the CAD attachment
// search when the parent moves before the first Play switch.
const savedCorner=key=>scale(sub(spec(key).root.pos,origin),1/80)
for(const [key,children,motors,sounds,corner]of linked){
 const parts=expand(make(key,corner??savedCorner(key)))
 const {play}=makeApp(parts)
 if(corner)assert.equal(parts.length-children.length,3,key+' detached pieces')
 const a=play.units[0].runtime
 const wheels=a.scripts[980].locals
 assert.deepEqual(a.root.children.map(id=>a.body(id).node.id),children,key+' StartPlay')
 assert.deepEqual(wheels[14].slice(0,wheels[15]).map(id=>a.body(id).node.id),motors,key+' motor sequence')
 assert.deepEqual(a.program.locals[a.actor.isPilot?20:23],sounds,key+' engine samples')
 play.stop()
}
console.log(linked.length,'post-hinge vehicle trees, sound brick order and motor samples matched CAD and SCL 980')
for(const [key,parts,frames,members] of reference){
 scriptRandom.seed(128)
 const brick=make(key,members?savedCorner(key):[75,0,60])
 if(key.startsWith('minifig/'))brick.changes={TYPE:1,SEATED:false,'RIGHT HAND TOOL':0}
 const {play}=makeApp(expand(brick))
 // The Rider fixture calls CAD 10008F90 directly and never invokes
 // the later hinge grouping. Reproduce that intermediate tree here.
 // SCL 980 on the final tree is checked separately with StartPlay.
 const actor=play.units[0]
 if(members){
  // Rider.prepare assembles the full vehicle first. The native trace
  // moves the completed parent to its test position after grouping.
  const start=[75,0,60]
  const offset=sub(start,savedCorner(key))
  for(const {b}of actor.group)b.pos=b.pos.map((v,i)=>v+offset[i])
  actor.origin=start.map((v,i)=>v+actor.size[i]*.5)
  actor.linkedParts=null
  scriptRandom.seed(128)
  actor.runtime=new Vehicle(play,actor,{roads:[],terrain:[]})
 }
 const a=actor.runtime,vm=a.program,props=a.props
 const byId=new Map([...a.bodies.values()].filter(b=>b.node).map(b=>[b.node.id,b]))
 if(members)assert.deepEqual(a.root.children.map(id=>a.body(id).node.id),members,`${key} sibling order`)
 const sounds=[],sound=vm.host.sound
 vm.host.sound=(id,pitch,volume,channel)=>{
  sounds.push([id,pitch,volume])
  return sound(id,pitch,volume,channel)
 }
 if(a.figure)a.figure.host.sound=vm.host.sound
 // Supply the exact post-cursor values used in the native trace.
 a.scripts[888].run=()=>{}
 for(const [[time,user,clicked,drive,steer,brake,pitch=0,hit=false],target] of frames){
  sounds.length=0
  if(time){
   a.clicked=clicked
   Object.assign(a.counters,{10:drive,11:steer,12:pitch})
   // Identical contact reports isolate the SCL rollback and restitution.
   a.collision=()=>hit?a.collider:0
   a.markers[9]=+brake
   a.update(time/1000,.04,user?{stop:brake}:null)
  }
  const actual=[...a.root.pos,...a.root.rot.map(word),...['SPEED','TOP SPEED','REVERSE','HIT BRAKES','STOPPED','PHASE'].map(k=>props[k]),...parts.flatMap(id=>{
   const body=byId.get(id)
   return [...body.rot.map(word),...body.pos]
  }),+!!vm.pc,sounds]
  // JSON treats the sign of zero the same way in the two runtimes.
  assert.deepEqual(JSON.parse(JSON.stringify(actual)),target.map(v=>v===0?0:v),`${key} at ${time} ms`)
 }
 console.log(key,frames.length,'frames of motion,',parts.length,'parts and sound events matched SS3D')
 play.stop()
}

import {Viewpoint} from '../src/viewpoint.js'
import {Vehicle} from '../src/vehicle.js'
import {origin,sub,scale} from '../src/data.js'
import {PerspectiveCamera} from 'three'
import {cameraWords} from '../src/view.js'
import {cameraFrame} from '../src/driver.js'
import {paintSky,skyLines} from '../src/sky.js'
const displays=JSON.parse(readFileSync('analysis/cad/lens-display.json'))
let lenses=0,samples=0
for(const [eye,size,trace] of JSON.parse(readFileSync('analysis/cad/lens-reference.json'))){
 const camera=new PerspectiveCamera()
 const [x,y,z]=scale(sub(eye,origin),1/80)
 camera.position.set(x,y,-z)
 const rig=new Viewpoint({view:{camera},t:0})
 const pose={mask(){}},range={node:{size}}
 const runtime=Object.create(Vehicle.prototype)
 runtime.markers={1:1}
 runtime.counters={}
 runtime.bodies=new Map([[0,{id:0}]])
 runtime.driver={id:1}
 const actor={eye:{pose,range,lenses:new Map()},runtime}
 for(const [kind,chain,expected] of trace){
  for(const [i,[pos,pivot,rot]]of chain.entries()){
   const id=i+2
   if(!runtime.bodies.has(id))runtime.bodies.set(id,{id,parent:i===chain.length-1?0:id+1,pose,range:i===0?range:null})
   Object.assign(runtime.body(id),{pos,pivot,rot:scale(rot,360/65536)})
  }
  rig.update(actor,[2,1,3][kind])
  const actual=[...rig.pos,...rig.offs,...rig.rot.map(word),word(rig.yaw[0]),rig.type]
  assert.deepEqual(actual,expected,`mounted camera ${kind}, step ${lenses}`)
  const [w,h,eye,words,matrix,edges,data]=displays[lenses]
  const [pitch,yaw,roll]=cameraWords(camera)
  const pos=camera.position.toArray()
  pos[2]*=-1
  const where=pos.map((v,i)=>Math.round(v*80)+origin[i])
  assert.deepEqual(where,eye)
  assert.equal(String(cameraFrame(where,[0,yaw,0,pitch,0,roll])),String(matrix),'GRMIX viewpoint '+lenses)
  const sky=skyLines(w,h,[pitch,yaw,roll])
  const image=Buffer.alloc(w*h)
  paintSky(w,h,sky,(col,y,l,r)=>image.fill(col,y*w+l,y*w+r+1))
  assert.ok(image.equals(inflateSync(Buffer.from(data,'base64'))),'horizon at '+[lenses,w,h,words])
  samples+=w*h
  lenses++
 }
}
const corners=JSON.parse(readFileSync('analysis/cad/lens-corners.json'))
for(const [words,packed] of corners){
 const w=117,h=115
 const target=inflateSync(Buffer.from(packed,'base64')),actual=Buffer.alloc(w*h)
 paintSky(w,h,skyLines(w,h,words),(c,y,l,r)=>actual.fill(c,y*w+l,y*w+r+1))
 assert.ok(actual.equals(target),'monitor horizon corner at '+words)
}
console.log(corners.length,'monitor horizons touching viewport corners matched SS3D')
console.log(lenses,'first-person, follow and tracking steps and',samples,'projected sky samples matched SS3D')
