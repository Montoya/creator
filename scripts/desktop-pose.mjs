// Measure how much of a difference a one-unit change to the original
// integer eye or heading explains. This is independent of the pixel suite.
import {readFile} from 'node:fs/promises'
import assert from 'node:assert/strict'

export async function comparePose(page,name){
 assert(/^[a-z0-9_-]+\/\d{3}$/i.test(name))
 const data=await readFile('analysis/windows/frames/'+name+'.png')
 const results=await page.evaluate(async url=>{
  const {view:v}=creator
  const {rgb565}=await import('/src/display.js')
  const mask=rgb565?0xf8fcf8:0xffffff
  const {x,y,width:w,height:h}=v.viewport
  const img=new Image()
  img.src=url
  await img.decode()
  const canvas=document.createElement('canvas')
  canvas.width=w;canvas.height=h
  const ctx=canvas.getContext('2d')
  ctx.drawImage(img,-x,-y)
  const target=new Uint32Array(ctx.getImageData(0,0,w,h).data.buffer)
  const p=v.display.projector,cam=v.camera.clone()
  v.draw()
  const [a,b,c]=p.eye
  const [,yaw,,pitch,,roll]=p.angles
  const samples=[]
  // Probe candidates against the same visibility history. A diagnostic
  // camera must not commit any detail choices back to the active view.
  const begin=p.begin
  p.begin=function(...args){
   begin.apply(this,args)
   this.detailChannel=null
   this.mainDisplay=false
  }
  function difference(dx=0,dy=0,dz=0,dp=0,da=0,dr=0){
   cam.position.copy(v.camera.position)
   cam.position.x+=dx/80;cam.position.y+=dy/80;cam.position.z-=dz/80
   const words=[pitch+dp,yaw+da,roll+dr]
   v.floor.projectSky(cam,0,words)
   const sky=v.floor.material.uniforms.sky.value.image.data
   const {pixels}=p.scene(v,cam,0,words,sky)
   let n=0
   for(let i=0;i<target.length;i++)if((pixels[i]^target[i])&mask)n++
   const row=[n,dx,dy,dz,dp,da,dr]
   samples.push(row)
   return row
  }
  function measure(){
   const initial=difference()
   const changes={}
   if(initial[0]&&initial[0]<500){
    const surface=p.surface,paint=surface.paint
    const different=[]
    for(let i=0;i<target.length;i++)if((target[i]^surface.pixels[i])&mask)different.push(i)
    surface.paint=function(entry,depth,pass){
     const before=different.map(i=>this.pixels[i])
     paint.call(this,entry,depth,pass)
     const pixels=different.filter((i,j)=>before[j]!==this.pixels[i])
     if(!pixels.length)return
     const {node}=entry.record
     const key=[entry.mesh?.userData.brick?.key,node.id,node.shape].join('/')
     changes[key]=(changes[key]||0)+pixels.length
    }
    try{difference()}finally{delete surface.paint}
   }
   for(let i=0;i<6;i++)for(const k of [-4,-3,-2,-1,1,2,3,4]){
    const delta=[0,0,0,0,0,0];delta[i]=k;difference(...delta)
   }
   const best=()=>samples.sort((a,b)=>a[0]-b[0])[0]
   const [n,x0,y0,z0,tilt,angle,bank]=best()
   if(n){
    for(let i=-2;i<=2;i++)for(let j=-2;j<=2;j++)for(let k=-2;k<=2;k++){
     difference(x0+i,y0+j,z0+k,tilt,angle,bank)
    }
    best()
   }
   return {eye:[a,b,c],words:[pitch,yaw,roll],initial,best:samples.slice(0,4),changes}
  }
  try{return measure()}finally{
   delete p.begin
   v.draw()
  }
 },'data:image/png;base64,'+data.toString('base64'))
 console.log('Pose differences',name,JSON.stringify(results))
}
