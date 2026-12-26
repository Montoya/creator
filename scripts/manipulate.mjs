// Exercise Build operations on selections in complete exported scenes.
import assert from 'node:assert/strict'
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,make,sum,spec,origin,unit,walk,bounds,dims,expand,scale} from '../src/data.js'
import {writeLca,installTemplates,sceneFromLca} from './cad-fixture.mjs'
import {Editor} from '../src/editor.js'
import {DragHistory} from '../src/history.js'
import {selectionCommand,StepMovement} from '../src/commands.js'
import {effectRate} from '../src/mixer.js'

const data=stem=>JSON.parse(gunzipSync(readFileSync('public/art/'+stem+'.bin')))
install(data('library'))
installTemplates(data('native'))
const arena=process.argv.includes('--arena')
const indices=process.argv.slice(2).filter(a=>!a.startsWith('--'))
const folder=arena?'analysis/cad/build-range/':'analysis/cad/'
const directory=folder+'manipulate/'
const corner=[80,0,140]
const brick='bricks/00020203_l300300',long='bricks/00020403_l300100'
const single='bricks/01010103_l300500',narrow='bricks/01010203_l300400'
const pieces=rows=>rows.map(([key,x,y,z,turn])=>make(key,sum(corner,[x,y,z]),turn))
const sets=[
 [[brick,0,0,0]],
 [[narrow,0,0,0],[single,1,0,0]],
 [[long,0,0,0],[narrow,0,1.2,0],[brick,0,1.2,2]],
 [[single,0,0,0],[long,1,0,0,1]],
 [[brick,0,1.2,0],[narrow,-2,0,0,3],[narrow,2,0,1,1]],
 [['bricks/13010418_doorlefttb',0,0,0],[single,1,0,1]],
 [['minifig/minifig_17',0,0,0],[brick,4,0,1]],
 [['action/040_ladder',0,0,0]],
 [['models/6325-cargo wagon',0,0,0]],
 [['models/6327-turbo car',0,0,0]],
]
const walls=[
 [],
 [[long,-3,0,0],[long,0,0,-3,1],[long,2,0,5,1],[long,5,0,-1]],
 [[single,-1,0,0],[brick,0,0,-2],[single,2,0,3],[narrow,-1,1.2,0]],
 [[brick,0,0,0],[long,0,0,2,3],[single,-1,1.2,0],[long,1,0,-1,1]]
]
function scene([s,w,q]){
 let group=pieces(sets[s]).flatMap(expand)
 const {size}=bounds(group)
 if(q)group=group.map(b=>{
  let [x,y,z]=b.pos.map((v,i)=>v-corner[i])
  let [width,,depth]=size
  for(let i=0;i<q;i++){
   ;[x,z]=[z,width-dims({...b,rot:(b.rot+i)%4})[0]-x]
   ;[width,depth]=[depth,width]
  }
  return {...b,rot:(b.rot+q)%4,pos:sum(corner,[x,y,z])}
 })
 if(w===3)for(const b of group)b.pos[1]+=1.2
 return [group,pieces(walls[w])]
}
// The last four arrangements test both far edges, a half-stud
// offset, and two different walls while turning near other bricks.
function edgeScenes(add){
 const plate='bricks/05020301_l302100',base='transport/19161600_l3022500_1',road='transport/19323200_s-road'
 const sets=[
  [[long,0,0,0]],
  [[single,0,0,0],[narrow,1,0,0]],
  [[long,0,0,0,1],[plate,1,1.2,0,1],[single,2,1.6,1]],
  [[long,0,0,0],[brick,3,0,0],[brick,0,1.2,2]],
  [['action/010_camera',0,0,0],[single,3,0,2]],
  [['action/040_ladder',0,0,0,1],[narrow,2,0,5]],
  [['action/030_klaxxon',0,0,0],[narrow,3,0,0,1]],
  [['action/100_miniradar',0,0,1],[plate,3,0,0,1]],
  [['minifig/minifig_17',0,0,0],[long,4,0,0]],
  [[base,0,0,0]],
  [[base,0,0,0],[brick,4,0,3]],
  [[road,0,0,0],[base,32,0,0]],
  [[single,0,0,0],[base,2,0,0]],
  [['bricks/13010418_doorlefttb',0,0,0],[narrow,2,0,0,3]],
  [['action/001_aerial',0,0,1],[narrow,0,0,2,3],[brick,4,0,1]],
  [['action/110_radar',0,0,0],[single,4,0,2]]
 ]
 for(const [s,rows]of sets.entries()){
  const group=rows.map(([key,x,y,z,q])=>make(key,[x,y,z],q))
  const {size:[w,,d]}=bounds(group)
  for(const [t,[x,z]]of [[80,140],[-151,140],[301-w,140],[80,-51],[80,401-d],[-151,-51],[301-w,401-d],[81.5,139.5],[70,137],[61,123]].entries()){
   const rest=t===8?[make(single,[x+w,0,z]),make(long,[x-2,0,z-1]),make(plate,[x,0,z+d])]:
    t===9?[make(long,[x+1,0,z+d],1),make(single,[x-1,0,z]),make(long,[x+w,0,z-1]),make(plate,[x+1,0,z-2],1)]:[]
   const start=group.map(b=>({...b,pos:sum([x,0,z],b.pos)}))
   add([s,rest.length,t],start,rest)
  }
 }
}
if(process.argv.includes('--export')){
 mkdirSync(directory,{recursive:true})
 const cases=[]
 function add(row,group,rest){
  const ids=[]
  let next=4097
  for(const b of group){
   ids.push(next)
   next+=[...walk(spec(b.key).root)].length
  }
  writeFileSync(directory+cases.length+'.lca',writeLca([...group,...rest]))
  cases.push([row,ids])
 }
 if(arena)edgeScenes(add)
 else for(let s=0;s<sets.length;s++)for(let q=0;q<4;q++)for(const w of s>=6?[0,3]:[0,1,2,3]){
  const row=[s,w,q]
  add(row,...scene(row))
 }
 writeFileSync(directory+'cases.json',JSON.stringify(cases))
 console.log(cases.length,'Build scenes')
}else{
 const partial=process.env.PARTIAL
 const file=gunzipSync(readFileSync(folder+'manipulate.json.'+(partial?'tmp':'gz')),partial?{finishFlush:2}:undefined).toString().split('\n')
 file.pop()
 const stats={},errors={},cases={}
 for(const [index,line]of file.entries()){
  if(indices.length&&!indices.includes(String(index)))continue
  const [row,head,commands]=JSON.parse(line)
  // Both implementations open the same .lca, where even the catalog
  // vehicles are now loose components selected individually with Ctrl.
  const {model}=sceneFromLca(readFileSync(directory+index+'.lca'))
  const count=model.length-(arena?row[1]:walls[row[1]].length)
  let group=model.slice(0,count),rest=model.slice(count)
  let label='start'
  const check=(field,a,b)=>{
   stats[field]=(stats[field]||0)+1
   if(String(a)===String(b))return
   errors[field]=(errors[field]||0)+1
   if(cases[field]?.has(index))return
   const shown=cases[field]??=new Set()
   shown.add(index)
   if(shown.size<=+(process.env.LIMIT??3))console.log(index,row.join(','),field,label,String(a).slice(0,88),String(b).slice(0,88))
  }
  const xyz=pos=>sum(origin,scale(pos,unit).map(Math.round))
  const extent=size=>scale(size,unit).map(Math.round)
  check('initial',[xyz(bounds(group).min),extent(bounds(group).size)],head)
  let sound=[]
  const play=(id,opts)=>sound.push([id,opts.rate])
  for(const [j,[arrow,yaw,frames]] of commands.entries()){
   const params={arrow,azimuth:-yaw*Math.PI/32768,play}
   let op
   for(const [i,[pos,size,children,audio]]of frames.entries()){
    label=j+' '+arrow+'/'+yaw+' '+i
    let items
    sound=[]
    if(!arrow){
     const held=new Editor({sync(){}},{play},{}),history=new DragHistory()
     held.model=rest
     held.held={group,next:group,loop:{history}}
     held.turn()
     const preview=bounds(held.held.next)
     check('preview',xyz(preview.min),pos)
     check('previewSize',extent(preview.size),size)
     check('previewAudio',sound,audio.map(([id,p])=>[lib.effects[id-1],effectRate(p)]))
     sound=[]
     group=selectionCommand('rotate',group,rest,params)??group
     items=group
    }else{
     if(!i)op=new StepMovement(group,rest,params)
     else if(i<=10)op.advance(40)
     else if(i===11)group=op.finish()??group
     items=i<11?op.items:group
    }
    const info=bounds(items)
    check('position',xyz(info.min),pos)
    check('size',extent(info.size),size)
    if(children)check('members',items.map(b=>[xyz(b.pos),extent(dims(b))]),children)
    check('audio',sound,audio.map(([id,p])=>[lib.effects[id-1],effectRate(p)]))
   }
  }
 }
 console.log('Build',stats,'differences',errors,Object.fromEntries(Object.entries(cases).map(([k,v])=>[k,v.size])))
 assert.deepEqual(errors,{})
}
