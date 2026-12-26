import assert from 'node:assert/strict'

// Compare the Build placement cache against a full matrix evaluation
// of the same scene. Both draws must start with the same WLD distance
// flags. Otherwise crossing a threshold could mask a rounding error.
export async function placementCheck(page,edits=false){
 const report=await page.evaluate(async edits=>{
  const {lib,make,expand,world}=await import('/src/data.js')
  const {ed,view}=creator
  const p=view.display.projector
  let frames=0,pixels=0,placed=0,chains=0
  const equal=(a,b,label)=>{
   if(a.length!==b.length)throw Error(label+' length at frame '+frames)
   for(let i=0;i<a.length;i++)if(a[i]!==b[i])
    throw Error(label+' at frame '+frames+', index '+i+': '+a[i]+' / '+b[i])
  }
  const flags=items=>{
   const out=[]
   for(const {userData}of items){
    const s=userData.detail
    if(s)out.push(...s.selected,...s.visited,...s.history[0])
   }
   return out
  }
  const order=(list,out=[])=>{
   for(const e of list){
    out.push(e.mesh?.id||0,e.record.node.id,...e.bounds,e.flags,e.mask,e.children.length)
    if(e.children.length)order(e.children,out)
   }
   return out
  }
  let work=0,skipped=0
  if(edits){
   const project=p.surface.project
   p.surface.project=function(...args){work++;return project.apply(this,args)}
  }
  function compare(){
   const items=[...view.items.values()]
   const inputs=items.map(({userData:d})=>{
    const s=d.detail
    if(d.placement)placed++
    chains+=d.placement?.centres?.length||0
    return [d.placement,s&&{...s,selected:s.selected.slice(),visited:s.visited.slice(),history:s.history.map(a=>a.slice())}]
   })
   work=0
   view.presentSetup()
   const first=work
   const {surface}=p
   const image=surface.pixels.slice(),depth=surface.depth.words.slice(),overlay=surface.overlay.words.slice()
   const choices=flags(items),list=order(p.list)
   for(const [i,{userData:d}] of items.entries()){
    d.placement=null
    d.detail=inputs[i][1]
   }
   work=0
   view.presentSetup()
   skipped+=work-first
   equal(choices,flags(items),'Detail')
   equal(list,order(p.list),'Object order')
   equal(image,surface.pixels,'Image')
   equal(depth,surface.depth.words,'Depth')
   equal(overlay,surface.overlay.words,'Overlay')
   for(const [i,{userData:d}]of items.entries())d.placement=inputs[i][0]
   // Restore a real cached frame before editing the next brick.
   if(edits)view.presentSetup()
   pixels+=image.length
   frames++
  }
  if(edits){
   const brick='bricks/00020203_l300300',key='world/world_000'
   for(const mixed of [false,true]){
    const parts=Array.from({length:2048},(_,i)=>({
     ...make(brick,[42+i%32*2,Math.floor(i/1024)*1.2,95+Math.floor(i/32)%32*2],mixed?i%4:0),
     color:Math.floor(i/32)%4
    }))
    ed.replaceWorld([...world(key),...parts],key)
    view.target(parts)
    view.orbit(.18,.09)
    view.presentSetup()
    compare()
    // Edits near the head, middle and tail change both projection
    // positions and the lengths of some visible polygon lists.
    for(const i of [0,811,1024,1174,2047]){
     const b=parts[i]
     ed.update([{...b,pos:[b.pos[0],b.pos[1]+4.8,b.pos[2]]}])
     compare()
     ed.restoreEdit(true)
     compare()
     ed.update([{...b,rot:(b.rot+1)%4,color:15}])
     compare()
     ed.restoreEdit(true)
     compare()
    }
    for(const range of [35,8,5,23]){
     view.restore({...view.snapshot(),focus:[75,1,120],range})
     compare()
     compare()
    }
    for(const bank of [1,2,3,0]){
     view.palette(bank)
     compare()
     compare()
    }
    ed.replaceWorld(ed.model.slice().reverse(),key)
    compare()
    compare()
   }
   return {frames,pixels,placed,chains,skipped}
  }
  const worlds=['start',...lib.categories.world,...lib.categories.myworlds]
  for(const key of worlds){
   ed.load(key)
   compare()
   view.orbit(-.21,.14)
   view.zoom(-.42)
   compare()
   view.home()
   compare()
  }
  const models=Object.keys(lib.catalog).filter(key=>!/^(start$|world\/|myworlds\/)/.test(key))
  for(let i=0;i<models.length;i+=12){
   for(let rot=0;rot<4;rot++){
    const items=models.slice(i,i+12).flatMap((key,k)=>
     expand(make(key,[48+k%4*16,k%3*.4,96+Math.floor(k/4)*16],rot)))
    ed.replaceWorld(items,'world/world_000')
    view.home()
    view.target(items)
    view.orbit(.32+rot*.23,.19)
    compare()
    view.zoom(-.68)
    compare()
   }
  }
  return {worlds:worlds.length,models:models.length,frames,pixels,placed,chains}
 },edits)
 if(edits){
  console.log('Stationary Build edits against fresh projections',report)
  assert.equal(report.frames,78)
  assert(report.skipped>10000)
  return
 }
 console.log('Build placement cache against live matrices',report)
 assert.equal(report.worlds,12)
 assert.equal(report.models,522)
 assert.equal(report.frames,388)
 assert(report.chains>0&&report.placed>0)
}
