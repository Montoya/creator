// Browser autosaves, My Toy Box and JSON downloads share a piece format.
// Give every instance a fresh selection ID. An imported part is identified
// by its definition as well as its key, since a saved game from another
// session may reuse a key that is still referenced by Undo.
import {validPose,settings} from './figures.js'
import {clone,expand,isWorld,lib,partRoot,origin,unit,walk} from './data.js'

// The WLD reader accepts up to 32,767 object records. A browser
// backup lists editable pieces plus scenery. Check its expanded
// length too, before collecting a large sequence of assemblies.
const maxPieces=32767
const vector=(v,max=1e7)=>Array.isArray(v)&&v.length===3&&v.every(n=>Number.isFinite(n)&&Math.abs(n)<=max)
const position=v=>vector(v,2**31)&&v.every((x,i)=>{
 const n=Math.round(x*unit)+origin[i]
 return n>=-2147483648&&n<=2147483647
})
const colour=c=>Number.isInteger(c)&&c>=0&&c<21
const record=v=>!!v&&typeof v==='object'&&!Array.isArray(v)
const numbers=v=>Array.isArray(v)&&v.every(Number.isFinite)
function contactList(value,covers=false,minimum=2){
 if(typeof value!=='string'||value.length>262144)return false
 const rows=value.split('|')
 if(rows.length<minimum)return false
 return rows.every(row=>covers?/^\d{1,5}(,-?\d{1,10}){4},[01]$/.test(row):/^\d{1,5}(,-?\d{1,10}){4}$/.test(row))
}
function attributes(props){
 return record(props)&&Object.entries(props).every(([key,value])=>key!=='__proto__'&&
  (typeof value==='boolean'||typeof value==='string'||Number.isFinite(value)))
}
function validateNode(node,limit,depth=0){
 // VRT node positions are signed 32-bit native units. Off-map objects
 // on the disc can be over a billion units from the world origin.
 if(--limit.left<0||depth>64||!record(node)||Object.hasOwn(node,'meta')||!vector(node.pos,2**31)||!vector(node.size)||node.size.some(n=>n<0))return false
 if(node.shape!=null&&(!Number.isInteger(node.shape)||!lib.meshes[node.shape]))return false
 if(node.kind!=null&&typeof node.kind!=='string')return false
 if(node.record!=null&&(!Number.isInteger(node.record)||node.record<0))return false
 if(node.rot&&!vector(node.rot)||node.pivot&&!vector(node.pivot))return false
 for(const key of ['flags','lod','snd','colors','lightColours'])if(node[key]!=null&&!numbers(node[key]))return false
 if(node.props!=null&&!attributes(node.props))return false
 if(node.volumes!=null&&(!Array.isArray(node.volumes)||!node.volumes.every(v=>numbers(v)&&v.length===12)))return false
 if(node.tex!=null&&(!record(node.tex)||!Object.values(node.tex).every(numbers)))return false
 return node.children==null||Array.isArray(node.children)&&node.children.every(c=>validateNode(c,limit,depth+1))
}
function reject(){throw Error('Invalid browser backup.')}
function viewerSlot(value,min=2){
 if(value==null)return {}
 if(!Number.isInteger(value)||value<min||value>32767)reject()
 return {viewerSlot:value}
}
function readAssembly(b,imported){
 const group=b.savedAssembly
 if(group==null||group===false)return group
 const word=x=>Number.isInteger(x)&&x>=0&&x<=65535
 const {id,flags,size,children,pivot,objectName,objectLabels}=group
 if(objectName!=null&&(!word(objectName)||objectName>=32768))reject()
 if(objectLabels!=null&&(!record(objectLabels)||Object.entries(objectLabels).some(([key,n])=>
  !/^\d{1,5}$/.test(key)||!word(+key)||!word(n)||n>=32768)))reject()
 if(pivot!=null&&(!vector(pivot,2**31)||!pivot.every(Number.isInteger)))reject()
 if(!word(id)||!Array.isArray(flags)||flags.length!==5||!flags.every(word)||(flags[0]&6)!==4||
    !vector(size)||!size.every(x=>Number.isInteger(x)&&x>=0)||
    !Array.isArray(children)||children.length<1||children.length>maxPieces||
    children[0]?.partKey!==b.key)reject()
 return {id,flags,size,...viewerSlot(group.viewerSlot,id===0?0:2),
  ...group.liveSlot!=null&&{liveSlot:viewerSlot(group.liveSlot).viewerSlot},...pivot&&{pivot},
  ...objectName!=null&&{objectName},...objectLabels&&{objectLabels},
  ...group.initialPosition===true&&{initialPosition:true},children:children.map(child=>{
  if(!record(child)||typeof child.partKey!=='string'||!vector(child.pos,2**31)||!child.pos.every(Number.isInteger))reject()
  const {partKey,pos,turn}=child
  if(turn!=null&&(!Number.isInteger(turn)||turn<0||turn>3))reject()
  return {partKey:imported.get(partKey)?.key||partKey,pos,...turn&&{turn}}
 })}
}
export function restorePieces(model){
 if(!Array.isArray(model)||model.length>maxPieces)reject()
 const limit={left:32767}
 const imported=new Map()
 for(const b of model){
  if(!record(b)||typeof b.key!=='string'||!position(b.pos)||!Number.isInteger(b.rot)||b.rot<0||b.rot>3)reject()
  if(b.turned!=null&&typeof b.turned!=='boolean')reject()
  if(b.shelfTurn!=null&&(!Number.isInteger(b.shelfTurn)||b.shelfTurn<0||b.shelfTurn>3))reject()
  if(b.color!=null&&!colour(b.color))reject()
  if(b.priorColours!=null&&(!Array.isArray(b.priorColours)||b.priorColours.length>21||!b.priorColours.every(colour)))reject()
  if(b.decals!=null&&(!record(b.decals)||Object.entries(b.decals).some(([id,value])=>!/^\d{1,5}$/.test(id)||!Number.isInteger(value)||value<0||value>=84||value%21>=15)))reject()
  if(b.sides!=null&&(!Array.isArray(b.sides)||b.sides.length>32767||!b.sides.every(i=>Number.isInteger(i)&&i>=0&&i<65536)))reject()
  if(b.changes!=null&&(!record(b.changes)||!attributes(settings(b.changes))))reject()
  if(b.playFields!=null&&!attributes(b.playFields))reject()
  if(b.resumed!=null&&(!Number.isInteger(b.resumed)||b.resumed<0||b.resumed>65535))reject()
  if(b.changes?.$figure!=null&&!validPose(b.changes.$figure))reject()
  if(b.key.startsWith('import/')){
   if(!validateNode(b.definition,limit))reject()
   const old=imported.get(b.key)
   const existing=partRoot(b.key)
   if(old){
    if(old.definition!==b.definition&&JSON.stringify(old.definition)!==JSON.stringify(b.definition))reject()
   }else{
    const collision=existing&&existing!==b.definition&&JSON.stringify(existing)!==JSON.stringify(b.definition)
    imported.set(b.key,{key:collision?'import/'+crypto.randomUUID():b.key,definition:collision?b.definition:existing||b.definition})
   }
  }else if(b.definition!=null||!lib.roots.has(b.key))reject()
 }
 const parents=model.map(b=>readAssembly(b,imported))
 const pieces=[]
 for(const [i,b]of model.entries()){
  const {key,pos,rot,color,changes,priorColours,decals,sides,turned}=b
  if(b.cadOrder!=null&&(!Number.isInteger(b.cadOrder)||b.cadOrder<0||b.cadOrder>=maxPieces))reject()
  const labels=b.viewerLabels
  const slots=b.liveSlots
  const flags=b.detailFlags
  if(flags!=null){
   if(!record(flags))reject()
   const ids=new Set()
   for(const n of walk(b.definition??lib.roots.get(key)))if(n.lod){
    ids.add(String(n.id))
    if(n.lod[2])ids.add(String(n.lod[2]))
   }
   if(Object.entries(flags).some(([id,value])=>!ids.has(id)||typeof value!=='boolean'))reject()
  }
  const sequence=b.studOrder
  if(sequence!=null){
   if(!record(sequence))reject()
   const ids=new Set(Array.from(walk(b.definition??lib.roots.get(key)),n=>String(n.id)))
   for(const [id,rows]of Object.entries(sequence)){
    if(!ids.has(id)||!contactList(rows))reject()
   }
  }
  const covers=b.studCovers
  if(covers!=null){
   if(!record(covers))reject()
   const ids=new Set(Array.from(walk(b.definition??lib.roots.get(key)),n=>String(n.id)))
   for(const [id,entry]of Object.entries(covers)){
    if(!ids.has(id)||!Array.isArray(entry)||entry.length!==2||typeof entry[0]!=='boolean'||
       !contactList(entry[1],true))reject()
   }
  }
  if(b.cadLinks!=null&&!contactList(b.cadLinks,false,1))reject()
  const right=b.rightTriggers
  if(right!=null){
   if(!record(right))reject()
   const ids=new Set(Array.from(walk(b.definition??lib.roots.get(key)),n=>String(n.id)))
   if(Object.entries(right).some(([id,value])=>!ids.has(id)||typeof value!=='boolean'))reject()
  }
  const consumed=b.consumed
  if(consumed!=null){
   const ids=new Set(Array.from(walk(b.definition??lib.roots.get(key)),n=>n.id))
   if(!Array.isArray(consumed)||consumed.length>ids.size||
      new Set(consumed).size!==consumed.length||consumed.some(id=>!ids.has(id)))reject()
  }
  let hits=b.hitIds
  if(hits!=null){
   const ids=new Set(Array.from(walk(b.definition??lib.roots.get(key)),n=>n.id))
   // Older browser saves could include a transient stud alongside
   // the actual body triggers. Drop just those foreign pool numbers.
   if(!Array.isArray(hits)||hits.length>ids.size+lib.studStock.length||
      new Set(hits).size!==hits.length||
      hits.some(n=>!Number.isInteger(n)||n<0||n>65535||
       !ids.has(n)&&!lib.studStock.includes(n)))reject()
   hits=hits.filter(n=>ids.has(n))
  }
  if(slots!=null){
   const root=b.definition??lib.roots.get(key)
   if(!Array.isArray(slots)||slots.length>32767||
      slots.some(n=>!Number.isInteger(n)||n<0||n>32767)||
      slots.length!==Array.from(walk(root)).length||new Set(slots).size!==slots.length)reject()
  }
  if(labels!=null&&(!record(labels)||b.viewerSlot==null||Object.entries(labels).some(([i,n])=>
   !/^\d{1,5}$/.test(i)||+i>32767||!Number.isInteger(n)||n<1||n>32767)))reject()
  const order=b.attributeOrder
  const formats=b.shapeFormats
  if(formats!=null){
   if(!record(formats))reject()
   for(const [shape,f]of Object.entries(formats)){
    // Shape streams differ from object streams. The CD has 13
    // shapes without tag 0. The Surface in world 8 starts at tag 1
    // and empty shapes can start at tag 6. A present header is first.
    if(!/^\d{1,5}$/.test(shape)||!lib.meshes[shape]||!record(f)||
       f.plain!=null&&typeof f.plain!=='boolean'||!Array.isArray(f.order)||
       ![0,1,6].includes(f.order[0])||f.order.indexOf(0)>0||f.order.length>64||
       !f.order.every(n=>Number.isInteger(n)&&n>=0&&n<65535))reject()
   }
  }
  if(order!=null){
   if(!record(order))reject()
   for(const [index,tags]of Object.entries(order)){
    if(!/^\d{1,5}$/.test(index)||!Array.isArray(tags)||tags.length>64||tags[0]!==0||
       !tags.every(n=>Number.isInteger(n)&&n>=0&&n<65535))reject()
   }
  }
  const item=clone({key,pos,rot,color,changes,priorColours,decals,sides,turned,...sequence&&{studOrder:sequence},...covers&&{studCovers:covers},...imported.get(key),
   ...b.shelfTurn&&{shelfTurn:b.shelfTurn},...order&&{attributeOrder:order},...viewerSlot(b.viewerSlot),...labels&&{viewerLabels:labels},
   ...formats&&{shapeFormats:formats},
   ...b.catalogWorld===true&&isWorld(key)&&key!=='start'&&b.viewerSlot!=null&&{catalogWorld:true},
   ...slots&&{liveSlots:slots.slice()},
   ...hits?.length&&{hitIds:hits.slice()},
   ...consumed?.length&&{consumed:consumed.slice()},
   ...right&&{rightTriggers:{...right}},
   ...flags&&{detailFlags:{...flags}},
   ...b.propertiesRead===true&&{propertiesRead:true},
   ...b.hingeReset===true&&{hingeReset:true},
   ...b.cadLinks&&{cadLinks:b.cadLinks},
   ...b.reassigned===true&&{reassigned:true},
   ...b.cadOrder!=null&&{cadOrder:b.cadOrder},
   ...b.playFields&&{playFields:b.playFields},...b.resumed!=null&&{resumed:b.resumed},
   ...parents[i]!=null&&{savedAssembly:parents[i]}})
  const group=expand(item)
  if(pieces.length+group.length>maxPieces)reject()
  for(const part of group)pieces.push(part)
 }
 return pieces
}
export function cameraState(camera){
 if(!record(camera))return
 const {focus,azimuth,pitch,range}=camera
 if(vector(focus)&&[azimuth,pitch,range].every(Number.isFinite)&&range>0)return {focus:focus.slice(),azimuth,pitch,range}
}
export function readBackup(text){
 const data=JSON.parse(text)
 if(data?.version!==1||data.current!=null&&typeof data.current!=='string')reject()
 if(data.lastImport!=null&&typeof data.lastImport!=='string')reject()
 return {world:true,current:data.current,lastImport:data.lastImport,model:restorePieces(data.model),camera:cameraState(data.camera)}
}
