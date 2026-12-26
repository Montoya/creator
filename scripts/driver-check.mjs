import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {textureLight} from '../src/texture-mapper.js'
import {faceNormal} from '../src/driver.js'
import {Surface,prepareShape} from '../src/surface.js'
import {gunzipSync,inflateSync} from 'node:zlib'
import {displayIndex} from '../src/colours.js'
import {cameraFrame,objectFrame,shapePoints,consolePoint,faceVisible,driverPixel,clipFace} from '../src/driver.js'
import {screenScale} from '../src/projection.js'

const lib=JSON.parse(gunzipSync(readFileSync('public/art/library.bin')))
const read=name=>JSON.parse(readFileSync('analysis/cad/'+name+'.json'))
const [palettes]=read('palette-colours')
const frames=read('driver-frames'),cases=read('driver-shapes')
const find=(root,id)=>root.id===id?root:root.children?.map(x=>find(x,id)).find(Boolean)
const {near,far}=lib.display
let faces=0,vertices=0,transformed=0

let pixels=0,decals=0
const atlas=readFileSync('analysis/cad/driver-sprites.bin')
const surface=new Surface(lib,atlas,palettes)
function compare(node,args,polys,picture,check,textured=false){
 const [w,h,e,a,p,size,t,pivot]=args
 const scale=screenScale(w,h)
 const mesh=lib.meshes[node.shape]
 const view=cameraFrame(e,a)
 const local=objectFrame(view,p,t,pivot)
 const model=prepareShape(lib,node,0,textured)
 surface.resize(w,h,scale)
 surface.begin(0)
 if(model)surface.draw(model,local,size)
 const image=surface.pixels
 const vs=shapePoints(local,size,mesh.points,mesh.edgeRules)
 const s=vs.map(pt=>consolePoint(scale,pt))
 transformed+=vs.length
 if(check){
  const diff=(x,y)=>x.map((n,i)=>n-y[i]||0)
  assert.ok(diff(view,check[0]).every(n=>!n))
  assert.ok(diff(local,check[1]).every(n=>!n))
  assert.equal(String(vs),String(check[2]))
  assert.equal(String(s),String(check[3]))
  for(const [i,point]of check[4].entries()){
   if(point[0]!==-1)assert.deepEqual(driverPixel(w,h,s[i]),point)
  }
 }
 let plane=true,drawn=0
 for(const [id,flags,...ids]of mesh.faces){
  if(flags&16)continue
  const facing=ids.length<3||faceVisible(vs[ids[0]],vs[ids[1]],vs[ids[2]])
  const flip=!!(flags&32)
  if(flags&2)plane=true
  else if(!(flags&64))plane=facing!==flip
  if(!(flags&2)&&plane===flip)continue
  const shade=displayIndex(mesh,node,id)
  const tex=textured&&node.tex?.[id]
  const tile=tex&&lib.sprites[tex[0]]
  if(!shade&&!tile)continue
  const ring=ids.map((i,k)=>tile?[...s[i],tex[k*2+2]||0,tex[k*2+3]||0,...vs[i]]:s[i])
  if(flags&2&&!facing)ring.reverse()
  const clipped=clipFace(ring,near*scale.sz/16384,far*scale.sz/16384,scale)
  if(!clipped.length)continue
  const coords=clipped.map(v=>[...driverPixel(w,h,v),v[2]*16384/scale.sz,...v.slice(3,5)])
  let colour=shade,packed=palettes[0][shade]
  if(tile){
   const {start,intensity}=node.texLight?textureLight(lib.lightLevels,shade):{start:shade,intensity:255,level:7}
   const normal=faceNormal(vs[ids[0]],vs[ids[1]],vs[ids[2]])
   const wrap=tex.slice(2).some(n=>n<0||n>1)
   const header=polys[drawn++]
   assert.equal(header[0],id)
   assert.ok(header[1]&16)
   assert.equal(header[1]&2,node.texLight?2:0)
   assert.deepEqual(header[4][0],[tex[0],+wrap,...normal])
   colour=start
   packed=intensity*0x10101
   decals++
  }
  const [face,,index,rgb,expected]=polys[drawn++]
  assert.equal(face,id)
  assert.equal(index,colour)
  assert.equal(rgb,packed)
  assert.deepEqual(coords,tile?expected:expected.map(v=>v.slice(0,3)))
  faces++
  vertices+=coords.length
 }
 assert.equal(drawn,polys.length)
 if(picture){
  const [x0,y0,width,height,data]=picture
  const expected=inflateSync(Buffer.from(data,'base64'))
  for(let y=0,i=0;y<height;y++)for(let x=0;x<width;x++,i+=4){
   const actual=image[(y+y0)*w+x+x0]
   const word=expected[i]<<16|expected[i+1]<<8|expected[i+2]|0xff000000
   if(actual!==(word>>>0))assert.equal(actual,word>>>0,`shape ${node.shape} at (${x0+x},${y0+y})`)
  }
  pixels+=width*height
 }
}
for(const [args,out,picture]of frames)compare(lib.catalog['bricks/00020403_l300100'].children[0],args,out[5],picture,out)
for(const [[key,index],args,polys,picture]of cases)compare(find(lib.catalog[key],index+1),args,polys,picture)
console.log("Matched",pixels,"pixels in the isolated GRMIX solid-colour images.")
const plain=pixels
const textured=read('driver-textures')
for(const [[key,index],args,polys,picture]of textured)compare(find(lib.catalog[key],index+1),args,polys,picture,null,true)
console.log('Matched',pixels-plain,'pixels including',decals,'decals on',textured.length,'textured brick images.')
const frustum=read('driver-frustum'),before=pixels
for(const [[key,index],args,polys,picture] of frustum)compare(find(lib.catalog[key],index+1),args,polys,picture,null,true)
console.log('Matched',pixels-before,'pixels in',frustum.length,'near and far camera views.')
console.log('Matched',frames.length,'camera poses,',cases.length,'brick shapes,',transformed,'vertices and',faces,'GRMIX faces with',vertices,'output points.')
