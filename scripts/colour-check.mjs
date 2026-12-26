import {readFileSync} from 'node:fs'
import {gunzipSync,inflateSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,lib,origin,unit,make} from '../src/data.js'
import {geometryFor} from '../src/geometry.js'
import {indexedPalette} from '../src/indexed.js'
import {displayColours} from '../src/console-display.js'
import {Projector} from '../src/projector.js'
import {skyLines,paintSky} from '../src/sky.js'
import {screenScale} from '../src/projection.js'
import {PerspectiveCamera,Mesh} from 'three'

const load=name=>readFileSync('analysis/cad/driver-'+name)
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const atlas=load('sprites.bin')
const inks=displayColours()
function check(mode){
 const p=new Projector(atlas,inks,mode)
 const indexed=mode==='indexed'
 const [palette,ramps]=JSON.parse(load('indexed-tables.json'))
 if(indexed){
  const actual=indexedPalette(lib.palettes[0],lib.display.reserved)
  assert.deepEqual([...actual.desktop],palette)
  assert.deepEqual([...actual.ramps],ramps)
 }
 let wrong=0,z=0,total=0
 const rows=JSON.parse(load(mode+'.json'))
 for(const [n,[key,w,h,eye,[pitch,yaw,roll],pic,depth]] of rows.entries()){
  if(process.argv.length>2&&!process.argv.slice(2).includes(String(n)))continue
  const camera=new PerspectiveCamera()
  const local=a=>a.map((v,i)=>(v-origin[i])/unit)
  const b=make(key,local([0,0,0]))
  const mesh=new Mesh(geometryFor(b,{beforeScripts:true}))
  mesh.position.fromArray(b.pos)
  mesh.userData.brick=b
  camera.position.fromArray(local(eye))
  camera.position.z*=-1
  camera.userData={consoleWidth:w,consoleHeight:h,screenScale:screenScale(w,h)}
  const sky=skyLines(w,h,[pitch,yaw,roll])
  const backdrop=new Uint8Array(w*h).fill(sky.solid)
  paintSky(w,h,sky,(col,y,l,r)=>backdrop.fill(col,y*w+l,y*w+r+1))
  p.begin(camera,[pitch,yaw,roll],0,backdrop)
  p.add(mesh,camera)
  p.draw()
  const image=inflateSync(Buffer.from(pic,'base64')),words=inflateSync(Buffer.from(depth,'base64'))
  let count=0
  const errors={}
  for(let i=0;i<w*h;i++){
   const v=p.surface.pixels[i]
   const result=indexed?v&0xffffff:mode==='rgb565'?(v&248)<<8|(v>>5&2016)|(v>>19&31):(v&248)<<7|(v>>6&992)|(v>>19&31)
   const expected=indexed?palette[image[i]]:image.readUInt16LE(2*i)
   if(expected!==result){
    if(!count&&process.argv.length>2)console.log('pixel',i%w,Math.floor(i/w),v.toString(16))
    count++
    const pair=expected.toString(16)+'>'+result.toString(16)
    errors[pair]=(errors[pair]||0)+1
   }
   if(p.surface.depth.words[i]!==words.readUInt16LE(2*i))z++
  }
  if(count)console.log(n,key,count,JSON.stringify(Object.entries(errors).sort((a,b)=>b[1]-a[1]).slice(0,3)))
  total+=w*h
  wrong+=count
 }
 console.log({mode,total,wrong,z})
 assert.equal(wrong,0)
 assert.equal(z,0)
}
if(!process.env.INDEXED){check('rgb555');check('rgb565')}
check('indexed')
