import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'

// The reference runs the complete original renderer up to the in-memory
// BGRA surface, before any CAD studs, editor overlays or scripts.
export async function displayCheck(page){
 const bits=new URL(page.url()).searchParams.get('depth')
 const mode=bits==='16'?'rgb565':bits==='15'?'rgb555':bits==='8'?'indexed':'screens'
 const palette=bits==='8'?JSON.parse(readFileSync('analysis/cad/driver-indexed-tables.json'))[0]:null
 const rows=JSON.parse(readFileSync('analysis/cad/driver-'+mode+'.json'))
 const width=page.viewportSize().width===1024?(bits==='16'?608:610):(bits==='16'?475:476)
 const report=await page.evaluate(async ([list,palette])=>{
  const {view}=creator
  const {origin,unit,make,world,install}=await import('/src/data.js')
  const {geometryFor}=await import('/src/geometry.js')
  const {highColour,rgb565}=await import('/src/display.js')
  const gl=view.renderer.getContext()
  // The isolated GRMIX trials use explicit input sizes, independent
  // of the window border observed in the running ActiveX host.
  const [,width,height]=list[0]
  view.resize({...view.viewport,width,height},1)
  const {camera}=view
  const factor=Math.PI/32768
  const local=a=>a.map((x,i)=>(x-origin[i])/unit)
  async function unpack(data){
   const bytes=Uint8Array.from(atob(data),c=>c.charCodeAt(0))
   return new Response(new Blob([bytes]).stream().pipeThrough(new DecompressionStream('deflate'))).arrayBuffer()
  }
  const results=[]
  // The GRMIX input is the disc tree before the viewer has opened it.
  // Initialize from those records just like model-check.mjs. startViewer()
  // has already reset the original distance visibility bits in the app.
  const source=await fetch('./art/library.bin')
  install(await new Response(source.body.pipeThrough(new DecompressionStream('gzip'))).json())
  view.sync([])
  view.studs.limit=0
  view.studs.mode=0
  view.studs.group.visible=false
  view.studs.detail=0
  view.geometry=b=>geometryFor(b,{beforeScripts:true})
  for(const [key,w,h,eye,[pitch,yaw,roll],bgra,depth]of list){
   const expected=new Uint8Array(await unpack(bgra))
   const words=new Uint16Array(await unpack(depth))
   const pixels=new Uint8Array(w*h*4)
   for(const raw of [true,false]){
    view.sync(raw?[make(key,local([0,0,0]))]:world(key))
    view.studs.group.visible=false
    view.studs.detail=0
    view.shadows.rect.set(0,0,0,0)
    view.palette(0)
    camera.position.fromArray(local(eye))
    camera.position.z*=-1
    camera.rotation.set(-pitch*factor,yaw*factor,roll*factor,'YXZ')
    camera.updateMatrixWorld()
    view.render()
    gl.readPixels(0,0,w,h,gl.RGBA,gl.UNSIGNED_BYTE,pixels)
    const out=view.display.projector.surface
    const stats={key,raw,total:w*h,wrong:0,cpu:0,z:0}
    for(let j=0;j<h;j++)for(let i=0;i<w;i++){
     const p=j*w+i
     const bits=expected[p*2]|expected[p*2+1]<<8
     const source=palette?palette[expected[p]]:rgb565?((bits>>8)&248)|((bits&2016)<<5)|((bits&31)<<19):highColour?((bits>>7)&248)|((bits&992)<<6)|((bits&31)<<19):
      expected[p*4]<<16|expected[p*4+1]<<8|expected[p*4+2]
     const target=rgb565?Math.floor((bits>>11)*255/31)|Math.floor((bits>>5&63)*255/63)<<8|Math.floor((bits&31)*255/31)<<16:highColour?source|((source>>5)&0x070707):source
     const k=4*((h-j-1)*w+i)
     const result=pixels[k]|pixels[k+1]<<8|pixels[k+2]<<16
     if(words[p]!==out.depth.words[p])stats.z++
     if((out.pixels[p]&(rgb565?0xf8fcf8:highColour?0xf8f8f8:0xffffff))!==source)stats.cpu++
     if(result!==target){
      stats.wrong++
      stats.first??=[i,j,target.toString(16),result.toString(16)]
     }
    }
    results.push(stats)
   }
  }
  return results
 },[rows.filter(([,w])=>w===width),palette])
 let wrong=0,z=0,total=0,cpu=0
 for(const r of report){
  cpu+=r.cpu
  wrong+=r.wrong
  z+=r.z
  total+=r.total
  if(r.wrong||r.z||r.cpu)console.log(JSON.stringify(r))
 }
 console.log(report.length,'viewport comparisons,',total,'WebGL samples,',wrong,'colour and',z,'depth differences')
 assert.equal(cpu,0)
 assert.equal(wrong,0)
 assert.equal(z,0)
}
