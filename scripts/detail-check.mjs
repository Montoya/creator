import assert from 'node:assert/strict'
import {Mesh,PerspectiveCamera} from 'three'
import {make,lib,unit} from '../src/data.js'
import {restorePieces} from '../src/backup.js'
import {model} from '../src/display-tree.js'
import {cameraFrame,transform} from '../src/driver.js'
import {inRange,StudExtent} from '../src/stud-scan.js'
import {Surface} from '../src/surface.js'
import {displayColours} from '../src/console-display.js'
import {geometryFor} from '../src/geometry.js'
import {chooseLevel,detailDistance,selectDetail,withDetail,releaseDetail,rememberDetail,captureDetail} from '../src/detail.js'

export function detailCheck(){
 cornerCheck()
 studExtentCheck()
 const key='bricks/00020403_l300100'
 const g=geometryFor(make(key))
 const {center,levels}=g.userData.distanceParts[0]
 assert.deepEqual(levels.map(({near,far})=>[near,far]),[[1000,1062]])
 assert.equal(g.index.count,132)
 assert.equal(levels[0].triangles.length,36)
 assert.equal(lib.viewScale,8192)
 assert.equal(detailDistance(2001,0),1000)
 assert.equal(detailDistance(2001,1),800)
 assert.equal(detailDistance(2001,-1),1250)
 assert.equal(chooseLevel(levels,1000,0),0)
 assert.equal(chooseLevel(levels,1062,0),1)
 assert.equal(chooseLevel(levels,1000,1),1)
 assert.equal(chooseLevel(levels,999,1),0)
 const a=new Mesh(g),b=new Mesh(g)
 b.position.z=64
 const cam=new PerspectiveCamera()
 function eye(at){
  cam.position.copy(center)
  cam.position.z=-center.z-at/unit
 }
 eye(100)
 withDetail([a,b],cam,0,0,()=>{
  assert.equal(a.geometry,g)
  assert.equal(b.geometry.drawRange.count,36)
  assert.equal(b.geometry.attributes.position,a.geometry.attributes.position)
 })
 assert.equal(b.geometry,g)
 eye(2050)
 assert(!selectDetail(a,cam,0))
 eye(2200)
 assert(selectDetail(a,cam,0))
 eye(2050)
 assert(selectDetail(a,cam,0))
 eye(100)
 assert(!selectDetail(a,cam,0,1))
 eye(2050)
 assert(selectDetail(a,cam,0))
 assert(!selectDetail(a,cam,0,1))
 // A prepass for picking can cross both thresholds without drawing.
 // Neither history may advance for a child that was never reached.
 eye(100)
 assert(!selectDetail(a,cam,0,0,true))
 eye(2200)
 assert(selectDetail(a,cam,0,1,true))
 const {history,visited}=a.userData.detail
 assert.deepEqual(history.map(row=>row[0]),[1,0])
 assert.equal(visited[0],-1)
 eye(2050)
 assert(selectDetail(a,cam,0,0,true))
 assert(!selectDetail(a,cam,0,1,true))
 // A Play joint uses the same thresholds with an absolute WLD path.
 const path=[[{size:[0,0,0],pos:[2000000,0,2000000]}]]
 cam.position.set(0,0,0)
 assert(!selectDetail(a,cam,0,0,true,path))
 cam.position.z=-2200/unit
 assert(selectDetail(a,cam,0,1,true,path))
 assert.deepEqual(history.map(row=>row[0]),[1,0])
 // Save two instances sharing a mesh but on opposite sides of the
 // distance threshold. Reload in the overlap, then project a clipped
 // parent. Neither copy should pick up the other one's visibility.
 const first=make(key),second=make(key)
 a.userData.brick=first
 b.userData.brick=second
 a.userData.detail.visited[0]=1
 b.userData.detail.visited[0]=0
 const saved=rememberDetail([first,second],new Map([[first.id,a],[second.id,b]]))
 const restored=restorePieces(JSON.parse(JSON.stringify(saved)))
 assert.equal(first.detailFlags,undefined)
 const meshes=restored.map(brick=>{
  const mesh=new Mesh(g)
  mesh.userData.brick=brick
  return mesh
 })
 eye(2050)
 assert(selectDetail(meshes[0],cam,0,0,true))
 assert(!selectDetail(meshes[1],cam,0,0,true))
 eye(100)
 for(const m of meshes)selectDetail(m,cam,0,0,true)
 const captured=captureDetail(meshes)
 for(const [i,brick]of restored.entries()){
  assert.deepEqual(Object.fromEntries(captured.get(brick.id)),saved[i].detailFlags)
  releaseDetail(meshes[i])
 }
 const id=g.userData.distanceParts[0].el.node.id
 for(const detailFlags of [true,[],{[id]:1},{65536:false},{'1e2':true}]){
  assert.throws(()=>restorePieces([{...first,detailFlags}]),/Invalid browser backup/)
 }
 releaseDetail(a)
 releaseDetail(b)
 g.dispose()
 console.log('Distance thresholds, separate instances, culled parents and monitor histories passed')
}

function studExtentCheck(){
 const params={far:640,sx:1.5,sy:2,sz:1}
 let rejected=0,visible=0,checked=0
 for(let i=0;i<2048;i++){
  const eye=[2000000,2000000,2000000]
  const camera=cameraFrame(eye,[0,i*947,0,i*419,0,i*283])
  const run=new StudExtent(),group=[]
  const distance=[450,640,820,1190][i%4]
  for(let j=0;j<64;j++){
   const pos=eye.map((n,k)=>n+Math.round(camera[k*4+2]*distance)+((j+3)*(k+5)*17)%97-48)
   const size=[40+(j%4)*40,32+(j%3)*32,40+((j>>2)%4)*40]
   run.add(pos,size)
   group.push({pos,size})
  }
  const skip=run.distant(camera,params.far)
  if(skip)rejected++
  const m=camera.slice()
  for(const {pos,size} of group){
   transform(camera,...pos,m,12)
   if(inRange(m,size,params,i&4?16:0)){
    assert(!skip,'A visible stud was excluded with its neighbours')
    visible++
   }
   checked++
  }
 }
 assert(visible>10000&&rejected>=512)
 // Include the added cap and the exact single-precision threshold.
 const box=new StudExtent()
 box.add([0,0,0],[40,32,40])
 const m=cameraFrame([0,0,0],[0,0,0,0,0,0])
 m[6]=-1
 for(const [depth,skip] of [[688,false],[688.00001,false],[688.0001,true]]){
  m[14]=depth
  assert.equal(box.distant(m,640),skip)
 }
 console.log('Stud visibility across',checked,'individual boxes and',rejected,'distant groups passed')
}

function cornerCheck(){
 const geometry=geometryFor(make('bricks/00020203_l300300'),{covered:new Set()})
 const [{children}]=model({geometry})
 const {size,model:part}=children[0].levels[0]
 const full={...part,corners:null}
 const surface=new Surface(lib,null,displayColours())
 const shades=geometry.attributes.shade.array.slice()
 const offset=part.faces[0].offset
 assert.equal(part.corners.length,8)
 assert.equal(part.shape.points.length,12)
 assert.equal(shades[offset],0)
 surface.resize(475,354)
 surface.begin(0)
 const capture=(model,frame)=>{
  const entry={}
  surface.count=0
  surface.project(entry,model,frame,size,shades)
  return [entry,surface.commands.slice(0,surface.count).map(c=>[c.face.id,c.shade,
   c.ring.slice(0,c.count).map(p=>p.slice(0,c.face.tile?5:3))])]
 }
 const params={far:640,sx:1.5,sy:2,sz:1}
 let visible=0,cut=0
 for(let i=0;i<640;i++){
  const a=cameraFrame([0,0,0],[0,i*947,0,i*419,0,0])
  const point=[i%7*65-171,i%5*42-99,[43,158,476,639.99,640,640.01,735,1390][i%8]]
  for(let j=0;j<3;j++)a[12+j]=point[j]
  // Re-enable the extra face as a script would, including while clipped.
  shades[offset]=i%3===1?34:0
  const actual=capture(part,a)
  assert.deepEqual(actual,capture(full,a))
  if(actual[0].mask)visible++
  if(actual[1].some(([, ,ring])=>ring.length!==4))cut++
  const extra=i&8?16:0
  if(!inRange(a,size,params,extra)){
   // A box intersecting the view cannot be rejected for distance if
   // any corner still lies inside all six planes.
   for(let k=0;k<8;k++){
    const x=k&1?size[0]:0,y=k&2?size[1]+extra:0,z=k&4?size[2]:0
    const [u,v,d]=[0,1,2].map(j=>Math.fround(a[j]*x+a[4+j]*y+a[8+j]*z+a[12+j]))
    assert(d<0||d>params.far||Math.abs(Math.fround(u*params.sx))>d||Math.abs(v*params.sy)>d)
   }
  }
 }
 geometry.dispose()
 assert(visible>100&&cut>20)
 console.log('Distant brick vertices, switched decals and stud visibility matched across 640 views')
}
