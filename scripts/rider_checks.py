"""Run the supplied rideable models' SCL callbacks as a single engine script.
Isolate sound device and mouse queries, but execute nested calls and property
reads against their original WLD records in SS3DLEGO.
"""
import json
from pathlib import Path
import vrt
from assembly_checks import VehicleGroup
from scl_checks import Interpreter,markers,counters

class RiderInput:
 parent_script_first=False
 def controls(self):
  # The Designer and Play can run in one VM. A second entry hook on
  # the same copy routine would pop the interpreter's return address twice.
  if 0x4a356a not in self.hooks:self.intercept(0x4a356a,self.copy)
  self.set(counters+80,'i',794)
  self.func(744,1,lambda obj:0)
  self.set(0x4b4120,'B',39)
  self.func(149,1,lambda v:self.set(0x4b4120,'B',v))
  self.func(324,2,self.click)
  self.func(205,2,lambda a,b:None)
  self.func(368,4,self.sound)
  self.func(369,2,lambda a,b:0)
  self.func(371,2,lambda a,b:0)
  self.func(372,1,lambda channel:int(channel>0))
  self.func(754,2,lambda a,b:0)
  self.func(1025,1,lambda obj:953 if self.hit else 0)
  self.set(markers+1,'b',1)
  self.set(*self.prop(978,'Joystick'),0)
  self.set(*self.prop(1024,'USER-CONTROL'),0)
  self.set(0x58bb16,'3i',2006000,4800,2005200)

 def copy(self):
  a,b=self.arg(0),self.arg(1)
  message=bytes(self.cpu.mem_read(b,32)).split(bytes(1))[0]
  assert 0x700000<=a<0x900000 and len(message)<32,(hex(a),message)
  self.cpu.mem_write(a,message+bytes(1))
  return a

 def click(self,a,b):
  down=self.clicked
  self.clicked=False
  return int(down)

 def sound(self,sample,pitch,volume,channel):
  self.channel+=1
  n=self.get(0x53ed12,'h')[0]-4
  def integer(i,v):
   kind=self.get(0x53ec40+2*(n+i),'h')[0]
   if kind==4:return self.get(0x542fe0+4*(n+i),'f')[0]
   if kind==3:return v/65536
   return v
  self.sounds.append([integer(i,v)for i,v in enumerate((sample,pitch,volume))])
  return self.channel

 def tick(self,t,user,click,drive,steer,brake,pitch,hit):
  self.hit=hit
  self.clock=t+2000
  self.clicked=click
  self.sounds.clear()
  self.set(*self.prop(1024,'ATTACHED'),self.head if user or getattr(self,'mounted',False) else 0)
  self.set(*self.prop(1024,'USER-CONTROL'),int(user))
  self.set(counters+40,'3i',drive,steer,pitch)
  self.set(markers+9,'b',int(brake))
  try:
   # SS3D walks a chassis before its cab. Other vehicles run the
   # figure first and then its active movement child.
   for oid in ((self.me,self.driver) if self.parent_script_first else (self.driver,self.me)):
    self.set(0x54f890,'H',oid)
    resume=self.run(self.lookup[oid][6]+4)
    if oid==self.me:wait=resume
   if self.walk or self.assembly:
    self.set(0x54f890,'H',self.head)
    self.run(self.lookup[self.head][6]+4)
   if self.exhaust:
    self.set(0x54f890,'H',55)
    self.run(self.lookup[55][6]+4)
  except Exception:
   p=self.get(0x59d970,'I')[0]
   print('frame',t,'byte',[(oid,p-d[6]-4)for oid,d in self.lookup.items()if 6 in d and d[6]<p<d[6]+self.get(d[6]+2,'H')[0]],flush=True)
   raise
  return self.state(wait)

 def state(self,wait):
  names=['SPEED','TOP SPEED','REVERSE','HIT BRAKES','STOPPED','PHASE']
  props=[self.get(*self.prop(self.driver,k))[0] for k in names]
  return [*self.get(self.lookup[self.root][0]+38,'3i'),*self.get(self.lookup[self.root][3]+4,'3h'),*props,*[v for j in self.parts for v in (*self.get(self.lookup[j][3]+4,'3h'),*self.get(self.lookup[j][0]+38,'3i'))],int(bool(wait)),self.sounds.copy()]

class Rider(RiderInput,Interpreter):
 def __init__(self,main,key):
  super().__init__(main)
  self.world()
  # timeGetTime starts above zero, since zero is a startup sentinel.
  self.clock=2000
  self.set(0x4fc5b0,'II',0,self.clock)
  self.axes=[32768,32768,0]
  w=vrt.section(vrt.read('analysis/game/content/'+key+'.lca'),'WLD')
  self.map_objects(0x850000,w)
  self.controls()
  self.assembly=key.startswith('models/')
  self.root=self.driver=1
  if self.assembly:self.prepare(w,key)
  self.set(self.lookup[self.root][0]+38,'3i',*getattr(self,'start',(2006000,0,2004800)))
  for oid,flag in [(self.root,8),(self.driver,128)]:
   ptr=self.lookup[oid][0]+58
   self.set(ptr,'H',self.get(ptr,'H')[0]|flag)
  self.exhaust='bikerbob' in key
  self.walk=key.startswith('minifig/')
  if self.walk:
   self.set(*self.prop(1,'TYPE'),1)
   self.set(*self.prop(1,'SEATED'),0)
   self.set(*self.prop(1,'RIGHT HAND TOOL'),0)
   self.set(self.lookup[1][0]+58,'h',4270)
   self.parts=[5,15,18,20,22,24,26,30,34,36]
   self.head=6
  elif not self.assembly:
   self.parts=[n['id']for n,_,_,a in vrt.objects(w).values()if n['flags'][0]&16]
   self.head=43 if 'motorbike' in key else 53 if 'bikerbob' in key else 63
  if not self.assembly:self.me=2 if self.walk else 4
  self.set(0x54f890,'H',self.me)
  self.call(0x4460a0,128)
  self.clicked=False
  self.sounds=[]
  self.channel=0

 def prepare(self,w,key):
  nodes=vrt.objects(w)
  self.root=next(iter(nodes.values()))[0]['id']
  _,(driver,child,_,_)=next((p,row)for p,row in nodes.items()if row[0]['flags'][0]&32 and 31 in row[3])
  self.driver=driver['id']
  children=[]
  p=self.lookup[self.driver][0]-0x850000+child
  while True:
   node,c,nxt,_=nodes[p]
   children.append(node['id'])
   if len(children)==4:
    self.head=nodes[p+c][0]['id']
    break
   p+=nxt
  self.pilot=self.get(*self.prop(self.driver,'TYPE'))[0]==3
  self.me=children[2 if self.pilot else 1]
  self.parts=[n['id']for n,_,_,a in nodes.values()if n['flags'][0]&16]
  if 'and trailer' in key:self.mount(nodes,key)
  else:self.group(nodes,key,driver)
  # Force the minifigure's initial property calculation before Play.
  data=self.lookup[self.driver][6]+4
  off=self.get(data+11,'H')[0]
  self.set(data+4+off,'b',0)

 def group(self,nodes,key,driver):
  # CAD creates a fresh type-6 group for Play. Keep the source IDs
  # and adopt its sibling links before the nested wheel script runs.
  root=self.lookup[self.root]
  rows=json.loads(Path('analysis/cad/graphs.json').read_text())[key]
  order=VehicleGroup().assemble(rows)
  links=[self.lookup[n['id']][0] for n,_,_,_ in nodes.values()if self.get(self.lookup[n['id']][0]+16,'I')[0]==root[0]]
  assert len(links)==len(order)
  children=[links[i-1]for i in order]
  self.set(root[0]+8,'i',children[0]-root[0])
  for i,addr in enumerate(children):
   self.set(addr+12,'i',children[i+1]-addr if i+1<len(children)else 0)
  self.set(root[0]+58,'H',6)
  self.members=[self.get(addr+6,'H')[0]for addr in children]
  if 3 not in root:
   root[3]=0x8ff000
   table=self.get(root[0]+20,'I')[0]
   self.set(table+12,'I',root[3])
   self.set(0x58bd40+self.root*2,'H',3)
   self.set(root[0]+24,'H',3)
   self.set(root[3],'HH',3,30)
  self.set(root[3]+4,'3h',0,0,0)
  self.set(root[3]+18,'3i',*(x+y for x,y in zip(driver['pos'],driver['pivot'])))

def record(out):
 main=vrt.read('analysis/game/content/world/creator.vrt')
 results=[]
 for key in ('models/6328-police helicopter','models/6554-fire helicopter','models/6327-turbo car','models/6400-kart','models/6549-police car','models/6565-dumper truck','minifig/minifig_0','transport/18031910_trike','transport/18031910_bikerbobtrike','transport/18031810_motorbike'):
  vm=Rider(main,key)
  frames=[]
  flying=vm.assembly and vm.pilot
  for f in range(420 if flying else 260):
   command=[40*f,1<=f<230,f==2 and not vm.walk,100 if 1<=f<130 else -88 if f else 0,10 if 32<=f<91 else -20 if f>=166 else 0,f==122]
   if flying:
    command[1]=1<=f<390
    command[3]=-110 if f else 0
    command[4]=16 if 139<=f<216 else -13 if 233<=f<303 else 0
    command[5]=False
   pitch=(-25 if f<230 else 12 if f<310 else 0)if flying and f else 0
   hit=vm.assembly and not flying and f in (92,192) and 'turbo' not in key
   command.extend([pitch,hit])
   data=vm.tick(*command)
   frames.append([command,data])
  print(key,len(frames),'steps with',len(vm.parts),'tracked parts',flush=True)
  results.append([key,vm.parts,frames,getattr(vm,'members',None)])
  if flying:print('maximum altitude',max(data[1]for _,data in frames),flush=True)
 (out/'rider-reference.json').write_text(json.dumps(results,separators=(',',':')))

if __name__=='__main__':record(Path('analysis/cad'))
