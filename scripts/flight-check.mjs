import assert from 'node:assert/strict'
import {Vector3, Matrix4} from 'three'
import {origin,unit} from '../src/data.js'

// Compose the wrappers as separate child / parent matrices. The GL path
// flattens them into the already-oriented mesh, also on the adoption tick.
const turn=Math.PI/32768
const zero=[0,0,0]
function matrix({pos=zero,pivot=zero,rot=zero}){
 const [x,y,z]=rot
 return new Matrix4().makeTranslation(...pos.map((v,i)=>v+pivot[i]))
  .multiply(new Matrix4().makeRotationY(y*turn))
  .multiply(new Matrix4().makeRotationX(-x*turn))
  .multiply(new Matrix4().makeRotationZ(-z*turn))
  .multiply(new Matrix4().makeTranslation(...pivot.map(v=>-v)))
}
export function checkFlight(f){
 const {parent,child}=f.frame
 const expected=matrix(child)
 if(parent)expected.premultiply(matrix(parent))
 const rest=matrix({...child.node,pos:zero})
 for(const p of [zero,child.size,[311,27,157]]){
  const source=new Vector3(...p).applyMatrix4(rest).multiplyScalar(1/unit)
  const point=source.applyMatrix4(f.mesh.matrix).multiplyScalar(unit).add(new Vector3(...origin))
  const error=point.distanceTo(new Vector3(...p).applyMatrix4(expected))
  assert.ok(error<1e-7,'GL fragment deviation '+error+' at '+f.mesh.name)
 }
}
