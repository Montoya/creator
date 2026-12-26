import {switchRocker} from './rocker-check.mjs'
import assert from 'node:assert/strict'
import {waitForCommand} from './keyboard-check.mjs'
import {gunzipSync} from 'node:zlib'
import {readFile} from 'node:fs/promises'

export async function wardrobe(page){
 const names={'HEADGEAR':'Headgear',FACE:'Face','LEG COLOUR':'Trousers','BODY TEXTURE':'Jacket',
   BACKPACK:'Backpack','RIGHT HAND TOOL':'Right hand tool','LEFT HAND TOOL':'Left hand tool'}
 const fixture=await readFile('analysis/cad/figure-wardrobe.json.gz')
 let clicks=0
 for(const line of gunzipSync(fixture).toString().trim().split('\n')){
  const [key,,states]=JSON.parse(line)
  await page.evaluate(async key=>{
   const {make}=await import('/src/data.js')
   const {loadTemplates,writeLca,readLca}=await import('/src/lca.js')
   const {properties}=await import('/src/figures.js')
   const {view,ed,panel}=creator
   const item=make(key,[80,0,140])
   ed.commit([item],[item.id])
   view.target([item])
   panel.show('properties')
   await loadTemplates()
   window.outfitState=keys=>{
    const figure=ed.selected[0]
    const saved=readLca(writeLca([figure])).children[0].props
    const values=row=>Object.fromEntries(keys.map(k=>[k,+row[k]]))
    return [values(properties(figure)),values(saved)]
   }
  },key)
  let previous,point
  for(const [edit,expected] of states){
   const field=Object.keys(edit)[0]
   if(field!==previous){
    const button=page.getByRole('button',{name:names[field],exact:true})
    await button.waitFor()
    const {x,y,width,height}=await button.boundingBox()
    point=[x+Math.floor(width/2),y+Math.floor(height/2)]
    previous=field
   }
   await page.mouse.click(...point)
   const [actual,saved]=await page.evaluate(keys=>outfitState(keys),Object.keys(expected))
   assert.deepEqual(actual,expected,key+' '+field+' click '+clicks)
   assert.deepEqual(saved,expected,key+' '+field+' save '+clicks)
   clicks++
  }
  await page.getByRole('button',{name:'Finish design',exact:true}).click()
  console.log(key,states.length,'costume clicks and reopened saves matched the original')
 }
 assert.equal(clicks,234)
}

export async function designers(page,folder){
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 const slide=name=>page.getByRole('slider',{name,exact:true})
 const changes=()=>page.evaluate(()=>creator.ed.selected[0].changes)
 const properties=()=>page.evaluate(async()=>{
  const {properties}=await import('/src/figures.js')
  return properties(creator.ed.selected[0])
 })
 const snap=async name=>{
  await page.waitForFunction(()=>[...document.images].every(img=>img.complete))
  await page.screenshot({path:folder+'/'+name+'.png'})
 }
 async function drag(name,percent){
  const el=slide(name)
  const {x,y,width,height}=await el.boundingBox()
  const large=width>115,blue=width>107
  if(large)assert.equal(width,148)
  const left=x+(large?20:blue?7:12),range=large?126:blue?95:90,mid=y+height/2
  // WebKit dispatches integer mouse coordinates. Use the same pixel
  // across browsers instead of relying on subpixel mouse input.
  const position=p=>left+Math.round(range*p/100)
  await page.mouse.move(position(Number(await el.inputValue())),mid)
  await page.mouse.down()
  await page.mouse.move(position(percent),mid,{steps:8})
  await page.mouse.up()
 }
 async function open(key){
  await page.evaluate(async key=>{
   const {make,world}=await import('/src/data.js')
   const {view,ed,panel}=creator
   const item=make(key,[72,0,120])
   ed.commit([...world('world/world_000'),item],[item.id])
   view.target([item]);view.orbit(.3,.29)
   panel.show('properties')
  },key)
  assert.deepEqual(await locks(),[true,true,false])
  for(const name of ['Copy','Trash','Turn','Undo','Redo','Building instructions']){
   assert(await page.getByRole('button',{name,exact:true}).isDisabled(),name)
  }
 }
 await page.evaluate(()=>{creator.ed.load('start');creator.view.home();creator.panel.show('settings')})
 const large=page.viewportSize().width===1024
 const rect=large?{x:368,y:47,width:597,height:325}:{x:288,y:36,width:465,height:252}
 const after=large?{x:362,y:42,width:607,height:452}:{x:285,y:32,width:477,height:354}
 const canvas=page.locator('#world')
 const locks=()=>page.evaluate(()=>[...['Choose','Build / Play'].map(name=>document.querySelector('[aria-label="'+name+'"]').disabled),document.querySelector('#panel').inert])
 assert.deepEqual(await canvas.boundingBox(),rect)
 assert.deepEqual(await locks(),[true,true,true])
 const quality=await page.evaluate(()=>creator.high)
 await click('Display quality')
 assert.deepEqual(await page.evaluate(()=>[creator.high,creator.view.hardware,creator.view.canvas.width]),[!quality,!quality,rect.width])
 await click('Display quality')
 assert.deepEqual(await canvas.boundingBox(),rect)
 const runner=()=>page.locator('#overlay img[src*="_SPEED-"]').getAttribute('src')
 await drag('Navigation speed',100)
 assert.equal(await runner(),'./art/BUT_'+(large?1024:800)+'_SPEED-5.png')
 await drag('Detail',0)
 assert.deepEqual(await page.evaluate(()=>[creator.speed,creator.detail]),[100,0])
 await snap('settings')
 await click('Decrease Navigation speed')
 assert.equal(await slide('Navigation speed').inputValue(),'99')
 assert.equal(await runner(),'./art/BUT_'+(large?1024:800)+'_SPEED-4.png')
 await click('Accept settings')
 assert.deepEqual(await canvas.boundingBox(),after)
 assert.deepEqual(await locks(),[false,false,false])
 await open('action/990_destructa')
 const history=()=>page.evaluate(()=>creator.ed.history.map(record=>record.bytes))
 const before=await history()
 await drag('Blast radius',100)
 assert.equal((await changes()).STRENGTH,100)
 await snap('destructa-properties')
 await slide('Blast radius').press('Home')
 assert.equal((await changes()).STRENGTH,0)
 assert.deepEqual(await history(),before)
 await click('Finish action')
 await waitForCommand(page,21)
 await click('Undo')
 await page.waitForFunction(()=>!creator.ed.model.some(b=>b.key==='action/990_destructa'))
 await waitForCommand(page,22)
 await click('Redo')
 await page.waitForFunction(()=>creator.ed.selected[0]?.key==='action/990_destructa')
 assert.equal((await changes()).STRENGTH,0)
 assert.deepEqual(await locks(),[false,false,false])
 await open('action/400_040403_l9260')
 assert.equal(await slide('Start point').inputValue(),'62')
 assert.equal((await changes())?.Phase,undefined)
 await drag('Speed',0)
 assert.equal((await changes()).Period,-250)
 assert.equal(await slide('Minimum angle').count(),0)
 assert.equal(await slide('Maximum angle').count(),0)
 await drag('Start point',80)
 assert.equal((await changes()).Phase,Math.fround(.8))
 await snap('spin')
 await drag('Speed',50)
 assert.equal((await changes()).Period,0)
 await click('Flap')
 assert.equal(await slide('Start point').inputValue(),'80')
 await drag('Speed',100)
 await drag('Minimum angle',20)
 await drag('Maximum angle',60)
 await drag('Start point',50)
 assert.deepEqual(await changes(),{Mode:2,Period:250,AutoRMin:72,AutoRRange:144,Phase:.5})
 await snap('flap')
 await click('Manual')
 await click('Remember angle')
 await snap('manual')
 await click('Finish action')
 await open('action/400_010206_l453100')
 await drag('Minimum angle',80)
 await drag('Maximum angle',20)
 assert.equal((await changes()).AutoRRange,0)
 assert.equal(await slide('Minimum angle').inputValue(),'20')
 // Crossing the maximum with the minimum pushes the other cursor too.
 // On release the moving cursor can return to precisely where it began.
 const lower=slide('Minimum angle')
 const {x:lx,y:ly,width:lw,height:lh}=await lower.boundingBox()
 const angleX=p=>lx+(lw>115?20+Math.round(126*p/100):12+Math.round(90*p/100))
 const center=ly+lh/2
 await page.mouse.move(angleX(20),center)
 await page.mouse.down()
 await page.mouse.move(angleX(80),center)
 await page.mouse.move(angleX(20),center)
 await page.mouse.up()
 assert.equal(await lower.inputValue(),'20')
 assert.equal(await slide('Maximum angle').inputValue(),'80')
 assert.equal((await changes()).AutoRMin,-46)
 assert.equal((await changes()).AutoRRange,102)
 await click('Finish action')
 await open('start#28.14')
 await snap('body')
 await click('Paths')
 await click('Figure eight')
 await drag('Rotation',100)
 await drag('Length',40)
 await drag('Width',30)
 await drag('Corner radius',0)
 const path=await changes()
 assert.deepEqual([path.ORIENTATION,path['PATH LENGTH'],path['PATH WIDTH'],path['CORNER RADIUS']],[100,40,30,0])
 await snap('path')
 await click('Minifigure')
 await click('Sounds')
 const soundKeys=await page.evaluate(async()=>{
  const {audio}=creator
  const {lib}=await import('/src/data.js')
  window.previewed=[]
  const previous=audio.play
  audio.play=function(k,...rest){if(lib.effects.includes(k))window.previewed.push(k);return previous.call(this,k,...rest)}
  window.resetPreview=()=>{audio.play=previous}
  return lib.effects.slice(0,5)
 })
 let lastRow=0
 for(const [label,key]of [['Greeting','GREETING SOUND'],['Random','RANDOM SOUND'],['Collision','COLLISION SOUND']]){
  const category=page.getByRole('button',{name:label,exact:true})
  const play=page.getByRole('button',{name:'Play '+label.toLowerCase(),exact:true})
  const r=await category.boundingBox()
  assert(r.y>lastRow);lastRow=r.y
  await page.mouse.move(r.x+20,r.y+20)
  await page.mouse.down()
  assert.match(await play.locator('img').getAttribute('src'),/SOUNDPLAY_ON\.png/)
  await page.mouse.move(15,15);await page.mouse.up()
  assert.match(await play.locator('img').getAttribute('src'),/SOUNDPLAY_OFF\.png/)
  const start=(await changes())[key]||0
  for(let i=1;i<=6;i++){
   await click(label)
   const slot=(start+i)%6
   assert.equal((await changes())[key],slot)
   await play.click()
   assert.deepEqual(await page.evaluate(()=>window.previewed.splice(0)),slot?[soundKeys[slot-1]]:[])
  }
 }
 await page.evaluate(()=>window.resetPreview())
 await snap('sounds')
 await click('Minifigure')
 await click('Finish design')
 const absent=async name=>assert.equal(await page.getByRole('button',{name,exact:true}).count(),0,name)
 await open('transport/18031910_trike')
 for(const name of ['Sounds','Walk','Sit','Stand','Right hand tool','Left hand tool'])await absent(name)
 await click('Jacket');await click('Face');await click('Headgear')
 assert.equal((await changes()).FACE,1)
 await snap('trike')
 await click('Paths')
 await absent('Fly');await absent('Drive')
 await click('Figure eight')
 assert.equal((await properties()).TYPE,2)
 assert.equal((await changes()).TYPE,undefined)
 await click('Minifigure')
 await click('Finish design')
 await open('transport/18031810_motorbike')
 for(const name of ['Jacket','Fly','Drive','Sounds'])await absent(name)
 await click('Follow roads')
 await click('Finish design')
 await open('action/001_aerial')
 await absent('Jacket')
 await click('Fly')
 assert.equal((await changes()).TYPE,3)
 await absent('Follow roads')
 await click('Fly')
 assert.equal((await properties()).TYPE,0)
 await absent('Follow roads')
 await click('Drive')
 assert.equal((await properties()).TYPE,2)
 await click('Follow roads')
 assert.equal((await properties())['FOLLOW ROADS'],true)
 await click('Finish design')
 // The inspector's selection guard (event 9) must also fire when
 // both objects are of the exact same editable kind.
 await open('action/990_destructa')
 await page.evaluate(async()=>{
  const {make}=await import('/src/data.js')
  const {ed}=creator
  const b=make('action/990_destructa',[60,0,120])
  ed.commit([...ed.model,b],[b.id])
 })
 assert.deepEqual(await locks(),[false,false,false])
 assert.deepEqual(await page.evaluate(()=>[creator.ed.inspecting,creator.panel.events.markers[12],creator.panel.canUndo]),[false,0,1])
 console.log('Native settings, radii, hinge angles / periods, path controls passed')
}

export async function dragHinge(page,folder){
 const scene=blocked=>page.evaluate(async blocked=>{
  const {ed,view}=creator
  const {world,make,center}=await import('/src/data.js')
  const turn={...make('action/400_040403_l9260',[70,0,120]),changes:{Mode:1,LastRot:0}}
  const brick=make('bricks/00020403_l300100',[71,1.2,122])
  const wall=[0,1.2].map(y=>make('bricks/00020203_l300300',[74,y,120]))
  ed.commit([...world('world/world_000'),turn,brick,...(blocked?wall:[])],[])
  view.restore({focus:[72,1,122],range:11,azimuth:.3,pitch:.73})
  creator.switch()
  return view.project(center(brick))
 },blocked)
 // The round top omits the far corner of the square pick volume.
 // Start there and move less than a CSS pixel across a pixel boundary.
 const boundary=()=>page.evaluate(()=>{
  const {play,view}=creator
  const {left,top,width,height}=view.canvas.getBoundingClientRect()
  const {cx,cy,ry}=view.screen
  const x=cx-Math.round(36*ry/177),y=cy-Math.round(44*ry/177)
  const event=dx=>({button:0,clientX:left+(x+dx)*width/view.viewport.width,clientY:top+(y+.25)*height/view.viewport.height})
  const e=event(.25)
  const {pose,c}=play.hinges.joints[0]
  const face=view.hit(e).brick?.id===pose.b.id
  const body=view.aimAt(e,play).pose===pose
  play.down(e)
  play.move(event(-.25))
  const queued=c.angle
  play.step()
  const angle=c.angle
  play.move(e)
  play.up()
  return {face,body,queued,angle}
 })
 await scene(false)
 assert.deepEqual(await boundary(),{face:false,body:true,queued:0,angle:1})
 await page.evaluate(()=>creator.switch())
 const pt=await scene(true)
 assert.deepEqual(await boundary(),{face:false,body:true,queued:0,angle:0})
 await page.mouse.move(pt.x,pt.y)
 await page.mouse.down()
 await page.mouse.move(pt.x-90,pt.y)
 // Master Controller and LEGOCAD.DLL, manual-hinges.json case 0.
 // From zero the obstruction halves the request to two degrees on
 // frame one and allows one additional degree on the next frame.
 await page.waitForFunction(()=>creator.play.hinges.joints[0].c.angle===3)
 await page.screenshot({path:folder+'/turntable.png'})
 await page.mouse.up()
 await switchRocker(page)
 assert.equal(await page.evaluate(()=>creator.ed.editable[0].changes.LastRot),3)
 console.log('Turntable pick volume, one-pixel boundary, carried load, obstruction and return to Build passed')
}
