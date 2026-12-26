"""Exercise SCL 913 import placement with AddBrick and the CAD contact solver."""
from fixtures import compressed_reference
import json,vrt
from pathlib import Path
from native_checks import base
from road_checks import fields
from scl_checks import markers,counters

def trial(main,world,data,point,copy,measure=None):
 vm=world(main)
 vm.load_world(data)
 root=vm.lookup[0][0]
 oid=4097
 node=vm.lookup[oid][0]
 assert root+vm.get(root+8,'i')[0]==node
 other=node+vm.get(node+12,'i')[0]
 old=vm.get(other+6,'H')[0]
 # Hide the incoming subtree for LegoInit, then attach it exactly
 # where adopt(0,o) puts the newly loaded child before AddBrick.
 vm.set(root+8,'i',other-root)
 vm.cad(0x3610,40,32,16,821,1123)
 vm.cad(0x42c0,*(vm.get(*vm.prop(953,k))[0]for k in ('Minimum X','Minimum Z','Maximum X','Maximum Z')))
 if measure:
  vm.do(2)
  if copy:
   vm.choose(old,7,False)
   vm.cad(0x3d60)
   old=vm.return_value
  vm.do(2)
  vm.do(3)
 vm.set(root+8,'i',node-root)
 vm.controls()
 vm.bind_intersection()
 vm.test_id=0
 for code,offset in [(1029,0x3a80),(1034,0x3c30),(1035,0x3d20),(1064,0x44e0)]:
  vm.set(0x50e8b0+4*(code-1024),'I',base+offset)
 def mouse(mode,obj,x,y,z):
  assert mode==3
  vm.set(obj,'H',0)
  for p,v in zip((x,y,z),point):vm.set(p,'i',v)
  return 6
 vm.func(1033,5,mouse)
 vm.func(1053,1,lambda *_:0)
 vm.set(markers+1,'b',0)
 vm.set(counters+4,'i',40)
 vm.set(*fields(vm,889)[0],old)
 vm.set(0x54f890,'H',913)
 vm.set(0x4fc5b0,'II',0,2000)
 vm.clock=2000
 program=vm.lookup[913][6]+4
 script=vm.source[913]
 header=4+int.from_bytes(script[2:4],'little')
 vm.cpu.mem_write(program,script[:header]+script[249:276]+script[6232:6897]+bytes(4))
 loc=fields(vm,913)
 vm.set(*loc[0],oid)
 path=vm.alloc(32)
 vm.set(path,'B',0 if copy else 65)
 vm.set(*loc[22],path)
 resume=vm.run(program)
 if resume:assert not vm.run(program)
 if measure:return measure(vm,oid)
 vm.cad(0x44e0,oid)
 return [vm.get(node+26,'3i'),vm.get(node+38,'3i'),vm.return_value,len(vm.hits)]

def record(main,out,world):
 folder=out/'placement'
 cases=json.loads((folder/'cases.json').read_bytes())
 target=out/'seed.json.gz'
 with compressed_reference(target) as f:
  for i,(key,turn,point)in enumerate(cases):
   data=vrt.read(folder/f'{i}.lca')
   for copy in [False,True]:
    if not i%20 or i<4:print('Placement',i,key,copy,flush=True)
    result=trial(main,world,data,point,copy)
    f.write(json.dumps([key,turn,copy,point,*result],separators=(',',':'))+'\n')
   if not i%4:f.flush()
if __name__=='__main__':
 from play_checks import Master
 record(vrt.read('analysis/game/content/world/creator.vrt'),Path('analysis/cad'),Master)
