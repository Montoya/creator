import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'

// Compare the browser's fill rule with actual coverage from the
// software driver's 0x10019590 routine. Put each polygon on its own tile.
export async function polygonCheck(page){
 for(const type of ['polygon','slope']){
 const input=JSON.parse(readFileSync('analysis/cad/'+type+'-pixels.json'))
 const results=await page.evaluate(async([w,h,cases])=>{
  const {rasterCommon}=await import('/src/raster.js')
  const canvas=document.createElement('canvas')
  const n=Math.sqrt(cases.length)
  const width=canvas.width=n*w,height=canvas.height=n*h
  const gl=canvas.getContext('webgl2',{antialias:false})
  const program=gl.createProgram()
  for(const [t,code] of [
   [gl.VERTEX_SHADER,rasterCommon+
    'in vec2 p;uniform bool corrected;void main(){'+
    'gl_Position=atPixel(vec4(0.,0.,0.,1.),ivec3(p,2.));'+
    'if(corrected)gl_Position=spanPixel(gl_Position);}'],
   [gl.FRAGMENT_SHADER,'out vec4 color;void main(){color=vec4(1.);}']
  ]){
   const shader=gl.createShader(t)
   gl.shaderSource(shader,'#version 300 es\nprecision highp float; precision highp int;\n'+code)
   gl.compileShader(shader)
   if(!gl.getShaderParameter(shader,gl.COMPILE_STATUS))throw Error(gl.getShaderInfoLog(shader))
   gl.attachShader(program,shader)
  }
  gl.linkProgram(program)
  if(!gl.getProgramParameter(program,gl.LINK_STATUS))throw Error(gl.getProgramInfoLog(program))
  gl.useProgram(program)
  const vertices=[],expected=new Uint8Array(width*height)
  for(const [k,[ring,hits]]of cases.entries()){
   const u=k%n*w,v=Math.floor(k/n)*h
   for(const i of hits)expected[(height-1-(v+Math.floor(i/w)))*width+u+i%w]=255
   for(let t=1;t<ring.length-1;t++)for(const [x,y]of[ring[0],ring[t],ring[t+1]])
    vertices.push(x+u-width/2,height/2-y-v)
  }
  const input=gl.createBuffer()
  const loc=gl.getAttribLocation(program,'p')
  gl.bindBuffer(gl.ARRAY_BUFFER,input)
  gl.bufferData(gl.ARRAY_BUFFER,new Float32Array(vertices),gl.STATIC_DRAW)
  gl.enableVertexAttribArray(loc)
  gl.vertexAttribPointer(loc,2,gl.FLOAT,false,0,0)
  gl.uniform4i(gl.getUniformLocation(program,'pixelBounds'),1,1,width,height)
  const rgba=new Uint8Array(width*height*4)
  const rows=[]
  for(const corrected of [0,1]){
   gl.uniform1i(gl.getUniformLocation(program,'corrected'),corrected)
   gl.clear(gl.COLOR_BUFFER_BIT)
   gl.drawArrays(gl.TRIANGLES,0,vertices.length/2)
   gl.readPixels(0,0,width,height,gl.RGBA,gl.UNSIGNED_BYTE,rgba)
   let count=0,miss=0,extra=0
   for(let i=0;i<expected.length;i++){
    if(expected[i])count++
    if(expected[i]!==rgba[i*4])expected[i]?miss++:extra++
   }
   rows.push({corrected,count,miss,extra,diff:miss+extra})
  }
  return {rows,error:gl.getError()}
 },input)
 console.log(type+' coverage',results.rows)
 const [a,b]=results.rows
 assert.equal(results.error,0)
 assert.ok(b.count>30000&&b.diff<a.diff*.25&&b.diff/b.count<.025)
 }
}
