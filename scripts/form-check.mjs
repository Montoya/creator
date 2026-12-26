import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'

// Verify the composited screen, including the effects of overlapping
// elements and DOM painting order. Use native form locations, separately
// from the web layout code. The browser decodes both PNGs in the same
// colour space so the comparison also works on wide-gamut displays.
export async function checkArtwork(page,owner,images){
 const width=page.viewportSize().width
 const layout=JSON.parse(readFileSync('analysis/display-layouts.json'))[width][owner]
 const left=owner==='frmViz'?(width===800?273:350):0
 const top=owner==='frmWiz'||owner==='frmViz'?0:owner==='frmButsEd'?(width===800?499:639):(width===800?140:180)
 const cases=Object.entries(images).map(([key,name])=>{
  const [x,y,w,h]=layout[key]
  // VB clips TopicSelector pictures to the form's client rectangle.
  // E.g. the 54 px palette image in an 800-wide layout loses column 54.
  const clip=key.startsWith('TopicSelector(')?[w,h]:null
  return {x:left+x,y:top+y,clip,file:'./art/'+name.replace('#',String(width))+'.png'}
 })
 await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
 const png=await page.screenshot()
 const report=await page.evaluate(async ([cases,screen])=>{
  const decode=async src=>{
   const img=new Image()
   img.src=src
   await img.decode()
   return img
  }
  const shot=await decode('data:image/png;base64,'+screen)
  const canvas=document.createElement('canvas')
  const ctx=canvas.getContext('2d',{willReadFrequently:true})
  const result=[]
  const depth=Number(new URLSearchParams(location.search).get('depth'))
  for(const {x,y,file,clip} of cases){
   const expected=await decode(file)
   const w=canvas.width=Math.min(expected.width,clip?.[0]??Infinity)
   const h=canvas.height=Math.min(expected.height,clip?.[1]??Infinity)
   ctx.drawImage(expected,0,0)
   const ref=ctx.getImageData(0,0,w,h).data
   ctx.drawImage(shot,-x,-y)
   const actual=ctx.getImageData(0,0,w,h).data
   let wrong=0
   for(let i=0;i<ref.length;i+=4){
    // VB5 picture boxes first truncate RGB to five bits. On a
    // 565 desktop the top green bit also fills the extra low bit.
    if(depth===15){
     for(let k=i;k<i+3;k++)ref[k]=(ref[k]&248)|(ref[k]>>5)
    }else if(depth===16){
     const green=ref[i+1]>>3
     ref[i]=Math.floor((ref[i]>>3)*255/31)
     ref[i+1]=Math.floor((2*green+(green>>4))*255/63)
     ref[i+2]=Math.floor((ref[i+2]>>3)*255/31)
    }
    if(ref[i+3]===255&&(actual[i]!==ref[i]||actual[i+1]!==ref[i+1]||actual[i+2]!==ref[i+2]))wrong++
   }
   if(wrong)result.push({file,x,y,wrong,total:w*h})
  }
  return result
 },[cases,png.toString('base64')])
 assert.deepEqual(report,[],owner+' bitmap mismatch')
}
