import assert from 'node:assert/strict'

export async function contextCheck(page){
 const result=await page.evaluate(async()=>{
  const {view,ed}=creator
  const {canvas,renderer}=view
  const frame=()=>new Promise(resolve=>requestAnimationFrame(resolve))
  const event=name=>new Promise((resolve,reject)=>{
   const timer=setTimeout(()=>reject(new Error('No '+name)),4000)
   canvas.addEventListener(name,()=>{clearTimeout(timer);resolve()},{once:true})
  })
  async function cycle(check){
   const ext=renderer.getContext().getExtension('WEBGL_lose_context')
   const lost=event('webglcontextlost')
   ext.loseContext()
   await lost
   const ok=await check()
   const restored=event('webglcontextrestored')
   ext.restoreContext()
   await restored
   await frame()
   return !!ok&&!view.lost
  }
  const read=()=>{
   const gl=renderer.getContext()
   const pixels=new Uint8Array(canvas.width*canvas.height*4)
   gl.readPixels(0,0,canvas.width,canvas.height,gl.RGBA,gl.UNSIGNED_BYTE,pixels)
   return new Uint32Array(pixels.buffer)
  }
  const {make,world}=await import('/src/data.js')
  const brick=make('bricks/00020403_l300100',[71,3.2,122])
  const base=make('bricks/00020403_l300100',[71,0,122])
  ed.commit([...world('world/world_000'),base,brick],[brick.id])
  view.sync(ed.model,[brick.id],true)
  view.target([brick,base])
  view.orbit(.5,.4)
  await frame()
  const sample=read()
  const hasShadow=view.shadows.n>0
  const build=await cycle(async()=>{await frame();return view.lost})
  const after=read()
  const changed=after.reduce((n,p,i)=>n+Number(p!==sample[i]),0)
  ed.load('start')
  creator.switch()
  const {play}=creator
  await frame()
  await frame()
  play.input.down({id:'ArrowUp',markers:{14:1}})
  const active=await cycle(async()=>{
   const elapsed=play.elapsed
   for(let i=0;i<6;i++)await frame()
   return view.lost&&creator.audio.paused&&!play.input.held.size&&elapsed===play.elapsed
  })
  const time=play.elapsed
  for(let i=0;i<10&&play.elapsed===time;i++)await frame()
  const running=play.elapsed>time&&!creator.audio.paused
  const colors=new Set(read()).size
  creator.switch()
  return {build,hasShadow,changed,active,running,colors}
 })
 assert(result.colors>16)
 assert.deepEqual({...result,colors:0},{build:true,hasShadow:true,changed:0,active:true,running:true,colors:0})
 console.log('Build and Play WebGL restoration passed',result)
}
