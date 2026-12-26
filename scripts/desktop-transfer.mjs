// Run after the optional BoxedWine world and model transfers. The
// web exporter and native loader can reorder and renumber the objects.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {unzipSync} from 'three/addons/libs/fflate.module.js'
import {install,spec,unit,walk} from '../src/data.js'
import {placementFolder} from './desktop-build.mjs'
import {bodyColour} from '../src/colours.js'
import {installTemplates,sceneFromLca,readLca,writeLca} from '../src/lca.js'
import {records,comparableImage,compareImage} from './save-comparison.mjs'

const load=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(load('library'))
installTemplates(load('native'))
const data=name=>readFileSync('analysis/windows/saves/'+name)
function preview(bytes){
 const b=Buffer.from(bytes)
 assert.equal(b.toString('ascii',0,2),'BM')
 assert.equal(b.readUInt32LE(2),b.length)
 assert.equal(b.readInt32LE(18),98)
 assert.equal(b.readInt32LE(22),68)
 assert.equal(b.readUInt16LE(28),8)
}
function saved(name){
 preview(data(name+'.bmp'))
 const {model,world}=sceneFromLca(data(name+'.lca'))
 assert(world)
 return model
}
function exported(type){
 const zip=unzipSync(data(type+'.zip'))
 const file=Object.keys(zip).find(name=>name.endsWith('.LCA'))
 assert(file?.startsWith(type))
 preview(zip[file.slice(0,-4)+'.BMP'])
 const {model,world}=sceneFromLca(zip[file])
 assert.equal(world,type==='w')
 return model.filter(x=>!spec(x.key).scenery)
}
const coordinate=n=>Math.round(n*unit)
const position=b=>b.pos.map(coordinate)
const size=b=>spec(b.key).size.map(coordinate)
const key=b=>JSON.stringify([position(b),size(b)])
const start=saved('native-start'),changed=saved('native-model-world')
assert.equal(start.length,89)
const counts=new Map()
for(const brick of start)counts.set(key(brick),1+(counts.get(key(brick))||0))
const added=changed.filter(brick=>{
 const id=key(brick),count=counts.get(id)||0
 if(count)counts.set(id,count-1)
 return count===0
})
assert.equal(changed.length,91)
assert.equal(added.length,2)
assert([...counts.values()].every(n=>n===0))
function stack(items){
 const ordered=items.slice().sort((a,b)=>a.pos[1]-b.pos[1])
 const offset=position(ordered[0])
 return ordered.map(b=>[
  position(b).map((n,i)=>n-offset[i]),size(b),bodyColour(spec(b.key).parts[0]).current
 ])
}
const expected=[[[0,0,0],[160,96,320],1],[[0,96,0],[160,96,160],0]]
assert.deepEqual(stack(exported('m')),expected)
assert.deepEqual(stack(exported('w')),expected)
assert.deepEqual(stack(added),expected)
// A captured LCA can have a detailed shape from one library record
// and a distant shape from another. Every new LOD ID must resolve to a
// sibling, including the yellow top brick in the transferred model.
function detailLinks(bytes){
 const entries=[]
 for(const parent of walk(readLca(bytes))){
  const group=parent.children||[]
  const indices=new Map(group.map((n,i)=>[n.id,i]))
  for(const [i,n]of group.entries())if(n.lod?.[2]){
   const target=indices.get(n.lod[2])
   assert.notEqual(target,undefined,'No detail shape for '+n.id)
   entries.push([i,n.shape,...n.lod.slice(0,2),target,group[target].shape])
  }
 }
 return entries
}
const links=detailLinks(data('native-model-world.lca'))
assert(links.length>100)
assert.deepEqual(detailLinks(writeLca(changed)),links)
if(process.argv.includes('--complete')){
 const archive=unzipSync(data('complete.zip'))
 const file=Object.keys(archive).find(k=>k.endsWith('.LCA'))
 const saved=archive[file]
 assert.deepEqual(detailLinks(saved),links)
 assert.deepEqual(sceneFromLca(saved).model.map(key),changed.map(key))
 assert(Buffer.from(archive[file.slice(0,-4)+'.BMP']).equals(data('native-model-world.bmp')))
}
console.log('Preserved',links.length,'local detail links in the Windows world')
console.log('Windows retained all 89 original placements, plus the two exported bricks with matching sizes, heights and colours.')

// Creator allocates object handles when it creates the scene. Give each
// handle its traversal ordinal, including references between detail levels.
// Compare every decoded field and parent-child boundary, plus the raw BMP.
function checkSave(dir,profile,name,source=name){
 const archive=unzipSync(readFileSync(dir+'/'+profile+'/'+name+'.zip'))
 const file=Object.keys(archive).find(k=>k.endsWith('.LCA'))
 const wanted=records(data('native-'+source+'.lca'))
 const actual=records(archive[file])
 compareImage(data('native-'+source+'.lca'),archive[file],wanted.length)
 assert.equal(actual.length,wanted.length)
 for(let i=0;i<actual.length;i++)
  assert.deepEqual(actual[i],wanted[i],profile+' '+name+' object '+i)
 const bmp=Buffer.from(archive[file.slice(0,-4)+'.BMP'])
 assert(bmp.equals(data('native-'+source+'.bmp')),profile+' '+name+' preview')
 console.log(profile,name,actual.length,'matching objects and',bmp.length,'matching preview bytes')
}
const dir=process.env.CREATOR_SNAP_DIR||'analysis/frames'
if(process.argv.includes('--vehicles')){
 checkSave(dir,'vehicle-800-32','start')
 checkSave(dir,'vehicle-800-32','glass')
 checkSave(dir,'vehicle-1024-16','start','16')
}
if(process.argv.includes('--combined')){
 const original=saved('native-combined').filter(b=>!spec(b.key).scenery)
 assert.equal(original.length,4)
 for(const [index,pos]of [[0,[83,0,116]],[2,[74,0,121]]]){
  assert.deepEqual(original[index+1].pos,pos)
  assert.equal(original[index].savedAssembly.children.length,2)
  assert.deepEqual(stack(original.slice(index,index+2)),expected)
 }
 checkSave(dir,'combined','combined')
}

// The guest's writable overlay contains only the new files produced
// by Save. The previous export lives on a read-only layer beneath it.
function savePair(profile,guest,folder,webName,pass=1,total=1,model=false){
 function pair(bytes,folder,index=1,count=1){
  const archive=unzipSync(bytes,{filter:f=>folder.test(f.name)})
  const names=Object.keys(archive).sort()
  assert.equal(names.length,count*2)
  const keys=names.slice(index*2-2,index*2)
  const name=keys.find(k=>/\.lca$/i.test(k))
  const photo=keys.find(k=>/\.bmp$/i.test(k))
  assert.equal(name.slice(0,-4).toLowerCase(),photo.slice(0,-4).toLowerCase())
  preview(archive[photo])
  return [archive[name],Buffer.from(archive[photo])]
 }
 const saved=model?/\/Content\/mymodels\/m\d{14}\.(bmp|lca)$/i:/\/Content\/myworlds\/w\d{14}\.(bmp|lca)$/i
 const downloaded=model?/^m\d{14}\.(bmp|lca)$/i:/^w\d{14}\.(bmp|lca)$/i
 const [original,pic]=pair(readFileSync('analysis/windows/'+guest+'-overlay.zip'),saved,pass,total)
 const [web,bmp]=pair(readFileSync(dir+'/'+folder+'/'+webName+'.zip'),downloaded)
 assert(bmp.equals(pic),profile+' resaved picture')
 return {original,web,bmp}
}
function reopened(profile,guest,expected,pass=1,total=1,webName='resaved',folder,model=false){
 const sub=folder??(pass===1?'reopen-'+profile:'multiple')
 const {original,web,bmp}=savePair(profile,guest,sub,webName,pass,total,model)
 const wanted=records(original),actual=records(web)
 expected??=wanted.length
 compareImage(original,web,expected)
 assert.equal(actual.length,expected)
 for(let i=0;i<expected;i++)assert.deepEqual(actual[i],wanted[i],profile+' resaved object '+i)
 console.log(profile,'save',pass,'matched',expected,'objects and',bmp.length,'preview bytes')
 return comparableImage(web).b
}
// Both sides use their own clocks and the pilot and drivers start
// after random delays. Compare the complete decoded hierarchy, skipping
// only the six numbers sampled from the moving vehicles. records()
// has already resolved the session's object numbers to scene order.
function comparePlacement(original,web,name){
 const a=records(original),b=records(web)
 assert.equal(a.length,1198)
 assert.equal(b.length,a.length)
 const sampled=[
  [2,'hinge','Period',0,10000],[56,'hinge','Period',0,10000],
  [114,'minifig_town','PITCH',-90,90],[114,'minifig_town','ROLL',-180,180],
  [287,'minifig_town','SPEED',-40,0],[356,'minifig_town','SPEED',-40,0]
 ]
 const readings=[]
 for(const [index,kind,key,min,max] of sampled){
  const values=[]
  for(const scene of [a,b]){
   const item=scene[index],value=item.props[key]
   assert.equal(item.kind,kind)
   assert(Number.isFinite(value)&&value>=min&&value<=max,key)
   values.push(value)
   delete item.props[key]
  }
  readings.push(index+' '+key+' '+values.join('/'))
 }
 for(let i=0;i<a.length;i++)assert.deepEqual(b[i],a[i],name+' placed object '+i)
 console.log(name,'matched',a.length,'objects and preview apart from vehicle timing. Windows/web',readings.join(', '))
}

if(process.argv.includes('--hand')){
 for(const name of ['click','move','out','left','below']){
  const {original,web}=savePair(name,'hand'+name,'hand-'+name+'-800','world')
  comparePlacement(original,web,name)
 }
}
if(process.argv.includes('--swaps')){
 for(const width of [800,1024]){
  for(let pass=1;pass<=5;pass++){
   reopened('World switch '+width,'patient'+width,pass===3?687:1194,pass,5,'world'+pass,'swaps'+width)
  }
 }
}
if(process.argv.includes('--displays')){
 const {displayCount}=await import('./catalogue-world.mjs')
 let count=0
 for(let i=0;i<displayCount;i++){
  const run='display'+i
  const files=unzipSync(readFileSync('analysis/frames/display-800/'+run+'.zip'))
  const bytes=Object.entries(files).find(([key])=>/\.lca$/i.test(key))[1]
  const size=Array.from(walk(readLca(bytes))).length
  reopened('Catalogue '+i,run,size,1,1,'world','game-800-'+run)
  count+=size
 }
 // The small preview is drawn after SaveWorld. On this scene a
 // detail level changes at the left edge before the second save.
 for(const pass of [1,2]){
  reopened('Repeated catalogue save','display15repeat',1468,pass,2,
   pass===1?'world':'second','game-800-display15')
 }
 assert.equal(count,58789)
 console.log(displayCount,'Windows saves with',count,'records across all four turns')
}
if(process.argv.includes('--display-returns')){
 const {displayCount}=await import('./catalogue-world.mjs')
 for(let i=0;i<displayCount;i++){
  const run='displayplay'+i
  reopened('Play to Build '+i,run,null,1,1,'world','game-800-'+run)
 }
 console.log(displayCount,'Windows returns matched across all four turns')
}
if(process.argv.includes('--spring-angles')){
 for(const pass of [1,2])reopened('Turned springs','springangles',167,pass,2,'world-'+pass,'game-800-springangles')
}
function cardSave(title,guest,folder,local,expected,kind='world'){
 const model=kind==='model'
 reopened(title,guest,expected,1,1,kind,folder,model)
 if(!process.argv.includes('--local-card'))return
 reopened('Toy Box reload',guest,expected,1,1,kind,local+'/'+folder,model)
 const files=base=>Object.entries(unzipSync(readFileSync(dir+'/'+base+'/'+kind+'.zip')))
 for(const ext of ['.LCA','.BMP']){
  const data=path=>files(path).find(([name])=>name.toUpperCase().endsWith(ext))[1]
  assert.equal(Buffer.compare(data(local+'/'+folder),data(folder)),0,title+' differs in '+ext)
 }
}
if(process.argv.includes('--cabinets')){
 cardSave('Cupboards and drawers','cupboardview','game-800-cabinets','cabinet-local',831)
}
if(process.argv.includes('--painted')){
 cardSave('Painted door','painted','game-800-painted','painted-local',7,'model')
 cardSave('Painted world','painted','game-800-painted','painted-local',1076)
}
if(process.argv.includes('--traffic')||process.argv.includes('--release-traffic')){
 reopened('Traffic reload','neighbour1reload',1524,1,2,'reopened','neighbour1reload')
}
if(process.argv.includes('--release-traffic')){
 // An uncontrolled drive finishes at an arbitrary phase of ignition.
 // Check the bounds on the live readings and compare every other field.
 const transfer=savePair('Roles','legacyroles','legacyroles','live')
 const expected=records(transfer.original),actual=records(transfer.web)
 assert.equal(actual.length,289)
 for(const [index,type,top]of [[5,2,40],[46,2,32],[87,3,32],[124,1,32]]){
  const a=expected[index].props,b=actual[index].props
  assert.equal(b.TYPE,type)
  assert(Math.abs(b.SPEED)<=top)
  assert(b['TOP SPEED']>=0&&b['TOP SPEED']<=top)
  const moving=['SPEED','TOP SPEED']
  if(type===2){
   assert.equal(typeof b.REVERSE,'boolean')
   moving.push('REVERSE')
  }else if(type===3){
   assert(Math.abs(b.PITCH)<=90&&Math.abs(b.ROLL)<=180)
   moving.push('PITCH','ROLL')
  }else{
   assert(b.BEARING>=0&&b.BEARING<360)
   moving.push('BEARING')
  }
  for(const key of moving){delete a[key];delete b[key]}
 }
 assert.deepEqual(expected,actual)
 console.log('Four role changes, 289 records including activation flags and',transfer.bmp.length,'preview bytes')
 // This drive uses the user's clock. Impacts can change the order in
 // which children return to the object list. Compare the entire set of
 // restored placements, then check the second file's hierarchy in order.
 for(const [name,pass]of [['live',2],['imported',1]]){
  const {original,web,bmp}=savePair(name,'neighbour1reload','neighbour1reload',name,pass,2)
  const placements=bytes=>sceneFromLca(bytes).model.map(b=>
   JSON.stringify([position(b),size(b),b.rot,b.color])).sort()
  const before=placements(original)
  assert.equal(before.length,190)
  assert.deepEqual(placements(web),before)
  const actual=records(web)
  assert.equal(actual.length,1524)
  if(name==='imported')assert.deepEqual(actual,records(original))
  console.log('Traffic',name,before.length,'placements,',actual.length,'objects and',bmp.length,'preview bytes')
 }
}
if(process.argv.includes('--traffic')){
 reopened('Edited roles','legacyroles',289,1,1,'world','legacyroles')
 reopened('Traffic replay','neighbour1reload',1524,2,2,'world','neighbour1reload')
 for(const suffix of ['before','early','return']){
  const folder='neighbour1'+suffix
  reopened('Traffic '+suffix,folder,1524,1,1,'world',folder)
 }
}
if(process.argv.includes('--bullseye')){
 for(const width of [800,1024]){
  const folder='aimsave'+width
  for(const [i,name]of ['loaded','shelf','restored'].entries()){
   reopened('Target '+width+' '+name,folder,i===1?684:687,i+1,3,name,folder)
  }
 }
}
if(process.argv.includes('--own-scroll')){
 for(const [width,guest] of [[800,'ownscroll'],[1024,'ownscrollhd']]){
  for(let pass=1;pass<=6;pass++){
   reopened('My Toy Box '+width,guest,1194,pass,6,'direct'+pass,'my-box-'+width)
   reopened('Reload '+width,'sixread'+width,1194,pass,6,'save'+pass,'my-box-'+width)
  }
 }
}
const stockSizes=[129,1526,359,1536,1319,1567,1304,145,14,9]
for(const [i,n]of stockSizes.entries()){
 if(process.argv.includes('--stock')||process.argv.includes('--stock='+i)){
  reopened('world '+i,'stock'+i,n,1,1,'world','stock'+i)
 }
}
if(process.argv.includes('--stored-eye')||process.argv.includes('--stored-world')){
 reopened('stored camera','stock9',9,1,1,'world','stock9-disc')
}
if(process.argv.includes('--stored-eye')){
 reopened('clicked charge','chargepoint',132,1,1,'after','chargepoint-disc')
}
if(process.argv.includes('--arena')){
 for(const width of [800,1024]){
  const run='arena'+width
  reopened('Build boundary '+width,run,132,1,1,'placed',run)
 }
}
if(process.argv.includes('--roadcopy')){
 for(const width of [800,1024]){
  const run='roadcopy'+width
  reopened('Copy road '+width,run,137,1,1,'placed',placementFolder('roadcopy',width))
 }
}
if(process.argv.includes('--carry')){
 for(const width of [800,1024]){
  const run='carry'+width
  reopened('Carry chain '+width,run,251,1,1,'placed',run)
 }
}
if(process.argv.includes('--pairs')){
 for(const width of [800,1024]){
  for(const [test,counts,worldSize]of [['pairmodel',[175,281,281,37],1193],['solomodel',[3,3,3,3],1200]]){
   const models=test+width
   for(const [i,count]of counts.entries())reopened(models,models,count,i+1,counts.length,'snapshot'+(i+1),models,true)
   reopened('After '+models,models,worldSize,1,1,'world',models)
  }
  const drag='pairride'+width,turn='pairturn'+width
  reopened('Move both vehicles '+width,drag,1193,1,1,'placed',placementFolder('pairride',width))
  reopened('Rotate, lift, Undo '+width,turn,1193,1,1,'placed',turn)
 }
}
if(process.argv.includes('--copy-history')){
 for(const width of [800,1024])for(const test of ['copytrash','copybranch']){
  const run=test+width,folder=placementFolder(test,width)
  const branch=test==='copybranch'
  for(let pass=1;pass<=2;pass++)reopened(run,run,3,pass,2,'snapshot'+pass,folder,true)
  if(branch){
   reopened('After Undo '+width,run,1197,1,3,'before-world',folder)
   reopened('After replacing Redo '+width,run,1203,2,3,'world',folder)
   reopened('After Undo and Redo '+width,run,1203,3,3,'world-again',folder)
  }else reopened('After '+run,run,1200,1,1,'world',folder)
 }
 for(const width of [800,1024]){
  const run='deleteafter'+width,folder=placementFolder('deleteafter',width)
  reopened('Before deleting '+width,run,1197,1,2,'before-world',folder)
  reopened('After deleting '+width,run,1194,2,2,'world',folder)
 }
}
if(process.argv.includes('--placement')){
 reopened('Copy, Undo and Redo','puttwo',1203,1,1,'placed','puttwo')
}
if(process.argv.includes('--charges')){
 reopened('unlit charge','unlit',132,1,1,'after','unlit')
}
if(process.argv.includes('--figures')){
 reopened('placed figure','newbody',1231,1,1,'placed','figure-800')
 reopened('restored figure','newbody',1231,1,1,'placed-restored','figure-800')
 for(const [i,name]of ['tools','standing','plane'].entries()){
  reopened('driver '+name,'figureprops',1194,i+1,3,name,'figure-800')
 }
}
if(process.argv.includes('--actions')){
 reopened('untouched action bricks','actraw',161,1,1,'untouched','action-800')
 reopened('inspected hinge','actlook',161,1,1,'inspected','action-800')
 for(const [size,guest]of [[800,'actedit'],[1024,'acthd']]){
  for(const file of ['edited','reloaded']){
   reopened(size+' '+file+' action bricks',guest,161,1,1,file,'action-'+size)
  }
 }
}
if(process.argv.includes('--after-play')){
 const first=reopened('play','briefplay',1195)
 const second=reopened('play','briefplay',1195,1,1,'restored')
 assert(first.equals(second))
 reopened('third switch','twiceplay',1195,1,1,'saved','repeat-play')
}
if(process.argv.includes('--reopened')){
 reopened('stack','stackrefresh',143)
 reopened('truck','trucklong',1194)
}
if(process.argv.includes('--multiple')){
 const first=reopened('truck','trucktwice',1194,1,2)
 const second=reopened('truck','trucktwice',1194,2,2)
 // Only one hidden flag changes between these two captures.
 assert.equal(first.length,second.length)
 const diff=first.findIndex((v,i)=>v!==second[i])
 assert(diff>=0)
 assert.equal(first[diff]^second[diff],2)
 assert(first.subarray(diff+1).equals(second.subarray(diff+1)))
}
