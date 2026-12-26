import {holdPlay,advancePlay,measureMotion} from './desktop-motion.mjs'
import {switchRocker} from './rocker-check.mjs'

// Time inputs inferred from the rotating dish (SCL 073) and tower
// lamps (SCL 063) before the first car leaves its starting position.
// These are reproducible matching streams, not recovered clock readings.
const recordings={
 '800-32':['softwin',48,5200,90,18],
 '800-16':['guest800',35,5200,114,31],
 '1024-32':['menu1024',54,5200,114,5],
 '1024-16':['menu16',54,5200,50,12]
}

export async function firstPlay(page,shot){
 const key=page.viewportSize().width+'-'+(process.argv.includes('--depth16')?16:32)
 const [folder,frame,seed,period,steps]=recordings[key]
 const option=(name,value)=>Number(process.argv.find(arg=>arg.startsWith(name+'='))?.slice(name.length+1)||value)
 await holdPlay(page,option('--seed',seed))
 await switchRocker(page)
 await page.waitForFunction(()=>creator.play?.paused)
 const initial=await page.evaluate(ms=>{
  const {play}=creator
  const prior=play.frameMs
  play.frameMs=ms
  return prior
 },option('--period',period))
 if(!shot){
  const reference=process.argv.find(arg=>arg.startsWith('--frames='))?.slice(9)
  if(!reference)return measureMotion(page,folder,[frame,frame+1,frame+2],110)
  const [group,...numbers]=reference.split(',')
  if(!numbers.length||numbers.some(id=>!/^\d+$/.test(id)))throw Error('Expected --frames=folder,frame,...')
  return measureMotion(page,group,numbers.map(Number),option('--ticks',110))
 }
 await advancePlay(page,steps)
 await shot('play')
 await page.evaluate(prior=>{
  creator.play.frameMs=prior
  creator.play.paused=false
 },initial)
}
