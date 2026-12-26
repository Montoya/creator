"""Sample the supplied SHP terrain directly with the SS3D offset opcode."""
from pathlib import Path
import json,random
import vrt
from road_checks import fields,read,write
from scl_checks import Interpreter,markers
from native_checks import table

def terrain_shapes():
 for file in ['world/world_001','world/world_006','world/world_007','world/world_008','world/world_009','myworlds/u0001-target']:
  b=vrt.read('analysis/game/content/'+file+'.lca')
  data=vrt.section(b,'SHP')
  shapes=list(vrt.records(data))
  nodes=vrt.objects(vrt.section(b,'WLD'))
  for p,(node,c,_,attr)in nodes.items():
   if not c or not node['flags'][0]&0x4000:continue
   sample,_,_,_=nodes[p+c]
   if sample['shape']<0:continue
   offset,t=shapes[sample['shape']+1]
   if len(t[0])<970:continue
   assert len(t[0])<0x4000
   yield file,sample,data[offset:offset+4+len(t[0])]

def record(out):
 vm=Interpreter(vrt.read('analysis/game/content/world/creator.vrt'))
 vm.world()
 vm.set(markers+1,'b',1)
 vm.set(0x4b41b4,'I',0x880000)
 vm.set(0x880000,'I',0x881000)
 def run(oid):
  vm.set(0x54f890,'h',oid)
  vm.run(vm.lookup[oid][6]+4)
 rng=random.Random(983)
 height=fields(vm,983)
 land=fields(vm,971)
 select=fields(vm,979)
 result=[]
 for key,sample,data in terrain_shapes():
  w,h,d=sample['size']
  tile=vm.obj(3,[2000000,0,2000000],[w,h,d])
  vm.set(tile+54,'h',0)
  vm.cpu.mem_write(0x881000,data)
  spots=[]
  for i in range(160):
   x,z=(rng.randrange(-20,n+25)for n in (w,d))
   if i<25:x,z=[0,w,w-1,1,-1][i%5],[0,d,d-1,1,-1][i//5]
   if 25<=i<55:x,z=(i%10)*(w//10),(i//10)*(d//10)
   write(vm,height,[3,2000000+x,2000000+z])
   run(983)
   y=vm.get(*height[3])[0]
   spots.append([x,z,y])
  times=[]
  for i in range(40):
   dims=[rng.randint(1,10)*80,256,rng.randint(1,15)*80]
   pivot=[rng.randrange(n)for n in dims]
   pos=[2000000+rng.randrange(w),0,2000000+rng.randrange(d)]
   turn=rng.randint(-32768,32767)
   body=vm.obj(2,pos,dims,[0,turn,0],pivot)
   vm.set(body,'HH',0,68)
   vm.set(body+20,'IH',table+2*128,4)
   # 42EF39 permits movement of a vehicle with the dynamic flag.
   vm.set(body+58,'I',0x20000006)
   vm.set(table+2*128+32,'HH',3,30)
   direction=i%2
   part=(i//2)%4
   hitch=rng.randrange(dims[0 if part&1 else 2]//2)
   write(vm,land,[2,3,hitch])
   vm.set(*land[6],part)
   vm.set(*land[9],direction)
   run(971)
   result_pose=[vm.get(body+42,'i')[0],*vm.get(table+2*128+36,'3h')]
   times.append([[dims,pivot,pos,turn,direction,part,hitch],result_pose])
  result.append([[key,sample['id']],spots,times])
  if len(result)==1:print(key,sample['id'],'first heights',spots[51:54],flush=True)
 (out/'ground-reference.json').write_text(json.dumps(result,separators=(',',':')))
 print(len(result),'terrain tiles,',sum(len(a)for _,a,_ in result),'heights and',sum(len(b)for _,_,b in result),'vehicle poses',flush=True)
if __name__=='__main__':record(Path('analysis/cad'))
