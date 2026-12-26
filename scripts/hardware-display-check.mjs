// Pixel checks after the WebGL driver consumes the transformed/lit stream.
// No Windows screenshots are assumed. Exercise render states independently
// from the execute-buffer comparisons in hardware-check.mjs.
import assert from 'node:assert/strict'
export async function hardwareDisplay(page,folder){
 const results=await page.evaluate(async()=>{
  const {lib,make,world}=await import('/src/data.js')
  const {view:v,ed}=creator
  const {camera,canvas,renderer}=v
  const gl=renderer.getContext()
  const {width:w,height:h}=v.viewport
  const read=()=>{
   const frame=new Uint8Array(4*w*h)
   gl.readPixels(0,0,w,h,gl.RGBA,gl.UNSIGNED_BYTE,frame)
   return frame
  }
  const rgb=(frame,x,y)=>{
   const start=((h-y-1)*w+x)*4
   return Array.from(frame.slice(start,start+3))
  }
  const errors=[]
  const match=(a,b,name,tolerance=0)=>{
   if(!a.every((n,k)=>Math.abs(n-b[k])<=tolerance))errors.push({name,a,b})
  }
  ed.load('start')
  v.home()
  const checks=[]
  for(const hardware of [false,true,false,true]){
   v.resize(v.viewport,1,hardware)
   v.draw()
   const frame=read()
   const seen=new Set(new Uint32Array(frame.buffer))
   const proj=v.display.projector
   const positions=[]
   for(let i=0;i<proj.surface.count;i++){
    const cmd=proj.surface.commands[i]
    for(let j=0;j<cmd.count;j++)positions.push(...cmd.ring[j].slice(0,3))
   }
   checks.push({seen:seen.size,frame,positions})
  }
  for(let i=1;i<4;i++){
   const {positions}=checks[i]
   if(positions.length!==checks[0].positions.length||positions.some((v,j)=>v!==checks[0].positions[j]))errors.push('camera changed')
   if(i>1&&checks[i].frame.some((v,j)=>v!==checks[i-2].frame[j]))errors.push('render mode did not restore')
  }
  const {device,projector}=v.display
  const {surface}=projector
  const {stream}=device
  const passes=[]
  const draw=()=>{device.draw(camera,surface);return read()}
  const box=(x,y,z,colour,depth,sprite=0,coord=[0,0])=>{
   const ring=[[x,y],[x+24,y],[x+24,y+24],[x,y+24]].map(p=>[...p,z,...coord])
   stream.primitive(ring,4,colour,false,sprite,depth)
  }
  stream.reset()
  for(let k=0;k<5;k++){
   const x=10+32*k
   box(x,10,500,255,true)
   if(k===0)box(x,10,1000,0xff00,true)
   if(k===1)box(x,10,1000,0xff00,false)
   if(k===2)box(x,10,250,0xff0000,true)
   if(k===3)box(x,10,250,0x8000ff00,true)
   if(k===4)box(x,10,500,0xff0000,true)
  }
  // Alternate lines with surfaces, then paint a polygon between the
  // line and its background. A line should test depth but never write it.
  for(let i=0;i<3;i++){
   const x=10+32*i
   box(x,42,500,255,true)
   const z=i===0?700:250
   stream.primitive([[x,54,z],[x+24,54,z]],2,0xff00,false,0,true)
   if(i===2)box(x,42,370,0xff0000,true)
  }
  const decal=[]
  const indices=surface.atlas
  for(const [id,[x,y,width,height]] of Object.entries(lib.sprites)){
   if(decal.length===144)break
   const a=width>>1,b=height>>1
   const index=indices[(y+b)*2048+x+a]
   const left=10+32*(decal.length%14),top=74+32*Math.floor(decal.length/14)
   if(top+24>h)break
   box(left,top,700,0x010203,true)
   box(left,top,300,0xffffff,true,+id,[(a+.5)/width+1,(b+.5)/height-1])
   const colour=lib.palettes[0][index]
   decal.push([left+12,top+12,index?[colour>>16,colour>>8&255,colour&255]:[3,2,1],id])
  }
  const out=draw()
  const red=[255,0,0],green=[0,255,0],blue=[0,0,255]
  for(const [i,expected]of [red,green,blue,[128,127,0],blue].entries())match(rgb(out,22+32*i,22),expected,'depth '+i,i===3?1:0)
  for(const [i,expected]of [red,green,blue].entries())match(rgb(out,22+32*i,54),expected,'line '+i)
  for(const [x,y,expected,id]of decal)match(rgb(out,x,y),expected,'texture '+id)
  // Force buffer growth, then draw normally with the same GL context.
  const initial=stream.capacity
  while(stream.capacity===initial)box(11,80,500,0xffffff,false)
  match(rgb(draw(),23,92),[255,255,255],'resized buffer')
  v.draw()
  const after=read()
  if(after.some((v,j)=>v!==checks[3].frame[j]))errors.push('resized frame')
  for(const key of ['start',...lib.categories.world,...lib.categories.myworlds]){
   ed.load(key)
   v.draw()
   const build=new Set(new Uint32Array(read().buffer)).size
   const used=stream.used
   creator.switch()
   const {play}=creator
   for(let i=0;i<3;i++){
    cancelAnimationFrame(play.frame)
    play.tick(play.last+play.frameMs)
   }
   const playing=new Set(new Uint32Array(read().buffer)).size
   creator.switch()
   passes.push({key,build,playing,used,error:gl.getError()})
  }
  const base=make('bricks/00020403_l300100',[71,0,122])
  const brick=make('bricks/00020403_l300100',[71,3.2,122])
  ed.commit([...world('world/world_000'),base,brick],[brick.id])
  v.sync(ed.model,[brick.id],true)
  v.target([brick,base])
  v.orbit(.5,.4)
  v.draw()
  return {width:canvas.width,height:canvas.height,details:checks.map(c=>c.seen),errors,passes,tiles:decal.length}
 })
 await page.screenshot({path:folder+'/hardware-shadow.png'})
 assert.deepEqual(results.errors,[])
 assert(results.details.every(n=>n>64))
 assert(results.passes.every(p=>p.error===0&&p.used>0&&p.build>1&&p.playing>1),JSON.stringify(results.passes))
 console.log(results.width+' × '+results.height+', '+results.tiles+' tiles, depth, blending, lines, display switching, buffer growth and '+results.passes.length+' worlds in Build and Play passed')
}
