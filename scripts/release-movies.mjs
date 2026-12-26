// Use the movie gallery through the controls exposed in the release.
// The only input to the player is the selection, Play, Pause and seeking.
import {readFile} from 'node:fs/promises'
import assert from 'node:assert/strict'

export async function releaseMovies(p){
 const ref=JSON.parse(await readFile('analysis/films.json'))
 const click=name=>p.getByRole('button',{name,exact:true}).click()
 await p.keyboard.press('?')
 await click('View movies')
 const entries=p.locator('.lessons button')
 const length=await entries.count()-1
 assert.equal(length,Object.keys(ref).length)
 const film=p.locator('.film-gallery canvas.film')
 const seek=p.getByRole('slider',{name:'Seek movie'})
 const used=new Set()
 const picture=async()=>{
  return film.evaluate(canvas=>{
   const {width,height}=canvas
   const bytes=canvas.getContext('2d').getImageData(0,0,width,height).data
   let code=-1
   for(let i=0;i<bytes.length;i++){
    if((i&3)===3)continue
    code^=bytes[i]
    for(let k=0;k<8;k++)code=code&1?0xedb88320^(code>>>1):code>>>1
   }
   return [width,height,+canvas.dataset.frame,(code^-1)>>>0]
  })
 }
 for(let i=0;i<length;i++){
  if(i)await entries.nth(i).click()
  await p.waitForFunction(()=>+document.querySelector('.film-gallery canvas.film')?.dataset.frame>0)
  await click('Pause movie')
  const sample=await picture()
  await seek.focus()
  await p.keyboard.press('Home')
  await p.waitForFunction(()=>document.querySelector('.film-gallery canvas.film')?.dataset.frame==='0')
  const first=await picture()
  await p.keyboard.press('End')
  await p.waitForFunction(()=>+document.querySelector('.film-gallery canvas.film')?.dataset.frame>0)
  const last=await picture()
  const matches=Object.keys(ref).filter(key=>{
   const {width,height,frames}=ref[key]
   return last[2]===frames.length-1&&[first,sample,last].every(([w,h,j,c])=>
    w===width&&h===height&&frames[j]===c)
  })
  assert.equal(matches.length,1,JSON.stringify({i,first,sample,last,matches}))
  assert(!used.has(matches[0]))
  used.add(matches[0])
 }
 await p.keyboard.press('Escape')
 await film.waitFor({state:'detached'})
 console.log('Release gallery played, paused and sought to both ends of',used.size,'distinct movies with matching RGB')
}
