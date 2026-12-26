// Successive clicks in the original Windows form, with a second
// button partway through each Examine turn. Preserve the camera,
// cursor indicators and viewer locals between every pair of presses.
import {mkdir,readFile,writeFile} from 'node:fs/promises'
import assert from 'node:assert/strict'

export const turns=[
 [9,1],[9,10],[8,1],[9,3],[9,8],[8,9],[9,7],[8,4],
 [9,2],[9,6],[8,5],[9,10],[8,10],[8,3],[8,9],[9,1]
]
const labels=['','target','out','in','up','down','left','right','clockwise','examine','home']
const centres=[null,[658,446],[354,459],[354,434],[658,414],[660,480],[627,447],[694,446],[423,439],[423,439],[734,421]]

export async function cameraClock(page){
 // The scripted clock can deliver several GL frames within a single
 // real display refresh. Let the compositor present the last one.
 await page.evaluate(()=>{
  const request=requestAnimationFrame.bind(window)
  window.afterPaint=()=>new Promise(done=>request(()=>request(()=>done())))
 })
 const start=new Date(2020,0,1)
 await page.clock.install({time:start})
 await page.clock.pauseAt(new Date(+start+1700))
 await page.evaluate(()=>creator.stopHelp())
}

export async function captureExamine(page){
 const width=page.viewportSize().width
 const engine=page.context().browser().browserType().name()
 const folder='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'examkeys'+width+'/'
 await mkdir(folder,{recursive:true})
 await cameraClock(page)
 const click=async code=>{
  const [x,y]=centres[code].map(n=>Math.round(n*width/800))
  const button=code===8?'right':'left'
  await page.mouse.move(x,y)
  await page.mouse.down({button})
  await page.clock.runFor(85)
  await page.mouse.up({button})
 }
 const results={}
 for(const [i,[a,b]] of turns.entries()){
  const name=String(i+1).padStart(2,'0')+'-'+labels[a]+'-'+labels[b]
  await click(a)
  await page.clock.runFor(175)
  assert(await page.evaluate(()=>creator.view.navigator?.vm.offset===3564),name+' rotation')
  await click(b)
  await page.mouse.move(17,75)
  await page.clock.runFor(1100)
  const row=await page.evaluate(async()=>{
   const {view,ed}=creator
   const {origin,unit}=await import('/src/data.js')
   const {x,y,z}=view.camera.position
   const pos=[x,y,-z].map((v,i)=>Math.round(v*unit)+origin[i])
   await Promise.all([...document.images].filter(img=>img.src).map(img=>img.decode()))
   return [pos,view.azimuth,view.range,ed.targeting,!!view.navigator]
  })
  console.log(name,JSON.stringify(row))
  assert.deepEqual(row.slice(-2),[false,false],name)
  results[name]=row
  await page.evaluate(()=>afterPaint())
  await page.screenshot({path:folder+name+'.png'})
 }
 await writeFile(folder+'eyes.json',JSON.stringify(results,null,2))
 if(process.argv.includes('--check-eyes'))await compareEyes(width+'-examkeys',results)
}

// Read the last lens at each completed Windows frame after the
// browser has finished. No recorded positions enter the camera.
export async function compareEyes(profile,results){
 const refs=JSON.parse(await readFile('scripts/desktop-frames.json','utf8'))[profile]
 const run=Object.values(refs)[0][0]
 const {interval}=JSON.parse(await readFile('analysis/windows/'+run+'.json','utf8'))
 const {frames,eyes}=JSON.parse(await readFile('analysis/windows/frames/'+run+'/timing.json','utf8'))
 const times=new Map(frames.map(([ms,id])=>[id,ms]))
 const lenses=[...new Map(eyes.map(row=>[row[0],row])).values()].reverse()
 for(const key of Object.keys(results)){
  if(!(key in refs))assert(key.replace(/-flash$/,'') in refs||key+'-flash' in refs,key)
 }
 for(const key of Object.keys(refs)){
  const [pos,yaw]=results[key]
  const [folder,n]=refs[key]
  assert.equal(folder,run)
  const row=lenses.find(([id])=>times.get(id)<n*interval*1000)
  const word=Math.round(yaw*32768/Math.PI)<<16>>16
  assert.deepEqual([...pos,word],[...row.slice(5,8),row[10]],run+' '+key)
 }
 console.log(run,Object.keys(results).length,'Windows eye positions and yaw angles matched')
}
