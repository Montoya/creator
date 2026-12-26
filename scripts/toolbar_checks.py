"""Execute Creator.exe's own VB5 toolbar handlers without loading Windows.

Only the isolated x86 event handlers and two bounded x87 conversions run
inside Unicorn. The simulated controls collect what VB asks them to draw.
"""
from pathlib import Path
import json,struct
import pefile
from unicorn import UC_HOOK_CODE,UC_PROT_READ,UC_PROT_WRITE,UC_PROT_EXEC
from unicorn.x86_const import UC_X86_REG_EAX,UC_X86_REG_ECX,UC_X86_REG_EDX,UC_X86_REG_EIP,UC_X86_REG_ESP,UC_X86_REG_FPCW
import vb5,forms
from engine_checks import Engine,arena,stack,root,signed

gates=0x2000000
vtable=arena+0x2000
array=arena+0x4000
temp=arena+0x6000
owner='frmButsEd'

class Form(Engine):
 def __init__(self):
  super().__init__('../creator.exe')
  cpu=self.cpu
  cpu.mem_map(0,4096,UC_PROT_READ|UC_PROT_WRITE)
  cpu.mem_map(gates,0x4000,UC_PROT_READ|UC_PROT_EXEC)
  cpu.mem_write(gates,b'\xc3'*0x4000)
  cpu.reg_write(UC_X86_REG_FPCW,0x133f)
  self.addresses={}
  self.objects={}
  image=pefile.PE(str(root.parent/'creator.exe'))
  project=forms.Project(image)
  self.slots={form:{int(x['slot'],16):(x['type'],form+'.'+x['name'])for x in controls} for form,controls in project.forms.items()}
  for address,form in project.globals.items():
   self.set(address,'I',self.obj('Form',form))
  self.set(self.obj('Form',owner)+0xf0,'I',arena+0x5000)
  self.set(arena+0x500c,'I',arena+0x5100)
  self.set(arena+0x5024,'I',arena+0x5200)
  self.set(0x5e136c,'I',self.obj('Global','Global'))
  self.imports={}
  for index,(slot,name) in enumerate(vb5.imports(image,root.parent).items()):
   target=gates+0x1000+index*4
   self.imports[target]=name
   self.set(int(slot,16),'I',target)
  for slot in range(0,0x900,4):self.set(vtable+slot,'I',gates+slot)
  # The tag is an integer encoded in a BSTR. Return it on the x87
  # stack from Val and pop it with FISTP for the array subscript.
  ptr=struct.pack('<I',temp)
  cpu.mem_write(gates+0x3000,b'\xdb\x05'+ptr+b'\xc2\x04\x00')
  cpu.mem_write(gates+0x3010,b'\xdb\x1d'+ptr+b'\xa1'+ptr+b'\xc3')
  cpu.hook_add(UC_HOOK_CODE,self.handler,begin=gates,end=gates+0x2fff)
  cpu.hook_add(UC_HOOK_CODE,self.handler,begin=0x5b20f0,end=0x5b20f0)
  self.methods=vb5.methods(image,owner)[owner]['methods']

 def obj(self,kind,name):
  key=(kind,name)
  if key not in self.addresses:
   ptr=arena+0x10000+len(self.addresses)*1024
   self.addresses[key]=ptr
   self.objects[ptr]=key
   self.set(ptr,'I',vtable)
  return self.addresses[key]

 def bstr(self,text):
  data=str(text).encode('utf-16le')
  address=self.string
  self.string+=64
  assert len(data)<=58 and self.string<arena+0x10000
  self.set(address,'I',len(data))
  self.cpu.mem_write(address+4,data+b'\0\0')
  return address+4

 def text(self,address):
  if not address:return ''
  n=self.get(address-4,'I')[0]
  assert n<256
  return bytes(self.cpu.mem_read(address,n)).decode('utf-16le')

 def handler(self,cpu,pc,size,data):
  sp=cpu.reg_read(UC_X86_REG_ESP)
  self.caller=self.get(sp,'I')[0]
  if pc==0x5b20f0:
   self.events.append(['toolbar',signed(self.arg(0))])
   result,count=0,1
  elif pc in self.imports:
   fn=self.imports[pc]
   if fn=='rtcR8ValFromBstr':
    self.set(temp,'i',int(self.text(self.arg(0))or 0))
    cpu.reg_write(UC_X86_REG_EIP,gates+0x3000)
    return
   if fn=='__vbaFpI4':
    cpu.reg_write(UC_X86_REG_EIP,gates+0x3010)
    return
   result,count=self.vb(fn)
  else:result,count=self.com(pc-gates)
  cpu.reg_write(UC_X86_REG_EAX,result&0xffffffff)
  cpu.reg_write(UC_X86_REG_ESP,sp+4+4*count)
  cpu.reg_write(UC_X86_REG_EIP,self.caller)

 def vb(self,fn):
  arg=self.arg
  x=self.cpu.reg_read(UC_X86_REG_ECX)
  y=self.cpu.reg_read(UC_X86_REG_EDX)
  if fn.startswith('__vbaFree') or fn=='__vbaFpR8':return 0,0
  if fn=='__vbaAryConstruct':
   self.cpu.mem_write(arg(0),bytes(self.cpu.mem_read(arg(1),24)))
   self.set(arg(0)+12,'I',array)
   self.cpu.mem_write(array,bytes(0x800))
   return arg(0),2
  if fn=='__vbaAryDestruct':return 0,2
  if fn=='__vbaVarMove':
   self.cpu.mem_write(x,bytes(self.cpu.mem_read(y,16)))
   self.set(y,'I',0)
   return x,0
  if fn in ('__vbaObjSet','__vbaObjSetAddref'):
   self.set(arg(0),'I',arg(1))
   return arg(1),2
  if fn=='__vbaStrMove':
   self.set(x,'I',y)
   return y,0
  if fn=='__vbaStrR8':
   n=self.get(self.cpu.reg_read(UC_X86_REG_ESP)+4,'d')[0]
   assert n==int(n)
   return self.bstr(int(n)),2
  if fn=='__vbaStrI2':return self.bstr(signed(arg(0))),1
  if fn=='__vbaStrCmp':return int(self.text(arg(0))!=self.text(arg(1))),2
  if fn=='__vbaI4Var':
   return self.get(arg(0)+8,'i')[0],1
  if fn=='__vbaStrVarVal':
   p=self.bstr(self.get(arg(1)+8,'h')[0])
   self.set(arg(0),'I',p)
   return p,2
  if fn=='__vbaVarTstEq':
   return -int(self.get(arg(0)+8,'h')==self.get(arg(1)+8,'h')),2
  if fn=='__vbaLateIdCallLd':
   kind,name=self.objects[arg(1)]
   assert kind=='ComctlLib.ImageList' and (arg(2),arg(3))==(4,0)
   self.set(arg(0),'4I',9,0,self.obj('IImages',name),0)
   return arg(0),0
  if fn=='__vbaCastObjVar':
   return self.get(arg(0)+8,'I')[0],2
  if fn=='__vbaLateIdCall':
   if (arg(1),arg(2))==(10,3):
    assert self.objects[arg(0)][1]=='frmButsounds.Butsnder'
    return 0,0
   if (arg(1),arg(2))==(29,3):
    assert self.objects[arg(0)][1]=='frmViz.Viz'
    self.events.append(['mode',self.text(arg(13)),self.text(arg(9)),signed(arg(5))])
    return 0,0
   assert self.objects[arg(0)][1]=='frmViz.Viz' and (arg(1),arg(2))==(5,2)
   self.events.append(['marker',signed(arg(9)),signed(arg(5))])
   return 0,0
  if fn=='__vbaObjVar':return self.obj('other','other'),1
  if fn=='__vbaLateMemCall':return 0,0
  if fn=='__vbaEnd':
   self.events.append(['end'])
   self.enabled=False
   self.caller=self.stop
   return 0,0
  raise ValueError(fn)

 def com(self,slot):
  arg=self.arg
  kind,name=self.objects[arg(0)]
  if slot in (4,8):return 1,1
  if kind=='Form':
   if slot in self.slots[name]:
    return self.obj(*self.slots[name][slot]),1
   if slot==0x94:
    self.events.append(['enabled',name,signed(arg(1))])
    return 0,2
   if name=='frmViz' and slot in (0x704,0x6f8):
    self.set(arg(1),'IIII',11,0,0xffffffff if self.active else 0,0)
    return 0,2
   if name==owner and slot in (0x7a0,0x700):
    self.events.append(['choose' if slot==0x700 else 'selection'])
    return 0,1
   if slot==0x1c0:
    self.set(arg(1),'I',self.bstr(self.form_tag))
    return 0,2
   if slot==0x1c4:
    self.form_tag=self.text(arg(1))
    self.events.append(['formTag',self.form_tag])
    return 0,2
   if slot in (0x2a0,0x2b0,0x2b4):
    self.events.append([{0x2a0:'refresh',0x2b0:'show',0x2b4:'hide'}[slot],name])
    return 0,9 if slot==0x2b0 else 1
  if kind=='Global' and slot==0x10:return 0,2
  if kind=='Label':
   if slot==0x130:self.set(arg(1),'I',self.bstr(self.tags.get(name,0)))
   elif slot==0x134:self.tags[name]=self.text(arg(1))
   else:raise ValueError(name,hex(slot))
   return 0,2
  if kind=='Timer':
   if slot==0x70:self.set(arg(1),'I',self.bstr(self.tag))
   elif slot==0x74:self.tag=self.text(arg(1))
   elif slot==0x5c:self.enabled=bool(signed(arg(1)))
   else:raise ValueError(name,hex(slot))
   return 0,2
  if kind=='IImages' and slot==0x24:
   tag=self.get(arg(1),'H')[0]
   loc=arg(1)+8
   if tag&0x4000:loc=self.get(loc,'I')[0]
   index=round(self.get(loc,{2:'h',3:'i',4:'f',5:'d'}[tag&0xff])[0])
   if index==0:
    # The web shortcut writes Tag "0" to an array filled from slot 1.
    # Stop at the rejected collection index, before any VB error path.
    self.events.append(['invalid',name,index])
    self.enabled=False
    self.caller=self.stop
    return 0,3
   assert 1<=index<=32,index
   self.set(arg(2),'I',self.obj('IImage',(name,index)))
   return 0,3
  if kind=='IImage' and slot==0x34:
   self.set(arg(1),'I',self.obj('picture',name))
   return 0,2
  if kind in ('Image','PictureBox'):
   if (kind,slot) in [('Image',0x5c),('PictureBox',0x64)]:
    source,index=self.objects[arg(1)][1]
    self.events.append(['picture',name.split('.')[1],source.split('.')[1],index])
    return 0,2
   if slot==0x80:
    self.set(arg(1),'h',-int(self.active))
    return 0,2
   if slot==0x94:
    self.events.append(['enabled',name.split('.')[1],signed(arg(1))])
    return 0,2
  raise ValueError(kind,name,hex(slot))

 def choose(self):
  rows=[]
  for basic in (0,5):
   for advanced in (0,1,2,3,4,6):
    self.tags={owner+'.Basic_select_holder':str(basic)}
    sequence=[advanced,0,0] if advanced else [0,0]
    for value in sequence:
     self.set(temp+8,'h',value)
     self.events=[]
     self.string=arena+0x8000
     method='advanced_select_Click' if value else 'Select_Flip'
     args=[temp+8] if value else []
     try:self.call(int(self.methods[method],16),self.obj('Form',owner),*args)
     except Exception:
      print(method,value,'at',hex(self.cpu.reg_read(UC_X86_REG_EIP)),hex(self.caller),self.events)
      raise
     rows.append(dict(basic=basic,advanced=advanced,action=value,events=self.events,tags=self.tags.copy()))
  return rows

 def run_timer(self,method,hover,active):
  self.tag=str(int(hover))
  self.form_tag=''
  self.enabled=True
  self.active=active
  ticks=[]
  while self.enabled:
   self.events=[]
   self.string=arena+0x8000
   self.caller=0
   assert len(ticks)<32,(method,ticks)
   try:
    self.call(int(self.methods[method],16),self.obj('Form',owner))
   except Exception:
    print('At',method,self.tag,hex(self.cpu.reg_read(UC_X86_REG_EIP)),'from',hex(self.caller),self.events)
    raise
   ticks.append([self.tag,self.enabled,self.events])
  return ticks

def record(folder):
 ref=Form()
 selections=ref.choose()
 (folder/'toolbar-modes.json').write_text(json.dumps(selections,indent=1))
 cases={}
 for method in ref.methods:
  if not method.startswith('tmr_') or not method.endswith('_Timer'):continue
  key=method.split('_')[1].upper()
  cases[key]=[ref.run_timer(method,hover,active) for hover in (True,False)for active in (True,False)]
 assert len(cases)==12
 (folder/'toolbar.json').write_text(json.dumps(cases,separators=(',',':')))
 print('VB5 toolbar timers',len(cases),'ticks',sum(len(ticks)for runs in cases.values()for ticks in runs))

if __name__=='__main__':record(Path('analysis/cad'))
