import fs from 'node:fs'
import {Matrix4} from 'three'
import assert from 'node:assert/strict'
import {lib,make,scale,sub,sum,unit} from '../src/data.js'
import {collision} from '../src/connections.js'
import {collisionVolumes,intersection,moveVolume} from '../src/volumes.js'
import {motionMatrix} from '../src/geometry.js'
import {Chassis} from '../src/chassis.js'

const reference=JSON.parse(fs.readFileSync('analysis/cad/collision-reference.json'))
const shape={
 points:[[0,0,0],[1,0,0],[0,0,1],[1,0,1],[0,1,0],[1,1,0]].map(v=>scale(v,16384)),
 hulls:[{
  order:[0,1,2,3,4,5],
  edges:[[0,1],[0,2],[0,4],[3,1],[3,2],[3,5],[1,5],[2,4],[4,5]],
  faces:[[0,4,1],[0,1,2],[0,2,4],[3,1,5],[3,5,4]]
 }]
}
lib.meshes=[shape]
lib.roots=new Map()
const identity=new Matrix4()
const zero=[0,0,0]
function node([size,pos,flags,rot,volumes]){
 const n={size,pos,flags:[flags|2],rot,pivot:size.map(v=>v>>1)}
 if(volumes==='slope')n.children=[{shape:0,pos:zero,size}]
 else if(volumes)n.volumes=volumes
 return n
}
function moving(n){
 const pivot=scale(n.pivot,1/unit)
 const m=motionMatrix(new Matrix4(),scale(n.rot,360/65536),pivot,sum(pivot,scale(n.pos,1/unit)))
 return collisionVolumes({...n,rot:zero},identity).map(v=>moveVolume(v,m))
}
function check(tag,a,b,motion=false){
 const l=node(a),r=node(b)
 if(tag==='plate'){
  lib.roots.set('a',l)
  lib.roots.set('b',r)
  return collision(make('a',scale(l.pos,1/unit)),make('b',scale(r.pos,1/unit)))
 }
 const x=motion?moving(l):collisionVolumes(l,identity)
 const y=motion?moving(r):collisionVolumes(r,identity)
 const offset=motion?zero:scale(sub(r.pos,l.pos),1/unit)
 return x.some(v=>y.some(w=>intersection(v,w,offset)))
}
const counts={},errors={}
for(const [tag,a,b,hit]of reference){
 counts[tag]=(counts[tag]||0)+1
 if(+check(tag,a,b)!==hit||tag!=='plate'&&+check(tag,a,b,true)!==hit){
  errors[tag]=(errors[tag]||0)+1
  if(errors[tag]<=3)console.error(tag,JSON.stringify([a,b,hit]))
 }
}
assert.deepEqual(errors,{})
console.log('Matched',reference.length,'CAD collision queries',counts)
const wraps=JSON.parse(fs.readFileSync('analysis/cad/wrap-reference.json'))
for(const [pos,items,expected]of wraps){
 const sections=items.map(([size,pos,pivot,angles,hide])=>({size,pos,pivot,rot:scale(angles,360/65536),node:{flags:[0,0,0,hide<<15]}}))
 const root={pos,node:{}}
 Chassis.prototype.wrap.call({sections,root})
 assert.deepEqual([root.size,root.pos,sections.map(s=>s.pos)],expected)
}
console.log('Matched',wraps.length,'native articulated assembly bounds')
