// Compare Mouse3D's nearest body, local face and integer contact point.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,world,origin,unit,spec} from '../src/data.js'
import {screenRay,screenScale} from '../src/projection.js'
import {pick} from '../src/picking.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const partial=process.env.PARTIAL
const file=partial?gunzipSync(readFileSync('analysis/cad/cursor.json.tmp'),{finishFlush:2}):
 Buffer.concat(['cursor','cursor-edges'].map(name=>gunzipSync(readFileSync('analysis/cad/'+name+'.json.gz'))))
const screen=screenScale(244,182)
const seen={},errors={},details={}
let n=0,cameras=0,hits=0
const limit=Number(process.env.LIMIT??3)
for(const line of file.toString().trim().split('\n')){
 if(!line)continue
 const [key,eye,angles,shots]=JSON.parse(line)
 if(process.argv.length>2&&!process.argv.slice(2).some(k=>key.includes(k)))continue
 const parts=world(key)
 cameras++
 for(const [x,y,face,id,point]of shots){
  const ray=screenRay(screen,[x,y],angles)
  const hit=pick({eye,ray},parts)
  const actual=hit.point?.map((v,i)=>origin[i]+Math.round(v*unit))
  const body=hit.info?.node?.id??(hit.brick&&spec(hit.brick.key).root.id)
  n++
  if(id)hits++
  const field=(body||0)!==id?'body':hit.face!==face?'face':String(actual)!==String(point)?'point':null
  if(field){
   errors[field]=(errors[field]||0)+1
   const k=key+'#'+(id||body)
   details[k]=(details[k]||0)+1
   seen[field]??=0
   if(seen[field]++<limit)console.log(field,cameras,key,x,y,hit.brick?.key,body||0,id,hit.face,face,String(actual),String(point))
  }
 }
}
console.log('Cursor',cameras,'cameras,',n,'samples,',hits,'bodies, differences',errors)
if(!partial&&process.argv.length===2)assert.deepEqual([cameras,n,hits],[127,5172,3357])
if(Object.keys(errors).length)console.log(Object.entries(details).sort((a,b)=>b[1]-a[1]).slice(0,6))
assert.deepEqual(errors,{})
