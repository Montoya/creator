"""Reproduce GRMIX's floating point display-list path on isolated SHP records."""
import struct,json,random,base64,zlib
from unicorn import UC_PROT_READ,UC_PROT_WRITE
from pathlib import Path
import vrt
from driver_checks import DisplayReference,base,arena,cfg
from native_checks import stack,stop,UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP

api=arena+0x4000
console=arena+0x8100
request=arena+0x8000
globals_=arena+0x9000
world=arena+0x11000
shape=arena+0x21000
listing=arena+0x50000
matrix=base+0x56960
surface=0x1000000

class Scene(DisplayReference):
 instruction_limit=10000000
 use_sprites=False
 def sprites(self):
  spr=vrt.section(self.main,'SPR')
  count=struct.unpack_from('<H',spr,256)[0]
  self.cpu.mem_map(0x700000,0x500000,UC_PROT_READ|UC_PROT_WRITE)
  self.cpu.mem_write(0x800000,spr)
  self.set(base+0x292ec,'I',count)
  self.set(base+0x29310,'I',0x700000)
  self.set(globals_+0x1ac,'I',0x710000)
  self.set(globals_+0x298,'I',0x720000)
  self.cpu.mem_write(0x720000,vrt.section(self.main,'PAL')[3084:3340])
  for i in range(1,count):
   w,h,offset=struct.unpack_from('<HHI',spr,258+i*8)
   w,h=w&16383,h&16383
   self.set(0x700000+56*i,'2H',w,h)
   self.set(0x710000+22*i+4,'2H',w,h)
   self.set(0x710000+22*i+18,'I',0x800000+offset)
  # Supply the original edge and span scratch buffers directly. No
  # calls to the Windows allocator or display driver are needed.
  self.set(base+0x2951c,'8I',1024,0x730000,0x731000,0x732000,1024,0x740000,0x760000,32768)
  self.set(base+0x2953c,'4I',0x733000,1024,1024,0x736000)
  self.set(base+0x5634c,'I',7)
  self.execute(0x9c60,0,256,arena+0x6000,16)
  self.use_sprites=True

 def __init__(self):
  super().__init__(640,480)
  self.cpu.mem_map(surface,0x200000,UC_PROT_READ|UC_PROT_WRITE)
  self.main=vrt.read('analysis/game/content/world/creator.vrt')
  self.config=next(vrt.records(vrt.section(self.main,'CFG')))[1][36]
  self.cpu.mem_write(cfg,self.config)
  self.set(base+0x273e8,'I',12)
  self.set(base+0x29260,'I',1)
  self.set(base+0x57a84,'I',base+0x57180)
  pal=vrt.section(self.main,'PAL')
  self.palette(pal[260:1028],pal[1032:3080])
  self.set(api+0x194,'I',console)
  for off in [0x2e0,0x2d4,0x2e4,0x4f8,0x410,0x414,0x424,0x294,0x830,0x840,
              0x1ac,0x1b4,0x298,0x328,0x32c,0x33c,0x4fc,0x5b4,0x83c,0x844]:
   self.set(api+off,'I',globals_+off)
  self.set(globals_+0x2e0,'I',listing)
  self.set(globals_+0x2d4,'I',0x80000)
  self.set(globals_+0x4f8,'I',globals_+0x1104)
  self.set(globals_+0x294,'I',arena+0x7000)
  self.set(globals_+0x830,'I',cfg)
  self.set(globals_+0x840,'I',globals_+0x1200)
  self.set(request,'IHIIIHHHIIII',world,1,globals_+0x1300,globals_+0x1308,globals_,0,0,0,globals_+0x1310,globals_+0x1320,globals_+0x1330,globals_+0x1340)
  for off,fn in [(0x1110,lambda:1),(0x1170,self.property)]:
   self.hooks[off]=fn
   self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+off,end=base+off)
  self.brick('bricks/00020403_l300100')
 def property(self):
  tag=self.arg(1)&65535
  return self.props.get(tag,0)
 def brick(self,key,index=1):
  b=vrt.read('analysis/game/content/'+key+'.lca')
  w,s=[vrt.section(b,x)for x in ('WLD','SHP')]
  i,props=list(vrt.records(w))[index]
  shape_id=struct.unpack_from('<H',props[0],50)[0]
  j,mesh=list(vrt.records(s))[shape_id+1]
  self.props={}
  off=i
  for tag,body in props.items():
   if tag in (1,3) or tag==32 and self.use_sprites:self.props[tag]=world+off-i
   off+=4+len(body)
  self.cpu.mem_write(world,w[i:off+2])
  self.set(world+0x36,'H',0)
  self.set(world+0x3a,'2I',0,0)
  self.cpu.mem_write(shape,s[j:])
  self.set(globals_+0x1104,'I',shape)
  off=j
  for tag,body in mesh.items():
   if tag in [1,2]:self.set(globals_+0x1304+(tag-1)*8,'I',shape+off-j+4)
   off+=4+len(body)
  self.count=len(vrt.mesh(mesh)[0])
  return mesh
 def fragment(self,start,end,*args,limit=3000000):
  self.set(stack,'I'+'I'*len(args),stop,*args)
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  try:
   self.cpu.emu_start(base+start,base+end,count=limit)
   assert self.cpu.reg_read(UC_X86_REG_EIP)==base+end
  except Exception:
   print('scene stopped',hex(self.cpu.reg_read(UC_X86_REG_EIP)),[hex(i)for i in self.get(self.cpu.reg_read(UC_X86_REG_ESP),'12I')])
   raise
 def camera(self,w,h,eye,angles,lighting=False):
  rx,ry=(w-1)//2,(h-1)//2
  aspect=rx*16384//ry
  self.set(console,'8H',rx,ry,w//2,h//2,0,w-1,0,h-1)
  self.set(console+0x30,'3H',min(16384,268435456//aspect),min(16384,aspect),8192)
  if getattr(self,'saved_window',None):self.cpu.mem_write(console,self.saved_window)
  self.set(console+0x42,'3i6h',*eye,*angles)
  self.set(globals_,'I',listing)
  self.fragment(0x1ba10,0x1c031 if lighting else 0x1be9e,request)
  return self.get(matrix,'16f')
 def project(self,pos,turn=(0,0,0)):
  self.set(world+0x26,'3i',*pos)
  self.set(self.props[3]+4,'3h',*turn)
  self.fragment(0x1c0b0,0x1c4d6,world,globals_,0)
  end=self.get(base+0x4644c,'I')[0]
  return self.get(matrix+64,'16f'),bytes(self.cpu.mem_read(listing,end-listing))

 def picture(self,w,h,body):
  # The model list contains fixed 20-byte transformed vertices. Stop at
  # the software display boundary, using ordinary memory for the surface.
  self.set(base+0x29564,'I',surface)
  self.set(base+0x562ec,'I',w*4)
  self.set(base+0x580a8,'4I',w,0,h,0)
  self.set(base+0x273c0,'2H',w,h)
  self.cpu.mem_write(surface,struct.pack('<I',0x1a415d)*(w*h))
  self.set(base+0x2955c,'I',0)
  p=30
  x0,y0,x1,y1=w,h,0,0
  for _ in range(struct.unpack_from('<H',body,28)[0]):
   n=struct.unpack_from('<H',body,p+4)[0]&32767
   if n:
    self.execute(0xd460,n,listing+p+6,listing+p)
    for k in range(0 if body[p+2]&16 else n):
     x,y=struct.unpack_from('<hh',body,p+6+k*20)
     x0,x1=min(x,x0),max(x,x1)
     y0,y1=min(y,y0),max(y,y1)
   p+=6+n*20
  left=max(0,x0-1)
  top=max(0,y0-1)
  width=min(x1+2,w)-left
  height=min(y1+2,h)-top
  if width<=0 or height<=0:return
  raw=self.cpu.mem_read(surface,w*h*4)
  rows=b''.join(raw[4*(x+w*y):4*(x+w*y+width)]for y in range(top,top+height)for x in [left])
  return [left,top,width,height,base64.b64encode(zlib.compress(rows,1)).decode()]

def cases(r):
 rng=random.Random(0x1001ba10)
 for w,h in [(476,355),(610,455),(465,252),(597,325),(98,68),(117,115)]:
  for i in range(72):
   angles=[0,rng.randint(-32768,32767),0,rng.randint(-15000,15000),0,rng.randint(-32768,32767)if i%4==0 else 0]
   if i%7==0:angles=[rng.randint(-32768,32767) for _ in range(6)]
   if i<4:angles=[0,0,0,0,0,0]if i==0 else [0,16384,0,0,0,0] if i==1 else [0,13503,0,9306,0,0]
   turn=[0,0,0]if not i%3 else [0,rng.randrange(-2,2)*16384,0]if i%3==1 else [rng.randint(-32768,32767)for _ in range(3)]
   if i<3:turn=[[2000,-3000,500],[0,16384,0],[0,0,0]][i]
   eye=[2000000+rng.randint(-10000,10000),rng.randint(30,15000),2000000+rng.randint(-10000,10000)]
   view=r.camera(w,h,eye,angles)
   size=[160,96,320] if i%3 else [240,32,80]
   pivot=[n//2-1 if i%5 else rng.randint(-n//2,n//2)for n in size]
   r.set(world+0x1a,'3i',*size)
   r.set(r.props[3]+0x12,'3i',*pivot)
   d=[1000,2000,3000,5000,9000,18900,43000,82500][i//3%8]
   x,y=d*rng.uniform(-.25,.25),d*rng.uniform(-.25,.25)
   pos=[e+round(x*view[4*j]+y*view[4*j+1]+d*view[4*j+2])-pivot[j]for j,e in enumerate(eye)]
   args=[w,h,eye,angles,pos,size,turn,pivot]
   model,body=r.project(pos,turn)
   def vs(addr):return [r.get(base+addr+12*k,'3f')for k in range(r.count)]
   screen=[r.get(base+0x443e0+4*k,'2h') for k in range(r.count)]
   yield [args,[view,model,vs(0x4cfc0),vs(0x464e0),screen,polygons(body)],r.picture(w,h,body)]

def polygons(body,uv=False):
 n=struct.unpack_from('<H',body,28)[0]
 p=30
 rows=[]
 for _ in range(n):
  face,flags,shade,count=struct.unpack_from('<HBBH',body,p)
  p+=6
  coords=[struct.unpack_from('<hhfff' if uv else '<hhf',body,p+20*i)for i in range(count&32767)]
  colour=struct.unpack_from('<I',body,p+16)[0]
  rows.append([face,flags,shade,colour,coords])
  p+=len(coords)*20
 assert p==len(body)
 return rows

def shape_cases(r):
 rng=random.Random(0x1001c140)
 eye=[2000000,512,2000000]
 for path in sorted(Path('analysis/game/content/bricks').glob('*.lca')):
  key='bricks/'+path.stem
  b=vrt.read(path)
  rows=list(vrt.records(vrt.section(b,'WLD')))
  for index,(_,d) in enumerate(rows[1:],1):
   if struct.unpack_from('<H',d[0],50)[0]==65535:continue
   mesh=r.brick(key,index)
   size=r.get(world+0x1a,'3i')
   pivot=r.get(r.props[3]+0x12,'3i')
   turn=r.get(r.props[3]+4,'3h')
   angles=[0,rng.randrange(-32768,32768),0,rng.randint(-14000,14000),0,0]
   w,h=rng.choice([(476,355),(610,455),(98,68)])
   view=r.camera(w,h,eye,angles)
   dist=max(sum(size)*2,250)
   pos=[e+round(dist*view[4*j+2])-n//2 for j,(n,e)in enumerate(zip(size,eye))]
   args=[w,h,eye,angles,pos,size,turn,pivot]
   try:
    model,body=r.project(pos,turn)
    faces=polygons(body)
   except Exception:
    print('shape stopped',key,index,size)
    raise
   yield [[key,index],args,faces,r.picture(w,h,body)]

def texture_cases(r):
 r.sprites()
 rng=random.Random(0x1001e550)
 eye=[2000000,512,2000000]
 for path in sorted(Path('analysis/game/content/bricks').glob('*.lca')):
  key='bricks/'+path.stem
  b=vrt.read(path)
  rows=list(vrt.records(vrt.section(b,'WLD')))
  for index,(_,d) in enumerate(rows[1:],1):
   if 32 not in d or struct.unpack_from('<H',d[0],50)[0]==65535: continue
   mesh=r.brick(key,index)
   size=r.get(world+0x1a,'3i')
   pivot=r.get(r.props[3]+0x12,'3i')
   turn=r.get(r.props[3]+4,'3h')
   for k in range(3):
    angles=[0,rng.randrange(-32768,32768),0,rng.randint(-14000,14000),0,0]
    w,h=(476,355)
    view=r.camera(w,h,eye,angles)
    dist=max(sum(size),250)*(k+1)
    pos=[e+round(dist*view[4*j+2])-n//2 for j,(n,e)in enumerate(zip(size,eye))]
    args=[w,h,eye,angles,pos,size,turn,pivot]
    try:
     model,body=r.project(pos,turn)
     faces=polygons(body,True)
     if not any(row[1]&16 for row in faces):continue
     pic=r.picture(w,h,body)
    except Exception:
     print('texture stopped',hex(r.cpu.reg_read(UC_X86_REG_EIP)),key,index,size,[hex(x)for x in r.get(r.cpu.reg_read(UC_X86_REG_ESP),'5I')],hex(r.get(base+0x54140,'I')[0]))
     raise
    yield [[key,index],args,faces,pic]

def frustum_cases(r):
 # Include oblique cuts, line endpoints and intersections with two or
 # three clip planes at once. Use the small consoles to limit readback.
 rng=random.Random(0x10021550)
 eye=[2000000,512,2000000]
 for key,index in [('bricks/00020203_l300300',1),('bricks/00020403_l300100',1),('bricks/01010203_l300400_188',2),('bricks/10020203_l303900',1)]:
  r.brick(key,index)
  size=r.get(world+0x1a,'3i')
  pivot=r.get(r.props[3]+0x12,'3i')
  for k in range(108):
   angles=[0,rng.randint(-32768,32767),0,rng.randint(-12000,12000),0,0 if k%5 else rng.randint(-32768,32767)]
   turn=[0,0,0] if k%3 else [rng.randint(-32768,32767)for _ in range(3)]
   w,h=rng.choice([(98,68),(117,115),(92,52)])
   view=r.camera(w,h,eye,angles)
   d=[80,115,140,175,200,275,330,415,900,4800,99950,100050][k//9]
   ix,iy=k%3-1,k//3%3-1
   x=(d*.5*w/h+rng.randint(-35,35))*ix
   y=(d*.5+rng.randint(-35,35))*iy
   pos=[e+round(x*view[4*j]+y*view[4*j+1]+d*view[4*j+2])-n//2 for j,(e,n)in enumerate(zip(eye,size))]
   args=[w,h,eye,angles,pos,size,turn,pivot]
   try:
    model,body=r.project(pos,turn)
    if len(body)<30:continue
    faces=polygons(body,True)
    pic=r.picture(w,h,body)
   except Exception:
    print('frustum stopped',key,k,hex(r.cpu.reg_read(UC_X86_REG_EIP)))
    raise
   yield [[key,index],args,faces,pic]

def textures(out):
 from PIL import Image
 (out/'driver-sprites.bin').write_bytes(Image.open('public/art/indices.png').tobytes())
 r=Scene()
 r.sprites()
 rows=list(frustum_cases(r))
 (out/'driver-frustum.json').write_text(json.dumps(rows,separators=(',',':'),allow_nan=False))
 print(len(rows),'GRMIX close and distant views,',sum(len(row[2])for row in rows),'visible faces',flush=True)
 r=Scene()
 rows=list(texture_cases(r))
 (out/'driver-textures.json').write_text(json.dumps(rows,separators=(',',':'),allow_nan=False))
 print(len(rows),'GRMIX textured bricks,',sum(len(row[2])for row in rows),'visible faces')

def depth_cases(r):
 r.sprites()
 r.cpu.mem_map(0x600000,0x100000,UC_PROT_READ|UC_PROT_WRITE)
 rng=random.Random(0x10016cd0)
 w,h=117,91
 eye=[2000000,512,2000000]
 shapes=[('00020203_l300300',1),('00020403_l300100',1),('01010203_l300400_188',2),('10020203_l303900',1)]
 shapes.extend([('10020203_l303900_267',1),('10020203_l303900_267',2),('13010206_l486400_190',1),('16020417_chain',2),('16010603_l614000_1',7),('12020403_l487100',1)])
 for k in range(480):
  r.set(base+0x2956c,'I',0x600000)
  r.set(base+0x29570,'I',1)
  r.cpu.mem_write(0x600000,bytes(2*w*h))
  r.set(base+0x29564,'I',surface)
  r.set(base+0x562ec,'I',w*4)
  r.set(base+0x580a8,'4I',w,0,h,0)
  r.set(base+0x273c0,'2H',w,h)
  r.cpu.mem_write(surface,struct.pack('<I',0x1a415d)*(w*h))
  r.set(base+0x2955c,'I',0)
  angles=[0,rng.randint(-32768,32767),0,rng.randint(-12000,12000),0,0]
  items=[]
  dist=[155,340,570,975,3800,87000][k%6]
  for i in range(1+k%4):
   key,index=rng.choice(shapes if k>=240 else shapes[:4])
   key='bricks/'+key
   r.brick(key,index)
   view=r.camera(w,h,eye,angles)
   size=r.get(world+0x1a,'3i')
   pivot=r.get(r.props[3]+0x12,'3i')
   turn=[0,rng.randint(-32768,32767),0]
   pos=[e+round(dist*view[4*j+2])-n//2+rng.randint(-60,60)for j,(e,n)in enumerate(zip(eye,size))]
   if k%11==0 and i==1:
    key,index=items[0][0]
    pos,size,turn,pivot=items[0][1][4:]
    r.brick(key,index)
   args=[w,h,eye,angles,pos,size,turn,pivot]
   model,body=r.project(pos,turn)
   if len(body)<30: continue
   r.set(listing+len(body),'H',65535)
   r.set(listing+22,'H',4)
   items.append([[key,index],args,polygons(body,True)])
   # Camera setup starts a new frame. These isolated transforms
   # belong to the same frame, whose depth buffer was cleared above.
   r.set(base+0x29570,'I',1)
   r.execute(0xc210,listing,0,0)
  def pixels(addr,n):
   return base64.b64encode(zlib.compress(r.cpu.mem_read(addr,n*w*h),1)).decode()
  yield [items,pixels(surface,4),pixels(0x600000,2)]

def depth(out):
 rows=list(depth_cases(Scene()))
 (out/'driver-depth.json').write_text(json.dumps(rows,separators=(',',':'),allow_nan=False))
 print(len(rows),'GRMIX depth-buffer tests',flush=True)

def record(out):
 depth(out)
 textures(out)
 r=Scene()
 rows=list(cases(r))
 (out/'driver-frames.json').write_text(json.dumps(rows,separators=(',',':'),allow_nan=False))
 print(len(rows),'GRMIX camera transforms,',sum(len(row[1][-1])for row in rows),'visible faces')
 rows=list(shape_cases(r))
 (out/'driver-shapes.json').write_text(json.dumps(rows,separators=(',',':'),allow_nan=False))
 print(len(rows),'GRMIX brick shapes,',sum(len(row[2])for row in rows),'visible faces')
if __name__=='__main__':record(Path('analysis/cad'))
