import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'
import {palettePixels} from '../src/geometry.js'

const [banks,paints]=JSON.parse(readFileSync('analysis/cad/palette-colours.json'))
const bytes=c=>[c>>16&255,c>>8&255,c&255]
const rgb=([r,g,b])=>(r<<16)+(g<<8)+b
function blend(packed,bg){
 const alpha=packed>>>24
 if(alpha===255)return bg
 return rgb(bytes(bg).map((v,j)=>{
  const input=packed>>>(j*8)&255
  return Math.trunc(input*Math.fround(1-alpha*Math.fround(1/255)))+(v*alpha>>8)
 }))
}

export function paletteCheck(){
 const pixels=palettePixels(false)
 for(const [k,row]of banks.entries())for(const [i,value]of row.entries()){
  const p=(k*4*256+i)*4
  const [r,g,b,a]=pixels.slice(p,p+4)
  assert.equal((r+(g<<8)+(b<<16)+((255-a)<<24))>>>0,value)
 }
 for(const [k,i,bg,actual]of paints)assert.equal(blend(banks[k][i],bg),actual)
 console.log('Matched all 1024 GRMIX colours and',paints.length,'software blends.')
}

export async function glassCheck(page){
 // Use the real materials on two full-width strips, including depth and
 // Three's transparent list. Each column samples one palette entry.
 const results=await page.evaluate(async samples=>{
  const {renderPalette}=await import('/scripts/render-palette.mjs')
  return renderPalette(samples)
 },banks)
 for(const [i,result] of results.entries()){
  console.log(i+1,'layers over all 256 grey levels',result)
  assert.equal(result.max,0)
 }
}
