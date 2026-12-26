"""Feed VIS.DEV's hardware-key state into the SS3DLEGO viewer.

Only the Windows key state, focus and ASCII conversion are synthetic.
No OS keyboard hooks or host input devices are installed or accessed.
"""
import json
from pathlib import Path
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_ESP
import vrt
from engine_checks import Engine,arena
from scl_checks import Interpreter,joystick,keymem,markers

class Keyboard(Engine):
 def __init__(self):
  super().__init__('vis.dev')
  self.set(0x10013890,'I',arena)
  self.set(arena+0x3c8,'I',arena+0x900)
  self.set(arena+0x900,'I',arena+0x1000)
  self.set(arena+0x1024,'I',keymem)
  self.set(arena+0x7c0,'I',arena+0x910)
  self.set(arena+0x910,'I',12)
  self.pop={}
  self.api(0x10015340,0,lambda:12)  # GetFocus
  self.api(0x10015338,1,lambda:1)   # GetKeyboardState
  self.api(0x10015334,5,lambda:0)   # ToAscii, no character queue
  self.api(0x10015330,1,lambda:0x8000 if self.arg(0)in self.down else 0)

 def api(self,slot,parameters,fn):
  addr=self.stop+1+len(self.pop)*4
  self.hooks[addr]=fn
  self.pop[addr]=4*parameters
  self.set(slot,'I',addr)
  self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=addr,end=addr)

 def callback(self,cpu,addr,size,data):
  super().callback(cpu,addr,size,data)
  cpu.reg_write(UC_X86_REG_ESP,cpu.reg_read(UC_X86_REG_ESP)+self.pop[addr])

 def press(self,scan,mods,up=False,repeated=False):
  self.down={vk for i,vk in enumerate([16,17,18])if mods&(1<<i)}
  flags=(scan if scan<103 else (scan-32)|0x100)
  flags|=(0x2000 if mods&4 else 0)|(0xc000 if up else 0x4000 if repeated else 0)
  self.call(0x100061d0,0,0,1+(flags<<16))
  return list(self.cpu.mem_read(keymem,256))

def record(out):
 device=Keyboard()
 vm=Interpreter(vrt.read('analysis/game/content/world/creator.vrt'))
 def read(data,mode):
  vm.load(888)
  vm.set(markers+1,'b',mode)
  vm.set(joystick,'h',7)
  vm.cpu.mem_write(keymem,bytes(data))
  vm.scan(data)
  return [list(vm.get(markers,'16b')),vm.get(joystick,'h')[0]]
 cases=[]
 for scan in sorted({k%256 for k in vm.scans}):
  for mods in range(8):
   device.cpu.mem_write(keymem,bytes(256))
   data=device.press(scan,mods)
   assert data[scan]&2 and sum(bool(x)for x in data)==1,(scan,mods,data)
   cases.append([scan,mods,data[scan],read(data,0),read(data,1)])
 traces=[]
 for scan in (104,107,109,112,15,28,57,44):
  for change in (0,1,2,3,4):
   for mod in (0,1,2):
    device.cpu.mem_write(keymem,bytes(256))
    frames=[]
    for key,mods,up,repeat in [(scan,mod,False,False),(29,change,not(change&2),False),
                               (scan,change,False,True),(scan,change,True,False)]:
     data=device.press(key,mods,up,repeat)
     frames.append([data[scan],read(data,0),read(data,1)])
    traces.append([scan,mod,change,frames])
 print(len(cases),'VIS keyboard combinations and',len(traces),'modifier sequences in Build and Play',flush=True)
 (out/'keyboard.json').write_text(json.dumps([cases,traces],separators=(',',':')))


def drive(out,pad=False):
 # Capture the complete input path. Run just the actor under test and
 # the system cursor and viewpoint, in the order chosen by 421E20.
 from schedule_checks import order
 from play_checks import Master
 from scl_checks import counters
 import ride_camera
 if pad:from gamepad_checks import Controller,inputs
 main=vrt.read('analysis/game/content/world/creator.vrt')
 routes=[]
 for key,driver,kind in [('start',2340,'drive'),('world/world_003',1090,'walk'),('start',1088,'fly'),('transport/18031810_motorbike',1,'bike')]:
  vm=Master(main)
  rider=kind=='bike'
  if key!='start':
   vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'),include_root=rider)
  actual=next((new for new,old in vm.remap.items()if old==driver),driver)
  if rider:vm.set(vm.lookup[actual][0]+38,'3i',2006000,0,2004800)
  vm.cad(0x3610,40,32,16,821,1123)
  vm.cad(0x3720,1)
  if key=='start':
   vm.turn(1168,vm.get(*vm.prop(1168,'LastRot'))[0])
  if not rider and key!='start':
   colours={oid:(c>>3)-2 for oid,parent,c,*_ in vm.records()}
   vm.func(1032,2,lambda oid,request:colours.get(vm.name(oid),-1))
   vm.run()
  vm.begin_motion(actual,walk=kind=='walk',pilot=kind=='fly',rider=rider)
  vm.tick(0,False,False,0,0,0,0,False)
  cam,lens=ride_camera.mount(vm)
  targets={vm.name(v):v for v in (vm.driver,vm.me,vm.head,888,1024)}
  sequence=[targets[id]for id in order(vm)if id in targets]
  assert vm.driver in sequence and vm.me in sequence and 888 in sequence
  print('Input order',key,driver,sequence,flush=True)
  vm.set(*vm.prop(1024,'TYPE'),1)
  vm.set(0x54f890,'H',1024)
  vm.run(cam)
  vm.set(*vm.prop(1024,'USER-CONTROL'),1)
  vm.set(*vm.prop(978,'Joystick'),1)
  if pad:device=Controller(vm)
  frames=[]
  root=vm.lookup[vm.root]
  def input_state():
   return [*vm.get(counters+40,'3i'),vm.get(markers+9,'b')[0],*vm.get(markers+14,'2b')]
  for i in range(1,321 if pad else 192):
   if pad:
    scans,device.reading=inputs(i)
   else:
    scans=[104] if 2<=i<55 else [104,109] if i<65 and i>=55 else [109] if 65<=i<97 else [57] if 98<=i<=99 else [112] if 103<=i<136 else [36] if i==140 else []
    vm.axes=[55705,0,0] if 140<=i<167 else [16384,23000,0] if i>=172 else [32768,32768,0]
   vm.clock=2000+40*i
   vm.clicked=i==2 and kind!='walk'
   vm.send(scans)
   stages=[]
   for obj in sequence:
    vm.set(0x54f890,'H',obj)
    vm.run(vm.lookup[obj][6]+4)
    if obj in (vm.me,888):stages.append(input_state())
   body=[*vm.get(root[0]+38,'3i'),*vm.get(root[3]+4,'3h')]
   frame=[scans,device.reading if pad else vm.axes,stages,input_state(),body,vm.get(*vm.prop(vm.driver,'SPEED'))[0],lens()]
   if pad:frame.append(device.state())
   frames.append(frame)
  routes.append([key,driver,[vm.name(v)for v in sequence],frames])
  print('Scheduled driving',key,driver,len(frames),frames[-1][4],flush=True)
 (out/('gamepad-play.json' if pad else 'keyboard-play.json')).write_text(json.dumps(routes,separators=(',',':')))

if __name__=='__main__':
 record(Path('analysis/cad'))
 drive(Path('analysis/cad'))
