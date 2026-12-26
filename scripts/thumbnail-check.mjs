// The 98 x 68 save preview uses the active camera with SetWSize.
// Test a selection rendered in isolation as well as complete worlds.
import {readFileSync} from 'node:fs'
import {gunzipSync,inflateSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,spec,origin,unit,world,make} from '../src/data.js'
import {selectionGraph,owners} from '../src/body-selection.js'
import {StudPool} from '../src/studs.js'
import {displayCoverage} from '../src/coverage.js'
import {geometryFor} from '../src/geometry.js'
import {displayColours} from '../src/console-display.js'
import {Projector} from '../src/projector.js'
import {skyLines,paintSky} from '../src/sky.js'
import {perspective,savedScale,screenScale,restoredConsole} from '../src/projection.js'
import * as T from 'three'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const p=new Projector(readFileSync('analysis/cad/driver-sprites.bin'),displayColours())
const consoles=JSON.parse(readFileSync('analysis/cad/saved-console.json'))
const header=(w,h,{rx,ry,cx,cy,sx,sy,sz})=>[rx,ry,cx,cy,0,w-1,0,h-1,sx,sy,sz]
for(const [w,h,initial,saved,after]of consoles){
 assert.deepEqual(header(w,h,screenScale(w,h)),initial)
 assert.deepEqual(header(98,68,savedScale(98,68)),saved)
 const full=restoredConsole({width:w,height:h})
 assert.deepEqual(header(full.width,full.height,full.screen),after)
}
const rows=JSON.parse(readFileSync('analysis/cad/thumbnails.json'))
const w=98,h=68
const screen=savedScale(w,h)
const {cx,cy,rx,ry,sx,sy,sz}=screen
let pins=0,models=0,errors=0,pixels=0
let v
function view(key,ids,all=world(key)){
 const contact=new Map()
 for(const group of selectionGraph(all.filter(b=>!spec(b.key).scenery)).values())
   for(const part of group.parts)contact.set(part.id,part)
 for(const id of ids)assert(contact.has(id),key+' missing '+id)
 const visible=new Set(owners(ids.map(id=>contact.get(id))))
 const items=ids.length?all.filter(b=>visible.has(b)):all
 const {parts,masks}=displayCoverage(items)
 const scene={key,ids,scene:new T.Scene(),camera:new T.PerspectiveCamera(),objects:new T.Group(),pinGroup:new T.Group(),uniforms:{paletteIndex:{value:0}}}
 for(const b of items){
  const geo=geometryFor(b,{beforeScripts:true,covered:ids.length?new Set():masks.get(b)??new Set()})
  const mesh=new T.Mesh(geo)
  mesh.userData={brick:b,contacts:parts.get(b)}
  mesh.position.fromArray(b.pos)
  scene.objects.add(mesh)
 }
 scene.studs=new StudPool(scene)
 scene.studs.limit=50
 return scene
}
function compareSurface(pic,z){
 const image=inflateSync(Buffer.from(pic,'base64')),depth=inflateSync(Buffer.from(z,'base64'))
 let col=0,dep=0
 for(let i=0;i<w*h;i++){
  const word=(0xff000000|image[4*i]<<16|image[4*i+1]<<8|image[4*i+2])>>>0
  if(word!==p.surface.pixels[i])col++
  if(p.surface.depth.words[i]!==depth.readUInt16LE(2*i))dep++
 }
 return [col,dep]
}
for(const [key,ids,eye,pitch,yaw,scale,used,pic,z] of rows){
 assert.deepEqual([cx,cy,rx,ry,sx,sy,sz],scale)
 if(v?.key!==key||ids.length||v.ids.length)v=view(key,ids)
 if(ids.length)models++
 const {camera,studs}=v
 camera.position.fromArray(eye.map((n,i)=>(n-origin[i])/unit))
 camera.position.z*=-1
 perspective(camera,w,h,screen)
 camera.userData.windowWidth=475
 const angles=[pitch,yaw,0]
 for(const m of v.objects.children)delete m.userData.detail
 studs.update(angles)
 const sky=skyLines(w,h,angles,screen)
 const backdrop=new Uint8Array(w*h).fill(sky.solid)
 paintSky(w,h,sky,(col,y,l,r)=>backdrop.fill(col,y*w+l,y*w+r+1))
 p.scene(v,camera,0,angles,backdrop)
 const [col,dep]=compareSurface(pic,z)
 if(col||dep||studs.used!==used){
  console.error(key,ids.length,pitch,studs.used,used,col,dep)
  errors++
 }
 pins+=studs.used;pixels+=w*h
}
console.log('Saved previews',rows.length-models,'worlds',models,'models',pins,'stud shapes',pixels,'pixels and depths')
assert.equal(errors,0)

// The top of this one-stud slope is a two-pixel span. On its second
// pixel the 98px client uses affine UVs, the game windows use depth.
const slopes=JSON.parse(readFileSync('analysis/cad/saved-slope.json'))
assert.deepEqual(slopes.map(row=>row[0]),[[98,68],[475,354],[608,453]])
const sample=view('slope',[],[make('bricks/10030403_l329700_152',[118,0,115])])
const {camera}=sample
camera.position.set(6019/unit,4226/unit,-4956/unit)
perspective(camera,w,h,screen)
const angles=[4551,0,0]
sample.studs.update(angles)
for(const [[width,height],pic,z]of slopes){
 camera.userData.windowWidth=width
 p.scene(sample,camera,0,angles,new Uint8Array(w*h))
 assert.deepEqual(compareSurface(pic,z),[0,0],width+' by '+height)
 const colour=width===98?0xf0f0f0:0xf8f8f8
 assert.equal(p.surface.pixels[55*w+89]&0xffffff,colour)
}
console.log(slopes.length*w*h,'slope preview pixels and depths matched at three window sizes')
