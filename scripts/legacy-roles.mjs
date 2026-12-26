// Earlier versions of the figure scripts are carried by the pilot
// and passenger in two vehicles. Give them new jobs in the editor.
import {make,world} from '../src/data.js'
import {changeProperties} from '../src/figures.js'

export function originals(){
 return [world('world/world_001').find(b=>b.key==='world/world_001#3.16'),
         world('world/world_003').find(b=>b.key==='world/world_003#0.1')]
}
export function role(sources,part,type,seated,x=40,z=40,paint){
 const walker=type===1
 // Their authored feet are half a unit apart along Z.
 const base=walker?null:make('bricks/00020803_l300700',[x,0,z])
 const b=make(sources[part].key,[x-1,walker?0:1.2,z+(part?0:.5)])
 const figure=changeProperties(b,{TYPE:type,SEATED:seated,'GREETING SOUND':0,'RANDOM SOUND':0,'FOLLOW ROADS':false})
 if(walker)return [figure]
 if(paint!=null)base.color=paint
 return [base,figure]
}

export function combined(){
 const items=world('world/world_000'),parts=originals()
 for(const [index,type,x,z,paint]of [[0,2,50,165,4],[1,2,96,167,1],[1,3,79,152,3],[1,1,65,141,0]]){
  items.push(...role(parts,index,type,type!==1,x,z,paint))
 }
 return items
}
