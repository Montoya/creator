"""Replay multi-part Build commands against SCL 911 and 941."""
from fixtures import compressed_reference
import json,vrt
from native_checks import base
from road_checks import fields
from scl_checks import markers,counters

def load_selection(main,world,path,row,ids):
 vm=world(main)
 vm.load_world(vrt.read(path))
 vm.cad(0x3610,40,32,16,821,1123)
 vm.cad(0x42c0,*(vm.get(*vm.prop(953,k))[0]for k in ('Minimum X','Minimum Z','Maximum X','Maximum Z')))
 # Click the last piece first. Selection appends the old list to
 # the new traversal when Ctrl is held.
 for i,k in enumerate(reversed(ids)):vm.cad(0x3c30,k,0x800 if i else 0)
 vm.cad(0x3d60)
 oid=vm.return_value
 assert oid and (oid==ids[0] or oid in vm.groups),(row,ids,oid)
 return vm,oid

def sample(main,world,path,row,ids):
 vm,oid=load_selection(main,world,path,row,ids)
 head=vm.lookup[oid][0]
 def vec(p,offset):return vm.get(p+offset,'3i')
 def capture():return [vec(head,38),vec(head,26)]
 def bodies():
  result=[]
  for id in ids:
   p=vm.lookup[id][0]
   pos=vec(p,38)
   if oid!=id:
    assert vm.get(p+16,'I')[0]==head,(row,id,oid)
    pos=[a+b for a,b in zip(pos,vec(head,38))]
   result.append([pos,vec(p,26)])
  return result
 start=capture()
 print('Build',path.stem,row,len(ids),oid,start,flush=True)
 vm.controls()
 vm.bind_intersection()
 vm.test_id=0
 for code,offset in [(1031,0x3b90),(1035,0x3d20),(1037,0xd5c0),(1045,0x3d90)]:
  vm.set(0x50e8b0+4*(code-1024),'I',base+offset)
 vm.func(1026,2,lambda *_:None)
 vm.func(1053,1,lambda *_:0)
 vm.set(markers+1,'b',0)
 vm.set(counters+4,'i',40)
 vm.set(*fields(vm,889)[0],oid)
 vm.set(*fields(vm,913)[21],0)
 vm.set(0x4fc5b0,'II',0,2000)
 vm.clock=2000
 vm.channel=0
 vm.sounds=[]
 def run(script):
  vm.set(0x54f890,'H',script)
  vm.run(vm.lookup[script][6]+4)
 run(911)
 commands=[]
 for i,arrow in enumerate([0,0,0,0,5,0,1,2,3,0,4,6,7,8,9,0,10,1,0,5,3,10,0]):
  yaw=[0,0,0,0,0,-8192,16384,0,-8192][i%9]
  vm.set(vm.lookup[1024][3]+6,'h',yaw)
  frames=[]
  for tick in range(16 if arrow else 1):
   vm.clock+=40 if arrow else 160
   vm.sounds=[]
   vm.set(markers+11,'b',arrow if tick<=10 else 0)
   run(941 if arrow else 911)
   frames.append([*capture(),bodies()if not arrow or tick==15 else None,vm.sounds])
  commands.append([arrow,yaw,frames])
 return [row,start,commands]

def record(main,out,world):
 folder=out/'manipulate'
 cases=json.loads((folder/'cases.json').read_bytes())
 target=out/'manipulate.json.gz'
 with compressed_reference(target) as f:
  for i,(row,ids)in enumerate(cases):
   value=sample(main,world,folder/f'{i}.lca',row,ids)
   f.write(json.dumps(value,separators=(',',':'))+'\n')
   if i%4==0:f.flush()
