import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import {sliderScale,anglesAt,periodAt,phaseAt,hingeSliderValues} from '../src/percent.js'

const fixtures=JSON.parse(readFileSync('analysis/cad/sliders.json'))
assert.equal(fixtures.length,4)
let count=0
for(const [blue,large,tests] of fixtures){
 const scale=sliderScale(blue,large)
 function compare(x,expected){
   assert.deepEqual([x,scale.fromX(x),scale.clip(x)],expected)
   count++
 }
 tests.value.forEach((state,n)=>compare(scale.toX(n),state))
 for(const [input,...state] of tests.pixels)compare(scale.clamp(input),state)
 for(const [start,dir,sequence] of tests.repeat){
  let x=scale.toX(start)
  for(const state of sequence){
   compare(x,state)
   x=scale.clamp(x+(dir==='left'?-1:1))
  }
 }
}
console.log('Verified',count,'slider positions, percentage reads and clip offsets from LegoControls.ocx')

const {speed,angles,initial}=JSON.parse(readFileSync('analysis/cad/hinge-form.json'))
for(const [value,expected] of speed.entries()){
 assert.deepEqual([periodAt(value),phaseAt(value)],expected)
}
for(const [PhysRMin,PhysRRange,low,high,right,[l,h,min,range]] of angles){
 const crossed=low>high&&PhysRRange<360
 assert.equal(l,crossed&&right?high:low)
 assert.equal(h,crossed&&!right?low:high)
 const values=anglesAt({PhysRMin,PhysRRange},l,h)
 if(min!=null)assert.equal(values.AutoRMin,min)
 assert.equal(values.AutoRRange,range)
}
for(const [Period,Phase,actual] of initial){
 const initialValues=hingeSliderValues({PhysRMin:-80,PhysRRange:170,AutoRMin:-29,AutoRRange:102,Period,Phase})
 assert.deepEqual(initialValues,{low:actual.minangslider,high:actual.maxangslider,start:actual.startslider,speed:actual.speedslider})
}
console.log('Verified',angles.length,'angle changes,',speed.length,'periods and phases and',initial.length,'initial hinge settings in Creator.exe')
