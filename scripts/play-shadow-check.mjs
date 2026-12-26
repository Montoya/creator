// Replay LegoMode(1) before any simulation steps. As in the native
// harness, the input is the WLD on the disc before the viewer reset.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,world} from '../src/data.js'
import {sceneDisplay} from '../src/display-tree.js'
import {shadowOwners,shadowInputs,mergeFootprints,prepareShadows} from '../src/shadow-casters.js'
import {makeApp} from './test-play.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const trials=JSON.parse(readFileSync('analysis/cad/play-shadows.json'))
let casters=0,rectangles=0,footprints=0
for(const [key,expected] of Object.entries(trials)){
 const {play}=makeApp(world(key),true)
 const {roots}=sceneDisplay(play.scene)
 const owners=shadowOwners(roots,play.units)
 assert.equal(owners.length,expected.length,key)
 const profiles=prepareShadows(roots,play.units)
 for(const [i,[oid,pivot,inputs,merged]] of expected.entries()){
  const {root,body}=owners[i]
  const label=key+' shadow '+oid
  assert.deepEqual(root.pivot,pivot,label+' pivot')
  assert.deepEqual(body.pivot,pivot,label+' animated pivot')
  const {rows}=shadowInputs(root)
  assert.deepEqual(rows.map(r=>[r.node.id,...r.corners]),inputs,label+' input')
  assert.deepEqual(mergeFootprints(rows).map(r=>r.corners),merged.map(r=>r.slice(1)),label+' output')
  assert.deepEqual(profiles[i].faces,merged.map(r=>r.slice(1).map(p=>p.map((v,k)=>v+pivot[k]))),label+' local coordinates')
  casters++
  rectangles+=inputs.length
  footprints+=merged.length
 }
}
console.log('Play shadows in',Object.keys(trials).length,'worlds matched',casters,'casters,',rectangles,'input rectangles and',footprints,'merged footprints')
