import assert from 'node:assert/strict'

export async function checkScriptLinks(page,ready,located,counts){
 const rotate='scl/003_911_SCL_Rotate'
 const search=async value=>page.fill('#query',value)
 await page.selectOption('#group','scl')
 await search('3:160')
 assert.equal(await page.locator('#results a').count(),0)
 await search('Rotate 003:00159')
 assert.equal(await page.locator('#results a').count(),1)
 await page.press('#query','Enter')
 await ready(rotate)
 const click=async (tab,pc,label)=>{
  const row=await located(pc,tab)
  await row.locator('a:text-is("'+label+'")').click()
 }
 await click('Instructions','00159','00159')
 const turn=await located('00161','Pseudocode')
 assert.match(await turn.innerText(),/RotBrick\(CurSel, 1\)/)
 await click('Pseudocode','00161','RotBrick')
 await ready('legocad.dll/10003b90')
 await page.goBack()
 await click('Pseudocode','00161','00161')
 await located('00161','Instructions')
 await page.goto(page.url().split('#')[0]+'#'+rotate+'?op=00051')
 await click('Instructions','00051','00059')
 await click('Instructions','00059','157')
 await ready('ss3dlego.exe/004290c2')
 await page.goBack()
 await located('00059','Instructions')
 const jump=async hash=>page.evaluate(hash=>location.hash=hash,hash)
 await jump(rotate+'?op=00120')
 await click('Instructions','00120','1038')
 await ready('scl/031_1038_SCL_Undo')
 await jump(rotate+'?scl=00128')
 await click('Pseudocode','00128','#1038_SCL_Undo')
 await ready('scl/031_1038_SCL_Undo')

 // Five movie operations and the event instruction are supplied by
 // viewer plug-ins, not by the built-in SS3D instruction table.
 await jump('scl/047_6_SCL_Active_Movie?scl=00427')
 await click('Pseudocode','00427','dsopen')
 await ready('dshow.dev/100011dd')
 await page.click('#tabs button:text-is("Registration")')
 assert.match(await page.innerText('#code'),/10003fc8  PUSH 0x100011dd/)
 const follow=async id=>{
  await page.locator('#refs a[data-id="'+id+'"]').first().click()
  await ready(id)
 }
 await follow('dshow.dev/10003465')
 await follow('ss3dlego.exe/0047d930')
 await follow('ss3dlego.exe/0044f940')
 await jump('scl/044_936_SCL_Navigation_Control?op=02095')
 await click('Instructions','02095','1262')
 await ready('wwwlinkw.dll/1000291d')
 assert.match(await page.innerText('#code'),/0x417,wParam,lParam/)
 await follow('ss3dlego.ocx/100040b0')
 await follow('vb/frmViz.Viz_SCLEvent')
 await page.click('#tabs button:text-is("Script event")')
 assert.match(await page.innerText('#code'),/FireEvent\(6\)/)
 await page.selectOption('#group','')
 await search('')
 const verify=group=>page.evaluate(async group=>{
  const data=await pageGroup(group)
  let operations=0,statements=0,links=0,branches=0,objects=0,callbackSites=0
  const methods=new Set()
  for(const [id,entry]of Object.entries(data)){
   const script=scriptListing(entry)
   const pcs=byId.get(id).offsets
   if(script.ops.size!==pcs.length)throw Error('Instruction count '+id)
   const body=entry.tabs[1][1].split('\n')
   let i=0
   for(const [pc,op]of script.ops){
    if(!op.target||pcs[i++]!==Number(pc))throw Error('Target at '+id+' '+pc)
    methods.add(op.code)
    operations++
    if(op.statement)links++
    const line=body[i]
    const dest=line.match(/→ (\d{5})$/)?.[1]
    if(!dest&&!op.object&&Number(op.code)<1024)continue
    const row=listingLine(line,{script,instructions:true})
    if(row.textContent!==line)throw Error('Changed operation '+line)
    if(!row.querySelector('a[href="#'+encodeURI(op.target.id)+'"]'))throw Error('Missing operation link '+id+' '+pc)
    if(!row.querySelector('a[href$="?scl='+op.statement+'"]'))throw Error('Missing return '+line)
    if(op.object){
     if(!row.querySelector('a[href="#'+encodeURI(op.object.id)+'"]'))throw Error('Missing object '+id+' '+pc)
     objects++
    }
    if(dest){
     if(!row.querySelector('a[href$="?op='+dest+'"]')||!script.ops.has(dest))throw Error('Missing target '+line)
     branches++
    }
   }
   for(const line of entry.tabs[0][1].split('\n')){
    const pc=line.match(/^(\d{5})\s/)?.[1]
    if(!pc)continue
    const row=listingLine(line,{script})
    if(row.textContent!==line||!row.querySelector('a[href$="?op='+pc+'"]'))throw Error('Changed statement '+line)
    for(const target of script.expressions.get(pc).values()){
     if(!row.querySelector('a[href="#'+encodeURI(target.id)+'"]'))throw Error('Missing callback '+line)
     callbackSites++
    }
    statements++
   }
  }
  return [operations,methods.size,statements,branches,objects,links,callbackSites]
 },group)
 const actual=await verify('scl')
 const {sclInstructions,sclMethods,sclStatements,sclBranches,sclObjects,sclLinked,extensions}=counts
 assert.deepEqual([sclInstructions,sclMethods,sclStatements,sclBranches,sclObjects,sclLinked,extensions],
  [282973,270,35795,9931,3564,282973,15])
 assert.deepEqual(actual.slice(0,6),[sclInstructions,sclMethods,sclStatements,sclBranches,sclObjects,282540])
 console.log(...actual,'SCL instructions, operations, labels, jumps, objects, return links and callback sites verified')
 const config=await verify('cfg')
 const {cfgPrograms,cfgActive,cfgInstructions,cfgStatements,cfgMethods,cfgBranches,cfgObjects,cfgLinked}=counts
 assert.deepEqual([cfgPrograms,cfgActive,cfgInstructions,cfgMethods,cfgStatements,cfgBranches,cfgObjects,cfgLinked],
  [32,5,469,37,130,19,29,469])
 assert.deepEqual(config,[cfgInstructions,cfgMethods,cfgStatements,cfgBranches,cfgObjects,cfgLinked,0])
 console.log(...config,'CFG instructions, operations, labels, jumps, objects, return links and callback sites verified')
}
