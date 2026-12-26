import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,make,origin,unit} from '../src/data.js'
import {scriptRandom} from '../src/random.js'
import {makeApp} from './test-play.mjs'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const load=name=>JSON.parse(readFileSync('analysis/cad/road-'+name+'.json'))
const [roads,paths]=load('curves')
const rider=make('transport/18031810_motorbike',[104,0,190])
const plates=roads.map(([key,rot,x,z])=>({...make(key,[(x-origin[0])/unit,0,(z-origin[2])/unit]),rot}))
const {play}=makeApp([rider,...plates])
const a=play.units[0].runtime
const road=a.scripts[1139],track=a.scripts[1138]
const id=oid=>oid?a.segments[oid-2]:0
for(const [n,[key,turn,x,z,mask]]of roads.entries()){
 const b=a.body(a.segments[n])
 assert.deepEqual([...b.pos,b.mask],[x,0,z,mask],key+' turn '+turn)
}
let errors=0
function verify(args,actual,target){
 if(JSON.stringify(actual)===JSON.stringify(target))return
 if(++errors<5)console.log(JSON.stringify({args,actual,target}))
}
for(const [args,target]of paths){
 const [path,oid,x,z]=args
 Object.assign(road.locals,[path,id(oid),x,z])
 road.run()
 verify(args,road.locals.slice(4,8),target)
}
console.log(roads.length,'road plates,',paths.length,'road positions and headings,',errors,'differences')
assert.equal(errors,0)
scriptRandom.seed(128)
const rows=load('track')
for(const [args,target]of rows){
 const [x,z,v,max,turn,oid,path,filter]=args
 Object.assign(track.locals,[x,z,v,max,turn/65536,id(oid),path,filter])
 track.run()
 const result=track.locals.slice(0,8)
 result[4]*=65536
 result[5]=result[5]?a.segments.indexOf(result[5])+2:0
 verify(args,result,target)
}
console.log(rows.length,'steering choices,',errors,'differences')
assert.equal(errors,0)
