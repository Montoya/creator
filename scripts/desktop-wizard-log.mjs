// Observe a small rectangle whenever the guest writes a frame.
// A normal desktop screenshot can miss several 10 ms animation steps.
import {readFile,writeFile} from 'node:fs/promises'
import {join} from 'node:path'

function track([width,x,y,w,h,depth,target]){
 const start=performance.now()
 const table=Uint32Array.from({length:256},(_,v)=>{
  for(let b=0;b<8;b++)v=(v>>>1)^(v&1?0xedb88320:0)
  return v
 })
 const frames=[],surfaces=[],transients=[]
 const standard=depth===16?[2626258699,4083929645]:[3699163671,1739736467]
 let lit=false
 let last,writes=0
 const mask=depth===16?0x00f8fcf8:0x00ffffff
 function record(image){
  const t=performance.now()-start
  writes++
  if(t<48000)return
  const {data}=image
  const pixels=new Uint32Array(data.buffer,data.byteOffset,data.length>>2)
  let crc=-1
  for(let j=0;j<pixels.length;j++){
   const value=pixels[j]&mask
   crc=table[(crc^value)&255]^(crc>>>8)
   crc=table[(crc^value>>>8)&255]^(crc>>>8)
   crc=table[(crc^value>>>16)&255]^(crc>>>8)
  }
  crc=(~crc)>>>0
  if(crc!==last){
   if(target){
    if(standard[0]===crc)lit=true
    else if(lit&&crc!==standard[1]&&transients.length<12){
     // Retain a bounded set of raw RGBA crops if a presentation falls
     // between the two known complete images. No compression or scaling.
     transients.push({frame:frames.length,write:writes,rgba:btoa(String.fromCharCode(...data))})
    }
   }
   frames.push([Math.round(t),crc])
   last=crc
  }
 }
 // The st-jit guest can present through WebGL. Measure the visible
 // desktop crop once per display refresh, independently of the game.
 const crop=new OffscreenCanvas(w,h).getContext('2d',{willReadFrequently:true})
 function read(){
  const gl=document.querySelector('#boxedwine-webgl-canvas-0')
  const surface=gl&&getComputedStyle(gl).visibility==='visible'?gl:document.querySelector('#canvas')
  const current=[surface?.id,surface?.width,surface?.height].join('/')
  if(current!==surfaces.at(-1)?.[1])surfaces.push([Math.round(performance.now()-start),current])
  if(surface?.width===width&&surface.height===width*3/4){
   crop.drawImage(surface,x,y,w,h,0,0,w,h)
   record(crop.getImageData(0,0,w,h))
  }
  requestAnimationFrame(read)
 }
 setTimeout(read,48000)
 window.readCreatorControl=()=>({width,rect:[x,y,w,h],depth,writes,surfaces,frames,...(target?{transients}:{})})
}
export async function controlLog(page,folder,width,bpp,target=false){
 const {controls}=JSON.parse(await readFile('public/art/timers.json'))
 const name=target?'target':'wizard'
 const rect=target?controls[width].frmViz.Pic_Centre.slice():controls[width].frmWiz.Wizard
 if(target)rect[0]+=width===800?273:350
 await page.addInitScript(track,[width,...rect,bpp,target])
 return async last=>{
  const log=await page.evaluate(()=>window.readCreatorControl())
  await writeFile(join(folder,name+'.json'),JSON.stringify(log))
  if(last&&log.frames.length<10)throw Error('Missing '+name+' frames')
 }
}
