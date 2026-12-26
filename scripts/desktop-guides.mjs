// Locate a Windows capture within one period of the SCL 922 preview.
// Compare the entire projected scene, sweeping simulated time only.
import {readFile} from 'node:fs/promises'

const reference={spin:65,flap:68,speed:73,low:77,high:81,phase:86,resume:98,hinge:107,setmax:111}
// The emulator records wall time every three seconds. Align the
// preview by its elapsed game time within one cycle, in milliseconds.
// All transforms, colours and pixels still come from the live scripts.
const times={
 800:{spin:2638,flap:3861,speed:2868,low:1802,high:834,phase:2847,resume:743,hinge:1658,setmax:902},
 1024:{spin:3661,flap:3838,speed:213,low:2892,high:2087,phase:238,resume:1941,hinge:1555,setmax:1891}
}
const lamps={
 800:{selectspin:1,turnoff:1,selecthinge:1,hingeoff:0,selectcharge:1,done:0,selectradio:1,end:0,own:1},
 1024:{selectspin:0,turnoff:0,selecthinge:0,hingeoff:1,selectcharge:1,done:1,selectradio:0,end:1,own:0}
}
export async function settleAction(page,name){
 const {width}=page.viewportSize()
 const elapsed=times[width][name]
 if(elapsed!=null)await page.evaluate(async ms=>{
  const {guides}=creator
  cancelAnimationFrame(guides.frame)
  guides.advance(ms)
  // invalidate queues a render. WebKit and Firefox can capture the
  // previous buffer until the following compositor pass.
  await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)))
 },elapsed)
 const lamp=lamps[width][name]
 if(lamp!=null){
  // Observe the timer transition, then capture before its next tick.
  const state=on=>page.waitForFunction(on=>{
   const img=creator.panel.prop?.firstChild
   return img?.complete&&img.src.endsWith(on?'_PROPERTY_ON.png':'_PROPERTY_OFF.png')
  },on,{timeout:3500})
  await state(!lamp)
  await state(!!lamp)
 }
}

export async function compareGuide(page,name){
 const id=reference[name]
 if(!id)return
 const refine=process.argv.find(a=>a.startsWith('--guide-ms='))?.split('=')[1].split(',')
 if(refine&&!refine.includes(name))return
 const guest=page.viewportSize().width===1024?'acthd':'actedit'
 const frames=refine?[id-1,id,id+1]:[id,id+1]
 const sources=await Promise.all(frames.map(async i=>{
  const data=await readFile('analysis/windows/frames/'+guest+'/'+String(i).padStart(3,'0')+'.png')
  return 'data:image/png;base64,'+data.toString('base64')
 }))
 const output=await page.evaluate(async sources=>{
  const {view:v,guides:g}=creator
  const {properties}=await import('/src/figures.js')
  const {rgb565}=await import('/src/display.js')
  const mask=rgb565?0xf8fcf8:0xffffff
  const {x,y,width:w,height:h}=v.viewport
  const targets=await Promise.all(sources.map(async url=>{
   const img=new Image()
   img.src=url
   await img.decode()
   const canvas=document.createElement('canvas')
   canvas.width=w;canvas.height=h
   const ctx=canvas.getContext('2d')
   ctx.drawImage(img,-x,-y)
   return new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer)
  }))
  cancelAnimationFrame(g.frame)
  v.draw()
  const p=v.display.projector
  const [,yaw,,pitch,,roll]=p.angles
  const angles=[pitch,yaw,roll]
  const sky=v.floor.material.uniforms.sky.value.image.data
  const period=Math.abs(properties(g.item).Period)
  const best=targets.map(()=>({count:Infinity,first:-1,last:-1}))
  const samples=sources.length===3?period:720
  for(let j=0;j<samples;j++){
   const ms=Math.floor(j*period/samples)
   g.advance(ms)
   const {pixels}=p.scene(v,v.camera,0,angles,sky)
   for(const [k,target]of targets.entries()){
    let n=0
    for(let i=0;i<pixels.length;i++)if((pixels[i]^target[i])&mask)n++
    if(n<best[k].count)best[k]={count:n,first:ms,last:ms}
    if(n===best[k].count)best[k].last=ms
   }
  }
  return {period,best}
 },sources)
 console.log('Guide',guest,name,JSON.stringify(output))
}
