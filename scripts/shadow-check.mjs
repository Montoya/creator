import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync,inflateSync} from 'node:zlib'
import * as T from 'three'
import {install,make,unit,origin,register} from '../src/data.js'
import {geometryFor} from '../src/geometry.js'
import {Projector} from '../src/projector.js'
import {displayColours} from '../src/console-display.js'
import {screenScale} from '../src/projection.js'
import {localPoint} from '../src/numeric.js'
import {Shadows} from '../src/shadows.js'
import {prepareShadows} from '../src/shadow-casters.js'
import {outlineMatrix} from '../src/outline-projection.js'
import {applyShadows,groundRings} from '../src/cad-shadow.js'

const load=name=>readFileSync('analysis/cad/driver-'+name)
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const atlas=load('sprites.bin')
const p=new Projector(atlas,displayColours())
const rows=JSON.parse(load('shadows.json'))
const moving=new Shadows()
function driving(boxes,[pos,size,pivot,angles]){
 const rot=angles.map(x=>x*360/65536)
 const children=boxes.map((b,i)=>({node:{flags:[2],size:b.slice(3),id:32000+i},pos:b.slice(0,3)}))
 const runtime={root:{id:1},absolutePoint:(id,p)=>localPoint(p,pos,pivot,rot)}
 const actor={movable:true,castsShadow:true,runtime}
 moving.play(prepareShadows([{actor,size,pivot,children,node:{flags:[12]}}],[]))
 return moving.volumes
}
function carrying(boxes,tilts=[]){
 const selection=boxes.map((b,i)=>{
  const key='test/'+i,[rot,pivot]=tilts[i]||[]
  register(key,{id:32000+i,flags:[2],size:b.slice(3),pos:[0,0,0],rot,pivot})
  return make(key,b.slice(0,3).map((v,j)=>(v-origin[j])/unit))
 })
 moving.selection(selection)
 return moving.volumes
}
let wrong=0,depth=0,total=0,polys=0,dark=0,vertices=0,floor=0
for(const [n,[key,args,boxes,list,pic,z,recorded,ground,motion,tilts]]of rows.entries()){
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
 const volumes=motion?driving(boxes,motion):carrying(boxes,tilts)
 const computed=volumes.map(({box,corners})=>[[...box.slice(3),...box.slice(0,3)],corners.map(v=>v.map((a,j)=>a-(motion?0:boxes[0][j])))])
 assert.deepEqual(computed,recorded,`caster boundaries in ${key} view ${n}`)
 const flat=groundRings(p.surface,outlineMatrix(w,h,eye,p.angles),volumes)
 assert.equal(JSON.stringify(flat),JSON.stringify(ground),`ground projection in ${key} view ${n}`)
 floor+=flat.length
 applyShadows(p,volumes,null,false)
 p.draw()
 const image=inflateSync(Buffer.from(pic,'base64')),dist=inflateSync(Buffer.from(z,'base64'))
 let col=0,dep=0
 for(let i=0;i<w*h;i++){
  const word=(0xff000000|image[4*i]<<16|image[4*i+1]<<8|image[4*i+2])>>>0
  const v=p.surface.pixels[i]
  if(word!==v)col++
  if(p.surface.depth.words[i]!==dist.readUInt16LE(2*i))dep++
 }
 const actual=[],native=[]
 function drawn(list){
  for(const e of list){
   drawn(e.children)
   if(e.mask)for(let j=e.from;j<e.to;j++){
    const {face,shadows,dark:isDark}=p.surface.commands[j]
    if(isDark)dark++
    if(shadows)for(const ring of shadows)actual.push([e.record.node.id,face.id,ring])
   }
  }
 }
 drawn(p.list)
 function expected(rows){
  for(const [id,flags,count,children,packed]of rows){
   expected(children)
   if(!packed)continue
   const data=inflateSync(Buffer.from(packed,'base64'))
   for(let j=0,k=6;j<count;j++){
    const index=data.readUInt16LE(k)
    const shade=data[k+3]
    const length=data.readUInt16LE(k+4)&32767
    k+=6
    if(shade===226&&data.readUInt32LE(k+16)===0x80000000){
     const ring=[]
     for(let pt=0;pt<length;pt++,k+=20)ring.push([data.readInt16LE(k),data.readInt16LE(k+2),data.readFloatLE(k+4)])
     native.push([id,index,ring])
     vertices+=length
    }else k+=20*length
   }
  }
 }
 expected(list)
 polys+=native.length
 assert.deepEqual(actual,native,`shadow polygons in ${key} view ${n}`)
 assert.equal(col+dep,0,`pixels in ${key} view ${n}`)
 total+=w*h;wrong+=col;depth+=dep
}
console.log(rows.length,'Build/Play views,',floor,'ground shadows,',polys,'clipped polygons,',vertices,'vertices,',dark,'fully covered faces,',total,'colour and depth samples')
assert.equal(depth,0)
assert.equal(wrong,0)
