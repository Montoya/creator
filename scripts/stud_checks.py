"""Capture the original StudInit pool and the complete UpdateStuds walk."""
import json,math,base64,struct,zlib
from model_checks import Model,head
from native_checks import stack as hit_stack
from scene_checks import api as driver_api
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP
from native_checks import base
import vrt

api=0x4dab50
console=0x58bae0
def settings(vm):
 vm.load(951)
 vm.set(0x54f890,'H',951)
 vm.func(379,0,lambda:0)
 vm.func(744,1,lambda _:1)
 vm.func(1027,3,lambda *_:0)
 vm.func(1028,1,lambda _:None)
 vm.func(153,0,lambda:0xa72004,97)
 speeds=[]
 for speed in range(101):
  vm.set(*vm.prop(951,'SPEED'),speed)
  vm.run()
  mode=vm.get(vm.fields[5][1],'h')[0]
  detail=vm.get(0xa72004,'h')[0]
  levels=vm.get(vm.fields[2][1]+2,'4i')
  speeds.append([speed,mode,detail,levels])
 print('Stud display',speeds[::25],flush=True)
 return speeds

def targets(vm):
 surfaces=vm.surfaces()
 candidates=[]
 for oid,parent,colour,x,y,z,w,h,d,*_ in vm.records():
  if oid==302 or not oid or not surfaces.get(oid,[0,[]])[1]:continue
  if not 1987850<x<2024150 or not 1995850<z<2032150:continue
  candidates.append((x+w//2-2000000,y+h,z+d//2-2000000))
 if not candidates:candidates=[(5600,0,11000),(2000,0,9000)]
 count=min(len(candidates),10)
 result=[]
 for n in range(count):
  x,y,z=candidates[n*len(candidates)//count]
  yaw=(n*15791+2199)%65536-32768
  pitch=(7714,11703,9700,6210)[n%4]
  angle=math.pi/32768
  radius=(590,824,1050,246,1115)[n%5]
  dx=round(radius*math.cos(angle*pitch)*math.sin(angle*yaw))
  dz=round(radius*math.cos(angle*pitch)*math.cos(angle*yaw))
  result.append((x+dx,y+round(radius*math.sin(angle*pitch)),z-dz,yaw,pitch))
 return result

def picks(renderer,records,assigned):
 # Click the middle of visible stud faces, their edges and a few
 # background points. Keep GRMIX's scratch values between clicks.
 points=[]
 def walk(items):
  for oid,flags,count,children,packed in items:
   if oid in assigned and count:
    raw=zlib.decompress(base64.b64decode(packed))
    n=struct.unpack_from('<H',raw,10)[0]&32767
    xy=[struct.unpack_from('<hh',raw,12+20*i)for i in range(n)]
    if xy:
     points.append(tuple(sum(axis)//len(axis)for axis in zip(*xy)))
     points.append(xy[0])
   walk(children)
 walk(records)
 points=points[::max(1,len(points)//16)][:18]
 points.extend([(122,91),(126,133),(52,144)])
 listing=renderer.get(head+18,'I')[0]
 renderer.cpu.mem_write(hit_stack-4096,bytes(4096))
 results=[]
 for x,y in points:
  renderer.set(head+0x500,'IhhH',listing,x,y,65535)
  p=renderer.execute(0x7200,head+0x500)
  oid,face=renderer.get(p,'HH')
  results.append([x,y,oid,face,assigned.get(oid)])
 return results

def init_pool(vm):
 vm.cad(0x3610,40,32,16,821,1123)
 p=vm.alloc(256)
 vm.set(p,'9H',23,22,19,17,21,20,18,16,15)
 vm.set(p+32,'4i',100,367,600,1067)
 vm.intercept(base+0x13d0,lambda:{0x43:p+32,0x46:p}[vm.arg(0)])
 vm.cad(0x17700,4)
 count=vm.get(base+0x3b9dc,'I')[0]
 print('Original stud pool',count,flush=True)
 handles=vm.get(vm.get(base+0x3b9d4,'I')[0],str(count)+'H')
 levels=vm.get(vm.get(base+0x3b9d0,'I')[0],'9H')
 vm.set(api+0x194,'I',console)
 vm.set(api+0x414,'I',0xa72004)
 # These cameras are absolute. Skip the console's attached-lens query.
 vm.cpu.hook_add(UC_HOOK_CODE,lambda cpu,*args:cpu.reg_write(UC_X86_REG_EIP,base+0xe7bb),begin=base+0xe751,end=base+0xe751)
 return p,handles,levels

def studs(vm,renderer,frames,key,speeds):
 p,handles,levels=init_pool(vm)
 samples=[]
 cameras=[(4000,500,6000,0,7500),(5610,810,15030,0,7000),(6200,750,20850,0,5500),(6750,3100,13000,2200,8400),(3480,620,14650,25860,5500),
  (2710,545,14039,-6347,3800),(3352,635,13935,0,4560),(5355,640,15840,-21938,6900),(6040,955,21300,-7208,7500),(6416,1744,21907,12916,9555),
  (5700,610,14910,-5950,4100),(6290,3705,13225,-8120,8940),(6170,852,20994,-3600,6520),(3810,1064,6140,0,14480)]
 if key!='start':cameras=targets(vm)
 else:cameras.extend([(5580,498,15680,0,8200),(5500,440,15810,5000,6500),(3000,1350,3500,10240,15928)])
 for speed in ([50,0]if key=='start'else[0]):
  _,mode,detail,thresholds=speeds[speed]
  vm.set(0xa72004,'h',detail)
  if not speed:
   vm.set(p+32,'4i',*thresholds)
   vm.cad(0x17700,4)
  vm.cad(0x17960,mode)
  for x,y,z,yaw,pitch in cameras:
   eye=[2000000+x,y,2000000+z]
   vm.set(console,'8H',121,90,122,91,0,243,0,181)
   vm.set(console+0x30,'3H',268435456//(121*16384//90),16384,8192)
   vm.set(console+0x42,'3i6h',*eye,0,yaw,0,pitch,0,0)
   vm.set(vm.lookup[302][0]+38,'3i',(eye[0]-2000)//80*80,0,(eye[2]-2000)//80*80)
   vm.cad(0x17a50)
   used=vm.get(base+0x3b9e8,'I')[0]
   rows=[]
   for oid in handles[:used]:
    obj=vm.lookup[oid]
    q=obj[0]
    parent=vm.get(q+16,'I')[0]
    target=vm.get(parent+6,'H')[0]
    level=levels.index(vm.get(q+54,'H')[0])
    texture=vm.get(obj[32]+12,'H')[0] if 32 in obj else -1
    orientation=vm.get(obj[7]+8,'H')[0] if 7 in obj else 0
    rows.append([oid,vm.name(target),level,*vm.get(q+26,'6i'),texture,orientation])
   samples.append([mode,eye,yaw,pitch,rows])
   renderer.load_data(*vm.export_scene())
   angles=[0,yaw,0,pitch,0,0]
   args=[244,182,eye,angles,[0,0,0]]
   renderer.set(renderer.get(driver_api+0x414,'I')[0],'h',detail)
   rendered=renderer.frame(*args)
   table=vm.get(base+0x3b9d8,'I')[0]
   assigned={oid:vm.name(body)for i in range(used)for oid,body in [vm.get(table+4*i,'HH')]}
   frames.append([key,args,*rendered,None,None,None,picks(renderer,rendered[0],assigned)])
 print('Studs',key,len(samples),'cameras',sum(len(s[-1])for s in samples),'objects',flush=True)
 return handles,samples

def record(out,vm):
 frames=[]
 speeds=settings(vm)
 renderer=Model()
 handles,samples=studs(vm,renderer,frames,'start',speeds)
 for i in range(10):
  key=f'world/world_{i:03d}'
  model=type(vm)(vm.main)
  model.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
  stock,cases=studs(model,renderer,frames,key,speeds)
  assert stock==handles
  samples.extend(cases)
 result={'speeds':speeds,'pool':handles,'samples':samples}
 (out/'driver-studs.json').write_text(json.dumps(frames,separators=(',',':')))
 (out/'stud-reference.json').write_text(json.dumps(result,separators=(',',':')))
