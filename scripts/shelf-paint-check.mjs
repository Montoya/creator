// Paint a model, load both versions, then turn and repaint it. The
// second save tests which details survive leaving the editor twice.
import assert from 'node:assert/strict'
import {mkdirSync,readFileSync,writeFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,make,expand,world,walk,bounds,sub,spec,isWorld,startViewer} from '../src/data.js'
import {writeLca,installTemplates,sceneFromLca,readLca} from '../src/lca.js'
import {shelfPieces} from '../src/shelf.js'
import {restorePieces} from '../src/backup.js'
import {coverage} from '../src/coverage.js'
import {preparePart} from '../src/parts.js'
import {rotate} from '../src/connections.js'
import {allocateParts} from '../src/handles.js'
import {recolour,paintOptions} from '../src/commands.js'
import {bodyColour,paintOf} from '../src/colours.js'
import {effectRate} from '../src/mixer.js'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
startViewer()
const base=world('world/world_000')
const folder='analysis/cad/painted-saves',cases=[]
const exporting=process.argv.includes('--export')
if(exporting)mkdirSync(folder,{recursive:true})
const rows=process.argv.includes('--original')?
 gunzipSync(readFileSync('analysis/cad/painted-reload.json.gz')).toString().trim().split('\n'):null
let steps=0,parts=0,contents=0,commands=0,clears=0,unchanged=0

function local(input){
 const offset=bounds(input).min
 const saved=JSON.parse(JSON.stringify(shelfPieces(input)))
 return restorePieces(saved).map(b=>({...b,pos:sub(b.pos,offset)}))
}
function records(items){
 const masks=coverage(items)
 return items.map(b=>[...walk(preparePart(b,[0,0,0],masks.get(b)??new Set()))])
}
function fields(n){
 const colours=n.colors??(n.ownColors?lib.meshes[n.shape].colors:null)
 return [colours?Buffer.from(colours).toString('hex'):null,n.tex?Object.values(n.tex).map(v=>v[0]):null]
}
function checkCard(label,a,b){
 const left=records(a),right=records(b)
 assert.equal(left.length,right.length,label)
 steps++
 for(const [i,group]of left.entries()){
  assert.equal(group.length,right[i].length,label)
  for(const [j,n]of group.entries()){
   const m=right[i][j]
   const values=o=>[o.pos,o.size,o.rot?.some(Boolean)?o.rot:null,o.pivot,o.volumes,fields(o),o.tex,o.kind,o.props]
   const x=values(n),y=values(m)
   if(JSON.stringify(x)!==JSON.stringify(y))assert.deepEqual(x,y,label+' part '+i+' node '+j)
   parts++
  }
 }
}
function saved(pair,key,turn,paint,pass){
 const [card,items]=pair
 allocateParts(base,items)
 const file=writeLca(items,true,{lastImport:key})
 const index=cases.length
 const entry=[key,turn,paint,pass]
 cases.push(entry)
 if(exporting)writeFileSync(folder+'/'+index+'.lca',file)
 const next=[local(card),sceneFromLca(file).model]
 if(rows)checkWindows(entry,items,file,next,JSON.parse(rows[index]))
 return next
}
function cycle(a){return recolour(a)??a}
function checkWindows(entry,before,file,pair,reference){
 const [which,count,original,updates,ids,events]=reference
 assert.deepEqual(which,entry)
 const label=entry.join(' ')
 const root=readLca(file)
 assert.equal([...walk(root)].length,count,label)
 const saved=before.length===1?[root]:root.children
 const lookup=new Map()
 saved.forEach((b,i)=>[...walk(b)].forEach(({id},j)=>lookup.set(id,[i,j])))
 const compare=(items,loaded)=>{
  const nodes=records(items)
  for(const [id,initial] of Object.entries(original)){
   const [i,j]=lookup.get(Number(id)),n=nodes[i][j]
   const target=loaded&&updates[id]||initial
   assert.deepEqual(fields(n),target,label+' node '+id+(loaded?' after import':' before import'))
  }
 }
 compare(before,false)
 contents+=Object.keys(original).length
 for(const loaded of pair){
  compare(loaded,true)
  let selection=loaded
  const bodies=ids.map(id=>{
   const [i,j]=lookup.get(id)
   const n=spec(selection[i].key).parts[j]
   return [i,n.flags?.[0]&4?null:bodyColour(n)]
  })
  for(const [index,[value,mask,first,colours,audio]] of events.entries()){
   const tag=label+' event '+index
   const options=paintOptions(selection)
   assert.equal(options.current,first,tag+' initial colour')
   assert.equal(options.mask,mask,tag+' colour choices')
   const heard=[]
   const edited=recolour(selection,value===-1?null:value,value===-1?-1:1,(code,q)=>heard.push([code,q.rate]))
   if(edited)selection=edited
   const after=bodies.map(([i,part])=>part?(paintOf(selection[i],part)??part.current):-1)
   assert.deepEqual(after,colours,tag+' colours')
   assert.deepEqual(heard,audio.map(([id,p])=>[lib.effects[id-1],effectRate(p)]),tag+' sound')
  }
 }
 commands+=events.length
}

for(const key of Object.keys(lib.catalog)){
 if(isWorld(key))continue
 for(let turn=0;turn<4;turn++){
  const model=expand(make(key,[70,0,140],turn))
  allocateParts(base,model)
  const {accepted,current}=paintOptions(model)
  const colours=[...accepted].filter(c=>c!==current)
  if(!colours.length)continue
  const paint=colours.at(turn&1?-1:0)
  // A group can advertise a colour that none of its members will
  // change to. Keep those cases to test the original brush refusal.
  const input=recolour(model,paint)??model
  if(input===model)unchanged++
  else if(paint>=15)clears++
  let pair=saved([input,input],key,turn,paint,1)
  const label=key+' turn '+turn+' paint '+paint
  checkCard(label,...pair)
  for(let n=1;n<=3;n++){
   pair=pair.map(a=>rotate(a))
   checkCard(label+' rotate '+n,...pair)
   pair=pair.map(cycle)
   checkCard(label+' F7 '+n,...pair)
   if(n===2){
    pair=saved(pair,key,turn,paint,2)
    checkCard(label+' repeat',...pair)
   }
  }
 }
}
assert.equal(cases.length,2744)
assert.equal(steps,10976)
if(exporting)writeFileSync(folder+'/cases.json',JSON.stringify(cases))
if(rows){
 assert.equal(rows.length,cases.length)
 console.log(contents,'colour and texture records and',commands,'paint commands matched Windows')
}
console.log(cases.length,'model saves,',clears,'clear paint choices,',unchanged,'unchanged selections,',steps,'edit states and',parts,'objects')
