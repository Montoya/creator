import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,make,spec,sum,walk} from '../src/data.js'
import {installTemplates,writeLca} from './cad-fixture.mjs'
import {makeApp} from './test-play.mjs'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
const directory='analysis/cad/obstructions/'
const samples=[
 ['bricks/13010418_doorlefttb',[[1,0,2],[1,0,3],[4,0,2],[0,0,1]]],
 ['bricks/13010418_doorrighttb',[[1,0,2],[0,0,2],[4,0,1]]],
 ['bricks/13020306_drawer',[[0,1.2,1],[0,0,0],[-1,1.2,0]]],
 ['bricks/13020306_cupboardl',[[3,0,0],[3,0,2]]],
 ['bricks/13020409_windowright',[[2,0,1],[1,1.2,2]]],
 ['transport/17010207_jack',[[1,1.2,2],[0,1.2,4]]],
 ['transport/16050811_digger',[[2,3.6,1],[0,4.8,6]]],
 ['bricks/20111128_palmtree',[[7,7.2,6],[5,12,5]]],
]
function parts([key,turn,offset]){
 const pos=[75,0,150]
 return [make(key,pos,turn),make('bricks/00020203_l300300',sum(pos,offset))]
}
if(process.argv.includes('--export')){
 mkdirSync(directory,{recursive:true})
 const cases=[]
 for(const turn of [0,1,2,3])for(const [key,offsets]of samples)for(const original of offsets){
  let offset=original
  let [width,,depth]=spec(key).size
  for(let i=0;i<turn;i++){
   offset=[offset[2],offset[1],width-2-offset[0]]
   ;[width,depth]=[depth,width]
  }
  const row=[key,turn,offset]
  const items=parts(row)
  const {play}=makeApp(items)
  const r=play.poses.get(items[0].id).controls.find(c=>c.action==='mechanism').runtime
  const ids=new Map([...walk(spec(key).root)].map((n,i)=>[n.id,4097+i]))
  const targets=['digger','palm'].includes(r.kind)?r.moving.map(m=>m.part.id):[r.body.id]
  writeFileSync(directory+cases.length+'.lca',writeLca(items))
  cases.push([row,r.kind,ids.get(r.body.id),targets.map(id=>ids.get(id)),r.moving.map(m=>ids.get(m.part.id))])
  play.stop()
 }
 writeFileSync(directory+'cases.json',JSON.stringify(cases))
 console.log(cases.length,'original-format saves written')
}else{
 const runs=JSON.parse(readFileSync('analysis/cad/obstruction-reference.json'))
 const word=v=>Math.round(v*65536/360)<<16>>16
 let errors=0,calls=0,blocked=0,frames=0
 for(const [i,[row,kind,states]]of runs.entries()){
  if(process.argv.length>2&&!process.argv.slice(2).includes(String(i)))continue
  const items=parts(row)
  const {play}=makeApp(items)
  const pose=play.poses.get(items[0].id)
  const r=pose.controls.find(c=>c.kind===kind).runtime
  const ids=[...walk(spec(pose.b.key).root)].map(n=>n.id)
  const h=r.script.host
  const {Intersct,sound}=h
  let hits,audio,bad
  h.Intersct=id=>{
   const value=Intersct(id)
   hits.push([4097+ids.indexOf(id),value>0?4097+ids.length:value])
   return value
  }
  h.sound=(id,p,v,c)=>{audio.push([id,p,v]);return sound(id,p,v,c)}
  for(const [[time,pressed,x,y,target],wait,expected,queries,sounds]of states){
   hits=[];audio=[]
   r.pressed=!!pressed
   r.buttons=pressed
   r.px=x
   r.py=y
   if(target)r.hit={path:r.parts.get(ids[target-4097]).range.path,button:0}
   if(time)r.update(time/1000,.04)
   const moving=r.moving.map(({part})=>[...part.pos,...part.rot.map(word)])
   const a=[+!!r.script.pc,moving,hits,audio]
   const b=[wait,expected,queries,sounds]
   if(JSON.stringify(a)!==JSON.stringify(b)){
    if(!bad)console.log('Error',i,kind,time,JSON.stringify(a),'expected',JSON.stringify(b))
    errors++
    bad=true
   }
   frames++
   calls+=queries.length
   blocked+=queries.filter(q=>q[1]).length
  }
  play.stop()
 }
 console.log(runs.length,'saves,',frames,'ticks,',calls,'intersection requests,',blocked,'contacts,',errors,'differences')
 assert.equal(errors,0)
}
