import {quietPage,verifyQuietOutput} from './quiet-page.mjs'
import {switchRocker} from './rocker-check.mjs'
import {pressCommand,waitForCommand} from './keyboard-check.mjs'
import {chromium,webkit,firefox} from 'playwright'
import assert from 'node:assert/strict'
import {createServer} from 'vite'
import {readFile} from 'node:fs/promises'
import {tmpdir} from 'node:os'
import {join} from 'node:path'
if(process.argv.includes('--desktop-suite')){
 const {desktopSuite}=await import('./desktop-suite.mjs')
 desktopSuite(process.argv.slice(2))
 process.exit(0)
}
const engine=process.argv.includes('--webkit')?webkit:process.argv.includes('--firefox')?firefox:chromium
// Test browsers can import the ZIP reader at different times. Each
// development server needs a stable set of pre-bundled modules.
const server=await createServer({logLevel:'silent',cacheDir:'node_modules/.vite-check-'+engine.name(),
 server:{port:0,watch:null,hmr:false}})
const desktop=process.argv.some(s=>s.startsWith('--desktop='))
const launchOptions=engine===chromium?{channel:'chrome',...(desktop?{chromiumSandbox:true}:{}),args:['--enable-unsafe-swiftshader','--mute-audio']}:{
 executablePath:process.argv.find(x=>x.startsWith('--executable='))?.slice(13)
}
if(process.argv.includes('--finder-resume')){
 const {finderResume}=await import('./finder-resume.mjs')
 try{await finderResume(engine,launchOptions)}
 finally{await server.close()}
 process.exit(0)
}
const browser=await engine.launch(launchOptions)
console.log('Testing',engine.name(),browser.version())
const large=process.argv.includes('--large')
if(process.argv.includes('--edition-transfer')){
 const {editionTransfer}=await import('./edition-transfer.mjs')
 try{await editionTransfer(browser)}
 finally{await browser.close();await server.close()}
}else if(process.argv.includes('--quiet-check')){
 try{await verifyQuietOutput(browser)}
 finally{await browser.close();await server.close()}
}else if(desktop){
 const {desktopCheck}=await import('./desktop-check.mjs')
 try{await desktopCheck(browser)}
 finally{await browser.close();await server.close()}
}else if(process.argv.includes('--gallery')){
 const {checkGallery}=await import('./desktop-gallery-check.mjs')
 try{await checkGallery(browser)}
 finally{await browser.close();await server.close()}
}else if(process.argv.includes('--control-map')){
 const {checkControlMap}=await import('./control-map-check.mjs')
 try{await checkControlMap(browser)}
 finally{await browser.close();await server.close()}
}else if(process.argv.includes('--sources')){
 const {sourceBrowser}=await import('./source-browser-check.mjs')
 try{await sourceBrowser(browser)}
 finally{await browser.close();await server.close()}
}else if(process.argv.includes('--finder-edits')){
 const {finderEdits}=await import('./finder-edits.mjs')
 try{await finderEdits(browser)}
 finally{await browser.close();await server.close()}
}else if(process.argv.includes('--button-images')){
 const {buttonImages}=await import('./button-images.mjs')
 try{await buttonImages(browser)}
 finally{await browser.close();await server.close()}
}else if(process.argv.includes('--release-speed')){
 const {releaseSpeed}=await import('./release-speed.mjs')
 try{await releaseSpeed(browser,large)}
 finally{await browser.close();await server.close()}
}else if(process.argv.includes('--production-cd')){
 const {releaseReference}=await import('./release-reference.mjs')
 try{await releaseReference(browser)}
 finally{await browser.close();await server.close()}
}else if(process.argv.includes('--production')){
 const {productionCheck}=await import('./production-check.mjs')
 try{await productionCheck(browser,large)}
 finally{await browser.close();await server.close()}
}else{
const p=await quietPage(browser,{viewport:large?{width:1024,height:768}:{width:800,height:600},
 deviceScaleFactor:process.argv.includes('--retina')?2:1})
if(process.argv.includes('--map-controls')){
 const {recordControls}=await import('./control-bounds.mjs')
 recordControls(p)
}
const errors=[]
p.on('pageerror',e=>{errors.push(e.message);console.error(e)})
p.on('response',r=>{if(r.status()>=400){errors.push(r.url());console.error(r.url())}})
p.on('console',m=>{
 if(m.type()==='error'){
  if(/WebGL|shader|GL_INVALID/i.test(m.text()))errors.push(m.text())
  console.log(m.text())
 }
})
p.setDefaultTimeout(3500)
// Loading the entire disc library and compiling the shaders can take
// longer than an individual button action on a busy host.
p.setDefaultNavigationTimeout(15000)
const snap=async name=>{await p.waitForTimeout(240);await p.screenshot({path:join(process.env.CREATOR_SNAP_DIR||tmpdir(),'creator-'+name+'.png'),timeout:15000})}
const btn=name=>p.getByRole('button',{name,exact:true})
const click=async name=>{
 await btn(name).click()
 await p.waitForFunction(()=>!document.querySelector('[data-pending]'))
}
async function checkSlots(){
 // User WAV replacements must stay local and survive a reload.
 await p.keyboard.press('?')
 await click('My Sounds')
 const chooser=p.waitForEvent('filechooser')
 await click('Replace 2')
 const path='analysis/game/content/av/1.wav'
 const bytes=(await readFile(path)).toString('base64')
 const checkSample=async()=>{
  const clip=await p.evaluate(async()=>{
   const {audio}=creator
   audio.open()
   const url=[...audio.slots.urls.values()][0]
   const file=audio.slots.files.get(2)
   const decoded=await audio.buffer(url)
   const data=new Uint8Array(await file.arrayBuffer())
   return {name:file.name,bytes:btoa(String.fromCharCode(...data)),duration:decoded.duration}
  })
  assert.equal(clip.name,'1.wav')
  assert.equal(clip.bytes,bytes)
  assert(clip.duration>0)
 }
 await (await chooser).setFiles(path)
 try{
  await btn('Restore 2').waitFor()
 }catch(e){
  console.error(await p.evaluate(()=>({notice:document.querySelector('output').textContent,files:creator.audio.slots.files.size,db:!!creator.audio.slots.db})))
  throw e
 }
 await checkSample()
 await click('Return')
 await p.reload({waitUntil:'networkidle'})
 await p.waitForFunction(()=>window.creator?.audio.slots.files.has(2))
 await checkSample()
 await p.keyboard.press('?');await click('My Sounds')
 await click('Restore 2')
 await btn('Replace 2').waitFor()
 assert.equal(await p.evaluate(()=>creator.audio.slots.files.size),0)
 assert.equal(await p.evaluate(()=>creator.audio.slots.urls.size),0)
 await click('Return')
 const loadBatch=async files=>{
  await p.keyboard.press('?');await click('My Sounds')
  const chooser=p.waitForEvent('filechooser')
  await click('Load numbered WAVs')
  const input=await chooser
  assert.equal(input.isMultiple(),true)
  await input.setFiles(files)
 }
 const named=async(name,source)=>({name,mimeType:'audio/wav',buffer:source?await readFile('analysis/game/content/av/'+source+'.wav'):Buffer.from('invalid')})
 const batch=[await named('5.wav',2),await named('1.WAV',3),await named('3.WaV',4)]
 const checkBatch=async()=>{
  const slots=await p.evaluate(async()=>{
   const {files,urls,slots}=creator.audio.slots
   const list=[]
   for(const [slot,file]of files){
    const key=slots.get(slot).effect+'.wav'
    const bytes=await (await fetch(urls.get(key))).arrayBuffer()
    list.push([slot,file.name,btoa(String.fromCharCode(...new Uint8Array(bytes)))])
   }
   return list.sort()
  })
  assert.deepEqual(slots,batch.map(f=>[+f.name[0],f.name,f.buffer.toString('base64')]).sort())
 }
 await loadBatch(batch)
 await btn('Restore 5').waitFor()
 assert(await p.evaluate(()=>{const menu=document.querySelector('#menu');return menu.scrollHeight<=menu.clientHeight&&menu.scrollWidth<=menu.clientWidth}))
 await checkBatch()
 await click('Return')
 for(const [invalid,reason]of [[await named('2.wav'), 'Choose a WAV sound file.'],[await named('1.wav',2),'Choose only one file for slot 1.'],[await named('6.wav',3),'Choose numbered WAV files from 1.WAV to 5.WAV.']]){
  await loadBatch([await named('1.WAV',1),invalid])
  await p.waitForFunction(reason=>document.querySelector('output').textContent===reason,reason)
  await checkBatch()
 }
 await p.reload({waitUntil:'networkidle'})
 await p.waitForFunction(()=>window.creator?.audio.slots.files.size===3)
 await checkBatch()
 await p.keyboard.press('?');await click('My Sounds')
 for(const slot of [1,3,5]){
  await click('Restore '+slot)
  await btn('Return').waitFor()
 }
 assert.equal(await p.evaluate(()=>creator.audio.slots.urls.size),0)
 await click('Return')
 console.log('WAV bytes, names, playback, batch validation, reload and restore verified')

}
const state=()=>p.evaluate(()=>({
 n:creator.ed.editable.length,sel:creator.ed.selected.map(b=>b.key),held:creator.ed.held?.group?.length,
 selected:creator.ed.selected[0],page:creator.panel.page,units:creator.play?.units.map(a=>[a.type,a.group.length,a.road])
}))
try{
 await server.listen()
 const origin=server.resolvedUrls.local[0]
 const missing=await p.request.get(origin+'absent-creator-resource.bin')
 assert.equal(missing.status(),404,'Unknown files should not return the game page')
 for(const path of ['Creator.iso','analysis/game/creator.exe','analysis/installed.json']){
  const response=await p.request.head(origin+path)
  assert.ok([403,404].includes(response.status()),'Unexpected public file '+path)
 }
 await p.goto(origin+'?test'+(process.argv.includes('--stored-eye')?'&camera=disc':'')+(process.argv.includes('--hardware')?'&hardware':process.argv.includes('--enhanced')?'&enhanced':'')+(process.argv.includes('--depth16')?'&depth=16':process.argv.includes('--depth15')?'&depth=15':process.argv.includes('--depth8')?'&depth=8':''),{waitUntil:'networkidle'})
 await snap('preview')
 await p.waitForFunction(()=>!!window.creator)
 // The Windows recordings start after the Wizard finishes speaking.
 // The automated editor sequences otherwise overlap the greeting.
 if(process.argv.some(arg=>arg.startsWith('--desktop-')))await p.evaluate(()=>creator.stopHelp())
 const stockOption=process.argv.find(a=>a.startsWith('--desktop-stock='))
 const pose=process.argv.find(a=>a.startsWith('--desktop-pose='))
 if(process.argv.some(a=>/^--desktop-clocks($|=)/.test(a))){
  const {clockSession}=await import('./desktop-clocks.mjs')
  await clockSession(p)
 }else if(process.argv.includes('--desktop-start')){
  const {firstPlay}=await import('./desktop-start.mjs')
  await firstPlay(p)
 }else if(pose){
  const {comparePose}=await import('./desktop-pose.mjs')
  await comparePose(p,pose.split('=')[1])
 }else if(process.argv.includes('--camera-wall')){
  const {cameraButtons}=await import('./camera-buttons.mjs')
  await cameraButtons(p)
 }else if(process.argv.includes('--trackpad')){
  const {trackpadTest}=await import('./trackpad-check.mjs')
  await trackpadTest(p)
 }else if(process.argv.includes('--mouse-camera')){
  const {liveMouseCamera}=await import('./desktop-analog.mjs')
  await liveMouseCamera(p)
 }else if(process.argv.includes('--desktop-analog')){
  const {captureMouseCamera}=await import('./desktop-analog.mjs')
  await captureMouseCamera(p)
 }else if(process.argv.includes('--desktop-ball')){
  const {captureBall}=await import('./desktop-ball.mjs')
  await captureBall(p)
 }else if(process.argv.includes('--desktop-walkway')){
  const {captureWalkway}=await import('./desktop-walkway.mjs')
  await captureWalkway(p)
 }else if(process.argv.includes('--desktop-runway')){
  const {captureRunway}=await import('./desktop-runway.mjs')
  await captureRunway(p)
 }else if(process.argv.includes('--prepare-painted')||process.argv.includes('--desktop-painted')){
  const {paintedCheck}=await import('./painted-check.mjs')
  await paintedCheck(p,process.argv.includes('--prepare-painted'))
 }else if(process.argv.includes('--spring-angles')){
  const {captureSpringAngles}=await import('./catalogue-capture.mjs')
  await captureSpringAngles(p)
 }else if(process.argv.some(a=>a.startsWith('--desktop-displayplay='))){
  const {captureDisplay}=await import('./catalogue-capture.mjs')
  await captureDisplay(p,process.argv.find(a=>a.startsWith('--desktop-displayplay=')).split('=')[1],undefined,true)
 }else if(process.argv.includes('--prepare-displays')||process.argv.some(a=>a.startsWith('--desktop-display='))){
  const {prepareDisplays,captureDisplay}=await import('./catalogue-capture.mjs')
  if(process.argv.includes('--prepare-displays'))await prepareDisplays(p)
  else await captureDisplay(p,process.argv.find(a=>a.startsWith('--desktop-display=')).split('=')[1])
 }else if(process.argv.includes('--prepare-cabinets')||process.argv.includes('--desktop-cabinets')){
  const {prepareCabinets,captureCabinets}=await import('./cabinet-check.mjs')
  if(process.argv.includes('--prepare-cabinets'))await prepareCabinets(p)
  else await captureCabinets(p)
 }else if(process.argv.includes('--prepare-roles')){
  const {mkdir}=await import('node:fs/promises')
  const {saveWorld}=await import('./desktop-web.mjs')
  const dir='analysis/frames/roles-800/'
  await mkdir(dir,{recursive:true})
  await p.evaluate(async()=>{
   const {combined}=await import('/scripts/legacy-roles.mjs')
   creator.ed.commit(combined(),[])
  })
  await p.mouse.move(18,82)
  await p.waitForTimeout(320)
  await p.screenshot({path:dir+'initial.png'})
  await saveWorld(p,dir+'scene.zip')
 }else if(process.argv.includes('--prepare-radiocar')||process.argv.includes('--prepare-radioair')){
  const {prepareRadio}=await import('./desktop-radio.mjs')
  await prepareRadio(p,process.argv.includes('--prepare-radioair'))
 }else if(process.argv.includes('--desktop-street')){
  const {captureStreet}=await import('./desktop-street.mjs')
  await captureStreet(p)
 }else if(process.argv.includes('--desktop-wheel')){
  const {captureWheel}=await import('./desktop-wheel.mjs')
  await captureWheel(p)
 }else if(process.argv.includes('--desktop-monitor-hit')){
  const {monitorHit}=await import('./desktop-monitor-hit.mjs')
  await monitorHit(p)
 }else if(process.argv.includes('--desktop-fuse')){
  const {captureFuses}=await import('./desktop-fuse.mjs')
  await captureFuses(p)
 }else if(process.argv.some(a=>a.startsWith('--desktop-ignition='))){
  const {ignition}=await import('./desktop-ignition.mjs')
  await ignition(p)
 }else if(process.argv.includes('--desktop-sweep')){
  const {sweep}=await import('./desktop-sweep.mjs')
  await sweep(p)
 }else if(process.argv.includes('--desktop-lamps')){
  const {captureLamps}=await import('./desktop-lamps.mjs')
  await captureLamps(p)
 }else if(process.argv.includes('--desktop-powered')){
  const {capturePowered}=await import('./desktop-powered.mjs')
  await capturePowered(p)
 }else if(process.argv.includes('--desktop-swaps')){
  const {swapCards}=await import('./desktop-swaps.mjs')
  await swapCards(p)
 }else if(process.argv.includes('--desktop-bullseye')){
  const {enterTarget}=await import('./desktop-bullseye.mjs')
  await enterTarget(p,true)
 }else if(process.argv.includes('--desktop-springs')){
  const {captureSprings}=await import('./desktop-springs.mjs')
  await captureSprings(p)
 }else if(process.argv.includes('--desktop-joints')){
  const {captureJoints}=await import('./desktop-joints.mjs')
  await captureJoints(p)
 }else if(process.argv.includes('--desktop-props')){
  const {captureProps}=await import('./desktop-props.mjs')
  await captureProps(p)
 }else if(process.argv.includes('--desktop-lens')){
  const {captureLens}=await import('./desktop-lens.mjs')
  await captureLens(p)
 }else if(process.argv.includes('--desktop-wand')){
  const {captureWand}=await import('./desktop-wand.mjs')
  await captureWand(p)
 }else if(process.argv.includes('--desktop-catalogue')){
  const {captureShelf}=await import('./desktop-shelf.mjs')
  await captureShelf(p)
 }else if(process.argv.some(a=>a.startsWith('--desktop-lesson='))){
  const {lessonTour}=await import('./desktop-lessons.mjs')
  await lessonTour(p,process.argv.find(a=>a.startsWith('--desktop-lesson=')).split('=')[1])
 }else if(process.argv.includes('--desktop-prompt')){
  const {capturePrompt}=await import('./desktop-prompt.mjs')
  await capturePrompt(p)
 }else if(process.argv.includes('--desktop-ride')){
  const {captureRide}=await import('./desktop-dash.mjs')
  await captureRide(p)
 }else if(process.argv.includes('--desktop-dash')){
  const {capturePanels}=await import('./desktop-dash.mjs')
  await capturePanels(p)
 }else if(process.argv.includes('--desktop-tower')||process.argv.includes('--desktop-camera')){
  const {captureTower}=await import('./desktop-web.mjs')
  await captureTower(p)
 }else if(stockOption){
  const {captureStock}=await import('./desktop-web.mjs')
  await captureStock(p,Number(stockOption.split('=')[1]))
 }else if(process.argv.includes('--desktop-action')){
  const {captureAction}=await import('./desktop-action.mjs')
  await captureAction(p)
 }else if(process.argv.includes('--desktop-panel')){
  const {panelReplay}=await import('./desktop-panel.mjs')
  await panelReplay(p)
 }else if(process.argv.includes('--desktop-charges')){
  const {captureCharges}=await import('./desktop-web.mjs')
  await captureCharges(p)
 }else if(process.argv.includes('--desktop-place')){
  const {capturePlacement}=await import('./desktop-web.mjs')
  await capturePlacement(p)
 }else if(process.argv.includes('--desktop-figure')){
  const {captureFigure}=await import('./desktop-figure.mjs')
  await captureFigure(p)
 }else if(process.argv.includes('--desktop-settings')){
  const {captureSettings}=await import('./desktop-web.mjs')
  await captureSettings(p)
 }else if(process.argv.includes('--desktop-repeat')){
  const {captureRepeat}=await import('./desktop-web.mjs')
  await captureRepeat(p)
 }else if(process.argv.includes('--desktop-return')){
  const {captureReturn}=await import('./desktop-web.mjs')
  await captureReturn(p)
 }else if(process.argv.includes('--desktop-rocker')){
  const {checkRocker}=await import('./rocker-check.mjs')
  await checkRocker(p)
 }else if(process.argv.includes('--desktop-navigation')){
  const {captureNavigation}=await import('./desktop-web.mjs')
  await captureNavigation(p)
 }else if(process.argv.includes('--desktop-load-stack')||process.argv.includes('--desktop-load-truck')){
  const {captureReopened}=await import('./desktop-web.mjs')
  await captureReopened(p,process.argv.includes('--desktop-load-truck'))
 }else if(process.argv.includes('--desktop-shortcuts')){
  const {captureShortcuts}=await import('./desktop-web.mjs')
  await captureShortcuts(p)
 }else if(process.argv.includes('--desktop-combined')){
  const {captureCombined}=await import('./desktop-web.mjs')
  await captureCombined(p)
 }else if(process.argv.includes('--desktop-cards')){
  const {captureCards}=await import('./desktop-web.mjs')
  await captureCards(p)
 }else if(process.argv.includes('--desktop-vehicle')){
  const {captureVehicle}=await import('./desktop-web.mjs')
  await captureVehicle(p)
 }else if(process.argv.includes('--desktop-keys')){
  const {editTransfer}=await import('./desktop-web.mjs')
  await editTransfer(p)
 }else if(process.argv.includes('--desktop-world')){
  const {captureTransfers}=await import('./desktop-web.mjs')
  await captureTransfers(p)
 }else if(process.argv.includes('--desktop-web')){
  const {captureDesktop}=await import('./desktop-web.mjs')
  await captureDesktop(p)
 }else if(process.argv.includes('--resolution')){
  const {resolutionCheck}=await import('./resolution-check.mjs')
  await resolutionCheck(p,origin)
 }else if(process.argv.includes('--hardware-display')){
  const {hardwareDisplay}=await import('./hardware-display-check.mjs')
  await hardwareDisplay(p,large?'analysis/frames/1024':'analysis/frames')
 }else if(process.argv.includes('--daylight')){
  const {daylightDisplay}=await import('./daylight-display.mjs')
  await daylightDisplay(p,large?'analysis/frames/1024':'analysis/frames')
 }else if(process.argv.includes('--slots')){
  await checkSlots()
 }else if(process.argv.includes('--display')){
  const {displayCheck}=await import('./display-check.mjs')
  await displayCheck(p)
 }else if(process.argv.includes('--raster')){
  const {rasterCheck}=await import('./raster-check.mjs')
  await rasterCheck(p)
 }else if(process.argv.includes('--movies')){
  const {movieCheck}=await import('./movie-check.mjs')
  await movieCheck(p)
 }else if(process.argv.includes('--trainer')){
  const {trainerCheck}=await import('./trainer-check.mjs')
  await trainerCheck(p,large?'analysis/frames/1024':'analysis/frames')
 }else if(process.argv.includes('--sky')){
  const {skyCheck}=await import('./render-sky.mjs')
  await skyCheck(p)
 }else if(process.argv.includes('--context')){
  const {contextCheck}=await import('./context-check.mjs')
  await contextCheck(p)
 }else if(process.argv.includes('--reference')){
  const {referenceCheck}=await import('./visual-check.mjs')
  await referenceCheck(p)
 }else if(process.argv.includes('--delays')){
  const {commandDelayCheck}=await import('./keyboard-check.mjs')
  await commandDelayCheck(p)
 }else if(process.argv.includes('--gamepad')){
  const {gamepadCheck}=await import('./gamepad-check.mjs')
  await gamepadCheck(p)
 }else if(process.argv.includes('--keyboard')){
  const {keyboardCheck,shortcutCheck,drivingKeys}=await import('./keyboard-check.mjs')
  await keyboardCheck(p)
  await shortcutCheck(p)
  await drivingKeys(p)
 }else if(process.argv.includes('--archive')){
  const {archiveCheck}=await import('./archive-check.mjs')
  await archiveCheck(p)
 }else if(process.argv.includes('--photo')){
  const {photoCheck}=await import('./photo-check.mjs')
  await photoCheck(p,large?'analysis/frames/1024':'analysis/frames')
 }else if(process.argv.includes('--instrument-cache')){
  const {coldInstruments}=await import('./instrument-browser.mjs')
  await coldInstruments(p)
 }else if(process.argv.includes('--wardrobe')){
  const {wardrobe}=await import('./designer-check.mjs')
  await wardrobe(p)
 }else if(process.argv.includes('--monitors')){
  const {monitorProfile}=await import('./profile.mjs')
  await monitorProfile(p)
  const {viewpoints}=await import('./viewpoints-check.mjs')
  await viewpoints(p,large?'analysis/frames/1024':'analysis/frames')
 }else if(process.argv.includes('--file-lifetime')){
  const {fileLifetime}=await import('./lifetime-check.mjs')
  await fileLifetime(p)
 }else if(process.argv.includes('--lifetime')){
  const {lifetimeCheck}=await import('./lifetime-check.mjs')
  await lifetimeCheck(p)
 }else if(process.argv.includes('--desktop-target-buttons')||process.argv.includes('--desktop-target-edge')){
  const {captureTargetButtons}=await import('./desktop-targets.mjs')
  await captureTargetButtons(p)
 }else if(process.argv.includes('--desktop-control-edges')){
  const {captureControlEdges}=await import('./desktop-edges.mjs')
  await captureControlEdges(p)
 }else if(process.argv.includes('--desktop-exam-keys')){
  const {captureExamine}=await import('./desktop-examine.mjs')
  await captureExamine(p)
 }else if(process.argv.includes('--target-views')){
  const {targetViews}=await import('./camera-overlap.mjs')
  await targetViews(p)
 }else if(process.argv.includes('--target-panel')){
  const {targetPanel}=await import('./camera-overlap.mjs')
  await targetPanel(p)
 }else if(process.argv.includes('--outside-target')){
  const {outsideTarget}=await import('./camera-overlap.mjs')
  await outsideTarget(p)
 }else if(process.argv.includes('--target-hold')){
  const {holdTarget}=await import('./camera-overlap.mjs')
  await holdTarget(p)
 }else if(process.argv.includes('--camera-overlap')){
  const {overlappingCamera}=await import('./camera-overlap.mjs')
  await overlappingCamera(p)
 }else if(process.argv.includes('--model-pixels')){
  const {modelPixels}=await import('./model-pixels.mjs')
  await modelPixels(p)
 }else if(process.argv.includes('--build-poses')||process.argv.includes('--fixed-view')){
  const {placementCheck}=await import('./placement-check.mjs')
  await placementCheck(p,process.argv.includes('--fixed-view'))
 }else if(process.argv.includes('--stud-ranges')){
  const {studRangeCheck}=await import('./stress-check.mjs')
  await studRangeCheck(p)
 }else if(process.argv.includes('--edit-profile')){
  const {editProfile}=await import('./profile.mjs')
  await editProfile(p)
 }else if(process.argv.includes('--stress-frames')){
  const {stressFrames}=await import('./profile.mjs')
  await stressFrames(p,large)
 }else if(process.argv.includes('--catalogue-profile')){
  const {catalogueProfile}=await import('./profile.mjs')
  await catalogueProfile(p)
 }else if(process.argv.includes('--stress-profile')){
  const {stressProfile}=await import('./profile.mjs')
  await stressProfile(p)
 }else if(process.argv.includes('--stress')){
  const {stressCheck}=await import('./stress-check.mjs')
  await stressCheck(p)
 }else if(process.argv.includes('--launch')||process.argv.includes('--designer')){
  if(process.argv.includes('--launch')){
   const {openingCheck}=await import('./opening-check.mjs')
   await openingCheck(p)
  }
  const {designers}=await import('./designer-check.mjs')
  await designers(p,large?'analysis/frames/1024':'analysis/frames')
 }else if(process.argv.includes('--help-controls')){
  const {helpCheck}=await import('./help-check.mjs')
  await helpCheck(p)
 }else if(process.argv.includes('--toolbar')){
  const {toolbarCheck}=await import('./toolbar-check.mjs')
  await toolbarCheck(p)
 }else if(process.argv.includes('--hinge')){
  const {dragHinge}=await import('./designer-check.mjs')
  await dragHinge(p,large?'analysis/frames/1024':'analysis/frames')
 }else if(process.argv.includes('--world-files')){
  const {worldFiles}=await import('./import-browser.mjs')
  await worldFiles(p)
 }else if(process.argv.includes('--imports')){
  const {importBrowser}=await import('./import-browser.mjs')
  await importBrowser(p)
 }else if(process.argv.includes('--build-controls')){
  const {buildCheck}=await import('./build-check.mjs')
  await buildCheck(p)
 }else if(process.argv.includes('--storage')){
  const {storageCheck}=await import('./storage-check.mjs')
  await storageCheck(p)
 }else if(process.argv.includes('--sound')){
  const {checkBrowserAudio}=await import('./audio-check.mjs')
  await checkBrowserAudio(p)
 }else if(process.argv.includes('--mechanisms')){
  const {mechanisms}=await import('./mechanism-check.mjs')
  await mechanisms(p)
 }else if(process.argv.includes('--profile')){
  const {profile}=await import('./profile.mjs')
  await profile(p)
 }else if(process.argv.includes('--worlds')){
  const {capture}=await import('./worlds.mjs')
  await capture(p)
 }else if(large){
  const {displayCheck}=await import('./display-check.mjs')
  await displayCheck(p)
 }else{
 console.log(await state())
 await click('Wizard Trainer')
 const lesson=name=>p.locator('[data-trainer="'+name+'"]').click()
 const checkLesson=async title=>p.waitForSelector('[data-scene="'+title+'"]')
 await checkLesson('Contents')
 await snap('trainer')
 await lesson('H_Master')
 await snap('master')
 await lesson('H_Vehicles')
 await checkLesson('vehicles_intro')
 await lesson('B_IntroScreen')
 assert.equal(await p.locator('[data-trainer="H_Apprentice2"]').isEnabled(),true)
 await lesson('H_Apprentice2')
 await lesson('H_FirstWorld')
 await checkLesson('build_intro')
 await p.waitForTimeout(1500)
 await snap('lesson')
 await p.waitForSelector('[data-scene="build_firstworld"]',{timeout:12000})
 await lesson('H_RepeatScene')
 await lesson('H_NextScreen')
 await checkLesson('build_mode')
 await lesson('H_NextScreen')
 await checkLesson('build_warehouse')
 await snap('lesson-box')
 await lesson('H_PDAtoWarehouse')
 assert.equal(await p.locator('[data-trainer="G_legowarehouse"]').isVisible(),true)
 await snap('lesson-done')
 await lesson('H_PreviousScreen')
 await checkLesson('build_mode')
 const issues=await p.evaluate(async()=>{
  const trainer=creator.trainer,issues=[]
  const enabled=creator.audio.enabled
  creator.audio.enabled=false
  const images=Object.values(trainer.book.bmp).map(id=>{
   const img=new Image();img.src='/art/trainer/images/'+id+'.png'
   return img.decode()
  })
  await Promise.all(images)
  for(const page of trainer.order){
   trainer.go(page)
   for(const {el,kind,name} of trainer.items.values())if(kind===2){
    el.hidden=false
    if(el.scrollHeight>el.clientHeight+1||el.scrollWidth>el.clientWidth+1)issues.push([page,name,el.textContent])
   }
  }
  creator.audio.enabled=enabled
  trainer.go('admove_home')
  return issues
 })
 assert.deepEqual(issues,[])
 await lesson('h_home')
 await p.waitForFunction(()=>+document.querySelector('.trainer canvas.film')?.dataset.frame>0)
 await snap('lesson-video')
 await lesson('B_Exit')
 assert.equal((await state()).page,'main')
 assert.deepEqual(await p.evaluate(()=>{
  const {timers,effects,frameId,player,frame}=creator.trainer
  return [timers.size,effects.size,frameId,player,frame]
 }),[0,0,null,null,null])
 await click('LEGO Toy Box');await click('Bricks');await snap('catalog')
 await p.keyboard.press('?')
 await click('Clear world')
 assert.equal((await state()).n,0)
 await click('LEGO Toy Box');await click('Bricks')
 const tile=p.locator('[data-key="bricks/00020403_l300100"]')
 await tile.click()
 const brickCursor=await tile.evaluate(el=>getComputedStyle(el).cursor)
 assert.match(brickCursor,/brick-cursor\.png.*0 0/)
 // Wait for LoadBrick and the first Mouse3D preview. A press in
 // the previous frame deliberately leaves the brick in hand.
 const preview=async(x,y)=>{
  await p.mouse.move(x,y)
  await p.waitForFunction(()=>creator.ed.held?.next&&creator.buildPointer.frame===null)
 }
 await preview(516,341)
 await snap('placing')
 await p.mouse.click(516,341)
 assert.equal((await state()).n,1)
 await click('Turn')
 assert.equal((await state()).selected.rot,3)
 const base=(await state()).selected.pos
 await p.keyboard.press('Control+ArrowUp')
 assert.deepEqual((await state()).selected.pos,[base[0]+1,base[1],base[2]+1])
 await p.keyboard.press('Control+z')
 await p.keyboard.press('PageUp')
 assert.equal((await state()).selected.pos[1],.4)
 await p.keyboard.press('PageDown')
 await p.keyboard.press('Tab')
 assert.equal((await state()).selected.color,1)
 await p.evaluate(()=>creator.view.target(creator.ed.selected))
 await p.evaluate(()=>creator.view.orbit(.47,.17))
 await snap('brick')
 await p.evaluate(()=>creator.view.home())
 const copySource=(await state()).selected
 await click('Copy')
 const copied=await state()
 assert.equal(copied.n,2)
 assert(!copied.held)
 assert.deepEqual(copied.selected.pos,[copySource.pos[0],copySource.pos[1]+1.2,copySource.pos[2]])
 await waitForCommand(p,9)
 await click('Trash')
 assert.equal((await state()).n,1)
 await waitForCommand(p,21)
 await click('Undo');assert.equal((await state()).n,2)
 await waitForCommand(p,22)
 await click('Redo');assert.equal((await state()).n,1)
 await p.reload({waitUntil:'networkidle'})
 assert.equal((await state()).n,1)
 await p.keyboard.press('?');await click('Opening world')
 await click('Cancel')
 assert.equal((await state()).n,1)
 await p.keyboard.press('?');await click('Opening world')
 await click('OK')
 await switchRocker(p);await p.waitForTimeout(1700)
 await snap('play');console.log(await state())
 await click('Viewpoints')
 await snap('views')
 await click('Driver 1');await snap('driver')
 await click('First person');await snap('first')
 await click('Track');await snap('track')
 await click('Follow')
 await click('User control')
 await p.keyboard.down('ArrowUp');await p.waitForTimeout(630)
 await p.keyboard.up('ArrowUp')
 await p.keyboard.down('ArrowRight');await p.waitForTimeout(420)
 await p.keyboard.up('ArrowRight')
 await p.keyboard.down(' ');await p.waitForTimeout(145);await p.keyboard.up(' ')
 await click('Automatic control')
 await click('Viewpoints')
 await click('Pilot 4')
 await snap('pilot')
 await click('User control')
 await p.keyboard.down('ArrowUp')
 await p.waitForTimeout(330)
 await p.keyboard.up('ArrowUp')
 await click('Viewpoints')
 await click('Standard viewpoint')
 await click('Detonators')
 await snap('explosives')
 assert(await btn('Build / Play').isDisabled())
 await click('Main menu')
 await switchRocker(p)
 await checkSlots()
 await p.keyboard.press('?');await click('Clear world')
 await p.evaluate(()=>{creator.panel.show('toy');creator.panel.first=4;creator.panel.change(7)})
 await click('Minifigures')
 await p.locator('[data-key^="minifig/"]').first().click()
 await preview(515,331)
 await p.mouse.click(515,331)
 await p.evaluate(()=>{creator.view.target(creator.ed.selected);creator.view.orbit(.28,-.1)})
 await click('Action')
 await snap('designer')
 await click('Headgear');await click('Face');await click('Jacket');await click('Walk')
 await snap('dressed')
 await click('Paths');await snap('path')
 await click('Minifigure')
 await click('Sounds');await snap('sound')
 await click('Minifigure')
 await click('Finish design')
 await switchRocker(p)
 await p.waitForTimeout(315)
 assert.equal((await state()).units[0][0],'Walker')
 await switchRocker(p)
 await p.keyboard.press('?');await click('Opening world')
 await click('OK')
 // Click, toggle, drag a preselected piece with Ctrl and join a stack
 // using the original mouse-and-Shift link procedure.
 const [from,to,across] = await p.evaluate(async()=>{
  const {make}=await import('/src/data.js')
  const {ed,view}=creator
  ed.clear()
  const a=make('bricks/00020403_l300100',[70,0,150]),b=make(a.key,[76,0,150]),c=make(a.key,[70,1.2,150])
  const pieces=[a,b,c]
  ed.commit([...ed.model,...pieces],[])
  view.target(pieces)
  view.orbit(0,.29)
  return [[70.5,2.4,150.5],[76.5,1.2,150.5],[76.5,2.4,150.5]].map(v=>Object.values(view.project(v)))
 })
 await p.mouse.click(...from)
 await p.keyboard.down('Control')
 await p.mouse.click(...to)
 assert.equal((await state()).sel.length,2)
 await p.mouse.click(...to)
 assert.equal((await state()).sel.length,1)
 await p.mouse.move(...from)
 await p.mouse.down()
 await p.mouse.move(...across,{steps:10})
 await p.mouse.up()
 await p.keyboard.up('Control')
 assert.deepEqual((await state()).selected.pos,[76,1.2,150])
 await pressCommand(p,'F3')
 await click('Choose')
 await p.mouse.click(...from)
 assert.equal((await state()).sel.length,2)
 await p.keyboard.down('Shift')
 await p.mouse.click(...from)
 await p.mouse.move(...to)
 assert.equal(await p.evaluate(()=>creator.view.pinGroup.children.length),2)
 await snap('pin')
 await p.mouse.click(...to)
 await p.keyboard.up('Shift')
 assert.deepEqual(await p.evaluate(()=>creator.ed.selected.map(b=>b.pos)),[[76,2.4,150],[76,1.2,150]])
 await snap('joined')
 await click('Building instructions')
 await snap('steps')
 assert(await btn('Copy').isDisabled())
 await click('Previous step')
 await click('Previous step')
 assert.equal(await p.evaluate(()=>creator.view.items.size),1)
 await click('Next step')
 assert.equal(await p.evaluate(()=>creator.view.items.size),2)
 await click('Finish instructions')
 assert.equal((await state()).sel.length,2)
 assert.equal((await state()).n,3)
 await btn('Choose').click({button:'right'})
 await snap('advanced')
 await click('Rectangle up')
 assert.equal(await p.evaluate(()=>creator.ed.mode),'above')
 const savedPoint=await p.evaluate(()=>Object.values(creator.view.project([76.5,3.6,150.5])))
 await p.mouse.click(...savedPoint)
 assert.equal((await state()).sel.length,1)
 await p.evaluate(()=>{const {ed}=creator;ed.select(ed.editable[0]);ed.sync()})
 assert.equal((await state()).sel.length,2)
 // Check the shelf and file UI using actual browser downloads and imports.
 await p.evaluate(()=>creator.panel.show('main'))
 await click('My Toy Box')
 await click('Saved worlds');await click('Save')
 await btn('World 1').waitFor()
 await click('Saved models');await click('Save')
 await btn('Model 1').waitFor()
 await snap('shelf')
 await p.reload({waitUntil:'networkidle'})
 await click('My Toy Box')
 await click('World 1')
 // The Shift clicks can hit a stud or the part under it depending
 // on how the browser rounds the fractional projection coordinates.
 // Only persistent part IDs should have reached the stored world.
 assert.deepEqual(await p.evaluate(async()=>{
  const {lib,walk}=await import('/src/data.js')
  const stored=await creator.saves.lookup(creator.panel.saved.world.find(b=>b.name==='World 1'))
  return stored.model.flatMap(b=>{
   const ids=new Set(Array.from(walk(b.definition??lib.roots.get(b.key)),n=>n.id))
   return b.hitIds?.filter(n=>!ids.has(n))||[]
  })
 }),[])
 await p.waitForFunction(()=>!!creator.ed.held?.saved)
 await p.mouse.click(521,330)
 assert.equal((await state()).n,3)
 await click('Saved models');await click('Model 1')
 await p.waitForFunction(()=>creator.ed.held?.group?.length===2)
 assert.equal((await state()).held,2)
 await preview(637,360)
 await p.mouse.click(637,360)
 assert.equal((await state()).n,5)
 const original=await p.evaluate(()=>creator.ed.model.map(x=>x.pos))
 // LoadBrick inserts this pair at the front of the viewer. The editor
 // keeps its append order for Undo and saves in viewer order.
 const expectedOrder=[...original.slice(-2),...original.slice(0,-2)]
 assert.deepEqual(await p.evaluate(()=>creator.ed.savedPieces.map(x=>x.pos)),expectedOrder)
 const backupCamera=await p.evaluate(()=>{creator.view.orbit(.32,-.14);return creator.view.snapshot()})
 for(const name of ['World (.lca)','Selection (.lca)','Browser backup (.json)']){
  await p.keyboard.press('?');await click('Save to file')
  const ready=p.waitForEvent('download')
  await click(name)
  const file=await ready
  await file.saveAs('analysis/'+file.suggestedFilename())
 }
 const open=async path=>{
  await p.keyboard.press('?')
  const ready=p.waitForEvent('filechooser')
  await click('Open file')
  await (await ready).setFiles(path)
 }
 await p.keyboard.press('?');await click('Clear world')
 await open('analysis/Creator-world.lca')
 await click('Cancel')
 assert.equal((await state()).n,0)
 await pressCommand(p,'F3')
 assert.deepEqual(await p.evaluate(()=>creator.ed.model.map(x=>x.pos)),original)
 await pressCommand(p,'F4')
 await open('analysis/Creator-world.lca')
 await click('OK')
 await p.waitForFunction(()=>creator.ed.editable.length===5)
 assert.deepEqual(await p.evaluate(()=>[creator.ed.history.length,creator.ed.future.length,creator.ed.dirty]),[0,0,false])
 const restored=await p.evaluate(()=>creator.ed.model.map(x=>x.pos))
 assert.deepEqual(restored,expectedOrder)
 await open('analysis/Creator-model.lca')
 await p.waitForFunction(()=>creator.ed.held?.group?.length===2)
 await p.keyboard.press('Escape')
 await p.keyboard.press('?');await click('Clear world')
 await open('analysis/Creator.json')
 await click('OK')
 await p.waitForFunction(()=>creator.ed.editable.length===5)
 assert.deepEqual(await p.evaluate(()=>creator.view.snapshot()),backupCamera)
 await open('analysis/game/content/world/world_003.lca')
 await p.waitForFunction(()=>creator.ed.model.length===131)
 await snap('native-world')

 await click('Choose')
 await p.keyboard.press('?');await click('Opening world')
 // The editor runs the same SCL path display routines as the original.
 await p.evaluate(()=>{const {ed,panel}=creator
   ed.select(ed.model.find(b=>b.key==='start#28.14'));ed.sync()
   if(panel.actionItem||creator.guides.layer.children.length!==2)throw Error('Group property selection')
   ed.mode='single'
   ed.select(ed.model.find(b=>b.key==='start#28.14'));ed.sync()
   panel.show('properties');creator.designer.open('path')
 })
 assert.equal(await p.evaluate(()=>creator.guides.layer.children.length),2)
 await snap('oval')
 await click('Figure eight')
 await snap('eight')
 await click('Follow roads')
 assert.equal(await p.evaluate(()=>creator.guides.layer.children.length),0)
 await click('Minifigure')
 await click('Finish design')
 await p.evaluate(async()=>{
  const {make}=await import('/src/data.js')
  const {ed,view,panel}=creator
  ed.clear()
  const b=make('action/400_040403_l9260',[70,1,140])
  ed.commit([...ed.model,b],[b.id]);view.target([b]);view.orbit(.31,.37)
  panel.show('properties')
 })
 await click('Flap')
 assert.equal(await p.evaluate(()=>creator.guides.layer.children.length),1)
 await snap('hinge')
 await click('Spin')
 await snap('spin')
 await click('Finish action')
 assert.equal(await p.evaluate(()=>creator.guides.layer.children.length),0)
 // Exercise the actual controls. Target a cab through its projected
 // windscreen and verify that the entire connected assembly is framed.
 const target=await p.evaluate(async()=>{
  const {make,expand,bounds,center}=await import('/src/data.js')
  const {ed,view,panel}=creator
  ed.clear()
  const parts=expand(make('models/6327-turbo truck and trailer',[72,0,146]))
  ed.commit(parts,[]);panel.show('main')
  view.target(parts);view.orbit(.33,.21)
  const {mid,size}=bounds(parts)
  return {point:Object.values(view.project(center(parts[16]))),mid,dist:Math.hypot(...size)}
 })
 await click('Target')
 await p.mouse.click(...target.point)
 const still=()=>p.waitForFunction(()=>!creator.view.navigator)
 const camera=()=>p.evaluate(()=>creator.view.snapshot())
 await still()
 const framed=await camera()
 assert(Math.abs(framed.range-target.dist)<.07,JSON.stringify({framed,target}))
 assert(framed.focus.every((v,i)=>Math.abs(v-target.mid[i])<.07))
 await snap('trailer')
 // A new selection must leave the orbit centre targeted on the cab.
 const selectedOffset=await p.evaluate(async()=>{
  const {center}=await import('/src/data.js')
  const {ed,view}=creator
  ed.select(ed.model[0]);ed.sync()
  return Math.hypot(...center(ed.selected[0]).map((v,i)=>v-view.focus[i]))
 })
 assert(selectedOffset>1)
 await click('Examine');await still()
 const cw=await camera()
 assert(cw.focus.every((v,i)=>Math.abs(v-framed.focus[i])<.1))
 assert(Math.abs(Math.sin(cw.azimuth-framed.azimuth)+Math.SQRT1_2)<.002)
 await btn('Examine').click({button:'right'});await still()
 assert(Math.cos((await camera()).azimuth-framed.azimuth)>.999)
 await click('Zoom in');await still()
 assert((await camera()).range<framed.range)
 assert((await camera()).focus.every((v,i)=>Math.abs(v-framed.focus[i])<.1))
 await click('Zoom out');await still()
 await click('Move left');await still()
 const left=await camera()
 await click('Move right');await still()
 assert((await camera()).focus[0]>left.focus[0])
 await click('Move up');await still()
 const high=await camera()
 await click('Move down');await still()
 assert((await camera()).focus[1]<high.focus[1])
 await click('Home view');await still()
 assert(Math.abs((await camera()).range-125)<.1)
 await switchRocker(p)
 await p.evaluate(()=>{
  const {play}=creator
  const rt=play.units[0].runtime
  cancelAnimationFrame(play.frame)
  rt.clicked=true
  const view=play.view
  const draw=view.draw;view.draw=()=>{}
  play.paused=false
  try{
   for(let i=0;i<360;i++){
    play.tick(play.last+play.frameMs)
    cancelAnimationFrame(play.frame)
    const [a,b]=rt.chassis.sections
    if(Math.abs(Math.sin((a.rot[1]-b.rot[1])*Math.PI/180))>.65)break
   }
  }finally{play.paused=true;view.draw=draw}
  view.focus=[...rt.actor.pos];view.range=33;view.orbit(.6,.32);view.draw()
 })
 await snap('coupling')
 const moving=await p.evaluate(async()=>{
  const {playStructureBox}=await import('/src/play-target.js')
  const {view,play}=creator
  const v=view.camera.position.clone()
  const solids=play.units[0].runtime.solids
  const largest=solids.map(s=>s.current.bounds).sort((a,b)=>b.getSize(v).length()-a.getSize(v).length())[0]
  const point=Object.values(view.project(largest.getCenter(v).toArray())).map(Math.floor)
  // The truck's collision hull identifies a point we can click. SCL 936
  // frames the connected CAD bodies with StrucDim (tested independently
  // against the original routine in play-target-check.mjs).
  const hit=view.aimAt({clientX:point[0],clientY:point[1]},play)
  const {min,size}=playStructureBox(play,play.poses.get(hit.brick.id),hit.info?.node)
  return {point,mid:min.map((x,i)=>x+size[i]/2),dist:Math.hypot(...size)}
 })
 await click('Target')
 await p.waitForFunction(()=>document.querySelector('[aria-label="Target"] img').src.includes('TARGET-ON'))
 await p.mouse.move(...moving.point)
 assert.match(await p.locator('#world').evaluate(c=>getComputedStyle(c).cursor),/target274\.png.*15 15/)
 await p.mouse.click(...moving.point)
 // After a moving target is picked, navigation resumes only during
 // Play's script pass, at object 936. Advance the whole simulation
 // from the paused coupling pose, including the two truck sections.
 const elapsed=await p.evaluate(()=>{
  const {play,view}=creator
  let frames=0
  play.paused=false
  try{
   while(view.navigator&&frames<100){
    play.tick(play.last+play.frameMs)
    cancelAnimationFrame(play.frame)
    ++frames
   }
  }finally{play.paused=true}
  return frames
 })
 assert(elapsed>0&&elapsed<100,'Moving target travel took '+elapsed+' frames')
 await still()
 const stopped=await camera()
 assert(stopped.focus.every((v,i)=>Math.abs(v-moving.mid[i])<.1),JSON.stringify({stopped,moving}))
 assert(Math.abs(stopped.range-moving.dist)<.1)
 await snap('moving-target')
 await switchRocker(p)
 }
 assert.deepEqual(errors,[])
 console.log('Passed')
}finally{await browser.close();await server.close()}
}
