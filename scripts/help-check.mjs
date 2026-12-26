import assert from 'node:assert/strict'
import {readFile,writeFile} from 'node:fs/promises'

// Exercise the Wand on the rendered buttons, including reused form
// arrays. A query must leave the underlying Build or Play action alone.
export async function helpCheck(page){
 const refs=JSON.parse(await readFile('analysis/cad/help.json'))
 const results=await page.evaluate(async()=>{
  const {ed,audio,panel,designer}=creator
  const {world,make}=await import('/src/data.js')
  const entries={}
  const click=title=>document.querySelector('button[title="'+title+'"]').click()
  const wizard=document.querySelector('button[title="Wizard help"]')
  const previous=audio.enabled
  audio.enabled=false
  async function check(){
   await Promise.all(Array.from(document.images,e=>e.decode().catch(()=>{})))
   for(const el of document.querySelectorAll('[data-help]')){
    const {x,y,width:w,height:h}=el.getBoundingClientRect()
    if(!w||!h)continue
    const topic=+el.dataset.help
    const label=el.title||el.querySelector('input')?.getAttribute('aria-label')||'Colour spot'
    const target=label==='User control'||label==='Automatic control'?creator.play.subject.type+' '+label:label
    if(entries[topic]?.includes(target)&&label!=='Build / Play')continue
    const xs=label==='Build / Play'?[.25,.75]:[.5]
    for(const part of xs){
     const pos={bubbles:true,clientX:x+w*part,clientY:y+h/2,cancelable:true}
     creator.ask=true
     if(el===wizard)el.dispatchEvent(new MouseEvent('click',pos))
     else el.dispatchEvent(new PointerEvent('pointerdown',pos))
     if(el!==wizard)el.dispatchEvent(new MouseEvent('click',pos))
     const tip=document.querySelector('.context-help')
     const selected=+tip?.dataset.topic
     if(!selected||creator.ask||!tip.textContent||tip.textContent!==creator.timers.help.topics[selected])throw Error('Wand failed at '+target)
     const box=tip.getBoundingClientRect()
     if(box.left<0||box.top<0||box.bottom>innerHeight||box.right>innerWidth)throw Error('Help bounds '+selected)
     const speaker=wizard.getBoundingClientRect()
     if(box.left<speaker.right&&box.top<speaker.bottom)throw Error('Covered the Wizard '+selected)
     if(selected!==topic&&label!=='Build / Play')throw Error('Wrong topic on '+label)
     const names=(entries[selected]??=[])
     if(!names.includes(target))names.push(target)
     creator.stopHelp()
    }
   }
  }
  const open=key=>{
   const item=make(key,[72,0,120])
   ed.commit([...world('world/world_000'),item],[item.id])
   panel.show('properties')
  }
  try{
   await check()
   panel.show('toy')
   await check()
   const thumb=document.querySelector('.thumb')
   creator.ask=true
   thumb.dispatchEvent(new PointerEvent('pointerdown',{bubbles:true,cancelable:true}))
   thumb.dispatchEvent(new MouseEvent('click',{bubbles:true,cancelable:true}))
   if(creator.ask||ed.held||document.querySelector('.context-help'))throw Error('Wand picked up a thumbnail')
   click('More categories')
   await check()
   panel.show('own')
   await check()
   panel.show('settings')
   await check()
   panel.show('main')
   open('start#28.14')
   await check()
   designer.open('path')
   await check()
   designer.open('audio')
   await check()
   panel.show('main')
   open('action/400_040403_l9260')
   await check()
   click('Flap')
   await check()
   click('Manual')
   await check()
   panel.show('main')
   open('action/990_destructa')
   await check()
   panel.show('toy')
   await check()
   panel.show('main')
   creator.instructions()
   if(!creator.steps)throw Error('No steps')
   await check()
   creator.instructions()
   creator.switch()
   await check()
   panel.show('detonators')
   await check()
   panel.show('main')
   creator.switch()
   for(const type of ['Walker','Driver','Pilot']){
    ed.load(type==='Walker'?'world/world_001':'start')
    creator.switch()
    const play=creator.play
    play.paused=true
    const a=play.units.find(a=>a.type===type&&a.movable)
    if(!a)throw Error('Missing actor '+type)
    play.choose(a)
    await check()
    creator.switch()
   }
  }finally{
   creator.stopHelp()
   audio.enabled=previous
  }
  return entries
 })
 await writeFile('analysis/help-'+page.viewportSize().width+'.json',JSON.stringify(results,null,1))
 const topics=[...new Set(Object.values(refs).filter(Boolean))].sort()
 const missing=topics.filter(id=>!results[id])
 assert.equal(topics.length,101)
 assert.deepEqual(missing,[])
 const covered=new Set()
 const named=(key,...buttons)=>{
  const names=results[refs[key]]
  for(const title of buttons)assert(names?.includes(title),JSON.stringify([key,names,title]))
  covered.add(refs[key])
 }
 // Address the native control and the browser label independently.
 // Multiple shape pictures reuse one dispatch ID in the host.
 const forms={
  frmButsEd:{
   but_select:'Choose',but_copy:'Copy',but_rotate:'Turn',but_undo:'Undo',but_redo:'Redo',
   Gotowebbutton:'LEGO website',but_bin:'Trash',But_quit:'Exit',But_Playquit:'Exit',
   But_photo:'Take photo',But_explode:'Detonators',But_clock:'Time of day',But_buildinstr:'Building instructions'
  },
  frmViz:{
   Pic_Centre:'Target',but_examine:'Examine','pic_Zoom(0)':'Zoom out','pic_Zoom(1)':'Zoom in',
   HomeButton:'Home view',imgPitch:'Look up or down','Pan(0)':'Move up','Pan(1)':'Move down',
   'Pan(2)':'Move left','Pan(3)':'Move right',Console:'Navigation ball',speedslider:'Navigation speed',
   Detailslider:'Detail',cycledisplay:'Display quality','But_selector(4)':'Accept settings'
  },
  frmWalker:{but_playpda2:'Viewpoints','But_viewpoints(0)':'First person','But_viewpoints(1)':'Follow','But_viewpoints(2)':'Track'},
  frmPDAEditmain:{
   'But_Topicscroll(0)':'Earlier categories','But_Topicscroll(1)':'More categories',
   But_LEGOBOX:'LEGO Toy Box',But_tutor:'Wizard Trainer','Playpdabut(2)':'Settings',BUT_MYLEGO:'My Toy Box',
   But_Propchange:'Action',PdaMainIcon:'Main menu',warescroller:'Scroll toy box','But_warescroll(0)':'Scroll up',
   'But_warescroll(1)':'Scroll down','TopicSelector.USER PAGE 1(0)':'Saved worlds','TopicSelector.USER PAGE 1(1)':'Saved models',
   'TopicSelector.USER PAGE 1(2)':'Save','TopicSelector.USER PAGE 1(3)':'Trash saved item','Playpdabut(0)':'Viewpoints'
  },
  frmDetonators:{'explodecolor(0)':'Colour spot','det(1)':'Explode Yellow','expl_clock(1)':'Timer Yellow','expl_bang(1)':'Random Yellow',But_Exit:'Main menu'},
  frmWiz:{'modeswitch(1)':'Build / Play','modeswitch(2)':'Build / Play',Wizard:'Wizard help'},
  frmMinifig:{
   'But_minifig_form(0)':'Face','But_minifig_form(1)':'Jacket','But_minifig_form(2)':'Trousers',
   'But_minifig_form(3)':'Left hand tool','But_minifig_form(4)':'Right hand tool',
   'But_minifig_form(5)':'Backpack','But_minifig_form(6)':'Headgear',
   'But_Minifig_pane(0)':'Sounds','But_Minifig_pane(1)':'Paths','But_Minifig_pane(2)':'Minifigure',
   'But_Minifig_pane(3)':'Minifigure',But_Exit:'Finish design',Pathradius:'Corner radius',
   Pathswivel:'Rotation',Pathwidth:'Width',Pathlength:'Length'
  },
  frmBuildinstructs:{'But_step(0)':'Previous step','But_step(1)':'Next step',PicPrint:'Print step',Quitmode:'Finish instructions'},
  frmdestructa:{Blast_Radius_Slider:'Blast radius',But_Exit:'Finish action'},
  frmHinge:{
   'But_Hinge_Mode(0)':'Manual','But_Hinge_Mode(2)':'Flap','But_Hinge_Mode(3)':'Spin',
   speedslider:'Speed',MinAngslider:'Minimum angle',Startslider:'Start point',MaxAngslider:'Maximum angle',
   But_Hinge_exit:'Finish action'
  }
 }
 for(const [form,names]of Object.entries(forms)){
  for(const [id,label]of Object.entries(names))named(form+'.'+id,label)
 }
 for(let index=0;index<4;index++){
  for(const [id,label]of ['Walk','Drive','Fly'].entries())named('frmMinifig.But_Minifig_type.'+index+'('+(id+1)+')',label)
 }
 ;['Worlds','Models','Bricks','Colours','Vehicles','Kits','Action bricks','Minifigures'].forEach((label,i)=>{
  named('frmPDAEditmain.TopicSelector.LEGO PAGE '+(i<4?1:2)+'('+(i%4)+')',label)
 })
 for(const [key,name]of [
  ['But_Minifig_seated(0)','Stand'],['But_Minifig_seated(1)','Sit'],
  ['but_minifig_pathtype(0)','Oval path'],['but_minifig_pathtype(1)','Figure eight'],
  ['but_minifig_pathtype(2)','Follow roads'],
  ['but_minifig_sound(3)','Greeting'],['but_minifig_sound(4)','Collision'],['but_minifig_sound(5)','Random']
 ])named('frmMinifig.'+key,name)
 named('frmHinge.But_Mode(1)','Remember angle')
 named('frmHinge.But_Mode(0)','Reset angle')
 for(const type of ['Walker','Driver','Pilot']){
  named('frmWalker.viewcontrol.'+type+'(0)',type+' Automatic control')
  named('frmWalker.viewcontrol.'+type+'(1)',type+' User control')
 }
 assert.deepEqual([...covered].sort(),topics)
 console.log('Wand',topics.length,'VB topics on',Object.values(results).flat().length,'browser targets',page.viewportSize().width)
}
