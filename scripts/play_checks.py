"""Run the embedded construction DLL on the viewer's in-memory world."""
import json,struct,vrt,pefile,re
from pathlib import Path
from monitor_checks import Roster
from rider_checks import RiderInput
import ride_camera
from native_checks import base,stack
from unicorn import UC_HOOK_CODE,UC_PROT_READ,UC_PROT_WRITE,UC_PROT_EXEC
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP,UC_X86_REG_EDI,UC_X86_REG_ESI

class Master(RiderInput,Roster):
 track_history=False
 shape_capacity=0x280000
 heap_limit=0x2200000
 cad_timeout=30000000
 def __init__(self,main):
  super().__init__(main)
  pe=pefile.PE(data=vrt.section(main,'DLL'))
  self.cpu.mem_map(base,0x41000,UC_PROT_READ|UC_PROT_WRITE)
  self.cpu.mem_write(base,bytes(pe.get_memory_mapped_image()))
  self.cpu.mem_protect(base+0x1000,0x19000,UC_PROT_READ|UC_PROT_EXEC)
  self.cpu.mem_map(0xa00000,0x1800000,UC_PROT_READ|UC_PROT_WRITE)
  self.set(0x50d124,'I',0x700000)
  self.set(base+0x3d1f0,'I',0x4dab50)
  self.set(base+0x1bcd4,'I',0x58bae0)
  self.set(0x542ec0,'I',0xa70000)
  self.set(0xa70008,'I',0x1fa95)
  self.pointer=0x1200000
  self.allocs={}
  self.groups=[]
  self.remap={}
  self.shapes(main)
  for i,fn in enumerate([self.move,self.realloc,lambda:self.alloc(self.arg(0)),self.truncate,lambda:0,lambda:0]):
   addr=base+0x1000+0x10*i
   self.set(base+0x1a080+i*4,'I',addr)
   self.intercept(addr,fn)
  self.set(base+0x1a060,'I',base+0x1060)
  self.intercept(base+0x1060,lambda:self.compare(self.arg(2)))
  self.set(base+0x1a078,'I',base+0x1070)
  self.intercept(base+0x1070,lambda:int(re.match(rb'[0-9]+',self.cpu.mem_read(self.arg(0),24))[0]))
  for off,fn in [(0x1240,lambda:self.args.pop() if self.args else 0),(0x1220,self.result),(0x1370,lambda:self.lookup.get(self.arg(0)&65535,{}).get(self.arg(1)&65535,0)),(0x1410,self.create),(0x1430,self.delete),(0x193a0,lambda:0)]:
   if off!=0x193a0 or not self.track_history:self.intercept(base+off,fn)

 def object_table(self,oid):
  # The editor allocates fresh 16-bit handles when writing a file. Give
  # any above the disc's original range their own attribute directory.
  if oid>=4096:return self.alloc(256)
  return super().object_table(oid)

 def world_address(self,w):
  start=0x827000
  if start+len(w)>=0x900000:
   # Some mixed worlds are larger than the space left after the
   # startup editor labels. Those labels are read from the file and
   # are not linked into the object graph used by the CAD routines.
   start=(0x900000-len(w)-1)&~4095
   original_end=struct.unpack_from('<I',vrt.section(self.main,'WLD'),240)[0]
   assert start>0x700000+original_end+2
  return start

 def load_world(self,data,include_root=False):
  # Replace the editable children ahead of #785. Preserve the original
  # script, bin and viewpoint IDs. The LCA's dummy outer node is skipped.
  shape_offset=self.shapes(self.main,data)
  w=bytearray(vrt.section(data,'WLD'))
  start=self.world_address(w)
  model=vrt.objects(w)
  self.ground=[]
  original=vrt.objects(vrt.section(self.main,'WLD'))
  for p in vrt.parent_offsets(original):
   oid=original[p][0]['id']
   if oid==785:break
   if not oid:continue
   del self.lookup[oid]
   self.set(0x563b40+4*oid,'I',0)
   self.set(0x58bd40+2*oid,'h',-1)
  used=set(self.lookup)|{n['id']for n,*_ in model.values()}
  free=(k for k in range(4095,0,-1)if k not in used)
  for off,(node,child,nxt,attrs)in model.items():
   oid=node['id']
   if oid in self.lookup:
    new=next(free)
    self.remap[new]=oid
    struct.pack_into('<H',w,off+6,new)
   if node.get('props',{}).get('VB DIALOGUE')=='terrain' and 6 in attrs:
    self.ground.append((struct.unpack_from('<H',w,off+6)[0],node['volumes']))
   if node['shape']>=0:struct.pack_into('<h',w,off+54,node['shape']+shape_offset)
  self.map_objects(start,bytes(w))
  root=self.lookup[0][0]
  p=start+256+(0 if include_root else model[256][1])
  self.set(root+8,'i',p-root)
  while True:
   self.set(p+16,'I',root)
   step=self.get(p+12,'i')[0]
   if not step:break
   p+=step
  self.set(p+12,'i',self.lookup[785][0]-p)
 def terrain_mode(self,playing):
  from scl_checks import markers
  self.set(markers+1,'b',int(playing))
  current=self.get(0x54f890,'H')[0]
  data=[]
  for oid,volumes in getattr(self,'ground',[]):
   self.set(0x54f890,'H',oid)
   row=self.lookup[oid]
   self.run(row[6]+4)
   active=[list(self.get(row[20]+6+i*48,'6i'))for i in range(len(volumes))]
   data.append([self.name(oid),active])
  self.set(0x54f890,'H',current)
  return data
 def shapes(self,main,model=None):
  shapes=0xb00000
  data=vrt.section(main,'SHP')
  # The CAD reader walks the contiguous SHP stream starting at record
  # -1 rather than using the viewer's indexed shape tables.
  delta=0
  if model:
   raw=list(vrt.records(data))
   delta=len(raw)-1
   last,props=raw[-1]
   end=last+sum(len(v)+4 for v in props.values())+2
   assert data[end:end+2]==b'\xff\xff'
   supplement=vrt.section(model,'SHP')
   first=list(vrt.records(supplement))[1][0]
   data=data[:end]+supplement[first:]
  assert len(data)<self.shape_capacity
  self.shape_data=data
  self.cpu.mem_write(shapes,data)
  self.set(0x50d128,'I',shapes)
  self.set(0x4b41b4,'III',0xa00004,0xa20004,0xa40004)
  for i,(offset,attrs)in enumerate(vrt.records(data)):
   a={}
   record=shapes+offset
   for tag,body in attrs.items():
    a[tag]=shapes+offset+4
    offset+=4+len(body)
   for n,key in enumerate((0,1,2)):
    self.set(0xa00000+n*0x20000+i*4,'I',record if not n else a.get(key,0))
  return delta

 def alloc(self,n):
  p=self.pointer
  self.pointer+=max(16,(n+15)&~15)
  assert self.pointer<self.heap_limit
  self.allocs[p]=n
  return p
 def realloc(self):
  old,n=self.arg(0),self.arg(1)
  p=self.alloc(n)
  if old:self.cpu.mem_write(p,bytes(self.cpu.mem_read(old,min(n,self.allocs[old]))))
  return p
 def move(self):
  dest,src,n=map(self.arg,range(3))
  assert n<0x100000
  if n:self.cpu.mem_write(dest,bytes(self.cpu.mem_read(src,n)))
  return dest
 def delete(self):
  oid=self.arg(0)&65535
  p=self.lookup[oid][0]
  child,nxt,parent=self.get(p+8,'iiI')
  assert not child,(oid,child)
  if parent:
   prev=parent
   pos=8
   while step:=self.get(prev+pos,'i')[0]:
    if prev+step==p:
     self.set(prev+pos,'i',step+nxt if nxt else 0)
     break
    prev+=step
    pos=12
  del self.lookup[oid]
  self.set(0x563b40+4*oid,'I',0)
  self.set(0x58bd40+2*oid,'h',-1)
  # 1000943F consumes the engine's DeleteObject status on the SCL
  # stack both during selection changes and when a blast breaks a group.
  if not self.direct:
   n=self.get(0x53ed12,'h')[0]
   self.set(0x53ec40+2*n,'h',0)
   self.set(0x542fe0+4*n,'i',0)
   self.set(0x53ed12,'h',n+1)
  return 0
 def group_id(self):
  return next(k for k in range(4095,0,-1)if k not in self.lookup and k not in self.groups and k not in self.remap)

 def create(self):
  oid=self.group_id()
  self.groups.append(oid)
  p=self.alloc(128)
  template=self.arg(0)
  size=self.get(template+4,'H')[0]
  assert 0<size<=128
  self.cpu.mem_write(p,bytes(self.cpu.mem_read(template,size)))
  self.set(p+6,'H',oid)
  root=self.lookup[0][0]
  prev=root
  pos=8
  while step:=self.get(prev+pos,'i')[0]:
   prev+=step
   pos=12
  self.set(prev+pos,'i',p-prev)
  # A released slot can still point at another object's rotation,
  # script or collision data. Only the new template's tags are live.
  table=self.object_table(oid)
  self.cpu.mem_write(table,bytes(256))
  self.set(p+16,'IIh',root,table,21)
  self.set(0x563b40+4*oid,'I',table)
  self.set(0x58bd40+2*oid,'h',21)
  attrs=self.lookup[oid]={}
  while True:
   tag=self.get(p,'H')[0]
   if tag==65535:break
   attrs[tag]=p
   self.set(table+4*tag,'I',p)
   p+=self.get(p+2,'H')[0]
  return oid
 def cad(self,offset,*args):
  self.args=list(args)
  self.direct=True
  self.set(stack,'I',self.stop)
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  try:
   self.cpu.emu_start(base+offset,self.stop,timeout=self.cad_timeout)
   assert self.cpu.reg_read(UC_X86_REG_EIP)==self.stop
  except Exception:
   print('CAD stopped',hex(self.cpu.reg_read(UC_X86_REG_EIP)),[hex(v)for v in self.get(self.cpu.reg_read(UC_X86_REG_ESP),'12I')],flush=True)
   raise
  finally:
   self.direct=False

 def result(self):
  self.return_value=self.get(self.cpu.reg_read(UC_X86_REG_ESP)+8,'i')[0]
  return 0

 def centres(self,root=0):
  # 40FFE0 measures distance from the centre after the integer
  # transformations of all parent objects, for every detail chain.
  result={}
  def scan(i):
   obj=self.lookup[i]
   if 4 in obj:
    ptr=0xa74000
    self.set(ptr,'3i',*(x>>1 for x in self.get(obj[0]+26,'3i')))
    self.call(0x4469b0,ptr,ptr+4,ptr+8,i,0,ptr+12,ptr+16,ptr+20)
    result[self.name(i)]=self.get(ptr,'3i')
   system=False
   for child in self.children(i):
    if not i and child==785:system=True
    if not system or child in self.groups:scan(child)
  scan(root)
  return result

 def lens(self,oid):
  p=0xa74000
  # SS3D Apos and Orient, over the current (possibly re-wrapped) tree.
  obj=self.lookup[oid]
  center=[v//2 for v in self.get(obj[0]+26,'3i')]
  pivot=self.get(obj[3]+18,'3i')if 3 in obj else center
  result=[]
  for pt in (center,pivot):
   self.set(p,'3i',*pt)
   self.call(0x4469b0,p,p+4,p+8,oid,0,p+12,p+16,p+20)
   result.append(self.get(p,'3i'))
  self.call(0x446d10,oid,p,p+2,p+4)
  result.append(self.get(p,'3h'))
  return result

 def turn(self,oid,angle):
  axis=self.get(*self.prop(oid,'Axis'))[0]
  self.return_value=None
  self.cad(0x4250,oid,axis,angle,1)
  assert self.return_value is not None
  return [oid,axis,angle,self.return_value]

 def name(self,oid):
  return self.remap.get(oid,oid)

 def bind_intersection(self):
  # Intersct takes one object and returns the first object hit. The
  # LEGOCAD routine uses callbacks to pop and push the SS3D stack.
  self.hits=[]
  self.set(0x50e8b0+4,'I',base+0x13840)
  def pop():
   n=self.get(0x53ed12,'h')[0]-1
   assert n>=0
   self.set(0x53ed12,'h',n)
   self.test_id=self.get(0x542fe0+n*4,'i')[0]
   return self.test_id
  def push():
   n=self.get(0x53ed12,'h')[0]
   value=self.get(self.cpu.reg_read(UC_X86_REG_ESP)+8,'i')[0]
   self.set(0x53ec40+2*n,'h',0)
   self.set(0x542fe0+4*n,'i',value)
   self.set(0x53ed12,'h',n+1)
   self.hits.append([self.test_id,value])
   return 0
  for addr,fn in [(base+0x1240,pop),(base+0x1220,push)]:
   self.hooks[addr]=lambda fn=fn,old=self.hooks[addr]:old() if self.direct else fn()
 def begin_motion(self,driver,walk=False,pilot=False,rider=False):
  self.terrain_mode(True)
  self.clock=2000
  self.set(0x4fc5b0,'II',0,self.clock)
  self.axes=[32768,32768,0]
  self.controls()
  self.walk=walk
  self.exhaust=False
  self.assembly=not rider
  self.driver=driver
  children=list(self.children(self.driver))
  self.head=next(self.children(children[3]))
  self.me=list(self.children(children[0]))[1] if rider else children[0 if walk else 2 if pilot else 1]
  parent=self.get(self.lookup[self.driver][0]+16,'I')[0]
  self.root=self.driver if walk or rider else self.get(parent+6,'H')[0]
  def collect(oid):
   for child in self.children(oid):
    if self.get(self.lookup[child][0]+58,'H')[0]&16:yield child
    yield from collect(child)
  self.parts=children[3:] if walk else list(collect(self.root))
  self.sounds=[]
  self.channel=0
  driver=self.lookup[self.driver][6]+4
  if not rider:self.set(driver+4+self.get(driver+11,'H')[0],'b',0)
  self.set(0x54f890,'H',self.me)
  self.call(0x4460a0,128)
  self.bind_intersection()
  # RoadSeg enumerates a fixed list built by StartPlay. Read it now
  # with the DLL so a nested script never needs a reentrant emu_start.
  roads=[]
  scratch=0xa74000
  for n in range(self.get(base+0x1bc90,'I')[0]):
   oid=self.call(base+0xbfe0,n,scratch)&65535
   if not oid:break
   roads.append((oid,self.get(scratch,'i')[0]))
  def segment(index,paths):
   oid,mask=roads[index] if 0<=index<len(roads) else (0,0)
   self.set(paths,'i',mask)
   return oid
  self.func(1058,2,segment,1)
  self.set(0x54f890,'H',1138)
  self.run(self.lookup[1138][6]+4)

 def drive(self,renderer,frames,start=None,keys=None):
  # The helicopter is in the same scene. Restore its manual hinge
  # before the first drive tick, also testing wrap on a vehicle group.
  angle=self.get(*self.prop(1168,'LastRot'))[0]
  turn=self.turn(1168,angle)
  self.begin_motion(2340)
  baseline=self.centres()
  trace=[]
  centres={}
  if start:
   self.set(self.lookup[self.root][0]+38,'3i',2005400+start[0],0,2015160+start[1])
  for i in range(len(keys) if keys else 151 if start else 101):
   command=[40*i,i>0,i==2,96 if 0<i<79 else 0,17 if 27<i<70 else 0,i==80,0,False]
   if start:
    command=[40*i,i>0,i==2,96 if 0<i<80 or 121<i<140 else -72 if 89<i<115 else 0,start[2] if 32<i<80 else 0,i in (80,115,140),0,False]
   self.hits.clear()
   if keys:
    from scl_checks import markers,counters
    scans,self.axes=keys[i]
    self.clock=2000+40*i
    self.send(scans)
    self.set(0x54f890,'H',888)
    self.run(self.lookup[888][6]+4)
    drive,turn_key,pitch=self.get(counters+40,'3i')
    command=[40*i,i>0,i==2,drive,turn_key,self.get(markers+9,'b')[0],pitch,False]
   data=self.tick(*command)
   trace.append([command,data,self.hits.copy()])
   if keys:
    trace[-1].append([scans,self.axes,*self.get(counters+40,'3i'),self.get(markers+9,'b')[0],self.get(*self.prop(978,'Joystick'))[0]])
   if start or keys or i not in (0,8,28,40,55,69,80,100):continue
   renderer.load_data(*self.export_scene())
   centres[i]=self.centres(self.root)
   target=self.lens(self.root)[0]
   angles=[0,-5734+136*i,0,4610,0,0]
   renderer.positions=False
   view=renderer.camera(244,182,target,angles,True)
   eye=[v-round(2100*view[4*j+2])for j,v in enumerate(target)]
   args=[244,182,eye,angles,[0,0,0]]
   frames.append(['start',args,*renderer.frame(*args),None,None,i])
  if keys:
   print('Drive using keyboard and joystick',len(trace),trace[-1][1][:9],flush=True)
   return [self.driver,self.parts,trace]
  if start:
   print('Impact',start,sorted({v for _,_,calls in trace for _,v in calls if v}),flush=True)
   return [self.driver,self.parts,trace,start]
  print('Opening drive',self.driver,self.root,self.parts,data[:9],flush=True)
  return [self.driver,self.parts,trace,centres,baseline,turn]

 def blocked_pairs(self):
  pairs=[]
  def record(cpu,addr,size,user):
   pairs.append([self.name(self.get(cpu.reg_read(r),'H')[0])for r in (UC_X86_REG_EDI,UC_X86_REG_ESI)])
  self.cpu.hook_add(UC_HOOK_CODE,record,begin=base+0x8794,end=base+0x8794)
  return pairs
 def observe(self,result):
  result['selections']=[]
  def selection(cpu,addr,size,user):
   n=self.get(base+0x1bc78,'I')[0]
   p=self.get(base+0x1bc80,'I')[0]
   result['selections'].append([self.name(o)for o in self.get(p,str(n*2)+'H')[::2]])
  def assemblies(cpu,addr,size,user):
   result['assemblies']=self.tree()
  for offset,fn in [(0x9eee,selection),(0x3934,assemblies)]:
   self.cpu.hook_add(UC_HOOK_CODE,fn,begin=base+offset,end=base+offset)
 def export_scene(self,only=None):
  # Copy live WLD records in tree order without relying on heap layout.
  # Omit viewer internals (mouse markers, guide overlays and stud pool).
  data=bytearray(256)
  def emit(n):
   p=len(data)
   addr=self.lookup[n][0]
   size=self.get(addr+4,'H')[0]
   data.extend(self.cpu.mem_read(addr,size))
   assert data[-2:]==b'\xff\xff'
   struct.pack_into('<Hii',data,p+6,self.name(n),0,0)
   prev=0
   system=False
   for child in self.children(n):
    if not n and child==785:system=True
    if not n and only is not None:
     if child not in only:continue
    elif system and child not in self.groups:continue
    start=emit(child)
    link,offset=(prev,12)if prev else(p,8)
    struct.pack_into('<i',data,link+offset,start-link)
    prev=start
   return p
  emit(0)
  return bytes(data),self.shape_data

 def textures(self):
  result={}
  for i,attrs in self.lookup.items():
   if 32 not in attrs:continue
   p=attrs[32]
   size=self.get(p+2,'H')[0]
   result[i]={k:v[0] for k,v in vrt.textures(self.cpu.mem_read(p+4,size-4)).items()}
  return result
 def texture_changes(self,before):
  after=self.textures()
  return {self.name(i):textures for i,textures in after.items() if textures!=before.get(i)}
 def surfaces(self):
  address=self.get(base+0x1bc5c,'I')[0]
  count=self.get(base+0x1bc6c,'I')[0]
  result={}
  for i in range(count):
   p=address+i*152
   oid=self.name(self.get(p,'H')[0])
   if not oid:continue
   n=self.get(p+0x4c,'4i')
   pointers=self.get(p+0x64,'4I')
   def rectangles(pos):
    return [[self.name(self.get(q,'H')[0]),*self.get(q+4,'6i')] for j in range(n[pos]) for q in [pointers[pos]+32*j]]
   result[oid]=[int(bool(self.get(p+0x84,'I')[0]&0x4000000)),rectangles(0),rectangles(1),rectangles(3),self.get(p+0x34,'6i'),self.get(p+0x84,'I')[0]]
  return result
 def records(self):
  address=self.get(base+0x1bc5c,'I')[0]
  count=self.get(base+0x1bc6c,'I')[0]
  for i in range(count):
   p=address+i*152
   oid,parent=self.get(p,'HH')
   counts=self.get(p+0x5c,'2i')
   pointers=self.get(p+0x74,'2I')
   contacts=[[self.name(x)for x in self.get(ref,f'{n}H')]if n else [] for n,ref in zip(counts,pointers)]
   yield [self.name(oid),self.name(parent),self.get(p+6,'B')[0],*self.get(p+0x1c,'6i'),*contacts]

 def children(self,oid):
  p=self.lookup[oid][0]
  step=self.get(p+8,'i')[0]
  visited=set()
  while step:
   p+=step
   child=self.get(p+6,'H')[0]
   assert self.lookup[child][0]==p and child not in visited,(oid,child)
   visited.add(child)
   assert self.get(p+16,'I')[0]==self.lookup[oid][0],(oid,child)
   yield child
   step=self.get(p+12,'i')[0]

 def tree(self):
  def walk(n):
   attrs=self.lookup[n]
   p=attrs[0]
   flags=self.get(p+58,'H')[0]
   rot=attrs.get(3)
   return [self.name(n),flags,self.get(p+26,'6i'),self.get(rot+4,'3h')+self.get(rot+18,'3i')if rot else [],[walk(i)for i in self.children(n)]if flags&6==4 or flags&0x140 or flags&8 and not flags&32 or n in self.sections else []]
  self.sections=set()
  roots=[]
  system=False
  for n in self.children(0):
   if n==785:system=True
   if not system or n in self.groups:
    if self.get(self.lookup[n][0]+58,'H')[0]&255==14:self.sections.update(self.children(n))
    roots.append(walk(n))
  return roots

def sample(main,key,renderer,frames):
 vm=Master(main)
 if key!='start':vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
 before=vm.textures()
 blocked=vm.blocked_pairs()
 vm.cad(0x3610,40,32,16,821,1123)
 if blocked:print(key,'blocked during construction',blocked,flush=True)
 result={'blocked':blocked,'records':list(vm.records()),'initialPaint':vm.texture_changes(before),'surfaces':vm.surfaces()}
 vm.observe(result)
 vm.cad(0x3720,1)
 result['tree']=vm.tree()
 result['playPaint']=vm.texture_changes(before)
 result['centres']=vm.centres()
 print(key,'paint changes',len(result['initialPaint']),len(result['playPaint']),flush=True)
 renderer.load_data(*vm.export_scene())
 for yaw,pitch,distance in [(0,4551,10000),(14952,5309,27400)]:
  angles=[0,yaw,0,pitch,0,0]
  renderer.positions=False
  view=renderer.camera(244,182,[2000000,512,2000000],angles,True)
  eye=[v-round(distance*view[4*j+2])for j,v in enumerate([2006019,0,2014019])]
  args=[244,182,eye,angles,[0,0,0]]
  frames.append([key,args,*renderer.frame(*args)])
 result['groups']=[i for i in vm.groups if i in vm.lookup]
 colours={oid:(c>>3)-2 for oid,parent,c,*_ in result['records']}
 vm.func(1032,2,lambda oid,request:colours.get(vm.name(oid),-1))
 vm.run()
 result['events']=vm.events.copy()
 for i,prop in enumerate(('MINIFIGURES','CAMERAS'),13):
  count=vm.get(*vm.prop(1125,prop))[0]
  result[prop]=[vm.name(k)for k in vm.get(vm.fields[i][1]+2,str(count)+'H')]
 # Mode 1 restores LastRot. The automatic zero-phase turntable starts
 # at the midpoint of its angular range. These carry the two moving cameras.
 turns={'world/world_001':[(2883,181),(2892,90),(2944,88)],'world/world_002':[(1330,180)]}
 if key in turns:
  result['turns']=[vm.turn(*args)for args in turns[key]]
  print('Hinges',result['turns'],flush=True)
  result['rotated']=vm.tree()
  result['rotatedCentres']=vm.centres()
  renderer.load_data(*vm.export_scene())
  target=vm.lens(turns[key][0][0])[0]
  for yaw,pitch,distance in [(0,4551,10000),(14952,5309,27400),(-5034,2276,3400)]:
   angles=[0,yaw,0,pitch,0,0]
   renderer.positions=False
   view=renderer.camera(244,182,target,angles,True)
   eye=[v-round(distance*view[4*j+2])for j,v in enumerate(target)]
   args=[244,182,eye,angles,[0,0,0]]
   frames.append([key,args,*renderer.frame(*args),None,result['turns']])
 result['previews']=vm.previews()
 result['selected']=vm.selected
 if key=='start':result['drive']=vm.drive(renderer,frames)
 if key in turns:
  lens=result['selected'][0][0]
  trial=[([],vm.lens(lens))]
  joints=[(2883,360),(2944,270),(2892,90),(2901,180)]if key.endswith('001')else [(1330,360),(1303,180)]
  for i in range(1,81):
   oid,span=joints[(i-1)%len(joints)]
   angle=(29*i*i+41*i)%span-(90 if span==180 else 0)
   trial.append((vm.turn(oid,angle),vm.lens(lens)))
  result['articulated']=[lens,trial]
 print(key,len(result['records']),'CAD records',len(vm.groups),'groups',result['MINIFIGURES'],result['CAMERAS'],flush=True)
 return result

def effects(main,out):
 import blast_checks,launcher_checks,mechanism_checks,obstruction_checks,action_checks
 import turn_checks,joint_checks,play_hinge_checks,chain_checks,camera_wall
 chain_checks.record(main,out)
 play_hinge_checks.record(main,out)
 joint_checks.record(main,out,Master)
 action_checks.motor_sounds(main,out,Master)
 turn_checks.record(main,out,Master)
 action_checks.record(main,out,Master)
 launcher_checks.record(main,out,Master)
 obstruction_checks.record(main,out,Master)
 camera_wall.record(out)
 mechanism_checks.record(main,out)
 blast_checks.record(main,out,Master)

def control_route(main,out):
 ride_camera.record(main,out,Master)
 vm=Master(main)
 vm.cad(0x3610,40,32,16,821,1123)
 vm.cad(0x3720,1)
 keys=[]
 def hold(n,scans=(),axes=(32768,32768,0)):
  keys.extend([(scans,axes)]*n)
 hold(1)
 hold(83,[104])
 hold(15,[104,109])
 hold(41,[109])
 hold(12)
 hold(3,[57])
 hold(20)
 hold(53,[112])
 hold(27,[107])
 hold(6,[107,109])
 hold(4,[104,112])
 hold(1,[57])
 hold(12)
 hold(18,[72])
 hold(12,[75])
 hold(17,[80])
 hold(19,[77])
 hold(1,[36])
 hold(61,[],[14000,2000,0])
 hold(46,[],[52500,19500,0])
 hold(15)
 hold(1,[57])
 hold(38,[],[47000,59210,0])
 hold(17,[104])
 hold(4,[],[15050,40,1])
 hold(20,[],[12000,41000,0])
 hold(23,[112],[65535,1000,0])
 hold(14,[57])
 hold(32)
 route=vm.drive(None,None,keys=keys)
 (out/'control-route.json').write_text(json.dumps(route,separators=(',',':')))

def climbs(main,out):
 routes=[]
 for i in range(4):
  vm=Master(main)
  vm.load_world(vrt.read(out/'hills'/f'{i}.lca'))
  vm.cad(0x3610,40,32,16,821,1123)
  vm.cad(0x3720,1)
  driver=4097
  rider=bool(i%2)
  colours={oid:(c>>3)-2 for oid,parent,c,*_ in vm.records()}
  vm.func(1032,2,lambda oid,request:colours.get(vm.name(oid),-1))
  vm.run()
  from road_checks import fields
  assert vm.get(*fields(vm,979)[3])[0]==1
  vm.begin_motion(driver,walk=not rider,rider=rider)
  frames=[]
  for j in range(301):
   command=[j*40,j>0,j==1 and rider,100 if j else 0,0,0,0,False]
   vm.hits.clear()
   state=vm.tick(*command)
   frames.append([command,state,vm.hits.copy()])
  routes.append([driver,vm.parts,frames])
  print('Climb',i,'height',max(state[1]for _,state,_ in frames),'end',frames[-1][1][:7],flush=True)
 (out/'hill-climbs.json').write_text(json.dumps(routes,separators=(',',':')))

def slopes(main,out):
 climbs(main,out)
 data=[]
 for number in [1,6,7,8]:
  key=f'world/world_{number:03d}'
  vm=Master(main)
  vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
  vm.cad(0x3610,40,32,16,821,1123)
  vm.cad(0x3720,1)
  active=vm.terrain_mode(True)
  assert vm.terrain_mode(True)==active
  restored=vm.terrain_mode(False)
  for (actual,source),(oid,before),(_,during) in zip(vm.ground,restored,active):
   assert vm.name(actual)==oid
   assert before==[list(v[6:]) for v in source],(actual,before)
   assert all(v[1]==0 and v[4]==-1000 for v in during)
  vm.terrain_mode(True)
  data.append([key,active,restored])
  print('Slopes',key,len(active),sum(len(a)for _,a in active),flush=True)
  if number!=1:continue
  colours={oid:(c>>3)-2 for oid,parent,c,*_ in vm.records()}
  vm.func(1032,2,lambda oid,request:colours.get(vm.name(oid),-1))
  vm.run()
  vm.begin_motion(1446)
  frames=[]
  for i in range(361):
   command=[40*i,False,False,0,0,False,0,False]
   vm.hits.clear()
   state=vm.tick(*command)
   frames.append([command,state,[[vm.name(k),vm.name(v)]for k,v in vm.hits]])
   if i in (0,230,231,251,360):print('Hill driver',i,state[:8],vm.hits,flush=True)
  (out/'hill-route.json').write_text(json.dumps([1446,list(map(vm.name,vm.parts)),frames,None,key],separators=(',',':')))
 (out/'slope-reference.json').write_text(json.dumps(data,separators=(',',':')))

def terrain_contacts(main,out):
 import random
 vm=Master(main)
 vm.load_world(vrt.read('analysis/game/content/world/world_001.lca'))
 vm.cad(0x3610,40,32,16,821,1123)
 vm.cad(0x3720,1)
 vm.terrain_mode(True)
 root=vm.lookup[4095]
 rng=random.Random(2976)
 probes=[]
 for i in range(321):
  pos=[2013147,15,2014525]if not i else [2013147+rng.randint(-480,920),rng.randint(0,150),2014525+rng.randint(-480,920)]
  angles=[-659,-27489,0]if not i else [rng.randint(-2048,2048),rng.randint(-32768,32767),rng.randint(-2048,2048)]
  vm.set(root[0]+38,'3i',*pos)
  vm.set(root[3]+4,'3h',*angles)
  vm.cad(0x13840,4095)
  probes.append([2976,pos,angles,vm.name(vm.return_value),vm.name(vm.get(base+0x3b97c,'H')[0])])
  if not i:print('Terrain case',probes[0],flush=True)
 (out/'terrain-contacts.json').write_text(json.dumps(probes,separators=(',',':')))

def walking(main,out):
 runs=[]
 for number,who,dx,dz,steer in [(1,3219,-8160,14960,0),(1,3219,7400,2560,0),(1,3219,-8140,18800,0),(3,1090,0,0,0),(4,990,0,0,0),(1,3219,0,0,0),(1,3219,240,120,13),(4,990,760,30,0),(3,1090,-120,0,20)]:
  key=f'world/world_{number:03d}'
  vm=Master(main)
  vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
  vm.cad(0x3610,40,32,16,821,1123)
  vm.cad(0x3720,1)
  colours={oid:(c>>3)-2 for oid,parent,c,*_ in vm.records()}
  vm.func(1032,2,lambda oid,request:colours.get(vm.name(oid),-1))
  vm.run()
  vm.begin_motion(next((new for new,old in vm.remap.items()if old==who),who),walk=True)
  body=vm.lookup[vm.driver][0]
  x,y,z=vm.get(body+38,'3i')
  vm.set(body+38,'3i',x+dx,y,z+dz)
  frames=[]
  for i in range(185):
   command=[40*i,i>0,False,100 if 0<i<113 else -80 if i>130 else 0,steer if 42<i<108 else 0,i==113,0,False]
   vm.hits.clear()
   state=vm.tick(*command)
   frames.append([command,state,[[vm.name(k),vm.name(v)]for k,v in vm.hits]])
  hits={v for _,_,tests in frames for k,v in tests if v}
  print('Walking',key,who,(dx,dz),len(frames),hits,max(s[1]for _,s,_ in frames),flush=True)
  runs.append([who,list(map(vm.name,vm.parts)),frames,[dx,dz,steer],key])
 (out/'walk-reference.json').write_text(json.dumps(runs,separators=(',',':')))
def probe(main,out):
 import random
 vm=Master(main)
 vm.cad(0x3610,40,32,16,821,1123)
 vm.cad(0x3720,1)
 vm.turn(1168,vm.get(*vm.prop(1168,'LastRot'))[0])
 tree=vm.tree()
 rng=random.Random(8422)
 poses=[]
 root=vm.lookup[4095]
 for oid,flags,(w,h,d,x,y,z),rot,children in tree:
  if oid==4095 or not h:continue
  for i in range(96):
   if w>=6000:
    pos=[x+w//2,max(0,32*(i%4-1)),z+d//2]
    axis=int(w>d)*2
    side=1 if (x,z)[axis//2]<2005000 else 0
    pos[axis]=(x,z)[axis//2]+6000*side-(240,380)[axis//2]+rng.randint(-550,550)
   else:
    pos=[x+rng.randint(-490,w+10),y+rng.randint(-10,h+10)if i%2 else 16+y,z+rng.randint(-760,d+10)]
   angles=[rng.randint(-5120,5120)if i%5==1 else 0,rng.randint(-32768,32767)if i%3 else 0,rng.randint(-5120,5120)if i%5==2 else 0]
   vm.set(root[0]+38,'3i',*pos)
   vm.set(root[3]+4,'3h',*angles)
   vm.cad(0x13840,4095)
   poses.append([oid,pos,angles,vm.return_value,vm.get(base+0x3b97c,'H')[0]])
  print('Driving near',oid,len(poses),flush=True)
 (out/'probe-reference.json').write_text(json.dumps(poses,separators=(',',':')))
def impacts(main,out):
 runs=[]
 for start in [(-2520,1020,0),(1000,2950,0),(-3000,-1670,0),(-4400,-1370,0),(-4240,1840,0),(2380,5800,0),(1920,-3080,0),(-1350,600,15),(-3780,500,-15),(1800,2730,14)]:
  vm=Master(main)
  vm.cad(0x3610,40,32,16,821,1123)
  vm.cad(0x3720,1)
  runs.append(vm.drive(None,None,start))
 (out/'impact-reference.json').write_text(json.dumps(runs,separators=(',',':')))
def build_commands(main,out):
 import movement_checks,instruction_checks,figure_checks,manipulate_checks,cursor_checks,seed_checks
 instruction_checks.record(main,out)
 movement_checks.record(main,out,Master)
 seed_checks.record(main,out,Master)
 cursor_checks.record(main,out,Master)
 cursor_checks.record(main,out,Master,edges=True)
 manipulate_checks.record(main,out,Master)
 figure_checks.record(main,out,Master)

def record(out):
 main=vrt.read('analysis/game/content/world/creator.vrt')
 from model_checks import Model
 import schedule_checks
 schedule_checks.record(out,main,Master)
 import stud_checks
 stud_checks.record(out,Master(main))
 build_commands(main,out)
 effects(main,out)
 slopes(main,out)
 control_route(main,out)
 terrain_contacts(main,out)
 walking(main,out)
 probe(main,out)
 impacts(main,out)
 renderer=Model()
 frames=[]
 result={}
 for key in ['start']+[f'world/world_{i:03d}'for i in range(10)]+['myworlds/u0001-target']:
  result[key]=sample(main,key,renderer,frames)
 frames.sort(key=lambda r:len(r))
 (out/'driver-play.json').write_text(json.dumps(frames,separators=(',',':')))
 (out/'play-reference.json').write_text(json.dumps(result,separators=(',',':')))

if __name__=='__main__':
 import sys
 out=Path('analysis/cad')
 if '--effects' in sys.argv:
  effects(vrt.read('analysis/game/content/world/creator.vrt'),out)
 elif '--drive' in sys.argv:
  from model_checks import Model
  frames=[]
  main=vrt.read('analysis/game/content/world/creator.vrt')
  build_commands(main,out)
  slopes(main,out)
  terrain_contacts(main,out)
  control_route(main,out)
  walking(main,out)
  probe(main,out)
  impacts(main,out)
  data=sample(main,'start',Model(),frames)
  print('Hits',[(cmd[0],hits)for cmd,state,hits in data['drive'][2]if any(v for k,v in hits)])
  (out/'drive-reference.json').write_text(json.dumps(data,separators=(',',':')))
 else:record(out)
