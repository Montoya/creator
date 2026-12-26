import {strict as assert} from 'node:assert'
import {readFileSync} from 'node:fs'
import {screenScale,screenRay,unitDirection,planePoint,liftPoint,distantPoint,boxPoint,corners,orientedPoint,perspective} from '../src/projection.js'
import {rotatePoint,rotationWords} from '../src/numeric.js'
import {PerspectiveCamera,Vector3} from 'three'
import {writePlane,facingEye} from '../src/facing.js'

const cases=JSON.parse(readFileSync('analysis/cad/pointer-reference.json'))
const faces=new Set()
const room=corners([1987850,0,1995850],[36300,2147483647,36300])
const camera=new PerspectiveCamera()
for(const [[w,h,eye,angles,mouse,start,size,pos,turn],[ray,dir,ground,vertical,box,far,wall,rot,scale]]of cases){
 const screen=screenScale(w,h)
 const {cx,cy,rx,ry,sx,sy,sz}=screen
 assert.deepEqual([rx,ry,cx,cy,sx,sy,sz],scale)
 const v=screenRay(screen,mouse,angles)
 const d=unitDirection(v)
 const zero=n=>n||0
 assert.deepEqual(v.map(zero),ray.map(zero))
 assert.deepEqual(d.map(zero),dir.map(zero))
 assert.deepEqual(planePoint(eye,d,start[1])??null,ground[1])
 assert.deepEqual(liftPoint(eye,v,start)??null,vertical[1])
 const hit=boxPoint(eye,v,pos,size)
 assert.deepEqual([hit?.face??0,hit?.point??null],box)
 const root=orientedPoint(eye,v,room,true)
 assert.deepEqual([root?.face??0,root?.point??null],wall)
 const r=rotationWords(turn),half=size.map(n=>n/2)
 const vertices=corners(half.map(n=>-n),size).map(a=>rotatePoint(r,a).map((n,i)=>n+pos[i]+half[i]))
 const rotated=orientedPoint(eye,v,vertices)
 assert.deepEqual([rotated?.face??0,rotated?.point??null],rot)
 // A WebGL camera at the same compound attitude must reproject the
 // native ray onto the original pixel, even after opening Settings.
 perspective(camera,w,h,screen)
 const angle=n=>angles[n]*Math.PI/32768
 camera.rotation.set(-angle(0),angle(1),angle(2),'YXZ')
 camera.rotateY(angle(4));camera.rotateX(-angle(3));camera.rotateZ(angle(5))
 camera.updateMatrixWorld()
 const point=new Vector3(v[0],v[1],-v[2]).project(camera)
 assert.ok(Math.abs((point.x+1)*w/2-mouse[0]-.5)<.002)
 assert.ok(Math.abs((1-point.y)*h/2-mouse[1]-.5)<.002)
 faces.add(box[0])
 assert.deepEqual(distantPoint(eye,v,size),far[1])
}
assert.equal(faces.size,7)
const surfaces=JSON.parse(readFileSync('analysis/cad/surface-reference.json'))
const equation=new Float64Array(4)
for(const [points,visible]of surfaces){
 writePlane(points.flat(),0,equation)
 assert.equal(facingEye(equation,0,new Vector3()),visible)
}
console.log('Matched',surfaces.length,'projected face tests')

import {cameraBasis,objectBasis,vertexPixels} from '../src/raster.js'
const frames=JSON.parse(readFileSync('analysis/cad/projection-reference.json'))
let count=0
for(const [[w,h,eye,a,pos,size,turn,pivot,words],[matrix,shift,points]]of frames){
 const scale=screenScale(w,h)
 const rows=cameraBasis(scale,a)
 assert.deepEqual(rows,matrix)
 const frame=objectBasis(eye,rows,pos,size,turn,pivot)
 assert.equal(frame.shift,shift)
 const corners=Array.from({length:8},(_,i)=>[4,2,1].map(bit=>i&bit?16384:0))
 const actual=[...corners,...words].map(p=>vertexPixels(scale,frame,p))
 assert.deepEqual(actual,points)
 count+=points.length
}
console.log('Matched',frames.length,'projected object bases and',count,'screen vertices')
console.log('Matched',cases.length,'native projections, pointer rays, drags, lifts, aligned and rotated boxes, arena walls and far points.')
