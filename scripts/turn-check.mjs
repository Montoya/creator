// Compare the live WLD hierarchy after the original DLL's RotBrick.
import {readFileSync,existsSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,lib,make,walk,origin,spec,expand,bounds,dims,unit} from '../src/data.js'
import {rotate,move,linkTest,intersects} from '../src/connections.js'
import {coverage,paintCoverage} from '../src/coverage.js'
import {paintBrick,bodyColour} from '../src/colours.js'
import {preparePart} from '../src/parts.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const files=process.env.QUICK?['sample']:['sample','reference']
const n={},fail={},examples={}
const max=Number(process.env.LIMIT??4)
function check(name,label,a,b){
 n[name]=(n[name]||0)+1
 if(a==null&&b==null||String(a)===String(b))return
 fail[name]=(fail[name]||0)+1
 const data=examples[name]??=[]
 if(data.length<max)data.push([label,String(a).slice(0,82),String(b).slice(0,82)])
}
for(const file of files){
 const path='analysis/cad/turn-'+file+'.json.gz'
 const raw=gunzipSync(readFileSync(path),process.env.PARTIAL?{finishFlush:2}:undefined).toString().split('\n')
 raw.pop()
 for(const line of raw){
  const [key,turns,controls,paints,contacts,motion,blocked,selected]=JSON.parse(line)
  if(process.argv.length>2&&!process.argv.slice(2).some(k=>key.includes(k)))continue
  let b=make(key,[80,0,140])
  let kit=expand(b)
  const original=new Map([...walk(spec(key).root)].map(n=>[n.id,n]))
  if(selected)check('selected',key,[...original.values()].filter(n=>(n.flags?.[0]&7)===2||n===spec(key).root&&!(n.flags?.[0]&6)).map(n=>n.id),selected)
  for(const [id,c,base,mask,q]of controls||[]){
   const node=original.get(id)
   if((node.flags?.[0]&7)!==2)continue
   const part=bodyColour(node),label=key+' #'+id
   check('template',label,part?.base??-1,(base>>3)-2)
   check('current',label,part?.current??-1,(c>>3)-2)
   check('mask',label,part?[...part.choices].reduce((bits,c)=>bits|1<<c,0):0,mask)
   check('orientation',label,part?.orientation??0,q)
  }
  // Isolated RotBrick doesn't rebuild Link's contact rectangles.
  const seen=new Map(contacts?.map(([id,h,rows])=>[id,[h,rows]]))
  const covered=coverage([b],(_,body,hidden,rects)=>{
   const id=body.node.id
   if(!seen.has(id))return
   const [flag,rows]=seen.get(id)
   check('visibility',key+' #'+id,+hidden,flag)
   check('contacts',key+' #'+id,rects.map(p=>[p.id,p.x,p.z,p.right-p.x,p.back-p.z]),rows.map(([i,,, ...r])=>[i,...r]))
  }).get(b)??new Set()
  for(const [i,records]of turns.entries()){
   if(i)[b]=rotate([b],new Map([[b,covered]]))
   const root=preparePart(b,origin,covered)
   if(kit.length>1){
    if(i)kit=rotate(kit)
    const expected=new Map(records.map(row=>[row[0],row]))
    for(const part of kit){
     const id=spec(part.key).root.id
     const label=key+' #'+id+' @'+i
     const [,size,pos]=expected.get(id)
     check('kitSize',label,dims(part).map(v=>Math.round(v*unit)),size)
     check('kitPosition',label,part.pos.map((v,j)=>origin[j]+Math.round(v*unit)-records[0][2][j]),pos)
    }
   }
   const actual=new Map([...walk(root)].map(n=>[n.id,n]))
   for(const [id,size,pos,rot,pivot,colours,textures,volumes]of records){
    const node=actual.get(id)
    const label=key+' #'+id+' @'+i
    if(!node){check('absent',label,undefined,id);continue}
    check('size',label,node.size,size)
    check(node===root?'origin':'pos',label,node.pos,pos)
    check('rotation',label,node.rot||(node.pivot?[0,0,0]:null),rot)
    check('pivot',label,node.pivot,pivot)
    if(volumes!==undefined)check('volumes',label,node.volumes,volumes)
    const shape=lib.meshes[node.shape]
    const table=node.colors??(node.ownColors?shape?.colors:null)
    check(!colours?'noTable':i===0?'initial':i===4?'cycled':node.relight?'relight':'colours',label,table?Buffer.from(table).toString('hex'):null,colours)
    check('textures',label,node.tex&&Object.values(node.tex).map(t=>t[0]),textures)
   }
  }
  for(const [col,res,records]of paints||[]){
    const painted=paintBrick(b,col,paintCoverage([b],[b],col).get(b))
    if(painted)b=painted
    const actual=new Map([...walk(preparePart(b,origin,coverage([b]).get(b)??new Set()))].map(n=>[n.id,n]))
    for(const [id,colours,textures]of records){
      const node=actual.get(id)
      const label=key+' #'+id+' col'+col+'/'+res
      const table=node.colors??(node.ownColors?lib.meshes[node.shape]?.colors:null)
      check('paint',label,table?Buffer.from(table).toString('hex'):null,colours)
      check('paintTextures',label,node.tex&&Object.values(node.tex).map(t=>t[0]),textures)
    }
  }
  for(const [i,[pos,hit,link]]of (motion||[]).entries()){
    ;[b]=move(rotate([b]),[],[0,0,0])
    const label=key+' cmd'+i
    check('moved',label,b.pos.map((v,j)=>origin[j]+Math.round(v*80)),pos)
    check('hit',label,+intersects([b],[]),+!!hit)
    check('link',label,linkTest([b],[]),link)
    if(kit.length>1){
     kit=move(rotate(kit),[],[0,0,0])
     check('kitCommand',label,bounds(kit).min.map((v,j)=>origin[j]+Math.round(v*unit)),pos)
     check('kitHit',label,+intersects(kit,[]),+!!hit)
     check('kitLink',label,linkTest(kit,[]),link)
    }
  }
 }
}
console.log('Checked',JSON.stringify(n),'mismatches',JSON.stringify(fail))
for(const [name,list]of Object.entries(examples))for(const data of list)console.log(name,...data)
assert.deepEqual(fail,{})
