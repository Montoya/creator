"""Click articulated Play assemblies with the unmodified program 913.

Only the host mouse sample, hit volume and blast clock are supplied.
SS3D walks the active hierarchy produced by LegoMode, finds the joint,
and calls LEGOCAD.HingeRot with its original obstruction retry loop.
"""
import json
from pathlib import Path
import vrt
from fixtures import compressed_reference
from joint_checks import observe
from mouse_checks import Controller
from native_checks import base
from road_checks import read
from scl_checks import markers

def record(main,out):
 folder=out/'joints'
 manual=json.loads((folder/'manual.json').read_bytes())
 cases=[(row,[j for j,(k,*_)in enumerate(row) if k.startswith('action/400_')],f'manual{i}') for i,(row,_)in enumerate(manual)]
 cases.extend((row,joints,f'play{i}')for i,(row,joints)in enumerate(json.loads((folder/'play.json').read_bytes())))
 results=[]
 total=0
 seen=set()
 for row,joints,source in cases:
  key=json.dumps(row)
  if key in seen:continue
  seen.add(key)
  vm=Controller(main)
  vm.setup(vrt.read(folder/f'{source}.lca'))
  parts=list(vm.children(0))[:len(row)]
  # Resolve the hit IDs before ActHinge changes their parents. Select
  # the two halves as well as both the top and the bottom of a stack.
  targets=[]
  for j,oid in enumerate(parts):
   targets.append(([j],oid))
   for k,child in enumerate(vm.children(oid)):
    if k==0 or j in joints:
     leaves=list(vm.children(child))
     targets.append(([j,k,0],leaves[0]) if leaves else ([j,k],child))
  vm.cad(0x3720,1)
  # Carry the pair IDs and original rounded vertices for the mixed
  # launcher/turntable scene, where the platform can contact its load.
  geometry=[]
  trace=observe(vm) if source=='play0' else None
  vm.set(0x50e8b0+4*26,'I',base+0x4250)
  vm.set(markers+1,'b',1)
  vm.set(*vm.locals[25],1)
  vm.set(0x54f890,'H',913)
  vm.modifier=0
  vm.point=(2006000,0,2012000)
  times=[]
  vm.func(1054,2,lambda *args:times.append(args))
  def angles():
   return [vm.get(*vm.prop(parts[j],'LastRot'))[0] for j in joints]
  def frame(hit,buttons,x,y):
   if trace:
    for sample in trace:sample.clear()
   vm.clock+=40
   vm.calls=[]
   vm.hits.clear()
   times.clear()
   vm.x,vm.y,vm.hitid,vm.buttons=x,y,hit,buttons
   pc=vm.run(vm.program)
   if trace:geometry.append([hit,x,y,[*vm.hits],*[list(v) for v in trace]])
   oid=vm.get(*vm.locals[0])[0]
   active=parts.index(oid) if pc and oid in parts else -1
   assert times==[(0,0)],times
   running=read(vm,[vm.locals[k] for k in (4,5,6,17,18,19)]) if pc else None
   return [pc,vm.calls,active,running,angles(),len(vm.hits)]
  path=[[0,122,58],[2,119,57],[1,124,56],[1,146,28],[1,66,95],[3,83,60],[0,83,60]]
  records=[]
  for target,oid in targets:
   states=[frame(oid,*sample) for sample in path]
   total+=len(states)
   records.append([target,states])
  if trace:
   with compressed_reference(out/'mounted-turns.json.gz')as stream:
    json.dump([parts,vm.tree(),geometry],stream,separators=(',',':'))
  vm.set(markers+1,'b',0)
  vm.cad(0x3720,0)
  results.append([row,joints,path,records,angles()])
  if len(results)==1 or not len(results)%10:print('Play gestures',len(results),total,'samples',flush=True)
 (out/'play-hinges.json').write_text(json.dumps(results,separators=(',',':')))
 print('Play hinge controller',len(results),'scenes',total,'frames',flush=True)

if __name__=='__main__':
 record(vrt.read('analysis/game/content/world/creator.vrt'),Path('analysis/cad'))
