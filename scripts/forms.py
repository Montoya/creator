"""VB5 compiled form designer records in the supplied executable.

Window descriptors point to a length-prefixed stream. The byte before
each record identifies a child, a return to its parent, a sibling, or
the end. Array members use the high bit of the size and share a slot.
Positions are form design twips, before any Form_Load changes.
"""
import json
import struct
from collections import Counter

TYPES={0:'PictureBox',1:'Label',3:'Frame',4:'CommandButton',11:'Timer',13:'Form',16:'DriveListBox',
       17:'DirListBox',18:'FileListBox',22:'Shape',23:'Line',24:'Image'}

class Project:
 def __init__(self,pe):
  self.data=pe.get_memory_mapped_image()
  self.base=pe.OPTIONAL_HEADER.ImageBase
  header=self.base+self.data.index(b'VB5!')
  table=self.dword(self.dword(header+48)+4)
  self.globals={}
  self.methods={}
  self.storage={}
  imports={i.address:i.ordinal for lib in pe.DIRECTORY_ENTRY_IMPORT for i in lib.imports}
  memory={300:'GetMem2',306:'PutMem2',303:'GetMemStr',309:'PutMemStr',
          304:'GetMemVar',310:'PutMemVar',312:'SetMemVar'}
  for i in range(self.word(table+42)):
   obj=self.dword(table+48)+48*i
   name=self.string(self.dword(obj+24))
   if name.startswith('frm'):
    info=self.dword(obj)
    self.storage[name]=self.form_storage(obj)
    self.globals[self.dword(info+28)+8]=name
    self.methods[name]={}
    for j in range(self.word(info+96)):
     # Seven IDispatch entries followed by the inherited VB Form
     # interface, then the per-form accessors and method stubs.
     slot=(7+self.word(info+98)+j)*4
     ptr=self.dword(self.dword(info+104)+j*4)
     if self.byte(ptr)==0xe9:
      self.methods[name][slot]=(ptr+5+self.dword(ptr+1))&0xffffffff
     elif self.dword(ptr)==0x4244481:
      field=self.dword(ptr+4)
      thunk=self.dword(ptr+9)
      function=memory[imports[self.dword(thunk+2)]]
      self.methods[name][slot]=(function,field)
  # VB.Global storage passed to __vbaNew2. Each of the two programs
  # has a separate set of globals, just ahead of the runtime tables.
  self.is_intro="frmstartFOEXE" in self.globals.values()
  self.runtime_global=0x4b93b0 if self.is_intro else 0x5e136c
  self.global_range=range(0x4b9000,0x4b9400) if self.is_intro else range(0x5e0000,0x5e1500)
  self.forms={}
  record=self.dword(header+76)
  for _ in range(self.word(header+68)):
   start=self.dword(record+72)+89
   name=self.string(start+11)
   assert name in self.globals.values()
   assert self.dword(start)+89==self.dword(record+64)
   self.forms[name]=self.form(start)
   record+=self.dword(record)
 def unpack(self,key,addr):
  return struct.unpack_from('<'+key,self.data,addr-self.base)
 def dword(self,addr):return self.unpack('I',addr)[0]
 def word(self,addr):return self.unpack('H',addr)[0]
 def fixed_array(self,pc):
  dims,flags,width,locks,data,count,lower=self.unpack('HHIIIIi',pc)
  if dims!=1 or width not in (2,4,16) or locks or data:return
  kind='Variant' if flags&0x800 else 'String' if flags&0x100 else 'Integer' if width==2 else 'Long'
  return dict(descriptor=pc,flags=flags,width=width,kind=kind,lower=lower,count=count)

 def form_storage(self,obj):
  # The two descriptors following the object info and reserved word
  # describe the form instance and its optional static storage. Only
  # members that need runtime initialization or cleanup have entries.
  # In particular the four-byte records are not a full symbol table.
  blocks=[]
  for i,addr in enumerate(self.unpack('II',obj+8)):
   if not addr:continue
   size,extent,n_arrays,n=self.unpack('4H',addr)
   offset=self.word(obj+36) if i else None
   assert not i or offset+4<=blocks[0]['size']
   entries=[]
   ptr=addr+12
   for _ in range(n):
    pos,code=self.unpack('HH',ptr)
    entry=dict(record=ptr,offset=pos,code=code)
    ptr+=4
    if code==5:
     # SAFEARRAY.pvData is the pointer loaded by the handler.
     array=self.fixed_array(ptr+12)
     assert array and array['count']>0 and pos+24<=extent
     entry.update(kind='Array',data=pos+12,array=array)
     ptr+=36
    else:
     assert pos+{1:4,2:16}[code]<=extent
     entry.update(kind={1:'String',2:'Variant'}[code])
    entries.append(entry)
   assert ptr==addr+size and sum(e['code']==5 for e in entries)==n_arrays
   blocks.append(dict(descriptor=addr,offset=offset,size=extent,entries=entries))
  return blocks
 def byte(self,addr):return self.data[addr-self.base]
 def string(self,addr):
  return self.data[addr-self.base:addr-self.base+200].split(b'\0')[0].decode('cp1252')
 def form(self,start):
  stop=start+self.dword(start)
  a=start+self.dword(start+4)+4
  rows=[]
  parents=[]
  previous=None
  while a<stop:
   kind=self.byte(a)
   a+=1
   if kind==4:
    assert not parents and a==stop
    break
   if kind==2:
    previous=parents.pop()
    continue
   if kind==1:parents.append(previous)
   else:assert kind==3
   raw=self.dword(a)
   n=raw&0x7fffffff
   assert 8<n<=stop-a
   index=self.word(a+5) if raw&0x80000000 else None
   p=a+7+2*(index is not None)
   name=self.string(p)
   assert name and len(name)==self.word(p-2)
   slot=0x2f8+self.byte(a+4)*4
   key=name+(f'({index})' if index is not None else '')
   p+=len(name)+1
   t=self.byte(p)
   p+=1
   if t==255:
    title=self.string(p+2)
    assert len(title)==self.word(p)
    p+=3+len(title)
   else:title=TYPES[t]
   row=dict(key=key,name=name,slot=hex(slot),type=title,pc=hex(a),parent=parents[-1])
   self.properties(t,p,a+n,row)
   rows.append(row)
   previous=key
   a+=n
  return rows
 def properties(self,t,p,end,row):
  def skip(tag,n):
   nonlocal p
   if p<end and self.byte(p)==tag:
    p+=1+n
    return True
   return False
  if t==11:
   row['enabled']=True
   if self.byte(p)==2:
    row['enabled']=bool(self.byte(p+1))
    p+=2
   if self.byte(p)==3:row['ms']=self.dword(p+1)
   return
  if t==23:
   skip(1,2)
   skip(2,4)
   coords=[]
   for i in range(3,7):
    if self.byte(p)!=i:break
    coords.append(self.unpack('i',p+1)[0]);p+=5
   if len(coords)==4:row['line']=coords
   return
  if t in (1,3) and self.byte(p)==1:
   row['caption']=self.string(p+3)
   p+=self.word(p+1)+4
  if t==0:
   skip(1,4)
   skip(2,2)
  if t==24:skip(1,2)
  if t==1:skip(2,2)
  if t in (0,24) and self.byte(p)==(3 if t==0 else 2):
   row['picture']=hex(p+5)
   p+=5+self.dword(p+1)
  if t in (1,3):skip(3,4)
  if t in (0,1,3):skip(4,4)
  if t==22:skip(2,4)
  position=5 if t in (0,1,3) else 4 if t in (4,16,17,18,22) else 3
  if t==255 and self.byte(p)!=position:return
  assert self.byte(p)==position and p+9<=end, row
  row['rect']=self.unpack('4h',p+1)
  # PictureBox property 35, resized to the bitmap when Picture is set.
  # All embedded pictures precede the rectangle in this project.
  if t==0 and b'\x23\xff' in self.data[p+9-self.base:end-self.base]:
   row['autoSize']=True
  if t==24 and self.byte(p+9)==20:
   row['help']=self.dword(p+10)
 def export(self,folder):
  (folder/'layouts.json').write_text(json.dumps(self.forms,indent=2))
  counts=Counter(r['type'] for rows in self.forms.values() for r in rows)
  print(sum(counts.values()),'VB controls including',counts['Timer'],'timers')
