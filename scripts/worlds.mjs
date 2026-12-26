// Reference frames for comparison with the supplied world thumbnails.
import {mkdir,writeFile} from 'node:fs/promises'
import assert from 'node:assert/strict'

export async function capture(page){
 const folder='analysis/frames'
 await mkdir(folder,{recursive:true})
 const keys=await page.evaluate(async()=>{
  const {lib}=await import('/src/data.js')
  return ['start',...lib.categories.world,...lib.categories.myworlds]
 })
 const report={}
 for(const key of keys){
  const {png,thumbnail,...stats}=await page.evaluate(async k=>{
   const {view,ed}=creator
   const {lib}=await import('/src/data.js')
   const before=performance.now()
   ed.load(k)
   view.draw()
   const setup=performance.now()-before
   const {render,memory}=view.renderer.info
   const png=view.canvas.toDataURL()
   return {png,setup,calls:render.calls,triangles:render.triangles,geometries:memory.geometries,
     objects:view.items.size,fov:view.camera.fov,thumb:lib.thumbs[k],thumbnail:view.thumbnail()}
  },key)
  const name=key.split('/').at(-1)
  assert(stats.calls>0&&stats.triangles>0)
  await writeFile(folder+'/'+name+'.png',Buffer.from(png.split(',')[1],'base64'))
  await writeFile(folder+'/'+name+'-thumb.png',Buffer.from(thumbnail.split(',')[1],'base64'))
  report[name]=stats
 }
 for(const kind of ['floor','solid','clear','road']){
  const {png,counts}=await page.evaluate(async kind=>{
   const {view,ed}=creator
   const {make,world}=await import('/src/data.js')
   const model=world('world/world_000')
   const brick=make('bricks/00020403_l300100',[74,0,119])
   if(kind==='road')model.push(make('start#20',[59,0,105]))
   else if(kind!=='floor')model.push({...brick,color:kind==='solid'?1:19})
   view.sync(model)
   view.restore({focus:[75,.65,121],azimuth:.62,pitch:.5,range:7.7})
   const counts={}
   for(const level of [10,25,26,50,75,76,100]){
    view.studs.limit=level
    view.draw()
    const {count,groundCount,mode,used}=view.studs
    counts[level]={count,groundCount,mode,used}
   }
   return {png:view.canvas.toDataURL(),counts}
  },kind)
  assert.deepEqual(Object.values(counts).map(a=>a.mode),[0,1,5,5,5,7,7])
  assert.equal(counts[25].count,0)
  assert.ok(counts[100].count>0&&counts[100].count<=748)
  assert(counts[100].used>=counts[100].count&&counts[100].used<750)
  if(kind==='floor')assert.equal(counts[100].groundCount,counts[100].count)
  if(kind==='solid')assert.equal(counts[100].count-counts[100].groundCount,8)
  if(kind==='clear')assert.equal(counts[100].count-counts[100].groundCount,11)
  if(kind==='road')assert.equal(counts[50].groundCount,0)
  report['close-'+kind]={counts}
  await writeFile(folder+'/close-'+kind+'.png',Buffer.from(png.split(',')[1],'base64'))
 }
 const stack=await page.evaluate(async()=>{
  const {view}=creator
  const {make,world}=await import('/src/data.js')
  const key='bricks/00020403_l300100'
  const lower={...make(key,[74,0,119]),color:1}
  const sample=(top,y=1.2)=>{
   const upper={...make(key,[74,y,119]),color:top}
   view.sync([...world('world/world_000'),lower,upper])
   view.restore({focus:[75,1.2,121],azimuth:.62,pitch:.5,range:8.75})
   view.studs.limit=100
   view.draw()
   const {count,groundCount,used}=view.studs
   return {pins:count-groundCount,groundCount,used,png:view.canvas.toDataURL()}
  }
  return {covered:sample(3),clear:sample(19),raised:sample(3,1.6)}
 })
 for(const [name,{pins,groundCount,used,png}]of Object.entries(stack)){
  report['stack-'+name]={pins,groundCount,used}
  await writeFile(folder+'/stack-'+name+'.png',Buffer.from(png.split(',')[1],'base64'))
 }
 assert.deepEqual(Object.values(stack).map(r=>r.pins),[8,19,16])
 assert.equal(stack.covered.groundCount,stack.clear.groundCount)
 console.log('Stacked brick profiles',stack.covered.pins,stack.clear.pins,stack.raised.pins)
 await writeFile(folder+'/worlds.json',JSON.stringify(report,null,2))
 console.table(Object.entries(report).filter(([,s])=>s.objects).map(([name,{objects,calls,triangles,setup}])=>({name,objects,calls,triangles,ms:Math.round(setup)})))
}
