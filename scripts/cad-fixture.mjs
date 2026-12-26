// The x86 harness installs a raw WLD list in memory before LegoInit.
// It never runs the two SCL SaveWorld/LoadWorld adoption loops. Keep the
// test IDs and positions in WLD order so 4097 is always the first part.
import {sceneFromLca as decode,writeLca as encode} from '../src/lca.js'
export {readLca,installTemplates,unwrap} from '../src/lca.js'
export const sceneFromLca=file=>decode(file,{direct:true})
export const writeLca=(items,model=false)=>encode(items,model,{direct:true})
