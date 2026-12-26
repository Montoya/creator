"""Pass intact, multi-part disc models between GRMIX and the SS3D viewer.
Only the projection, object order and software drawing routines run. All
WLD, SHP and texture data are mapped read/write, never executable.
"""
from pathlib import Path
import base64,json,struct,zlib,math
from unicorn.x86_const import UC_X86_REG_FP0,UC_X86_REG_FPSW
import pefile,vrt
from engine import root
from native_checks import arena,base
from scene_checks import Scene,surface,console,listing,request,api,globals_
from unicorn import UC_PROT_READ,UC_PROT_EXEC,UC_PROT_WRITE,UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP

head=0x1200000
bounds=head+0x10000
order=head+0x60000
props=0x1300000
world=0x1500000
shapes=0x1700000
tables=0x1a00000
display=0x1b00000
depth=0xc00000

def packed(raw):
 return base64.b64encode(zlib.compress(raw,1)).decode()

class Model(Scene):
 instruction_limit=160000000
 def __init__(self):
  super().__init__()
  self.sprites()
  viewer=pefile.PE(str(root/'ss3dlego.exe'))
  address=viewer.OPTIONAL_HEADER.ImageBase
  section=next(s for s in viewer.sections if s.Name.startswith(b'.text'))
  self.cpu.mem_map(address,(viewer.OPTIONAL_HEADER.SizeOfImage+4095)&~4095,UC_PROT_READ|UC_PROT_WRITE)
  self.cpu.mem_write(address,bytes(viewer.get_memory_mapped_image()))
  self.cpu.mem_protect(address+section.VirtualAddress,(section.Misc_VirtualSize+4095)&~4095,UC_PROT_READ|UC_PROT_EXEC)
  self.cpu.mem_map(depth,0x100000,UC_PROT_READ|UC_PROT_WRITE)
  self.cpu.mem_map(head,0x1100000,UC_PROT_READ|UC_PROT_WRITE)
  self.set(0x536040,'I',head)
  self.set(0x4eb7a4,'I',8192)
  self.set(0x4eb7a8,'I',bounds)
  self.set(0x4eb7ac,'I',8192)
  self.set(0x4eb7b0,'I',order)
  self.set(0x50d034,'h',0)
  self.set(0x542ec0,'I',head+0x400)
  self.set(head+0x408,'I',0x1fa95)
  self.set(0x50d0c8,'I',head+0x410)
  self.set(head+0x410,'I',0x208)
  self.set(0x59dbd0,'B',0)
  self.set(0x542f70,'B',4)
  self.set(0x4a6a1c,'I',base+0x1150)
  self.hooks[0x1150]=self.move
  self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+0x1150,end=base+0x1150)
  self.set(globals_+0x846,'I',head+0x600)
  self.set(api+0xc8,'I',0x4469b0)
  self.set(globals_+0x2e0,'I',display)
  self.set(globals_+0x2d4,'I',0x700000)
  self.set(globals_+0x4f8,'I',tables+4)
  self.set(request+6,'II',tables+0x20000,tables+0x40000)
  # SS3D's 50D0D4 is a bitmask, normally zero. Setting it to a
  # pointer also preserves empty nodes in the display list.
  self.set(request+24,'II',tables+0x60000,0)
  self.positions=False
  # The packed request's last three dwords are the projection flags,
  # material map and vertex buffers. The driver also reads the main
  # world's source of light, before descending into the model.
  main=next(vrt.records(vrt.section(self.main,'WLD')))[1]
  config=next(vrt.records(vrt.section(self.main,'CFG')))[1][0]
  env=head+0x800
  self.set(request,'I',env)
  self.cpu.mem_write(env,struct.pack('<HH',0,68)+main[0])
  self.set(env+6,'HII',0,0,0)
  self.cpu.mem_write(env+68,struct.pack('<HH',14,len(main[14])+4)+main[14])
  self.set(base+0x292b0,'I',struct.unpack_from('<I',config,23)[0])
  self.set(globals_+0x33c,'B',config[8])
  for offset,fn in [(0x23280,math.pow),(0x2327a,math.acos)]:
   self.hooks[offset]=lambda fn=fn:self.function(fn)
   self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+offset,end=base+offset)

 def indexed(self):
  from engine import desktop_palette
  self.stride=1
  for addr,value in [(0x580c4,8),(0x273cc,8),(0x580c0,8),(0x59650,1),(0x562ec,self.w)]:
   self.set(base+addr,'I',value)
  for i,c in enumerate(desktop_palette()):
   self.set(base+0x58920+4*i,'4B',c>>16,c>>8&255,c&255,0)
  # Let GRMIX populate the colour cube, reserve slots for PAL,
  # then do the nearest-colour searches. Stop before GDI creation.
  self.fragment(0x6219,0x62a1)
  self.fragment(0xbd30,0xbeb8,arena+0x6000,0,256,limit=80000000)
  self.desktop=[c&0xffffff for c in self.get(base+0x58920,'256I')]
  self.ramps=self.get(base+0x53000,'2048B')
  assert self.get(base+0x292b0,'I')[0]&0x200

 def function(self,fn):
  # These two CRT helpers consume the x87 stack and return in ST(0).
  cpu=self.cpu
  sw=cpu.reg_read(UC_X86_REG_FPSW)
  top=(sw>>11)&7
  def value(i):
   m,e=cpu.reg_read(UC_X86_REG_FP0+i)
   return math.ldexp(-m if e&32768 else m,(e&32767)-16383-63)
  if fn is math.pow:
   arg=value(top)
   top=(top+1)&7
   x=fn(value(top),arg)
   cpu.reg_write(UC_X86_REG_FPSW,(sw&~0x3800)|(top<<11))
  else:x=fn(value(top))
  sig,e=math.frexp(abs(x))
  cpu.reg_write(UC_X86_REG_FP0+top,(int(sig*(2**64)),((e+16382)|(32768 if x<0 else 0))if x else 0))
  return 0

 def callback(self,cpu,addr,size,data):
  if addr==base+0x1110 and self.positions:return
  super().callback(cpu,addr,size,data)

 def move(self):
  dest,src,length=[self.arg(j)for j in range(3)]
  assert order<=src<order+8192 and order<=dest<order+8192 and length<8192
  self.cpu.mem_write(dest,bytes(self.cpu.mem_read(src,length)))
  return dest

 def property(self):
  oid=self.arg(0)&65535
  tag=self.arg(1)&65535
  if not oid:return {0:head+0x800,14:head+0x844}.get(tag,0)
  return self.objects[oid].get(tag,0)

 def load(self,key):
  b=self.main if key=='start' else vrt.read('analysis/game/content/'+key+'.lca')
  w,s=[vrt.section(b,x)for x in ('WLD','SHP')]
  return self.load_data(w,s)

 def load_data(self,w,s):
  assert len(w)<shapes-world and len(s)<tables-shapes
  self.cpu.mem_write(world,w)
  self.cpu.mem_write(shapes,s)
  for n,(offset,attrs) in enumerate(vrt.records(s)):
   p=offset
   data={}
   for tag,body in attrs.items():
    data[tag]=shapes+p+4
    p+=4+len(body)
   self.set(tables+4*n,'I',shapes+offset)
   for slot,tag in enumerate([1,2],1):self.set(tables+slot*0x20000+4*n,'I',data.get(tag,0))
   self.set(tables+0x60000+4*n,'I',data[11]-4 if 11 in data else 0)
  self.objects={}
  nodes=vrt.objects(w)
  parents=vrt.parent_offsets(nodes)
  for p,(node,child,nxt,attrs)in nodes.items():
   oid=node['id']
   parent=world+parents[p] if parents[p] else 0
   self.set(world+p+16,'II',parent,0)
   table=props+oid*256
   assert table+256<=world and max(attrs)<64
   lookup=self.objects[oid]={}
   index=[0]*64
   for tag,body in attrs.items():
    lookup[tag]=index[tag]=world+p
    p+=4+len(body)
   self.set(0x563b40+oid*4,'I',table)
   self.set(0x58bd40+oid*2,'h',max(attrs))
   self.set(table,'64I',*index)
  self.root=world+next(iter(nodes))
  self.original=bytes(self.cpu.mem_read(world,len(w)))
  return self.get(self.root+26,'3i')

 def order(self,p):
  rows=[]
  while p:
   assert display<=p<display+0x700000
   item,nxt,prev,child,flags=self.get(p+6,'4IH')
   oid=self.get(item+6,'H')[0]
   start=p+self.get(p+2,'H')[0]
   kind,length,count=self.get(start,'3H')
   assert kind==8 and length>=6
   rows.append([oid,flags,count,self.order(child),packed(self.cpu.mem_read(start,length)) if count else None])
   p=nxt
  return rows

 def overlay(self,p):return p

 def frame(self,w,h,eye,angles,pos,sky=None,*,window=None):
  self.cpu.mem_write(world,self.original)
  self.set(self.root+38,'3i',*pos)
  self.set(console+0x36,'3i',*eye)
  self.positions=False
  self.camera(w,h,eye,angles,True)
  self.positions=True
  self.set(globals_,'I',display)
  target=self.root if pos!=[0,0,0]else self.root+self.get(self.root+8,'i')[0]
  # The routine returns a 16-bit count in AX. The upper bits of EAX
  # still contain the display pointer, including when the view is empty.
  count=self.execute(0x1c0b0,target,globals_,0)&65535
  p=display if count else 0
  self.set(head+18,'I',p)
  self.set(0x58bb16,'3i',*eye)
  if count:self.execute(0x419be0-base)
  p=self.get(head+18,'I')[0]
  if p:p=self.overlay(p)
  order=self.order(p)
  self.set(base+0x2956c,'I',depth)
  self.set(base+0x29570,'I',1)
  # The texture slope table and both row strides use the client
  # window, even for the smaller console used by SavePic.
  width,height=window or (w,h)
  assert w<=width and h<=height and width*height<=0x80000
  self.cpu.mem_write(depth,bytes(2*width*height))
  self.set(base+0x29564,'I',surface)
  self.set(base+0x562ec,'I',width*self.stride)
  self.set(base+0x580a8,'4I',width,0,height,0)
  self.set(base+0x273c0,'2H',width,height)
  if sky is None:sky=self.pack_colour(0x1a415d)*(w*h)
  assert len(sky)==w*h*self.stride
  if window:
   row=w*self.stride
   sky=b''.join(sky[i:i+row].ljust(width*self.stride,b'\0')for i in range(0,len(sky),row))
   sky=sky.ljust(width*height*self.stride,b'\0')
  self.cpu.mem_write(surface,sky)
  self.set(base+0x2955c,'I',0)
  if p:self.execute(0xc210,p,0,0)
  def crop(addr,unit):
   image=self.cpu.mem_read(addr,unit*width*h)
   if width!=w:image=b''.join(image[i:i+w*unit]for i in range(0,len(image),width*unit))
   return packed(image)
  return order,crop(surface,self.stride),crop(depth,2)

def cases(r):
 content=Path('analysis/game/content')
 keys=sorted(str(f.relative_to(content).with_suffix('')) for f in content.glob('*/*.lca'))
 # Check the lit mountain in the first batch.
 keys.insert(0,keys.pop(keys.index('world/world_009')))
 for index,key in enumerate(keys):
  size=r.load(key)
  is_world=key.startswith(('world/','myworlds/'))
  for k,yaw in enumerate([0,11526,-4140]):
   pitch=[4551,7055,9139][k]if is_world else [0,5309,9139][k]
   angles=[0,yaw,0,pitch,0,0]
   eye=[2000000,512,2000000]
   r.positions=False
   view=r.camera(117,91,eye,angles,True)
   if is_world:
    d=[10000,27500,4300][k]
    focus=[2006019,0,2014019]
    eye=[v-round(d*view[4*j+2])for j,v in enumerate(focus)]
    pos=[0,0,0]
   else:
    d=max(400,round(max(size)*[2,1.55,4][k]))
    pos=[v+round(d*view[4*j+2])-size[j]//2 for j,v in enumerate(eye)]
   args=[117,91,eye,angles,pos]
   try:
    result=r.frame(*args)
   except Exception:
    print(key,k,'at',hex(r.cpu.reg_read(UC_X86_REG_EIP)),[hex(n)for n in r.get(r.cpu.reg_read(UC_X86_REG_ESP),'6I')])
    raise
   yield [key,args,*result]
  if index%100==0 or is_world:print(index+1,key,flush=True)

def record(out):
 out.mkdir(parents=True,exist_ok=True)
 rows=[]
 for row in cases(Model()):
  rows.append(row)
 (out/'driver-models.json').write_text(json.dumps(rows,separators=(',',':'),allow_nan=False))
 print(len(rows),'complete multi-object display lists',flush=True)
if __name__=='__main__':record(Path('analysis/cad'))
