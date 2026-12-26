"""Replay Shift-link selection, preview, placement and rejection in SCL 955."""
from pathlib import Path
from fixtures import compressed_reference
import json
from play_checks import Master
from native_checks import base
from road_checks import fields,read
from scl_checks import markers,counters
from manipulate_checks import load_selection
import vrt

def sample(main,path,row,ids):
 vm,oid=load_selection(main,Master,path,row,ids)
 vm.controls()
 vm.bind_intersection()
 vm.test_id=0
 for code,offset in [(1035,0x3d20),(1037,0xd5c0),(1039,0x3ce0),(1045,0x3d90),(1047,0x3e00)]:
  vm.set(0x50e8b0+4*(code-1024),'I',base+offset)
 def pointer(mode,obj,x,y,z):
  assert mode==3
  geom,face,point,pressed=command
  vm.set(obj,'H',geom)
  for p,n in zip((x,y,z),point):vm.set(p,'i',n)
  return face
 vm.func(1033,5,pointer)
 vm.func(1040,0,lambda:int(command[3]))
 vm.func(478,0,lambda:0)
 vm.func(1053,1,lambda *_:0)
 vm.set(markers+1,'b',4)
 vm.set(counters+4,'i',40)
 vm.set(*fields(vm,889)[0],oid)
 vm.set(0x54f890,'H',955)
 vm.set(0x4fc5b0,'II',0,2000)
 vm.clock=2000
 vm.channel=0
 variables=fields(vm,955)
 heap=vm.lookup[oid][0]
 start=vm.get(heap+38,'3i')
 count=vm.get(base+0x1bc78,'I')[0]
 array=vm.get(base+0x1bc80,'I')[0]
 selected=vm.get(array,str(count*2)+'H')[::2]
 def pose(ref):
  p=vm.lookup[ref][0]
  parent=vm.get(p+16,'I')[0]
  return [vm.get(parent+6,'H')[0]if parent else -1,vm.get(p+38,'3i'),vm.get(p+26,'3i')]
 def absolute(ref):
  p=vm.lookup[ref][0]
  corner=[0,0,0]
  while p and vm.get(p+6,'H')[0]:
   corner=[a+b for a,b in zip(corner,vm.get(p+38,'3i'))]
   p=vm.get(p+16,'I')[0]
  return corner
 frames=[]
 def run(id=0,face=0,point=(0,0,0),pressed=False):
  nonlocal command
  command=(id,face,point,pressed)
  vm.clock+=40
  vm.sounds=[]
  vm.hits.clear()
  vm.run(vm.lookup[955][6]+4)
  local=read(vm,variables)
  colour=vm.cpu.mem_read(vm.lookup[962][7]+4,16).hex()
  frames.append([command,local,pose(956),pose(962),colour,vm.get(heap+38,'3i'),vm.sounds,vm.hits.copy()])
 command=None
 run()
 for ref in dict.fromkeys([selected[0],selected[len(selected)//2],selected[-1]]):
  pos=absolute(ref)
  size=vm.get(vm.lookup[ref][0]+26,'3i')
  for f in (1,6):
   pt=[pos[0]+(40 if f==1 else size[0]-40),pos[1]+(size[1] if f==6 else 0),pos[2]+size[2]//2]
   run(ref,f,pt)
   run(ref,f,pt,True)
   run()
   for y in [0,32,96,192,288]:
    x=start[0]+(40 if y<=96 else -80)
    run(0,6,[x,y,start[2]+40])
    run(0,1,[x,y,start[2]+40])
 for face,x,y,z in [(6,40,0,40),(1,80,96,0),(6,720,96,640),(6,800,0,800),(6,0,0,0)]:
  p=[start[0]+x,y,start[2]+z]
  run(0,face,p)
  run(0,face,p,True)
  run()
 return [row,ids,selected,frames]

def record(main,out):
 folder=out/'manipulate'
 cases=json.loads((folder/'cases.json').read_bytes())
 target=out/'pin.json.gz'
 with compressed_reference(target) as f:
  for i,(row,ids)in enumerate(cases):
   value=sample(main,folder/f'{i}.lca',row,ids)
   f.write(json.dumps(value,separators=(',',':'))+'\n')
   if not i%4:
    print('Link',i,row,len(value[-1]),value[2][:8],value[-1][0][2],flush=True)
    f.flush()

if __name__=='__main__':
 record(vrt.read('analysis/game/content/world/creator.vrt'),Path('analysis/cad'))
