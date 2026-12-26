// A world built from separate catalogue entries with identical surfaces
// but different lighting or construction attributes.
import {make,expand,world} from '../src/data.js'

export const base='world/world_000'
export function cabinetWorld(){
 const items=world(base)
 for(const [i,name] of ['cupboardl','cupboardrwh','cupboardlgy','drawer','cupboardrgy','cupboardlwh','cupboardr'].entries()){
  const key='bricks/13020306_'+name
  items.push(make(key,[55+6*i,0,115],i%2?3:2))
 }
 for(const [key,x,z,r] of [
  ['models/6329-truck',56,126,3],['models/6554-fire truck',82,126,1],
  ['models/msc11',51,149,3],['scenery/ot6554-3',83,149,1]
 ])items.push(...expand(make(key,[x,0,z],r)))
 return items
}
