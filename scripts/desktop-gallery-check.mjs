import {quietPage} from './quiet-page.mjs'
import assert from 'node:assert/strict'
import {pathToFileURL} from 'node:url'
import {resolve} from 'node:path'

export async function checkGallery(browser){
 const engine=browser.browserType().name()
 const page=await quietPage(browser,{viewport:{width:1330,height:900}})
 page.setDefaultTimeout(6500)
 const errors=[]
 page.on('pageerror',e=>{errors.push(e.message);console.error(e.message)})
 page.on('request',r=>{if(!r.url().startsWith('file:'))errors.push(r.url())})
 const open=async id=>{
  await page.goto(pathToFileURL(resolve('analysis/comparison.html')).href+(id?'#'+id:''))
  await ready(id||'800-32/build')
 }
 const ready=(id,b='Chromium')=>page.waitForSelector('#frame[data-loaded="'+id+'/'+b+'"]').catch(async e=>{
  console.error(await page.evaluate(()=>[location.hash,document.querySelector('#result').textContent,
   document.querySelector('#frame').dataset.loaded,document.querySelector('#size').value,
   ...[...document.querySelectorAll('img')].map(i=>[i.src,i.complete,i.naturalWidth])]))
  throw e
 })
 const box=()=>page.locator('#frame').boundingBox()
 await open()
 assert.match(await page.innerText('#result'),/Full screen · 480,000 pixels matched/)
 assert.equal(await page.locator('#scenes [aria-current]').count(),1)
 if(engine==='chromium')await page.screenshot({path:'analysis/frames/comparison.png'})
 await page.click('#next')
 await ready('800-32/toy')
 await page.keyboard.press('ArrowLeft')
 await ready('800-32/build')
 const bounds=await box()
 await page.mouse.move(bounds.x+bounds.width/2,bounds.y+90)
 await page.mouse.down()
 await page.mouse.move(bounds.x+bounds.width*.75,bounds.y+145)
 await page.mouse.up()
 assert.equal(await page.getAttribute('#split','aria-valuenow'),'75')
 await page.focus('#split')
 await page.keyboard.press('ArrowRight')
 assert.equal(await page.getAttribute('#split','aria-valuenow'),'77')
 await page.click('[data-mode="windows"]:is(button)')
 assert.equal(await page.isVisible('#browser'),false)
 await page.click('#modes [data-mode="web"]')
 assert.equal(await page.isVisible('#guest'),false)
 await page.click('#modes [data-mode="split"]')
 await page.selectOption('#scope','panel')
 await ready('800-16/monitors')
 assert.match(await page.innerText('#result'),/Controls only · 311,850 pixels matched/)
 assert.ok(await page.isVisible('#exclude'))
 const timedRun=async (source,target,changed,browser)=>{
  assert.match(await page.innerText('#tip'),changed?/different instrument readings/:/identical controls/)
  assert.equal(await page.locator('#tip a').getAttribute('href'),'#'+target)
  await page.click('#tip a')
  await ready(target,browser)
  assert.equal(await page.isVisible('#exclude'),false)
  assert.equal(await page.locator('#tip a').count(),0)
  assert.equal(await page.inputValue('#scope'),'')
  assert.match(await page.innerText('#result'),/Full screen/)
  await page.goBack()
  await ready(source,browser)
  assert.ok(await page.isVisible('#exclude'))
 }
 await timedRun('800-16/monitors','800-clockfocus800/153',false)
 await page.selectOption('#scope','panel')
 await page.selectOption('#size','1024')
 await ready('1024-16/monitors')
 for(const name of ['WebKit','Firefox']){
  await page.selectOption('#engine',name)
  await ready('1024-16/monitors',name)
  assert.match(await page.getAttribute('#port','href'),new RegExp('/'+name.toLowerCase()+'/'))
 }
 await page.selectOption('#scope','')
 await page.fill('#search','flight 217')
 await ready('1024-fuse/flight-217','Firefox')
 assert.equal(await page.locator('#scenes a').count(),2)
 await page.fill('#search','timed explosion flight 217')
 await ready('1024-fuse/flight-217','Firefox')
 assert.equal(await page.isVisible('#exclude'),false)
 assert.equal(await page.locator('#scenes a').count(),1)
 await page.fill('#search','no such frame')
 assert.ok(await page.isDisabled('#next'))
 await page.fill('#search','')
 await page.click('a[data-profile="1024-camera"]')
 await ready('1024-camera/open','Firefox')
 await page.click('#about')
 await page.waitForSelector('dialog[open]')
 await page.keyboard.press('Escape')
 await page.waitForSelector('dialog',{state:'hidden'})
 await page.selectOption('#size','')
 await page.fill('#search','six live cameras 145')
 await ready('1024-clockmirrors/145','Firefox')
 assert.match(await page.innerText('#result'),/Full screen · 786,432 pixels matched/)
 await page.fill('#search','zoom and pan after a crash 198')
 await ready('1024-focusclock1024/198','Firefox')
 await page.fill('#search','zoom and pan in 16 bit colour 160')
 await ready('1024-clockfocus16/160','Firefox')
 await page.fill('#search','switching the beacon 274')
 await ready('1024-lampglass/274','Firefox')
 await page.fill('#search','changing seats large layout 397')
 await ready('1024-cabinmix1024/397','Firefox')
 await page.fill('#search','track the pilot and walker large layout 261')
 await ready('1024-cabintrack1024/261','Firefox')
 await page.fill('#search','track the pilot and walker small layout 275')
 await ready('800-cabintrack800/275','Firefox')
 await page.fill('#search','driving after a crash 276')
 await ready('1024-clockdash1024/276','Firefox')
 await page.fill('#search','returning to standard 387')
 await ready('1024-clockdash1024/387','Firefox')
 await page.fill('#search','trainer advanced selection and explosions blast 78')
 await ready('1024-linkclass/blast-78','Firefox')
 await page.fill('#search','trainer navigation and cameras movie zoom')
 await ready('1024-moveclass/movie-zoom','Firefox')
 assert.match(await page.innerText('#result'),/Full screen · 786,432 pixels matched/)
 await page.fill('#search','driving controls reverse')
 await ready('800-dash/reverse','Firefox')
 assert.match(await page.innerText('#result'),/Controls only · 311,850 pixels matched/)
 await timedRun('800-dash/reverse','800-clockdash/266',true,'Firefox')
 await page.fill('#search','manual and automatic 194')
 await ready('800-clockdash/194','Firefox')
 await page.fill('#search','crash on the road 151')
 await ready('800-sortchopper/151','Firefox')
 for(const [name,id,width=800]of [
  ['dragging across lights both','sweep/both'],
  ['both mouse buttons left again','chords/left-again'],
  ['turning with two buttons door opens','turn/door-opens'],
  ['drawer timing fast pass','tap/fast-pass'],
  ['bending two palms second bend','palms/second-bend'],
  ['starting the car driver and wheels 212','ignition3/212'],
  ['overlapping shortcuts turn and colour resume','key-overlap/resume'],
  ['overlapping shortcuts undo and redo both','key-modifiers/both'],
  ['two button drag changing height pull right','stackbuttons/pull-right'],
  ['stud guides moving with shift hover low','stackshift/hover-low'],
  ['stud joins holding both buttons right add','stacklock/right-add'],
  ['last build pixel 159','rockclock800/159'],
  ['selecting the driver saved world 206','cabinclock800/206'],
  ['changing seats driver pilot 297','cabinmix800/297'],
  ['changing seats driver pilot 391','cabinmix800/391'],
  ['mouse camera middle button anchor','mouse-camera/anchor'],
  ['mouse camera cross the border restored','mouse-edge/restored'],
  ['trainer driving and daylight sunset 4','roadclass/sunset-4'],
  ['trainer editing a minifigure legs','dressclass/legs'],
  ['trainer choosing and editing select group','chooseclass/select-group'],
  ['trainer building a world choose model','firstbuild/choose-model'],
  ['steering and braking 320','steerroad/320'],
  ['five saves and four world changes card5','swaps/card5'],
  ['target world save and reopen restored','aimsave/restored'],
  ['toy box truck collision and chain reaction 189','neighbour1/189'],
  ['toy box flying cargo and wheels 193','neighbour1order/193'],
  ['toy box overlapping blasts on the highway 194','neighbour1sort/194'],
  ['toy box return during ignition 177','neighbour1before/177'],
  ['toy box new jobs for older figures 204','legacyroles/204'],
  ['toy box return with cargo in flight 192','neighbour1early/192'],
  ['toy box return after landing build','neighbour1return/build'],
  ['toy box reopen the crash and drive again 281','neighbour1reload/281'],
  ['toy box remote aircraft over loose parts 204','neighbour2/204'],
  ['toy box three drivers on winding roads 204','neighbour3/204'],
  ['toy box traffic on the test track 204','neighbour4/204'],
  ['toy box flashing beacons by the garage 204','neighbour5/204'],
  ['toy box town with the striped tower 204','neighbour6/204'],
  ['target world four catapult launches 193','bullseye/193'],
  ['target world aiming the rotating catapult 278','bullseyehi/278',1024],
  ['six drags along the firing line 273','bullseyetrack/273',1024],
  ['flying pieces after a direct hit 211','bullseyeflight/211',1024],
  ['every bounce and landing 216','bullseyelanding/216',1024],
  ['when 62 pieces take flight 211','bullseyepool/211',1024],
  ['catapults two shots land together 222','salvolo/222'],
  ['catapults two shots land separately 215','salvohi/215',1024],
  ['remote control car without a driver 281','radioroad/281'],
  ['home and wizard steering 280','steeringclock/280'],
  ['mouse presses and confirmations replace','extra-buttons/replace'],
  ['shortcuts while targeting redo','target-keys/redo'],
  ['repeated target clicks escape','target-repeat/escape'],
  ['button edges undo-last','edges/undo-last'],
  ['examine another control 03 clockwise target','examkeys/03-clockwise-target'],
  ['target hold and release left flash','targetbuttons/hold-left-flash'],
  ['target leave viewer first exit','targetedge/first-exit'],
  ['right click editing again','right-edits/again'],
  ['right click menus models','right-menu/models'],
  ['advanced choose buttons colour','advanced/colour'],
  ['hidden cd version panel blank','version/blank'],
  ['changing direction during a move resume','key-change/resume'],
  ['colour while lifting together','key-paint/together'],
  ['turning during a move turned','key-motion/turned'],
  ['800 overlapping shortcuts copy and delete undo last','key-priority/undo-last'],
  ['keyboard in building instructions escape','instruction-keys/escape'],
  ['800 cupboards and drawers turn 6','cabinets/turn-6'],
  ['800 mixed catalogue set 01 starting angles opened','display0/opened'],
  ['800 mixed catalogue set 07 turned 90 saved','display16/saved'],
  ['800 mixed catalogue set 10 turned 270 home','display39/home'],
  ['800 mixed catalogue set 03 return from play build','displayplay2/build'],
  ['800 mixed catalogue set 07 turned 90 return from play saved','displayplay16/saved'],
  ['800 forklift turning camera saved 2','springangles/saved-2'],
  ['800 mixed catalogue set 06 turned 90 second','display15/second'],
  ['800 repaint revolving door model saved','painted/model-saved'],
  ['800 repaint revolving door world saved','painted/world-saved'],
  ['800 door detail earlier camera step turn 7','cabinet-early/turn-7'],
  ['800 van and helicopter together drag','pairride/drag'],
  ['800 rotate two vehicles return','pairturn/return'],
  ['800 helicopter both vehicles third','pairmodel/third'],
  ['800 save a brick fourth','solomodel/fourth'],
  ['800 delete the lower brick rest3','copytrash/rest3'],
  ['800 copy after undo and replace writing before','copybranch/writing-before'],
  ['1024 delete the last brick after','deleteafter/after',1024],
  ['charge through a monitor pressed','monitor-hit/pressed'],
  ['empty seat after impact 149','clockpilot/149'],['two cars collide 134','clockrotor/134'],
  ['following a crash 168','clockflight/168'],['through the windscreen 156','clockheli/156']
 ]){
  await page.fill('#search',name)
  await ready(width+'-'+id,'Firefox')
  const pixels=width===800?'480,000':'786,432'
  assert.equal(await page.innerText('#result'),'Full screen · '+pixels+' pixels matched')
 }
 await page.fill('#search','remote control aircraft without a pilot 278')
 await ready('1024-radioflight/278','Firefox')
 await page.fill('#search','two crashes 150')
 await ready('800-clocksites/150','Firefox')
 assert.equal(await page.isVisible('#exclude'),false)
 await page.setViewportSize({width:375,height:740})
 await page.goto(pathToFileURL(resolve('analysis/comparison.html')).href+'#800-32/monitors')
 await ready('800-32/monitors','Firefox')
 assert.ok(await page.evaluate(()=>document.body.scrollWidth<=innerWidth))
 assert.ok((await box()).width>=340)
 if(engine==='chromium')await page.screenshot({path:'analysis/frames/comparison-mobile.png'})
 await timedRun('800-32/monitors','800-focusclock32/153',false,'Firefox')
 await page.goto(pathToFileURL(resolve('analysis/comparison.html')).href+'#1024-cabin/pilot-track')
 await ready('1024-cabin/pilot-track','Firefox')
 await timedRun('1024-cabin/pilot-track','1024-cabintrack1024/230',true,'Firefox')
 assert.ok(await page.evaluate(()=>document.body.scrollWidth<=innerWidth))
 assert.deepEqual(errors,[])
 console.log('Offline comparison passed on',engine)
}
