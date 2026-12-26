// Exercise frmWalker with the first two flight deck images still
// loading, independently of the CD screenshot tests and frame replay.
import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'

export async function coldInstruments(page){
 const {events}=JSON.parse(await readFile('analysis/cad/examine.json'))
 const {tables}=JSON.parse(await readFile('analysis/image-lists.json'))
 const list=tables[page.viewportSize().width]['frmViz.Examine_list.ListImages']
 const actual=await page.getByRole('button',{name:'Examine',exact:true}).evaluate((button,events)=>{
  const {view}=creator
  const active=view.navigator
  try{
   return events.map(([dial])=>{
    view.navigator={dial}
    view.onCamera(true)
    if(view.navigator.dial!==null)throw Error('Examine picture was not consumed')
    return button.firstChild.getAttribute('src')
   })
  }finally{view.navigator=active}
 },events)
 assert.deepEqual(actual,events.map(([,frame])=>'./art/'+list[frame-1]+'.png'))
 console.log(events.length,'Examine pictures matched the VB5 event handler')
 const blocked=/\/art\/(?:AH_(?:800|1024)-1|ART_HOR_(?:800|1024))\.png$/
 let release
 const delivery=new Promise(resolve=>{release=resolve})
 const files=new Set()
 const delay=async route=>{
  files.add(route.request().url())
  await delivery
  await route.continue()
 }
 await page.route(blocked,delay)
 try{
  const initial=await page.evaluate(()=>{
   creator.stopHelp()
   creator.audio.enabled=false
   creator.ed.load('world/world_004')
   creator.switch()
   const play=creator.play
   play.paused=true
   const pilot=play.units.find(a=>a.isPilot)
   play.choose(pilot)
   const d=play.instruments
   const [x,y,w,h]=d.horizonRect
   const ink=()=>{
    const p=d.ctx.getImageData(x,y,w,h).data
    let blue=0,green=0
    for(let i=0;i<p.length;i+=4){
     if(p[i+2]>p[i+1]&&p[i+2]>p[i])blue++
     if(p[i+1]>p[i]&&p[i+1]>p[i+2])green++
    }
    return [blue,green]
   }
   window.inspectFlight=ink
   return [play.instrumentClock.tick,...ink()]
  })
  assert.deepEqual(initial,[0,0,0])
 }finally{release()}
 await page.waitForFunction(()=>inspectFlight().every(n=>n>400))
 await page.unroute(blocked,delay)
 assert.equal(files.size,2)
 const result=await page.evaluate(async()=>{
  const {play}=creator,clock=play.instrumentClock
  const {compass}=await import('/src/instruments.js')
  const level=clock.horizon
  const first=[play.elapsed,clock.tick,clock.angle,level.index,level.top]
  play.instruments.update(clock.start+100)
  const [bearing,arm,pose]=[clock.heading,clock.speedNeedle,clock.horizon]
  const pilot=play.subject
  const pilotState=play.instruments.ctx.canvas.toDataURL()
  // Changing the camera redraws the control without a timer message.
  play.elapsed+=100
  creator.panel.show('follow')
  const unchanged=play.instruments.ctx.canvas.toDataURL()===pilotState
  const walker=play.units.find(a=>a.walker)
  play.choose(walker)
  const prior=clock.heading===bearing
  play.instruments.update(clock.start+100)
  const follows=clock.heading!==bearing&&String(clock.heading)===String(compass(walker.runtime.props.BEARING||0))
  play.choose(play.units.find(a=>a.type==='Driver'&&a.movable))
  const kept=clock.speedNeedle===arm
  const ink=()=>play.instruments.ctx.getImageData(arm[0]+12,arm[1]+7,1,1).data[3]
  const before=ink()
  play.instruments.update(clock.start+100)
  const faster=clock.speedNeedle!==arm
  const after=ink(),stationary=clock.horizon===pose
  play.choose(pilot)
  play.instruments.update(clock.start+100)
  return {first,unchanged,prior,follows,kept,faster,stationary,arm,before,after,second:clock.speedNeedle}
 })
 const large=page.viewportSize().width===1024
 // Line control writes in the original program at 005a4c19 / 005a4d85.
 assert.deepEqual(result,{first:[0,0,null,0,large?121:94],unchanged:true,
  prior:true,follows:true,kept:true,faster:true,stationary:true,before:255,after:0,
  arm:large?[134,153,151.55165100097656,162.58851623535156]:[104,119,121.55165100097656,128.58851623535156],
  second:large?[134,153,144.80604553222656,169.8294219970703]:[104,119,114.80604553222656,135.8294219970703]})
 console.log('Level flight deck with delayed pictures, instrument handovers and timer samples passed')
}
