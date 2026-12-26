import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'

export async function toolbarCheck(page){
 const native=JSON.parse(await readFile('analysis/cad/toolbar.json'))
 const width=page.viewportSize().width
 const images=JSON.parse(await readFile('analysis/image-lists.json')).tables[width]
 const cases=await page.evaluate(async names=>{
  const {toolbar}=await import('/src/tools.js')
  const {ui}=await import('/src/controls.js')
  const results=[]
  const labels={BIN:'Trash',SELECT:'Choose',COPY:'Copy',ROTATE:'Turn',UNDO:'Undo',REDO:'Redo',QUIT:'Exit',
   PLAYQUIT:'Exit',PHOTO:'Take photo',EXPLODE:'Detonators',WEB:'LEGO website',STEPS:'Building instructions'}
  const {setInterval,clearInterval}=window
  try{
   for(const name of names){
    for(let run=0;run<4;run++){
     const hover=run<2
     // The browser link and close dialog are handled by their Click events.
     if(!hover&&['WEB','QUIT','PLAYQUIT'].includes(name))continue
     const play=['PHOTO','EXPLODE','PLAYQUIT'].includes(name)
     let actions=[],ms,tick,restores=0
     const app={
      ed:{mode:'single',selection:[1],choose(m){this.mode=m;actions.push(['choose'])}},
      play:play?{day:'DAY'}:null,timers:creator.timers,
      panel:{page:'main',canUndo:3,cancelChoice(){restores++},show(v){actions.push(['show',v])}},
      audio:{event(){}},command:(m,v)=>actions.push(['marker',m,v])
     }
     toolbar(app)
     const buttons=Array.from(ui.tools.querySelectorAll('button'))
     const button=buttons.find(el=>el.title===labels[name])
     const file=el=>el?.getAttribute('src')?.split('/').pop().split('.')[0]
     const read=()=>[file(button.firstChild),file(ui.tools.querySelector('img[src*="LED_'+innerWidth+'_'+name+'_"]')),actions.splice(0)]
     window.setInterval=(fn,interval)=>{tick=fn;ms=interval;return 123}
     window.clearInterval=id=>{if(id===123)tick=null}
     const [initial,led]=read()
     if(hover)button.onpointerenter()
     else button.click()
     if(restores!==Number(!play&&!hover))throw Error('Unexpected pending placement reset for '+name)
     const start=read(),steps=[]
     while(tick&&steps.length<40){
      if(steps.length===1){
       if(['BIN','STEPS'].includes(name)&&run%2===1)app.ed.selection=[]
       if(['UNDO','REDO'].includes(name)&&run%2===0)app.panel.canUndo=0
       app.buildControls?.()
      }
      tick()
      steps.push(read())
     }
     results.push({name,run,initial,led,start,steps,ms,expectedMs:app.timers[name].ms})
    }
   }
  }finally{window.setInterval=setInterval;window.clearInterval=clearInterval;toolbar(creator)}
  return results
 },Object.keys(native))
 let ticks=0
 for(const {name,run,initial,led,start,steps,ms,expectedMs}of cases){
  const trace=native[name][run]
  assert.equal(ms,expectedMs)
  assert.deepEqual(start,[initial,led,[]],name+' changed before first tick')
  assert.equal(steps.length,trace.length,name+' tick count')
  let frame=initial,lamp=led
  for(const [i,[tag,active,events]]of trace.entries()){
   const actions=[]
   for(const [op,a,b,c]of events){
    if(op==='picture'){
     const file=images['frmButsEd.'+b+'.ListImages'][c-1]
     if(a.toLowerCase().startsWith('led'))lamp=file
     else frame=file
    }
    if(op==='marker')actions.push([op,a,b])
    if(op==='show'&&a==='frmDetonators')actions.push(['show','detonators'])
    if(op==='choose')actions.push(['choose'])
   }
   if(!active&&name==='SELECT')frame='BUT_'+width+'_SELECT_'+(run<2?'SINGLE':'STRUCTURE')
   assert.deepEqual(steps[i],[frame,lamp,actions],name+' run '+run+' tick '+i+' tag '+tag)
   ticks++
  }
 }
 const original=JSON.parse(await readFile('analysis/cad/toolbar-modes.json'))
 const observed=await page.evaluate(async rows=>{
  const {toolbar}=await import('/src/tools.js')
  const {selectModes}=await import('/src/commands.js')
  const answers=[]
  const choose=document.querySelector('#tools button[title=Choose]')
  const click=el=>el.click()
  let last
  for(const {basic,advanced,action}of rows){
   if(last!==basic+':'+advanced){
    creator.ed.choose(selectModes[basic])
    last=basic+':'+advanced
   }
   if(action){
    if(!creator.closeModes)choose.dispatchEvent(new PointerEvent('pointerdown',{button:2,buttons:2,cancelable:true,bubbles:true}))
    const title=['','Rectangle up','Rectangle down','Triangle up','Triangle down','','Same colour'][action]
    click(document.querySelector('#tools button[title="'+title+'"]'))
   }else{
    const {setInterval,clearInterval}=window
    let tick
    try{
     window.setInterval=fn=>{tick=fn;return 123}
     window.clearInterval=id=>{if(id===123)tick=null}
     click(choose)
     for(let i=0;tick&&i<12;i++)tick()
    }finally{window.setInterval=setInterval;window.clearInterval=clearInterval}
   }
   answers.push([selectModes.indexOf(creator.ed.mode),choose.firstChild.src.split('/').pop().split('.')[0],selectModes.indexOf(creator.ed.basicMode)])
  }
  creator.ed.choose('single')
  toolbar(creator)
  return answers
 },original)
 assert.deepEqual(observed,original.map(({events,tags})=>{
  const [pic,mode,marker]=events
  assert.deepEqual(marker,['marker',0,4])
  assert.deepEqual(mode.slice(0,3),['mode','SCL Master Controller','SelectMode'])
  return [mode[3],images['frmButsEd.'+pic[2]+'.ListImages'][pic[3]-1],Number(tags['frmButsEd.Basic_select_holder'])]
 }))
 console.log(observed.length,'basic and advanced button actions, tags, images and SelectMode values matched')
 console.log(width,cases.length,'hover/click and enable-state sequences,',ticks,'original timer ticks matched')
}
