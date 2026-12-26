import {localPoint} from './numeric.js'
import {Script,field,reference} from './scl.js'
import {lib,spec,walk} from './data.js'
import {yaw,rememberVolume} from './turn.js'
import {bodyColour,paletteIndex} from './colours.js'

export function settings(changes){
 if(!changes?.$figure)return changes
 const {$figure,...values}=changes
 return values
}
export function properties(b){
 const {root,controller}=spec(b.key)
 return {...(controller||root).props,...settings(b.changes),...b.playFields}
}
// frmMinifig.But_minifig_form_Click chooses the two halves of a
// Minifig.dat row together. The unfilled last string reads as zero.
// Accessories count one past their last visible item. The object's
// own script wraps them and chooses the body colour at the next fit.
const outfitLimits={'HEADGEAR':0,FACE:1,BACKPACK:2,'BODY TEXTURE':3,
 'LEFT HAND TOOL':4,'RIGHT HAND TOOL':4,'LEG COLOUR':5}
export function outfitChange(key,current){
 const count=lib.scl.programs.minifigure.fields[9][1][outfitLimits[key]]+1
 const index=current===count?0:current+1
 if(key==='BODY TEXTURE'){
  const [body,arm]=lib.outfits.torsos[index]??[0,0]
  return {'BODY TEXTURE':body,'ARM COLOUR':arm}
 }
 if(key==='LEG COLOUR'){
  const [leg,hip]=lib.outfits.legs[index]??[0,0]
  return {'LEG COLOUR':leg,'HIP COLOUR':hip}
 }
 return {[key]:key==='FACE'&&index>count?0:index}
}
// The figure program also writes the vehicle properties on every
// outfit edit (SCL 05346–05664). They belong to the saved object,
// including when the user returns to the Toy Box without playing.
const computed=[
 'SEATED','TYPE','LEFT HAND TOOL','RIGHT HAND TOOL','BACKPACK','HEADGEAR',
 'BODY COLOUR','SPEED/ACCEL FACTOR','TOP SPEED','ACCELERATION','FRICTION',
 'ENGINE FORCE','CRUISING ALTITUDE'
]
function paint(node,colour){
 // During a wardrobe change SCL temporarily unlocks the entire body.
 // ColBrick updates all detail levels using their original SHP masks.
 const part=bodyColour({...node})
 if(!part.choices.has(colour))return
 for(const n of walk(node)){
  const mesh=lib.meshes[n.shape]
  if(!mesh?.colors||!n.colors&&!n.ownColors)continue
  n.colors=(n.colors||mesh.colors).map((_,i)=>paletteIndex(mesh,n,i+1,colour,0,part))
 }
}
function decal(node,id,next,side){
 if(!node.tex)return node
 const tex={}
 // TxSel derives the previous cell from the first UV. Every write
 // rounds to a single-precision value, including a row change.
 for(const [key,coords] of Object.entries(node.tex)){
  const dx=(next%side-Math.floor(coords[2]*side))/side
  const dy=(Math.floor(next/side)-Math.floor(coords[3]*side))/side
  tex[key]=coords[0]===id?coords.map((v,i)=>i<2?v:Math.fround(v+(i%2?dy:dx))):coords
 }
 return {...node,tex}
}
// Run the disc's Minifigure, Copy Collisions and Wrap Minifigure
// procedures against a private object hierarchy. The apparatus is kept
// read-only. Changed pieces retain the original slots, pivots and IDs.
const fitted=new WeakMap()
const degrees=360/65536
const vector=()=>[0,0,0]
function snapshot(n){
 const out={...n,pos:n.pos.slice(),size:n.size.slice(),flags:n.flags?.slice()||[0,0,0,0,0]}
 if(n.children)out.children=n.children.map(snapshot)
 if(n.volumes)out.volumes=n.volumes.map(v=>v.slice())
 if(n.rot)out.rot=n.rot.slice()
 return out
}
// Rider SCL 00819–01435 runs once when the part enters Build. A bike
// and Biker Bob's trike use it, but the motorbike has its own program
// despite sharing the trike's property-dialogue name.
export function initializeRider(node){
 if(!node.props||!node.script||node.kind!=='minifig_driver'&&node.kind!=='minifig_bikerbob')return
 // Both routines read prpchng? on the first pass, including the
 // bicycle and trike whose disc cards still have that bit set.
 node.propertiesRead=true
 if(lib.riders?.[node.record]!=='rider')return
 if(!node.children?.[0]?.children?.[3]?.children)return
 fit(node,null)
}
function fit(source,changes,intersect,edited,opening=false){
 const root=changes?snapshot(source):source
 const rider=source.kind==='minifig_driver'||lib.riders?.[source.record]==='rider'
 const toFields=props=>Object.fromEntries(Object.entries(props).map(([k,v])=>[k,typeof v==='boolean'?+v:v]))
 const props=toFields(source.props)
 const bodies=[null]
 function register(n,parent=0){
  const id=bodies.length
  const body={n,parent,rot:(n.rot||vector()).map(v=>v*degrees),children:[],pivot:n.pivot||n.size.map(v=>Math.trunc(v/2))}
  bodies.push(body)
  body.children=(n.children||[]).map(c=>register(c,id))
  return id
 }
 const me=register(root)
 // The opening drivers initialize before SCL 788 first writes 794
 // to counter 20. Their equipment references come from child(0).
 // Imported figures initialize after 788 and use the apparatus.
 const rig=register(opening?{...lib.apparatus,children:lib.catalog.start.children.slice(0,5)}:lib.apparatus)
 const node=id=>id?bodies[id].n:lib.catalog.start
 const child=id=>bodies[id]?.children[0]||0
 const siblings=id=>bodies[bodies[id].parent].children
 const globals={889:[me],998:[],1007:[]}
 const procedures={}
 let changed=false
 const host={
  me,objects:{[me]:props},globals,counters:{20:rig},markers:{1:0},
  'prpchng?':()=>+changed,
  'dead?':id=>+(!!id&&!!(node(id).flags[3]&8192)),
  kill:id=>{if(id)node(id).flags[3]|=8192},
  unkill:id=>{if(id)node(id).flags[3]&=~8192},
  Select(){},Intersct:()=>intersect?+intersect(root,props):0,
  // After changing posture, AddBrick turns each oriented body back
  // and forth to rebuild its connectors (10004880–100048CC).
  AddBrick:id=>{
   for(const n of walk(node(id)))if(n.volumes&&bodyColour({...n}).orientation){
    for(const v of n.volumes)rememberVolume(v)
   }
  },
  child,gsibling:(id,n)=>{const list=siblings(id);return list[list.indexOf(id)+n]||0},
  numchild:id=>bodies[id].children.length,
  type:id=>reference(()=>node(id).shape??-1,index=>{
   const n=node(id)
   if(index<0)delete n.shape
   else n.shape=index
   return index
  }),
  dflags:id=>{
   const f=node(id).flags
   return reference(()=>f[0]|f[1]<<16,value=>{
    f[0]=value&65535;f[1]=value>>>16
    return value
   })
  },
  vis:id=>{if(id&&node(id).flags)node(id).flags[3]&=~32768},
  invis:id=>{if(id)(node(id).flags??=[0,0,0,0,0])[3]|=32768},
  TxSel:(id,index,sprite,cols)=>{
   const n=node(id)
   n.tex=decal(n,sprite,index,cols).tex
  },
  ColBrick:(id,value)=>paint(node(id),value),
  apos:(x,y,z,id,a,b,c)=>{
   const {n,rot,pivot}=bodies[id]
   const p=localPoint([x,y,z],n.pos,pivot,rot)
   ;[a,b,c].forEach((slot,i)=>slot?.write(p[i]))
  },
  call:id=>procedures[id].run()
 }
 for(const [i,axis]of ['x','y','z'].entries()){
  host[axis+'pos']=id=>field(node(id).pos,i,99)
  host[axis+'size']=id=>field(node(id).size,i,99)
  host[axis+'cent']=id=>field(bodies[id].pivot,i,99)
  host[axis+'rot']=id=>field(bodies[id].rot,i,98)
  host['i'+axis+'rot']=id=>reference(()=>bodies[id].rot[i],value=>{
   const n=node(id)
   ;(n.rot??=vector())[i]=Math.round(value/degrees)
   return value
  })
  for(const [label,offset]of [['size',i],['off',i+3]]){
   host['c'+axis+label]=(id,num)=>{
    const n=node(id)
    const volume=n.volumes?.[num-1]
    if(!volume)return reference(()=>0,x=>x)
    return field(volume,offset,99)
   }
  }
 }
 for(const [number,name]of [[970,'copyCollision'],[1130,'wrapMinifigure']]){
  const vm=procedures[number]=new Script(name,host)
  globals[number]=vm.locals
 }
 const script=new Script(rider?'rider':lib.versions[source.record]||'minifigure',host)
 if(!rider)script.locals[2]=0
 script.run()
 if(!changes){
  for(const key of [...computed,'SPEED']){
   if(typeof source.props[key]==='number')source.props[key]=props[key]
  }
  return
 }
 // The startup path reads tool fields in left/right order. The edit path
 // uses right/left order. Preserve this on the first change only.
 if(edited&&!rider)script.locals[4]=[props['RIGHT HAND TOOL'],props['LEFT HAND TOOL']]
 Object.assign(props,toFields(changes))
 changed=true
 script.run()
 root.props={...source.props,...changes}
 for(const key of new Set([...Object.keys(changes),...computed])){
  if(!(key in props))continue
  root.props[key]=typeof source.props[key]==='boolean'?!!props[key]:props[key]
 }
 return root
}
export function dress(node,changes){
 if(!changes||node.children?.length!==13&&node.kind!=='minifig_driver')return node
 const cached=fitted.get(changes)
 if(cached?.source===node)return cached.value
 const value=fit(node,settings(changes),null,true,changes.$figure?.opening)
 if(changes.$figure)applyPose(value,changes)
 fitted.set(changes,{source:node,value})
 return value
}

// Store only the fields that differ from fitting the final choices in
// one step. A stand/sit cycle can realign the wrists, TxSel rounds UVs
// on every click, and Copy Collisions uses the current facing direction.
function applyPose(root,changes){
 // Replaying only the last choices can hit a different path through
 // SCL. If a stance was obstructed the live script has already wrapped
 // the replacement legs. Keep the result, even if SEATED did not change.
 const {rows}=changes.$figure
 Object.assign(root.props,settings(changes))
 const nodes=[...walk(root)]
 for(const [i,field,key,values]of rows){
  const n=nodes[i]
  if(!n)continue
  if(field==='shape'){
   if(values[0]===-1)delete n.shape
   else n.shape=values[0]
  }
  else if(field==='position')n.pos=values.slice()
  else if(field==='size')n.size=values.slice()
  else if(field==='rotation')n.rot=values.slice()
  else if(field==='mode')n.flags[0]=(n.flags[0]&~0x1020)|(values[0]&0x1020)
  else if(field==='paint'&&values.length===n.colors?.length)n.colors=values.slice()
  else if(field==='box'&&n.volumes?.[key])n.volumes[key]=values.slice()
  else if(field==='uv'&&n.tex?.[key]?.length===values.length+2){
   n.tex={...n.tex,[key]:[...n.tex[key].slice(0,2),...values]}
  }
 }
}
function poseChanges(base,current){
 const rows=[]
 const defaults=[...walk(base)]
 const compare=(i,field,key,a,b)=>{
  if(a&&b&&a.length===b.length&&a.some((v,j)=>v!==b[j]))rows.push([i,field,key,b])
 }
 let i=0
 for(const n of walk(current)){
  const other=defaults[i]
  // On the first update nTool can still identify the opposite hand.
  // If the two IDs happen to match, SCL leaves that hand's mesh alone.
  if((n.shape??-1)!==(other.shape??-1))rows.push([i,'shape',0,[n.shape??-1]])
  if(i)compare(i,'position',0,other.pos,n.pos)
  compare(i,'size',0,other.size,n.size)
  compare(i,'rotation',0,other.rot||vector(),n.rot||vector())
  if(!i)compare(i,'mode',0,[other.flags[0]&0x1020],[n.flags[0]&0x1020])
  compare(i,'paint',0,other.colors,n.colors)
  n.volumes?.forEach((v,k)=>compare(i,'box',k,other.volumes?.[k],v))
  if(n.tex&&n.tex!==other.tex)for(const [face,v]of Object.entries(n.tex)){
   compare(i,'uv',+face,other.tex?.[face]?.slice(2),v.slice(2))
  }
  i++
 }
 return rows
}
export function validPose(p){
 if(!p||!Number.isInteger(p.turn)||p.turn<0||p.turn>3||!Array.isArray(p.rows)||p.rows.length>1024)return false
 if(p.opening!=null&&typeof p.opening!=='boolean')return false
 return p.rows.every(row=>{
  if(!Array.isArray(row)||row.length!==4)return false
  const [i,field,key,v]=row
  if(!Number.isInteger(i)||i<0||i>=32767||!Number.isInteger(key)||key<0||key>65535||!Array.isArray(v))return false
  if(field==='shape')return v.length===1&&Number.isInteger(v[0])&&v[0]>=-1&&v[0]<lib.meshes.length
  if(field==='uv')return v.length<=1024&&v.every(x=>Number.isFinite(x)&&Math.abs(x)<256)
  if(field==='paint')return v.length<=4096&&v.every(x=>Number.isInteger(x)&&x>=0&&x<256)
  if(field==='size')return v.length===3&&v.every(x=>Number.isInteger(x)&&x>=0&&x<65536)
  if(field==='rotation')return v.length===3&&v.every(x=>Number.isInteger(x)&&Math.abs(x)<=65536)
  if(field==='mode')return !i&&v.length===1&&Number.isInteger(v[0])&&(v[0]&0x1020)===v[0]
  return v.length===({position:3,box:12})[field]&&v.every(x=>Number.isInteger(x)&&Math.abs(x)<2**31)
 })
}
export function changeProperties(b,edit,intersect){
 const {controller}=spec(b.key)
 const changes={...settings(b.changes),...edit}
 if(!controller||controller.children?.length!==13&&controller.kind!=='minifig_driver')return {...b,changes}
 // Edit in the axes of the placed figure. Restore catalogue axes for
 // Build, whose outer mesh already supplies the quarter turns.
 const before=snapshot(dress(controller,b.changes))
 before.pos=[0,0,0]
 if(b.turned||b.rot!==(b.changes?.$figure?.turn??0)){
  for(const n of walk(before))for(const v of n.volumes||[])rememberVolume(v)
 }
 for(let q=0;q<b.rot;q++)yaw(before,before.size[0],true)
 const opening=b.changes?.$figure?.opening??(b.key.startsWith('start#')&&!b.reassigned&&controller.kind==='minifig_town')
 const current=fit(before,edit,intersect,!!b.changes,opening)
 for(const [key,value]of Object.entries(current.props)){
  // SCL 05000 writes the body's colour even when the new jacket
  // uses the same paint. Keep this result in the saved edit too.
  const painted=key==='BODY COLOUR'&&'BODY TEXTURE'in edit
  if(painted||key in edit||value!==before.props[key])changes[key]=value
 }
 for(let q=b.rot;q<4&&b.rot;q++)yaw(current,current.size[0],true)
 const value=fit(controller,changes,null,true,opening)
 const rows=poseChanges(value,current)
 if(rows.length||b.rot||b.turned||opening){
  changes.$figure={turn:b.rot,rows,...opening&&{opening}}
  applyPose(value,changes)
 }
 fitted.set(changes,{source:controller,value})
 const result={...b,changes}
 delete result.turned
 return result
}
