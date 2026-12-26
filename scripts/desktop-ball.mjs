// Mouse capture and release on frmViz.Console and imgPitch. The
// emulator's clock is independent of wall time, so record input in
// original viewer frames and run the ordinary profile and camera VM.
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'
import {comparePose} from './desktop-pose.mjs'

export async function captureBall(page){
 const width=page.viewportSize().width
 const large=width===1024
 const browser=page.context().browser().browserType().name()
 const base='analysis/frames/'+(browser==='chromium'?'':browser+'/')+'ball-'+width+'/'
 await mkdir(base,{recursive:true})
 await page.evaluate(async()=>{
  const {ProportionalCamera}=await import('/src/proportional.js')
  const step=ProportionalCamera.prototype.advance
  ProportionalCamera.prototype.advance=function(input,speed){
   window.ballSample={input,speed,advance:(n,paint=true)=>{
    for(let i=0;i<n;i+=5)step.call(this,input,speed,.04*Math.min(n-i,5))
    if(paint)creator.view.draw()
    return [input,speed,this.pos,this.angle]
   }}
  }
 })
 const shot=async name=>{
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(225)
  await page.screenshot({path:base+name+'.png'})
 }
 const ball=large?[679,576]:[530,450]
 const tilt=large?[755,574]:[589,448]
 const home=large?[942,541]:[735,423]
 const turns=large?[16,45,82,119,157,194,232,269,307,344,378,402,425,452,485]:
  [19,55,92,130,168,205,243,280,317,354,389,417,447,484,518]
 const controls=[
  ['floor',ball,'right',0,62,210],
  ['down',tilt,'left',0,61,210],
  ['up',tilt,'left',0,-61,210],
  ['forward',ball,'left',0,-65,210],
  ['side',ball,'right',-65,0,210],
  ['turn',ball,'left',9,0,turns.at(-1)]
 ]
 await shot('start')
 for(const [name,handle,button,dx,dy,ticks] of controls){
  const [x,y]=handle
  await page.evaluate(()=>{window.ballSample=null})
  await page.mouse.move(x,y,{steps:4})
  await page.mouse.down({button})
  await page.waitForFunction(()=>window.ballSample!==null,null,{timeout:3000})
  await shot(name+'-grab')
  await page.mouse.move(x+dx,y+dy)
  if(name==='turn'&&process.argv.includes('--measure-ball'))return measureTurn(page,large)
  let steps=0
  if(name==='turn'){
   for(const [i,t] of turns.slice(0,-1).entries()){
    await page.evaluate(n=>window.ballSample.advance(n),t-steps)
    await shot('yaw-'+(i+1))
    steps=t
   }
  }
  const state=await page.evaluate(n=>window.ballSample.advance(n),ticks-steps)
  console.log(name,JSON.stringify(state))
  assert.equal(state[0].right,button==='right')
  assert.equal(state[0].large,large)
  if(name!=='turn')await shot(name+'-held')
  await page.mouse.up({button})
  await page.mouse.move(1,1,{steps:4})
  await shot(name+'-free')
  // 936:01729 ends Home on the last sample *before* 1000 ms. The
  // small guest stayed on the floor and the large guest matched
  // 986–999 ms after flying forward. Change only the replay
  // clock here. The game still computes position and angles itself.
  const phase=!large&&name==='floor'?1000:large&&name==='forward'?-10:0
  if(phase){
   await page.evaluate(phase=>{
    const v=creator.view
    v.navigate=function(...args){
     delete this.navigate
     const n=this.navigate(...args)
     const step=n.step.bind(n)
     n.step=t=>step(t+phase)
     return n
    }
   },phase)
  }
  await page.mouse.click(...home,{delay:85})
  await page.mouse.move(1,1)
  await page.waitForFunction(()=>!creator.view.navigator)
  await shot(name+'-home')
  if(process.argv.includes('--inspect-ball')){
   const i=Math.floor((160+54*controls.findIndex(c=>c[0]===name))/1.5)
   await comparePose(page,(large?'ballwide':'ballsmall')+'/'+i)
  }
 }
}

// Find the viewer ticks in a timed Windows recording. A turn can
// continue indefinitely. A 1.5 second interval in the guest doesn't
// always contain the same number of script updates.
async function measureTurn(page,large){
 const folder=large?'ballwide':'ballsmall'
 const frames=Array.from({length:15},(_,i)=>i+260)
 const shots=await Promise.all(frames.map(async i=>{
  const file='analysis/windows/frames/'+folder+'/'+i+'.png'
  return 'data:image/png;base64,'+(await readFile(file)).toString('base64')
 }))
 const result=await page.evaluate(async shots=>{
  const {cameraWords}=await import('/src/numeric.js')
  const {rgb565}=await import('/src/display.js')
  const mask=rgb565?0xf8fcf8:0xffffff
  const v=creator.view,p=v.display.projector
  const {x,y,width:w,height:h}=v.viewport
  const refs=await Promise.all(shots.map(async src=>{
   const im=new Image()
   im.src=src
   await im.decode()
   const canvas=document.createElement('canvas')
   canvas.width=w;canvas.height=h
   const ctx=canvas.getContext('2d')
   ctx.drawImage(im,-x,-y)
   return new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer)
  }))
  const best=refs.map(()=>[1e6,0])
  const sky=v.floor.material.uniforms.sky.value.image.data
  for(let tick=1;tick<=610;tick++){
   window.ballSample.advance(1,false)
   const {pixels}=p.scene(v,v.camera,0,cameraWords(v.camera),sky)
   for(const [i,ref]of refs.entries()){
    let n=0
    for(let j=0;j<ref.length;j+=137)if((ref[j]^pixels[j])&mask)n++
    if(n<best[i][0])best[i]=[n,tick]
   }
  }
  return best
 },shots)
 console.log(folder,JSON.stringify(result))
}
