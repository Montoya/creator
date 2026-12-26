import assert from 'node:assert/strict'

export async function storageCheck(page){
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 const reload=async()=>{
  await page.reload()
  await page.waitForFunction(()=>!!window.creator)
 }
 await page.evaluate(()=>{
  const {ed}=creator
  const card={id:'saved-1',name:'Model 1',model:ed.editable.slice(0,2),current:'start',image:creator.thumbnail(ed.editable.slice(0,2),true)}
  localStorage.setItem('creator-shelf-1',JSON.stringify({models:[card],world:[]}))
 })
 await reload()
 assert.equal(await page.evaluate(()=>localStorage.getItem('creator-shelf-1')),null)
 // The launcher can open the same game twice. Moving the camera in
 // the older tab and closing it must leave newer edits intact.
 async function keepNewer(){
  await page.evaluate(()=>creator.ed.store())
  const popup=page.waitForEvent('popup')
  await page.evaluate(()=>{window.open(location.href,'_blank')})
  const idle=await popup
  try{
   await idle.waitForFunction(()=>!!window.creator)
   const latest=await page.evaluate(async()=>{
    const {ed}=creator
    const [item]=ed.editable
    ed.replaceWorld(ed.model.filter(b=>b!==item),'latest-'+(creator.saves.large?'big':'small'))
    await ed.store()
    return [ed.current,ed.model.length]
   })
   await idle.evaluate(async()=>{
    creator.ed.view.azimuth+=2
    await creator.ed.store({passive:true})
   })
   await idle.goto('about:blank')
   const stored=await page.evaluate(async()=>{
    const {Saves}=await import('/src/storage.js')
    const db=await Saves.load()
    db.db?.close()
    return [db.scene.current,db.scene.model.length]
   })
   assert.deepEqual(stored,latest)
  }finally{await idle.close()}
 }
 await keepNewer()
 await click('My Toy Box')
 await click('Saved models')
 await click('Model 1')
 await page.waitForFunction(()=>creator.ed.held?.group?.length===2)
 await page.keyboard.press('Escape')
 const waitForRead=async()=>{
  await page.evaluate(()=>{
   const saves=creator.saves
   const original=saves.lookup
   const gate=new Promise(resolve=>saves.resume=resolve)
   saves.lookup=async function(card){
    saves.lookup=original
    const model=await original.call(this,card)
    await gate
    return model
   }
  })
  await click('Model 1')
  await page.waitForFunction(()=>!!creator.ed.held?.lookup)
 }
 await waitForRead()
 await page.mouse.move(523,329)
 await page.evaluate(()=>creator.saves.resume())
 await page.waitForFunction(()=>creator.ed.held?.next?.length===2)
 await page.keyboard.press('Escape')
 const n=await page.evaluate(()=>creator.ed.model.length)
 await waitForRead()
 await page.mouse.click(523,329)
 await page.mouse.move(540,300)
 await page.evaluate(()=>creator.saves.resume())
 await page.waitForFunction(n=>creator.ed.model.length===n+2,n)
 await waitForRead()
 await page.mouse.click(523,329)
 await page.keyboard.press('Escape')
 await page.evaluate(()=>creator.saves.resume())
 await page.waitForTimeout(100)
 assert.deepEqual(await page.evaluate(()=>[creator.ed.model.length,creator.ed.held]),[n+2,null])
 console.log('Delayed Toy Box reads preserved preview, click and cancellation')
 await click('Saved worlds')
 // Leave one write pending. The Windows form blocks its editing
 // buttons until it receives event 1. Reject the write to check the
 // browser also unlocks them on a storage failure.
 const state=()=>page.evaluate(()=>{
  const disabled=title=>document.querySelector('button[title="'+title+'"]').disabled
  const {ed,panel}=creator
  return [document.querySelector('#panel').inert,panel.saved.world.length,ed.cleanFlag,
   ...['Build / Play','Choose','Turn','Copy','Undo','Redo','Trash','Building instructions',
    'Exit','LEGO website'].map(disabled)]
 })
 const before=await state()
 await page.evaluate(()=>{
  const {saves}=creator
  const change=saves.change
  saves.change=()=>new Promise((_,reject)=>{
   saves.fail=()=>{
    saves.change=change
    reject(new DOMException('Full','QuotaExceededError'))
   }
  })
 })
 await click('Save')
 await page.waitForFunction(()=>creator.panel.writing)
 assert.deepEqual(await state(),[true,...before.slice(1,3),...Array(8).fill(true),false,false])
 // SaveWorld may still be assigning file ordinals for the card.
 await page.waitForFunction(()=>typeof creator.saves.fail==='function')
 await page.evaluate(()=>creator.saves.fail())
 await page.waitForFunction(()=>!creator.panel.writing)
 assert.deepEqual(await state(),before)
 assert.match(await page.locator('output').textContent(),/Cannot save here/)
 console.log('Pending and failed card writes preserved the game and restored all editing controls')
 // Use full node definitions like those carried by imported custom parts.
 const size=await page.evaluate(async()=>{
  const {world,spec,clone}=await import('/src/data.js')
  const {ed,panel}=creator
  const model=world('world/world_003').map(b=>clone({...b,key:'import/'+crypto.randomUUID(),definition:spec(b.key).root}))
  ed.replaceWorld(model,'modified')
  for(let i=0;i<6;i++){
   ed.current='test-'+i
   await panel.save()
  }
  return JSON.stringify(model).length*panel.saved.world.length
 })
 assert.ok(size>5*1024*1024)
 await reload()
 assert.deepEqual(await page.evaluate(()=>[creator.panel.saved.world.length,creator.panel.saved.world.some(c=>!!c.model),creator.ed.model.length,creator.ed.current]),[6,false,131,'test-5'])
 await click('My Toy Box')
 await click('Saved worlds')
 await click('World 2')
 await page.waitForFunction(()=>creator.ed.held?.saved?.current==='test-1')
 await page.mouse.move(530,188)
 assert.deepEqual(await page.evaluate(()=>[creator.ed.current,creator.ed.model.length,creator.ed.dirty]),['test-1',131,false])
 await click('Trash saved item')
 assert.equal(await page.locator('#confirmation').isVisible(),false)
 await click('World 2')
 await click('Trash saved item')
 await click('OK')
 await page.waitForFunction(()=>creator.panel.saved.world.length===5)
 await click('Save')
 await page.waitForFunction(()=>creator.panel.saved.world.length===6)
 await reload()
 assert.deepEqual(await page.evaluate(()=>creator.panel.saved.world.map(c=>c.name)),[1,3,4,5,6,7].map(n=>'World '+n))
 console.log('Migrated legacy model, stored',size,'bytes, loaded and deleted saved worlds')
 // Fill localStorage in this disposable profile and check that the latest
 // edit still wins, including successive writes before the first commit.
 await page.evaluate(async()=>{
  const {ed}=creator
  try{for(let i=0;i<1000;i++)localStorage.setItem('pad'+i,'a'.repeat(100000))}catch{}
  localStorage.removeItem('creator-scene-2')
  try{for(let i=0;i<100;i++)localStorage.setItem('padB'+i,'b'.repeat(100000))}catch{}
  ed.current='before'
  const first=ed.store()
  ed.current='after'
  await Promise.all([first,ed.store()])
 })
 assert.equal(await page.evaluate(()=>creator.saves.large),true)
 await reload()
 assert.equal(await page.evaluate(()=>creator.ed.current),'after')
 assert.equal(await page.evaluate(()=>creator.ed.model.length),131)
 await keepNewer()
 console.log('Oversized autosave, write order and closing older tabs verified')
}
