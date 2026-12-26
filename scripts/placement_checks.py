"""Trace the original Master Controller with an already decoded LCA object."""
from pathlib import Path
import json
import vrt
from mouse_checks import Controller
from native_checks import base
from road_checks import fields
from scl_checks import markers,counters


def prepare(main,data):
 vm=Controller(main)
 vm.setup(data,incoming=True)
 vm.set(0x50e8b0+4*(1029-1024),'I',base+0x3a80)
 vm.set(counters+4,'i',350)
 vm.set(0x4fc5b0,'II',1000,2000)
 vm.set(0x4b4130,'h',256)
 vm.events=[]
 vm.reset=[]
 vm.func(1262,2,lambda *args:vm.events.append(args))
 vm.func(695,1,lambda *_:None)
 vm.func(130,1,lambda obj:vm.reset.append(obj))
 vm.buttons=vm.modifier=vm.x=vm.y=vm.hitid=0
 vm.sounds=[]
 vm.calls=[]
 return vm


def copy(main,data,follow=False):
 vm=prepare(main,data)
 vm.choose(vm.original,7,False)
 vm.cad(0x3d60)
 original=vm.return_value
 vm.do(2)
 def dup(oid):
  assert oid==original
  return vm.incoming
 vm.func(689,1,dup,1)
 vm.set(*fields(vm,889)[0],original)
 vm.set(markers,'b',8)
 vm.set(0x54f890,'H',913)
 vm.set(markers+13,'b',0)
 pc=vm.run(vm.program)
 assert vm.calls==[] and pc==0,(pc,vm.calls)
 assert vm.events==[(2,0)],vm.events
 if follow:
  def state(command):
   selected=vm.get(*fields(vm,889)[0])[0]
   start,end=vm.get(base+0x3b9ec,'II')
   pos=vm.get(vm.lookup[selected][0]+38,'3i') if selected else None
   return [vm.clock-1000,command,pos,len(vm.selected()),end-start,vm.get(markers+13,'b')[0],vm.sounds]
  steps=[state(8)]
  for offset,cmd in [(100,22),(350,22),(351,22),(380,21),(710,21),(1090,22)]:
   vm.clock=2000+offset
   vm.set(markers,'b',cmd)
   vm.events=[]
   vm.sounds=[]
   vm.set(0x54f890,'H',913)
   pc=vm.run(vm.program)
   assert pc==0,pc
   steps.append(state(cmd))
  return steps
 selected=vm.get(*fields(vm,889)[0])[0]
 start,end=vm.get(base+0x3b9ec,'II')
 pos=vm.get(vm.lookup[selected][0]+38,'3i') if selected else None
 return [pos,len(vm.selected()),end-start,vm.sounds,vm.get(markers+13,'b')[0],len(vm.reset)]


def insertion(main,data,path):
 vm=prepare(main,data)
 vm.do(2)
 vm.set(markers,'b',7)
 vm.set(markers+13,'b',0)
 name=vm.lookup[913][31]+vm.get(*vm.prop(913,'LoadBrick'))[0]
 vm.cpu.mem_write(name,b'BRICK.LCA\0')
 vm.hitid=vm.original
 steps=[]
 target=vm.lookup[vm.incoming][0]
 for dx,y,dz,buttons,inside,command in path:
  vm.point=[2006400+dx,y,2011200+dz]
  vm.buttons=buttons
  vm.clock+=40
  vm.set(*vm.prop(885,'Mouse'),inside)
  if command:vm.set(markers,'b',command)
  if vm.get(*vm.prop(300,'Load'))[0]==1:
   vm.set(*vm.prop(300,'BRICK'),vm.incoming)
   vm.set(*vm.prop(300,'Load'),0)
  vm.set(0x54f890,'H',913)
  vm.calls=[];vm.sounds=[];vm.events=[]
  pc=vm.run(vm.program)
  start,end=vm.get(base+0x3b9ec,'II')
  steps.append([pc,vm.get(*vm.prop(300,'Load'))[0],vm.get(markers,'b')[0],vm.get(markers+13,'b')[0],vm.calls,vm.sounds,vm.events,vm.get(target+38,'3i'),end-start])
 return steps


def copy_edges(folder):
 import gc
 root=folder/'copy-range'
 main=vrt.read('analysis/game/content/world/creator.vrt')
 cases=json.loads((root/'cases.json').read_bytes())
 result=[]
 for i,(key,turn,pos) in enumerate(cases):
  if i%3==0:
   print('Copy at edge',i,key,turn,pos,flush=True)
   gc.collect()
  result.append(copy(main,vrt.read(root/f'{i}.lca'),follow=True))
 (root/'copy.json').write_text(json.dumps(result,separators=(',',':')))


def imports(folder):
 root=folder/'placement'
 main=vrt.read('analysis/game/content/world/creator.vrt')
 cases=json.loads((root/'cases.json').read_bytes())
 results=[]
 sample=[0,96,0,0,1,0]
 for i in [2,4,10,51,100,190,250,280,350,400,450,500]:
  key,turn,_=cases[i]
  data=vrt.read(root/f'{i}.lca')
  for button in (1,2,9,99):
   path=[sample]*5+[[80,224,160,0,1,0],[80,96,320,0,0,0],[320,0,400,0,1,0],[288,0,840,0,1,0]]
   action=[288,0,840,button if button<3 else 0,1,0 if button<3 else button]
   path+=[action,[288,0,840,0,1,0]]
   steps=insertion(main,data,path)
   if not results:
    for row in steps:print(row,flush=True)
   results.append([key,turn,path,steps])
 (folder/'load-brick.json').write_text(json.dumps(results,separators=(',',':')))
 print('Full placement',len(results),'sequences',sum(len(r[-1])for r in results),'frames',flush=True)


def record(folder):
 root=folder/'placement'
 main=vrt.read('analysis/game/content/world/creator.vrt')
 cases=json.loads((root/'cases.json').read_bytes())
 result=[]
 for i,(key,turn,_)in enumerate(cases):
  try: row=copy(main,vrt.read(root/f'{i}.lca'))
  except Exception:
   print('Copy',i,key,flush=True)
   raise
  result.append([key,turn,*row])
  if i%50==0 or i==2:print('Copy',i,key,*row,flush=True)
 (folder/'copy.json').write_text(json.dumps(result,separators=(',',':')))
 print(len(result),'copy commands from selection through the end of Master Controller',flush=True)


if __name__=='__main__':
 import sys
 imports(Path('analysis/cad'))
 if '--imports' not in sys.argv:
  record(Path('analysis/cad'))
  copy_edges(Path('analysis/cad'))
