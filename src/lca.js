import {readAsset} from './resources.js'
// LEGO Creator save files. A .lca contains a Superscape 5.10 VRT split
// into 5,000-byte records. Only shapes from the local disc are accepted.
// Script bytes in opened files are never run.
import {lib,origin,unit,scale,sub,sum,make,register,partRoot,dims,spec,walk,assemblyOf,memberMatches,resolveShapes} from './data.js'
import {coverage} from './coverage.js'
import {shelfPieces} from './shelf.js'
import {preparePart} from './parts.js'
import {initializeRider} from './figures.js'
import {initializePalm} from './system.js'
import {occupiedSlots,handleAt,handleLimit,partSlot,parentSlot} from './handles.js'

const bytes=n=>new Uint8Array(n)
const view=b=>new DataView(b.buffer,b.byteOffset,b.byteLength)
const unpack=s=>Uint8Array.from(atob(s),c=>c.charCodeAt(0))
function encode(arr){
 let s=''
 for(let i=0;i<arr.length;i+=16384)s+=String.fromCharCode(...arr.subarray(i,i+16384))
 return btoa(s)
}
const word=(b,i)=>view(b).getUint16(i,true)
const dword=(b,i)=>view(b).getUint32(i,true)
const int=(b,i)=>view(b).getInt32(i,true)
const short=(b,i)=>view(b).getInt16(i,true)
const float=(b,i)=>view(b).getFloat32(i,true)
const put16=(b,i,v)=>view(b).setUint16(i,v,true)
const put32=(b,i,v)=>view(b).setUint32(i,v,true)
const putFloat=(b,i,v)=>view(b).setFloat32(i,v,true)
function text(b,off=0,n=b.length-off){
 let s=''
 for(let i=off;i<off+n&&i<b.length&&b[i];i++)s+=String.fromCharCode(b[i])
 return s.trim()
}
function join(chunks){
 const out=bytes(chunks.reduce((n,b)=>n+b.length,0))
 let i=0
 for(const b of chunks){out.set(b,i);i+=b.length}
 return out
}
function check(ok,message='Invalid Creator data'){
 if(!ok)throw new Error(message)
}
function sumSigned(data){
 let total=0
 for(const n of data)total+=n<128?n:n-256
 return total
}
export function unwrap(file){
 // Import 300 compares only four bytes of the padded signature,
 // then tests the major version before opening the VRT stream.
 const version=text(file,8,8)
 check(file.length<=64*1024*1024&&text(file,0,4)==='LEGO'&&/^\d{4}$/.test(version),'Choose a Creator .lca save.')
 check(version[0]==='1','This save needs a different version of LEGO Creator.')
 // There must be one more length record even after a whole number
 // of 5,000-byte payloads. A cut just before it used to look valid.
 check(file.length>=24&&(file.length-16)%5008>=8,'The last data block in this Creator save is damaged.')
 const chunks=[]
 for(let i=16;i<file.length;i+=5008){
  const chunk=file.subarray(i+8,i+5008)
  const expected=text(file,i,8)
  const total=chunk.length?sumSigned(chunk):i>16?view(file).getInt8(i-5000):0
  check(i+8<=file.length&&/^-?\d+$/.test(expected)&&Number(expected)===total,'A data block in this Creator save is damaged.')
  chunks.push(chunk)
 }
 return join(chunks)
}
function section(data,name){
 const end=word(data,256)
 check(text(data,244,4)==='.VRT'&&end<=32)
 for(let i=0;i<end;i++){
  const p=258+i*22
  if(text(data,p,14).endsWith('.'+name)){
   const off=dword(data,p+14),size=dword(data,p+18)
   check(off+size<=data.length&&size>256)
   return data.subarray(off,off+size)
  }
 }
 throw new Error('Missing '+name+' section')
}
function* records(b,start=256){
 let p=start
 while(p+2<=b.length){
  const record={},offset=p
  if(word(b,p)===65535)break
  while(word(b,p)!==65535){
   const key=word(b,p),length=word(b,p+2)
   check(length>=4&&p+length<=b.length&&!record[key])
   record[key]=b.subarray(p+4,p+length)
   p+=length
  }
  p+=2
  yield {record,offset}
 }
}
const meshKey=d=>[0,1,2,3,5,8].map(k=>d[k]||'').join('.')
const shapeKeys=new Map()
let tables,loading,startNodes
export function installTemplates(data){
 tables=data
 startNodes=new Map()
 if(lib.catalog?.start)for(const n of walk(lib.catalog.start)){
  if(n.id!=null)startNodes.set(n.id,n)
 }
 known=null
 shapeKeys.clear()
 tables.models.forEach((d,i)=>{
  const k=meshKey(d)
  if(!shapeKeys.has(k))shapeKeys.set(k,[])
  shapeKeys.get(k).push(i)
 })
}
export async function loadTemplates(){
 if(tables)return
 loading??=readAsset('./art/native.bin').then(async r=>{
  if(!r.ok)throw new Error('Run the disc importer to make the save templates.')
  installTemplates(await new Response(r.body.pipeThrough(new DecompressionStream('gzip'))).json())
 }).finally(()=>{loading=null})
 return loading
}
function shapeMap(b,formats){
 const labels=new Map()
 for(const {record:d}of records(b,dword(b,240)+2))if(d[1])labels.set(short(d[1],0),d[1])
 const resident=new Set(Object.values(lib.shapes))
 const result=[]
 let skip=true
 for(const {record:d}of records(b)){
  if(skip){skip=false;continue}
  const model={}
  for(const k of [0,1,2,3,5,8])if(d[k])model[k]=encode(d[k])
  const raw=labels.get(result.length),name=raw&&text(raw,2,32)
  const keys=shapeKeys.get(meshKey(model))
  const key=keys?.find(k=>lib.meshes[k].name===name)??keys?.[0]
  check(key!=null,'This save uses a shape missing from the imported disc'+(name?' ('+name+')':'')+'.')
  if(formats&&!resident.has(key)&&lib.resident[key]==null){
   // A non-resident shape retains its attribute chain and annotation
   // on import. Recreate a plain name from the catalogue only if the
   // whole 32-byte field (including padding) matched the input.
   const plain=name===lib.meshes[key].name&&raw?.length===34&&
    ascii(name,32).every((v,i)=>raw[i+2]===v)
   const order=Object.keys(d).map(Number).sort((a,b)=>d[a].byteOffset-d[b].byteOffset)
   if(plain||order.some((k,i)=>k!==tables.shapeInfo[key]?.order[i])){
    formats.set(key,{order,...plain&&{plain:true}})
   }
  }
  result.push(key)
 }
 return result
}
function properties(b){
 const props=Object.create(null)
 for(let i=0;i<word(b,0);i++){
  const p=4+i*46,key=text(b,p+2,32),kind=word(b,p)
  let value=int(b,p+34)
  if(kind===1){
   const length=int(b,p+38)
   check(value>=4&&length>=0&&value-4+length<=b.length)
   value=text(b,value-4,length)
  }else if(kind===2){
   value=float(b,p+34)
   check(Number.isFinite(value))
  }else if(kind===3)value=!!(value&255)
  props[key]=value
 }
 return props
}
function textures(b){
 const tex={}
 let p=4
 for(let i=0;i<word(b,0);i++){
  const face=word(b,p),n=word(b,p+2)
  const coords=[word(b,p+4),word(b,p+6)]
  check(p+20+n*8<=b.length)
  for(let j=0;j<2*n;j++){
   const v=float(b,p+20+j*4)
   check(Number.isFinite(v))
   coords.push(v)
  }
  tex[face]=coords
  p+=20+8*n
 }
 return tex
}
const xyz=(b,off)=>[int(b,off),int(b,off+4),int(b,off+8)]
function readWorld(b,shapes){
 const nodes=new Map()
 for(const {record:d,offset}of records(b)){
  const h=d[0]
  check(h?.length===64&&nodes.size<32767)
  const shape=short(h,50),flags=Array.from({length:5},(_,i)=>word(h,54+i*2))
  const n={id:word(h,2),pos:xyz(h,34),size:xyz(h,22)}
  check(n.size.every(v=>v>=0&&v<=10000000))
  if(flags.some(Boolean))n.flags=flags
  if(shape!==-1){
   check(shapes[shape]!=null)
   n.shape=shapes[shape]
  }
  if(d[3]){
   const rot=[short(d[3],0),short(d[3],2),short(d[3],4)]
   if(rot.some(Boolean))n.rot=rot
   if(d[3].length>=12){
    const initial=rot.map((v,i)=>short(d[3],6+2*i))
    if(initial.some((v,i)=>v!==rot[i]))n.initialRot=initial
   }
   n.pivot=xyz(d[3],14)
  }
  if(d[4]){
   check(d[4].length===10)
   n.lod=[dword(d[4],0),dword(d[4],4),word(d[4],8)]
  }
  if(d[20]&&d[20].length===2+word(d[20],0)*48){
   n.volumes=Array.from({length:word(d[20],0)},(_,i)=>Array.from({length:12},(_,j)=>int(d[20],2+i*48+j*4)))
  }
  if(d[31]){
   n.props=properties(d[31]);n.kind=n.props['VB DIALOGUE']||''
   delete n.props['VB DIALOGUE']
   check(typeof n.kind==='string')
  }
  if(d[32]){
   n.tex=textures(d[32])
   if(d[32][2]&16)n.texLight=true
  }
  if(d[23]){
   const original=lib.meshes[n.shape]?.colors
   check(d[23].length===original?.length)
   n.relight=true
   if(d[23].some((v,i)=>v!==original[i]))n.lightColours=Array.from(d[23])
  }
  if(d[1]){
   const colors=Array.from(d[1]),original=lib.meshes[n.shape]?.colors
   if(colors.length!==original?.length||colors.some((v,i)=>v!==original[i]))n.colors=colors
   else n.ownColors=true
   if(colors.length<original?.length){
    const end=d[1].byteOffset-b.byteOffset+d[1].length
    n.colourTail=Array.from(b.subarray(end,end+Math.min(4,original.length-colors.length)))
   }
  }
  if(d[6])n.script=true
  if(d[15])n.snd=Array.from({length:Math.min(12,d[15].length>>1)},(_,i)=>short(d[15],i*2))
  nodes.set(offset,{n,child:int(h,4),sibling:int(h,8),d})
 }
 function children(p,depth){
  const result=[]
  check(depth<=64)
  while(p){
   const link=nodes.get(p)
   check(link,'Invalid or cyclic object links')
   const {n,child,sibling,d}=link
   nodes.delete(p)
   if(child)n.children=children(p+child,depth+1)
   Object.defineProperty(n,'sourceRecord',{value:d,configurable:true})
   result.push(n)
   p=sibling?p+sibling:0
  }
  return result
 }
 const roots=children(256,0)
 check(!nodes.size&&roots.length===1)
 return roots[0]
}
function parseFile(file,formats){
 check(tables,'Save templates have not loaded')
 const raw=unwrap(file)
 const wld=section(raw,'WLD')
 return {root:readWorld(wld,shapeMap(section(raw,'SHP'),formats)),wld,raw}
}
export function readLca(file){
 return parseFile(file).root
}

// LoadWorld runs while the previous objects are still live. The temporary
// parent and the incoming root occupy the first two free handles. Descendants
// keep their slots even when Unlink later changes the display order.
function worldNames(){
 // SS3DLEGO 0045CFF2 looks up an incoming editor index as an old
 // handle, though SaveWorld wrote a traversal ordinal. Keep only
 // annotations that can be rebuilt from the original disc.
 const known=new Map()
 for(const [id,{editor}]of Object.entries(tables.worldInfo)){
  known.set(text(unpack(editor[0]),2,32),Number(id))
 }
 return known
}
function importSlots(root,wld){
 const slots=new Map()
 const names=new Map()
 const known=worldNames()
 const end=dword(wld,240)
 if(end>=256&&end+2<=wld.length&&word(wld,end)===65535){
  for(const {record:d}of records(wld,end+2)){
   const name=d[0]
   if(name?.length!==34)continue
   const id=known.get(text(name,2,32))
   if(id!=null)names.set(word(name,0),id)
  }
 }
 let slot=1
 for(const node of walk(root))slots.set(node,slot++)
 return node=>{
  const info={slot:slots.get(node)}
  let i=0
  for(const child of walk(node)){
   const id=names.get(child.id)
   if(id!=null)(info.labels??={})[i]=id
   i++
  }
  return info
 }
}

const putXYZ=(b,off,xyz)=>xyz.forEach((v,i)=>put32(b,off+4*i,Math.round(v)))
const ascii=(s,n)=>{
 const out=bytes(n)
 for(let i=0;i<Math.min(n-1,s.length);i++)out[i]=s.charCodeAt(i)
 return out
}
export function wrap(data){
 const header=ascii('1000',8)
 const chunks=[ascii('LEGO',8),header.slice()]
 // SCL 786 reuses one eight-byte header. ltoa writes through the NUL
 // only. Its last iteration also runs on exact multiples of 5000.
 // REPEAT 0 enters once, so the zero-length fread leaves the first
 // signed byte from the preceding block in nBuffer[0].
 for(let i=0;i<=data.length;i+=5000){
  const payload=data.subarray(i,i+5000)
  const total=payload.length?sumSigned(payload):i?view(data).getInt8(i-5000):0
  const decimal=String(total)
  for(let j=0;j<decimal.length;j++)header[j]=decimal.charCodeAt(j)
  header[decimal.length]=0
  chunks.push(header.slice(),payload)
 }
 return join(chunks)
}
const end=Uint8Array.of(255,255)
function orderedFields(fields,order=[]){
 // Object enumeration sorts integer keys, losing the original VRT list
 // order. A newly added palette or pivot follows the existing fields.
 return [...new Set([...order.map(String),...Object.keys(fields)])]
  .filter(k=>/^\d+$/.test(k)&&fields[k]!=null)
}
function record(fields,colourTail,order){
 const chunks=[]
 const keys=orderedFields(fields,order)
 // Some WLD private palettes omit the very last entry. The viewer
 // reads the low byte of the next property tag for that face. Keep
 // the palette directly before the original tag when serializing it.
 if(colourTail?.length&&fields[1]&&colourTail[0]>1&&fields[colourTail[0]]){
  keys.splice(keys.indexOf('1'),1)
  keys.splice(keys.indexOf(String(colourTail[0])),0,'1')
 }
 for(const kind of keys){
  const body=fields[kind]
  const h=bytes(4)
  check(body.length<65532)
  put16(h,0,+kind);put16(h,2,body.length+4)
  chunks.push(h,body)
 }
 chunks.push(end)
 return join(chunks)
}
function labelFields(kind,index,name,metadata,number,duplicate=false){
 const fields=decodeRecord(metadata)
 const field=fields[kind]??=bytes(34)
 put16(field,0,index)
 if(!metadata)field.set(ascii(name,32),2)
 if(number!=null){
  // The viewer overwrites the numeric suffix through its NUL only.
  const suffix='['+number+']'
  let i=2
  while(i<34&&field[i]&&field[i]!==91)i++
  if(duplicate||kind===1||field[i]===91){
   const p=Math.min(i,33-suffix.length)
   field.set(ascii(suffix,suffix.length+1),p)
  }
 }
 return fields
}
function label(...args){
 return record(labelFields(...args))
}
function objectLabel(n,index,temporary){
 if(!temporary&&!n.editor&&n.objectName==null)return
 const name='Object['+(n.objectName??n.newId)+']'
 const suffix=n.viewerSlot!=null&&n.objectName==null&&!n.keepLabel?n.newId:undefined
 return labelFields(0,index,name,n.editor,suffix,n.duplicateName)
}
function decodeRecord(d){
 const fields={}
 for(const [key,value]of Object.entries(d||{}))if(/^\d+$/.test(key))fields[key]=unpack(value)
 return fields
}
// Editor names have a viewer-wide namespace. The first imported
// object retains a free name. Subsequent instances take the new
// handle suffix in allocation order, even after SaveWorld reverses
// the live roots, or a Ctrl selection rearranges siblings.
function markDuplicateLabels(records,scene,selection){
 const names=new Set(tables.residentNames)
 const named=records.filter(n=>n.viewerSlot!=null&&n.editor?.[0])
 // SaveStruct writes only the selected hierarchy. Earlier objects
 // elsewhere in the world still own their editor names. Read their
 // name records without adding their geometry to the model file.
 if(scene&&named.length){
  const included=new Set(selection.map(b=>b.id))
  for(const b of scene){
   if(included.has(b.id)||!b.liveSlots&&b.viewerSlot==null)continue
   const key=b.key.split('#')[0]
   const labels=(b.liveSlots&&b.viewerSlot==null||b.catalogWorld)&&tables.catalogInfo?.[key]
   if(!labels&&!b.viewerLabels)continue
   for(const [i,node]of spec(b.key).parts.entries()){
    const owner={id:node.id}
    viewerLabel(owner,b,key,labels,i)
    if(owner.editor?.[0]){
     owner.newId=handleAt(owner.viewerSlot)
     named.push(owner)
    }
   }
  }
 }
 for(const n of named.sort((a,b)=>a.viewerSlot-b.viewerSlot)){
  const name=String.fromCharCode(...unpack(n.editor[0]).subarray(2)).split('\0')[0]
  if(!name)continue
  n.duplicateName=names.has(name)
  names.add(n.duplicateName||name.includes('[')?name.split('[')[0]+'['+n.newId+']':name)
 }
}
// MergeImportedShapes (00460CB0) reuses resident records. A new
// shape with an existing name gets the one-based shape table number.
// A leading space is significant in the original string comparison.
function importedShapeLabels(records,formats){
 const changed=new Map()
 // A later LoadBrick can claim a vacant object handle below the
 // world. The shape table is separate and its earlier names stay put.
 const shapes=records.filter(n=>n.shapeSlot!=null&&n.shape!=null).sort((a,b)=>a.shapeSlot-b.shapeSlot)
 if(!shapes.length)return changed
 const resident=Object.values(lib.shapes)
 const seen=new Set(resident)
 const name=key=>{
  if(formats.get(key)?.plain)return lib.meshes[key].name
  const data=tables.shapeInfo[key]?.editor?.[1]
  if(!data)return ''
  const raw=unpack(data)
  return String.fromCharCode(...raw.subarray(2)).split('\0')[0]
 }
 const names=new Set(resident.map(name))
 let count=resident.length
 for(const {shape}of shapes){
  if(seen.has(shape))continue
  seen.add(shape)
  count++
  const value=name(shape)
  if(value&&names.has(value)){
   changed.set(shape,count)
   names.add(value.split('[')[0]+'['+count+']')
  }else names.add(value)
 }
 return changed
}
function writeShapes(order,records){
 const formats=new Map()
 for(const n of records)if(n.shapeFormat&&!formats.has(n.shape))formats.set(n.shape,n.shapeFormat)
 const labels=importedShapeLabels(records,formats)
 const header=unpack(tables.shapes)
 const parts=[header]
 const names=[label(1,-1,'  Group  ')]
 for(const [key,index] of order){
  const info=tables.shapeInfo?.[key]
  const format=formats.get(key)
  parts.push(record(decodeRecord(tables.models[key]),null,format?.order??info?.order))
  names.push(label(1,index,lib.meshes[key].name||'Shape '+index,format?.plain?null:info?.editor,labels.get(key)))
 }
 parts.push(end)
 put32(header,240,parts.reduce((total,b)=>total+b.length,0))
 return join([...parts,end,...names,end])
}
function updateProperties(d,props){
 for(let i=0;i<word(d,0);i++){
  const p=4+i*46,k=word(d,p),name=text(d,p+2,32)
  if(!Object.hasOwn(props,name))continue
  const value=props[name]
  if(k===1){
   const at=int(d,p+34)-4,size=int(d,p+38)
   // The viewer writes the new string through the NUL and keeps
   // bytes after it intact, including the previous CONTROLLER mode.
   if(at>=0&&at+size<=d.length&&value!==text(d,at,size)){
    const s=String(value)
    d.set(ascii(s,Math.min(size,s.length+1)),at)
   }
  }else if(k===2)putFloat(d,p+34,+value)
  else if(k===3)d[p+34]=+!!value
  else put32(d,p+34,Math.round(value))
 }
}
// A vehicle or driver script that reached WAITF keeps its cleared
// continuation word on disk. Only update the single-slot RESUME form
// in the supplied template, immediately after its optional INIT.
function resumeSlot(d){
 if(d.length<4||d[0]!==15)return -1
 let p=4+word(d,2)
 if(d[p]===16&&p+4<=d.length)p+=4+word(d,p+2)
 return p+11<=d.length&&d[p]===14&&d[p+5]===0&&d[p+6]===1?p+7:-1
}
function clearResume(d){
 const p=resumeSlot(d)
 if(p>=0)put32(d,p,-1)
}
function clearedResume(d){
 const p=resumeSlot(d)
 return p>=0&&int(d,p)===-1
}
function updateDecals(d,tex){
 let p=4
 for(let i=0;i<word(d,0);i++){
  const face=word(d,p),n=word(d,p+2),uv=tex[face]
  if(uv&&uv.length===2+2*n){
   put16(d,p+4,uv[0])
   put16(d,p+6,uv[1])
   // A few authored UVs carry a negative zero. Preserve the exact
   // template spelling when a coordinate has not moved, even after
   // the values have passed through JSON or a numeric array.
   for(let j=0;j<n*2;j++){
    const at=p+20+4*j,v=uv[j+2]
    if(v!==float(d,at))putFloat(d,at,v)
   }
  }
  p+=20+8*n
 }
}
// Check the whole hierarchy before reusing a handle from an opened
// file. Unrelated catalogue models can have overlapping number ranges.
function matchesStart(n,source){
 if(!source||n.id!==source.id||n.children?.length!==source.children?.length)return false
 return !n.children||n.children.every((c,i)=>matchesStart(c,source.children[i]))
}

// ImportObjects rewrites entries indexed by an old handle. A fresh
// handle can also fall on a stale entry that never got renamed. The
// same rule applies to a model's outer assembly and its components.
function importedLabel(n,key,labels,id=n.id){
 if(!labels)return
 if(labels[id]){
  n.editor=labels[id]
  return
 }
 const allocated=handleAt(n.viewerSlot)
 if(!labels[allocated])return
 const root=lib.catalog[key]
 if(root&&!Array.from(walk(root)).some(o=>o.id===allocated)){
  n.editor=labels[allocated]
  n.keepLabel=true
 }
}

function viewerLabel(n,b,key,labels,i){
 n.viewerSlot=partSlot(b,i)
 const editor=b.viewerLabels?.[i]
 if(editor!=null)n.editor=tables.worldInfo[editor]?.editor
 else importedLabel(n,key,labels)
}

// A world keeps the original parent only while every member still has
// the same local transform. A displaced, turned or deleted member must
// be written at its edited position, not snapped back to its old parent.
function worldGroups(items,parts,groups){
 const roots=[]
 for(let i=0;i<parts.length;){
  const group=assemblyOf(items[i])
  const list=group?.children
  if(list?.length&&i+list.length<=items.length&&!group.script){
   const pos=sub(parts[i].pos,list[0].pos)
   const intact=list.every((node,j)=>{
    const b=items[i+j]
    return b.rot===(node.turn||0)&&memberMatches(node,b)&&node.pos.every((x,k)=>pos[k]+x===parts[i+j].pos[k])
   })
   if(intact){
    const children=parts.slice(i,i+list.length)
    children.forEach((child,j)=>child.pos=list[j].pos.slice())
    const branch={pos,flags:group.flags,size:group.size,pivot:group.pivot,children}
    // A catalogue parent can carry its own initial-position and
    // orientation attributes. Do not copy record indices from backups.
    const saved=startNodes.get(group.id)
    if(children[0].resident&&saved?.children?.some(c=>c.id===children[0].id)&&
       (saved.flags?.[0]&6)===4&&!saved.script){
     branch.record=saved.record
     branch.id=group.id
     branch.resident=true
    }else if(!items[i].savedAssembly&&group.record!=null)branch.record=group.record
    if(items[i].catalogWorld){
     const original=assemblyOf({key:items[i].key})
     if(original?.id===group.id){
      branch.record=original.record
      branch.editor=tables.catalogInfo?.[items[i].key.split('#')[0]]?.[group.id]
     }
    }
    if(group.viewerSlot!=null){
     branch.viewerSlot=parentSlot(group)
     branch.objectName=group.objectName
     if(group.id===0&&group.objectName==null){
      const key=items[i].key.split('#')[0]
      const original=assemblyOf({key:items[i].key})
      if(original)importedLabel(branch,key,tables.catalogInfo?.[key],original.id)
     }
    }
    if(group.initialPosition)branch.initialPosition=true
    groups.add(branch)
    roots.push(branch)
    i+=list.length
    continue
   }
  }
  roots.push(parts[i++])
 }
 return roots
}
function layoutWorld(items,model,direct,detail,hits,scene,detached){
 let lo=[0,0,0],hi=[0,0,0]
 if(model){
  check(items.length>0,'Select a model before saving it.')
  lo=[Infinity,Infinity,Infinity];hi=[-Infinity,-Infinity,-Infinity]
  for(const b of items){
   const size=dims(b)
   for(let i=0;i<3;i++){
    lo[i]=Math.min(lo[i],Math.round(b.pos[i]*unit))
    hi[i]=Math.max(hi[i],Math.round((b.pos[i]+size[i])*unit))
   }
  }
 }
 const offset=model?scale(lo,-1):origin
 const masks=coverage(items),exposed=new Set()
 const children=items.map(b=>{
  const part=preparePart(b,offset,masks.get(b)??exposed)
  if(b.attributeOrder){
   let index=0
   for(const n of walk(part)){
    const order=b.attributeOrder[index++]
    if(order)n.fieldOrder=order
   }
  }
  if(b.key.startsWith('start#')&&!b.reassigned||b.definition&&matchesStart(part,startNodes.get(part.id))){
   for(const n of walk(part))n.resident=true
  }
  if((b.liveSlots||b.viewerSlot!=null)&&tables.vacancies){
   const key=b.key.split('#')[0]
   const labels=(b.liveSlots&&b.viewerSlot==null||b.catalogWorld)&&tables.catalogInfo?.[key]
   let i=0
   for(const n of walk(part)){
    viewerLabel(n,b,key,labels,i)
    if(n.shape!=null){
     n.shapeSlot=b.viewerSlot==null?65536+n.viewerSlot:b.viewerSlot+i
     n.shapeFormat=b.shapeFormats?.[n.shape]
    }
    i++
   }
  }
  const visibility=detail?.get(b.id)
  const triggers=hits?.get(b.id)??(b.hitIds&&new Set(b.hitIds))
  if(visibility||b.detailFlags||triggers||b.rightTriggers)for(const n of walk(part)){
   const hidden=visibility?.get(n.id)??b.detailFlags?.[n.id],active=triggers?.has(n.id)
   const right=b.rightTriggers?.[n.id]
   if(hidden==null&&!active&&right==null)continue
   n.flags=n.flags?.slice()||[0,0,0,0,0]
   if(hidden!=null)n.flags[3]=hidden?n.flags[3]|512:n.flags[3]&~512
   // The viewer consumes the cursor events (0048CA80) on the picked
   // face. TriggerPickedObject (0047FB00) leaves the primary click set.
   if(active)n.flags[4]=(n.flags[4]&~0x3000)|1
   if(right!=null)n.flags[4]=(n.flags[4]&~0x3000)|(right?0x2000:0)
  }
  return part
 })
 const groups=new Set()
 // SaveStruct (913, 02535) exports Unlink's actual object, which can
 // be a single body, a persistent kit or a newly formed group. Only
 // synthesize a parent when serializing an ungrouped list of pieces.
 let root,temporary=true
 if(model){
  const base=sum(lo,origin)
  if(lib.viewer&&!direct&&(children.length===1||assemblyOf(items[0])?.children?.length===children.length)){
   const roots=worldGroups(items,children.map(n=>({...n})),groups)
   if(roots.length===1){
    root=roots[0]
    root.pos=sum(root.pos,base)
    temporary=false
   }else groups.clear()
  }
  root??={pos:base,size:sub(hi,lo),flags:[4,16384,0,0,0],children}
 }else{
  // SaveWorld at 03107 / 03120 adopts each root at the front of a
  // temporary object. The original child lists stay in place.
  root={pos:[0,0,0],size:[10000,10000,10000],children:direct?children:worldGroups(items,children,groups).reverse()}
 }
 const order=new Map()
 const records=[]
 const maps=new WeakMap()
 const occupied=new Set()
 // SaveWorld allocates its temporary parent after imported bricks
 // and the vehicle groups created by LegoMode.
 const reserved=occupiedSlots(items,false,detached)
 for(const g of groups)if(g.viewerSlot!=null)reserved.add(g.viewerSlot)
 let rootSlot=0
 while(reserved.has(rootSlot))rootSlot++
 function assign(n,map){
  // Startup objects retain their handles in the viewer. A second
  // instance of the same model needs its own handles and references.
  let id=4096+records.length
  if(n===root&&temporary&&tables.firstHandle)id=rootSlot&&tables.vacancies?handleAt(rootSlot):tables.firstHandle
  else if(n.viewerSlot!=null&&tables.vacancies){
   const allocated=handleAt(n.viewerSlot)
   if(allocated<handleLimit&&!occupied.has(allocated))id=allocated
  }else if(n.resident&&n.id>0&&n.id<4096&&!occupied.has(n.id)){
   id=n.id
   const info=tables.worldInfo?.[id]
   if(info&&matchesStart(n,startNodes.get(id)))n.editor=info.editor
  }
  while(occupied.has(id))id++
  occupied.add(id)
  check(id<handleLimit,'Too many objects for a Creator file.')
  if(n.id!=null)map.set(n.templateId??n.id,id)
  maps.set(n,map)
  n.newId=id
  records.push(n)
  if(n.shape!=null&&!order.has(n.shape))order.set(n.shape,order.size)
  for(const child of n.children||[])assign(child,n===root&&temporary||groups.has(n)?new Map():map)
  // LOD references are local siblings in the file we read. The two
  // shapes can be matched to unrelated catalogue templates, whose old
  // IDs have no relationship to the assembled hierarchy.
  if(n.children?.some(child=>child.lod?.[2])){
   const siblings=new Map(n.children.map(c=>[c.id,c.newId]))
   for(const c of n.children)if(c.lod?.[2]){
    c.detailId=siblings.get(c.lod[2])
    check(c.detailId,'This part has a missing detail shape.')
   }
  }
 }
 assign(root,new Map())
 // A hidden parent isn't written into the save. Its names are
 // still in use, even in a world export with no visible original.
 const others=model&&scene||[]
 markDuplicateLabels(records,detached?.length?others.concat(detached):others,items)
 return {order,root,children,records,groups,temporary,maps}
}

// Keep the allocation table of SaveWorld without writing the optional
// shape, palette and sprite streams. My Toy Box retains the editable
// instances (including custom paint, figure settings and turns). Loading
// a card assigns fresh handles and CAD ranks in the saved tree's order.
export function shelfWorld(items,detached){
 if(!lib.viewer||!tables?.vacancies||!items.length)return items
 const {records,root,groups,children,order}=layoutWorld(items,false,false,null,null,null,detached)
 const known=worldNames(),names=new Map(),slots=new Map()
 for(const [i,n]of records.entries()){
  slots.set(n,i+1)
  const name=objectLabel(n,i+1,n===root)?.[0]
  if(name){
   const id=known.get(text(name,2,32))
   if(id!=null)names.set(i+1,id)
  }
 }
 const parents=new Map()
 for(const group of groups)parents.set(group.children[0],group)
 const pieces=items.map((b,i)=>{
  // Discard session-only editor labels and handles, including the
  // live slot of a parent retained by a previous LoadWorld.
  const {liveSlots,viewerLabels,catalogWorld,savedAssembly,cadLinks,...part}=b
  const node=children[i]
  part.viewerSlot=slots.get(node)
  if(part.key.startsWith('start#'))part.reassigned=true
  let index=0
  for(const child of walk(node)){
   const id=names.get(child.newId)
   if(id!=null)(part.viewerLabels??={})[index]=id
   index++
  }
  const group=parents.get(node)
  if(group){
   const {newId:id,flags,size,pivot}=group
   const initial=group.initialPosition||tables.objects[group.record]?.[21]
   part.savedAssembly={id,flags,size,viewerSlot:slots.get(group),...pivot&&{pivot},
    ...initial&&{initialPosition:true},
    children:group.children.map((c,j)=>{
     const {key,rot}=items[i+j]
     return {partKey:key,pos:c.pos,...rot&&{turn:rot}}
    })}
  }else if(assemblyOf(part))part.savedAssembly=false
  return part
 })
 const incoming=pieces.slice().sort((a,b)=>a.viewerSlot-b.viewerSlot)
 for(const [i,b]of incoming.entries())b.cadOrder=i
 return shelfPieces(pieces,order)
}

function buildWorld(items,model,direct,detail,hits,scene,detached,springYaw){
 const {order,root,records,temporary,maps}=layoutWorld(items,model,direct,detail,hits,scene,detached)
 const blocks=new Map()
 const names=[]
 let offsetInWorld=256
 for(const [i,n] of records.entries()){
  const original=tables.objects[n.record]
  const fields=decodeRecord(original)
  const h=fields[0]??=bytes(64)
  put16(h,2,n.newId);put32(h,4,0);put32(h,8,0)
  putXYZ(h,22,n.size);putXYZ(h,34,n.pos)
  put16(h,50,n.shape==null?65535:order.get(n.shape))
  for(let i=0;i<5;i++)put16(h,54+i*2,n.flags?.[i]||0)
  if(n.colors||n.ownColors)fields[1]=Uint8Array.from(n.colors||lib.meshes[n.shape].colors)
  if(n.relight)fields[23]=Uint8Array.from(n.lightColours||lib.meshes[n.shape].colors)
  if(n.pivot||n.rot||fields[3]){
   const attr=fields[3]??=bytes(26)
   for(let i=0;i<3;i++){
    const angle=n.rot?.[i]||0
    put16(attr,i*2,angle)
    // Attribute 3 carries separate current and initial rotation words.
    // CAD 1000747c and 10005173 also turn the initial orientation.
    put16(attr,6+i*2,angle)
   }
   // The flat spring faces the main camera even in Build. Its SCL
   // updates the current Y word only. On reload the viewer restores
   // the second word set before running that script against the new eye.
   if(springYaw!=null&&n.script&&lib.meshes[n.shape]?.name==='3430-spring')put16(attr,2,springYaw)
   putXYZ(attr,14,n.pivot||n.size.map(v=>Math.trunc(v/2)))
  }
  const refs=maps.get(n)
  function relocate(b,p){
   const target=refs.get(word(b,p))
   if(target)put16(b,p,target)
  }
  if(n.lod){
   const level=fields[4]=bytes(10)
   put32(level,0,n.lod[0])
   put32(level,4,n.lod[1])
   put16(level,8,n.detailId||0)
  }else delete fields[4]
  if(fields[6])for(const p of original.references)relocate(fields[6],p)
  if(fields[6]&&n.resumed)clearResume(fields[6])
  if(fields[15])putXYZ(fields[15],0,n.size)
  if(n.volumes){
   const block=fields[20]=bytes(2+n.volumes.length*48)
   put16(block,0,n.volumes.length)
   n.volumes.forEach((v,i)=>v.forEach((n,j)=>put32(block,2+i*48+j*4,n)))
  }
  if(n.initialPosition)fields[21]??=bytes(12)
  if(fields[21])putXYZ(fields[21],0,n.pos)
  if(fields[31]&&n.props){
   updateProperties(fields[31],n.props)
   // prpchng? returns and consumes the changed word in attribute 31.
   if(n.propertiesRead)put16(fields[31],2,0)
  }
  if(fields[32]&&n.tex)updateDecals(fields[32],n.tex)
  // Header word 10 is the highest attribute number present, including
  // a rotation or a private palette added by the current editing session.
  put16(h,20,Math.max(...Object.keys(fields).map(Number)))
  const body=record(fields,n.colourTail,n.fieldOrder??original?.order??(n.initialPosition?[0,21]:undefined))
  check(body.length<65536)
  put16(body,4,body.length)
  blocks.set(n,{body,offset:offsetInWorld})
  offsetInWorld+=body.length
  // The WLD name list is sparse. Its indices are one-based record
  // ordinals, even if the corresponding handles are thousands apart.
  const name=objectLabel(n,i+1,n===root&&temporary)
  if(name)names.push(record(name))
 }
 for(const n of records){
  const block=blocks.get(n)
  if(!n.children?.length)continue
  put32(block.body,8,blocks.get(n.children[0]).offset-block.offset)
  for(let i=1;i<n.children.length;i++){
   const previous=blocks.get(n.children[i-1])
   put32(previous.body,12,blocks.get(n.children[i]).offset-previous.offset)
  }
 }
 const header=unpack(tables.world)
 put32(header,240,offsetInWorld)
 const wld=join([header,...Array.from(blocks.values(),b=>b.body),end,...names,end])
 const sections=[writeShapes(order,records),unpack(tables.palette),wld]
 if(tables.sprites&&records.some(n=>tables.objects[n.record]?.[28])){
  sections.unshift(unpack(tables.sprites.image))
 }
 return sections
}
export function writeLca(items,model=false,{direct=false,detail,hits,lastImport,scene,detached,springYaw}={}){
 check(tables,'Save templates have not loaded')
 const sections=buildWorld(items,model,direct,detail,hits,scene,detached,springYaw)
 const header=unpack(sections.length===4?tables.sprites.header:tables.header)
 // The directory is reused after LoadBrick. Byte 13 of each fixed
 // filename field survives the write of "NOTNAMED.EXT" and the NUL.
 // A world loaded from a file brings its own section directory.
 // Keep just the spare byte in each 14-byte name. A different
 // section count needs the original header for that layout.
 const imported=/^VCA-([a-f0-9]{6}|[a-f0-9]{8})$/.exec(lastImport)?.[1]
 const padding=imported?.length===sections.length*2
  ?imported.match(/../g).map(s=>parseInt(s,16)):tables.padding?.[lastImport]
 if(padding)padding.forEach((value,i)=>header[271+i*22]=value)
 let position=header.length
 for(const [i,b] of sections.entries()){
  put32(header,258+i*22+14,position)
  put32(header,258+i*22+18,b.length)
  position+=b.length
 }
 check(position<=64*1024*1024-128000,'Too many parts for a Creator save.')
 return wrap(join([header,...sections]))
}

// Identify stock objects by their geometry and properties, independently
// of the object handles allocated by the Windows editor. A customised
// assembly can retain its own poses and paint alongside its catalogue key.
// Worlds 1 and 3 contain earlier versions of identical-looking people.
// Keep the size of the script record as part of the structural match.
// Never run or copy the program bytes from an external file.
function scriptLength(n){
 if(!n.script)return 0
 if(n.sourceRecord)return n.sourceRecord[6].length
 const encoded=tables.objects[n.record]?.[6]
 if(!encoded)return -1
 return encoded.length*3/4-(encoded.endsWith('==')?2:encoded.endsWith('=')?1:0)
}
// The same physical shape can have several decal layouts. Attribute 32
// keeps the initial texture alongside the current directional sprite.
// Numeric keys in n.tex are enumerated in ascending face order. Two
// otherwise identical templates can store the same faces in a different
// sequence. Read that sequence before choosing a trusted output record.
const decalLayouts=new WeakMap()
function decalLayout(n){
 if(!n.tex)return ''
 const record=n.sourceRecord??tables.objects[n.record]
 if(!record?.[32])return ''
 let key=decalLayouts.get(record)
 if(key===undefined){
  const d=n.sourceRecord?record[32]:unpack(record[32])
  const faces=[]
  for(let i=0,p=4;i<word(d,0);i++){
   const count=word(d,p+2)
   faces.push([word(d,p),word(d,p+6),count].join(','))
   p+=20+8*count
  }
  key=faces.join(';')
  decalLayouts.set(record,key)
 }
 return key
}
function propertyFlags(n){
 if(!n.props)return -1
 if(n.propertiesRead)return 0
 const header=n.sourceRecord?.[31]||unpack(tables.objects[n.record][31].slice(0,8))
 return word(header,2)
}
// One WLD can bring in models from several sets. The viewer may
// have replaced a child's original shape with an equivalent one.
// Match the script and its handles on the complete family, leaving
// the chosen display shape on the node for drawing and saving.
const family=n=>[(lib.viewer&&lib.shapeGroups?lib.shapeGroups[n.shape]:null)??n.shape??-1,n.kind||'',n.children?.length||0,scriptLength(n),decalLayout(n),!!n.volumes,propertyFlags(n)].join(':')
let known
const scriptBytes=new WeakMap()
// VRT import 0045E980 translates object handles, including literals inside
// the control programs. Compare the saved image against each local version
// with the handles it would receive in this particular instance. The saved
// bytes are only used to choose a local template.
function samePrograms(node,template){
 const actual=Array.from(walk(node))
 const original=Array.from(walk(template))
 if(actual.length!==original.length)return false
 const map=new Map(original.map((n,i)=>[n.id,actual[i].id]))
 for(const [i,n]of original.entries()){
  const incoming=actual[i].sourceRecord?.[6]
  if(!n.script&&!incoming)continue
  if(!incoming||!n.script)return false
  const record=tables.objects[n.record]
  if(!record?.[6])return false
  let data=scriptBytes.get(record)
  if(!data)scriptBytes.set(record,data=unpack(record[6]))
  if(incoming.length!==data.length)return false
  // WAITF can change the continuation word without changing the
  // program. Accept the cleared sentinel only at the template's
  // own RESUME slot, keeping every instruction comparison intact.
  if(clearedResume(incoming)&&!clearedResume(data)){
   data=data.slice()
   clearResume(data)
  }
  let j=0
  for(const p of record.references){
   for(;j<p;j++)if(data[j]!==incoming[j])return false
   const src=word(data,p)
   if((map.get(src)??src)!==word(incoming,p))return false
   j=p+2
  }
  for(;j<data.length;j++)if(data[j]!==incoming[j])return false
 }
 return true
}
function describe(n,root=true){
 return [n.shape,n.size,root?null:n.pos,n.rot?.some(Boolean)?n.rot:null,n.pivot,scriptLength(n),
  n.flags?.[0]&(root?~2:-1),n.flags?.[1]||0,n.flags?.[2]||0,n.flags?.[3]||0,n.flags?.[4]||0,
  n.colors,n.colourTail,!!n.ownColors,n.tex,decalLayout(n),n.kind,n.props,propertyFlags(n),n.volumes,n.relight,n.lightColours,n.children?.map(c=>describe(c,false))]
}
function catalogueIndex(){
 if(known)return known
 const roots=new Map(),parts=new Map(),assemblies=new Map()
 const collect=n=>{
  const k=family(n)
  if(!parts.has(k))parts.set(k,[])
  parts.get(k).push(n)
 }
 for(const [key,n]of lib.roots){
  if(key.startsWith('import/'))continue
  if(!key.includes('#'))for(const child of walk(n))collect(child)
  if(lib.catalog[key]&&n.children?.length>40&&!key.includes('#'))continue
  const k=JSON.stringify(describe(n))
  if(!roots.has(k))roots.set(k,[])
  roots.get(k).push(key)
  const signature=structure(n)
  if(!assemblies.has(signature))assemblies.set(signature,[])
  assemblies.get(signature).push(n)
 }
 for(const n of walk(lib.apparatus))collect(n)
 return known={roots,parts,assemblies}
}
// A rotated or painted object may have different extents and face tables.
// Match the complete hierarchy first so its scripts still refer to the
// right children (e.g. a cabinet and a jack both have three child groups).
function structure(root){
 return Array.from(walk(root),family).join('/')
}
function identify(n,template){
 if(!template||family(template)!==family(n)){
  const index=catalogueIndex()
  const options=index.parts.get(family(n))
  const candidates=index.assemblies.get(structure(n))
  template=candidates?.find(o=>samePrograms(n,o))||
   (n.script&&options?.find(o=>samePrograms(n,o)))||candidates?.[0]||
   options?.find(o=>o.size.every((v,i)=>v===n.size[i])&&o.flags?.[0]===n.flags?.[0])||options?.[0]
 }
 if(template){
  n.record=template.record
  n.templateId=template.id
 }
 delete n.sourceRecord
 n.children?.forEach((child,i)=>identify(child,template?.children?.[i]))
 // Only now is the model's local program identified.
 if(lib.viewer&&n.script){
  if(n.kind?.startsWith('minifig'))initializeRider(n)
  initializePalm(n)
 }
}
function instantiate(node,pos){
 // A shape match can refer to another variant with identical geometry
 // and a different attribute order. Keep only the differing tag lists.
 // The bytes still come from trusted templates and the current edits.
 const fields=Array.from(walk(node),n=>n.sourceRecord)
 const item=matchPart(node,pos)
 const parts=Array.from(walk(partRoot(item.key)))
 for(const [i,d]of fields.entries()){
  if(!d)continue
  const part=parts[i]
  if(d[6]&&part?.script&&clearedResume(d[6])){
   const program=tables.objects[part.record]?.[6]
   if(program&&!clearedResume(unpack(program)))item.resumed=part.id
  }
  const expected=orderedFields(d,part?.fieldOrder??tables.objects[part?.record]?.order)
  const actual=Object.keys(d).sort((a,b)=>d[a].byteOffset-d[b].byteOffset)
  if(actual.some((key,j)=>expected[j]!==key)){
   item.attributeOrder??={}
   item.attributeOrder[i]=actual.map(Number)
  }
 }
 return item
}
function matchPart(node,pos){
 const keys=catalogueIndex().roots.get(JSON.stringify(describe(node)))
 // An unmodified Windows save can retain its original object handles.
 // Two identical 1x4s in a vehicle can be different siblings in the
 // display tree. Prefer the matching sibling after checking its entire
 // shape, properties and script references. Handles alone are not unique.
 const matches=k=>samePrograms(node,lib.roots.get(k))
 const key=keys?.find(k=>lib.roots.get(k).id===node.id&&matches(k))||keys?.find(matches)
 if(key){
  const item=make(key,pos)
  // A catalogue brick can also occur in the opening scene. Matching
  // its geometry does not grant a newly imported copy its old IDs.
  if(key.startsWith('start#')&&!matchesStart(node,lib.roots.get(key)))item.reassigned=true
  return item
 }
 identify(node)
 const id='import/'+crypto.randomUUID()
 register(id,node)
 return {...make(id,pos),definition:node}
}
export function sceneFromLca(file,{direct=false}={}){
 const formats=new Map()
 const {root,wld,raw}=parseFile(file,lib.viewer&&!direct?formats:null)
 resolveShapes(root)
 const world=root.size.every(v=>v===10000)&&root.pos.every(v=>v===0)
 const slots=world&&!direct&&lib.viewer&&tables.vacancies&&importSlots(root,wld)
 const model=[]
 const place=(node,pos)=>{
  if((node.flags?.[0]&6)===4&&node.children){
   const start=model.length
   for(const c of node.children)place(c,sum(pos,c.pos))
   if(node.children.length&&model.length-start===node.children.length&&
      node.shape==null&&!node.rot&&!node.script&&!node.children.some(c=>(c.flags?.[0]&6)===4)){
    model[start].savedAssembly={
     id:node.id,flags:node.flags,size:node.size,...node.pivot&&{pivot:node.pivot},
     ...node.sourceRecord?.[21]&&{initialPosition:true},
     ...slots&&{viewerSlot:slots(node).slot},
     children:node.children.map((c,j)=>({partKey:model[start+j].key,pos:c.pos}))
    }
   }
  }else{
   const item=instantiate(node,pos.map(v=>v/unit))
   if(formats.size)for(const part of walk(node))if(formats.has(part.shape)){
    item.shapeFormats??={}
    item.shapeFormats[part.shape]=formats.get(part.shape)
   }
   if(slots){
    const {slot,labels}=slots(node)
    item.viewerSlot=slot
    if(labels)item.viewerLabels=labels
   }
   model.push(item)
  }
 }
 if(world){
  // LoadWorld (03949) likewise prepends each saved child to the scene.
  // The CAD pass has already visited the file in its original order.
  // Keep this order for contacts and LegoMode's new vehicle parents.
  // Reversing the flattened model would also split intact assemblies.
  const children=root.children||[]
  if(!direct)children.reverse()
  for(const child of children){
   const p=sub(child.pos,origin)
   const start=model.length
   place(child,p)
   // An ungrouped file root can resolve to the same catalogue brick as
   // the first child of a different assembly. Preserve the file boundary.
   if(model.length===start+1&&!model[start].savedAssembly&&assemblyOf(model[start])){
    model[start].savedAssembly=false
   }
  }
  if(slots){
   const incoming=model.slice().sort((a,b)=>a.viewerSlot-b.viewerSlot)
   for(const [i,b]of incoming.entries())b.cadOrder=i
  }
 }else place(root,[0,0,0])
 // The importer's editor pass (0045D018) only rewrites matching
 // old handles. An unmatched index can therefore name the new model
 // parent. Retain numeric Object[n] names without storing user code.
 if(!world&&lib.viewer&&model[0]?.savedAssembly){
  const end=dword(wld,240)
  if(end>=256&&end+2<=wld.length&&word(wld,end)===65535){
   for(const {record:d}of records(wld,end+2)){
    if(d[0]?.length!==34)continue
    const match=/^Object\[(\d{1,5})\]$/.exec(text(d[0],2,32))
    if(!match||+match[1]>=32768)continue
    const labels=model[0].savedAssembly.objectLabels??={}
    labels[word(d[0],0)]=Number(match[1])
   }
  }
 }
 // parseFile has already applied the WLD object limit, including
 // parents and scenery. Every placed part comes from one of those nodes.
 check(model.length>0)
 const count=word(raw,256)
 if(world&&(count===3||count===4)){
  const tail=Array.from({length:count},(_,i)=>raw[271+22*i].toString(16).padStart(2,'0')).join('')
  return {world,model,lastImport:'VCA-'+tail}
 }
 return {world,model}
}
