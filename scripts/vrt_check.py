"""Check browser VRT structures independently of the JS reader.

Native import 45e980 remaps kind 0 object IDs (header word 1), level of
detail targets and bytecode handle literals, then kind 1 shape indices.
Local references must follow a copied assembly. References to controllers
in creator.vrt must survive that remap unchanged.
"""
from collections import Counter
from struct import unpack_from
from subprocess import Popen,PIPE
import saves,scl,vrt

content=scl.content
main=vrt.read(content/'world/creator.vrt')
ops=scl.opcode_table(main)
root,=vrt.hierarchy(vrt.objects(vrt.section(main,'WLD')))
world_labels=vrt.editor_records(vrt.section(main,'WLD'),0)
def all_ids(nodes):
 for n in nodes:
  yield n['id']
  yield from all_ids(n.get('children',[]))
children=root['children']
first_controller=next(i for i,n in enumerate(children)if n['id']==785)
shared=set(all_ids(children[first_controller:]))
externals=set()
colour_sizes=set()
def check(name,raw,stats,output):
 w=vrt.section(raw,'WLD')
 shp=vrt.section(raw,'SHP')
 nodes=vrt.objects(w)
 tree,=vrt.hierarchy(nodes)
 shapes=list(vrt.records(shp))[1:]
 ids={n['id']for n,_,_,_ in nodes.values()}
 assert len(nodes)==len(ids),name
 if output:
  owner={n:i for i,part in enumerate(tree.get('children',[]))for n in all_ids([part])}
  if name.endswith('-copy'):
   members=tree.get('children',[])
   assert len(members)%2==0,name
   # The first copy can retain sparse startup handles. References
   # must follow the corresponding record in the second copy.
   order=list(nodes.values())[1:]
   stride=len(order)//2
   assert len(order)==stride*2
   duplicates={a[0]['id']:b[0]['id'] for a,b in zip(order[:stride],order[stride:])}
   assert not duplicates.keys() & set(duplicates.values()),name
   for left,right in zip(order[:stride],order[stride:]):
    a,b=left[3],right[3]
    for attr in (4,6):
     if attr not in a and attr not in b:continue
     assert attr in a and attr in b,(name,attr,left[0]['id'])
     for at in [8] if attr==4 else saves.object_offsets(a[attr],ops):
      ref=unpack_from('<H',a[attr],at)[0]
      twin=unpack_from('<H',b[attr],at)[0]
      assert ref not in ids or ref in duplicates,(name,ref)
      assert twin==duplicates.get(ref,ref),(name,ref,twin)
 stats['objects']+=len(ids)
 stats['files']+=1
 stats['shapes']+=len(shapes)
 for data,skip in ((w,0),(shp,2)):
  last,fields=list(vrt.records(data))[-1]
  end=last+sum(4+len(f) for f in fields.values())+2
  assert unpack_from('<I',data,240)[0]==end+skip,name
  assert data[end:end+2+skip]==b'\xff'*(skip+2),name
  if output:
   labels=list(vrt.records(data,end+skip+2))
   if data is shp:
    assert len(labels)==len(shapes)+1,(name,len(labels),len(shapes)+1)
    for i,(_,d)in enumerate(labels):
     assert unpack_from('<h',d[1])[0]==i-1,name
   else:
    # Every save has a named parent. Only objects with retained
    # editor data have further names. Validate the actual records.
    numbers=[unpack_from('<H',d[0])[0] for _,d in labels]
    assert numbers==sorted(set(numbers)) and numbers[0]==1 and numbers[-1]<=len(ids),name
    objects=list(nodes.values())
    for i,(_,d) in zip(numbers[1:],labels[1:]):
     editor=world_labels[objects[i-1][0]['id']]
     assert d[0][2:]==editor[0][2:],name
     assert {k:v for k,v in d.items()if k}=={k:v for k,v in editor.items()if k},name
    if name=='start':assert len(numbers)==105,name
 for p,(n,_,_,d)in nodes.items():
  h=d[0]
  assert unpack_from('<H',h)[0]==sum(len(v)+4 for v in d.values())+2,name
  assert unpack_from('<H',h,20)[0]==max(d),name
  assert -1<=n['shape']<len(shapes),name
  if 1 in d:
   stats['colours']+=1
   shape=shapes[n['shape']][1]
   # Some original overrides are longer or shorter than the shape table.
   signature=shape.get(0),shape[2],len(d[1])
   if output:assert len(d[1])==len(shape[3])or signature in colour_sizes,name
   else:colour_sizes.add(signature)
  if 4 in d:
   target=unpack_from('<H',d[4],8)[0]
   assert target in ids or not target,(name,n['id'],target)
   if output and target:assert owner[target]==owner[n['id']],name
   if target:stats['LOD']+=1
  if 6 in d:
   for offset in saves.object_offsets(d[6],ops):
    ref=unpack_from('<H',d[6],offset)[0]
    if not ref:continue
    stats['script']+=1
    if ref in ids:
     stats['local']+=1
     if output:assert owner[ref]==owner[n['id']],name
    else:
     assert ref in shared,(name,n['id'],ref)
     externals.add(ref)
  for k,field in [(15,'size'),(21,'pos')]:
   if k in d:assert unpack_from('<3i',d[k])==n[field],name
if __name__=='__main__':
 disc=Counter()
 for file in content.glob('*/*.lca'):
  check(file.stem,vrt.read(file),disc,False)
 print('Original',dict(disc),len(externals),'shared targets',flush=True)
 web=Counter()
 with Popen(['node','scripts/vrt-samples.mjs'],stdout=PIPE)as p:
  for line in iter(p.stdout.readline,b''):
   name,length=line.decode().rsplit(' ',1)
   check(name,p.stdout.read(int(length)),web,True)
  assert p.wait()==0
 assert web['files']==(disc['files']+1)*3
 print('Browser',dict(web))
