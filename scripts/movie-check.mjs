import {strict as assert} from 'node:assert'
import {readFileSync} from 'node:fs'

export async function movieCheck(page){
 const reference=JSON.parse(readFileSync('analysis/films.json'))
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 await page.keyboard.press('?')
 await click('View movies')
 await page.waitForFunction(()=>creator.trainer.player?.track.currentTime>.05)
 await click('Pause movie')
 const seek=page.getByRole('slider',{name:'Seek movie'})
 await seek.focus()
 await page.keyboard.press('End')
 await page.waitForFunction(()=>creator.trainer.player.next===creator.trainer.player.film.count-1)
 await page.keyboard.press('Home')
 await page.waitForFunction(()=>creator.trainer.player.canvas.dataset.frame==='0')
 await click('Play movie')
 await page.waitForFunction(()=>creator.trainer.player.track.currentTime>.05)
 const result=await page.evaluate(async refs=>{
  const table=Uint32Array.from({length:256},(_,n)=>{
   for(let i=0;i<8;i++)n=(n&1)?0xedb88320^(n>>>1):n>>>1
   return n
  })
  function crc(data){
   let code=-1
   for(let j=0;j<data.length;j+=4){
    for(let k=0;k<3;k++)code=(code>>>8)^table[(code^data[j+k])&255]
    if(data[j+3]!==255)throw Error('Transparent movie pixel')
   }
   return (code^-1)>>>0
  }
  const trainer=creator.trainer
  const buttons=document.querySelectorAll('.lessons button')
  let count=0,pixels=0
  for(let i=0;i<trainer.list.length;i++){
   const previous=trainer.player
   buttons[i].click()
   if(!previous.track.paused||previous.canvas.isConnected)throw Error('Movie still playing')
   const p=trainer.player
   await p.play()
   p.track.pause()
   const {width,height,frames}=refs[p.name]
   if(p.canvas.width!==width||p.canvas.height!==height||!p.track.duration)throw Error(p.name)
   for(let j=0;j<frames.length;j++){
    p.paint(j,await p.film.frame(j))
    const rgba=p.ctx.getImageData(0,0,width,height).data
    if(crc(rgba)!==frames[j])throw Error(p.name+' frame '+j)
    count++
    pixels+=width*height
   }
   if(p.film.cache.size>2)throw Error('Frame cache grew')
  }
  return {count,pixels,movies:trainer.list.length}
 },reference)
 assert.equal(result.movies,22)
 assert.equal(result.count,2598)
 await page.keyboard.press('Escape')
 assert.equal(await page.evaluate(()=>creator.trainer.player||creator.trainer.frame),null)
 console.log('Movie controls, playback cleanup and RGB comparisons',result)
}
