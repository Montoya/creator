// Check both WebGL display paths against the original viewer's
// polygon dispatch and the GRMIX diagnostic palette.
import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'

export async function skyCheck(page){
 const w=page.viewportSize().width===1024?610:476
 const list=JSON.parse(await readFile('analysis/cad/driver-sky.json'))
 const cases=list.filter(([[width]])=>width===w).slice(0,10)
 const stats=await page.evaluate(async examples=>{
  const {view}=creator
  const {lib}=await import('/src/data.js')
  const {highColour,indexed,rgb565}=await import('/src/display.js')
  view.sync([])
  view.studs.limit=0
  const gl=view.renderer.getContext()
  let checked=0,bad=0,first
  const factor=Math.PI/32768
  for(const scale of [1,2]){
   const [width,height]=examples[0][0]
   view.resize({...view.viewport,width,height},scale)
   const pixels=new Uint8Array(view.canvas.width*view.canvas.height*4)
   for(const [[w,h,x,y,z],,bands]of examples){
    view.camera.rotation.set(-x*factor,y*factor,z*factor,'YXZ')
    view.camera.updateMatrixWorld()
    view.draw()
    gl.readPixels(0,0,w*scale,h*scale,gl.RGBA,gl.UNSIGNED_BYTE,pixels)
    const encoded=Uint8Array.from(atob(bands),c=>c.charCodeAt(0))
    const want=new Uint8Array(await new Response(new Blob([encoded]).stream().pipeThrough(new DecompressionStream('deflate'))).arrayBuffer())
    for(let v=0;v<h*scale;v++)for(let u=0;u<w*scale;u++){
     const index=want[Math.floor(v/scale)*w+Math.floor(u/scale)]
     if(!index)continue
     const p=((h*scale-1-v)*w*scale+u)*4
     const c=lib.palettes[0][index]
     const target=indexed?[16,8,0].reduce((v,s)=>v|(Math.floor((c>>s&255)/51)*51<<s),0):rgb565?Math.floor((c>>19&31)*255/31)<<16|Math.floor((c>>10&63)*255/63)<<8|Math.floor((c>>3&31)*255/31):highColour?((c&0xf8f8f8)|((c>>5)&0x070707)):c
     const result=pixels[p]*65536+pixels[p+1]*256+pixels[p+2]
     checked++
     if(result!==target){
      bad++
      first??={x,y,z,u,v,index,result,target,scale}
     }
    }
   }
  }
  return {checked,bad,first}
 },cases)
 console.log('WebGL horizon',stats)
 assert.ok(stats.checked>8000000)
 assert.equal(stats.bad,0)
}
