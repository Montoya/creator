"""Check clearance, rejected connections and valid contact in actual assemblies."""
from fixtures import compressed_reference
import json,random,vrt
from pathlib import Path
from play_checks import Master
from native_checks import base

def poses(index,w,h,d):
 # Traverse boundaries from both sides. Include vertical and diagonal
 # offsets such as the intermediate tests during a quarter turn.
 rng=random.Random(3800+index)
 for y in sorted(set([0,1,32,h//2,h-32,h-1,h,h+1,h+32,h+96,h+128])):
  yield 0,y,0
  yield 40,y,40
 for x,z in [(w,0),(-w,0),(0,-d),(0,d)]:
  for edge in range(-2,3):
   yield x+edge if x else 0,0,z+edge if z else 0
 for j in range(52):
  x,z=rng.randint(-w,w),rng.randint(-d,d)
  y=rng.choice([0,32,max(h-32,0),h,h+32,h+96,rng.randint(0,h+2)])
  if j%2:x,z=x//40*40,z//40*40
  yield x,y,z

def sample(main,index,path):
 vm=Master(main)
 vm.load_world(vrt.read(path))
 vm.cad(0x3610,40,32,16,821,1123)
 vm.cad(0x42c0,*(vm.get(*vm.prop(953,k))[0]for k in ('Minimum X','Minimum Z','Maximum X','Maximum Z')))
 vm.cad(0x3c30,4097,7)
 vm.cad(0x3d60)
 oid=vm.return_value
 assert oid==4097,(index,oid)
 p=vm.lookup[oid][0]
 result=[]
 cache=base+0x1bd30
 for x,y,z in poses(index,*vm.get(p+26,'3i')):
  vm.set(p+38,'3i',2006400+x,y,2011200+z)
  # 10013390 first tests ten recent collisions, skipping the outer
  # bounds on a hit. Record the continuous trace and a fresh trial.
  vm.cad(0x13840,oid)
  warm=vm.return_value
  memory=bytes(vm.cpu.mem_read(cache,72))
  warm_id=vm.get(cache+66,'H')[0] if warm>0 else 0
  vm.cpu.mem_write(cache,bytes(72))
  vm.cad(0x13840,oid)
  hit=vm.return_value
  first_id=vm.get(cache+66,'H')[0] if hit>0 else 0
  vm.cpu.mem_write(cache,memory)
  vm.cad(0x3d20,1)
  link=vm.return_value
  floor=joined=None
  if not link:
   # A rejected Link(1) leaves the later members' grid data stale.
   vm.cad(0x3d90)
   floor=vm.return_value
   if not hit:
    vm.cad(0x3d20,2)
    vm.cad(0x3d90)
    joined=vm.return_value
    vm.cad(0x3d60)
    assert vm.return_value==oid,(oid,vm.return_value)
  result.append([x,y,z,hit,link,floor,joined,warm,first_id,warm_id])
 return result

def record(out):
 main=vrt.read('analysis/game/content/world/creator.vrt')
 folder=Path(out)/'placement'
 cases=json.loads((folder/'cases.json').read_bytes())
 target=Path(out)/'clearance.json.gz'
 with compressed_reference(target) as f:
  indices=sorted(range(len(cases)),key=lambda i:not cases[i][0].startswith(('action/110_radar','scenery/')))
  for index in indices:
   key,turn,_=cases[index]
   if index%20==0 or key.startswith('scenery/'):print('Clearance',index,key,turn,flush=True)
   frames=sample(main,index,folder/f'{index}.lca')
   f.write(json.dumps([index,key,turn,frames],separators=(',',':'))+'\n')
   if index%4==0:f.flush()

if __name__=='__main__':record(Path('analysis/cad'))
