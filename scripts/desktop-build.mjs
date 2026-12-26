// The Windows viewer can open one unit either side of its calculated
// Home viewpoint. Use the camera recorded for each layout consistently
// across the browser runs, the production build and file comparisons.
import {readFileSync} from 'node:fs'
const plans=JSON.parse(readFileSync(new URL('desktop-build.json',import.meta.url)))
export const placements=Object.keys(plans).filter(key=>plans[key].camera)
export const usesDiscEye=(test,width)=>plans[test].camera?.[width]==='disc'
export const placementFolder=(test,width)=>test+width+(usesDiscEye(test,width)?'-disc':'')
export function placementPlan(test,width){
 const {actions,overrides}=plans[test]
 const changes=overrides?.[width]||{}
 const steps=actions.filter(([name])=>changes[name]!==null).map(row=>
  changes[row[0]]?[row[0],...changes[row[0]]]:row)
 const names=new Set()
 for(const [index,[name,time]] of steps.entries()){
  if(names.has(name)||index&&time<=steps[index-1][1])throw Error('Invalid '+test+' action '+name)
  names.add(name)
 }
 return steps.slice(1,-1)
}
export const selectionSaves=test=>['pairmodel','solomodel','copytrash','copybranch'].includes(test)
export const saveBeforeShelf=test=>selectionSaves(test)||test==='deleteafter'||test==='pairride'||test==='pairturn'
