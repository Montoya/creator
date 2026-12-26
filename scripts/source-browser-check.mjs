import {checkScriptLinks} from './script-links-check.mjs'
import {quietPage} from './quiet-page.mjs'
import assert from 'node:assert/strict'
import {pathToFileURL} from 'node:url'
import {resolve} from 'node:path'
import {readFile} from 'node:fs/promises'

export async function sourceBrowser(browser){
  const page=await quietPage(browser,{viewport:{width:1340,height:780}})
  const errors=[]
  page.on('pageerror',e=>errors.push(e.message))
  page.on('request',r=>{if(!r.url().startsWith('file:'))errors.push(r.url())})
  page.setDefaultTimeout(12000)
  const path=resolve('analysis/decompiled/index.html')
  const coverage=JSON.parse(await readFile(resolve('analysis/decompiled/coverage.json'),'utf8'))
  assert.deepEqual(coverage.unresolved,[])
  const ready=key=>page.waitForFunction(k=>document.body.dataset.current===k,key)
  const href=key=>'#refs [data-id="'+key+'"]'
  await page.goto(pathToFileURL(path).href)
  await ready('legocad.dll/10004250')
  assert.match(await page.innerText('#code'),/ApplyHingeRotation/)
  if(browser.browserType().name()==='chromium')await page.screenshot({path:'analysis/frames/source-browser.png'})
  await page.click('#tabs button:text-is("Assembly")')
  assert.match(await page.innerText('#code'),/10004250/)
  await page.click(href('scl/004_913_SCL_Master_Controller'))
  await ready('scl/004_913_SCL_Master_Controller')
  await page.click('#tabs button:text-is("Ported blocks")')
  assert.match(await page.innerText('#code'),/manualHinge/)
  await page.click(href('port/hinges'))
  await ready('port/hinges')
  assert.match(await page.innerText('#code'),/class Hinges/)
  await page.goBack()
  await ready('scl/004_913_SCL_Master_Controller')
  await page.keyboard.press('/')
  assert.equal(await page.evaluate(()=>document.activeElement.id),'query')
  await page.keyboard.type('0x0055aac0')
  await page.keyboard.press('ArrowDown')
  await page.keyboard.press('Enter')
  await ready('vb/frmButsEd.Form_Load')
  await page.click(href('creator.exe/0055aac0'))
  await ready('creator.exe/0055aac0')
  await page.click('#tabs button:text-is("Assembly")')
  assert.match(await page.innerText('#code'),/0055aac0/)
  await page.evaluate(()=>location.hash='ss3dlego.ocx/100044c0')
  await ready('ss3dlego.ocx/100044c0')
  assert.match(await page.innerText('#code'),/ChooseTemporaryFilename/)
  await page.click('#tabs button:text-is("Pointers")')
  assert.match(await page.innerText('#code'),/10009174 → 100044c0/)
  await page.evaluate(()=>location.hash='grmix.dev/1000d460')
  await ready('grmix.dev/1000d460')
  await page.click(href('grmix.dev/100181f0'))
  await ready('grmix.dev/100181f0')
  assert.match(await page.innerText('#code'),/RasterizeSpan_100181f0/)
  await page.click('#tabs button:text-is("Pointers")')
  assert.match(await page.innerText('#code'),/1000e109 → 100181f0/)
  await page.click(href('port/scanlines'))
  await ready('port/scanlines')
  await page.evaluate(()=>location.hash='ss3dlego.exe/00460cb0')
  await ready('ss3dlego.exe/00460cb0')
  await page.click(href('ss3dlego.exe/004604d0'))
  await ready('ss3dlego.exe/004604d0')
  assert.match(await page.innerText('#code'),/CompareShapeRecords/)
  await page.click(href('port/data'))
  await ready('port/data')
  for(const [key,label,source,method]of [
   ['ss3dlego.exe/00460cb0','MergeImportedShapes','shelf','shelfPieces'],
   ['ss3dlego.exe/0045a410','ExportViewerFile','lca','writeLca'],
   ['ss3dlego.exe/0045bff0','ImportViewerFile','handles','loadWorldSlots'],
   ['ss3dlego.exe/0045e980','ImportObjects','lca','sceneFromLca'],
   ['legocad.dll/10002310','AppendFragment','debris','class FragmentPool'],
   ['legocad.dll/10001830','UpdateFragmentSound','detonators','flightSound()'],
   ['legocad.dll/10008310','FindLinkedBody','guides','routeTargets'],
   ['ss3dlego.exe/00446300','GetCursorSurface','view','hitList'],
   ['ss3dlego.exe/0047f300','QueueViewerCommand','pointer','BuildPointer'],
   ['ss3dlego.exe/0048ca80','ConsumeCursorTriggers','editor','consumeRight']
  ]){
   await page.evaluate(id=>location.hash=id,key)
   await ready(key)
   const code=await page.innerText('#code')
   assert(code.includes(label))
   if(label==='ImportViewerFile'){
    assert.match(code,/NextObjectHandle/)
    assert.match(code,/ObjectAttributeLimits/)
    assert.match(code,/0x7fbc/)
   }
   await page.click(href('port/'+source))
   await ready('port/'+source)
   assert((await page.innerText('#code')).includes(method))
  }
  for(const [offset,opcode,label]of [
   ['1740','0042b5b3','SCL_368_sound'],['17a0','0042ba97','SCL_754_setloop'],
   ['17d0','0042b935','SCL_369_modvol'],['1800','0042ba13','SCL_371_modpitch'],
   ['2380','004290c2','SCL_157_vrtime']
  ]){
   const src='legocad.dll/1000'+offset,dst='ss3dlego.exe/'+opcode
   await page.evaluate(id=>location.hash=id,src)
   await ready(src)
   await page.click(href(dst))
   await ready(dst)
   assert((await page.innerText('#code')).includes(label))
  }
  await page.evaluate(()=>location.hash='ss3dlego.ocx/10004610')
  await ready('ss3dlego.ocx/10004610')
  assert.match(await page.innerText('#code'),/StartViewerProcess/)
  await page.evaluate(()=>location.hash='vb/Module.sub_5ADEA0')
  await ready('vb/Module.sub_5ADEA0')
  for(const key of ['JUGGLER.ShowForm','frmstartFOEXE.Form_Load','frmstartFOEXE.Movie_ExtendedModeChange','Module.sub_4B8370','JUGGLER.Iscompleted_Get','frmTimer.tmr_elapsedtime_Timer']){
    const id='vb/'+key
    await page.locator(href(id)).first().click()
    await ready(id)
    if(key==='frmstartFOEXE.Form_Load')assert.match(await page.innerText('#code'),/Movie\.Filename .*ident\.avi/)
  }
  assert.match(await page.innerText('#code'),/Opening\.Iscompleted/)
  assert.equal(coverage.counts.vbPortLinks,267)
  assert.equal(coverage.counts.vbPortNotes,10)
  for(const [id,method,file]of [
   ['dsound.dev/10002600','EditOrQueryVoice','audio'],
   ['dsound.dev/10002200','EffectPitch','mixer'],
   ['vis.dev/10003976','ReadMouseMovement','mouse-camera']
  ]){
   await page.evaluate(id=>location.hash=id,id)
   await ready(id)
   assert.ok((await page.innerText('#code')).includes(method))
   await page.locator(href('port/'+file)).first().click()
   await ready('port/'+file)
  }
  for(const [name,pattern]of [['frmViz.unknown_13',/500 ms/],['ClsMemorySnapshot.Refresh',/GlobalMemoryStatus/],['Module.sub_5AC310',/registry/]]){
   await page.evaluate(k=>location.hash='vb/'+k,name)
   await ready('vb/'+name)
   await page.click('#tabs button:text-is("Port notes")')
   assert.match(await page.innerText('#code'),pattern)
  }
  await page.evaluate(()=>location.hash='vb/frmWiz.wizardtimer_Timer')
  await ready('vb/frmWiz.wizardtimer_Timer')
  assert.match(await page.innerText('#code'),/t30\(0\) = 1/)
  assert.match(await page.innerText('#code'),/Low32OfDouble\(Val\(frmWiz.Wizard.Tag\)\)/)
  await page.locator(href('port/wizard')).first().click()
  await ready('port/wizard')
  assert.match(await page.innerText('#code'),/class WizardTimer/)
  await page.locator(href('vb/Module.sub_5B0550')).first().click()
  await ready('vb/Module.sub_5B0550')
  assert.match(await page.innerText('#code'),/WizardSound = frmSound.Audio.CreateSound/)
  await page.locator(href('port/help')).first().click()
  await ready('port/help')
  assert.equal(coverage.counts.activeX,111)
  assert.equal(coverage.counts.viewerMessages,20)
  assert.ok(coverage.counts.dispatchSites>=270)
  for(const [source,control,pattern]of [
    ['frmstartFOEXE.Form_Load','mciwndx.ocx/10003260',/SetFilename/],
    ['frmButsEd.But_buildinstr_Click','tegods.ocx/100030b0',/StopAllSounds/],
    ['frmButsEd.tmr_rotate_Timer','ss3dlego.ocx/100039e0',/SetMarker/],
  ]){
    await page.evaluate(k=>location.hash='vb/'+k,source)
    await ready('vb/'+source)
    await page.locator(href(control)).first().click()
    await ready(control)
    assert.match(await page.innerText('#code'),pattern)
    await page.click('#tabs button:text-is("VB5 sites")')
    assert.ok((await page.innerText('#code')).includes(source))
  }
  await page.locator(href('ss3dlego.exe/00488d60')).first().click()
  await ready('ss3dlego.exe/00488d60')
  assert.match(await page.innerText('#code'),/OnSetMarker/)
  await page.locator(href('port/commands')).first().click()
  await ready('port/commands')
  const variants=Object.entries(coverage.matches).filter(([,match])=>match.template)
  assert.equal(variants.length,14)
  assert.equal(variants.filter(([,m])=>m.initial.length).length,8)
  assert.equal(variants.filter(([,m])=>m.operands.length).length,6)
  for(const [name,m] of variants){
    assert.ok(m.operands.every(([,operation])=>operation==='#'))
    assert.ok(coverage.matches[m.template].names.includes(m.names[0]))
    const id='scl/'+name
    await page.evaluate(k=>location.hash=k,id)
    await ready(id)
    await page.click('#tabs button:text-is("Runtime differences")')
    const code=await page.innerText('#code')
    for(const [offset,,cd,shared] of m.operands){
      assert.ok(code.includes(String(offset).padStart(5,'0')))
      assert.ok(code.includes(JSON.stringify(cd)+' → '+JSON.stringify(shared)))
    }
    for(const [,field,cd,shared] of m.initial){
      const line=code.split('\n').find(line=>line.trim().split(/\s+/)[1]===field)
      assert.ok(line,name+' '+field)
      assert.deepEqual(line.slice(line.indexOf('[')).split(' → ').map(s=>JSON.parse(s)),[cd,shared])
    }
    if(name.startsWith('134_'))assert.match(code,/00203 +# +\[2045\] → \[7\]/)
    await page.locator(href('scl/'+m.template)).first().click()
    await ready('scl/'+m.template)
    assert.ok(await page.locator(href(id)).count())
  }
  // Follow a control from its event table to the native receiver.
  // Keep the original method IDs even where the compiler omitted names.
  assert.deepEqual([coverage.counts.forms,coverage.counts.formEvents,coverage.counts.formMethods,
    coverage.counts.formCallSites,coverage.counts.formControls,coverage.counts.formPositions,
    coverage.counts.unnamed,coverage.counts.unnamedCalled],[19,210,29,133,322,233,11,5])
  await page.selectOption('#group','forms')
  await page.fill('#query','frmViz')
  await page.locator('#results a').click()
  await ready('forms/frmViz')
  assert.match(await page.innerText('#code'),/frmViz\.console_MouseMove/)
  const procedure=name=>page.locator('#code a[href="#vb/'+name+'"]').first().click()
  await procedure('frmViz.console_MouseMove')
  await ready('vb/frmViz.console_MouseMove')
  await procedure('frmViz.unknown_33')
  await ready('vb/frmViz.unknown_33')
  await page.click('#tabs button:text-is("Form binding")')
  assert.match(await page.innerText('#code'),/offset 0x800/)
  assert.match(await page.innerText('#code'),/005d677a  frmViz\.console_MouseMove/)
  await procedure('frmViz.console_MouseMove')
  await ready('vb/frmViz.console_MouseMove')
  await page.click('#tabs button:text-is("Form binding")')
  assert.match(await page.innerText('#code'),/Console · PictureBox/)
  await page.click(href('forms/frmViz'))
  await ready('forms/frmViz')
  await page.click('#tabs button:text-is("Positions")')
  assert.match(await page.innerText('#code'),/Console\s+218\s+411\s+73\s+77/)
  await page.click('#tabs button:text-is("Helpers")')
  await procedure('frmViz.unknown_13')
  await ready('vb/frmViz.unknown_13')
  await page.click('#tabs button:text-is("Form binding")')
  assert.match(await page.innerText('#code'),/No caller identified/)
  // The version panel is a hidden Frame in Warepane. Its controls
  // keep the unscaled frame offset at 800 pixels.
  await page.evaluate(()=>location.hash='forms/frmPDAEditmain')
  await ready('forms/frmPDAEditmain')
  await page.click('#tabs button:text-is("Positions")')
  assert.match(await page.innerText('#code'),/legomedia\s+55\s+15\s+280\s+426\s+55\s+15\s+280\s+426/)
  await page.click('#tabs button:text-is("Events")')
  await procedure('frmPDAEditmain.But_Topicscroll_MouseDown')
  await ready('vb/frmPDAEditmain.But_Topicscroll_MouseDown')
  assert.match(await page.innerText('#code'),/Shift = 1/)
  await page.locator(href('port/version-panel')).first().click()
  await ready('port/version-panel')
  assert.match(await page.innerText('#code'),/showVersion/)

  // VB statements link to the same storage locations as the assembly.
  assert.equal(coverage.counts.variables,100)
  await page.selectOption('#group','globals')
  await page.fill('#query','I0006.wav')
  await page.locator('#results a').click()
  await ready('globals/005e0388')
  assert.match(await page.innerText('#code'),/Sound_I0006 = frmButsounds.Butsnder.CreateSound/)
  await page.click('#tabs button:text-is("Assembly")')
  assert.match(await page.innerText('#code'),/mov edx, 0x5e0388/)
  await page.locator(href('vb/frmButsEd.Gotowebbutton_Click')).first().click()
  await ready('vb/frmButsEd.Gotowebbutton_Click')
  assert.match(await page.innerText('#code'),/frmError.Show\(Empty\)/)
  await page.locator('#code a:text-is("LastToolbarHover")').count().then(n=>assert.equal(n,0))
  await page.locator('#code a:text-is("Sound_I0006")').click()
  await ready('globals/005e0388')
  await page.fill('#query','g_5E01B0')
  await page.locator('#results a').click()
  await ready('globals/005e01b0')
  assert.match(await page.innerText('#code'),/DesktopTop = CLng/)
  // Display and follow the actual VB5 resource operands. Exercise
  // both layouts and a context chosen from the minifigure form table.
  const {pictures,bitmaps,pictureSites,linkedPictures,messages,helpTopics,linkedTopics}=coverage.counts
  assert.deepEqual([pictures,bitmaps,pictureSites,linkedPictures,messages,helpTopics,linkedTopics],
    [731,727,562,700,13,101,101])
  const sourceLink=async target=>{
    await page.locator('#code a[href="#'+target+'"]').first().click()
    await ready(target)
  }
  const {fields,fieldUses,fieldStatements,fieldOperands,fieldAccessors,fieldArrays}=coverage.counts
  assert.deepEqual([fields,fieldUses,fieldOperands,fieldAccessors,fieldArrays],[81,76,519,41,6])
  assert.ok(fieldStatements>=676)
  await page.selectOption('#group','members')
  await page.fill('#query','torso arm')
  await page.locator('#results a').click()
  await ready('members/frmMinifig.field_58')
  assert.match(await page.innerText('#code'),/BODY TEXTURE.*Left\(Me\.field_58/)
  await page.click('#tabs button:text-is("Storage")')
  assert.match(await page.innerText('#code'),/String\(0 To 40\)/)
  await page.click(href('vb/frmMinifig.But_minifig_form_Click'))
  await ready('vb/frmMinifig.But_minifig_form_Click')
  await sourceLink('members/frmViz.field_A8')
  await page.click('#tabs button:text-is("Storage")')
  assert.match(await page.innerText('#code'),/0754h\s+GetMemVar/)
  await page.click(href('vb/frmWalker.tmr_pilot_Timer'))
  await ready('vb/frmWalker.tmr_pilot_Timer')
  await sourceLink('members/frmWalker.field_64')
  assert.match(await page.innerText('#code'),/Me\.field_64\(2\) \+ 0\.5/)
  await page.click('#tabs button:text-is("Assembly")')
  assert.match(await page.innerText('#code'),/005a48c7  mov edx, dword ptr \[esi \+ 0x64\]/)
  await page.click(href('forms/frmWalker'))
  await ready('forms/frmWalker')
  await page.click('#tabs button:text-is("Fields")')
  await sourceLink('members/frmWalker.field_D0')
  await page.click('#tabs button:text-is("Storage")')
  assert.match(await page.innerText('#code'),/upper 32 bits at \+D4h/)
  await page.click(href('port/instruments'))
  await ready('port/instruments')
  assert.match(await page.innerText('#code'),/this.dashboardAngle\+=\.5/)
  await page.evaluate(()=>location.hash='vb/frmWiz.wizardtimer_Timer')
  await ready('vb/frmWiz.wizardtimer_Timer')
  await sourceLink('members/frmWiz.field_5C')
  await page.click('#tabs button:text-is("Storage")')
  assert.match(await page.innerText('#code'),/66 bytes addressed through this pointer/)
  const imageSize=()=>page.locator('.preview img').evaluate(async img=>{
    await img.decode()
    return [img.naturalWidth,img.naturalHeight]
  })
  await page.selectOption('#group','strings')
  await page.fill('#query','minimum desktop')
  await page.locator('#results a').click()
  await ready('strings/105')
  assert.match(await page.innerText('#code'),/800x600 \/ 16 bit colour/)
  await page.click('#tabs button:text-is("Call sites")')
  assert.match(await page.innerText('#code'),/0057482a  frmExit.abort/)
  await page.click(href('vb/frmExit.abort'))
  await ready('vb/frmExit.abort')
  await sourceLink('strings/105')
  await page.evaluate(()=>location.hash='vb/frmWiz.Form_Load')
  await ready('vb/frmWiz.Form_Load')
  await sourceLink('pictures/BACKGROUND_WIZ_800')
  assert.deepEqual(await imageSize(),[273,140])
  await page.click(href('pictures/BACKGROUND_WIZ_1024'))
  await ready('pictures/BACKGROUND_WIZ_1024')
  assert.deepEqual(await imageSize(),[350,180])
  if(browser.browserType().name()==='chromium')await page.screenshot({path:'analysis/frames/source-pictures.png'})
  await page.click('#tabs button:text-is("Call sites")')
  assert.equal(await page.locator('.preview img').count(),0)
  assert.match(await page.innerText('#code'),/005a786c  frmWiz.Form_Load/)
  await page.evaluate(()=>location.hash='pictures/WAND')
  await ready('pictures/WAND')
  assert.deepEqual(await imageSize(),[32,32])
  assert.match(await page.innerText('#code'),/Hotspot\s+\(2, 2\)/)
  await page.evaluate(()=>location.hash='vb/frmBuildinstructs.But_step_MouseDown')
  await ready('vb/frmBuildinstructs.But_step_MouseDown')
  await sourceLink('help/10081')
  assert.match(await page.innerText('#code'),/Adds one LEGO brick/)
  await page.click(href('vb/Module.sub_5B0550'))
  await ready('vb/Module.sub_5B0550')
  await page.click(href('help/10072'))
  await ready('help/10072')
  await page.click('#tabs button:text-is("Call sites")')
  assert.match(await page.innerText('#code'),/but_minifig_sound\(5\)/)
  const {lessons,lessonTriggers,lessonObjects,lessonActions,lessonClicks,highlights,lessonMedia,
    referencedMedia}=coverage.counts
  assert.deepEqual([lessons,lessonTriggers,lessonObjects,lessonActions,lessonClicks,highlights,
    lessonMedia,referencedMedia],[106,2073,2459,5607,635,29,659,659])
  await page.selectOption('#group','lessons')
  await page.fill('#query','figureview_norm.avi')
  await page.locator('#results a').click()
  await ready('lessons/minifig_walk')
  assert.match(await page.innerText('#code'),/00171adf\s+189\s+PlayMovie\("figureview_norm.avi", 78, 29\)/)
  await page.click('#tabs button:text-is("Records")')
  assert.match(await page.innerText('#code'),/SECRET_NATIVE_RECT/)
  await page.click(href('demo32.exe/00438820'))
  await ready('demo32.exe/00438820')
  assert.match(await page.innerText('#code'),/PlayMovieAction/)
  await page.click(href('lessons/admove_home'))
  await ready('lessons/admove_home')
  assert.match(await page.innerText('#code'),/Show\("G_home_pressed"\) for 100 ms/)
  await sourceLink('lessons/Contents')
  await sourceLink('lessons/admove_intro')
  await sourceLink('lessons/admove_Intro_left')
  await page.click(href('port/trainer'))
  await ready('port/trainer')
  assert.match(await page.innerText('#code'),/waitForMovie/)
  await page.selectOption('#group','port')
  await page.fill('#query','')
  assert.equal(await page.locator('#results a').count(),coverage.counts.web)
  await page.selectOption('#group','vb')
  await page.fill('#query','0x5c2aeb')
  await page.press('#query','Enter')
  await ready('vb/frmViz.Console_Click')
  const located=async(site,tab)=>{
    const hit=page.locator('#code [aria-current=location][data-address="'+site+'"]')
    await page.locator('#tabs [aria-pressed=true]').filter({hasText:tab}).waitFor()
    await hit.waitFor()
    assert.equal(await page.locator('#tabs [aria-pressed=true]').textContent(),tab)
    assert(await hit.evaluate(row=>{
      const pre=document.getElementById('code').getBoundingClientRect()
      const r=row.getBoundingClientRect()
      return r.top>=pre.top-1&&r.bottom<=pre.bottom+1
    }))
    return hit
  }
  const branch=await located('005c2aeb','Assembly')
  await branch.locator('a:text-is("0x5c2b0f")').click()
  await located('005c2b0f','Assembly')
  await page.goBack()
  const back=await located('005c2aeb','Assembly')
  await back.locator('a:text-is("005c2aeb")').click()
  const statement=await located('005c2aeb','Pseudocode')
  assert.match(await statement.innerText(),/If HelpMode = 1 Then/)
  await statement.locator('a:text-is("@005c2aeb")').click()
  await located('005c2aeb','Assembly')
  await page.locator('#code a:text-is("0x5b0550")').click()
  await ready('vb/Module.sub_5B0550')
  assert.match(await page.innerText('#code'),/WizardSound/)
  await page.goBack()
  await located('005c2aeb','Assembly')
  // Search rejects the middle of an instruction and accepts an
  // address far beyond the first 300-line rendering batch.
  await page.fill('#query','005c2aec')
  assert.equal(await page.locator('#results a').count(),0)
  await page.fill('#query','frmViz 005C9CE7')
  await page.press('#query','Enter')
  await ready('vb/frmViz.Form_Load')
  const call=await located('005c9ce7','Assembly')
  assert.match(await call.innerText(),/call dword ptr/)
  await call.locator('a.address').click()
  await located('005c9ce7','Pseudocode')
  await page.evaluate(()=>location.hash='vb/frmViz.Form_Load?vb=005c30a8')
  await located('005c30a8','Pseudocode')
  assert.equal(await page.locator('#code .located').count(),3)
  await page.reload()
  await located('005c30a8','Pseudocode')
  await page.click('#tabs button:text-is("Assembly")')
  await page.waitForSelector('#tabs button[aria-pressed="true"]:text-is("Assembly")')
  await page.waitForSelector('#code .line[data-address="005c2d20"]')
  assert.equal(await page.locator('#code .located').count(),0)
  const indexed=await page.evaluate(async()=>{
    const data=await pageGroup('vb')
    let instructions=0,labels=0,branches=0,mapped=0,direct=0
    for(const [key,p] of Object.entries(data)){
      const [,code]=p.tabs[0], [,listing]=p.tabs[1]
      const statements=new Set()
      for(const line of code.split('\n')){
        const address=line.match(/@([0-9a-f]{8})$/)?.[1]
        if(!address)continue
        const row=listingLine(line,{vb:true,pseudocode:true})
        if(row.textContent!==line||!row.querySelector('a[href$="?asm='+address+'"]'))throw Error(key+' '+line)
        statements.add(address)
        labels++
      }
      const assembly=byId.get(key).instructions,calls=calledRoutines(key,p)
      let local=0,links=0
      for(const line of listing.split('\n')){
        const address=line.match(/^[0-9a-f]{8}\b/)?.[0]
        if(!address)continue
        if(assembly[local++]!==parseInt(address,16))throw Error('Address mismatch '+line)
        const branch=line.match(/^\w{8}\s+j\w+\s+0x(\w+)\b/)?.[1]?.padStart(8,'0')
        const call=line.match(/^\w{8}\s+call\s+(0x\w+)\b/)?.[1]
        if(!statements.has(address)&&!branch&&!call)continue
        const row=listingLine(line,{assembly,statements,calls})
        const dest=calls.get(Number(call))
        if(dest){
          if(!row.querySelector('a[href="#'+encodeURI(dest.id)+'"]'))throw Error('Missing call '+line)
          direct++
        }
        if(row.textContent!==line)throw Error('Changed instruction '+line)
        if(row.querySelector('a[href$="?vb='+address+'"]'))links++
        if(branch&&assembly.includes(parseInt(branch,16))){
          if(!row.querySelector('a[href$="?asm='+branch+'"]'))throw Error('Missing branch '+line)
          branches++
        }
      }
      if(local!==assembly.length||links!==statements.size)throw Error('Incomplete listing '+key)
      instructions+=local
      mapped+=links
    }
    return [instructions,labels,mapped,branches,direct]
  })
  assert.deepEqual(indexed,[181128,6665,6479,7526,252])
  console.log(...indexed,'VB instructions, labels, return links, local jumps and direct calls verified')
  await checkScriptLinks(page,ready,located,coverage.counts)
  const {namedExports,browserExports,browserCalls,trainerImports,pluginExports,pluginCalls}=coverage.counts
  assert.deepEqual([namedExports,browserExports,browserCalls,trainerImports,pluginExports],[78,11,14,8,8])
  assert.deepEqual(pluginCalls,{viewer:730,'saved viewer':97,device:19,image:3})
  const visit=async key=>{
    await page.evaluate(id=>location.hash=id,key)
    await ready(key)
  }
  const follow=async key=>{
    await page.locator(href(key)).first().click()
    await ready(key)
  }
  await page.click('#key-map')
  await ready('keys/viewer')
  const {keyTables,keyRows,keyBindings,keyCommands}=coverage.counts
  assert.deepEqual([keyTables,keyRows,keyBindings,keyCommands],[3,120,35,20])
  assert.equal(await page.locator('#code a[href^="#keys/"]').count(),keyBindings)
  assert.equal(await page.locator('#group').inputValue(),'keys')
  assert.equal(await page.locator('#results a').count(),keyBindings+1)
  if(browser.browserType().name()==='chromium')await page.screenshot({path:'analysis/frames/keyboard.png'})
  await page.click('#code a:text-is("Up")')
  await ready('keys/0068')
  assert.match(await page.innerText('#code'),/Scan +104[\s\S]*Command +0x8002/)
  await page.click('#code a:text-is("CFG program 2")')
  await ready('cfg/2')
  await page.click('#code a:text-is("00039")')
  const cmd=await located('00039','Instructions')
  await cmd.locator('a:text-is("00039")').click()
  const prop=await located('00039','Pseudocode')
  await prop.locator('a:text-is("#978")').click()
  await ready('scl/010_978_SCL_Update_Speed')
  await follow('keys/0068')
  await follow('keys/0048')
  assert.match(await page.innerText('#code'),/Numpad 8/)
  await follow('ss3dlego.exe/0047ede0')
  await follow('keys/viewer')
  await page.click('#tabs button:text-is("All three tables")')
  assert.match(await page.innerText('#code'),/Table 1 · 120 records[\s\S]*0x0068 +0x46008002/)
  await visit('keys/003c')
  assert.match(await page.innerText('#code'),/numeric keypad shares F2/)
  await follow('vis.dev/100061d0')
  console.log('Keyboard tables, aliases, dispatch and object references verified')
  await visit('ss3dlego.exe/0040e2d0')
  await page.click('#tabs button:text-is("Sound update")')
  assert.match(await page.innerText('#code'),/10005c6e[\s\S]*0040e61d[\s\S]*10002f50[\s\S]*update 131/)
  await follow('dsound.dev/10002f40')
  await follow('ss3dlego.exe/0040e2d0')
  await follow('dsound.dev/10002e60')
  await follow('port/audio')
  assert.match(await page.innerText('#code'),/retire\(\)/)
  console.log('Play frame, DirectSound callback and sound cleanup verified')
  await visit('legocad.dll/10013d10')
  await page.click('#tabs button:text-is("Callback table")')
  const calls=await page.innerText('#code')
  for(const addr of ['00412cf0','00412de0','00413430'])assert(calls.includes('visimg.dll/'+addr))
  await follow('visimg.dll/00413430')
  await follow('visimg.dll/00412c60')
  await follow('visimg.dll/00410030')
  assert.match(await page.innerText('#code'),/InstallImageCallbacks/)
  await follow('ss3dlego.exe/0044f450')
  await page.click('#tabs button:text-is("Plug-ins")')
  assert.match(await page.innerText('#code'),/00410030  visimg.dll/)
  await follow('wwwlinkw.dll/10001075')
  await page.click('#tabs button:text-is("Callback table")')
  assert.match(await page.innerText('#code'),/10004224 → 004dab50/)
  await visit('wwwlinkw.dll/10002963')
  await page.click('#tabs button:text-is("Browser DLL")')
  assert.match(await page.innerText('#code'),/BrowserWrite has no export/)
  await follow('ss3dnp.dll/10001000')
  await follow('wwwlinkw.dll/1000278a')
  await visit('demo32.exe/0043e9fc')
  await page.click('#tabs button:text-is("Trainer DLL")')
  assert.match(await page.innerText('#code'),/export 18 → 10001060  SendKeys/)
  await follow('ds32.dll/10001060')
  await visit('legocad.dll/10001100')
  await follow('ss3dlego.exe/0047eb70')
  console.log('Viewer and device tables, image callbacks, trainer and browser exports verified')
  for(const width of [1060,850,390]){
    await page.setViewportSize({width,height:716})
    assert.ok(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth))
  }
  const totals=await page.evaluate(async()=>{
    const stats={}
    for(const group of Object.keys(index.groups)){
      const pkg=await pageGroup(group)
      for(const [key,p] of Object.entries(pkg)){
        if(!byId.has(key)||!p.tabs.length||!p.tabs[0][1])throw Error('Invalid entry '+key)
        if(group==='scl'&&!p.links['Related port code']?.length)throw Error('Missing web implementation for '+key)
        for(const id of Object.values(p.links).flat())if(!byId.has(id))throw Error('Missing entry '+id)
      }
      stats[group]=Object.keys(pkg).length
    }
    return stats
  })
  assert.deepEqual(totals,coverage.totals)
  assert.deepEqual(errors,[])
  await page.close()
  console.log('Offline source browser verified',Object.values(totals).reduce((a,b)=>a+b,0),'entries,',coverage.edges,'cross-references')
}
