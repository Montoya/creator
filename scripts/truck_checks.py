"""Run the articulated chassis scripts in SS3D, with the CAD Wrap routine.
Use the port's contact graph to run the original section selection before
the chassis scripts take over.
"""
import json
from pathlib import Path
import vrt
from rider_checks import Rider
from collision_checks import CollisionReference
from graph_checks import GraphReference,table,base,arena,globals_addr,selection
from assembly_checks import packed,groups
from unicorn import UC_HOOK_CODE

class Sections(GraphReference):
 """1000A200 selects from the individual chassis plates and reparents
 the pieces in each connected component. The coordinates are immaterial
 to this step after generating contacts. Keep the 1260 host callback
 at the origin and record just the resulting hierarchy."""
 def __init__(self):
  super().__init__()
  self.hooks[0x1260]=lambda:1
  self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+0x1260,end=base+0x1260)

 def reference(self,source,driver,sites,rows):
  self.init(rows)
  self.pointer=arena+0x80000
  self.set(globals_addr,'5I',0,240,selection,0,0)
  self.set(base+0x1bc5c,'I',packed)
  self.set(base+0x1bc6c,'I',len(rows))
  self.cpu.mem_write(groups,bytes(0x1000))
  self.props[0]=groups
  parent=groups+128
  self.set(parent+6,'H',249)
  self.set(parent+16,'I',groups)
  self.set(parent+58,'I',6)
  self.props[249]=parent
  roots=[]
  mounts={}
  for i,(key,section)in enumerate(sites,1):
   p=self.props[i]
   dest=packed+(i-1)*0x98
   self.cpu.mem_write(dest,bytes(self.cpu.mem_read(p-0x100,0x98)))
   self.set(table+4*i,'I',dest)
   self.set(p+58,'I',66 if section else 34 if key==driver else 2)
   if section:
    j=250+len(mounts)
    s=groups+128*(j-248)
    self.set(dest+2,'H',j)
    self.props[j]=s
    self.set(s+58,'I',6)
    self.set(s+6,'Hi',j,p-s)
    self.set(p+16,'I',s)
    self.set(s+16,'I',parent)
    mounts[section]=s
   else:
    roots.append(p)
    self.set(p+16,'I',groups)
  roots.append(parent)
  def link(p,children):
   self.set(p+8,'i',children[0]-p)
   for i,q in enumerate(children):
    self.set(q+12,'i',children[i+1]-q if i+1<len(children)else 0)
  link(groups,roots)
  link(parent,list(mounts.values()))
  self.execute(0xa200)
  result=[]
  for key,p in mounts.items():
   children=[]
   d=self.get(p+8,'i')[0]
   while d:
    p+=d
    i=self.get(p+6,'H')[0]
    assert 0<i<=len(sites) and len(children)<=len(sites)
    children.append(sites[i-1][0])
    d=self.get(p+12,'i')[0]
   result.append([key,children])
  assert sorted(i for k,c in result for i in c)==sorted(i for i,s in sites)
  return [source,driver,result]

class Truck(Rider):
 parent_script_first=True
 def mount(self,nodes,key):
  source,driver,groups=json.loads(Path('analysis/cad/truck-mounts.json').read_text())[key]
  assert driver==self.driver
  self.root=self.me=source
  self.sections=[n for n,_ in groups]
  self.bounds=CollisionReference()
  self.func(1059,1,self.wrap)
  self.func(1058,2,self.segment,1)
  def pos(oid):return self.get(self.lookup[oid][0]+38,'3i')
  self.start=[x+y for x,y in zip([2006000,0,2004800],pos(source))]
  root=self.lookup[source][0]
  self.set(root+12,'iI',0,0)
  for oid,members in groups:
   s=self.lookup[oid][0]
   links=[self.lookup[i][0]for i in members]
   assert s+self.get(s+8,'i')[0]==links[-1]
   self.set(s+8,'i',links[0]-s)
   ref=[a+b for a,b in zip(pos(source),pos(oid))]
   for i,p in enumerate(links):
    if p!=links[-1]:
     offset=[x-y for x,y in zip(pos(members[i]),ref)]
     self.set(p+38,'3i',*offset)
     initial=self.lookup[members[i]].get(21)
     if initial:self.set(initial+4,'3i',*offset)
    self.set(p+12,'iI',links[i+1]-p if i+1<len(links)else 0,s)

 def segment(self,n,ptr):
  self.set(ptr,'i',0)
  return 0

 def wrap(self,oid):
  assert oid==self.root
  root=self.lookup[oid][0]
  sections=[]
  for n in self.sections:
   p=self.lookup[n][0]
   r=self.lookup[n][3]
   sections.append((self.get(p+26,'3i'),self.get(p+38,'3i'),self.get(r+18,'3i'),self.get(r+4,'3h'),self.get(p+62,'I')[0]>>31))
  size,pos,offsets=self.bounds.wrap(self.get(root+38,'3i'),sections)
  self.set(root+26,'6i',*size,*pos)
  for n,at in zip(self.sections,offsets):self.set(self.lookup[n][0]+38,'3i',*at)

 def state(self,wait):
  names=['SPEED','TOP SPEED','REVERSE','HIT BRAKES','STOPPED','PHASE','JACK-KNIFE']
  props=[self.get(*self.prop(self.root,k))[0] for k in names]
  poses=[v for oid in self.sections for v in (*self.get(self.lookup[oid][0]+38,'3i'),*self.get(self.lookup[oid][3]+4,'3h'))]
  return [*self.get(self.lookup[self.root][0]+26,'6i'),*props,*poses,int(bool(wait)),self.sounds.copy()]

def record(out):
 main=vrt.read('analysis/game/content/world/creator.vrt')
 contacts=json.loads((out/'truck-contacts.json').read_text())
 groups={key:Sections().reference(*args)for key,args in contacts.items()}
 (out/'truck-mounts.json').write_text(json.dumps(groups,separators=(',',':')))
 print('Assigned',sum(len(c)for _,_,rows in groups.values()for _,c in rows),'truck members using CAD Select and Adopt',flush=True)
 for key in groups:
  vm=Truck(main,key)
  frames=[]
  for f in range(232):
   command=[f*40,1<=f<195,f==2,100 if 1<=f<118 else -100 if f else 0,12 if 28<=f<65 else -17 if 70<=f<108 else 6 if 140<=f<175 else 0,f==110,0,f==97]
   frames.append([command,vm.tick(*command)])
  (out/('truck-'+key[7:11]+'.json')).write_text(json.dumps(frames,separators=(',',':')))
  print(key,len(frames),'section updates',frames[-1][1][:13],flush=True)
if __name__=='__main__':record(Path('analysis/cad'))
