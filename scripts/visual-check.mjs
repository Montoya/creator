import {mkdir,writeFile} from 'node:fs/promises'
import assert from 'node:assert/strict'

// The opening frame of tutorial/leftmou_2.avi is a 188-pixel square
// cutout. Estimate the original camera from the projected corners of
// the 2x4 and 2x2, without stretching the crop to fill a viewport.
export async function referenceCheck(page){
 const folder='analysis/frames'
 await mkdir(folder,{recursive:true})
 const metrics=await page.evaluate(async()=>{
  const {view,ed}=creator
  const {world,make}=await import('/src/data.js')
  const big=view.canvas.width===608
  const [cx,cy,x,r,pitch]=big?[104,138.5,.557,19.951,.475]:[108,138.5,.74,15.42,.483]
  const left=view.canvas.width/2-cx,top=view.canvas.height/2-cy
  const red=make('bricks/00020403_l300100',[72,0,120],3)
  red.color=1
  const yellow=make('bricks/00020203_l300300',[76,0,120])
  ed.commit([...world('world/world_000'),red,yellow],[yellow.id])
  view.restore({focus:[74+x,1.2,120],azimuth:0,pitch,range:r})
  view.studs.limit=25
  view.draw()
  const crop=document.createElement('canvas')
  crop.width=crop.height=188
  const ctx=crop.getContext('2d')
  // Odd viewport dimensions put the center halfway across a pixel.
  // Read whole source pixels to preserve exact driver palette entries.
  ctx.drawImage(view.canvas,-Math.round(left),-Math.round(top))
  const colors={}
  const pixels=ctx.getImageData(0,0,188,188).data
  let minX=188,minY=188,maxX=0,maxY=0
  for(let k=0;k<pixels.length;k+=4){
   const [r,g,b]=pixels.subarray(k,k+3)
   const color=[r,g,b].join(',')
   colors[color]=(colors[color]||0)+1
   if(r<80)continue
   const x=k/4%188,y=Math.floor(k/4/188)
   minX=Math.min(minX,x);maxX=Math.max(maxX,x)
   minY=Math.min(minY,y);maxY=Math.max(maxY,y)
  }
  return {big,png:crop.toDataURL(),box:[minX,minY,maxX,maxY],colors}
 })
 const {big,png,box,colors}=metrics
 const depth=[8,15,16].find(d=>process.argv.includes('--depth'+d))||32
 await writeFile(folder+'/leftmou-'+(big?'1024':'800')+(depth===32?'':'-'+depth)+'.png',Buffer.from(png.split(',')[1],'base64'))
 console.log({box,colors})
 // The ground routine overlays darker studs at close range. Both shades
 // map to the same green on an indexed screen.
 const [floor,stud,red,side,yellow]={
  32:['21,120,16','19,107,13','219,29,0','169,23,0','255,218,0'],
  16:['16,121,16','16,105,8','222,28,0','172,20,0','255,218,0'],
  15:['16,123,16','16,107,8','222,24,0','173,16,0','255,222,0'],
  8:['0,102,0',null,'204,51,0','153,0,0','255,204,0']
 }[depth]
 if(stud)assert.equal(colors[stud],big?3085:2476)
 assert.equal(colors[floor]+(stud?colors[stud]:0),big?29530:29666)
 assert.ok(colors[red]>1300)
 assert.ok(colors[side]>2000)
 assert.ok(colors[yellow]>600)
 for(const [i,v] of [46,119,182,163].entries())assert.ok(Math.abs(box[i]-v)<=2)
 assert.ok(colors['255,255,255']>=150)
}
