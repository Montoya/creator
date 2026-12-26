"""Read the DemoShield Wizard Trainer on the locally extracted Creator disc."""
from pathlib import Path
import struct,io,json,pefile
from PIL import Image, ImageChops

trainer=Path('analysis/game/tutorial')
out=Path('public/art/trainer')
def u16(b,i):return struct.unpack_from('<H',b,i)[0]
def u32(b,i):return struct.unpack_from('<I',b,i)[0]
def pascal(b,p):return b[p+1:p+1+b[p]].decode('cp1252',errors='replace'),p+1+b[p]

def table(lengths,codes):
 out=[None]*256
 for i,(n,v)in enumerate(zip(lengths,codes)):
  for key in range(v,256,1<<n):out[key]=(i,n)
 assert all(out)
 return out

class DCL:
 """PKWARE binary mode, using the length tables from the disc's player."""
 def __init__(self,player):
  p=player.index(bytes([3,2,3,3,4,4,4,5,5,5,5,6,6,6,7,7,5,3,1,6]))
  self.dist=table(player[p-176:p-112],player[p-112:p-48])
  self.extra=player[p-48:p-32]
  self.base=struct.unpack_from('<16H',player,p-32)
  self.length=table(player[p:p+16],player[p+16:p+32])

 def read(self,data,start):
  mode,window=data[start:start+2]
  if mode or window not in (4,5,6):raise ValueError('Unknown DCL encoding')
  p=start+2
  bits=count=0
  raw=bytearray()
  while True:
   if count<32:
    bits|=u32(data,p)<<count
    count+=32;p+=4
   match=bits&1
   bits>>=1;count-=1
   if match:
    symbol,n=self.length[bits&255]
    bits>>=n;count-=n
    n=self.extra[symbol]
    length=2+self.base[symbol]+(bits&((1<<n)-1))
    bits>>=n;count-=n
    if length==519:break
    symbol,n=self.dist[bits&255]
    bits>>=n;count-=n
    n=2 if length==2 else window
    offset=1+(symbol<<n)+(bits&((1<<n)-1))
    bits>>=n;count-=n
    if offset>len(raw):raise ValueError('Invalid bitmap offset')
    block=raw[-offset:]
    raw.extend((block*(1+length//offset))[:length])
   else:
    raw.append(bits&255)
    bits>>=8;count-=8
   if len(raw)>16*1024*1024:raise ValueError('Oversize bitmap')
  return bytes(raw),p-count//8-start

def directory(b,positions=None):
 # Resource directory, indexed event streams and list of scenes.
 assets={}
 p=u32(b,24)
 count=u32(b,p);p+=4
 for i in range(1,count+1):
  num,kind,flags,size=struct.unpack_from('<HHHI',b,p)
  assert num==i
  name,t=pascal(b,p+10)
  offset=u32(b,t)
  filename,t=pascal(b,t+4)
  extra,w,h=struct.unpack_from('<HHH',b,t+1)
  assets[(name.lower(),filename[-3:].lower())]=dict(id=i,file=filename.lower(),size=size,offset=offset,w=w,h=h)
  p=t+7
 assert p==u32(b,48)
 streams={}
 count=u32(b,p);p+=4
 for i in range(count):
  size,offset=struct.unpack_from('<II',b,p)
  name,p=pascal(b,p+9)
  streams[name]=b[offset:offset+size]
  if positions is not None:positions["streams",name]=offset
 assert p==u32(b,32)-4
 p+=4
 scenes={}
 count=u32(b,p);p+=4
 for i in range(count):
  num,size,offset=struct.unpack_from('<HII',b,p)
  name,p=pascal(b,p+10)
  scenes[name]=b[offset:offset+size]
  if positions is not None:positions["scenes",name]=offset
 order=streams['DBD_SECRET_SCENE_ORDER'][2:].decode('cp1252').strip('\0').split('\0')
 assert set(order)==set(scenes)
 return assets,streams,{name:scenes[name] for name in order}

def read_patterns():
 # Effect 172 uses columns of eight-pixel monochrome PAT tiles in the
 # player's resources. DIB rows are padded to four bytes, bottom first.
 pe=pefile.PE(str(trainer/'demo32.exe'))
 bitmaps=next(e for e in pe.DIRECTORY_ENTRY_RESOURCE.entries if e.id==2)
 pat=next(e for e in bitmaps.directory.entries if str(e.name)=='PAT')
 info=pat.directory.entries[0].data.struct
 data=pe.get_data(info.OffsetToData,info.Size)
 size,w,h,planes,bpp=struct.unpack_from('<IIIHH',data)
 assert (w,h,planes,bpp)==(72,8,1,1)
 start=size+8
 stride=4*((w+31)//32)
 return [list(data[start+n::stride])[::-1] for n in range(w//8)]

def images(b,assets,keys):
 decoder=DCL((trainer/'demo32.exe').read_bytes())
 folder=out/'images'
 folder.mkdir(parents=True,exist_ok=True)
 high=set()
 for name,asset in assets.items():
  if not asset['size']:continue
  raw,n=decoder.read(b,asset['offset'])
  assert n==asset['size'],(name,n,asset)
  im=Image.open(io.BytesIO(raw),formats=['DIB'])
  assert im.size==(asset['w'],asset['h'])
  im=im.convert('RGB')
  if u16(raw,14)==16 and u32(raw,16)==0:
   # These BI_RGB strips are RGB555. Pillow's DIB reader scales
   # each channel by 255/31. Windows copies the high three bits
   # into the low three instead (for instance 4 becomes 33).
   im=im.point([(v&248)|(v>>5) for v in range(256)]*3)
  # DEMO32 0040B61B checks field 51 and bit 11 of field 32 before
  # using field 31 as the colour key. Mask matching applies to the
  # whole bitmap, including disconnected holes within a shape.
  variants=keys.get(name[0],{None})
  for colour in sorted(variants,key=lambda key:key or ()):
   suffix='-'+bytes(colour).hex() if colour and len(variants)>1 else ''
   picture=im.copy()
   if colour:
    r,g,blue=ImageChops.difference(im,Image.new('RGB',im.size,colour)).split()
    diff=ImageChops.lighter(ImageChops.lighter(r,g),blue)
    mask=diff.point(lambda x:255 if x else 0)
    picture.putalpha(mask)
    # The 16-bit player converts both source and transparent colour
    # to a 5:5:5 bitmap before building the mask. For example the
    # main PDA's 189 grey then matches its 191 transparent colour.
    channels=[channel.point(lambda x:0 if x>>3==c>>3 else 255)
              for c,channel in zip(colour,im.split())]
    keyed=ImageChops.lighter(ImageChops.lighter(*channels[:2]),channels[2])
    if ImageChops.difference(mask,keyed).getbbox():
     high.add((name[0],colour))
     alternate=im.copy()
     alternate.putalpha(keyed)
     alternate.save(folder/(str(asset['id'])+suffix+'-555.png'))
   picture.save(folder/(str(asset['id'])+suffix+'.png'))
 return high

def cstr(b,p=0):
 end=b.index(0,p)
 return b[p:end].decode('cp1252',errors='replace'),end+1

def action(code,payload):
 if code in (131,132,133,143):return cstr(payload,5)[0]
 if code==124:return cstr(payload,4)[0]
 if code==145:
  value,p=cstr(payload)
  key,_=cstr(payload,p+1)
  return [key,value]
 if code in (188,189):
  name,p=cstr(payload)
  if code==189:return [name,u16(payload,p),u16(payload,p+2)]
  return [name,u32(payload,p+2)]
 return None

def attributes(b):
 widths={1:4,2:4,3:4,4:4,5:4,6:4,8:1,9:1,32:2,51:1,52:1,44:1,47:1}
 attrs={}
 p=0
 while b[p]!=7:
  k=b[p];p+=1
  n=widths[k]
  attrs[k]=int.from_bytes(b[p:p+n],'little')
  p+=n
 return attrs,p

def node(name,kind,b,records=None):
 attrs,p=attributes(b)
 box=struct.unpack_from('<hh',b,1)+struct.unpack_from('<hh',b,6)
 result=dict(name=name,kind=kind,box=box)
 if kind in (1,3)and attrs.get(32,0)&0x8000:result['autoSize']=True
 if kind in (1,3)and attrs.get(51)==1 and not (attrs.get(32,0)&0x800):result['colourKey']=True
 for k,field in [(3,'start'),(4,'enter'),(5,'leave'),(6,'finish')]:
  if k in attrs:result[field]=attrs[k]
 if not attrs[8]:result['hidden']=True
 if not attrs[9]:result['disabled']=True
 count=b[p+1]
 p+=2
 for _ in range(count):
  version,when,n=b[p:p+3]
  rec=b[p+3:p+3+n]
  assert version==1 and len(rec)==n
  p+=3+n
  code=u16(rec,2)
  if records is not None:records.append((p-n-3,when,code,rec))
  if code==130:continue
  value=action(code,rec[4:])
  cmd=[code,value] if value is not None else [code]
  if code in (131,132,133,143):
   # DEMO32 004393B0 reads a DWORD before the target name.
   # For visibility changes its top bit requests a synchronous paint.
   interval=u32(rec,4)
   if code in (131,143):interval&=0x7fffffff
   if interval:cmd.append(interval)
  result.setdefault('events',{}).setdefault(when,[]).append(cmd)
 # Type-specific data. Text records have a byte count, graphics and
 # groups refer to a NUL-terminated symbolic resource name.
 if kind==0:
  result['line']=struct.unpack_from('<4h',b,p+2)
  p+=10
 if kind==5:p+=6
 if kind==2:p+=3
 if kind==7 and b[p:p+2]==b'\x0a\x1d':
  result['condition']=cstr(b,p+2)[0]
  p=b.rindex(b'(',p)
 while p<len(b):
  k=b[p];p+=1
  if k in (18,23,40):
   value,p=cstr(b,p)
   if value:
    if k==40:result['group']=value
    if k==23 or k==18 and kind==8:result['resource']=value
  elif k==50:
   n=u16(b,p);p+=2
   result['text']=b[p:p+n].rstrip(b'\0').decode('cp1252')
   p+=n
  elif k==54:
   result['animation']=[u16(b,p),u16(b,p+2)]
   p+=4
  else:
   size={10:1,11:4,12:4,13:2,14:2,16:2,19:2,20:2,22:2,25:1,27:2,29:4,30:2,31:4,41:2,53:2}
   if k not in size:raise ValueError((name,k,b[p-5:p+30]))
   if k==11 and kind==0:result['colour']='#'+b[p:p+3].hex()
   if k==12 and kind==0:result['fill']='#'+b[p:p+3].hex()
   if k==14 and kind==0:result['tip']=u16(b,p)
   if k==19:result['font']=u16(b,p)
   if k==20:result['bold']=bool(u16(b,p))
   # DemoShield's DrawTextA flags come from field 22, independent
   # of the value in 27 on the congratulation pages.
   if k==22 and kind==2 and u16(b,p)==8:result['align']=2
   if k==29:result['colour']='#'+b[p:p+3].hex()
   if k==31:result['transparent']=list(b[p:p+3])
   if k==53 and u16(b,p)&8:result.pop('autoSize',None)
   p+=size[k]
 assert p==len(b)
 return result

def presentation(streams,scenes):
 # SECRET_NATIVE_RECT contains the stage and one global keyboard event.
 # The label after attribute 33 names the starting scene. Key 27 runs
 # action 123 even on a title page with no interactive exercise.
 raw=streams['SECRET_NATIVE_RECT']
 w,h,dx,dy=struct.unpack_from('<4H',raw)
 assert raw[34:39]==bytes([7,1,9,1,17]) and raw[47:50]==bytes([1,9,6])
 assert raw[84]==33 and u16(raw,52)==123
 opening,_=cstr(raw,85)
 assert opening in scenes
 stage=dict(width=w,height=h,dpi=[dx,dy],first=opening,exitKey=u16(raw,39))
 order=list(scenes)
 flow={}
 for i,title in enumerate(order):
  block=streams[title+'Property']
  attrs,p=attributes(block)
  assert (attrs[3],attrs[6])==(w,h) and block[p+1]==0
  # Attributes 40 and 23 give the named destination and background.
  # 20 is optional on this disc. The other fields here are fixed size.
  p+=2
  values={}
  while p<len(block):
   tag=block[p];p+=1
   if tag in (40,23):
    values[tag],p=cstr(block,p)
   else:
    p+={12:4,13:2,19:2,20:2,22:2,24:1,34:2,31:4}[tag]
  assert p==len(block)
  mode=attrs.get(4,0)
  page=dict(duration=attrs[5],mode=mode,background=values[23].lower())
  if mode==2:
   page['next']=values[40]
  elif mode==0:
   page['next']=order[i+1]
  elif mode!=8:
   raise ValueError('Unknown lesson navigation mode '+str(mode))
  assert 'next' not in page or page['next'] in scenes
  flow[title]=page
 return stage,flow

def readScenes(streams,scenes):
 result={}
 for title,scene in scenes.items():
  count=u16(scene,0);p=2
  entries=[]
  for i in range(count):
   kind=scene[p]
   name,p=cstr(scene,p+1)
   entries.append(node(name,kind,streams[title+str(i)]))
  assert p==len(scene)
  result[title]=entries
 return result

def build():
 b=(trainer/'creator.dbd').read_bytes()
 assets,streams,scenes=directory(b)
 pages=readScenes(streams,scenes)
 keys={}
 files={'bmp':{},'avi':{},'wav':{}}
 for title,objects in pages.items():
  names={n['name'].lower()for n in objects}
  for n in objects:
   if n['kind']in (1,3):
    key=n['resource'].lower()
    a=assets[(key,'bmp')]
    count=n.get('animation',(0,1))[1]
    assert a['w']%count==0
    w,h=a['w']//count,a['h']
    # 0040DFF0 sizes 0x8000 pictures from the resource before the
    # centring code runs. Attribute 53 bit 3 excludes film strips.
    if n.pop('autoSize',False):
     if n['box'][2:]!=(w,h):
      n['designSize']=n['box'][2:]
      n['box']=n['box'][:2]+(w,h)
    elif n['box'][2:]!=(w,h):
     # 0040B402, mode zero clips at the origin without stretching.
     n['blit']=[0,0,w,h]
    target=tuple(n.pop('transparent',[0,0,0]))
    if n.pop('colourKey',False):n['key']=target
    keys.setdefault(key,set()).add(n.get('key'))
   # A movie appears after its still frame, with its intrinsic rectangle.
   if n['kind']==8:
    n['start']=n.pop('leave',0)
    n['leave']=n['start']+n.pop('finish',0)
   for actions in n.get('events',{}).values():
    for cmd in actions:
     if cmd[0]in (131,132,133,143):assert cmd[1].lower()in names
     if cmd[0]==124:assert cmd[1].lower() in {t.lower()for t in pages}
     if cmd[0]in (188,189):assert (cmd[1][0].lower(),'wav'if cmd[0]==188 else'avi')in assets
 for (name,ext),a in assets.items():
  files[ext][name]=a['id']if ext=='bmp'else a['file'].replace('.avi','.film')
 high=images(b,assets,keys)
 for objects in pages.values():
  for n in objects:
   if 'key'not in n:continue
   name=n['resource'].lower()
   if len(keys[name])>1:
    n['bitmap']=str(files['bmp'][name])+'-'+bytes(n['key']).hex()
   if (name,n['key'])in high:
    n['highBitmap']=str(n.get('bitmap',files['bmp'][name]))+'-555'
 stage,flow=presentation(streams,scenes)
 data={'scenes':pages,'patterns':read_patterns(),'stage':stage,'flow':flow,**files}
 (out/'scenes.json').write_text(json.dumps(data,separators=(',',':')))
 print(f"Imported {len(pages)} lessons and panels, {sum(map(len,pages.values()))} objects, {len(assets)} resources.")
if __name__=='__main__':build()
