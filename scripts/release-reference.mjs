// Compare only the released builds through normal controls. The short
// Play returns set the browser clock to reproduce ignition timing.
// All other scenarios use the real clock.
import assert from 'node:assert/strict'
import {execFileSync} from 'node:child_process'
import {existsSync} from 'node:fs'
import {mkdir,readFile} from 'node:fs/promises'
import {quietPage} from './quiet-page.mjs'
import {localCreator,offline} from './serve-check.mjs'
import {releaseTarget} from './desktop-bullseye.mjs'
import {releaseSwaps} from './desktop-swaps.mjs'
import {placements,placementFolder} from './desktop-build.mjs'
import {stockActions,shortcutSteps,cardSteps,saveWorld,placeWithSave,placementAction,placementPlan,captureActionPhase,saveBeforeShelf} from './desktop-web.mjs'

export async function releaseReference(browser){
 const server=await localCreator()
 const origin=server.resolvedUrls.local[0]
 const root='analysis/frames/'+(offline?'html-':'release-')+browser.browserType().name()
 const checks=[],problems=[]
 const scopes=['arena','target','swaps','traffic','cabinets','painted','springangles','displays','display-returns'].filter(name=>process.argv.includes('--only-'+name))
 assert(scopes.length<=1)
 const included=name=>!scopes.length||scopes[0]===name
 async function run(profile,folder,steps,depth=32,storedEye=false){
  const test=profile.slice(profile.indexOf('-')+1)
  const edge=placements.includes(test)
  const route={aimsave:'target',neighbour1reload:'traffic',legacyroles:'traffic'}
  const returnScene=/^displayplay(\d+)$/.exec(test)
  const catalogue=returnScene?'display-returns':/^display\d+$/.test(test)?'displays':null
  if(!included(edge?'arena':catalogue||route[test]||test))return
  const width=parseInt(profile,10)
  const dest=root+'/'+folder+'/'
  await mkdir(dest,{recursive:true})
  const page=await quietPage(browser,{viewport:{width,height:width*3/4}})
  page.setDefaultTimeout(18000)
  page.on('pageerror',e=>problems.push(e.message))
  page.on('response',r=>{if(r.status()>=400)problems.push(r.url())})
  page.on('request',r=>{
   const u=r.url()
   if(/^https?:/.test(u)&&(!u.startsWith(origin)||/^(src|scripts)\//.test(u.slice(origin.length))))problems.push(u)
  })
  const click=name=>page.getByRole('button',{name,exact:true}).click()
  const captures=new Set()
  async function shot(name,wait=300,park=true){
   if(park)await page.mouse.move(1,1)
   await page.waitForTimeout(wait)
   await page.waitForFunction(()=>[...document.images].every(i=>i.complete)&&!document.querySelector('[data-pending]'))
   await page.evaluate(()=>new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve))))
   const path=dest+name+'.png'
   if(edge&&['target','far'].includes(name)){
    // Follow the same phase of the blinking lamp as the Windows frame.
    // If it changed during the screenshot, wait another cycle.
    const phase=profile.endsWith('-roadcopy')&&name==='far'?'ON':'OFF'
    const visible=phase=>[...document.images].some(i=>i.complete&&i.src.includes('TARGET-'+phase))
    for(let attempt=0;attempt<6;attempt++){
     await page.waitForFunction(visible,phase==='ON'?'OFF':'ON')
     await page.waitForFunction(visible,phase)
     await page.screenshot({path})
     if(await page.evaluate(visible,phase))break
     assert(attempt<5,'Target lamp changed during capture')
    }
   }else if(!await captureActionPhase(page,test,name,path))await page.screenshot({path})
   captures.add(name)
  }
  try{
   if(returnScene){
    const {prepareReturn}=await import('./release-catalogue.mjs')
    await prepareReturn(page,Number(returnScene[1]))
   }
   await page.goto(origin+'?skip'+(storedEye||folder.endsWith('-disc')||folder==='aimsave1024'||test==='neighbour1reload'?'&camera=disc':'')+(depth===16?'&depth=16':''),
    {waitUntil:returnScene?'domcontentloaded':'networkidle'})
   if(returnScene){
    await page.clock.resume()
    await page.waitForLoadState('networkidle')
   }
   assert.equal(await page.evaluate(()=>typeof window.creator),'undefined')
   // Cancel the greeting through the help UI, leaving the Wizard at rest.
   await click('Wizard help')
   await page.keyboard.press('Escape')
   await page.mouse.move(1,1)
   await steps({page,click,shot,dest})
   assert.deepEqual(problems,[])
   const ref=JSON.parse(await readFile(new URL('desktop-frames.json',import.meta.url)))[profile]
   const expected={neighbour1reload:['loaded'],legacyroles:['loaded','build']}
   const names=expected[test]||(profile===width+'-'+depth?['build','toy','own','settings','accept']:Object.keys(ref))
   for(const name of names){
    assert(captures.has(name),profile+'/'+name)
    checks.push('--only',profile+'/'+name)
   }
   console.log('Captured',profile,names.length,'reference screens')
  }finally{await page.close()}
 }
 try{
  for(const width of [800,1024])for(const depth of [32,16]){
   const profile=width+'-'+depth
   await run(profile,'game-'+profile,async({shot,click})=>{
    await shot('build')
    await click('LEGO Toy Box')
    await shot('toy')
    await click('Main menu')
    await click('My Toy Box')
    await shot('own')
    await click('Main menu')
    await click('Settings')
    await shot('settings')
    await click('Accept settings')
    await shot('accept')
   },depth)
  }
  await run('1024-cards','cards-1024-16',({click,shot})=>cardSteps(click,name=>shot(name,450)),16)
  await run('800-shortcuts','shortcuts',({page,shot})=>shortcutSteps(page,name=>shot(name,580),(p,key)=>p.keyboard.press(key)))
  await run('800-place','puttwo',async({page,shot,dest})=>{
   for(const [name,,event,x,y]of placementPlan('puttwo',800)){
    await placementAction(page,'puttwo',800,event,x,y)
    await shot(name,['copy','undo','redo'].includes(name)?530:245,false)
    if(name==='own')await saveWorld(page,dest+'placed.zip')
   }
  })
  for(const test of placements)for(const width of [800,1024]){
   const folder=placementFolder(test,width)
   await run(width+'-'+test,folder,async({page,shot,dest})=>{
    for(const [name,,event,x,y]of placementPlan(test,width)){
     await placeWithSave(page,test,width,name,event,x,y,dest,label=>shot(label,0,false))
     // Let the camera finish travelling to the far end of the world.
     await shot(name,name==='aim'?2800:event==='key'?530:420,false)
    }
    if(!saveBeforeShelf(test))await saveWorld(page,dest+'placed.zip')
   },width===800?32:16)
  }
  for(const width of [800,1024])await run(width+'-aimsave','aimsave'+width,releaseTarget,width===800?32:16)
  for(const width of [800,1024])await run(width+'-swaps','swaps'+width,releaseSwaps,width===800?32:16)
  if(scopes[0]==='display-returns'){
   const {releaseReturn}=await import('./release-catalogue.mjs')
   const {displayCount,afterStoredEye}=await import('./catalogue-capture.mjs')
   for(let i=0;i<displayCount;i++){
    const name='800-displayplay'+i
    await run(name,'game-'+name,ctx=>releaseReturn(ctx,i),32,afterStoredEye(i))
   }
  }
  if(scopes[0]==='displays'){
   const {releaseDisplay}=await import('./release-catalogue.mjs')
   const {displayCount,usesStoredEye}=await import('./catalogue-capture.mjs')
   for(let i=0;i<displayCount;i++){
    const name='800-display'+i
    await run(name,'game-'+name,ctx=>releaseDisplay(ctx,i),32,usesStoredEye(i))
   }
  }
  if(scopes[0]==='springangles'){
   const {releaseSpringAngles}=await import('./release-catalogue.mjs')
   await run('800-springangles','game-800-springangles',releaseSpringAngles,32,true)
  }
  if(scopes[0]==='painted'){
   const {releasePainted}=await import('./painted-check.mjs')
   await run('800-painted','game-800-painted',releasePainted)
  }
  if(scopes[0]==='cabinets'){
   const {releaseCabinets}=await import('./cabinet-check.mjs')
   await run('800-cabinets','game-800-cabinets',releaseCabinets)
  }
  if(scopes[0]==='traffic'){
   const {releaseTraffic}=await import('./release-traffic.mjs')
   await run('800-neighbour1reload','neighbour1reload',releaseTraffic)
   await run('800-legacyroles','legacyroles',opts=>releaseTraffic(opts,true))
  }
  for(let i=0;i<=10;i++){
   const index=Math.min(i,9),folder='stock'+index+(i===10?'-disc':'')
   await run('800-'+folder,folder,async({page,shot,dest})=>{
    for(const [name,x,y]of stockActions(index)){
     await page.mouse.move(x,y,{steps:4})
     if(!['enter','opened','shelf','away'].includes(name))await page.mouse.click(x,y,{delay:85})
     await shot(name,380,false)
     if(name==='shelf')await saveWorld(page,dest+'world.zip')
    }
   })
  }
 }finally{await server.close()}
 const python=process.env.PYTHON||(existsSync('.venv/bin/python3')?'.venv/bin/python3':'python3')
 execFileSync(python,['scripts/desktop_pixels.py','--frames',root,'--guest','analysis/windows/frames',...checks],{stdio:'inherit'})
 const extra=[]
 if(included('arena'))extra.push('--arena','--roadcopy','--carry','--pairs','--copy-history')
 if(!scopes.length)extra.push('--stock','--stored-world','--placement')
 if(included('target'))extra.push('--bullseye')
 if(included('swaps'))extra.push('--swaps')
 if(scopes[0]==='traffic')extra.push('--release-traffic')
 if(scopes[0]==='cabinets')extra.push('--cabinets')
 if(scopes[0]==='painted')extra.push('--painted')
 if(scopes[0]==='springangles')extra.push('--spring-angles')
 if(scopes[0]==='displays')extra.push('--displays')
 if(scopes[0]==='display-returns')extra.push('--display-returns')
 execFileSync(process.execPath,['scripts/desktop-transfer.mjs',...extra],
  {stdio:'inherit',env:{...process.env,CREATOR_SNAP_DIR:root}})
}
