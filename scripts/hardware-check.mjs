// Compare the browser submissions immediately before rasterization with
// GRMIX's native D3D execute buffers, including depth and texture state.
import {readFileSync} from 'node:fs'
import {gunzipSync,inflateSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {PerspectiveCamera,Mesh} from 'three'
import {install,lib,origin,unit,make} from '../src/data.js'
import {geometryFor} from '../src/geometry.js'
import {displayColours} from '../src/console-display.js'
import {Projector} from '../src/projector.js'
import {screenScale} from '../src/projection.js'
import {HardwareStream} from '../src/hardware-stream.js'

const read=name=>JSON.parse(readFileSync('analysis/cad/driver-hardware'+name+'.json'))
const unpack=s=>inflateSync(Buffer.from(s,'base64'))
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const stream=new HardwareStream(lib)
const p=new Projector(null,displayColours())
p.surface.hardware=stream
let checks=0,prims=0,textured=0,lines=0,groups=0
function compare(where,data,ops,allUV=false){
 const v=unpack(data)
 const b=unpack(ops)
 const {point,uv,diffuse,indices,ranges}=stream
 assert.equal(b[0],9)
 assert.equal(stream.count,b.readUInt32LE(12),where+' vertex count')
 assert.equal(v.length,32*stream.count)
 const state=[]
 let at=0,group=0
 for(let i=20;i<b.length;){
  const op=b[i],stride=b[i+1],n=b.readUInt16LE(i+2)
  i+=4
  if(op===8){
   for(let j=0;j<n;j++,i+=stride)state[b.readUInt32LE(i)]=b.readUInt32LE(i+4)
   continue
  }
  assert(op===3||op===2)
  if(!n)continue
  prims++
  if(op===2)lines++
  if(state[1])textured++
  const size=op===2?2:3
  const first=b.readUInt16LE(i)
  const mode=state[7]+(op===2?2+4*state[16]:0)
  const range=ranges[group]
  assert.equal(range.mode,mode,where+' state at '+first)
  for(let j=0;j<n;j++,i+=stride){
   for(let k=0;k<size;k++){
    const idx=b.readUInt16LE(i+2*k)
    if(indices[at++]!==idx)assert.fail(where+' topology at '+at)
    if(uv[idx*3+2]!==state[1])assert.fail(where+' texture '+uv[idx*3+2]+' expected '+state[1]+' at '+idx)
   }
  }
  if(at===range.start+range.count)group++
 }
 assert.equal(group,stream.groups,where+' draw batches')
 assert.equal(at,stream.used,where+' indices')
 groups+=group
 for(let j=0;j<stream.count;j++){
  const o=j*32
  for(let k=0;k<4;k++){
   const actual=point[4*j+k],original=v.readFloatLE(o+k*4)
   if(actual!==original)assert.equal(actual,original,where+' vertex '+j+' coordinate '+k)
  }
  const color=v.readUInt32LE(o+16)
  if(color!==diffuse[j])assert.equal(diffuse[j].toString(16),color.toString(16),where+' vertex '+j+' ARGB')
  if(uv[j*3+2]||allUV)for(let k=0;k<2;k++)assert.equal(uv[j*3+k],v.readFloatLE(o+24+4*k),where+' vertex '+j+' uv'+k)
 }
 checks+=stream.count
}

const samples=read('')
for(const [i,[flags,force,texture,ring,v,b]]of samples.entries()){
 stream.reset()
 if(!(flags&0x48))stream.primitive(ring,ring.length,0,true,texture,!(flags&4)&&(force||flags&1))
 compare('primitive '+i,v,b,true)
}
if(process.argv.includes('--primitives')){
 console.log(checks+' hardware vertices checked')
 process.exit(0)
}
const plain=process.argv.includes('--plain')
if(plain)lib.sprites={}
const models=plain?JSON.parse(readFileSync(process.argv[3])):read('-models')
const local=a=>a.map((v,i)=>(v-origin[i])/unit)
for(const [i,[key,args,,v,b]]of models.entries()){
 const [w,h,eye,[,yaw,,pitch,,roll],pos]=args
 const camera=new PerspectiveCamera()
 const brick=make(key,local(pos))
 const mesh=new Mesh(geometryFor(brick,{beforeScripts:true}))
 mesh.position.fromArray(brick.pos)
 mesh.userData.brick=brick
 camera.position.fromArray(local(eye))
 camera.position.z*=-1
 camera.userData={consoleWidth:w,consoleHeight:h,screenScale:screenScale(w,h)}
 p.begin(camera,[pitch,yaw,roll],0)
 p.add(mesh,camera)
 p.draw()
 compare(key+' frame '+i,v,b)
}
console.log(samples.length+' hardware inputs, '+models.length+' frames, '+prims+' primitives ('+lines+' lines, '+textured+' textured), '+checks+' transformed vertices, '+groups+' draw batches verified')
