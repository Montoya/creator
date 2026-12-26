// Shared by the Windows desktop replay and the file transfer checks.
import assert from 'node:assert/strict'
import {walk} from '../src/data.js'
import {readLca,unwrap} from '../src/lca.js'

export function records(bytes){
 const nodes=[...walk(readLca(bytes))]
 const positions=new Map(nodes.map((n,i)=>[n.id,i+1]))
 assert.equal(positions.size,nodes.length)
 return nodes.map(({id,children,lod,...other})=>{
  const item={...other,children:children?.length||0}
  if(lod){
   item.lod=lod.slice()
   if(lod[2]){
    assert(positions.has(lod[2]),'Unresolved detail reference at '+id)
    item.lod[2]=positions.get(lod[2])
   }
  }
  return item
 })
}
// The same world carries a different temporary VCA filename in
// each Windows session. The two structure pointers in each object
// and the bytes following generated parent names are unused.
// Compare every other byte, including script images and attribute order.
export function comparableImage(file){
 const b=Buffer.from(unwrap(file))
 const u16=p=>b.readUInt16LE(p),u32=p=>b.readUInt32LE(p)
 const n=u16(256)
 assert(n===3||n===4)
 if(n===4)assert.equal(b.toString('latin1',258,270),'NOTNAMED.SPR')
 const sections=[0,...Array.from({length:n},(_,i)=>u32(272+22*i))]
 let temporary
 for(const start of sections){
  const header=b.toString('latin1',start,start+240)
  const name=/TMP[0-9A-F]{5}\.VCA/i.exec(header)
  assert(name,header)
  if(temporary)assert.equal(name[0],temporary)
  temporary=name[0]
  b.fill(0,start+name.index+3,start+name.index+8)
 }
 const world=sections.at(-1)
 const end=world+u32(world+240)
 const parents=new Map()
 let count=0,p=world+256
 while(p<end){
  assert.equal(u16(p),0)
  assert.equal(u16(p+2),68)
  const length=u16(p+4)
  assert(length>=70&&p+length<=end)
  // Build creates plain parents (4000h), Play also uses 4080h.
  // Only padding after the NUL in an exact Object[n] is undefined.
  if(!count||u16(p+58)===4&&[0x4000,0x4080].includes(u16(p+60)))parents.set(count+1,u16(p+6))
  b.fill(0,p+16,p+24)
  p+=length
  count++
 }
 assert.equal(p,end)
 assert.equal(u16(p),65535)
 // A single named model can end immediately with an empty name list.
 // Keep the two terminators and compare the complete bytes in both files.
 if(u16(p+2)===65535){
  assert.equal(p+4,b.length)
  return {b,count}
 }
 assert.equal(u16(p+2),0)
 assert.equal(u16(p+4),38)
 // SaveStruct can reuse a named assembly such as the helicopter.
 // Its first object-name attribute belongs to a child of the root.
 assert(u16(p+6)>0&&u16(p+6)<=count)
 for(p+=2;u16(p)!==65535;p+=2){
  while(u16(p)!==65535){
   const size=u16(p+2)
   assert(size>=4&&p+size<=b.length)
   const id=u16(p)===0&&size===38?parents.get(u16(p+4)):null
   if(id!=null){
    const nul=b.indexOf(0,p+6)
    assert(nul>=p+6&&nul<p+38)
    if(b.toString('latin1',p+6,nul)==='Object['+id+']')b.fill(0,nul+1,p+38)
   }
   p+=size
  }
 }
 return {b,count}
}
export function compareImage(original,exported,expected=1194){
 const left=comparableImage(original),right=comparableImage(exported)
 assert.equal(left.count,expected)
 assert.equal(right.count,left.count)
 assert.equal(right.b.length,left.b.length)
 const first=left.b.findIndex((v,i)=>v!==right.b[i])
 assert.equal(first,-1,'Windows VRT differs at offset '+first)
 console.log('Matched the',left.b.length,'byte VRT after normalising session data')
}
