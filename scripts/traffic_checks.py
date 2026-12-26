"""Replay groups of moving actors with the disc's own scheduler and CAD.

Keep the cooperating traffic programs, terrain, object hierarchy and
road network in one shared viewer. No Windows services are available.
"""
import json
from pathlib import Path
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP
from native_checks import stack
from play_checks import Master
import vrt

# Driver, active movement child, face, motion. Ignore unrelated screens
# and controls so no Win32 UI calls are reached by the interpreter.
scenes={
 'start':[(2340,2342,2345,2),(869,875,884,2),(2266,2268,2271,2),(1088,1091,1094,3)],
 'world/world_003':[(1090,1091,1096,1),(836,881,892,2),(2767,2769,2772,2),(1507,1509,1512,2)],
 'world/world_004':[(990,991,995,1),(912,919,925,2),(1106,1108,1111,2),(836,845,851,3)],
 'world/world_001':[(3219,3220,3224,1),(3256,3257,3261,1),(3311,3312,3316,1),(3348,3349,3353,1)]
}

class Traffic(Master):
 def click(self,obj,button):
  if obj not in self.clicks:return 0
  self.clicks.remove(obj)
  return 1
 def prepare(self,key):
  if key!='start':self.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
  self.cad(0x3610,40,32,16,821,1123)
  self.cad(0x3720,1)
  if key=='start':
   self.turn(1168,self.get(*self.prop(1168,'LastRot'))[0])
  else:
   colours={oid:(c>>3)-2 for oid,parent,c,*_ in self.records()}
   self.func(1032,2,lambda oid,request:colours.get(self.name(oid),-1))
   self.run()
  actual={original:id for id,original in self.remap.items()}
  handles=[([actual.get(o,o)for o in row[:3]],row[3])for row in scenes[key]]
  self.begin_motion(handles[0][0][0],walk=handles[0][1]==1)
  self.follow(handles)
 def follow(self,handles):
  self.actors=[]
  self.allowed=set()
  self.tracked=[]
  self.clicks=set()
  self.hit=False
  self.clicked=False
  for group,kind in handles:
   driver=group[0]
   script=self.lookup[driver][6]+4
   self.set(script+4+self.get(script+11,'H')[0],'b',0)
   root=driver if kind==1 else self.get(self.get(self.lookup[driver][0]+16,'I')[0]+6,'H')[0]
   body=self.lookup[root]
   self.actors.append((driver,kind))
   self.tracked.append((body[0]+38,body[3]+4,[self.prop(driver,name)for name in ('SPEED','TOP SPEED','REVERSE','HIT BRAKES','STOPPED','PHASE')]))
   self.allowed.update(group)
  self.hooks[0x422130]=lambda:0
  self.cpu.hook_add(UC_HOOK_CODE,self.scheduler,begin=0x422130,end=0x422130)
 def scheduler(self,cpu,addr,size,data):
  obj=self.get(0x54f890,'H')[0]
  if obj in self.allowed:
   self.called.append(self.name(obj))
   return
  super().callback(cpu,addr,size,data)
 def step(self,i,clicks):
  self.hits.clear()
  self.sounds.clear()
  self.called=[]
  self.clicks=set(clicks)
  self.clock=2000+i*40
  self.set(stack,'II',self.stop,self.lookup[0][0])
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  try:self.cpu.emu_start(0x421e20,self.stop,timeout=3000000)
  except Exception:
   print('Frame',i,'scripts',self.called,'last PC',hex(self.cpu.reg_read(UC_X86_REG_EIP)),flush=True)
   raise
  assert self.cpu.reg_read(UC_X86_REG_EIP)==self.stop
  assert len(self.called)==len(self.allowed),self.called
  states=[[*self.get(pos,'3i'),*self.get(rot,'3h'),*[self.get(*ref)[0]for ref in fields]]for pos,rot,fields in self.tracked]
  return [list(map(self.name,clicks)),states,[[self.name(actor),self.name(other)]for actor,other in self.hits],self.sounds.copy()]
 def trace_drivers(self,frames=361):
  result=[]
  for i in range(frames):
   clicks=[actor for j,(actor,kind)in enumerate(self.actors)if kind>1 and i in (5+j*2,246+j*5,310)]
   result.append(self.step(i,clicks))
   if not i:order=self.called.copy()
  return order,result

def record(out):
 main=vrt.read('analysis/game/content/world/creator.vrt')
 results={}
 for key in scenes:
  vm=Traffic(main)
  vm.prepare(key)
  order,frames=vm.trace_drivers()
  results[key]=[scenes[key],order,frames]
  print(key,'actor script order',order,flush=True)
  print(key,len(frames),'frames',sum(len(f[2])for f in frames),'collision calls',sum(bool(y) for f in frames for _,y in f[2]),'hits',flush=True)
  (out/'traffic.json').write_text(json.dumps(results,separators=(',',':')))

if __name__=='__main__':record(Path('analysis/cad'))
