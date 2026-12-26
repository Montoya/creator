// Mixed lighting, decal and scripted parts for reloading a painted world.
import {make,expand,world} from '../src/data.js'
import {rotate} from '../src/connections.js'
import {recolour} from '../src/commands.js'

export const base='world/world_000'
export function paintedWorld(){
 const items=world(base)
 function place(key,x,z,turn,colour,cycle=false){
  let group=expand(make(key,[x,0,z],turn))
  if(colour!=null)group=recolour(group,colour)??group
  if(cycle)for(let i=0;i<2;i++){
   group=rotate(group)
   group=recolour(group)??group
  }
  items.push(...group)
 }
 const door='bricks/13010415_doornoframe'
 for(const [i,c] of [0,1,2,3,4,5,10].entries())place(door,55+6*i,115,1,c)
 place('models/6324-trike and minifig',49,126,1,14)
 place('models/6327-turbo car',63,126,0,0,true)
 place('models/6328-police helicopter',80,124,1,20,true)
 place('bricks/20111128_palmtree',26,145,2)
 place('models/msc13',51,150,3,3)
 place('models/msc11',74,150,3)
 place('models/6554-fire truck',95,151,1)
 place('bricks/20111128_palmtree',112,145,1)
 return items
}
