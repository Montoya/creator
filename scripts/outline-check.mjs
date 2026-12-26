// Compare CAD-generated lines and GRMIX colour/depth after the viewer
// has sorted the actual opening world, including the two windscreens.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync,inflateSync} from 'node:zlib'
import * as T from 'three'
import {install,make,origin,unit} from '../src/data.js'
import {geometryFor} from '../src/geometry.js'
import {displayColours} from '../src/console-display.js'
import {Projector} from '../src/projector.js'
import {screenScale} from '../src/projection.js'
import {pickFace} from '../src/face-pick.js'
import {Highlight,outline} from '../src/highlight.js'

const load=name=>readFileSync('analysis/cad/driver-'+name)
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const projector=new Projector(load('sprites.bin'),displayColours())
const camera=new T.PerspectiveCamera(),high=new Highlight()
const local=v=>v.map((x,i)=>(x-origin[i])/unit)
const brick=make('start',local([0,0,0]))
const mesh=new T.Mesh(geometryFor(brick,{beforeScripts:true}))
mesh.userData.brick=brick
mesh.position.fromArray(brick.pos)
let pixels=0,segments=0,wrappers=0,picks=0,errors=0
const hits=JSON.parse(load('outline-hits.json'))
const rows=JSON.parse(load('outlines.json'))
for(const [index,[w,h,eye,angles,boxes,expected,pic,z]]of rows.entries()){
 const [,yaw,,pitch,,roll]=angles
 const scale=screenScale(w,h)
 camera.userData={consoleWidth:w,consoleHeight:h,screenScale:scale}
 camera.position.fromArray(local(eye))
 camera.position.z*=-1
 projector.begin(camera,[pitch,yaw,roll],0)
 projector.add(mesh,camera)
 // This fixture keeps the original WLD intact as one mesh. Bind the
 // visible objects to their absolute boxes without flattening the tree.
 high.position.fromArray(brick.pos)
 high.position.z*=-1
 high.items=boxes
 high.edges=outline(boxes,high.order=[])
 high.consoleFrame=null
 const lists=projector.outlines=high.consoleLines(w,h,eye,angles,scale)
 const emitted=new Map(expected.map(([id,flags,lines])=>[id,lines]))
 function bind(entries){
  for(const e of entries){
   const node=e.record.node
   const lines=emitted.get(node.id)
   if(lines){
    const box=boxes.find(b=>b.every((value,k)=>value===(k<3?e.bounds[2*k]+eye[k]:e.bounds[2*k-5]-e.bounds[2*k-6])))
    assert.ok(box,'Missing body '+node.id)
    const list=lists.get(box)
    for(const [flag,pass]of [[32,'before'],[0,'after']]){
     const native=lines.filter(l=>l[0]===flag).map(l=>[l.slice(1,4),l.slice(4)])
     assert.deepEqual(list?.[pass]??[],native,'Object '+node.id+' '+pass)
    }
    e.mesh={userData:{brick:box}}
    e.source=null
    segments+=lines.length
    wrappers++
    emitted.delete(node.id)
   }
   bind(e.children)
  }
 }
 bind(projector.list)
 assert.equal(emitted.size,0)
 projector.draw()
 projector.outlines=null
 projector.pickSpans=[]
 for(const [x,y,id,face]of hits[index]){
  const result=pickFace(projector,x,y)
  picks++
  if((result?.object??0)!==id||(result?.face??0)!==face){
   if(++errors<=12)console.log({index,x,y,id,face,object:result?.object,got:result?.face})
  }
 }
 const image=inflateSync(Buffer.from(pic,'base64'))
 const depth=inflateSync(Buffer.from(z,'base64'))
 for(let i=0;i<w*h;i++){
  const rgb=(0xff000000|image[4*i]<<16|image[4*i+1]<<8|image[4*i+2])>>>0
  if(rgb!==projector.surface.pixels[i])assert.equal(projector.surface.pixels[i],rgb,'Colour at '+i+' frame '+index)
  const word=depth.readUInt16LE(2*i)
  if(word!==projector.surface.depth.words[i])assert.equal(projector.surface.depth.words[i],word,'Depth at '+i+' frame '+index)
 }
 pixels+=w*h
}
console.log('Checked',picks,'original mouse hits near selection edges.')
assert.equal(errors,0)
assert(segments>100&&wrappers>=10)
console.log('Matched',pixels,'colour and depth samples for',segments,'lines around',wrappers,'objects in',rows.length,'frames.')
