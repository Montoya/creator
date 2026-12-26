"""Collect Select and NewCol results on the real multipart CAD contact graph."""
from fixtures import compressed_reference
import json,vrt
from pathlib import Path
from play_checks import Master
from native_checks import base

def scene(main,key):
 vm=Master(main)
 if key!='start':
  data=vrt.read('analysis/game/content/'+key+'.lca')
  vm.load_world(data,key.startswith('models/'))
 vm.cad(0x3610,40,32,16,821,1123)
 nodes=list(vm.records())
 reverse={j:i for i,j in vm.remap.items()}
 trials=[]
 for item in nodes:
  label=item[0]
  if not label or label==302:continue
  id=reverse.get(label,label)
  head=vm.lookup[id][0]
  if vm.get(head+58,'H')[0]&7!=2:continue
  cases=[]
  for mode in range(7):
   vm.cad(0x4520,id,mode)
   mask=vm.return_value
   vm.cad(0x3c30,id,mode)
   n=vm.get(base+0x1bc78,'I')[0]
   p=vm.get(base+0x1bc80,'I')[0]
   ordered=[vm.name(o)for o in vm.get(p,str(2*n)+'H')[::2]]if n else []
   cases.append([mask,ordered])
  trials.append([label,cases])
 return [key,nodes,trials]

def record(main,out):
 keys=['start']+[f'world/world_{i:03d}'for i in range(10)]
 keys+=['models/'+p.stem for p in sorted(Path('analysis/game/content/models').glob('*.lca'))]
 target=out/'selection.json.gz'
 with compressed_reference(target) as f:
  for i,key in enumerate(keys):
   result=scene(main,key)
   print('Select',i,key,len(result[1]),len(result[2]),flush=True)
   f.write(json.dumps(result,separators=(',',':'))+'\n')
   f.flush()
if __name__=='__main__':
 record(vrt.read('analysis/game/content/world/creator.vrt'),Path('analysis/cad'))
