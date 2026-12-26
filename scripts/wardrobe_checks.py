"""Run all seven Minifigure outfit controls in the original VB5 executable.

The synthetic host supplies the on-disc Minifig.dat tables and a selected
object. The recovered click routine chooses the property names, increments,
wraps and paint pairs. No Windows UI or audio device is opened.
"""
from pathlib import Path
import json
from instrument_checks import NumericForm,arena,root
from engine_checks import signed


class Wardrobe(NumericForm):
 def __init__(self):
  super().__init__()
  self.form=self.obj('Form','frmMinifig')
  self.handle='Selected'
  self.set(self.form+0x11c,'I',arena+0x53000)
  self.index=arena+0x53100
  lines=iter((root.parent/'content/minifig/minifig.dat').read_text().splitlines()[2:])
  self.counts={}
  self.string=arena+0x54000
  for name,offset,ptr in [('HATS',0x7c,None),('FACES',0x8c,None),('TOOLS',0x9c,None),
        ('BACKPACKS',0xcc,None),('LEGS/HIPS',0xac,0x40),('TORSOS',0xbc,0x58)]:
   n,title=next(lines).split()
   assert title==name
   self.counts[name]=n=int(n)
   if offset==0xcc:self.set(self.form+offset,'H',n)
   else:self.set(self.form+offset,'IId',5,0,n)
   if not ptr:continue
   data=arena+0x51000+ptr*16
   self.set(self.form+ptr,'I',data)
   addresses=[]
   for _ in range(n):
    word=next(lines)
    assert word.isdigit() and len(word)==4
    addresses.append(self.bstr(word))
   self.set(data,'I'*(n+1),*addresses,0)
  assert not list(lines)

 def bstr(self,text):
  if self.string<arena+0x10000:return super().bstr(text)
  raw=text.encode('utf-16le')
  p=self.string
  self.string+=4+len(raw)+2
  self.set(p,'I',len(raw))
  self.cpu.mem_write(p+4,raw+b'\0\0')
  assert self.string<=arena+0x55000
  return p+4

 def vb(self,fn):
  arg=self.arg
  if fn=='__vbaLateIdCallLd':
   assert self.objects[arg(1)][1]=='frmViz.Viz' and (arg(2),arg(3))==(28,2)
   assert self.text(arg(10))==self.handle
   self.events.append(['read',self.text(arg(6))])
   self.set(arg(0),'4i',3,0,self.value,0)
   return arg(0),0
  if fn=='__vbaLateIdCall':
   assert self.objects[arg(0)][1]=='frmViz.Viz' and (arg(1),arg(2))==(29,3)
   assert self.text(arg(13))==self.handle
   tag=arg(3)&65535
   assert tag in (3,0x4003)
   value=self.get(arg(5),'i')[0] if tag&0x4000 else signed(arg(5))
   self.events.append(['write',self.text(arg(9)),value])
   return 0,0
  if fn in ('rtcLeftCharVar','rtcRightCharVar'):
   assert self.get(arg(1),'H')[0]==0x4008
   ref=self.get(arg(1)+8,'I')[0]
   word=self.text(self.get(ref,'I')[0])
   count=arg(2)
   part=word[:count] if fn=='rtcLeftCharVar' else word[-count:]
   self.set(arg(0),'4I',8,0,self.bstr(part),0)
   return arg(0),3
  if fn=='__vbaStrVarVal' and self.get(arg(1),'H')[0]==8:
   value=self.get(arg(1)+8,'I')[0]
   self.set(arg(0),'I',value)
   return value,2
  return super().vb(fn)

 def com(self,slot):
  arg=self.arg
  kind,name=self.objects[arg(0)]
  if name=='frmButsounds' and slot==0x6fc:
   self.events.append(['button'])
   return 0,2
  if name=='frmViz' and slot==0x754:
   self.set(arg(1),'4I',8,0,self.bstr(self.handle),0)
   return 0,2
  return super().com(slot)

 def press(self,control,value):
  self.value=value
  self.set(self.index,'H',control)
  self.invoke(0x585490,self.form,self.index)
  assert self.events[0]==['button']
  assert self.events[1][0]=='read'
  assert all(e[0]=='write' for e in self.events[2:])
  writes={key:x for _,key,x in self.events[2:]}
  key=self.events[1][1]
  assert key==next(iter(writes))
  return key,writes


def record(folder):
 w=Wardrobe()
 results={}
 for i,name in enumerate(['FACES','TORSOS','LEGS/HIPS','TOOLS','TOOLS','BACKPACKS','HATS']):
  key=w.press(i,0)[0]
  rows=[]
  for value in range(w.counts[name]+1):
   field,edit=w.press(i,value)
   assert key==field
   rows.append(edit)
  assert all(n==0 for n in rows[-1].values())
  results[key]=rows
 assert len(results)==7
 (folder/'outfits.json').write_text(json.dumps(results,indent=1)+'\n')
 print(sum(map(len,results.values())),'outfit changes from the original VB5 controls')
 # Route each request through the native scene and its own script.
 # If a collision rejects an accessory, the next click sees the
 # value selected by that script, as it would on Windows.
 from figure_checks import figure,shape_ids
 from fixtures import compressed_reference
 from play_checks import Master
 import vrt
 main=vrt.read('analysis/game/content/world/creator.vrt')
 meshes=shape_ids()
 with compressed_reference(folder/'figure-wardrobe.json.gz') as out:
  for key,controls in [('minifig/minifig_0',[6,0,1,2,5,4,3]),
                       ('transport/18031910_trike',[6,0,1,2,5])]:
   edits=[]
   for i in controls:
    name=list(results)[i]
    edits.extend([name]*(len(results[name])-1))
   def click(field,current):
    return w.press(list(results).index(field),current)[1]
   states=figure(main,Master,key,0,meshes,edits,click=click)
   print(key,len(states),'native script updates',flush=True)
   out.write(json.dumps([key,0,states],separators=(',',':'))+'\n')


 corners(folder,results)


def corners(folder,results):
 # Legal starting poses close to two walls. Use the original VB button
 # on every attempt, including after a tool has been rejected by SCL.
 import gc,vrt
 from figure_checks import figure,shape_ids
 from fixtures import compressed_reference
 from play_checks import Master
 main=vrt.read('analysis/game/content/world/creator.vrt')
 meshes=shape_ids()
 w=Wardrobe()
 labels=list(results)
 def click(field,current):return w.press(labels.index(field),current)[1]
 controls=['BACKPACK','HEADGEAR','LEFT HAND TOOL','RIGHT HAND TOOL']
 edits=[label for label in controls for _ in range(len(results[label])-1)]
 with compressed_reference(folder/'figure-edge.json.gz') as out:
  for n in (0,17,41):
   key='minifig/minifig_'+str(n)
   # The CAD volume is smaller than the 320 by 600 bounding box.
   # Each of the three bodies has a different starting outfit.
   front=170 if n==0 else 210
   rear=110 if n==41 else 150
   for turn in range(4):
    for z in (2032150-600+rear,1995850-front):
     for x in (2024150-320+30,1987850-30):
      # Rotate the arrangement about the centre of the play area.
      dx,dz=x-2006000,z-2014000
      width,depth=320,600
      for _ in range(turn):
       dx,dz=-dz-depth,dx
       width,depth=depth,width
      at=2006000+dx,0,2014000+dz
      states=figure(main,Master,key,turn,meshes,edits,click=click,at=at)
      assert len(states)==72 and any(row[3] for row in states),(key,turn,at)
      print('Wardrobe',key,turn,at,len(states),'changes',sum(len(r[3])for r in states),'checks',
            sum(bool(hit)for r in states for hit in r[3]),'blocked',flush=True)
      out.write(json.dumps([key,turn,states],separators=(',',':'))+'\n')
      out.flush()
      gc.collect()


if __name__=='__main__':record(Path('analysis/cad'))
