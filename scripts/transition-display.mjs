import assert from 'node:assert/strict'
import {readFileSync}from 'node:fs'

// Composite flat white layers on black. Compare the browser's clipping
// and repeated mask origin with the original player's GDI operations.
export async function transitionDisplay(page){
 const data=JSON.parse(readFileSync('analysis/cad/transitions.json'))
 const box=[31,19,137,59]
 const probes=[]
 for(const enter of [true,false]){
  for(const code of [100,101,110,111,112,113,114,115,116,117,118,119,172,173]){
   const time=code<110?(enter?767:250):499
   const rects=data.rectangles.find(([c,b,t,d,e])=>c===code&&b[0]===31&&t===time&&d===1000&&e===enter)?.[5]
   const tile=data.masks.find(([c,s,seed,e])=>c===code&&seed===0&&s===(code===172?4:32)&&e===enter)?.[4]
   assert(rects||tile)
   probes.push({code,time,enter,box,rects,tile})
  }
 }
 await page.evaluate(async cases=>{
  const {SceneTransition}=await import('/src/transitions.js')
  const host=document.createElement('div')
  host.id='reference-stage'
  host.style.cssText='position:fixed;left:0;top:0;width:548px;height:413px;background:black;z-index:99999'
  document.body.append(host)
  const loads=[]
  cases.forEach(({code,time,enter,box},n)=>{
   const cell=document.createElement('div')
   cell.style.cssText='overflow:hidden;position:absolute;width:137px;height:59px;left:'+(n%4)*137+'px;top:'+Math.floor(n/4)*59+'px'
   const el=document.createElement('div')
   el.style.cssText='width:100%;height:100%;background:white'
   cell.append(el)
   host.append(cell)
   const transition=new SceneTransition({el,box},code,enter,creator.trainer.book.patterns,0)
   transition.paint(time,1000)
   const mask=el.style.maskImage
   if(mask){
    const img=new Image()
    img.src=mask.slice(4,-1).replaceAll('"','')
    loads.push(img.decode())
   }
  })
  await Promise.all(loads)
  await new Promise(done=>requestAnimationFrame(()=>requestAnimationFrame(done)))
 },probes)
 const png=await page.screenshot({clip:{x:0,y:0,width:548,height:413}})
 const errors=await page.evaluate(async ([cases,url])=>{
  document.getElementById('reference-stage').remove()
  const image=new Image()
  image.src='data:image/png;base64,'+url
  await image.decode()
  const canvas=document.createElement('canvas')
  const ctx=canvas.getContext('2d')
  canvas.width=548
  canvas.height=413
  ctx.drawImage(image,0,0)
  const pixels=ctx.getImageData(0,0,548,413).data
  const errors=[]
  cases.forEach(({code,enter,box:[l,a,w,h],rects,tile},n)=>{
   let wrong=0
   for(let dy=0;dy<h;dy++)for(let dx=0;dx<w;dx++){
    const x=l+dx,y=a+dy
    const expected=tile?!!(tile[y%8]&(128>>(x%8))):rects.some(([x0,y0,x1,y1])=>x>=x0&&y>=y0&&x<x1&&y<y1)
    const i=((Math.floor(n/4)*h+dy)*548+(n%4)*w+dx)*4
    if(pixels[i]!==255*Number(expected))wrong++
   }
   if(wrong)errors.push({code,enter,wrong})
  })
  return errors
 },[probes,png.toString('base64')])
 assert.deepEqual(errors,[])
 console.log(probes.length,'DemoShield effects verified in browser',548*413,'pixels')
}
