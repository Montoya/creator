// Share one WLD hierarchy between visibility, projection and stud placement.
import {lib,partRoot,assemblyHeads,memberMatches,origin,unit} from './data.js'
import {playDisplay} from './play-display.js'
import {prepareShape} from './surface.js'

const zero=[0,0,0]
const templates=new WeakMap()
const scenes=new WeakMap()

function compile(geometry){
 const {ranges,bases,distanceParts,covered,cad:source}=geometry.userData
 const records=[]
 const stack=[]
 for(const range of ranges){
  const path=range.path
  let node=range.node
  if(source){
   node=source
   for(const i of path)node=node?.children?.[i]
   node??=range.node
  }
  const pos=path.length||source?node.pos:zero
  const element=range.element
  const record={node,range,pos,size:node.size,rot:node.rot,pivot:node.pivot||zero,children:[],basis:range.firstBasis}
  if(element){
   record.model=prepareShape(lib,node,range.from*4,true,covered)
   if(element.detail!=null){
    record.detail=element.detail
    record.levels=distanceParts[element.detail].levels.map(({node,basis})=>{
     if(!node||!lib.meshes[node.shape]?.points)return null
     // The alternate is a sibling, so it needs its own prepared
     // pivot, rotation and painted stud texture at this distance.
     if(source)node=stack[path.length-1].node.children.find(child=>child.id===node.id)??node
     return {node,range,basis,pos:node.pos,size:node.size,rot:node.rot,pivot:node.pivot||zero,
      model:prepareShape(lib,node,bases[basis].from*4,true,covered),children:[]}
    })
   }
  }
  if(path.length)stack[path.length-1].children.push(record)
  else records.push(record)
  stack[path.length]=record
 }
 return records
}
export function model(mesh){
 const data=mesh.geometry.userData
 let tree=templates.get(data)
 if(!tree){
  tree=compile(mesh.geometry)
  templates.set(data,tree)
 }
 return tree
}


export function sceneDisplay(scene){
 let display=scenes.get(scene)
 if(!display){
  display=playDisplay(scene,model)
  scenes.set(scene,display)
 }
 return display
}

export function currentDisplay(scene){
 const display=sceneDisplay(scene)
 display.update()
 return display
}

export function assemblyAt(objects,i,pos){
  const {brick:first,assembly}=objects[i].userData
  if(!first)return 0
  const saved=assembly??first.savedAssembly
  if(saved===false)return 0
  const group=saved?{node:saved}:assemblyHeads.get(partRoot(first.key))
  if(!group)return 0
  const {node}=group,parts=node.children
  if(i+parts.length>objects.length)return 0
  for(let j=0;j<parts.length;j++){
   const item=objects[i+j],brick=item.userData.brick
   if(!item.visible||!brick||brick.rot!==(parts[j].turn||0)||item.userData.debris||!memberMatches(parts[j],brick))return 0
   const {x,y,z}=item.quaternion
   if(!brick.rot&&(x||y||z))return 0
   for(let k=0;k<3;k++){
    const offset=Math.round((brick.rot?brick.pos[k]:item.position.getComponent(k))*unit)+origin[k]-parts[j].pos[k]
    if(j===0)pos[k]=offset
    else if(pos[k]!==offset)return 0
   }
  }

 return group
}
