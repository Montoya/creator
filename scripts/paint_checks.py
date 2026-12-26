"""Run SCL 918 against native ColBrick on hand-picked and complete assemblies."""
from fixtures import compressed_reference
import json,vrt
from pathlib import Path
from native_checks import base
from play_checks import Master
from manipulate_checks import load_selection
from road_checks import fields
from scl_checks import markers,counters

def sample(vm,oid):
 vm.controls()
 vm.bind_intersection()
 vm.func(1053,1,lambda *_:0)
 vm.set(0x50e8b0+4*(1032-1024),'I',base+0x3be0)
 vm.set(markers+1,'b',0)
 vm.set(counters+4,'i',350)
 vm.set(*fields(vm,889)[0],oid)
 vm.set(0x4fc5b0,'II',0,2000)
 vm.clock=2000
 vm.channel=0
 vm.sounds=[]
 vm.set(0x54f890,'H',918)
 program=vm.lookup[918][6]+4
 registers=fields(vm,918)
 vm.run(program)
 n,_,p=vm.get(base+0x1bc78,'3I')
 ids=vm.get(p,str(n)+'I')
 table=vm.get(base+0x1bc58,'I')[0]
 addresses=[vm.get(table+4*i,'I')[0]+6 for i in ids]
 def current(col):
  vm.cad(0x3be0,oid,col)
  return vm.return_value
 def colours():
  return [(vm.get(p,'B')[0]>>3)-2 for p in addresses]
 result=[]
 for i in [None]*5+[-1]*3+[1,18,0,5,15,8,20,6,7,11,14,16,13,9,10,12,2,17,3,19,4]+[None,-1]:
  vm.clock+=360
  vm.sounds=[]
  vm.set(*registers[0],i if i!=None and i>=0 else 0)
  vm.set(*registers[1],int(i!=None and i>=0))
  vm.set(*registers[3],-1 if i==-1 else 1)
  mask,first=current(-2),current(-1)
  vm.run(program)
  result.append([i,mask,first,colours(),vm.sounds])
 return [[vm.name(i) for i in ids],result]

def record(main,out):
 folder=out/'manipulate'
 cases=json.loads((folder/'cases.json').read_bytes())
 root=Path('analysis/game/content')
 keys=[str(p.relative_to(root).with_suffix(''))for p in sorted(root.glob('*/*.lca')) if p.parent.name not in ('world','myworlds')]
 target=out/'paint.json.gz'
 with compressed_reference(target) as f:
  for i in range(len(cases)+len(keys)):
   if i<len(cases):
    row,ids=cases[i]
    key=i
    vm,oid=load_selection(main,Master,folder/f'{i}.lca',row,ids)
   else:
    key=keys[i-len(cases)]
    data=vrt.read(root/(key+'.lca'))
    vm=Master(main)
    vm.load_world(data,True)
    id=vrt.objects(vrt.section(data,'WLD'))[256][0]['id']
    oid={v:k for k,v in vm.remap.items()}.get(id,id)
    vm.set(vm.lookup[oid][0]+38,'3i',2006400,0,2011200)
    vm.cad(0x3610,40,32,16,821,1123)
    table=vm.get(base+0x1bc58,'I')[0]
    if not vm.get(table+4*oid,'I')[0]:vm.cad(0x3a80,oid,0)
    vm.cad(0x3c30,oid,7)
    vm.cad(0x3d60)
    oid=vm.return_value
    assert oid,key
   if i%20==0:print('Colour',i,key,flush=True)
   f.write(json.dumps([key,*sample(vm,oid)],separators=(',',':'))+'\n')
   if not i%4:f.flush()

if __name__=='__main__':
 record(vrt.read('analysis/game/content/world/creator.vrt'),Path('analysis/cad'))
