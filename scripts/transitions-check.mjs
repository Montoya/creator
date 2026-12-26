import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {arrowHead}from '../src/lesson-arrow.js'
import {transitionRects,transitionTile}from '../src/transitions.js'

const {rectangles,masks,heads}=JSON.parse(readFileSync('analysis/cad/transitions.json'))
const {patterns,scenes}=JSON.parse(readFileSync('public/art/trainer/scenes.json'))
const used=new Set()
const arrows=Object.values(scenes).flat().filter(n=>n.kind===0)
assert.equal(arrows.length,102)
for(const [i,[line,flags,expected]]of heads.entries()){
 assert.deepEqual(arrowHead(line,flags),expected)
 if(i<arrows.length){
  assert.deepEqual(arrows[i].line,line)
  assert.equal(arrows[i].tip,flags)
  assert.equal(arrows[i].fill,'#ffffff')
  assert.equal(arrows[i].colour,'#ff0000')
 }
}
console.log('DemoShield',heads.length,'arrowheads')
for(const [code,box,t,dt,enter,expected] of rectangles){
 used.add(code)
 assert.deepEqual(transitionRects(code,box,t,dt,enter),expected,JSON.stringify({code,box,t,dt,enter}))
}
for(const [code,step,seed,enter,expected] of masks){
 used.add(code)
 assert.deepEqual(transitionTile(code,step,seed,enter,patterns),expected,JSON.stringify({code,step,seed,enter}))
}
for(const nodes of Object.values(scenes))for(const node of nodes){
 for(const phase of [16,18]){
  const list=node.events?.[phase]||[]
  for(const [code]of list)if(code<120||code===172||code===173)assert(used.has(code))
 }
}
console.log('DemoShield',used.size,'effects',rectangles.length,'frames',masks.length,'pattern tiles')
