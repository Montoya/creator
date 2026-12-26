"""Trace Select, LegoMode(3), and BuildIns on native multipart models."""
from fixtures import compressed_reference
import json,random,vrt
from pathlib import Path
from play_checks import Master
from native_checks import base

def steps(vm):
 n,_,ptr=vm.get(base+0x1bc78,'3I')
 ids=vm.get(ptr,f'{n}I')
 vm.cad(0x3720,3)
 ptr,m=vm.get(base+0x1bc84,'2I')
 assert n==m,(n,m)
 seq=vm.get(ptr,f'{m}I')
 assert sorted(ids)==sorted(i&32767 for i in seq)
 vm.cad(0x3fc0,-1)
 count=vm.return_value
 stages=[[]]
 for i in reversed(seq):
  stages[-1].append(vm.name(i&32767))
  if not i&0x8000:stages.append([])
 assert len(stages)==count+1 and not stages[-1]
 stages.pop()
 show=count//2
 vm.cad(0x3fc0,show)
 visible={vm.name(i)for i in ids if not vm.get(vm.lookup[i][0]+62,'I')[0]&0x80000000}
 assert visible=={i for group in stages[:show]for i in group}
 vm.cad(0x3720,0)
 return [[vm.name(i) for i in ids],stages]

def trial(main,key):
 vm=Master(main)
 if key!='start':
  data=vrt.read('analysis/game/content/'+key+'.lca')
  vm.load_world(data,key.startswith('models/'))
 vm.cad(0x3610,40,32,16,821,1123)
 ids=[]
 reverse={j:i for i,j in vm.remap.items()}
 for item in vm.records():
  label=item[0]
  if not label or label==302:continue
  oid=reverse.get(label,label)
  # System object #1023 is marked "not saved", outside the editable group.
  if oid==1023:continue
  if vm.get(vm.lookup[oid][0]+58,'H')[0]&7==2:ids.append(oid)
 rng=random.Random(1998)
 rng.shuffle(ids)
 cases=[]
 seen=set()
 for idx,oid in enumerate(ids[:min(len(ids),24)]):
  for mode in ([5,1,2,3,4,6]if idx<4 else[5]):
   vm.cad(0x3c30,oid,mode)
   n,_,ptr=vm.get(base+0x1bc78,'3I')
   chosen=vm.get(ptr,f'{n}I')
   if chosen in seen or n<2:continue
   seen.add(chosen)
   cases.append([vm.name(oid),mode,*steps(vm)])
 if ids:
  # Repeated Ctrl-picks populate the group in reverse insertion order.
  for j,oid in enumerate(ids):vm.cad(0x3c30,oid,0x800 if j else 0)
  # Empty worlds contain only background scenery. Select ignores it.
  if vm.get(base+0x1bc78,'I')[0]:cases.append([0,0,*steps(vm)])
 return cases

def record(main,out):
 keys=['start']+[f'world/world_{i:03d}'for i in range(10)]
 keys+=['models/'+p.stem for p in sorted(Path('analysis/game/content/models').glob('*.lca'))]
 target=out/'steps.json.gz'
 with compressed_reference(target) as f:
  for key in keys:
   cases=trial(main,key)
   print('Steps',key,len(cases),sum(len(c[-1])for c in cases),flush=True)
   f.write(json.dumps([key,cases],separators=(',',':'))+'\n')
   f.flush()

if __name__=='__main__':
 record(vrt.read('analysis/game/content/world/creator.vrt'),Path('analysis/cad'))
