import {readAsset} from './resources.js'
import {colourProfile} from './colours.js'
import {initializeRider} from './figures.js'
import {setArena,initializeAerial} from './system.js'
// Superscape distances use 80 units per stud, 32 per plate. Keep Z increasing
// into the screen for editing. The view reflects Z once at the scene boundary.
export const unit = 80
export const plate = 32 / unit
export const origin = [2000000, 0, 2000000]
export const codes = 'YE RE BL GR WH BK GY GD MI PK PR YB YL LM BR TW TY TR TG TB TL'.split(' ')
export const colours = ['Yellow','Red','Blue','Green','White','Black','Light grey','Dark grey','Mint','Pink','Rose pink','Brick yellow','Light yellow','Light mauve','Brown','Clear','Clear yellow','Clear red','Clear green','Clear blue','Clear light blue']
export const categories = ['world','scenery','bricks','color','transport','models','action','minifig']
export const lib = {}
export const sum = (a,b) => a.map((v,i)=>v+b[i])
export const sub = (a,b) => a.map((v,i)=>v-b[i])
export const scale = (a,n) => a.map(v=>v*n)
export const midpoint = (a,b) => scale(sum(a,b),.5)
export const clamp = (x,a,b)=>Math.max(a,Math.min(b,x))
export const snap = (v,step=1) => Math.round(v/step)*step+0
export const isWorld = key => key==='start'||key.startsWith('world/')||key.startsWith('myworlds/')
export async function loadData(){
 const r=await readAsset('./art/library.bin')
 if(!r.ok)throw new Error('Run the disc importer to generate the local game data.')
 const stream=r.body.pipeThrough(new DecompressionStream('gzip'))
 install(await new Response(stream).json())
 startViewer()
}

// SS3DLEGO 0040D010 restores the main VRT when the viewer opens.
// Attribute 20 stores six live words followed by the six reset words.
// Reference tools can also inspect the uninitialised disc records.
export function startViewer(){
 lib.viewer=true
 for(const [key,root]of Object.entries(lib.catalog))if(key!=='start')resolveShapes(root)
 for(const n of walk(lib.catalog.start)){
  if(n.volumes)for(const v of n.volumes)v.copyWithin(0,6,12)
  if(n.flags){
   // The artwork already has the script-controlled visibility and
   // schedule bits. Reset the distance chain and transient status.
   n.flags[3]&=~512
   if(n.flags[1]&4096)n.flags[3]|=32768
   n.flags[4]=0
  }
 }
}

// MergeImportedShapes (00460CB0) extends the search table in file order.
// When nothing already in the viewer matches, the first new shape
// supplies the CAD description and lighting to later equivalent shapes.
export function incomingShape(shape,loaded){
 const group=lib.shapeGroups?.[shape]
 if(group==null)return shape
 if(!loaded.has(group))loaded.set(group,shape)
 return loaded.get(group)
}

// A loaded model uses the first equivalent shape in CREATOR.VRT.
// This also resolves empty shape records to the viewer's group.
export function resolveShapes(root){
 if(!lib.viewer||!lib.resident)return
 const loaded=new Map()
 for(const n of walk(root)){
  if(n.kind==='aerial')initializeAerial(n)
  if(n.script&&n.kind?.startsWith('minifig'))initializeRider(n)
  // Pizza 00067–00081 shows the whole pizza and hides every later
  // bite. These visibility bits are part of the next SaveWorld too.
  if(n.script&&lib.meshes[n.children?.[0]?.shape]?.name.includes('Pizza 1 ')){
   for(const [i,c]of n.children.entries()){
    const flags=c.flags??=[0,0,0,0,0]
    flags[3]=i?flags[3]|32768:flags[3]&~32768
   }
  }
  // Minifigure SCL 01234 and 01455. Some disc models were saved
  // during a drive. Recompute the limit and park their controllers
  // when the viewer imports them into Build.
  if(n.kind==='minifig_town'&&n.script&&n.props){
   const p=n.props
   if(Number.isFinite(p['MAXIMUM SPEED'])&&Number.isFinite(p['SPEED/ACCEL FACTOR'])){
    p['TOP SPEED']=Math.fround(p['MAXIMUM SPEED']*p['SPEED/ACCEL FACTOR'])
    p.SPEED=0
   }
  }
  if(n.initialRot){
   if(n.initialRot.some(Boolean))n.rot=n.initialRot.slice()
   else delete n.rot
   delete n.initialRot
  }
  const shape=lib.resident[n.shape]
  if(shape===-1)delete n.shape
  else if(shape!=null)n.shape=shape
  else if(n.shape!=null)n.shape=incomingShape(n.shape,loaded)
 }
}

// Creator.exe 005aebc6–005aebec assigns the two folders to 005e0090
// and 005e00a8. LoadBrick uses the former for LEGO Models (005bb081)
// and the latter for Assemblies (005bb2af). Bit 1 marks atomic parts.
export const assembly=node=>(node.flags?.[0]&6)===4
export const assemblyHeads=new WeakMap()
// A saved parent has its own bounds, order and local coordinates. Its
// members may resolve to different catalogue entries or edited parts.
// Keep only the parent header and member references in browser backups.
export function assemblyOf(b){
 return b.savedAssembly??assemblyHeads.get(partRoot(b.key))?.node
}
export function memberMatches(n,b){
 return n.partKey!=null?n.partKey===b.key:partRoot(b.key)===n
}
// Unlink (10008F90) can reuse an entire saved parent. When it needs
// a temporary parent, each child goes to the front of the new list.
export function intactGroup(group){
 if(group.length<2)return true
 const children=assemblyOf(group[0])?.children
 return children?.length===group.length&&group.every((part,i)=>memberMatches(children[i],part))
}
const permutations=new WeakMap()
export function orderedSelection(group,order){
 if(group.length>1){
  const positions=new Map(group.map((b,i)=>[b.id,i]))
  permutations.set(group,order.map(id=>positions.get(id)))
 }
 return group
}
export function keepOrder(source,changed){
 const order=permutations.get(source)
 if(order)permutations.set(changed,order)
 return changed
}
export function memberOrder(group){
 const order=permutations.get(group)
 if(order)return order.map(i=>group[i])
 return intactGroup(group)?group:[...group].reverse()
}
const childKey=(key,i)=>key+(key.includes('#')?'.':'#')+i
// The model and Undo entries own the definitions imported from files.
// The string lookup used by meshes and scripts must not keep an entire
// discarded world alive. A later import may reuse a backup's key before
// the old finalizer runs, so remove only that particular reference.
const imported=new Map()
const released=globalThis.WeakRef&&globalThis.FinalizationRegistry&&new FinalizationRegistry(({key,ref})=>{
 if(imported.get(key)===ref)imported.delete(key)
})
export function partRoot(key){
 return lib.roots.get(key)??imported.get(key)?.deref()
}
export function register(key,node){
 if(released&&key.startsWith('import/')){
  const ref=new WeakRef(node)
  imported.set(key,ref)
  released.register(node,{key,ref})
 }else lib.roots.set(key,node)
 if(assembly(node)&&node.children?.length&&node.shape==null&&!node.rot)
  assemblyHeads.set(node.children[0],{node})
 if(isWorld(key)&&!key.includes('#')||assembly(node)){
  node.children?.forEach((n,i)=>register(childKey(key,i),n))
 }
}
export function install(data){
 Object.assign(lib,data)
 lib.viewer=false
 lib.arena=setArena(lib.systems[953])
 imported.clear()
 lib.roots=new Map()
 lib.categories={}
 for(const [key,node] of Object.entries(lib.catalog)){
  register(key,node)
 }
 for(const key of Object.keys(lib.thumbs)){
  const category=key.split('/')[0]
  ;(lib.categories[category]??=[]).push(key)
 }
 for(const k of Object.keys(lib.categories))lib.categories[k].sort()
}
// Compact object handles for the Build scripts that descend through a
// temporary parent. Child order is immaterial to counting or testing
// for a baseplate, but both need the nested type-6 bodies.
export function selectionTree(items){
 const nodes=[null]
 function enter(node,parent){
  const id=nodes.length,links={parent,node}
  nodes.push(links)
  let previous
  for(const child of node.children||[]){
   const ref=enter(child,id)
   if(previous)nodes[previous].sibling=ref
   else links.child=ref
   previous=ref
  }
  return id
 }
 const roots=items.map(b=>spec(b.key).root)
 const root=enter(roots.length===1?roots[0]:{flags:[4],children:roots},0)
 return {root,nodes,links:{
  child:id=>nodes[id]?.child||0,
  sibling:id=>nodes[id]?.sibling||0,
  parent:id=>nodes[id]?.parent||0
 }}
}
export function* walk(root){
 yield root
 if(root?.children)for(const node of root.children) yield* walk(node)
}
export function spec(key){
 const root=partRoot(key)
 if(root.meta)return root.meta
 const parts=Array.from(walk(root))
 const shapes=parts.map(n=>lib.meshes[n.shape]).filter(Boolean)
 const rules=shapes.find(s=>s.spec)?.spec||''
 const {allowed}=colourProfile(root)
 const kind=root.kind||''
 const controller=parts.find(n=>n.kind?.startsWith('minifig'))
 const road=shapes.map(s=>s.spec?.match(/ROAD:\s*\{([^}]+)\}/i)?.[1]).filter(Boolean)
 const hasPlate=!root.size[1]||parts.some(n=>(n.flags?.[0]&7)===2&&!n.size[1])
 const meta={root,kind,hasPlate,allowed,controller,road,rules,shapes,parts,scenery:!!(root.flags?.[0]&0x4000)||kind==='terrain',size:scale(root.size,1/unit)}
 Object.defineProperty(root,'meta',{value:meta})
 return meta
}
export function label(key){
 const id=key.split('/').pop()
 if(key.startsWith('color/'))return colours[lib.categories.color.indexOf(key)]
 if(key.startsWith('bricks/')){
  const dims=id.match(/^\d\d(\d\d)(\d\d)(\d\d)_/)
  if(dims)return [+dims[1],+dims[2]].join(' × ')+' '+(+dims[3]===1?'plate':'brick')+' · '+id.slice(9).toUpperCase()
 }
 return id.replace(/^\d+_/,'').replaceAll('_',' ')
}
export const dims=b=>{
 const {size,root}=spec(b.key)
 const [w,base,d]=size
 let h=base
 const pose=b.changes?.$figure
 const fitted=pose?.rows.find(([index,field])=>!index&&field==='size')
 if(fitted&&root.kind==='minifig_town')h=fitted[3][1]/unit
 else if(b.changes?.SEATED!=null&&root.kind==='minifig_town'&&!!root.props.SEATED!==!!b.changes.SEATED){
  const source=b.changes.$figure?.opening?lib.catalog.start:lib.apparatus
  const leg=source.children[3].children[b.changes.SEATED?2:0]
  h+=(leg.size[1]-root.children[7].size[1])/unit
 }
 return b.rot%2?[d,h,w]:[w,h,d]
}
export const center=b=>sum(b.pos,scale(dims(b),.5))
let serial=0
export function make(key,pos=[0,0,0],rot=0){
 return {id:++serial,key,pos,rot}
}
export function clone(b){
 if(b.definition&&b.key.startsWith('import/')&&!partRoot(b.key))register(b.key,b.definition)
 return {...b,id:++serial}
}
export function expand(brick){
 const node=partRoot(brick.key)
 if(!assembly(node))return [brick]
 const mid=center(brick)
 return node.children.map((child,i)=>{
  const next=make(childKey(brick.key,i),[0,0,0],brick.rot)
  if(brick.definition)next.definition=child
  let offset=scale(sub(sum(child.pos,scale(child.size,.5)),scale(node.size,.5)),1/unit)
  for(let j=0;j<brick.rot;j++)offset=[offset[2],offset[1],-offset[0]]
  next.pos=sub(sum(mid,offset),scale(dims(next),.5)).map(v=>(Math.round(v*unit)+0)/unit)
  if(brick.color!=null)next.color=brick.color
  if(brick.turned)next.turned=true
  if(brick.decals)next.decals=brick.decals
  if(brick.sides)next.sides=brick.sides
  if(brick.priorColours)next.priorColours=brick.priorColours
  if(brick.changes&&spec(next.key).controller)next.changes=brick.changes
  return next
 })
}
export function world(key='start'){
 const root=lib.catalog[key]
 return root.children.flatMap((child,i)=>{
  const p=sub(child.pos,origin).map(v=>v/unit)
  // Keep even the remote three-piece assembly in world_005. The CAD
  // loader retains its links and signed 32-bit position on the disc.
  return expand(make(childKey(key,i),p))
 })
}
export function bounds(arr){
 const min=[Infinity,Infinity,Infinity],max=[-Infinity,-Infinity,-Infinity]
 for(const b of arr){
  const extent=dims(b)
  for(let i=0;i<3;i++){
   min[i]=Math.min(min[i],b.pos[i])
   max[i]=Math.max(max[i],b.pos[i]+extent[i])
  }
 }
 return {min,max,mid:midpoint(min,max),size:sub(max,min)}
}
