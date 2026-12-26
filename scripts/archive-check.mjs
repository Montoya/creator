import assert from 'node:assert/strict'
import {readFile,writeFile,mkdir} from 'node:fs/promises'
import {unzipSync} from 'three/addons/libs/fflate.module.js'

export async function archiveCheck(page){
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 const menu=async name=>{await page.keyboard.press('?');await click(name)}
 const download=async name=>{
  const ready=page.waitForEvent('download')
  await click(name)
  const file=await ready
  const bytes=await readFile(await file.path())
  await file.delete()
  return [file.suggestedFilename(),bytes]
 }
 const open=async ([name,buffer])=>{
  const ready=page.waitForEvent('filechooser')
  await menu('Open file')
  await (await ready).setFiles({name,mimeType:'application/zip',buffer})
 }
 const decoded=async(bytes,width,height)=>{
  assert.equal(Buffer.from(bytes).readUInt32LE(2),bytes.length)
  const dims=await page.evaluate(async array=>{
   const im=new Image()
   const url=URL.createObjectURL(new Blob([array],{type:'image/bmp'}))
   try{
    im.src=url
    await im.decode()
    const c=document.createElement('canvas')
    const w=c.width=im.width,h=c.height=im.height
    const ctx=c.getContext('2d')
    ctx.drawImage(im,0,0)
    const pixels=new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer)
    return [w,h,new Set(pixels).size]
   }finally{URL.revokeObjectURL(url)}
  },new Uint8Array(bytes))
  assert.deepEqual(dims.slice(0,2),[width,height])
  assert(dims[2]>=5)
 }
 // Unlike a Toy Box save, exporting a browser copy must not resize
 // the console or let the 98 x 68 pass change another object's LOD.
 const display=()=>page.evaluate(async()=>{
  const {captureDetail}=await import('/src/detail.js')
  const {view}=creator
  view.draw()
  const detail=[...captureDetail(view.items.values())].map(([id,flags])=>[id,[...flags]])
  return [view.console,detail]
 })
 const opening=await display()
 await menu('Save to file')
 await download('World with preview (.zip)')
 assert.deepEqual(await display(),opening)
 const initial=await page.evaluate(async()=>{
  const {make,world}=await import('/src/data.js')
  const {ed,view}=creator
  const b=make('bricks/00020403_l300100',[74,0,121])
  b.color=1
  const top=make('bricks/00020203_l300300',[74,1.2,121])
  ed.commit([...world('world/world_000'),b,top],[b.id,top.id])
  view.target(ed.selected)
  view.orbit(.3,.14)
  return [view.viewport.width,view.viewport.height,view.multiplier]
 })
 const state=()=>page.evaluate(()=>[creator.view.snapshot(),creator.ed.model,creator.ed.selection,creator.view.highlight.visible])
 const covers=await page.evaluate(async()=>{
  const {make,world}=await import('/src/data.js')
  const {view,ed}=creator
  const b=make('bricks/00020203_l300300',[74,0,121])
  const t=make('bricks/00020403_l300100',[74,1.2,121])
  const items=[...world('world/world_000'),b,t]
  const covered=()=>!!view.items.get(b.id).userData.coverage
  view.sync(items)
  const before=covered()
  view.isolate(items,[t,b])
  const during=covered(),ordered=view.objects.children[0].userData.brick===b
  view.sync(items)
  const after=covered()
  ed.sync()
  return [before,during,after,ordered]
 })
 assert.deepEqual(covers,[true,false,true,true])
 const framing=await page.evaluate(()=>{
  const {view,ed}=creator
  const saved=view.snapshot()
  // Never silently recentre a model in the 98 x 68 view. A pan must
  // move the visible bricks even with identical zoom and selection.
  const photo=()=>creator.thumbnail(ed.members,true)
  const a=photo()
  const focus=[...saved.focus]
  focus[0]+=saved.range*.25
  view.restore({...saved,focus})
  const shifted=view.snapshot()
  const b=photo()
  const after=view.snapshot()
  view.restore(saved)
  return [a!==b,a===photo(),shifted,after,view.camera.userData.consoleWidth,view.camera.userData.consoleHeight]
 })
 assert.deepEqual(framing.slice(0,2),[true,true])
 assert.deepEqual(framing[2],framing[3])
 const restored=initial.slice(0,2).map(n=>(n-1)&~1)
 assert.deepEqual(framing.slice(4),restored)
 const postSave=await page.evaluate(async()=>{
  const {view,ed}=creator
  const {center}=await import('/src/data.js')
  view.draw()
  const rect=view.canvas.getBoundingClientRect()
  const {width,height}=view.viewport
  const at=x=>({clientX:rect.left+rect.width*(x+.5)/width,clientY:rect.top+rect.height/2})
  const edge=view.console.width
  const inside=[0,1,edge-1,edge].map(x=>ed.inWindow(at(x),rect))
  const top=ed.editable.at(-1)
  const {x:clientX,y:clientY}=view.project(center(top))
  const e={clientX,clientY}
  return [inside,view.pick(e).brick===top,view.hit(e).brick===top]
 })
 assert.deepEqual(postSave,[[false,true,true,false],true,true])
 const before=await state()
 const expected=await page.evaluate(async()=>{
  const {dims,unit}=await import('/src/data.js')
  return creator.ed.members.map(b=>dims(b).map(x=>Math.round(x*unit)))
 })
 assert.deepEqual(expected,[[160,96,160],[160,96,320]])
 const scene=await display()
 const saves=[]
 for(const [label,prefix]of [['Selection','m'],['World','w']]){
  await menu('Save to file')
  const zip=await download(label+' with preview (.zip)')
  const stem=zip[0].slice(0,-4)
  assert.equal(stem[0],prefix)
  assert.match(stem,/^[wm]\d{14}$/)
  const files=unzipSync(zip[1])
  assert.deepEqual(Object.keys(files).sort(),[stem+'.BMP',stem+'.LCA'])
  await decoded(files[stem+'.BMP'],98,68)
  if(process.argv.includes('--desktop-pairs')){
   await mkdir('analysis/windows/saves',{recursive:true})
   await writeFile('analysis/windows/saves/'+prefix+'.zip',zip[1])
  }
  assert.equal(Buffer.from(files[stem+'.LCA']).subarray(0,4).toString(),'LEGO')
  assert.deepEqual(await state(),before)
  assert.equal(await page.evaluate(()=>creator.ed.needsConfirmation),label==='Selection')
  assert.deepEqual(await display(),scene)
  saves.push(zip)
 }
 await page.keyboard.press('?')
 const [name,full]=await download('Save picture (.bmp)')
 assert.match(name,/^\d{14}\.BMP$/)
 await decoded(full,...restored.map(n=>n*initial[2]))
 assert.deepEqual(await state(),before)
 await open(saves[0])
 await page.waitForFunction(()=>creator.ed.held?.group?.length===2)
 const placement=await page.evaluate(async()=>{
  const {memberOrder,dims,unit}=await import('/src/data.js')
  return memberOrder(creator.ed.held.group).map(b=>dims(b).map(x=>Math.round(x*unit)))
 })
 assert.deepEqual(placement,expected)
 await page.keyboard.press('Escape')
 await menu('Clear world')
 await open(saves[1])
 await click('OK')
 await page.waitForFunction(()=>creator.ed.editable.length===2)
 // Unlink builds a new assembly by adopting the chosen parts at the
 // front. SaveWorld reverses the roots but preserves the children.
 const loaded=await page.evaluate(()=>creator.ed.editable.map(b=>[b.pos,b.savedAssembly?.children.length??0]))
 assert.deepEqual(loaded,[[[74,1.2,121],2],[[74,0,121],0]])
 assert.deepEqual(await page.evaluate(()=>[creator.ed.dirty,creator.ed.history.length]),[false,0])
 console.log('Saved and reopened both native file pairs, decoded their thumbnails and the full BMP',initial)
}
