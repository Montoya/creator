// Native display entries carry projected faces. Each vertex contains
// two screen words, depth, two texture coordinates and a light value.
// Texture descriptions are separate records preceding the face.
import assert from 'node:assert/strict'
import {inflateSync} from 'node:zlib'
import {lib} from '../src/data.js'
import {textureLight} from '../src/texture-mapper.js'

function faces(packed,count){
 const data=inflateSync(Buffer.from(packed,'base64')),result=[]
 let texture
 for(let i=0,k=6;i<count;i++){
  const id=data.readUInt16LE(k),code=data[k+2],shade=data[k+3]
  const length=data.readUInt16LE(k+4)&32767
  k+=6
  const ring=[],lit=[]
  for(let pt=0;pt<length;pt++,k+=20){
   const vertex=[data.readInt16LE(k),data.readInt16LE(k+2),data.readFloatLE(k+4)]
   if(code&128)vertex.push(data.readFloatLE(k+8),data.readFloatLE(k+12))
   ring.push(vertex)
   lit.push(data.readUInt32LE(k+16)&0xffffff)
  }
  if(code&16){
   texture=[...ring[0].slice(2),null,!!ring[0][1]]
   continue
  }
  if(texture)texture[3]=Math.max(0,((lit[0]&255)-128)>>4)
  result.push({id,shade,flags:code&32,ring,lit,texture})
  texture=undefined
 }
 return result
}

export function compareDisplay(projector,list,handle,label){
 let objects=0,polygons=0,vertices=0
 function check(rows,reference){
  assert.equal(rows.length,reference.length,label+' siblings')
  for(const [j,row]of rows.entries()){
   const [id,flags,count,children,packed]=reference[j]
   const name=label+' #'+id
   assert.equal(handle(row),id,name+' drawing order')
   assert.equal(row.flags,flags,name+' flags')
   objects++
   check(row.children,children)
   if(!packed)continue
   const native=faces(packed,count)
   assert.equal(row.mask?row.to-row.from:0,native.length,name+' polygon count')
   for(const [index,v]of native.entries()){
    const cmd=projector.surface.commands[row.from+index]
    const {face,shade,ring,count,normal,light}=cmd
    const colour=face.tile&&row.record.node.texLight?textureLight(lib.lightLevels,shade).start:shade
    assert.equal(face.id,v.id,name+' face')
    assert.equal(colour,v.shade,name+' shade')
    assert.equal(face.flags&32,v.flags,name+' pass')
    assert.equal(count,v.ring.length,name+' vertices')
    if(face.tile||v.texture)assert.equal(String(face.tile?[...normal,light,face.wrap]:undefined),String(v.texture),name+' texture')
    for(let k=0;k<count;k++){
     const pt=v.ring[k]
     assert.equal(pt.length,face.tile?5:3,name+' coordinates')
     for(let q=0;q<pt.length;q++)if(ring[k][q]!==pt[q])assert.equal(ring[k][q],pt[q],name+' coordinate '+q)
     if(face.normals)assert.equal(ring[k][5],v.lit[k],name+' lighting')
    }
    polygons++
    vertices+=count
   }
  }
 }
 check(projector.list,list)
 return {objects,polygons,vertices}
}
