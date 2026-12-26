import {mkdirSync,readFileSync,writeFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,spec,make,walk,sum} from '../src/data.js'
import {installTemplates,writeLca} from './cad-fixture.mjs'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
export function build([key,turn,colour,offset]){
 const part=make(key,[75,0,150],turn)
 if(colour!=null)part.color=colour
 const items=[part]
 if(offset)items.push(make('bricks/00020403_l300100',sum(part.pos,offset)))
 return items
}
if(process.argv.includes('--export')){
 install(data('library'))
 installTemplates(data('native'))
 const dir='analysis/cad/actions/'
 mkdirSync(dir,{recursive:true})
 const tests=[]
 function add(key,kind,turn=0,colour=null,offset=null){
  const row=[key,turn,colour,offset]
  const items=build(row)
  const root=spec(key).root
  const nodes=[...walk(root)]
  const scripts=nodes.flatMap((n,i)=>n.script?[i+4097]:[])
  const controls=kind==='miniradar'?[4101]:kind==='lamp'?[scripts.at(-1)]:root.children.map(n=>4097+nodes.indexOf(n))
  writeFileSync(dir+tests.length+'.lca',writeLca(items))
  tests.push([row,kind,scripts,controls])
 }
 for(const [part,kind]of [['010_mug','mug'],['010_pizza','pizza'],['030_klaxxon','klaxxon'],['040_ladder','ladder'],['100_miniradar','miniradar']]){
  for(const turn of [0,1,2,3])add('action/'+part,kind,turn)
 }
 for(const [turn,offset]of [[0,0,5],[5,0,0],[0,0,17.5],[17.5,0,0]].entries())add('action/040_ladder','ladder',turn,null,offset)
 for(const [key,n]of Object.entries(lib.catalog))if(n.kind==='lamp'&&[...walk(n)].some(c=>lib.meshes[c.shape]?.name==='Flash'))add(key,'lamp')
 for(let i=15;i<21;i++)add('action/500_010203_wedgelamp','lamp',i%4,i)
 // The head of a mini radar can clip a neighbour while its base
 // stays clear. Probe each side at mid-shaft and at dish height.
 for(const turn of [0,1,2,3])for(const y of [1.2,3.6]){
  for(const [x,z]of [[-1.25,0],[2,0],[.5,-3],[.5,1.75],[3,0],[-2,0]])add('action/100_miniradar','miniradar',turn,null,[x,y,z])
 }
 writeFileSync(dir+'cases.json',JSON.stringify(tests))
 console.log(tests.length,'action saves written')
}
