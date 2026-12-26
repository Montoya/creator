// Collect the final hit rectangles from ordinary desktop test screens.
// Inspect the button and its ancestors, since an overlay can intercept
// an edge even when a control is at the correct form coordinates.
import {mkdir,writeFile} from 'node:fs/promises'
import {relative,dirname,join} from 'node:path'

export function recordControls(page){
 const engine=page.context().browser().browserType().name()
 const root=join('analysis','frames',engine==='chromium'?'':engine)
 const save=page.screenshot.bind(page)
 page.screenshot=async options=>{
  const output=await save(options)
  if(!options?.path)return output
  const name=relative(root,options.path)
  if(name.startsWith('..')||!name.endsWith('.png'))return output
  const path=join('analysis','control-map',engine,name.slice(0,-4)+'.json')
  const info=await page.evaluate(()=>{
   const records=[]
   const main=document.querySelector('main')
   const box=main.getBoundingClientRect()
   const scale=box.width/main.offsetWidth
   for(const node of main.querySelectorAll('button,input,[role="slider"],#world')){
    const r=node.getBoundingClientRect()
    if(!r.width||!r.height||getComputedStyle(node).visibility==='hidden')continue
    const fixed=[r.x-box.x,r.y-box.y,r.width,r.height].map(v=>Math.round(v/scale))
    const [x,y,w,h]=fixed
    // At 1:1 the original form's mouse events have integer coordinates.
    // A fractional query can cover the first pixel of an adjacent button.
    const test=(xx,yy)=>node.contains(document.elementFromPoint(box.x+(x+xx)*scale,box.y+(y+yy)*scale))
    const bits=[0,h>>1,h-1].flatMap(j=>[0,w>>1,w-1].map(i=>+test(i,j))).join('')
    const pic=node.querySelector('img')?.getAttribute('src')?.split('/').at(-1)
    records.push({name:node.getAttribute('aria-label')||node.title||node.id||node.textContent,
     rect:fixed,area:node.closest('[id]')?.id,disabled:!!node.disabled||!!node.closest('[inert]'),
     help:node.closest('[data-help]')?.dataset.help,probes:bits,picture:pic})
   }
   return {width:main.offsetWidth,integerPixels:true,controls:records}
  })
  await mkdir(dirname(path),{recursive:true})
  await writeFile(path,JSON.stringify(info,null,2)+'\n')
  return output
 }
}
