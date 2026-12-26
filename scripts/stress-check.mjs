import assert from 'node:assert/strict'

export async function studRangeCheck(page){
 const metrics=await page.evaluate(async()=>{
  const {ed,view}=creator,{studs}=view
  const {make,world}=await import('/src/data.js')
  const key='world/world_005'
  const parts=Array.from({length:768},(_,i)=>
   make('bricks/00020203_l300300',[42+i%32*2,0,95+Math.floor(i/32)*2],i%4))
  ed.replaceWorld([...world(key),...parts],key)
  const surface=view.display.projector.surface
  let max=0,skipped=0,frames=0,pixels=0
  const visit=studs.visit
  let visits=0
  studs.visit=function(...args){visits++;return visit.apply(this,args)}
  function compare(pose){
   view.restore(pose)
   visits=0
   view.presentSetup()
   const cached=studs.extents
   const used=studs.used,n=visits
   max=Math.max(max,studs.count-studs.groundCount)
   const image=surface.pixels.slice()
   const depth=surface.overlay.words.slice()
   const pins=()=>JSON.stringify(studs.stock.slice(0,studs.used).map(s=>[s.parentId,s.node.shape,s.pos,s.size]))
   const before=pins()
   visits=0
   studs.extents=null
   view.presentSetup()
   studs.extents=cached
   skipped+=visits-n
   if(studs.used!==used||before!==pins())throw Error('Stud attachments differed at '+frames)
   for(let j=0;j<image.length;j++){
    if(image[j]!==surface.pixels[j]||depth[j]!==surface.overlay.words[j])
     throw Error('Replaying the full stud list changed pixel '+j+' at '+frames)
   }
   frames++
   pixels+=image.length
  }
  view.target(parts)
  const start=view.snapshot()
  const near={...start,focus:[75,.6,120],azimuth:0,pitch:.38,range:6}
  compare(start)
  compare(start)
  for(const range of [60,30,16,10,8,6,4]){
   for(const azimuth of [0,.7,2.7,-1.8])compare({...near,range,azimuth})
  }
  const move=parts[400],previous=studs.extents
  const target={...move,pos:[128,1.2,120]}
  ed.update([target])
  if(!studs.extents||studs.extents===previous)throw Error('Move retained old stud bounds')
  const moved={...near,focus:[129,1.8,121]}
  for(const undo of [null,true,false]){
   if(undo!==null)ed.restoreEdit(undo)
   compare(start)
   compare(moved)
   compare(near)
  }
  ed.load('start')
  if(studs.extents)throw Error('Bounds held after world change')
  return {frames,pixels,max,skipped}
 })
 assert(metrics.max>0&&metrics.skipped>0)
 console.log('Stud groups against individual checks through orbit, move, Undo and Redo',metrics)
}

export async function stressCheck(page){
 const results=[]
 for(const n of [512,2048,8000]){
  const result=await page.evaluate(async n=>{
   const {ed,view}=creator
   const {make,world}=await import('/src/data.js')
   const {selectionGraph}=await import('/src/body-selection.js')
   const {buildingOrder}=await import('/src/structure.js')
   const {move}=await import('/src/connections.js')
   const piece='bricks/00020203_l300300'
   const parts=Array.from({length:n},(_,i)=>{
    const b=make(piece,[42+i%32*2,Math.floor(i/1024)*1.2,95+Math.floor(i/32)%32*2])
    b.color=Math.floor(i/32)%4
    return b
   })
   const {renderer}=view,gl=renderer.getContext(),p=new Uint8Array(4)
   const finish=()=>gl.readPixels(0,0,1,1,gl.RGBA,gl.UNSIGNED_BYTE,p)
   const batch=parts.slice(-64),rest=parts.slice(0,-64)
   const median=arr=>arr.sort((a,b)=>a-b)[arr.length>>1]
   const stamp=()=>performance.now()
   const start=stamp()
   const net=selectionGraph(parts)
   const links=stamp()
   const order=buildingOrder(parts,net)
   const steps=stamp()
   const timings=[]
   for(let i=0;i<30;i++){
    const t=stamp()
    move(batch,rest,[80,40,0])
    timings.push(stamp()-t)
   }
   ed.replaceWorld([...world('world/world_000'),...parts],'world/world_000')
   view.target(parts)
   view.orbit(.18,.09)
   // Exercise both the original scan converter and WebGL batching on
   // the same build. A readback waits for the GPU to finish the frame.
   const display=view.display
   let original=null
   if(view.display){
    const frames=[]
    const initial=view.snapshot()
    const {projector}=view.display
    for(let i=0;i<6;i++){
     view.orbit(.004,0)
     const t=stamp()
     view.draw()
     finish()
     if(i)frames.push(stamp()-t)
    }
    original={objects:projector.list.length,total:projector.used,ms:Math.round(median(frames)*10)/10}
    view.display=null
    view.restore(initial)
   }
   const frames=[],times=[]
   for(let i=0;i<14;i++){
    view.orbit(.004,0)
    const t=stamp()
    view.draw()
    const draw=stamp()
    finish()
    if(i>=3){frames.push(stamp()-t);times.push(draw-t)}
   }
   const {calls,triangles}=renderer.info.render
   const sample=()=>{
    const {width,height}=view.canvas
    const data=new Uint8Array(width*height*4)
    gl.readPixels(0,0,width,height,gl.RGBA,gl.UNSIGNED_BYTE,data)
    return new Uint32Array(data.buffer)
   }
   const pixels=sample()
   const palette=new Set(pixels)
   const geos=renderer.info.memory.geometries
   // Each active detail level has its own batch. Short runs still use
   // individual meshes, so compare each submitted matrix exactly once.
   const matrices=new Map()
   const count=(values,delta)=>{
    const key=Array.from(values,Math.fround).join(',')
    matrices.set(key,(matrices.get(key)??0)+delta)
   }
   for(const {object:mesh} of renderer.renderLists.get(view.scene,0).opaque){
    if(mesh.parent===view.batches.group){
     const buffer=mesh.instanceMatrix.array
     for(let i=0;i<mesh.count;i++)count(buffer.subarray(i*16,i*16+16),1)
    }else if(mesh.userData.brick?.key===piece)count(mesh.modelViewMatrix.elements,1)
   }
   view.batches.enabled=false
   view.draw()
   const baseline=sample()
   view.batches.enabled=true
   view.display=display
   for(const {object:mesh}of renderer.renderLists.get(view.scene,0).opaque){
    if(mesh.userData.brick?.key===piece)count(mesh.modelViewMatrix.elements,-1)
   }
   const mis=Array.from(matrices.values()).reduce((a,b)=>a+Math.abs(b),0)
   const different=pixels.reduce((n,v,i)=>n+(v!==baseline[i]),0)
   const changes={}
   const color=v=>((v&255)<<16|(v>>8&255)<<8|(v>>16&255)).toString(16).padStart(6,'0')
   for(let i=0;i<pixels.length;i++)if(pixels[i]!==baseline[i]){
    const key=color(baseline[i])+'>'+color(pixels[i])
    changes[key]=(changes[key]||0)+1
   }
   const ms=n=>Math.round(n*100)/100
   return {n,original,graph:ms(links-start),order:ms(steps-links),move:ms(median(timings)),steps:order.length,
     draw:ms(median(times)),complete:ms(median(frames)),calls,triangles,geos,different,
     colors:palette.size,error:gl.getError(),changes,mis}
  },n)
  console.log(result)
  assert.equal(result.error,0)
  assert.equal(result.n,result.steps)
  assert.equal(result.mis,0)
  assert.equal(result.different,0)
  if(result.original)assert(result.original.objects>=result.n)
  assert(result.calls<12)
  assert(result.colors>6&&result.triangles>8*n)
  results.push(result)
 }
 const more=await page.evaluate(async()=>{
  const {ed,view}=creator
  const {world,make,lib}=await import('/src/data.js')
  const gl=view.renderer.getContext(),{width,height}=view.canvas
  const sample=on=>{
   view.batches.enabled=on
   view.draw()
   const data=new Uint8Array(width*height*4)
   gl.readPixels(0,0,width,height,gl.RGBA,gl.UNSIGNED_BYTE,data)
   return new Uint32Array(data.buffer)
  }
  const display=view.display
  view.display=null
  const comparisons={}
  function check(name){
   const batched=sample(true)
   const visible=view.renderer.info.render.calls
   const baseline=sample(false)
   const count=batched.reduce((n,v,i)=>n+(v!==baseline[i]),0)
   comparisons[name]={changed:count,calls:visible,single:view.renderer.info.render.calls}
  }
  for(const key of ['start',...lib.categories.world,...lib.categories.myworlds]){
   ed.load(key)
   check(key)
  }
  const k='bricks/00020203_l300300'
  for(const [name,c,n]of [['opaque',0,15],['clear',15,6],['mixed',0,21]]){
   const bricks=Array.from({length:96},(_,i)=>({
    ...make(k,[62+i%12*2,0,112+Math.floor(i/12)*2]),color:c+i%n
   }))
   ed.replaceWorld([...world('world/world_000'),...bricks],'world/world_000')
   view.studs.limit=100
   for(const range of [12,25,40]){
    view.restore({focus:[74,1.2,120],azimuth:.27,pitch:.62,range})
    check(name+range)
   }
   ed.select(bricks[41])
   ed.sync()
   view.palette(1.35)
   check(name+'-highlight')
   view.palette(0)
  }
  view.batches.enabled=true
  view.display=display
  return comparisons
 })
 console.table(more)
 for(const [name,row]of Object.entries(more))assert.equal(row.changed,0,name)
 return results
}
