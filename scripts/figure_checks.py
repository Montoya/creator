"""Run the supplied minifigure designer scripts against the original CAD heap."""
from fixtures import compressed_reference
import json,gzip,base64
from unicorn import UC_HOOK_CODE
import vrt
from native_checks import base
from road_checks import fields
from scl_checks import markers,counters

def mesh_key(d):
 return tuple(d.get(k) for k in [0,1,2,3,5,8])

def figure(main,world,key,turn,mesh_ids,edits,scene=None,resident=None,click=None,at=None):
 data=main if resident else vrt.read(scene[0]if scene else 'analysis/game/content/'+key+'.lca')
 model=vrt.objects(vrt.section(data,'WLD'))
 vm=world(main)
 if resident:
  # Before #788 first runs, counter 20 still names the root.
  # The three opening drivers run ahead of the UI group.
  start=next(p for p,(n,*_)in model.items() if n['id']==resident)
  # Physical order in CREATOR.VRT is different from traversal order.
  def branch(p):
   yield p,model[p]
   q=model[p][1]
   if not q:return
   child=p+q
   while True:
    yield from branch(child)
    step=model[child][2]
    if not step:break
    child+=step
  model=dict(branch(start))
 else:vm.load_world(data,not scene)
 if scene:
  model={k:v for k,v in model.items() if 4097<=v[0]['id']<4097+len(scene[1])}
 first=next(iter(model.values()))[0]
 shapes=[mesh_ids.get(mesh_key(d),-2)for _,d in list(vrt.records(vm.shape_data))[1:]]
 original={old:new for new,old in vm.remap.items()}
 oid=original.get(first['id'],first['id'])
 pos=vm.lookup[oid][0]+38
 if not scene and not resident:vm.set(pos,'3i',2006400,0,2011200)
 vm.cad(0x3610,40,32,16,821,1123)
 vm.cad(0x42c0,*(vm.get(*vm.prop(953,k))[0]for k in ('Minimum X','Minimum Z','Maximum X','Maximum Z')))
 vm.cad(0x3c30,oid,7)
 vm.cad(0x3d60)
 if not scene and turn:vm.cad(0x3b90,oid,turn)
 vm.controls()
 if resident:
  vm.set(counters+80,'i',0)
  vm.set(*fields(vm,oid)[2],0)
 vm.bind_intersection()
 vm.test_id=0
 queries=[]
 address=base+0x13840
 vm.cpu.hook_add(UC_HOOK_CODE,lambda *_:queries.append(len(vm.hits)),begin=address,end=address)
 if at:
  # Install the observer before the first execution of Intersct.
  # Unicorn translates the block on first use.
  vm.set(pos,'3i',*at)
  vm.cad(0x13840,oid)
  assert not vm.return_value,(key,turn,at,'already blocked')
  assert len(queries)==1
 for code,offset in [(1029,0x3a80),(1032,0x3be0),(1034,0x3c30),(1049,0x4080)]:
  vm.set(0x50e8b0+4*(code-1024),'I',base+offset)
 changed=False
 vm.func(744,1,lambda obj:int(obj==oid and changed))
 vm.set(markers+1,'b',0)
 vm.set(counters+4,'i',40)
 vm.set(*fields(vm,889)[0],oid)
 vm.set(0x4fc5b0,'II',0,2000)
 vm.clock=2000
 vm.sounds=[]
 vm.channel=0
 vm.clicked=False
 def run(owner):
  vm.set(0x54f890,'H',owner)
  vm.run(vm.lookup[owner][6]+4)
 for i in [970,1130,oid]:run(i)
 if resident:vm.set(counters+80,'i',794)
 keys=['HEADGEAR','FACE','BACKPACK','BODY TEXTURE','BODY COLOUR','ARM COLOUR','HIP COLOUR','LEG COLOUR','TYPE','SEATED','RIGHT HAND TOOL','LEFT HAND TOOL']
 keys=[k for k in keys if k in first['props']]
 changed=True
 results=[]
 for edit in edits:
  if click:edit=click(edit,vm.get(*vm.prop(oid,edit))[0])
  for k,v in edit.items():
   if k in keys:vm.set(*vm.prop(oid,k),v)
  vm.clock+=40
  vm.hits.clear()
  queries.clear()
  run(oid)
  nodes=[]
  for n,_,_,attrs in model.values():
   num=n['id']
   row=vm.lookup[original.get(num,num)]
   head=row[0]
   flags=vm.get(head+58,'4H')
   shape=vm.get(head+54,'h')[0]
   label=scene[1][num-4097] if scene else num
   info=[label,vm.get(head+26,'3i'),vm.get(head+38,'3i'),flags[0]&0x1026,flags[1]&1,flags[3]&32768,shapes[shape]if shape>=0 else -1]
   for k in [1,3,20,32]:
    info.append(vm.cpu.mem_read(row[k]+4,len(attrs[k])).hex()if k in attrs else None)
   nodes.append(info)
  props={k:vm.get(*vm.prop(oid,k))[0]for k in keys}
  results.append([edit,props,nodes,[vm.hits[q][1]for q in queries]])
 return results

def shape_ids():
 with gzip.open('public/art/native.bin') as f:t=json.load(f)
 meshes={}
 for i,d in enumerate(t['models']):
  shapes={int(k):base64.b64decode(v)for k,v in d.items()}
  meshes.setdefault(mesh_key(shapes),i)
 return meshes

def opening(main,out,world):
 meshes=shape_ids()
 first=[{'HEADGEAR':26},{'FACE':3},{'BODY TEXTURE':17,'ARM COLOUR':2},
        {'BACKPACK':1},{'LEG COLOUR':3,'HIP COLOUR':3},
        {'RIGHT HAND TOOL':1},{'LEFT HAND TOOL':1}]
 second=[{'SEATED':False},{'HEADGEAR':26},{'BACKPACK':1},
         {'LEFT HAND TOOL':1},{'RIGHT HAND TOOL':1}]
 cases=[first+[{'SEATED':False},{'TYPE':3}],second,
        first+[{'SEATED':False,'TYPE':1},{'SEATED':True,'TYPE':0},{'SEATED':False}]]
 with compressed_reference(out/'figure-opening.json.gz')as f:
  for oid in (2340,2303,2266):
   for edits in cases:
    states=figure(main,world,'start',0,meshes,edits,resident=oid)
    print(oid,[(list(e)[0],len(q),sum(map(bool,q)))for e,props,n,q in states],flush=True)
    f.write(json.dumps([oid,states],separators=(',',':'))+'\n')

def record(main,out,world):
 opening(main,out,world)
 meshes=shape_ids()
 with gzip.open('public/art/library.bin') as f:s=json.load(f)
 heads=s['scl']['programs']['minifigure']['fields'][10][1]
 changes=[{'HEADGEAR':i}for i in range(31)]
 changes.extend({'FACE':i}for i in range(9))
 changes.extend({'BODY TEXTURE':i,'BODY COLOUR':heads[i],'ARM COLOUR':arm}for i,arm in s['outfits']['torsos'])
 changes.extend({'LEG COLOUR':leg,'HIP COLOUR':hip}for leg,hip in s['outfits']['legs'])
 changes.extend({'BACKPACK':i}for i in range(3))
 for attr in ['RIGHT HAND TOOL','LEFT HAND TOOL']:
  changes.extend({attr:i}for i in range(19))
 changes.extend({'TYPE':t,'SEATED':seat}for t,seat in [(0,1),(0,0),(1,0),(0,1),(1,0)])
 directory=out/'designer'
 scenarios=json.loads((directory/'cases.json').read_bytes())
 for group in ['barriers','riders','sample','all']:
  path=out/('figure-'+group+'.json.gz')
  with compressed_reference(path) as f:
   if group=='barriers':
    actions={letter:[{key:v} for v in range(count)]for letter,key,count in [('H','HEADGEAR',31),('B','BACKPACK',3),('R','RIGHT HAND TOOL',19),('L','LEFT HAND TOOL',19)]}
    actions['P']=[{'TYPE':t,'SEATED':s}for t,s in [(0,1),(0,0),(1,0),(2,1),(3,1),(0,0)]]
    for i,(key,q,offset,buttons,ids)in enumerate(scenarios):
     edits=[e for ch in buttons for e in actions[ch]]
     states=figure(main,world,key,0,meshes,edits,(directory/f'{i}.lca',ids))
     print('Blocked',i,key,q,buttons,sum(len(r[3])for r in states),sum(bool(hit)for r in states for hit in r[3]),flush=True)
     f.write(json.dumps([key,-q&3,states,offset],separators=(',',':'))+'\n')
   elif group=='riders':
    for key in ['transport/18031910_trike','transport/18030710_bicycle']:
     for q in range(4):
      print('Designer',key,q,flush=True)
      states=figure(main,world,key,q,meshes,changes[:98])
      f.write(json.dumps([key,q,states],separators=(',',':'))+'\n')
   for i,turn in ([]if group in ('barriers','riders')else [(0,0)]if group=='sample'else [(i,q)for i in [0,17,31,41]for q in range(4)if i or q]):
    key='minifig/minifig_'+str(i)
    print('Designer',key,turn,flush=True)
    states=figure(main,world,key,turn,meshes,changes)
    f.write(json.dumps([key,turn,states],separators=(',',':'))+'\n')

if __name__=='__main__':
 from pathlib import Path
 from play_checks import Master
 opening(vrt.read('analysis/game/content/world/creator.vrt'),Path('analysis/cad'),Master)
