// Place an ordinary brick where a new tool, hat, backpack or seated
// figure could reach it. These are native worlds for the x86 replay.
import {mkdirSync,readFileSync,writeFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,make,spec,sum,walk} from '../src/data.js'
import {installTemplates,writeLca} from './cad-fixture.mjs'
import {intersects} from '../src/connections.js'

export const directory='analysis/cad/designer/'
export function arrangement(key,turn,offset){
 const pos=[80,0,140]
 const figure=make(key,pos,turn)
 if(!offset)return [figure]
 let [x,y,z]=offset,[w,,d]=spec(key).size
 for(let i=0;i<turn;i++){
  ;[x,z]=[z,w-x-1]
  ;[w,d]=[d,w]
 }
 return [figure,make('bricks/01010103_l300500',sum(pos,[x,y,z]))]
}

if(process.argv.includes('--export')){
 const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
 install(data('library'))
 installTemplates(data('native'))
 mkdirSync(directory,{recursive:true})
 const entries=[]
 const samples=[
  [0,[0,0,2],'P'],[0,[1,1.2,5],'B'],[0,[2,1.6,2],'L'],[0,[0,1.6,1],'R'],
  [17,[.5,2.8,5.5],'HB'],[17,[.5,3.6,2.5],'RHP'],[17,[2.5,4,2.5],'LH'],
  [17,[.5,1.6,2.5],'RP'],[17,[2.5,1.2,2.5],'LP']
 ]
 for(const [id,offset,buttons]of samples)for(let q=0;q<4;q++){
  const key='minifig/minifig_'+id
  const [b,brick]=arrangement(key,q,offset)
  if(intersects([b],[brick]))throw new Error('Unexpected obstruction in '+key+' '+q+' '+offset)
  entries.push([key,q,offset,buttons,[...walk(spec(key).root)].map(n=>n.id)])
  writeFileSync(directory+(entries.length-1)+'.lca',writeLca([b,brick]))
 }
 writeFileSync(directory+'cases.json',JSON.stringify(entries))
 console.log(entries.length,'minifigure designer scenes')
}
