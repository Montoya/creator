"""Feed complete mouse gestures to the disc's Master Controller program."""
from pathlib import Path
import json
import vrt
from undo_checks import Editing
from road_checks import read,fields
from scl_checks import markers,counters
from native_checks import base

class Controller(Editing):
 def setup(self,raw,incoming=False):
  self.load_world(raw)
  if incoming:
   # The first object is a stand-in for the result of import() or
   # dup(). It joins the scene when SCL calls adopt, after LegoInit.
   root=self.lookup[0][0]
   node=root+self.get(root+8,'i')[0]
   other=node+self.get(node+12,'i')[0]
   self.incoming=self.get(node+6,'H')[0]
   self.original=self.get(other+6,'H')[0]
   self.set(root+8,'i',other-root)
   def adopt(parent,child):
    assert (parent,child)==(0,self.incoming),(parent,child)
    self.set(root+8,'i',node-root)
    return 0
   self.func(294,2,adopt)
  self.cad(0x3610,40,32,16,821,1123)
  self.cad(0x42c0,*(self.get(*self.prop(953,k))[0]for k in ('Minimum X','Minimum Z','Maximum X','Maximum Z')))
  self.controls()
  self.bind_intersection()
  self.test_id=0
  # Unlink's return type is an object (1), MoveBy returns a scalar (0).
  push=self.hooks[base+0x1220]
  def typed():
   kind=self.arg(0)
   status=push()
   if not self.direct:
    n=self.get(0x53ed12,'h')[0]-1
    self.set(0x53ec40+2*n,'h',kind)
   return status
  self.hooks[base+0x1220]=typed
  self.sounds=[]
  self.clock=2000
  self.channel=0
  self.set(0x4fc5b0,'II',0,2000)
  for code,fn in enumerate(json.loads(Path('analysis/cad/bindings.json').read_text()).values(),1024):
   if code in (1031,1032,1034,1035,1036,1037,1039,1045,1053,1064):
    self.set(0x50e8b0+4*(code-1024),'I',int(fn,16))
  self.func(1026,2,lambda *_:None)
  self.func(1033,5,self.mouse3d)
  self.func(1040,0,lambda:self.buttons)
  self.func(1046,0,lambda:self.modifier)
  self.func(476,0,lambda:self.x)
  self.func(477,0,lambda:self.y)
  self.func(478,0,lambda:self.buttons)
  self.func(379,0,lambda:0)
  self.set(0x58bae2,'h',177)
  self.set(0x58bae6,'h',177)
  self.set(0x58bb12,'hh',16384,8192)
  self.set(0x58bb16,'3i',2002480,1024,2003600)
  self.set(self.lookup[1023][0]+42,'i',974)
  self.set(markers+1,'b',0)
  self.set(counters+4,'i',40)
  self.set(*self.prop(885,'Mouse'),1)
  self.set(*fields(self,889)[0],0)
  self.program=self.lookup[913][6]+4
  self.locals=fields(self,913)
 def mouse3d(self,mode,obj,x,y,z):
  self.calls.append(mode)
  if mode in (2,3):self.set(obj,'H',self.hitid)
  for i,ptr in enumerate((x,y,z)):
   if mode in (2,3)or(mode==1)==(i==1):self.set(ptr,'i',self.point[i])
  return (6 if self.hitid else 0)if mode==3 else 1
 def frame(self,x,y,buttons,modifier,hitid,point):
  self.buttons,self.modifier,self.x,self.y,self.hitid=buttons,modifier,x,y,hitid
  self.point=point
  self.clock+=40
  self.set(0x54f890,'H',913)
  self.calls=[]
  self.sounds=[]
  try:pc=self.run(self.program)
  except Exception:
   print('Failed',self.calls,self.get(0x53ec40,'4H'),self.get(0x542fe0,'4i'),self.hits[-5:],self.groups[-3:],self.selected(),self.get(0x59dc44,'8h'),flush=True)
   raise
  movement=read(self,self.locals[18:22])
  def position(id):
   p=self.lookup[id][0]
   v=[0,0,0]
   while p and self.get(p+6,'H')[0]:
    v=[a+b for a,b in zip(v,self.get(p+38,'3i'))]
    p=self.get(p+16,'I')[0]
   return v
  return [pc,self.calls,movement,self.selected(),self.sounds,[position(i)for i in [4097,4100,4103]]]

def drags(main,data,folder):
 # A horizontal drag always goes through 04936, even when Tilt_Horizon
 # leaves the camera alone. Vary the input on that very first sample.
 # Probe a wall on both sides and hold still with the button depressed.
 base=(2002480,96,2005280)
 paths=[
  [(160,192,0)]*6,
  [(160,96,240),(240,96,160),(240,96,0),(0,-96,0)],
  [(0,-192,0)]*3+[(0,0,0),(0,160,0)]*2+[(0,-192,0)]*3,
  [(4000,0,5520),(4000,0,5680),(4000,0,5760),(4000,0,6000)]+[(4000,0,6080)]*6+[(4000,0,5520)]*3,
  [(3520,0,6080),(3680,0,6080),(3760,0,6080)]+[(4000,0,6080)]*4+[(4320,0,6080)]*4,
  [(-160,32,320)],
  [(80*i,32*i,80*i)for i in range(1,14)],
  [(160,0,0),(320,0,0),(320,-128,0),(0,256,0),(0,0,0)]
 ]
 result=[]
 for button,modifier in [(1,0),(2,0),(1,4),(2,4)]:
  for path in paths:
   vm=Controller(main)
   vm.setup(data)
   commands=[]
   def step(x,y,b,pt):
    query=[x,y,b,modifier,4098,pt]
    commands.append([query,vm.frame(*query)])
   step(142,125,button,base)
   for point in path:
    x,y=142+max(3,point[0]//64),125-point[1]//16
    coords=[p+d for p,d in zip(base,point)]
    step(x,y,button,coords)
   step(x,y,0,coords)
   result.append(commands)
 (folder/'drag-frames.json').write_text(json.dumps(result,separators=(',',':')))
 print('Master drag timing',len(result),'gestures',sum(map(len,result)),'frames',flush=True)


def record(folder):
 main=vrt.read('analysis/game/content/world/creator.vrt')
 data=vrt.read(folder/'placement/2.lca')
 drags(main,data,folder)
 sequences=[]
 for button in (1,2):
  for modifier in (0,4):
   for final in (0,4):
    for delta in (0,1,2,3,-2,-3):
     vm=Controller(main)
     vm.setup(data)
     commands=[]
     def event(x,y,key,shift,hit,point=(2002480,96,2005280)):
      args=[x,y,key,shift,hit,point]
      try:result=vm.frame(*args)
      except Exception:
       print('Gesture',button,modifier,final,delta,args,flush=True)
       raise
      commands.append([args,result])
     for k in range(2):
      # Both a direct press and a slide from empty ground.
      if k:
       event(51,61,button,final,0)
       event(72,81,button,final,0)
      event(142,125,button,modifier,4098)
      event(142+delta,125-delta,button,final,4098)
      if abs(delta)>2:
       event(142+delta,125-delta,button,final,4098)
       event(142+delta*3,125+delta,button,final,4098,[2002560,192,2005360])
      event(142+delta,125-delta,0,final,4098)
      event(142+delta,125-delta,0,0,0)
      event(224,179,button,final,4101,[2006480,96,2011360])
      event(224,179,0,modifier,4101,[2006480,96,2011360])
     sequences.append(commands)
 (folder/'mouse.json').write_text(json.dumps(sequences,separators=(',',':')))
 print('Master Controller',len(sequences),'gestures',sum(map(len,sequences)),'frames',flush=True)
if __name__=='__main__':record(Path('analysis/cad'))
