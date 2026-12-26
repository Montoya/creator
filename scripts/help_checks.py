"""Capture the topic number selected by the actual VB5 Wand branches."""
from pathlib import Path
import json,re
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP
from engine_checks import arena,stack,signed
from instrument_checks import NumericForm

class Help(NumericForm):
 def __init__(self):
  super().__init__()
  self.layout=json.loads(Path('analysis/layouts.json').read_text())
  for pc in [0x5b0550,0x5b0a20]:
   self.cpu.hook_add(UC_HOOK_CODE,self.help,begin=pc,end=pc)
 def help(self,cpu,pc,size,data):
  self.topic=int(self.text(self.get(self.arg(0),'I')[0])) if pc==0x5b0550 else 0
  cpu.reg_write(UC_X86_REG_EIP,self.stop)
  cpu.reg_write(UC_X86_REG_ESP,self.end)
 def com(self,slot):
  arg=self.arg
  kind,name=self.objects[arg(0)]
  if name=='Global' and slot==0x28:
   self.set(arg(1),'I',self.obj('Forms','Forms'))
   return 0,2
  if name=='frmViz' and slot==0x754:
   self.set(arg(1),'4I',8,0,self.bstr('Figure'),0)
   return 0,2
  if name.lower()=='frmpdaeditmain.warehouse' and slot==0xf8:
   self.set(arg(1),'I',self.bstr(self.page))
   return 0,2
  if name=='frmMinifig.but_minifig_sound':
   if slot==0x40:
    self.set(arg(2),'I',self.obj('Image',name+'('+str(signed(arg(1)))+')'))
    return 0,3
  if name.startswith('frmMinifig.but_minifig_sound(') and slot==0xe8:
   helpid=next(i['help'] for i in self.layout['frmMinifig']if i['key']==name.split('.')[1])
   self.set(arg(1),'I',helpid)
   return 0,2
  return super().com(slot)
 def vb(self,fn):
  if fn=='__vbaLateMemCallLd' and self.arg(2)==0x40e224:
   self.set(self.arg(0),'4I',2,0,0,0)
   return self.arg(0),0
  if fn=='__vbaLateIdCallLd' and self.arg(2)==28:
   assert self.text(self.arg(6))=='TYPE'
   self.set(self.arg(0),'4I',3,0,self.figure,0)
   return self.arg(0),0
  if fn=='__vbaStrI4':return self.bstr(self.arg(0)),1
  return super().vb(fn)
 def test(self,form,method,address,index,page):
  self.page=page
  self.figure=int(page) if page.isdigit()else 0
  self.set(0x5e017c,'4I',2,0,1,0)
  ptr=arena+0x70000
  self.set(ptr,'5I',1 if method=='warescroller_Mousemove' else index,int(method=='But_step_MouseDown'),0,0,0)
  target=self.obj('Form',form)
  self.string=arena+0x8000
  if form=='frmWalker':self.set(target+0x34,'I',self.bstr(page))
  if method=='modeswitch_Click':self.set(target+0x34,'H',index)
  source=Path('analysis/assembly',form+'.'+method+'.asm').read_text()
  words=int(re.search(r' ret (0x[0-9a-f]+|\d+)',source)[1],0)//4
  self.end=stack+4*(words+1)
  self.topic=None
  self.invoke(address,target,*[ptr+4*i for i in range(words-1)])
  return self.topic

def record(folder):
 ref=Help()
 results={}
 for source in sorted(Path('analysis/vb5').glob('frm*.vb.txt')):
  form=source.name.split('.')[0]
  for sub in source.read_text().split('\nSub ')[1:]:
   if not ('Call Module.sub_5B0550' in sub or sub.startswith('WarePicture_Click')):continue
   method=sub.split('(')[0]
   if method.startswith('unknown'):continue
   address=int(sub.split('\n')[0].split()[-1],16)
   control=method.rsplit('_',1)[0]
   indices=[int(c['key'].split('(')[1][:-1])for c in ref.layout[form]if c['name'].lower()==control.lower() and '(' in c['key']]
   pages=['']
   if method=='TopicSelector_Click':pages=['LEGO PAGE 1','LEGO PAGE 2','USER PAGE 1']
   if method=='But_Minifig_type_Click':pages=['0','1','2','3']
   if method=='viewcontrol_Click':pages=['Walker','Driver','Pilot']
   if method=='modeswitch_Click':indices=[1,2]
   if method=='but_minifig_sound_Click':indices=[3,4,5]
   for page in pages:
    for idx in sorted(indices or [None]):
     key='.'.join(filter(None,[form,control,page]))+('('+str(idx)+')'if idx is not None else '')
     try:
      results[key]=ref.test(form,method,address,idx or 0,page)
     except Exception:
      print(key,flush=True)
      raise
 topics=set(results.values())-{0}
 assert len(topics)==101 and None not in topics
 print('VB5 help',len(results),'targets',len(topics),'topics',flush=True)
 (folder/'help.json').write_text(json.dumps(results,indent=1))
if __name__=='__main__':record(Path('analysis/cad'))
