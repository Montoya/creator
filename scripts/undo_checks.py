"""Run native Select, Unlink and LegoUndo as called by SCL 889 and 1038."""
from fixtures import compressed_reference
from play_checks import Master
from native_checks import base
from pathlib import Path
import json,random,vrt

class Editing(Master):
 track_history=True

 def selected(self):
  n=self.get(base+0x1bc78,'I')[0]
  p=self.get(base+0x1bc80,'I')[0]
  return list(self.get(p,str(n)+'I')) if n else []

 def do(self,cmd):
  self.cad(0x192f0,cmd)
  return self.return_value

 def choose(self,oid,mode,ctrl):
  self.cad(0x3ce0,oid)
  options=mode|((0x1000 if self.return_value else 0x800) if ctrl else 0)
  self.do(3)
  self.cad(0x3c30,oid,options)
  self.do(4)
  return [self.name(oid),mode,ctrl,options]

def trial(main,key,index):
 vm=Editing(main)
 if key!='start':
  vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'),key.startswith('models/'))
 vm.cad(0x3610,40,32,16,821,1123)
 vm.do(2)
 back={t:s for s,t in vm.remap.items()}
 ids=[back.get(label,label) for label,*_ in vm.records() if label not in (0,302,1023)]
 ids=[k for k in ids if vm.get(vm.lookup[k][0]+58,'H')[0]&0x4007==2]
 frames=[]
 if not ids:return frames
 rng=random.Random(500+index)
 def save(cmd):
  vm.cad(0x3d60)
  root=vm.return_value
  if root and vm.get(vm.lookup[root][0]+58,'H')[0]&7==4:
   order=list(map(vm.name,vm.children(root)))
  else:order=[vm.name(root)]if root else []
  frames.append([cmd,list(map(vm.name,vm.selected())),order])
 for j in range(4):
  for i in range(12):
   active=vm.selected()
   pool=active if active and i%4==3 else ids
   who=rng.choice(pool)
   save(vm.choose(who,(i+j*2)%7,i%5!=0))
  for action in [0]*9+[1]*6+[0]*4+[1]*9:
   save([action,vm.do(action)])
 # SCL 913 passes the assembled parent to dup, then clears the
 # selection and selects the new parent in mode 7. Reselect the same
 # parent so we can compare its children without remapping their IDs.
 for i in range(12):
  save(vm.choose(rng.choice(ids),(i+index)%7,i%4!=0))
  root=vm.return_value
  if root:
   vm.do(3)
   vm.cad(0x3c30,0,0x2000)
   vm.cad(0x3c30,root,7)
   vm.do(4)
   save(['parent',7])
 return frames

def record(out):
 main=vrt.read('analysis/game/content/world/creator.vrt')
 keys=['start']+[f'world/world_{i:03d}'for i in range(10)]
 keys+=['models/'+p.stem for p in sorted(Path('analysis/game/content/models').glob('*.lca'))]
 with compressed_reference(out/'undo.json.gz')as f:
  for i,key in enumerate(keys):
   print('Editing',i,key,flush=True)
   frames=trial(main,key,i)
   f.write(json.dumps([key,frames],separators=(',',':'))+'\n')
   f.flush()

if __name__=='__main__':record(Path('analysis/cad'))
