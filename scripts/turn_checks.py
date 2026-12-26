"""Exercise the disc's AddBrick, ColBrick and RotBrick without a window."""
from fixtures import compressed_reference
import json,gc
from pathlib import Path
import vrt

def probe(main,world,key):
 data=vrt.read('analysis/game/content/'+key+'.lca')
 model=vrt.objects(vrt.section(data,'WLD'))
 root=model[256][0]
 vm=world(main)
 vm.load_world(data,True)
 reverse={old:new for new,old in vm.remap.items()}
 oid=reverse.get(root['id'],root['id'])
 vm.set(vm.lookup[oid][0]+38,'3i',2006400,0,2011200)
 blocked=vm.blocked_pairs()
 vm.cad(0x3610,40,32,16,821,1123)
 from native_checks import base
 def body(obj):
  index=vm.get(base+0x1bc58,'I')[0]
  return vm.get(index+4*obj,'I')[0]if index else 0
 if not body(oid):vm.cad(0x3a80,oid,0)
 surfaces=vm.surfaces()
 ids={n['id']for n,*_ in model.values()}
 contacts=[[i,v[0],v[3]]for i,v in surfaces.items()if i in ids]
 controls=[]
 for n,*_ in model.values():
  old=n['id']
  p=body(reverse.get(old,old))
  if p:controls.append([old,*vm.get(p+6,'BBII')])
 def snapshot():
  result=[]
  for node,_,_,attrs in model.values():
   id=node['id']
   row=vm.lookup[reverse.get(id,id)]
   head=row[0]
   size=vm.get(head+26,'3i')
   pos=vm.get(head+38,'3i')
   rot,pivot=None,None
   if 3 in row:
    rot=vm.get(row[3]+4,'3h')
    pivot=vm.get(row[3]+18,'3i')
   colors=vm.cpu.mem_read(row[1]+4,len(attrs[1])).hex()if 1 in row else None
   textures=[p[0]for _,p in sorted(vrt.textures(vm.cpu.mem_read(row[32]+4,len(attrs[32]))).items())]if 32 in row else None
   volumes=None
   if 20 in row:
    count=vm.get(row[20]+4,'H')[0]
    volumes=[vm.get(row[20]+6+i*48,'12i') for i in range(count)]
   result.append([id,size,pos,rot,pivot,colors,textures,volumes])
  return result
 result=[]
 for turn in range(5):
  if turn:vm.cad(0x3b90,oid,1)
  result.append(snapshot())
 paints=[]
 for col in [1,18,0,5,15,8,20,6,7,11,14,16,13,9,10,12,2,17,3,19,4]:
  vm.cad(0x3be0,oid,col)
  paints.append([col,vm.return_value,[r[0:1]+r[5:7] for r in snapshot() if r[5]or r[6]]])
 # Replay the sequence used by SCL Rotate with this part selected.
 motion=[]
 vm.cad(0x42c0,*(vm.get(*vm.prop(953,k))[0]for k in ('Minimum X','Minimum Z','Maximum X','Maximum Z')))
 # SCL 913 uses mode 7 for a whole fresh import. Single-selection
 # mode instead singles out the first child of a type 4 kit.
 vm.cad(0x3c30,oid,7)
 count=vm.get(base+0x1bc78,'I')[0]
 address=vm.get(base+0x1bc80,'I')[0]
 selected=[vm.remap.get(k,k)for k in vm.get(address,str(count*2)+'H')[::2]]
 vm.cad(0x3d60)
 sel=vm.return_value
 if sel!=oid:print('Reparented',key,oid,sel,flush=True)
 assert sel!=0
 oid=sel
 for _ in range(4):
  vm.cad(0x3b90,oid,1)
  vm.cad(0xd5c0,oid,0,0,0)
  vm.cad(0x13840,oid)
  hit=vm.return_value
  vm.cad(0x3d20,2)
  motion.append([vm.get(vm.lookup[oid][0]+38,'3i'),hit,vm.return_value])
 return result,controls,paints,contacts,motion,blocked,selected

def record(main,out,world):
 root=Path('analysis/game/content')
 paths=[str(p.relative_to(root).with_suffix(''))for p in sorted(root.glob('*/*.lca'))]
 paths=[k for k in paths if not k.startswith(('world/','myworlds/'))]
 first=['models/msc06','models/6328-police helicopter','models/6332-police helicopter','models/6424-racing finish','models/6554-fire helicopter','action/010_mug','bricks/00020203_l300300','action/040_ladder','bricks/13010418_doorlefttb','minifig/minifig_0','models/6330-forklift truck']
 paths=first+[k for k in paths if k not in first]
 for group in (paths[:len(first)],paths[len(first):]):
  target=out/('turn-sample.json.gz'if group[0]==first[0]else 'turn-reference.json.gz')
  with compressed_reference(target) as f:
   for i,key in enumerate(group):
    if i%20==0 or i<6:print('Turn',i,key,flush=True)
    result=probe(main,world,key)
    f.write(json.dumps([key,*result],separators=(',',':'))+'\n')
    if i%5==0:gc.collect()
