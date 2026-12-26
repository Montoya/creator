"""Run the original Mouse3D traversal over complete WLD scenes."""
from fixtures import compressed_reference
import json,random,vrt
from native_checks import base,stack
from stud_checks import api,console,targets
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP,UC_X86_REG_EAX

def execute(vm,address,*args):
 vm.set(stack,'I'*(1+len(args)),vm.stop,*(v&0xffffffff for v in args))
 cpu=vm.cpu
 cpu.reg_write(UC_X86_REG_ESP,stack)
 cpu.emu_start(address,vm.stop,timeout=30000000)
 assert cpu.reg_read(UC_X86_REG_EIP)==vm.stop,hex(cpu.reg_read(UC_X86_REG_EIP))
 return cpu.reg_read(UC_X86_REG_EAX)&65535

def cursor(vm,*,live=False):
 # Town.prepare has already initialised the DLL and entered LegoMode.
 # Keep the state that LegoInit and LegoMode built for the scene.
 if not live:vm.cad(0x3610,40,32,16,821,1123)
 vm.cad(0x42c0,*(vm.get(*vm.prop(953,k))[0]for k in ('Minimum X','Minimum Z','Maximum X','Maximum Z')))
 vm.set(api+0x194,'I',console)
 vm.set(console,'8H',121,90,122,91,0,243,0,181)
 vm.set(console+0x30,'3H',268435456//(121*16384//90),16384,8192)
 output=vm.alloc(32)
 def pick(x,y,exclude=0):
  vm.set(output,'4i',0,0,0,0)
  face=execute(vm,base+0xd280,x,y,output,output+4,output+8,0,exclude,output+12)
  id=vm.get(output+12,'H')[0]
  return [x,y,face,vm.name(id),vm.get(output,'3i')]
 return pick

def aim(vm,pose):
 x,y,z,yaw,pitch=pose
 eye=[2000000+x,y,2000000+z]
 angles=[0,yaw,0,pitch,0,0]
 vm.set(console+0x42,'3i6h',*eye,*angles)
 vm.set(base+0x1bcb8,'3i',*eye)
 return [eye,angles]

def record(main,out,world,*,edges=False):
 rng=random.Random(0xd280)
 cases=['start']+[f'world/world_{i:03d}'for i in range(10)]
 target=out/('cursor-edges.json.gz' if edges else 'cursor.json.gz')
 with compressed_reference(target) as f:
  for key in cases:
   vm=world(main)
   if key!='start':vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
   pick=cursor(vm)
   # Aim level or slightly up at the four sets of high-rise scenery
   # as well as down at the usual bricks. Some faces are large enough
   # for a single-precision cross product to round an integer area.
   cameras=[(6000,740,14000,yaw,-400)for yaw in (0,16384,-32768,-16384)] if edges else targets(vm)
   if not edges and key=='start':
    cameras=[(4000,500,6000,0,7500),(5610,810,15030,0,7000),(6200,750,20850,0,5500),(6750,3100,13000,2200,8400),(3480,620,14650,25860,5500)]+cameras
   for i,pose in enumerate(cameras):
    eye,angles=aim(vm,pose)
    points=[(122,91)]+[(122+dx,91+dy)for dy in (-24,0,24)for dx in (-48,-24,0,24,48)if dx or dy]
    points.extend((rng.randrange(244),rng.randrange(182))for _ in range(12 if edges else 33))
    shots=[pick(*point)for point in points]
    print('Cursor',key,i,len(shots),sum(bool(r[3])for r in shots),shots[0],flush=True)
    f.write(json.dumps([key,eye,angles,shots],separators=(',',':'))+'\n')
    f.flush()
