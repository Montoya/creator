import assert from 'node:assert/strict'
import {Depth,solidFace} from '../src/scanlines.js'
import {TextureRasterizer,texturePalette} from '../src/texture-mapper.js'
import {readFileSync} from 'node:fs'
import {gunzipSync,inflateSync} from 'node:zlib'

const lib=JSON.parse(gunzipSync(readFileSync('public/art/library.bin')))
const rows=JSON.parse(readFileSync('analysis/cad/driver-depth.json'))
const raster=new TextureRasterizer()
const atlas=readFileSync('analysis/cad/driver-sprites.bin')
const palette=texturePalette(lib.palettes[0])
const [w,h]=rows[0][0][0][1]
const image=new Uint32Array(w*h)
const depth=new Depth(w,h,lib.display.near,lib.display.far)
let objects=0
for(const [n,[items,pic,buf]]of rows.entries()){
 image.fill(0xff5d411a)
 depth.words.fill(0)
 let header
 for(const [,,polys]of items){
  objects++
  for(const pass of [32,0])for(const [,flags,,packed,coords]of polys){
   if((flags&32)!==pass)continue
   if(flags&16){header=coords[0];continue}
   if(flags&128){
    const [sprite,wrap,...normal]=header
    const light=Math.max(0,((packed&255)-128)>>4)
    raster.draw(image,w,coords,normal,lib.sprites[sprite],atlas,palette,light,!!wrap,coords.length,depth)
   }else solidFace(image,w,coords,packed,coords.length,depth)
  }
 }
 const col=inflateSync(Buffer.from(pic,'base64')),z=inflateSync(Buffer.from(buf,'base64'))
 for(let i=0,j=0;i<w*h;i++,j+=4){
   const word=col[j]<<16|col[j+1]<<8|col[j+2]|0xff000000
   if(image[i]!==(word>>>0))assert.equal(image[i],word>>>0,`colour in scene ${n} at ${i}`)
   const zd=z.readUInt16LE(i*2)
   if(zd!==depth.words[i])assert.equal(depth.words[i],zd,`depth in scene ${n} at ${i}`)
 }
}
console.log('Matched',rows.length*w*h,'GRMIX pixel colours and depths in',rows.length,'scenes with',objects,'objects.')

// The slope table starts at the absolute pixel in the console window.
// A cut-out must make the same steps as the matching part of a whole run.
{
 const whole=new TextureRasterizer(),part=new TextureRasterizer()
 const view=part.viewport={consoleX:223,consoleY:129,windowWidth:800}
 for(const [nx,ny]of [[3,7],[7,-3],[-5,9],[9,5],[1,800],[0,0]]){
  whole.direction(nx,ny,10,800,600,800)
  part.direction(nx,ny,10,93,91,93)
  assert.equal(part.vertical,whole.vertical)
  assert.equal(part.depth,whole.depth)
  const start=whole.vertical?view.consoleY:view.consoleX
  const size=whole.vertical?91:93
  for(let j=0;j<=size;j++)
   assert.equal(part.offset[j],whole.offset[start+j]-whole.offset[start])
 }
}

// A dot projected onto the bezel must not wrap to the next scanline.
{
 const px=new Uint32Array(3*2),edges=[]
 const view={consoleX:4,consoleY:12,edge:(x,y,c)=>edges.push([x,y,c>>>0])}
 const ring=(...points)=>solidFace(px,3,points,0x00112233,points.length,null,false,null,view)
 ring([3,0,50])
 ring([1,2,50])
 ring([2,0,50],[3,0,50])
 assert.deepEqual(edges,[[7,12,0xff112233],[5,14,0xff112233]])
 assert.deepEqual([...px],[0,0,0xff112233,0,0,0])
}
console.log('Checked monitor texture slopes and points on the bezel')
