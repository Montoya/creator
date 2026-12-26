import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,make,spec,walk} from '../src/data.js'
import {installTemplates,writeLca,sceneFromLca} from './cad-fixture.mjs'
import {makeApp} from './test-play.mjs'
import {replayDrive} from './replay-drive.mjs'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
const dir='analysis/cad/hills/'
function build(index){
 const hill=index<2,rider=!!(index&1)
 const tile=make(hill?'world/world_001#11':'world/world_008#3',[0,0,0])
 const actor=make(rider?'transport/18031910_trike':'minifig/minifig_0',hill?[55,0,55]:[73,0,53])
 if(!rider)actor.changes={TYPE:1,SEATED:false}
 return [actor,tile]
}
if(process.argv.includes('--export')){
 mkdirSync(dir,{recursive:true})
 for(let i=0;i<4;i++)writeFileSync(dir+i+'.lca',writeLca(build(i)))
 console.log('Saved four walker and trike hill routes')
}else{
 const tests=JSON.parse(readFileSync('analysis/cad/hill-climbs.json'))
 for(const [i,trace]of tests.entries()){
  const [actor,tile]=build(i)
  const {model}=sceneFromLca(readFileSync(dir+i+'.lca'))
  const {play}=makeApp(model)
  const pieces=[...walk(spec(model[0].key).root)]
  const id=n=>pieces[n-4097].id
  trace[0]=id(trace[0])
  trace[1]=trace[1].map(id)
  replayDrive(play,trace,trace[2].length-1)
  const peaks=trace[2].map(([,state])=>state[1])
  console.log(actor.key,tile.key,peaks.length,'ticks, height',Math.max(...peaks))
  play.stop()
 }
}
