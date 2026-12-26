import {captureDetail,rememberDetail,previewDetail} from './detail.js'
import {readBackup} from './backup.js'
import {notice,modal} from './controls.js'
import {geometryFor} from './geometry.js'
import {cameraWords} from './numeric.js'
import {nativeNames,photoBitmap} from './bitmap.js'

const names=new Set()
function reserve(mode){
 const pair=nativeNames(mode,new Date(),names)
 names.add(pair.picture)
 return pair
}

function download(name,content,type){
 const link=document.createElement('a')
 const url=URL.createObjectURL(new Blob([content],{type}))
 link.href=url;link.download=name
 link.click()
 setTimeout(()=>URL.revokeObjectURL(url),3000)
}
export function saveBitmap(app){
 const {highlight,uniforms}=app.view
 const visible=highlight.visible
 try{
  // Controller 913 removes HiLite before invoking SavePic(19).
  highlight.visible=false
  const bytes=photoBitmap(app.capture(),uniforms.paletteIndex.value)
  download(reserve(0).picture,bytes,'image/bmp')
 }finally{
  highlight.visible=visible
  app.view.invalidate()
 }
}
export function saveFile(app){
 const {ed}=app
 const {current,model:snapshot,lastImport,detached}=ed
 const selected=ed.savedSelection
 const model=ed.savedPieces
 const camera=ed.view.snapshot()
 const save=async (pieces,isModel,pair=false)=>{
  try{
   // Snapshot the preview before waiting for the optional native
   // templates. A new edit during the wait belongs to the next save.
   const springYaw=app.view.spring(cameraWords(app.view.camera)[1])
   const detail=captureDetail(app.view.items.values())
   const preview=pair&&previewDetail(app.view.items,()=>
    app.thumbnail(pieces,isModel,photoBitmap,{deferResize:true}))
   const {loadTemplates,writeLca}=await import('./lca.js')
   await loadTemplates()
   const data=writeLca(pieces,isModel,{detail,lastImport,scene:model,detached,springYaw})
   if(pair){
    const {zipSync}=await import('three/addons/libs/fflate.module.js')
    const name=reserve(isModel?1:2)
    const archive=zipSync({[name.save]:data,[name.picture]:preview},{level:0})
    download(name.save.slice(0,-4)+'.zip',archive,'application/zip')
   }else download(isModel?'Creator-model.lca':'Creator-world.lca',data,'application/octet-stream')
   if(!isModel)ed.markSaved(snapshot)
  }catch(err){notice(err.message||'Cannot write this file.')}
 }
 const buttons=[['World (.lca)',()=>save(model,false)]]
 if(selected.length)buttons.push(['Selection (.lca)',()=>save(selected,true)])
 buttons.push(['World with preview (.zip)',()=>save(model,false,true)])
 if(selected.length)buttons.push(['Selection with preview (.zip)',()=>save(selected,true,true)])
 buttons.push(['Browser backup (.json)',()=>{
  const pieces=rememberDetail(model,ed.view.items)
  download('Creator.json',JSON.stringify({version:1,current,lastImport,model:pieces,camera}),'application/json')
  ed.markSaved(snapshot)
 }],['Return'])
 modal('Save to file',[
  'Each ZIP contains a Creator save and its matching picture. Open the ZIP or the .lca here. Click in the world to place a model.',
  'The Windows game opened a test world and a two-brick model. Keep a JSON backup before transferring your own builds.'
 ],buttons)
}
// Read only the stored, flat filenames written by the paired exporter.
// My Toy Box also accepts the two loose files saved by the Windows game.
async function nativeFiles(file,picture,shelf){
 let bytes=new Uint8Array(await file.arrayBuffer()),preview
 let source=file.name
 if(/\.zip$/i.test(file.name)){
  const {unzipSync}=await import('three/addons/libs/fflate.module.js')
  const names={}
  const files=unzipSync(bytes,{filter:entry=>{
   const match=/^[mw]\d{14}\.(lca|bmp)$/i.exec(entry.name)
   if(!match)return false
   const ext=match[1].toLowerCase()
   if(ext==='bmp'&&!shelf)return false
   if(names[ext]||entry.compression||entry.originalSize!==entry.size||entry.size>bytes.length)
    throw Error('Choose a ZIP made with Save to file.')
   names[ext]=entry.name
   return true
  }})
  bytes=files[names.lca]
  if(!bytes)throw Error('Choose a ZIP made with Save to file.')
  source=names.lca
  if(shelf&&names.bmp?.slice(0,-4).toLowerCase()===names.lca.slice(0,-4).toLowerCase())
   preview=files[names.bmp]
 }else if(picture&&file.name.slice(0,-4).toLowerCase()===picture.name.slice(0,-4).toLowerCase()){
  preview=new Uint8Array(await picture.arrayBuffer())
 }
 if(shelf&&!preview)throw Error('Select a matching .lca and .bmp together, or choose a Creator ZIP.')
 return {bytes,preview,source}
}

export function openFile(app,shelf=false){
 const input=document.createElement('input')
 input.type='file'
 input.accept=shelf?'.lca,.bmp,.zip':'.lca,.json,.zip'
 input.multiple=shelf
 input.onchange=async()=>{
  const files=Array.from(input.files)
  if(!files.length)return
  try{
   const file=files.find(f=>!/\.bmp$/i.test(f.name)),picture=files.find(f=>/\.bmp$/i.test(f.name))
   if(shelf&&!(files.length===1&&file&&/\.zip$/i.test(file.name)||
     files.length===2&&file&&/\.lca$/i.test(file.name)&&picture))
    throw Error('Select a matching .lca and .bmp together, or choose a Creator ZIP.')
   if(!file)throw Error('Choose a Creator save.')
   if(file.size>64*1024*1024||picture?.size>1024*1024)throw Error('The selected file is too large.')
   let data,image,filename
   if(/\.json$/i.test(file.name))data=readBackup(await file.text())
   else{
    const {loadTemplates,sceneFromLca}=await import('./lca.js')
    await loadTemplates()
    const {bytes,preview,source}=await nativeFiles(file,picture,shelf)
    filename=source
    if(preview)image=(await import('./shelf-picture.js')).importPicture(preview)
    data=sceneFromLca(bytes)
   }
   // Prepare unfamiliar shapes before replacing the live scene.
   for(const b of data.model)if(b.definition||b.changes){
    const g=geometryFor(b)
    const valid=g.attributes.position.array.every(Number.isFinite)
    g.dispose()
    if(!valid)throw Error('Invalid shape in save.')
   }
   if(app.play||app.steps)return
   if(shelf){
    const kind=data.world?'world':'models'
    if(await app.panel.addCard(kind,data.model,image,file.name,filename,data.lastImport)&&!app.play&&!app.steps){
     notice('')
     app.panel.change(data.world?0:1,true)
    }
    return
   }
   if(data.world){
    app.ed.requestWorld(()=>{
     notice('')
     app.panel.show('main')
     if(data.camera)app.view.restore(data.camera)
     else app.view.home()
     app.ed.replaceWorld(data.model,data.current||file.name,data.lastImport)
    })
   }else{
    app.panel.show('main')
    app.ed.hold(data.model)
    notice('Click in the world to place the model.')
   }
  }catch(e){
   notice(e instanceof RangeError||e instanceof TypeError?'Invalid Creator save.':e.message||'Unable to open this file.',4500)
  }
 }
 input.click()
}
