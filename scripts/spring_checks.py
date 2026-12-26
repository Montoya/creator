"""Record spring animation with the original SCL interpreter and GRMIX."""
from pathlib import Path
import json,random
from model_checks import Model,world
from scl_checks import Interpreter
import vrt

def sample():
 r=Model()
 vm=Interpreter(r.main)
 vm.world()
 rng=random.Random(3430)
 for key,oid in [('action/900_catapult',10),('transport/16020718_fork-lift',9),('models/6330-forklift truck',2047)]:
  size=r.load(key)
  w=vrt.section(vrt.read('analysis/game/content/'+key+'.lca'),'WLD')
  vm.map_objects(0x850000,w)
  vm.set(0x54f890,'H',oid)
  addr=r.objects[oid][0]
  y=r.get(addr+42,'i')[0]
  height=r.get(addr+30,'i')[0]
  for k in range(36):
   yaw=[0,16384,-16384,-32768][k]if k<4 else rng.randrange(-32768,32768)
   pitch=rng.randrange(-2000,8200)
   angles=[0,yaw,0,pitch,0,0]
   vm.set(vm.lookup[1024][3]+6,'h',(-yaw+32768)%65536-32768)
   vm.set(0x58bb34,'hh',pitch,0)
   vm.run(vm.lookup[oid][6]+4)
   actual=vm.get(vm.lookup[oid][3]+6,'h')[0]
   assert actual==(-yaw+32768)%65536-32768,(actual,yaw,k)
   dy=-rng.randrange(1,280)if k>=16 else 0
   # The height after the first mouse movement is iysize + iypos
   # minus the current position. These objects omit property 21.
   actual_height=height-dy if k<24 else height-y-dy
   r.set(addr+42,'i',y+dy)
   r.set(addr+30,'i',actual_height)
   r.set(r.objects[oid][3]+6,'h',actual)
   r.original=bytes(r.cpu.mem_read(world,len(w)))
   eye=[2000000,512,2000000]
   r.positions=False
   view=r.camera(193,161,eye,angles,True)
   d=round(max(size)*rng.uniform(1.18,2.1))
   pos=[v+round(d*view[4*j+2])-size[j]//2 for j,v in enumerate(eye)]
   args=[193,161,eye,angles,pos]
   yield [key,args,*r.frame(*args),[oid,dy,actual_height,actual]]

def record(out):
 rows=list(sample())
 (out/'driver-springs.json').write_text(json.dumps(rows,separators=(',',':'),allow_nan=False))
 print(len(rows),'SCL spring poses and GRMIX renderings',flush=True)

if __name__=='__main__':record(Path('analysis/cad'))
