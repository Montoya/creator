"""VB5 camera console tests using the installed game's own mouse handlers."""
import json, random
from pathlib import Path
from unicorn.x86_const import UC_X86_REG_ESP
from engine_checks import arena,signed
from toolbar_checks import vtable
from instrument_checks import NumericForm

class Console(NumericForm):
 def __init__(self):
  super().__init__()
  self.viz=self.obj('Form','frmViz')
  self.set(vtable+0x800,'I',0x5d67d0)
  self.set(vtable+0x804,'I',0x5d6f70)
  self.set(vtable+0x774,'I',0x5d85c0)
  self.set(self.viz+0xa4,'H',65535)
  self.state={}
 def vb(self,fn):
  arg=self.arg
  if fn=='__vbaLateIdSt':
   kind,name=self.objects[arg(0)]
   prop=arg(1)
   assert kind=='PicClip.PictureClip'
   if prop in (4,5):self.events.append((prop,signed(arg(4))))
   if prop==1:self.state[name,prop]=self.objects[arg(4)][1][1]
   else:self.state[name,prop]=signed(arg(4))
   return 0,6
  if fn=='__vbaLateIdCallLd':
   kind,name=self.objects[arg(1)]
   prop=arg(2)
   if name=='frmViz.speedslider':
    assert prop==0x68030000
    self.set(arg(0),'4I',2,0,self.setting,0)
    return arg(0),0
   if kind=='PicClip.PictureClip' and prop in (4,5,6,7):
    self.set(arg(0),'4i',2,0,self.state[name,prop],0)
    return arg(0),0
   if (kind,prop) in [('PicClip.PictureClip',14),('ComctlLib.ImageList',6)]:
    self.set(arg(0),'4I',9,0,self.obj('picture',name),0)
    return arg(0),0
  return super().vb(fn)
 def com(self,slot):
  arg=self.arg
  kind,name=self.objects[arg(0)]
  if name=='frmViz.Pic_Centre' and slot==0xbc:
   self.events.append(['target tag',self.text(arg(1))])
   return 0,2
  if name=='frmViz.Console':
   if slot in (0x84,0x8c):
    self.state[slot-4]=self.get(self.cpu.reg_read(UC_X86_REG_ESP)+8,'f')[0]
    return 0,2
   if slot in (0x80,0x88):
    self.set(arg(1),'f',self.state[slot])
    return 0,2
  if kind=='IImages':
   if slot==0x3c:return 0,2
   if slot==0x2c:
    self.set(arg(4),'I',self.obj('IImage',name))
    return 0,5
  if name in ('frmViz.Console','frmViz.imgPitch') and slot in (0x64,0x5c):return 0,2
  return super().com(slot)
 def reset(self,size):
  self.set(0x5e0088,'H',size)
  self.set(self.viz+0x84,'4I',11,0,0,0)
  self.set(self.viz+0x94,'4I',11,0,0,0)
  self.cpu.mem_write(self.viz+0xcc,bytes(0xc0))
  self.set(0x5e011c,'4I',2,0,0,0)
  self.invoke(0x5d85c0,self.viz)
  self.state['frmViz.ClipPitch',5]=55 if size==1024 else 43
 def speed(self,setting):
  self.setting=setting
  self.invoke(0x5ca900,self.viz)
  return self.get(0x5e00c4,'h')[0],self.events
 def mouse(self,method,button,x,y):
  ptr=arena+0x70000
  self.set(ptr,'hhff',button,0,x,y)
  self.invoke(method,self.viz,ptr,ptr+2,ptr+4,ptr+8)
 def values(self):
  ptr=arena+0x71000
  self.cpu.mem_write(ptr,bytes(12))
  self.invoke(0x5d24f0,self.viz,*range(ptr,ptr+12,2))
  return self.get(ptr,'6h')
def examine(ref,folder):
 events=[]
 ticks=[]
 ref.reset(800)
 for value in [-2147483648,-17,-3,-1,*range(33)]:
  ref.enabled=True
  ref.invoke(0x5cce60,ref.viz,6,value&0xffffffff)
  picture=ref.get(ref.viz+0xc8,'H')[0]
  assert ref.events==[['picture','but_examine','Examine_list',picture],
                      ['picture','Pic_Centre','Examine_list',18],['target tag','0']]
  assert not ref.enabled
  events.append([value,picture])
 for direction in (-1,0):
  ref.set(ref.viz+0x64,'IIiI',11,0,direction,0)
  for start in range(1,17):
   ref.tag='0'
   ref.enabled=True
   ref.set(ref.viz+0xc8,'H',start)
   for i in [1,2]:
    ref.invoke(0x5d31c0,ref.viz)
    picture=ref.get(ref.viz+0xc8,'H')[0]
    marker=ref.events[0][-1]
    assert ref.events==[['marker',6,marker],['picture','but_examine','Examine_list',picture]]
    assert ref.tag==str(i%2) and ref.enabled==(i==1)
    ticks.append([start,direction==0,i,marker,picture])
 (folder/'examine.json').write_text(json.dumps(dict(events=events,ticks=ticks))+'\n')
 print(len(events),'VB5 compass messages and',len(ticks),'Examine timer ticks',flush=True)

def record(folder):
 ref=Console()
 examine(ref,folder)
 rng=random.Random(0x5d24f0)
 cases={}
 for size in (800,1024):
  center=39 if size==800 else 50
  ref.reset(size)
  speeds=[]
  for setting in range(101):
   speed,events=ref.speed(setting)
   speeds.append([speed,events[0][-1]])
  probes=[]
  grabs=[]
  up=[]
  for mode in (1,2,3,4):
   tilt=mode>2
   button=2 if mode%2==0 else 1
   down,move,release=(0x5d77b0,0x5d7960,0x5d7eb0)if tilt else (0x5d5860,0x5d65e0,0x5d6120)
   def pos():
    if tilt:return [ref.state['frmViz.ClipPitch',5]]
    return [ref.state.get(('frmViz.Navclip',i)) for i in (4,5)]
   for i in range(2*center):
    ref.reset(size)
    ref.mouse(down,button,center if tilt else i,i if tilt else center)
    ref.mouse(move,button,center+12,center+30)
    grabs.append([mode,i,any(ref.values())])
   ref.reset(size)
   ref.mouse(down,button,center,34)
   for setting in range(101):
    ref.speed(setting)
    for j in range(12):
     x,y=(rng.randint(-75,75),rng.randint(-75,75))if j>5 else [(1,1),(0,0),(-1,-1),(center,center),(-70,70),(70,-70)][j]
     ref.mouse(move,button,center+x,34+y)
     probes.append([mode,setting,x,y,pos(),ref.values()])
   ref.mouse(release,button,center+x,34+y)
   up.append([mode,ref.events,pos(),ref.values()])
  cases[size]=dict(speeds=speeds,probes=probes,grabs=grabs,up=up)
  print('VB5 navigation',size,len(probes),'drags',len(grabs),'grabs',flush=True)
 (folder/'navigation.json').write_text(json.dumps(cases,separators=(',',':')))
if __name__=='__main__':record(Path('analysis/cad'))
