"""Exercise complete control programs in SS3DLEGO's x86 SCL interpreter.

The script data and object heap have no execute permission. All clock,
keyboard and joystick inputs are deterministic. No host device is used.
"""
from pathlib import Path
import json,random,struct,math
from unicorn import UC_HOOK_CODE,UC_PROT_READ,UC_PROT_WRITE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP,UC_X86_REG_FP0,UC_X86_REG_FPSW
from engine_checks import Engine
from native_checks import arena,stack
import vrt

program=arena+0x40000
markers=0x525d00
counters=0x55dbe0
timer=arena+0x70000
cfg=arena+0x30000
keymem=arena+0x18000
properties=arena+0x20000
device=keymem+0x1000
joystick=properties+42+46

class Interpreter(Engine):
 script_limit=6000000
 def __init__(self,main):
  super().__init__()
  self.clock=1000
  self.main=main
  self.set(0x4a69b0,'I',0x4a3430)
  self.intercept(0x4a3430,lambda:self.real(math.floor))
  self.intercept(0x4a3552,lambda:self.real(math.sqrt))
  self.keys(main)
  self.source={node['id']:attrs[6]for node,_,_,attrs in vrt.objects(vrt.section(main,'WLD')).values() if 6 in attrs}
  self.set(0x50d0b4,'I',timer)
  self.set(0x59d9a8,'I',40)
  self.set(0x4a6c44,'I',0x4a3400)
  self.intercept(0x4a3400,lambda:self.clock)
  for i,fn in enumerate((abs,None,None,None,None,math.pow,math.log,math.log10,math.exp,math.sin,math.cos,math.tan,math.asin,math.acos,math.atan,math.atan2)):
   if fn:self.intercept(0x4a355e+6*i,lambda fn=fn:self.real(fn))

 def real(self,fn):
  # CRT double parameters are on the stack, the result occupies ST(0).
  ptr=self.cpu.reg_read(UC_X86_REG_ESP)+4
  args=self.get(ptr,'2d' if fn in (math.pow,math.atan2)else 'd')
  x=fn(*args)
  sw=self.cpu.reg_read(UC_X86_REG_FPSW)
  top=((sw>>11)-1)&7
  self.cpu.reg_write(UC_X86_REG_FPSW,(sw&~0x3800)|(top<<11))
  sig,e=math.frexp(abs(x))
  self.cpu.reg_write(UC_X86_REG_FP0+top,(int(sig*2**64),((e+16382)|(32768 if x<0 else 0))if x else 0))
  return 0

 def keys(self,main):
  data=vrt.section(main,'CFG')
  self.cpu.mem_write(cfg,data)
  self.set(0x50d12c,'I',cfg)
  self.set(0x50d148,'I',0)
  self.call(0x409350,0)
  self.scans=[i for i,x in enumerate(self.get(0x55dd00,'1024I')) if x&65535]
  assert len(self.scans)==35
  p=256
  while p+4<=len(data):
   k,n=struct.unpack_from('<HH',data,p)
   if k==65535:break
   if k==9:self.set(0x542ac0+4*data[p+4],'I',cfg+p+5)
   p+=n
  self.set(0x5505c0,'I',device)
  self.set(device+36,'I',keymem)
  # The keyboard programs update property 31 of the speed controller.
  prop=next(a[31]for node,_,_,a in vrt.objects(vrt.section(main,'WLD')).values()if node['id']==978)
  self.set(properties,'HH',31,4+len(prop))
  self.cpu.mem_write(properties+4,prop)
  self.set(0x58bd40+978*2,'h',31)
  self.set(0x563b40+978*4,'I',properties+0x800)
  self.set(properties+0x800+31*4,'I',properties)
  self.intercept(0x4a3576,self.compare)
  self.set(0x4a69c8,'I',0x4a3410)
  self.set(0x4a69d4,'I',0x4a3576)
  self.intercept(0x4a3410,lambda:self.compare(self.arg(2)))
  self.intercept(0x4a3420,self.pad)
  self.set(0x50e8b0+20*4,'I',0x4a3420)
  self.intercept(0x4a3564,lambda:abs(self.get(self.cpu.reg_read(UC_X86_REG_ESP)+4,'i')[0]))

 def world(self):
  world=0x700000
  tables=0x900000
  w=vrt.section(self.main,'WLD')
  assert len(w)<tables-world
  self.cpu.mem_map(world,0x300000,UC_PROT_READ|UC_PROT_WRITE)
  self.lookup={}
  self.map_objects(world,w)
  self.set(0x50d01c,'h',0)
  self.set(0x53e2c0,'h',0)
  self.set(0x59dd80,'I',timer+100)
  self.set(timer+102,'h',1024)
  self.set(0x50d054,'H',0x8000)
  self.set(0x55dce0,'I',timer+200)
  self.set(*self.prop(885,'Mouse'),1)
  self.set(*self.prop(1024,'ATTACHED'),0)
  self.set(*self.prop(1125,'DISPLAY VIEWPOINTS'),0)
  self.events=[]
  self.func(695,1,lambda n:None)
  self.func(1262,2,lambda i,v:self.events.append([i,v]))
  self.func(1033,5,lambda mode,*args:self.output(args,self.target,'hiii'))
  self.func(1062,7,lambda obj,*args:self.output(args,self.box))

 def object_table(self,oid):
  assert 0<=oid<4096
  return 0x900000+oid*256

 world_regions=((0x700000,0x900000),)
 def map_objects(self,world,w):
  assert any(start<=world and world+len(w)<end for start,end in self.world_regions)
  self.cpu.mem_write(world,w)
  nodes=vrt.objects(w)
  parents=vrt.parent_offsets(nodes)
  for p,(node,child,nxt,attrs)in nodes.items():
   oid=node['id']
   table=self.object_table(oid)
   assert max(attrs)<64
   parent=world+parents[p] if parents[p] else 0
   self.set(world+p+16,'IIh',parent,table,max(attrs))
   lookup=self.lookup[oid]={}
   index=[0]*64
   for tag,body in attrs.items():
    lookup[tag]=index[tag]=world+p
    p+=4+len(body)
   self.set(0x563b40+oid*4,'I',table)
   self.set(0x58bd40+oid*2,'h',max(attrs))
   self.set(table,'64I',*index)

 def output(self,args,values,formats='iiiiii'):
  assert len(args)==len(values)
  for addr,value,fmt in zip(args,values,formats):
   assert program<=addr<program+0x10000,hex(addr)
   self.set(addr,fmt,value)
  return 1

 def prop(self,oid,name):
  rec=self.lookup[oid][31]
  for i in range(self.get(rec+4,'H')[0]):
   p=rec+8+i*46
   if vrt.text(self.cpu.mem_read(p+2,32))==name:
    return p+34,['i','I','f','h'][self.get(p,'H')[0]]
  raise KeyError((oid,name))

 def func(self,code,argc,fn,kind=0):
  def process():
   n=self.get(0x53ed12,'h')[0]-argc
   assert n>=0
   result=fn(*self.get(0x542fe0+4*n,str(argc)+'i'))
   if result is not None:
    self.set(0x53ec40+n*2,'h',kind)
    self.set(0x542fe0+n*4,'i',result)
    n+=1
   self.set(0x53ed12,'h',n)
   return 0
  address=0x4a3100+len(self.hooks)
  assert address<0x4a3400
  self.set((0x4b1138+4*code)if code<1024 else (0x50e8b0+4*(code-1024)),'I',address)
  self.intercept(address,process)

 def pad(self):
  n=self.get(0x53ed12,'h')[0]-5
  assert n>=0
  x,y,_,buttons,_=self.get(0x542fe0+4*n,'5I')
  for addr,value in zip((x,y,buttons),self.axes):
   assert program<=addr<program+0x10000 or 0x700000<=addr<0x900000
   self.set(addr,'i',value)
  self.set(0x53ed12,'h',n)
  return 0

 def compare(self,n=128):
  a,b=(bytes(self.cpu.mem_read(self.arg(i),n)).split(bytes(1))[0]for i in (0,1))
  return (a>b)-(a<b)

 def send(self,keys):
  # 47F097 scans 256 hardware codes. A held button has state bit 1.
  self.cpu.mem_write(keymem,bytes(256))
  for scan in keys:
   flags=2|(16 if scan&256 else 32 if scan&512 else 0)
   self.set(keymem+(scan&255),'B',flags)
  self.scan(keys)

 def scan(self,keys):
  self.set(0x50d074,'2H',0,0)
  self.set(stack+28,'I',0)
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  self.cpu.emu_start(0x47f097,0x47f167,count=80000)
  assert self.cpu.reg_read(UC_X86_REG_EIP)==0x47f167
  for i in range(self.get(0x50d074,'h')[0]):
   command=self.get(0x53ed20+6*i,'I')[0]
   self.call(0x47f550,command)
   assert not self.get(0x59dc44,'h')[0],(keys,hex(command),self.get(0x59dc44,'h'),hex(self.get(0x59d970,'I')[0]))

 def intercept(self,addr,fn):
  self.hooks[addr]=fn
  self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=addr,end=addr)

 def load(self,oid):
  source=self.source[oid]
  self.cpu.mem_write(program,source)
  self.cpu.mem_write(markers,bytes(32))
  self.cpu.mem_write(counters,bytes(128))
  self.set(0x4fc5b0,'II',self.clock,self.clock)
  self.set(0x59d954,'I',0)
  self.fields=[]
  if source[0]==15:
   for i in range(source[1]):
    kind,offset=struct.unpack_from('<BH',source,4+3*i)
    self.fields.append((kind,program+4+offset))

 def run(self,p=program):
  self.set(0x53ed12,'H',0)
  self.set(0x52dae8,'H',0)
  self.set(0x525e14,'I',0)
  self.set(0x52db24,'I',0)
  self.set(stack,'II',self.stop,p)
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  try:
   self.cpu.emu_start(0x422216,self.stop,count=self.script_limit,timeout=0 if self.script_limit else 30000000)
   assert self.cpu.reg_read(UC_X86_REG_EIP)==self.stop
   status=self.get(0x59dc44,'h')[0]
   assert status==0,status
  except Exception:
   print('Stack',*(hex(x)for x in self.get(self.cpu.reg_read(UC_X86_REG_ESP),'15I')),'marker',self.get(markers+6,'b'),flush=True)
   print('Interpreter stopped',hex(self.cpu.reg_read(UC_X86_REG_EIP)),'at byte',self.get(0x59d970,'I')[0]-p,flush=True)
   raise
  wait=self.get(0x525e14,'I')[0]
  return self.get(wait,'I')[0]+wait-p if wait and self.get(wait,'I')[0]else 0

def cursors(vm):
 rng=random.Random(888)
 results=[]
 for held in [[(0,2),(1,1),(0,24),(-1,1),(0,8)],[(1,165),(0,25),(-1,155),(0,9)],[(2,52),(0,41),(-2,24),(0,30)],[(1,19),(2,24),(1,5),(-1,1),(0,3),(-2,52),(0,30)],[(rng.randrange(-2,3),rng.randrange(1,23))for _ in range(21)]]:
  vm.load(888)
  vm.set(markers+1,'b',1)
  sequence=[]
  for direction,frames in held:
   for j in range(frames):
    vm.clock+=40
    drive=direction if abs(direction)==1 else 0
    steer=direction//2 if abs(direction)==2 else 0
    vm.set(markers+14,'bb',drive,steer)
    pc=vm.run()
    vals=vm.get(counters+40,'3i')
    sequence.append([vm.clock,drive,steer,pc,*vals])
  results.append(sequence)
 return results

def commands(vm):
 cases=[]
 for play in (0,1):
  for scan in vm.scans:
   vm.load(888)
   vm.set(markers+1,'b',play)
   vm.set(joystick,'h',7)
   vm.send([scan])
   cases.append([play,scan,list(vm.get(markers,'16b')),vm.get(joystick,'h')[0]])
 return cases

def build_directions(vm):
 # Scan keys that write marker 11 together. The modifier bank selects
 # the command, but it does not change the physical ordering.
 codes=[72,75,77,80,104,105,107,109,112,113,584,587,589,592,616,619,621,624]
 def read(held):
  vm.load(888)
  vm.send(held)
  return vm.get(markers+11,'B')[0]
 trials=[]
 for first in codes:
  for second in codes:
   if first%256==second%256:continue
   for lift in (first,second):
    trials.append([[first,second,-lift,-(second if first==lift else first)],
     [read([first]),read([first,second]),read([second if first==lift else first]),read([])]])
 return trials

def keyboard(vm):
 rng=random.Random(0x47f097)
 steps=[([104],70),([104,109],15),([109],33),([],12),([112],35),([57],3),([107,109],4),([104,112],2)]
 choices=[[],[104],[107],[112],[109],[104,107],[104,109],[107,112],[57],[109,112],[104,107,109,112]]
 steps.extend((rng.choice(choices),rng.randrange(1,20))for _ in range(60))
 vm.load(888)
 vm.set(markers+1,'b',1)
 cases=[]
 for keys,n in steps:
  for _ in range(n):
   vm.clock+=40
   vm.send(keys)
   pc=vm.run()
   vals=vm.get(counters+40,'3i')
   cases.append([vm.clock,keys,pc,*vals,*vm.get(markers+14,'2b'),vm.get(markers+9,'b')[0]])
 return cases

def speeds(vm):
 w=vrt.section(vrt.read('analysis/game/content/minifig/minifig_0.lca'),'WLD')
 prop=next(a[31]for node,_,_,a in vrt.objects(w).values()if node['id']==1)
 obj=arena+0x8000
 vm.set(0x58bd40+2,'h',31)
 vm.set(0x563b40+4,'I',obj-256)
 vm.set(obj-256+4*31,'I',obj)
 vm.set(obj,'HH',31,len(prop)+4)
 vm.cpu.mem_write(obj+4,prop)
 fields={}
 for i in range(vm.get(obj+4,'H')[0]):
  p=obj+8+46*i
  kind=vm.get(p,'H')[0]
  name=vrt.text(vm.cpu.mem_read(p+2,32))
  fields[name]=(p+34,['i',None,'f','h'][kind])
 string=obj+vm.get(fields['CONTROLLER'][0],'I')[0]
 vm.load(978)
 rng=random.Random(978)
 results=[]
 for i in range(768):
  control=i%5!=0
  driver=i%3+1
  speed=rng.choice((0,0,.5,-.25,23,-28,36,-40))
  reverse,stopped=rng.randrange(2),int(i%11==0)
  angles=[rng.randint(-16000,16000)for _ in range(3)]if i%4 else [0,0,0]
  y=rng.choice((0,32,300,860))
  vm.obj(2,[2000000,y,2000000],[160,96,160],angles,[80,48,80])
  vm.cpu.mem_write(string,b'USER'+bytes(1)if control else b'AUTOMATIC'+bytes(1))
  for name,val in [('TYPE',driver),('SPEED',speed),('REVERSE',reverse),('STOPPED',stopped),('HIT BRAKES',0)]:
   addr,fmt=fields[name]
   vm.set(addr,fmt,val)
  pad=i%3==1
  vm.axes=[rng.randint(0,65535),rng.randint(0,65535),int(i%17==0)] if pad else [32768,32768,0]
  vm.set(joystick,'h',int(pad))
  thrust=rng.choice((0,1,90,120,-90,-1,-110,154))
  steer=rng.choice((0,14,-14,-10,2,40,-46,8))
  pitch=rng.randint(-30,30)
  brake=int(i%13==0)
  vm.set(counters+40,'3i',thrust,steer,pitch)
  vm.set(markers+9,'b',brake)
  time=rng.choice((.04,.05,.08,.02,.024))
  data={0:1,1:2,2:time,3:int(driver==3),4:0,10:rng.randrange(4),11:rng.randrange(2),12:rng.choice((1,-1))}
  for index,val in data.items():
   k,addr=vm.fields[index]
   vm.set(addr,['b','h','h','i','i','f','H'][k&31],val)
  args=[control,driver,speed,reverse,stopped,y,angles,pad,vm.axes,thrust,steer,pitch,brake,data]
  vm.run()
  result=[*vm.get(counters+40,'3i'),vm.get(markers+9,'b')[0],vm.get(vm.fields[4][1],'i')[0]]
  for name in ('SPEED','REVERSE','HIT BRAKES'):result.append(vm.get(*fields[name])[0])
  results.append([args,result])
 return results

def navigation(vm):
 vm.world()
 pos=vm.lookup[1023][0]+38
 yaw=vm.lookup[1024][3]+6
 pitch=0x58bb34
 results=[]
 rng=random.Random(936)
 mouse=random.Random(935)
 for i in range(360):
  continuing=i>=160 and i%20!=0
  drift=[]
  action=rng.randrange(2,12)if continuing else 2+i%10
  held=23 if action!=11 else 1
  focus=[2006019,0,2014019]
  distance=10000
  phi,theta=4551,0
  if i>=10:
   held=rng.choice([0,1,6,13,18,26,51,90]) if action!=11 else rng.choice([1,2,33])
   focus=[2006000+rng.randrange(-20000,20000),rng.choice([0,50,117,1399,5500]),2014000+rng.randrange(-20000,20000)]
   distance=rng.choice([103,249,1187,3501,8655,15000,9700,26000])
   phi,theta=rng.randrange(3000,12200),rng.randrange(-32768,32768)
  a,b=phi*math.pi/32768,theta*math.pi/32768
  at=[round(x+v*distance)-50 for x,v in zip(focus,[-math.sin(b)*math.cos(a),math.sin(a),-math.cos(b)*math.cos(a)])]
  if not continuing:
   vm.set(pos,'3i',*at)
   vm.set(yaw,'h',theta)
   vm.set(pitch,'h',phi)
  vm.target=[0,2000369,0,2016700]
  vm.box=[2000369,0,2016700,2000,1000,3000]
  if i>=10:
   vm.target=[rng.randrange(2),2006000+rng.randrange(-12000,12000),0,2014000+rng.randrange(-11111,11111)]
   vm.box=[vm.target[1],rng.randrange(8000),vm.target[3],rng.randrange(1,2667),rng.randrange(1,999),rng.randrange(1,4530)]
  if not continuing:
   vm.load(936)
   for n,val in enumerate(focus,3):vm.set(vm.fields[n][1],'i',val)
   for n,val in enumerate(at,22):vm.set(vm.fields[n][1],'i',val)
   vm.set(vm.fields[12][1],'i',distance)
   vm.set(vm.fields[25][1]+2,'3i',*focus)
   for n in (26,28,39,41):
    vm.set(vm.fields[n][1],'f',((phi if n==26 else theta%65536)*360/65536))
  else:
   assert not vm.run()
   vm.clock+=40
   focus=distance=phi=theta=None
   if i>=280:
    # When moving the standard viewpoint with the navigation ball
    # the idle branch integrates the new camera pose every engine tick.
    for j in range(mouse.randrange(1,21)):
     p=[v+mouse.randrange(-150,151)for v in vm.get(pos,'3i')]
     v=max(-10500,min(12800,vm.get(pitch,'h')[0]+mouse.randrange(-160,161)))
     h=(vm.get(yaw,'h')[0]+mouse.randrange(-680,681)+32768)%65536-32768
     vm.set(pos,'3i',*p)
     vm.set(pitch,'h',v)
     vm.set(yaw,'h',h)
     vm.clock+=40
     assert not vm.run()
     drift.append([p,v,h,[vm.get(vm.fields[n][1],'i')[0] for n in (3,4,5,12)]])
  vm.set(markers+6,'b',action)
  frames=[]
  for t in range(130):
   vm.events.clear()
   vm.clock+=40
   vm.set(timer+204,'h',int(t<held))
   pc=vm.run()
   state=[*vm.get(pos,'3i'),vm.get(pitch,'h')[0],vm.get(yaw,'h')[0]]
   state.extend(vm.get(vm.fields[n][1],'i')[0]for n in [3,4,5,12])
   frames.append([vm.clock,pc,*state,vm.events.copy()])
   if not pc:break
  assert not pc,(action,frames[:2],frames[-2:])
  results.append([[action,held,focus,distance,phi,theta,vm.target,vm.box,drift],frames])
 return results

def horizons(vm):
 vm.world()
 rng=random.Random(887)
 result=[]
 for i in range(128):
  vm.load(887)
  height=[355,455,600,768][i%4]
  vm.set(0x58bae2,'h',(height-1)//2)
  vm.set(0x58bae6,'h',height//2)
  vm.set(0x58bb12,'hh',16384,8192)
  yaw=rng.randrange(-32768,32768)
  pitch=rng.randrange(-6100,7801)
  vm.set(0x58bb30,'h',yaw)
  vm.set(0x58bb34,'h',pitch)
  eye=[2006019,rng.randrange(40,1160),2014019]
  vm.set(0x58bb16,'3i',*eye)
  vm.set(vm.lookup[1023][0]+42,'i',eye[1]-50)
  # Camera-relative targets whose projections fall on either side of
  # the original 120-pixel margin. Keep forward distances positive.
  d=rng.randrange(190,3900)
  y=rng.randrange(-d//2,d//2)if i%3 else rng.randrange(-d//10,d//10)
  a=yaw*math.pi/32768
  target=[eye[0]-round(d*math.sin(a)),eye[1]+y,eye[2]+round(d*math.cos(a))]
  for n,val in enumerate(target):vm.set(vm.fields[n][1],'i',val)
  assert not vm.run()
  dy=vm.get(vm.fields[3][1],'i')[0]
  new=vm.get(0x58bb1a,'i')[0]
  assert new==eye[1]+dy==vm.get(vm.lookup[1023][0]+42,'i')[0]+50
  result.append([[height,eye,pitch,yaw,target],[dy,vm.get(0x58bb34,'h')[0]]])
 return result

def free_look(vm):
 vm.world()
 rng=random.Random(1024)
 result=[]
 pos=vm.lookup[1023][0]+38
 yaw=vm.lookup[1024][3]+6
 pitch=0x58bb34
 vm.func(1025,1,lambda obj:collision)
 for i in range(640):
  vm.load(1024)
  prev=[2006000+rng.randrange(-27000,27000),rng.randrange(10000),2014000+rng.randrange(-27000,27000)]
  rot=[rng.randrange(-10700,13400),rng.randrange(-32768,32768)]
  vm.set(vm.fields[6][1]+2,'3i',*prev)
  vm.set(vm.fields[18][1]+2,'2f',*(n*360/65536 for n in rot))
  incoming=[v+rng.randrange(-6100,6100)for v in prev]
  turns=[rng.randrange(-15000,15000),rng.randrange(-32768,32768)]
  collision=int(i%3==0)
  enabled=int(i%2==0)
  vm.set(*vm.prop(1024,'COLLIDING'),enabled)
  vm.set(pos,'3i',*incoming)
  vm.set(yaw,'h',turns[1])
  vm.set(pitch,'h',turns[0])
  assert not vm.run()
  result.append([[prev,rot,incoming,turns,enabled,collision],[*vm.get(pos,'3i'),vm.get(pitch,'h')[0],vm.get(yaw,'h')[0]]])
 return result

def lenses(vm):
 vm.world()
 rng=random.Random(0x1024)
 vm.func(149,1,lambda v:vm.set(0x4b4120,'B',v))
 vm.func(1025,1,lambda obj:0)
 results=[]
 for i in range(32):
  vm.load(1024)
  vm.set(markers+1,'b',1)
  vm.set(0x54f890,'h',1024)
  vm.set(0x4b4120,'B',39)
  vm.set(*vm.prop(1024,'ATTACHED'),2)
  vm.set(vm.fields[4][1],'h',-1)
  vm.set(0x58bb34,'3h',4551,0,0)
  vm.set(vm.lookup[1024][3]+4,'3h',0,0,0)
  pos=vm.lookup[1023][0]+38
  eye=[2006000,4800,2005200]
  vm.set(pos,'3i',*(n-50 for n in eye))
  vm.set(0x58bb22,'3i',50,50,50)
  trace=[]
  length=1+i%4
  size=[rng.randint(1,600)for _ in range(3)]
  for f in range(17):
   kind=[1,0,2][(i+f//6)%3]
   vm.set(*vm.prop(1024,'TYPE'),kind)
   parent=None
   chain=[]
   for j in range(length):
    xyz=[rng.randint(-300,300)for _ in range(3)]
    if j+1==length:xyz=[2006000+rng.randrange(-3500,3500),rng.randrange(2000),2005200+rng.randrange(-5000,8000)]
    pivot=[n>>1 for n in size]if i%3==1 else [rng.randint(-400,600)for _ in range(3)]
    turn=[rng.randint(-13500,13500),rng.randint(-32768,32767),rng.randint(-9100,9100)]if i%5 else [0,16384*((j+1)%4-2),0]
    addr=vm.obj(j+2,xyz,size,turn,pivot)
    vm.set(addr+16,'I',0)
    if parent:vm.set(parent+16,'I',addr)
    parent=addr
    chain.append([xyz,pivot,turn])
   vm.clock+=40
   assert not vm.run()
   state=[*vm.get(pos,'3i'),*vm.get(0x58bb22,'3i'),*vm.get(0x58bb34,'3h'),vm.get(vm.lookup[1024][3]+6,'h')[0],vm.get(0x4b4120,'B')[0]]
   trace.append([kind,chain,state])
  results.append([eye,size,trace])
 return results

def record(out):
 vm=Interpreter(vrt.read('analysis/game/content/world/creator.vrt'))
 attached=lenses(Interpreter(vm.main))
 print(sum(len(t) for _,_,t in attached),'mounted camera frames',flush=True)
 (out/'lens-reference.json').write_text(json.dumps(attached,separators=(',',':')))
 free=free_look(Interpreter(vm.main))
 tilt=horizons(Interpreter(vm.main))
 print(len(free),'free look steps and',len(tilt),'horizon adjustments in the SS3D interpreter',flush=True)
 views=navigation(Interpreter(vm.main))
 directions=build_directions(vm)
 bindings=commands(vm)
 keys=keyboard(vm)
 inputs=cursors(vm)
 driving=speeds(vm)
 print(sum(len(a[1])for a in views),'camera frames in the SS3D interpreter',flush=True)
 print(len(driving),'update speed calls in the SS3D interpreter',flush=True)
 print(len(bindings),'CFG bindings,',len(keys),'frames of key scanning',flush=True)
 print(sum(map(len,inputs)),'cursor frames in the SS3D interpreter',flush=True)
 (out/'scl-reference.json').write_text(json.dumps({'cursor':inputs,'directions':directions,'bindings':bindings,'keys':keys,'speed':driving,'navigation':views,'tilt':tilt,'free':free},separators=(',',':')))

if __name__=='__main__':record(Path('analysis/cad'))
