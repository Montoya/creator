import {mkdir} from 'node:fs/promises'
import assert from 'node:assert/strict'
import {saveWorld} from './desktop-web.mjs'

export async function captureFigure(page){
 const engine=page.context().browser().browserType().name()
 const {width}=page.viewportSize()
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'figure-'+width+'/'
 await mkdir(dest,{recursive:true})
 if(process.argv.includes('--desktop-new')){
  assert.equal(width,800)
  for(const [name,x,y]of [
   ["box",152,274],
   ["more",69,462],
   ["figures",70,416],
   ["pick",160,196],
   ["move",493,326],
   ["place",493,326],
   ["body",239,458],
   ["cap",183,171],
   ["face",184,210],
   ["torso",183,259],
   ["pack",238,192],
   ["legs",183,322],
   ["right",129,258],
   ["left",236,258],
   ["sit",183,412],
   ["stand",134,412],
   ["paths",69,225],
   ["eight",71,222],
   ["drive",71,401],
   ["back",69,456],
   ["finish",70,454],
   ["menu",235,166],
   ["own",153,369],
   ["save",69,348],
   ["hover",11,81],
  ]){
   await page.mouse.move(x,y,{steps:4})
   if(!['move','hover'].includes(name))await page.mouse.click(x,y)
   await page.waitForFunction(()=>[...document.images].every(img=>img.complete)&&!document.querySelector('[data-pending]'))
   await page.waitForTimeout(190)
   const state=await page.evaluate(()=>[creator.panel.page,creator.ed.selected.map(b=>[b.key,b.pos]),creator.ed.history.length])
   console.log(name,JSON.stringify(state))
   if(name==='body')assert.equal(state[0],'properties')
   await page.screenshot({path:dest+'new-'+name+'.png'})
   if(name==='own')await saveWorld(page,dest+'placed.zip')
  }
  await page.evaluate(()=>creator.ed.store())
  await page.reload({waitUntil:'networkidle'})
  await page.waitForFunction(()=>window.creator?.ed?.restored)
  await saveWorld(page,dest+'placed-restored.zip')
  return
 }
 if(process.argv.includes('--desktop-figure-saves')){
  assert.equal(width,800)
  const click=name=>page.getByRole('button',{name,exact:true}).click()
  await click('My Toy Box')
  await page.mouse.click(509,175)
  for(const [name,changes]of [
   ['tools',['Headgear','Face','Jacket','Backpack','Trousers','Right hand tool','Left hand tool']],
   ['standing',['Stand']],
   ['plane',['Paths','Figure eight','Fly','Minifigure']]
  ]){
   await click('Action')
   for(const label of changes)await click(label)
   await click('Finish design')
   // The download captures the file at SaveWorld. The Windows driver
   // also clicked the shelf Save each time. That runs SavePic and leaves
   // the thumbnail's distance bits on scenery outside the main view.
   await saveWorld(page,dest+name+'.zip')
   const before=await page.evaluate(()=>creator.panel.saved.world.length)
   await click('Save')
   await page.waitForFunction(count=>!creator.panel.saving&&
    creator.panel.saved.world.length===count+1,before)
  }
  return
 }
 if(process.argv.includes('--desktop-sounds')){
  await page.mouse.click(...(width===800?[152,274]:[196,351]))
  await page.mouse.click(...(width===800?[509,175]:[652,223]))
  const click=title=>page.getByRole('button',{name:title,exact:true}).click()
  await click('Action')
  await click('Sounds')
  const capture=async name=>{
   await page.waitForFunction(()=>[...document.images].every(img=>img.complete))
   await page.waitForTimeout(120)
   await page.screenshot({path:dest+'sound-'+name+'.png'})
  }
  await capture('entry')
  for(const [title,total]of [['Greeting',6],['Random',5],['Collision',5]]){
   for(let n=1;n<=total;n++){
    if(title==='Random'){
     await page.mouse.click(...(width===800?[242,304]:[310,390]))
    }else await click(title)
    const slot=await page.evaluate(key=>creator.ed.selected[0].changes?.[key]??0,title.toUpperCase()+' SOUND')
    assert.equal(slot,title==='Random'?0:n%6,title)
    await capture(title[0].toLowerCase()+n)
   }
  }
  await click('Play collision')
  await capture('preview')
  await click('Minifigure')
  await capture('back')
  return
 }
 if(process.argv.includes('--desktop-paths')){
  assert.equal(width,800)
  const steps=[
   ["box",152,274],
   ["chosen",509,175],
   ["body",239,458],
   ["paths",69,225],
   ["stop",71,401],
   ["eight",71,222],
   ["follow",69,278],
   ["fly",71,354],
   ["land",71,354],
   ["drive",71,401],
   ["halt",71,401],
   ["back",69,456],
   ["walk",237,414],
   ["stopwalk",237,414],
   ["return",69,225],
   ["oval",70,169],
   ["flyback",71,354],
   ["plane",69,456],
   ["stand",134,412],
   ["return2",69,225],
   ["drive2",71,401],
   ["fly2",71,354],
   ["back2",69,456],
   ["finish",70,454],
   ["edit",239,458],
   ["paths2",69,225],
  ]
  for(const [name,x,y]of steps){
   await page.mouse.click(x,y)
   await page.waitForFunction(()=>[...document.images].every(img=>img.complete))
   await page.waitForTimeout(130)
   await page.screenshot({path:dest+'route-'+name+'.png'})
  }
  return
 }
 // Repeat a Windows edit with screen coordinates, including the play
 // button, the sound number and the flashing Action button.
 const steps=[
  ["box","LEGO Toy Box",152,274,196,351],
  ["chosen","point",509,175,652,223],
  ["body","Action",239,458,306,586],
  ["cap","Headgear",183,171,234,220],
  ["face","Face",184,210,235,270],
  ["torso","Jacket",183,259,234,332],
  ["pack","Backpack",238,192,304,246],
  ["legs","Trousers",183,322,234,413],
  ["right","Right hand tool",129,258,166,331],
  ["left","Left hand tool",236,258,303,331],
  ["walk","Walk",237,414,304,531],
  ["sit","Sit",183,412,234,528],
  ["stand","Stand",134,412,171,528],
  ["sounds","Sounds",71,177,91,227],
  ["hello","Greeting",141,213,180,273],
  ["greet","Play greeting",199,212,254,271],
  ["random","Choose random sound",242,304,310,390],
  ["impact","Collision",140,392,179,503],
  ["back","Minifigure",69,456,89,584],
  ["paths","Paths",69,225,89,289],
  ["drive","Drive",71,401,91,514],
  ["eight","Figure eight",71,222,91,285],
  ["fly","Fly",71,354,91,455],
  ["oval","Oval path",70,169,89,218],
  ["roads","Follow roads",69,278,89,356],
  ["seated","Minifigure",69,456,89,584],
  ["finish","Finish design",70,454,89,582],
  ["clear","ground",467,350,598,448],
 ]
 for(const [name,title,lx,ly,hx,hy]of steps){
  const [x,y]=width===800?[lx,ly]:[hx,hy]
  if(title!=='point'&&title!=='ground'){
   const button=await page.evaluate(([x,y])=>document.elementFromPoint(x,y)?.closest('button')?.ariaLabel,[x,y])
   assert.equal(button,['random','roads'].includes(name)?undefined:title,name)
  }
  await page.mouse.click(x,y)
  await page.waitForFunction(()=>[...document.images].every(img=>img.complete)&&!document.querySelector('[data-pending]'))
  await page.waitForTimeout(135)
  const [ids,form,pane,n,values]=await page.evaluate(()=>{
   const {ed,panel,designer}=creator
   return [ed.selection,panel.page,designer.page,ed.history.length,ed.selected[0]?.changes]
  })
  const open=['box','chosen','finish','clear'].includes(name)
  assert.equal(form,open?'toy':'properties',name)
  assert.deepEqual(ids,name==='box'?[]:[4],name)
  assert.equal(n,name==='box'?0:1,name)
  if(!open){
   const audio=['sounds','hello','greet','random','impact']
   const path=['paths','drive','eight','fly','oval','roads']
   assert.equal(pane,audio.includes(name)?'audio':path.includes(name)?'path':'body',name)
  }
  if(name==='impact')for(const sound of ['GREETING','RANDOM','COLLISION'])assert.equal(values[sound+' SOUND']||0,sound==='RANDOM'?0:1,sound)
  if(name==='clear'){
   const {$figure,...properties}=values
   assert.deepEqual(properties,{
    HEADGEAR:26,FACE:3,'BODY TEXTURE':17,'BODY COLOUR':2,'ARM COLOUR':2,BACKPACK:1,
    'LEG COLOUR':3,'HIP COLOUR':3,'RIGHT HAND TOOL':1,'LEFT HAND TOOL':0,
    TYPE:3,SEATED:true,'GREETING SOUND':1,'COLLISION SOUND':1,
    'TOP SPEED':37,'SPEED/ACCEL FACTOR':Math.fround(.925),ACCELERATION:6.9375,
    'ENGINE FORCE':13.956976890563965,'CRUISING ALTITUDE':1250,
    'FIGURE-OF-EIGHT':false,'FOLLOW ROADS':false
   })
  }
  await page.screenshot({path:dest+name+'.png'})
 }
 console.log(width,'Minifigure, tools, posture, sounds, path modes and control locations checked')
}
