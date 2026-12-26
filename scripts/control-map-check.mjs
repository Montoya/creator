import {quietPage} from './quiet-page.mjs'
import assert from 'node:assert/strict'
import {pathToFileURL} from 'node:url'
import {resolve} from 'node:path'
import {readFile} from 'node:fs/promises'

export async function checkControlMap(browser){
 const engine=browser.browserType().name()
 const page=await quietPage(browser,{viewport:{width:1440,height:940}})
 const errors=[]
 page.on('pageerror',e=>errors.push(e.message))
 page.on('request',r=>{if(!r.url().startsWith('file:')&&!r.url().startsWith('data:image/'))errors.push(r.url().slice(0,100))})
 page.setDefaultTimeout(15000)
 const url=pathToFileURL(resolve('analysis/decompiled/controls.html')).href
 const ready=key=>page.waitForFunction(k=>document.body.dataset.current===k,key)
 const snap=async name=>{
  if(engine==='chromium')await page.screenshot({path:'analysis/control-map/'+name+'.png'})
 }
 await page.goto(url)
 await ready('800/build/Choose')
 const data=await page.evaluate(()=>{
  const {screens,total,topics}=JSON.parse(document.getElementById('data').textContent)
  return [screens.length,total,Object.keys(topics).length]
 })
 assert.deepEqual(data,[18,135,94])
 await snap('desktop')
 await page.click('#spots button[title="Target"]')
 await ready('800/build/Target')
 assert.equal(await page.getAttribute('#events a','href'),'index.html#vb/frmViz.Pic_Centre_Click')
 assert.match(await page.innerText('#help'),/Takes you to a new place/)
 assert.equal(await page.getAttribute('#compare','href'),'../comparison.html#800-32/build')
 await page.click('[data-width="1024"]')
 await ready('1024/build/Target')
 await page.check('#outlines')
 await page.selectOption('#scene','figure')
 await ready('1024/figure/Face')
 await page.click('#spots button[title="Finish design"]')
 await ready('1024/figure/Finish%20design')
 assert.equal(await page.innerText('#form'),'frmMinifig.But_Exit')
 await page.goBack()
 await ready('1024/figure/Face')
 await snap('figure')
 await page.keyboard.press('/')
 await page.keyboard.type('blast radius')
 assert.equal(await page.locator('#results a').count(),1)
 await page.keyboard.press('ArrowDown')
 await page.keyboard.press('Enter')
 await ready('1024/charge/Blast%20radius')
 assert.equal(await page.locator('#spots button[aria-pressed=true]').count(),1)
 await page.keyboard.press('Escape')
 assert.equal(await page.inputValue('#query'),'')
 await page.fill('#query','005656D0')
 await page.keyboard.press('Enter')
 await ready('1024/build/Choose')
 await page.keyboard.press('Escape')
 await page.click('#results a:text-is("Build / Play")')
 await ready('1024/build/Build%20%2F%20Play')
 await page.goto(url+'#800/settings/3D%20world')
 await ready('800/settings/3D%20world')
 assert.match(await page.innerText('#shift'),/resizes/)
 assert.equal(await page.locator('#spots button[title="LEGO Toy Box"]').count(),0)
 // The scaled hotspots must stay centred on the original picture.
 // Verify a real hit test of every centre at both screen widths.
 const layouts=[[1360,818],[946,720],[375,810]]
 const screens=await page.evaluate(()=>{
  const {screens}=JSON.parse(document.getElementById('data').textContent)
  return screens.map(s=>{
   for(const w of [800,1024])delete s[w].image
   return s
  })
 })
 // Visit each URL once, then resize. This is also below Safari's
 // navigation rate limit on machines with fast image decoding.
 let count=0
 for(const w of [800,1024])for(const s of screens){
  const id=w+'/'+s.tag+'/'+encodeURIComponent(s.focus)
  await page.goto(url+'#'+id)
  await ready(id)
  await page.evaluate(()=>document.getElementById('picture').decode())
  for(const [width,height]of layouts){
   await page.setViewportSize({width,height})
   await page.evaluate(({w,s})=>{
    const $=id=>document.getElementById(id)
    if($('picture').naturalWidth!==w)throw Error('layout '+s.tag)
    if(document.documentElement.scrollWidth>innerWidth)throw Error(s.tag+' scroll '+document.documentElement.scrollWidth)
    $('frame').scrollIntoView({block:'center'})
    const {width,height,left,top}=$('picture').getBoundingClientRect()
    if(Math.abs(width*.75-height)>1)throw Error('ratio')
    for(const [i,b]of [...$('spots').children].entries()){
     const {rect,name}=s[w].controls[i]
     const r=b.getBoundingClientRect()
     const x=r.x+r.width/2,y=r.y+r.height/2
     const actual=[r.x-left,r.y-top,r.width,r.height]
     if(name!==b.title||actual.some((v,j)=>Math.abs(v-width*rect[j]/w)>.75))throw Error('bounds '+w+' '+s.tag+' '+name)
     if(document.elementFromPoint(x,y)!==b)throw Error(s.tag+' '+w+' '+name+' covered by '+document.elementFromPoint(x,y)?.title+' at '+x+','+y)
    }
    if($('compare').hash!=='#'+s[w].comparison)throw Error('wrong frame')
    if($('name').textContent!==s.focus)throw Error('wrong name')
   },{w,s})
  }
  count+=s[w].controls.length
 }
 assert.equal(count,1068)
 console.log(2*screens.length,'views,',count,'control centres and bounds passed at',layouts.map(l=>l[0]))
 await page.goto(url+'#800/build/Target')
 await ready('800/build/Target')
 await page.evaluate(()=>scrollTo(0,0))
 await snap('mobile')
 await page.click('#events a')
 await ready('vb/frmViz.Pic_Centre_Click')
 assert.match(await page.innerText('#title'),/Pic_Centre_Click/)
 await page.click('#control-map')
 await ready('800/build/Choose')
 await page.click('header a[href="index.html#keys/viewer"]')
 await ready('keys/viewer')
 assert.match(await page.innerText('#title'),/Keyboard shortcuts/)
 await page.goto(url+'#invalid/%')
 await ready('800/build/Choose')
 if(process.argv.includes('--with-comparisons')){
  // Follow the same relative links in the complete and portable readers.
  const engineName={chromium:'Chromium',webkit:'WebKit',firefox:'Firefox'}[engine]
  const link=await page.getAttribute('#compare','href')
  const comparison=new URL(link,url)
  const shown=id=>page.waitForSelector('#frame[data-loaded="'+id+'/'+engineName+'"]')
  await page.click('#compare')
  await page.waitForSelector('#frame[data-loaded]')
  await page.selectOption('#engine',engineName)
  await shown(comparison.hash.slice(1))
  const ids=new Set(screens.flatMap(s=>[s[800].comparison,s[1024].comparison]))
  for(const id of ids){
   // A new file navigation can reload the document and reset the
   // browser selector. The gallery itself navigates by fragment.
   await page.evaluate(id=>{location.hash=id},id)
   await shown(id)
   const other=page.locator('#tip a')
   if(await other.count())ids.add((await other.getAttribute('href')).slice(1))
  }
  assert.equal(ids.size,42)
  const examples=JSON.parse(await readFile(new URL('portable-scenes.json',import.meta.url),'utf8'))
  for(const id of examples){
   await page.evaluate(id=>{location.hash=id},id)
   await shown(id)
   ids.add(id)
  }
  assert.equal(ids.size,42+examples.length,'Each portable example should show a different screen')
  await page.click('a[href="decompiled/index.html"]')
  await page.waitForSelector('#title')
  console.log(engineName,ids.size,'local comparisons and source browser return link passed')
 }
 assert.deepEqual(errors,[])
 console.log('Offline Windows controls, search, resolution, history and source links passed')
}
