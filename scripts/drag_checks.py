"""Compare controller 913 with repeatable Mouse3D input in saved worlds."""
from pathlib import Path
from fixtures import compressed_reference
import json,random
from play_checks import Master
from road_checks import fields,read,write
from scl_checks import markers,counters
from native_checks import base
from manipulate_checks import load_selection
import vrt

loops=[('dragPlane',5051,5505),('dragHeight',5629,5977),('dragFree',7192,7981)]

def replay(main,path,row,ids):
 vm,oid=load_selection(main,Master,path,row,ids)
 vm.controls()
 vm.bind_intersection()
 vm.test_id=0
 vm.set(0x50e8b0+4*13,'I',base+0xd5c0)
 def mouse(mode,obj,x,y,z):
  for i,ptr in enumerate((x,y,z)):
   if mode==3 or (mode==1)==(i==1):vm.set(ptr,'i',point[i])
  if mode==3:vm.set(obj,'H',0)
  return face if mode==3 else 1
 vm.func(1033,5,mouse)
 vm.set(markers+1,'b',0)
 vm.set(counters+4,'i',40)
 vm.set(*fields(vm,889)[0],oid)
 vm.set(*vm.prop(885,'Mouse'),1)
 vm.set(0x54f890,'H',913)
 vm.set(0x4fc5b0,'II',0,2000)
 vm.clock=2000
 vm.channel=0
 program=vm.lookup[913][6]+4
 script=vm.source[913]
 header=4+int.from_bytes(script[2:4],'little')
 start=vm.lookup[oid][0]+38
 pos=vm.get(start,'3i')
 ext=vm.get(start-12,'3i')
 rng=random.Random(0xc370+int(path.stem))
 commands=[]
 for name,first,last in loops:
  # Preserve the original variable descriptors, branches and calls
  # inside one loop iteration. Do not include surrounding UI actions.
  vm.cpu.mem_write(program,script[:header]+script[249:276]+script[first:last]+bytes([0,0,0,0]))
  locals=fields(vm,913)
  vm.set(start,'3i',*pos)
  grab=[pos[i]+s//2 for i,s in enumerate(ext)]
  write(vm,locals[7:13],[*grab,*pos])
  vm.set(*locals[30],0)
  frames=[]
  for i in range(36):
   face=(i%7)+1
   if name=='dragPlane':
    point=[grab[0]+rng.randint(-245,245),grab[1],grab[2]+rng.randint(-231,210)]
   elif name=='dragHeight':
    point=[grab[0],rng.randint(-108,368),grab[2]]
   else:
    point=[pos[0]+rng.randint(-233,495),rng.randint(-50,370),pos[2]+rng.randint(-158,486)]
   vm.clock+=40
   vm.sounds=[]
   vm.hits.clear()
   resume=vm.run(program)
   if resume:assert not vm.run(program)
   frames.append([face,point,vm.get(start,'3i'),read(vm,locals[7:13]),vm.sounds,vm.hits.copy()])
  commands.append([name,grab,frames])
 return [row,len(ids),commands]

def record(main,out):
 folder=out/'manipulate'
 cases=json.loads((folder/'cases.json').read_bytes())
 target=out/'drag.json.gz'
 with compressed_reference(target) as f:
  for i,(row,ids)in enumerate(cases):
   value=replay(main,folder/f'{i}.lca',row,ids)
   f.write(json.dumps(value,separators=(',',':'))+'\n')
   if not i%4:
    print('Drag',i,row,value[2][0][2][0][2],flush=True)
    f.flush()

if __name__=='__main__':
 record(vrt.read('analysis/game/content/world/creator.vrt'),Path('analysis/cad'))
