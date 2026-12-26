import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,lib,make,origin,spec,walk,unit,world} from '../src/data.js'
import {changeProperties,outfitChange,properties} from '../src/figures.js'
import {figureCollision} from '../src/connections.js'
import {arrangement} from './designer-cases.mjs'
import {restorePieces} from '../src/backup.js'
import {readLca,writeLca,installTemplates} from '../src/lca.js'
import {preparePart} from '../src/parts.js'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))

// The same mesh may have different editor labels on separate saves.
const shared=new Map()
const templates=JSON.parse(gunzipSync(readFileSync('public/art/native.bin')))
installTemplates(templates)
const shapes=templates.models.map((d,index)=>{
 const key=[0,1,2,3,5,8].map(k=>d[k]??'').join('.')
 if(!shared.has(key))shared.set(key,index)
 return shared.get(key)
})
const counts={},fail={},examples={},kinds={}
const limit=Number(process.env.LIMIT??3)
function match(field,a,b,label){
 counts[field]=(counts[field]||0)+1
 if(a==null&&b==null||String(a)===String(b))return
 fail[field]=(fail[field]||0)+1
 const errors=examples[field]??=[]
 const id=label.split('#').at(-1)
 const ids=kinds[field]??={}
 ids[id]=(ids[id]??0)+1
 if(errors.length<limit)errors.push([label,String(a).slice(0,87),String(b).slice(0,87)])
}
function coords(encoded){
 const data=Buffer.from(encoded,'hex')
 const out={}
 for(let i=0,p=4;i<data.readUInt16LE(0);i++){
  const face=data.readUInt16LE(p),n=data.readUInt16LE(p+2)
  const row=[data.readUInt16LE(p+4),data.readUInt16LE(p+6)]
  for(let k=0;k<2*n;k++)row.push(data.readFloatLE(p+20+4*k))
  out[face]=row;p+=20+8*n
 }
 return out
}
const vector=(d,i,n,f,k)=>Array.from({length:n},(_,j)=>d[f](i+k*j))
const outfits=JSON.parse(readFileSync('analysis/cad/outfits.json'))
for(const [key,rows] of Object.entries(outfits)){
 for(const [i,edit]of rows.entries())assert.deepEqual(outfitChange(key,i),edit,key+' '+i)
}
for(const name of process.env.GROUP?[process.env.GROUP]:process.env.QUICK?['sample']:['opening','sample','all','riders','barriers','wardrobe','edge']){
 const entries=gunzipSync(readFileSync('analysis/cad/figure-'+name+'.json.gz')).toString().trim().split('\n')
 for(const line of entries){
  const opening=name==='opening'
  const [id,data]=JSON.parse(line)
  const start=opening&&world('start')
  const driver=opening&&start.find(b=>spec(b.key).root.id===id)
  const [key,turn,frames,offset]=opening?[driver.key,0,data]:JSON.parse(line)
  if(process.argv.length>2&&!process.argv.slice(2).some(k=>(key+'/'+turn).includes(k)))continue
  const base=frames[0][2][0][2].map((v,i)=>(v-origin[i])/unit)
  let b=driver||make(key,base,-turn&3)
  const rest=opening?start.filter(z=>z!==b):arrangement(key,b.rot,offset).slice(1)
  for(const [j,[edit,props,rows,expected]]of frames.entries()){
   if(name==='wardrobe'||name==='edge'){
    const property=Object.keys(edit)[0]
    assert.deepEqual(outfitChange(property,properties(b)[property]),edit,key+' '+j)
   }
   const check=figureCollision(b,rest)
   const hits=[]
   b=changeProperties(b,edit,(n,p)=>{
    const result=check(n,p)
    hits.push(+result)
    return result
   })
   if(name==='wardrobe'&&'BODY TEXTURE'in edit){
    assert.equal(b.changes['BODY COLOUR'],props['BODY COLOUR'],key+' '+j+' jacket colour')
   }
   // JSON round-trip discards every transient WeakMap entry. Also
   // compare actual WLD bytes after cycling equipment or changing pose.
   const [saved]=restorePieces(JSON.parse(JSON.stringify([b])))
   const root=preparePart(saved,origin)
   if(j%14===0||j>=136){
    const file=writeLca([b])
    assert.deepEqual(writeLca([saved]),file)
    const decoded=readLca(file).children[0]
    const parts=[...walk(decoded)]
    const before=[...walk(root)]
    for(let i=0;i<parts.length;i++){
     for(const field of ['pos','size','volumes','tex']){
      const a=parts[i][field],z=before[i][field]
      if(a||z)match('saved '+field,JSON.stringify(a),JSON.stringify(z),key+' '+j+' #'+i)
     }
    }
   }
   if(process.env.FROM&&j<+process.env.FROM)continue
   if(process.env.TO&&j>+process.env.TO)continue
   const nodes=new Map([...walk(root)].map(n=>[n.id,n]))
   const part=key+' turn '+turn+(offset?' wall '+offset:name==='edge'?' at '+base:'')+' edit '+j
   if(expected)match('intersections',hits,expected.map(n=>+!!n),part)
   for(const [k,value]of Object.entries(props))match('props',+root.props[k],value,part+' '+k)
   for(const [id,size,pos,type,lock,hidden,shape,colors,rotation,box,texture]of rows){
    const n=nodes.get(id),label=part+' #'+id
    match('size',n.size,size,label)
    match('position',n.pos,pos,label)
    match('flags',n.flags?.[0]&0x1026,type,label)
    match('lock',n.flags?.[1]&1,lock,label)
    match('hidden',n.flags?.[3]&32768,hidden,label)
    match('shape',shapes[n.shape]??-1,shape,label)
    const table=n.colors??(n.ownColors?lib.meshes[n.shape]?.colors:null)
    match('palette',table?Buffer.from(table).toString('hex'):null,colors,label)
    if(rotation){
     const data=Buffer.from(rotation,'hex')
     match('rotation',n.rot??[0,0,0],vector(data,0,3,'readInt16LE',2),label)
     match('pivot',n.pivot,vector(data,14,3,'readInt32LE',4),label)
    }
    if(box){
     const data=Buffer.from(box,'hex')
     for(let i=0;i<data.readUInt16LE(0);i++){
      match('volumes',n.volumes?.[i]?.slice(0,6),vector(data,2+i*48,6,'readInt32LE',4),label)
      match('rest',n.volumes?.[i]?.slice(6),vector(data,26+i*48,6,'readInt32LE',4),label)
     }
    }
    if(texture){
     for(const [face,uv]of Object.entries(coords(texture)))match('decal',n.tex?.[face]?.map(Math.fround),uv,label)
    }
   }
  }
 }
}
console.log('Designer',JSON.stringify(counts),'differences',JSON.stringify(fail))
for(const [field,rows]of Object.entries(examples)){
 console.log(field,JSON.stringify(kinds[field]).slice(0,180))
 for(const row of rows)console.log(...row)
}
assert.deepEqual(fail,{})
