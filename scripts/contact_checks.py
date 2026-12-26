"""Run the shape reader, rotations and link test in the original CAD code.

Run node scripts/contact-check.mjs --export first. The only input besides
the game extension and raw shape records is the part hierarchy and positions.
No interpreted contact masks or post-rotation geometry are passed in.
"""
from base64 import b64decode
from pathlib import Path
import gzip,json,random,re
from native_checks import Reference,arena,item,cad,table,base,UC_HOOK_CODE

heap=arena+0x60000
objects=arena+0x9000
class Contact(Reference):
 instruction_limit=6000000
 def __init__(self,models):
  super().__init__()
  self.models=models
  self.hooks[0x1370]=lambda:self.props.get((self.arg(0)&65535,self.arg(1)&65535),0)
  for off,fn in [(0x5ad0,self.shape),(0x5b80,lambda:0),(0x72a0,self.link_record)]:
   self.hooks[off]=fn
   self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+off,end=base+off)
  # atoi, memmove, allocation and free stay inside this test arena.
  for entry,off,fn in [(0x78,0x1240,self.number),(0x80,0x2380,self.move),
                       (0x88,0x1004,self.malloc),(0x94,0x1830,lambda:0)]:
   self.set(base+0x1a000+entry,'I',base+off)
   self.hooks[off]=fn
  self.set(base+0x1bc5c,'4I',cad,heap,0,0x28000)
  self.set(base+0x1bc6c,'I',1)
  self.set(table+4,'I',cad)
  self.set(table+8,'I',cad+0x98)
 def number(self):
  v=re.match(rb'[-+]?\d+',bytes(self.cpu.mem_read(self.arg(0),16)))
  return int(v[0]) if v else 0
 def move(self):
  dst,src,count=[self.arg(i) for i in range(3)]
  assert count<=0x28000
  if count:self.cpu.mem_write(dst,bytes(self.cpu.mem_read(src,count)))
  return dst
 def malloc(self):
  p=self.ptr
  self.ptr+=max(8,(self.arg(0)+7)&~7)
  assert self.ptr<arena+0xd0000
  return p
 def shape(self):
  address,kind=self.arg(0),self.arg(1)&65535
  index=self.shapes.get(address)
  if index==None:return 0
  if (index,kind) in self.fields:return self.fields[index,kind]
  blob=self.models[index].get(str(kind))
  if blob==None:return 0
  data=b64decode(blob)
  p=self.storage
  self.storage+=8+((len(data)+3)&~3)
  assert self.storage<heap
  self.set(p,'HH',kind,len(data)+4)
  self.cpu.mem_write(p+4,data+b'\0')
  self.fields[index,kind]=p
  return p
 def tree(self,n,parent=0):
  ident=len(self.shapes)+1
  p=objects+ident*0xc0
  assert p+0xc0<arena+0x20000
  self.cpu.mem_write(p,bytes(0xc0))
  self.shapes[p]=n.get('shape')
  self.props[ident,0]=p
  self.set(p+6,'H',ident)
  self.set(p+0x10,'I',parent)
  self.set(p+0x1a,'6i',*n['size'],*n['pos'])
  self.set(p+0x3a,'I',0 if parent else 2)
  if 'pivot'in n or 'rot'in n:
   q=p+0x70
   self.props[ident,3]=q
   self.set(q+4,'6h',*n.get('rot',[0]*3)*2)
   self.set(q+0x12,'3i',*n.get('pivot',[0]*3))
  prev=None
  for c in n.get('children',[]):
   child=self.tree(c,p)
   if prev:self.set(prev+0xc,'I',child-prev)
   else:self.set(p+8,'I',child-p)
   prev=child
  return p
 def build(self,n):
  self.props={}
  self.fields={}
  self.shapes={}
  self.ptr=arena+0x90000
  self.storage=arena+0x20000
  self.cpu.mem_write(cad,bytes(0x98))
  self.set(cad,'H',1)
  self.set(cad+0x28,'3i',*n['size'])
  self.set(base+0x1bc64,'I',0)
  self.set(base+0x1bc6c,'I',1)
  parent=self.tree(n)
  child=parent+self.get(parent+8,'I')[0]
  def parse():
   self.set(base+0x3d1e0,'4i',0,0,0,0)
   self.execute(0x59d0,child,cad)
  parse()
  turns=self.get(cad+0xc,'i')[0]
  if turns:
   # Exactly the two passes at 10004880. Undo authored yaw before
   # re-reading the part. Then apply the original yaw to its CAD data.
   self.execute(0x56c0,cad)
   self.execute(0x5060,1,4-turns)
   parse()
   self.execute(0x5060,1,turns)
  def entries(idx):
   count=self.get(cad+0x4c+idx*4,'i')[0]
   addr=self.get(cad+0x64+idx*4,'I')[0]
   assert 0<=count<=10000
   return [self.get(addr+32*i,'8i')for i in range(count)]
  top,bottom=entries(0),entries(1)
  self.raw.append((top,bottom))
  hulls=[]
  count,ptr=self.get(cad+0x7c,'2I')
  assert count<=256
  ptr+=4
  for _ in range(count):
   length,verts,edges,faces=self.get(ptr,'4I')
   assert length>=16+12*verts+4*edges+6*faces
   p=ptr+16
   points=[self.get(p+12*i,'3i') for i in range(verts)]
   p+=12*verts
   lines=[self.get(p+4*i,'2H') for i in range(edges)]
   p+=4*edges
   planes=[self.get(p+6*i,'3H') for i in range(faces)]
   hulls.append(dict(points=points,edges=lines,faces=planes))
   ptr+=length
  def short(rows):return [[v[1],v[2]&255,*v[3:7]]for v in rows]
  return dict(top=short(top),bottom=short(bottom),hulls=hulls)
 def link_record(self):
  self.attached=True
  return 0
 def connector_setup(self):
  # No scene mutations. Capture the sequence of slot allocations as each
  # connector would be attached. Slot 9 is a group for exposed top studs.
  for off in (0x18080,):
   self.hooks[off]=lambda:0
   self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+off,end=base+off)
  pool=arena+0xd0000
  self.pool=pool
  config=pool+0x11000
  self.set(config,'4f',100**2,367**2,600**2,1067**2)
  self.set(config+0x20,'9H',*range(1,10))
  self.set(config+0x40,'750H',*range(3000,3750))
  self.set(base+0x3b9c0,'I',config)
  self.set(base+0x3b9c8,'I',4)
  self.set(base+0x3b9d0,'4I',config+32,config+64,config+0x800,750)
  self.set(base+0x3b9e4,'I',7)
  self.set(base+0x3ba18,'4f',1067,.75,1,.5)
  self.set(base+0x3c9cc,'I',0)
  self.set(item+0x10,'I',item+256)
  self.set(item+256+0x1e,'i',1000000)
 def connector_setup_body(self,i):
  obj=dict(size=[800,320,800],pos=[0,0,0])
  self.build(dict(**obj,children=[dict(**obj,shape=i)]))
  for n in range(750):self.props[3000+n,0]=self.pool+80*n
 def connector_scans(self):
  out=[]
  for i,top in ((19,96),(11,0),(236,32),(566,96),(604,32),(652,96),(1035,32)):
   self.connector_setup_body(i)
   # Vary angle, eye position, cover, opacity, group and clipping.
   for trial in range(72):
    upper=top if trial%2 else top+100
    self.set(item+0x1a,'6i',800,upper,800,0,0,0)
    clear=(trial//2)%2
    self.set(cad+6,'B',136 if clear else 24)
    cover=trial//4%3
    self.set(cad+0x58,'I',int(cover>0))
    self.set(cad+0x70,'I',item+512)
    self.set(item+512,'8i',2,top//32,0x1c07,0,0,3,5,0)
    self.set(cad+0x98+6,'B',136 if cover==2 else 24)
    self.set(base+0x3b9e8,'I',0)
    u=trial//12
    x,y,z=[(-80,-90,220),(-80,-100,80),(-160,-102,470),(10,-80,300),(-120,-30,1000),(-80,-620,200)][u]
    co,si=[(1,0),(.8,.6),(0,1)][u%3]
    self.set(base+0x3c9e0,'16f',1,0,0,0,0,co,-si,0,0,si,co,0,x,y,z,1)
    self.execute(0x18560,item,cad)
    size=self.get(base+0x3b9e8,'I')[0]
    assert size<=749
    rows=[]
    for j in range(size):
     p=self.pool+80*j
     w,h,d,xp,yp,zp=self.get(p+0x1a,'6i')
     shape=self.get(p+0x36,'H')[0]
     rows.append([shape] if shape==9 else [shape,xp+w//2,zp+d//2,h,w])
    out.append([i,upper,clear,top,cover,[x,y,z,co,si],rows])
  return out
 def connector_profiles(self):
  # Keep the camera outside this test. A tall parent makes all of
  # the connectors attach to the body itself, without extra groups.
  self.hooks[0x17dc0]=lambda:0
  self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+0x17dc0,end=base+0x17dc0)
  pool=self.pool
  self.set(base+0x3ba2c,'f',0)
  out={}
  for i,shape in enumerate(self.models):
   if not re.search(rb'(?:TOP|TUBE):',b64decode(shape.get('5','')),re.I):continue
   try:
    self.connector_setup_body(i)
    self.set(item+0x1a,'6i',800,100000,800,0,0,0)
    self.set(cad+6,'B',136)
    self.set(base+0x3b9e8,'I',0)
    self.execute(0x18560,item,cad)
    size=self.get(base+0x3b9e8,'I')[0]
    assert size<=748
    rows=[]
    for j in range(size):
     p=pool+80*j
     w,h,d,x,y,z=self.get(p+0x1a,'6i')
     assert w==d and w in (32,48,64),(w,h,d)
     rows.append([x+w//2,y,z+d//2,h,w])
    out[i]=rows
   except Exception:
    from unicorn.x86_const import UC_X86_REG_EIP
    print('Connector shape',i,'at',hex(self.cpu.reg_read(UC_X86_REG_EIP)))
    raise
  return out
 def pair(self,l,r,delta):
  self.set(base+0x1bc6c,'I',0)
  self.set(base+0x1bc64,'I',0)
  self.cpu.mem_write(cad,bytes(0x98*2))
  region=arena+0x10000
  for index,src in enumerate((l,r)):
   addr=cad+index*0x98
   self.set(addr,'H',index+1)
   if index:self.set(addr+0x40,'3i',delta[0]//40,delta[1]//32,delta[2]//40)
   for side,rows in enumerate(self.raw[src]):
    self.set(addr+0x4c+4*side,'i',len(rows))
    self.set(addr+0x64+4*side,'I',region)
    for row in rows:
     self.set(region,'8i',*row)
     region+=32
    assert region<heap
  self.attached=False
  value=self.execute(0x8810,cad+0x98,cad,2)
  assert value in (0,-1)
  return value or int(self.attached)

def main():
 path=Path('analysis/cad')
 data=json.loads((path/'contact-input.json').read_text())
 models=json.loads(gzip.decompress(Path('public/art/native.bin').read_bytes()))['models']
 ref=Contact(models)
 ref.raw=[]
 bodies=[]
 for i,n in enumerate(data['bodies']):
  try:bodies.append(ref.build(n))
  except Exception:
   from unicorn.x86_const import UC_X86_REG_EIP
   print('Part',i,'at',hex(ref.cpu.reg_read(UC_X86_REG_EIP)))
   raise
  if i%250==249:print('Read',i+1,'CAD bodies',flush=True)
 rng=random.Random(0x8810)
 pairs=[]
 def record(l,r,p):
  pairs.append([l,r,p,ref.pair(l,r,p)])
 for l,r,p in data['pairs']:record(l,r,p)
 tops=[i for i,(a,b)in enumerate(ref.raw)if a]
 bottoms=[i for i,(a,b)in enumerate(ref.raw)if b]
 for _ in range(3000):
  l,r=rng.choice(tops),rng.choice(bottoms)
  a=rng.choice(ref.raw[l][0])
  b=rng.choice(ref.raw[r][1])
  record(l,r,[(a[3]-b[3]+rng.randint(-2,2))*40,(a[1]-b[1])*32,(a[4]-b[4]+rng.randint(-2,2))*40])
 ref.connector_setup()
 scans=ref.connector_scans()
 profiles=ref.connector_profiles()
 result=dict(bodies=bodies,pairs=pairs,profiles=profiles,scans=scans)
 print(sum(map(len,profiles.values())),'stud and tube positions across',len(profiles),'shapes')
 (path/'contact-reference.json').write_text(json.dumps(result,separators=(',',':')))
 print(len(bodies),'body records,',sum(len(b['hulls'])for b in bodies),'convex hulls,',len(pairs),'native link checks')

if __name__=='__main__':main()
