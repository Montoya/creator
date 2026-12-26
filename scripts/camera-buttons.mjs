// Test pointer capture on the actual zoom and pan buttons. The guest
// supplies only the starting eye and button durations to the page.
import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'
import {holdPlay} from './desktop-motion.mjs'
import {switchRocker} from './rocker-check.mjs'

export async function cameraButtons(page){
 const data=async name=>JSON.parse(await readFile('analysis/cad/'+name+'.json'))
 const routes=await data('camera-wall')
 const [[key,turn,delta]]=(await data('obstructions/cases'))[1]
 const buttons=['','','Zoom out','Zoom in','Move up','Move down','Move left','Move right']
 let cases=0,steps=0
 for(const [[eye,angles,distance,actions,play],reference] of routes){
  if(!play||actions.some(([id])=>!buttons[id]))continue
  await page.evaluate(async({eye,angles,distance,key,turn,delta})=>{
   const {ed,view}=creator
   const {make,unit,origin,sub,sum,scale}=await import('/src/data.js')
   ed.clear()
   const base=[75,0,150]
   ed.commit([make(key,base,turn),make('bricks/00020203_l300300',sum(base,delta))],[])
   const pitch=angles[0]*Math.PI/32768,azimuth=-angles[1]*Math.PI/32768,range=distance/unit
   const c=Math.cos(pitch)
   const displacement=scale([Math.sin(azimuth)*c,Math.sin(pitch),-Math.cos(azimuth)*c],range)
   view.restore({focus:sub(scale(sub(eye,origin),1/unit),displacement),range,pitch,azimuth})
  },{eye,angles,distance,key,turn,delta})
  await holdPlay(page)
  await switchRocker(page)
  const next=async n=>page.evaluate(async n=>{
   const {play,view}=creator
   const {cameraWords}=await import('/src/view.js')
   const {unit,origin}=await import('/src/data.js')
   const out=[]
   if(!play.paused)throw Error('Expected a paused game')
   for(let i=0;i<n;i++){
    play.step()
    view.draw()
    const {x,y,z}=view.camera.position
    const [tilt,pan]=cameraWords(view.camera)
    out.push([!!view.navigator,...[x,y,-z].map((v,j)=>Math.round(v*unit)+origin[j]-50),tilt,-pan<<16>>16])
   }
   return out
  },n)
  const actual=[]
  for(const [id,hold] of actions){
   await page.getByRole('button',{name:buttons[id],exact:true}).hover()
   await page.mouse.down()
   actual.push(...await next(hold))
   await page.mouse.move(5,75)
   await page.mouse.up()
   actual.push(...await next(1))
   assert.equal(actual.at(-1)[0],false)
  }
  assert.equal(actual.length,reference.length)
  for(let i=0;i<actual.length;i++)assert.deepEqual(actual[i],reference[i].slice(0,6),'route '+cases+' at '+i)
  steps+=actual.length
  cases++
  await switchRocker(page)
 }
 assert.equal(cases,5)
 console.log(cases,'camera button sequences and',steps,'rendered camera positions matched SS3D')
}
