// Keep the menu bitmaps in flight when the player changes shelves.
// On an unprimed page a second click can arrive before image decoding.
import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'
import {join} from 'node:path'
import {quietPage} from './quiet-page.mjs'
import {gameRoot,localCreator} from './serve-check.mjs'

export async function buttonImages(browser){
 const server=await localCreator()
 const buttons={'LEGO Toy Box':'LEGOBOX','My Toy Box':'MYBOX','Wizard Trainer':'TUTORMAN','Settings':'TOOLMAN'}
 try{
  for(const width of [800,1024]){
   const page=await quietPage(browser,{viewport:{width,height:width*3/4}})
   const errors=[]
   page.on('pageerror',e=>errors.push(e.message))
   let release
   const blocked=new Promise(done=>{release=done})
   try{
    const pending=new Set()
    const requests=new RegExp('/art/BUT_'+width+'_('+Object.values(buttons).join('|')+')\\.png(?:\\?.*)?$')
    await page.route(requests,async route=>{
     pending.add(new URL(route.request().url()).pathname)
     await blocked
     await route.continue()
    })
    await page.goto(server.resolvedUrls.local[0]+'?skip',{waitUntil:'domcontentloaded'})
    const button=name=>page.getByRole('button',{name,exact:true})
    await button('Wizard help').click()
    await page.keyboard.press('Escape')
    const sizes={}
    for(const [title,stem]of Object.entries(buttons)){
     const png=await readFile(join(gameRoot,'dist','art','BUT_'+width+'_'+stem+'.png'))
     sizes[title]=[png.readUInt32BE(16),png.readUInt32BE(20)]
    }
    const measure=()=>page.evaluate(titles=>Object.fromEntries(titles.map(title=>{
     const b=document.querySelector('button[title="'+title+'"]')
     const r=b.getBoundingClientRect()
     return [title,[r.x,r.y,r.width,r.height,b.querySelector('img').naturalWidth]]
    })),Object.keys(buttons))
    const before=await measure()
    for(const [name,[w,h]]of Object.entries(sizes)){
     assert.deepEqual(before[name].slice(2),[w,h,0],name+' before decode at '+width)
    }
    for(const name of ['LEGO Toy Box','My Toy Box','LEGO Toy Box','My Toy Box']){
     const [x,y,w,h]=before[name]
     await page.mouse.click(x+w/2,y+h/2,{delay:60})
     await button('Main menu').waitFor()
     if(name==='My Toy Box')await button('Save').waitFor()
     await button('Main menu').click()
     assert.deepEqual(await measure(),before)
    }
    assert.equal(pending.size,4)
    release()
    await page.waitForFunction(titles=>titles.every(title=>
     document.querySelector('button[title="'+title+'"] img')?.naturalWidth),Object.keys(buttons))
    const after=await measure()
    for(const name of Object.keys(buttons)){
     assert.deepEqual(after[name].slice(0,4),before[name].slice(0,4))
     assert.equal(after[name][4],sizes[name][0])
    }
    assert.deepEqual(errors,[])
    console.log(width,'four menu buttons kept their bounds with pictures delayed. All four shelf clicks worked.')
   }finally{
    release()
    await page.close()
   }
  }
 }finally{await server.close()}
}
