"""Replay frmDetonators with the original VB5 body, timers and image indices."""
from pathlib import Path
import json
from instrument_checks import NumericForm
from engine_checks import signed,arena
from toolbar_checks import vtable

class Panel(NumericForm):
 def __init__(self):
  super().__init__()
  self.tag='Play'
  self.tags={}
  self.form=self.obj('Form','frmDetonators')
  self.set(0x5e017c,'4I',2,0,0,0)
  self.set(0x5e0528,'4I',2,0,517,0)
  self.set(0x5e04a8,'4I',2,0,506,0)
  self.set(vtable+0x714,'I',0x5dc330)
 def com(self,slot):
  arg=self.arg
  kind,name=self.objects[arg(0)]
  if slot==0x40 and kind in ('Image','PictureBox'):
   self.set(arg(2),'I',self.obj(kind,name+'('+str(signed(arg(1)))+')'))
   return 0,3
  if slot in (0xb8,0xbc)and kind=='Image':
   if slot==0xb8:
    self.set(arg(1),'I',self.bstr(self.tags.get(name,'off')))
   else:
    self.tags[name]=self.text(arg(1))
    self.events.append(['tag',name.split('.')[1],self.tags[name]])
   return 0,2
  if slot==0x1b8 and name=='frmWiz.modeswitch':
   self.set(arg(1),'I',self.bstr(self.tag))
   return 0,2
  if slot==0x9c and kind=='PictureBox':
   self.events.append(['visible',name.split('.')[1],bool(signed(arg(1)))])
   return 0,2
  if slot==0x6fc and name=='frmButsounds':
   self.events.append(['sound',self.get(arg(1)+8,'i')[0]])
   return 0,2
  if kind=='Timer'and slot==0x5c:
   self.events.append(['timer',name.split('.')[1],bool(signed(arg(1)))])
   return 0,2
  return super().com(slot)
 def vb(self,fn):
  arg=self.arg
  if fn=='__vbaVarPow':
   # Just the eight colour bits 2^(row-1) in Set_detonators.
   base=self.get(arg(2)+8,'h')[0]
   exp=self.get(arg(1)+8,'h')[0]
   assert base==2 and 0<=exp<8,(base,exp)
   self.set(arg(0),'4I',2,0,1<<exp,0)
   return arg(0),3
  if fn=='__vbaLateIdCall' and self.objects[arg(0)][1]=='frmViz.Viz':
   assert arg(1)==5 and arg(2)==2
   def short(n):return self.get(arg(n+2),'h')[0]if arg(n)&0x4000 else signed(arg(n+2))
   self.events.append(['marker',short(7),short(3)])
   return 0,0
  if fn=='__vbaLateIdCall' and self.objects[arg(0)][1]=='frmSound.Audio':
   self.events.append(['audio',arg(1),arg(2),arg(5),arg(9),arg(13)])
   return 0,0
  return super().vb(fn)
 def test(self,name,index=1):
  addr=arena+0x75000
  self.set(addr,'h',index)
  if name=='show':
   self.form_tag=str(index)
   self.invoke(0x5db1c0,self.form)
  elif name in ('clock','random'):self.invoke({'clock':0x5dd310,'random':0x5dea40}[name],self.form)
  else:self.invoke({'timer':0x5dcd10,'instant':0x5dc330,'bang':0x5dc610}[name],self.form,addr)
  return self.events

def record(folder):
 vm=Panel()
 trace=[]
 def check(step,i=1):
  events=vm.test(step,i)
  trace.append([step,i,events])
 for i in range(256):
  events=vm.test('show',i)
  enabled=[e[-1]!=0 for e in events if e[0]=='enabled']
  assert enabled==[bool(i&(1<<k))for k in range(8)],(i,events[:8])
 check('show',127)
 for i in (1,7):check('instant',i)
 check('timer',3)
 for t in range(102):check('clock')
 check('bang',6)
 for t in range(12):check('random')
 check('show',255)
 for t in range(124):
  if t%3==0 and t<24:check('timer',1+t//3)
  if t==13:check('timer',1)
  if t==16:check('bang',3)
  if t==39:check('instant',8)
  check('clock')
  if t%10==9:check('random')
 check('timer',2)
 check('show',63)
 check('clock')
 (folder/'detonators.json').write_text(json.dumps(trace,separators=(',',':')))
 print('VB5 detonators',len(trace),'clicks and timer ticks',flush=True)
if __name__=='__main__':record(Path('analysis/cad'))
