// Stacked and neighbouring Destructa bricks. Keep local script order
// separate from spatial order by reversing several native save lists.
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,make,lib} from '../src/data.js'
import {installTemplates,writeLca} from './cad-fixture.mjs'
import {makeApp,isolatedFragments} from './test-play.mjs'
import {scriptRandom} from '../src/random.js'
const data=k=>JSON.parse(gunzipSync(readFileSync('public/art/'+k+'.bin')))
install(data('library'))
const folder='analysis/cad/chains/'
function parts(row){
 return row.map(([x,y,col,strength])=>({
  ...make('action/990_destructa',[67+x,y,150]),color:col,changes:{STRENGTH:strength}
 }))
}
if(process.argv.includes('--export')){
 mkdirSync(folder,{recursive:true})
 installTemplates(data('native'))
 const cases=[]
 for(const order of [[0,1,2,3,4],[4,3,2,1,0],[3,1,4,2,0]]){
  for(const stacked of [false,true]){
   const row=order.map(i=>[stacked?0:3*i,stacked?i*.4:0,i,stacked?0:3])
   cases.push([row,1,1],[row,5,1],[row,0,order.indexOf(2)])
  }
 }
 const separate=[0,1,2,3,4].map(i=>[6*i,0,1,2])
 cases.push([separate,2,1],[separate,2,2])
 for(const [i,[row]] of cases.entries())writeFileSync(folder+i+'.lca',writeLca(parts(row)))
 writeFileSync(folder+'cases.json',JSON.stringify(cases))
 console.log('Saved',cases.length,'Destructa timing comparisons')
 process.exit(0)
}

const trials=JSON.parse(gunzipSync(readFileSync('analysis/cad/chain-timing.json.gz')))
const errors={}
let calls=0,steps=0,blasts=0,fragments=0
for(const [i,[row,signal,mode,frames]] of trials.entries()){
 const items=parts(row)
 const {play,sounds}=makeApp(items)
 const poses=items.map(b=>play.poses.get(b.id))
 const controls=poses.map(p=>p.controls.find(c=>c.action==='destructa').runtime)
 const panel=play.explosives
 scriptRandom.seed(128)
 isolatedFragments(panel)
 let visits,ignition,hide,notes
 function tap(obj,name,observe){
  const previous=obj[name].bind(obj)
  obj[name]=(...args)=>{observe(...args);return previous(...args)}
 }
 controls.forEach((c,i)=>tap(c,'update',()=>visits.push(i)))
 tap(panel,'update',()=>visits.push(-1))
 tap(panel,'detonate',(c,r)=>ignition.push([controls.indexOf(c),r]))
 tap(panel,'hide',col=>hide.push([3,col+1]))
 tap(play.audio,'play',(id,options)=>{
  if(id===lib.effects[34])notes.push([options.pitch,options.level,options.pan])
 })
 const mesh=new Map(poses.map((p,j)=>[p.mesh,j]))
 for(const [n,expected] of frames.entries()){
  visits=[];ignition=[];hide=[];notes=[];sounds.length=0
  if(n===1){
   if(signal)panel.signal(signal-1,mode===1?'instant':'random')
   else controls[mode].clicked=true
  }
  // chain_checks.py drives marker 4 for one frame, then explicitly
  // writes zero on frame 2, independently of the real VB panel.
  if(n===2)panel.markers[4]=0
  if(n)play.step()
  else visits=[...play.schedule.filter(o=>o.control?.action==='destructa'||o.system&&o.id===913).map(o=>o.system?-1:controls.indexOf(o.control.runtime))]
  const stocks=panel.fragments.active.map(f=>[mesh.get(f.mesh),f.start,f.velocity,f.pos,f.size,f.current,f.spin])
  const state=controls.map(c=>[...c.script.locals,c.props.EXPLODE,+!!(c.flags[1]&0x4000),+!!c.dead])
  const counters=Array.from({length:8},(_,i)=>panel.counters[21+i]||0)
  const actual=[visits,ignition,hide,counters,state,stocks,sounds.length]
  assert.deepEqual(notes,ignition.flatMap(()=>[[64,127,0],[51,127,32],[53,127,96]]))
  for(const [j,label] of ['visits','blasts','events','counts','state','fragments','sounds'].entries()){
   if(JSON.stringify(expected[j])!==JSON.stringify(actual[j])){
    if(!errors[label]){
     let before=expected[j],after=actual[j]
     if(j===5||j===4){
      const k=before.findIndex((v,p)=>JSON.stringify(v)!==JSON.stringify(after[p]))
      if(k!==-1){before=before[k];after=after[k]}
     }
     console.log(i,n,label,JSON.stringify(before),'got',JSON.stringify(after))
    }
    errors[label]=(errors[label]||0)+1
   }
  }
  calls+=visits.length
  blasts+=ignition.length
  fragments+=stocks.length
  steps++
 }
 play.stop()
}
console.log(trials.length,'charge sequences,',steps,'frames,',calls,'script visits,',blasts,'blasts and',fragments,'fragment states',errors)
assert.deepEqual(errors,{})
