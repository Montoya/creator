// Capture the actual vertex shader outputs, including signed shifts,
// integral division and pixel centres. Test frames never enter the build.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'

import {polygonCheck} from './polygon-check.mjs'
export async function rasterCheck(page){
 await polygonCheck(page)
 const {glassCheck}=await import('./palette-check.mjs')
 await glassCheck(page)
 const reference=JSON.parse(readFileSync('analysis/cad/projection-reference.json'))
 const result=await page.evaluate(async cases=>{
  const {rasterShape,cameraBasis}=await import('/src/raster.js')
  const {screenScale}=await import('/src/projection.js')
  const {rotationWords}=await import('/src/numeric.js')
  const gl=document.createElement('canvas').getContext('webgl2')
  const program=gl.createProgram()
  function compile(type,source){
   const shader=gl.createShader(type)
   gl.shaderSource(shader,'#version 300 es\nprecision highp float;precision highp int;\n'+source)
   gl.compileShader(shader)
   if(!gl.getShaderParameter(shader,gl.COMPILE_STATUS))throw Error(gl.getShaderInfoLog(shader))
   gl.attachShader(program,shader)
  }
  compile(gl.VERTEX_SHADER,`
   #define attribute in
   const mat4 modelMatrix=mat4(1.,0.,0.,0.,0.,1.,0.,0.,0.,0.,-1.,0.,0.,0.,0.,1.);
   in vec3 worldPoint;
   flat out ivec3 result;
   flat out ivec2 screen;
   ${rasterShape}
   void main(){
    result=shapeVertex(worldPoint);
    gl_Position=atPixel(vec4(0.,0.,0.,1.),result);
    vec2 pixel=(gl_Position.xy*vec2(1.,-1.)+1.)*.5*vec2(pixelBounds.zw)-.5;
    screen=(ivec2(floor(pixel+.5))<<16)>>16;
   }`)
  compile(gl.FRAGMENT_SHADER,'out vec4 color;void main(){color=vec4(1.);}')
  gl.transformFeedbackVaryings(program,['result','screen'],gl.INTERLEAVED_ATTRIBS)
  gl.linkProgram(program)
  if(!gl.getProgramParameter(program,gl.LINK_STATUS))throw Error(gl.getProgramInfoLog(program))
  gl.useProgram(program)
  const attr=n=>gl.getAttribLocation(program,n)
  const rows=gl.getUniformLocation(program,'viewRows')
  const bounds=gl.getUniformLocation(program,'pixelBounds')
  const attrs=['pointWord','worldPoint','shapeX','shapeY','shapeZ','shapeExtent'].map(attr)
  const verts=[],target=[]
  const corners=Array.from({length:8},(_,i)=>[4,2,1].map(n=>n&i?16384:0))
  for(const [[w,h,e,a,p,size,turn,pivot,points],[m,shift,out]]of cases){
   const r=rotationWords(turn||[0,0,0]).map(v=>v/16384)
   const columns=[0,1,2].flatMap(i=>[r[i],r[i+3],r[i+6],pivot[i]])
   for(const [i,word]of [...corners,...points].entries()){
    const q=word.map((v,j)=>v*size[j]/16384-pivot[j])
    const surface=p.map((v,j)=>(v-e[j]+pivot[j]+r[j*3]*q[0]+r[j*3+1]*q[1]+r[j*3+2]*q[2])/80)
    verts.push(...word,...surface,...columns,...size,+!!turn)
    const [x,y,d,z,s,t]=out[i]
    target.push(x,y,z,s,t)
   }
  }
  const input=gl.createBuffer(),output=gl.createBuffer()
  gl.bindBuffer(gl.ARRAY_BUFFER,input)
  gl.bufferData(gl.ARRAY_BUFFER,new Float32Array(verts),gl.STATIC_DRAW)
  function vector(loc,n,pos){
   gl.enableVertexAttribArray(loc)
   gl.vertexAttribPointer(loc,n,gl.FLOAT,false,22*4,pos*4)
  }
  vector(attrs[0],3,0)
  vector(attrs[1],3,3)
  for(let j=0;j<4;j++)vector(attrs[2+j],4,6+j*4)
  const actual=new Int32Array(target.length)
  gl.bindBuffer(gl.TRANSFORM_FEEDBACK_BUFFER,output)
  gl.bufferData(gl.TRANSFORM_FEEDBACK_BUFFER,actual.byteLength,gl.STREAM_READ)
  gl.bindBufferBase(gl.TRANSFORM_FEEDBACK_BUFFER,0,output)
  gl.enable(gl.RASTERIZER_DISCARD)
  gl.beginTransformFeedback(gl.POINTS)
  let first=0
  for(const [[w,h,e,a], [m,s,out]]of cases){
   const frame=screenScale(w,h)
   gl.uniform3iv(rows,cameraBasis(frame,a))
   gl.uniform4i(bounds,frame.rx,frame.ry,w,h)
   gl.drawArrays(gl.POINTS,first,out.length)
   first+=out.length
  }
  gl.endTransformFeedback()
  gl.getBufferSubData(gl.TRANSFORM_FEEDBACK_BUFFER,0,actual)
  const failures=[],counts=[0,0,0,0,0]
  for(let i=0;i<target.length;i++){
   if(target[i]===actual[i])continue
   const j=i-i%5
   counts[i%5]++
   if(failures.length<5)failures.push({frame:Math.floor(j/80),pt:(j/5)%16,expected:target.slice(j,j+5),got:[...actual.slice(j,j+5)]})
  }
  return {vertices:first,failures,counts,error:gl.getError()}
 },reference)
 console.log(JSON.stringify(result))
 assert.equal(result.error,0)
 assert.deepEqual(result.failures,[])
 const lines=await page.evaluate(async()=>{
  const {view}=creator
  const {make}=await import('/src/data.js')
  const {rasterLine,clipLine,outlineMatrix}=await import('/src/outline-projection.js')
  const {unit,origin,lib}=await import('/src/data.js')
  const {width:w,height:h}=view.canvas
  const gl=view.renderer.getContext()
  const rgba=new Uint8Array(w*h*4)
  const bricks=[]
  for(let i=0;i<6;i++)bricks.push(make('bricks/00020403_l300100',[70+i*2,0,119]))
  view.sync(bricks,bricks.map(b=>b.id))
  view.objects.visible=false
  view.studs.limit=0
  view.floor.visible=false
  let pixels=0,miss=0,extra=0
  const debug=[]
  const point=p=>[p.x,p.y,-p.z].map((v,i)=>Math.round(v*unit)+origin[i])
  const angle=n=>Math.round(n*32768/Math.PI)<<16>>16
  for(let i=0;i<24;i++){
   const azimuth=i*.45,pitch=i*.052
   view.restore({focus:[i%3===1?73:76,1.2,121],azimuth,pitch,range:7+i%5})
   view.draw()
   // The console renders its own sky and opaque geometry even when
   // the Three.js objects are hidden. Repeat just the overlay pass on
   // a clear buffer to test every line, including the occluded edges.
   view.highlight.project(view.camera,[angle(pitch),angle(azimuth),0],true)
   view.renderer.clear()
   view.renderer.render(view.scene,view.camera)
   gl.readPixels(0,0,w,h,gl.RGBA,gl.UNSIGNED_BYTE,rgba)
   const source=point(view.highlight.position)
   const matrix=outlineMatrix(w,h,point(view.camera.position),[0,angle(azimuth),0,angle(pitch),0,0])
   const expected=new Set()
   for(const e of view.highlight.edges){
    const line=clipLine(matrix,w,h,lib.display.near,
     source.map((n,i)=>n+e[i]),source.map((n,i)=>n+e[i+3]))
    if(line)rasterLine(...line,(x,y)=>expected.add((h-y-1)*w+x))
   }
   const ref=expected.size,prior=extra
   const a=view.highlight.dots.geometry
   let other=0
   for(let j=0;j<a.drawRange.count;j++)if(!expected.has((h-a.attributes.position.getY(j)-1)*w+a.attributes.position.getX(j)))other++
   pixels+=expected.size
   for(let k=0;k<w*h;k++){
    if(rgba[k*4]===255&&!expected.delete(k))extra++
   }
   miss+=expected.size
   if(expected.size||extra-prior)debug.push([i,ref,a.drawRange.count,other,expected.size,extra-prior])
  }
  return {pixels,miss,extra,error:gl.getError(),debug}
 })
 console.log('Projected selection in 24 poses',lines)
 assert.ok(lines.pixels>10000)
 assert.equal(lines.miss+lines.extra+lines.error,0)
}
