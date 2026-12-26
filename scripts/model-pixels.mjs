// A model file uses its lower corner as the origin. Return it to that
// corner and compare colour and both depth buffers in the software view.
// The expected frame comes from the original model and the colour tables
// written by Windows AddBrick. Compare both a normal LCA import and a
// local My Toy Box card read back through browser storage.
import assert from 'node:assert/strict'
import {mkdir,writeFile,readFile} from 'node:fs/promises'
import {gunzipSync} from 'node:zlib'

const folder='analysis/cad/model-saves'

export async function modelPixels(page){
 const record=process.argv.includes('--export-reloads')
 const catalogue=[]
 if(record)await mkdir(folder,{recursive:true})
 const total=await page.evaluate(async record=>{
  const {lib,bounds,make,expand,world,sum,walk,register}=await import('/src/data.js')
  const {captureDetail,rememberDetail}=await import('/src/detail.js')
  const {restorePieces}=await import('/src/backup.js')
  const {shelfPieces}=await import('/src/shelf.js')
  const {loadTemplates,readLca,sceneFromLca,writeLca}=await import('/src/lca.js')
  const {allocateParts}=await import('/src/handles.js')
  await loadTemplates()
  const keys=Object.keys(lib.catalog).filter(key=>!/^(start$|world\/|myworlds\/)/.test(key))
  const {ed,view}=creator
  const base='world/world_000'
  const arrange=(items,key)=>{
   const floor=world(base)
   ed.replaceWorld(floor,base,key)
   const ids=items.map(b=>b.id)
   const parent=allocateParts(ed.savedPieces,items,ed.detached)
   ed.assembly.insert(ids,parent)
   ed.model=[...ed.model,...items]
   ed.sync()
   return ids
  }
  const {surface}=view.display.projector
  function frame(){
   view.presentSetup()
   return [surface.pixels,surface.depth.words,surface.overlay.words]
  }
  function differences(a,b){
   if(a.length!==b.length)throw Error('Frame size changed')
   let n=0
   for(let i=0;i<a.length;i++)if(a[i]!==b[i])n++
   return n
  }
  const hex=arr=>arr&&Array.from(arr,n=>n.toString(16).padStart(2,'0')).join('')
  function tables(n){
   const colors=n.colors??(n.ownColors?lib.meshes[n.shape].colors:null)
   return [hex(colors),n.tex?Object.values(n.tex).map(t=>t[0]):null]
  }
  function compareParts(label,parts,roots,expected,changes,after){
   let checked=0
   const override=new Map()
   for(const [i,b]of parts.entries()){
    // Object numbers can change on import. Match via the file's child
    // order, then check the actual private table on the displayed shape.
    const loaded=[...walk(view.items.get(b.id).geometry.userData.cad)]
    const saved=[...walk(roots[i])]
    if(loaded.length!==saved.length)throw Error(label+' hierarchy '+i)
    for(const [j,node]of saved.entries()){
     const id=node.id
     if(!expected[id])continue
     checked++
     const current=loaded[j]
     const wanted=(after&&changes[id])||expected[id]
     const values=tables(current)
     if(JSON.stringify(values)!==JSON.stringify(wanted))
      throw Error(label+' #'+id+(after?' loaded ':' selected ')+JSON.stringify({wanted,values}).slice(0,450))
     if(!after&&changes[id]){
      const [shades,textures]=changes[id]
      if(!shades||JSON.stringify(expected[id][1])!==JSON.stringify(textures))
       throw Error(label+' unexpected texture change #'+id)
      override.set(current,Uint8Array.from(shades.match(/../g),s=>parseInt(s,16)))
     }
    }
   }
   if(checked!==Object.keys(expected).length)throw Error(label+' attribute count '+checked+'/'+Object.keys(expected).length)
   return override
  }
  // Do not run the port's colour calculation to predict a reload.
  // Substitute only bytes recorded in the native program, on the first
  // mesh. Leave its points, projection, lighting and object order alone.
  function nativeImage(replacements){
   const project=surface.project
   surface.project=function(entry,model,frame,size,shades,words){
    const table=replacements.get(model.node)
    if(table){
     shades=shades.slice()
     for(const face of model.faces)if(face.id<=table.length)shades[face.offset]=table[face.id-1]
    }
    return project.call(this,entry,model,frame,size,shades,words)
   }
   try{return frame()[0].slice()}finally{surface.project=project}
  }
  // The palm's Build program restores its own joint coordinates after
  // AddBrick. First render the file exactly as saved. Then apply only
  // the pose writes captured by the Windows interpreter. This path
  // does not call sceneFromLca or the port's initializePalm.
  function palmImage(file,pos,key,pose,image,updates){
   function draw(edits){
    const root=readLca(file)
    const nodes=new Map([...walk(root)].map(n=>[n.id,n]))
    for(const [before,after]of edits){
     const n=nodes.get(before[0])
     const actual=[n.id,...n.pos,...n.rot||[0,0,0]]
     if(actual.some((v,i)=>v!==before[i]))throw Error('Palm before script '+before[0])
     n.pos=after.slice(1,4)
    }
    const id='import/'+crypto.randomUUID()
    register(id,root)
    const b={...make(id,pos.slice()),definition:root}
    arrange([b],key)
    view.restore(pose)
    return frame().map(a=>a.slice())
   }
   const raw=draw([])
   const compare=image.map((a,i)=>differences(a,raw[i]))
   if(compare.some(Boolean))throw Error('Palm before script differs '+compare)
   if(!updates.length)return image
   const adjusted=draw(updates)
   if(!differences(image[0],adjusted[0]))throw Error('No visible palm update')
   return adjusted
  }
  window.modelPixels=({from,refs,palms})=>{
   let samples=0,pixels=0,parts=0,changed=0,views=0,objects=0,attributes=0,updates=0,minimum=Infinity
   const failures=[],files=[]
   for(const key of keys.slice(from,from+12))for(let rot=0;rot<4;rot++){
    const group=expand(make(key,[70,0,140],rot))
    const ids=arrange(group,key)
    view.home()
    view.target(group)
    view.orbit(.41,.19)
    const pose=view.snapshot()
    let image=frame().map(a=>a.slice())
    ed.selection=ids
    const selected=ed.savedSelection
    const file=writeLca(selected,true,{lastImport:key,scene:ed.savedPieces,
     detail:captureDetail(view.items.values()),detached:ed.detached})
    if(record){
     const bytes=new Uint8Array(file)
     let binary=''
     for(let i=0;i<bytes.length;i+=16384)binary+=String.fromCharCode(...bytes.subarray(i,i+16384))
     files.push([key,rot,btoa(binary)])
     continue
    }
    const [name,turn,count,original,changes]=refs[samples]
    const label=key+' turn '+rot
    if(name!==key||rot!==turn)throw Error(label+' mismatched export sequence')
    const card=JSON.stringify(shelfPieces(rememberDetail(selected,view.items)))
    const root=readLca(file)
    if([...walk(root)].length!==count)throw Error(label+' object count')
    const roots=group.length===1?[root]:root.children
    const native=compareParts(label,selected,roots,original,changes,false)
    if(native.size){
     const reference=nativeImage(native)
     const shift=differences(reference,image[0])
     changed+=shift
     if(shift)views++
     image[0]=reference
    }
    if(key==='bricks/20111128_palmtree'){
     if(native.size)throw Error('Unexpected paint change in palm')
     image=palmImage(file,group[0].pos,key,pose,image,palms[rot])
    }
    const loaded=sceneFromLca(file)
    if(loaded.world||loaded.model.length!==group.length)throw Error(label+' recovered the wrong parts')
    const corner=bounds(group).min
    for(const b of loaded.model)b.pos=sum(b.pos,corner)
    arrange(loaded.model,key)
    view.restore(pose)
    const second=frame()
    compareParts(label,loaded.model,roots,original,changes,true)
    const diff=image.map((a,i)=>differences(a,second[i]))
    if(diff.some(Boolean))failures.push({key,rot,diff})
    const shelf=restorePieces(JSON.parse(card))
    arrange(shelf,key)
    view.restore(pose)
    const third=frame()
    compareParts(label+' shelf',shelf,roots,original,changes,true)
    const local=image.map((a,i)=>differences(a,third[i]))
    if(local.some(Boolean))failures.push({key,rot,local})
    ed.replaceWorld(world(base),base)
    view.restore(pose)
    const visible=differences(image[0],frame()[0])
    minimum=Math.min(minimum,visible)
    if(!visible)failures.push({key,rot,empty:true})
    parts+=group.length
    pixels+=image[0].length
    objects+=count
    attributes+=Object.keys(original).length
    updates+=native.size
    samples++
   }
   return {samples,pixels,parts,failures,files,changed,views,objects,attributes,updates,minimum}
  }
  return keys.length
 },record)
 assert.equal(total,522)
 const palms=record?null:JSON.parse(await readFile('analysis/cad/palm-reload.json'))
 if(palms)assert.deepEqual(palms.map(list=>list.length),[0,6,6,6])
 const rows=record?null:gunzipSync(await readFile('analysis/cad/model-reload.json.gz')).toString().trimEnd().split('\n').map(r=>JSON.parse(r))
 const totals={samples:0,pixels:0,parts:0,changed:0,views:0,objects:0,attributes:0,updates:0}
 const failures=[]
 let minimum=Infinity
 for(let i=0;i<total;i+=12){
  const part=await page.evaluate(inputs=>window.modelPixels(inputs),{from:i,palms,refs:rows?.slice(i*4,(i+12)*4)})
  if(record){
   for(const [key,rot,data]of part.files){
    await writeFile(folder+'/'+catalogue.length+'.lca',Buffer.from(data,'base64'))
    catalogue.push([key,rot])
   }
   if(i%120===0)console.log(catalogue.length,'models exported')
   continue
  }
  for(const k of Object.keys(totals))totals[k]+=part[k]
  minimum=Math.min(minimum,part.minimum)
  if(part.failures.length)console.log('Differences',JSON.stringify(part.failures))
  failures.push(...part.failures)
  if(i%120===0)console.log(totals.samples,'model views checked')
 }
 if(record){
  assert.equal(catalogue.length,2088)
  await writeFile(folder+'/index.json',JSON.stringify(catalogue))
  console.log(catalogue.length,'native model files exported')
  return
 }
 console.log('Model reloads',JSON.stringify({...totals,localCards:totals.samples,minimum,failures:failures.length}))
 assert.equal(rows.length,2088)
 assert.equal(totals.samples,2088)
 assert.equal(totals.parts,6532)
 assert.equal(totals.objects,53800)
 assert.equal(totals.attributes,34136)
 assert.equal(totals.updates,108)
 assert.equal(rows.filter(row=>Object.keys(row[4]).length).length,42)
 assert.ok(totals.views>0&&totals.changed>0&&minimum>0)
 assert.equal(failures.length,0)
}
