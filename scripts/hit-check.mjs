import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,origin,unit,make} from '../src/data.js'
import {geometryFor} from '../src/geometry.js'
import {displayColours} from '../src/console-display.js'
import {Projector} from '../src/projector.js'
import {pickFace} from '../src/face-pick.js'
import {screenScale} from '../src/projection.js'
import * as T from 'three'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const atlas=readFileSync('analysis/cad/driver-sprites.bin')
const p=new Projector(atlas,displayColours())
const rows=JSON.parse(readFileSync('analysis/cad/play-hits.json'))
rows.push(...JSON.parse(readFileSync('analysis/cad/driver-placed-hits.json')))
let total=0,wrong=0,object=0
for(const [n,[key,args,samples]]of rows.entries()){
 if(process.argv.length>2&&!process.argv.slice(2).includes(String(n)))continue
 const [w,h,eye,[,yaw,,pitch,,roll],pos]=args
 const camera=new T.PerspectiveCamera()
 const local=a=>a.map((v,i)=>(v-origin[i])/unit)
 const b=make(key,local(pos))
 const mesh=new T.Mesh(geometryFor(b,{beforeScripts:true}))
 mesh.position.fromArray(b.pos)
 mesh.userData.brick=b
 camera.position.fromArray(local(eye))
 camera.position.z*=-1
 camera.userData={consoleWidth:w,consoleHeight:h,screenScale:screenScale(w,h)}
 p.begin(camera,[pitch,yaw,roll],0)
 p.add(mesh,camera)
 p.draw()
 let errors=0
 for(const [x,y,id,face]of samples){
  const result=pickFace(p,x,y)
  total++
  if((result?.object||0)!==id)object++
  if((result?.object||0)!==id||(result?.face||0)!==face){
   wrong++;errors++
   if(errors<=2||process.argv.length>2)console.log(n,x,y,id,face,'got',result?.object,result?.face)
  }
 }
 if(errors)console.log(n,key,errors,'out of',samples.length)
}
console.log({total,wrong,object})
assert.equal(wrong,0)
