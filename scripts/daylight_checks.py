"""Trace SCL 1026 and the SS3D palette opcodes, including mode changes."""
import json
from pathlib import Path
from driver_checks import DisplayReference
from scl_checks import Interpreter,markers,arena
import vrt

pal=arena+0x88000
device=arena+0x81000

def record(out):
 main=vrt.read('analysis/game/content/world/creator.vrt')
 vm=Interpreter(main)
 vm.world()
 vm.load(1026)
 vm.set(0x54f890,'H',1026)
 vm.set(0x50d130,'I',pal)
 vm.cpu.mem_write(pal,vrt.section(main,'PAL'))
 vm.set(0x50d034,'H',0)
 vm.set(0x52ac60,'I',device)
 vm.set(device,'I',0)
 vm.set(0x59d720,'I',device+0x100)
 vm.set(device+0x128,'I',0x4a32f0)
 vm.set(device+0x13c,'I',0x4a32f0)
 vm.intercept(0x4a32f0,lambda:0)
 vm.set(0x535afc,'B',0)
 vm.set(0x4fc5b0,'II',0,0)
 vm.func(379,0,lambda:int(frame==0))
 # Give the SCL camera a three-link attachment with the lens flag.
 for i in range(301,304):vm.set(vm.lookup[i][0]+16,'I',vm.lookup[i+1][0])
 vm.set(vm.lookup[304][0]+58,'I',8192)
 def timeofday(h,m,_):
  vm.set(h,'h',minutes//60)
  vm.set(m,'h',minutes%60)
 vm.func(196,3,timeofday)
 settings={k:vm.prop(1026,k) for k in ['level','light','Real-Time']}
 mode='DAY'
 driver=DisplayReference(8,8)
 palettes=[]
 ids={}
 passes=[]
 frame=0
 # A full sunset, interruption while in night vision, a second visit to
 # Play, return to daylight, changes during the fade, and wall clock time.
 for count,playing,command,lens,m in [(2,0,None,0,0),(4,1,None,0,0),(430,1,'NIGHT',0,0),(6,1,None,1,0),
   (3,0,None,0,0),(3,1,None,0,0),(6,1,None,1,0),(122,1,'DAY',1,0),(305,1,None,0,0),
   (130,1,'NIGHT',0,0),(3,0,None,0,0),(90,1,None,0,0),(80,1,'DAY',0,0),
   (420,1,'REAL',0,0),(1440,1,None,0,-1),(150,1,None,1,1410),(200,1,None,0,760),(3,0,None,0,0)]:
  if command:
   mode=command
   vm.set(*settings['Real-Time'],int(mode=='REAL'))
   if mode!='REAL':vm.set(*settings['light'],200 if mode=='NIGHT' else 0)
  vm.set(markers+1,'b',playing)
  vm.set(*vm.prop(1024,'TYPE'),0 if lens else 1)
  vm.set(*vm.prop(1024,'ATTACHED'),301 if lens else 0)
  rows=[]
  for i in range(count):
   minutes=i if m<0 else m
   vm.clock=frame*40
   vm.run()
   level,light,real=[vm.get(*settings[k])[0]for k in settings]
   index=vm.get(0x4b40f0,'H')[0]
   rgb=vm.get(0x542660,'I')[0]
   pattern=vm.get(0x53ecc4,'I')[0]
   assert rgb and pattern,(frame,level,light,index,rgb,pattern)
   data=bytes(vm.cpu.mem_read(rgb,768))
   key=(pattern,data)
   if key not in ids:
    ids[key]=len(palettes)
    colours=driver.palette(data,bytes(vm.cpu.mem_read(pattern,2048)))
    palettes.append([data.hex(),colours])
   rows.append([level,light,real,index,ids[key]])
   frame+=1
  passes.append([[playing,command,lens,m],rows])
 (out/'daylight.json').write_text(json.dumps([passes,palettes],separators=(',',':')))
 print(frame,'native clock frames,',len(palettes),'distinct driver palettes',flush=True)

if __name__=='__main__':record(Path('analysis/cad'))
