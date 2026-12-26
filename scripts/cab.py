"""Read the InstallShield 5 cabinets on the supplied Creator disc."""
from pathlib import Path
import json,struct,zlib

def entries(cab, wanted=None):
 b=cab.read_bytes()
 if b[:8]!=b'ISc(\x04\x00\x00\x01':raise ValueError('Expected Creator InstallShield 5 cabinet')
 def u(pos):return struct.unpack_from('<I',b,pos)[0]
 descriptor=u(12)
 table=descriptor+u(descriptor+12)
 def name(offset):
  start=table+offset
  v=b[start:b.index(b'\0',start)].decode('cp1252').lower()
  if v in ('..','.') or '/' in v or '\\' in v:raise ValueError(v)
  return v
 dirs=[name(u(table+4*i)) for i in range(u(descriptor+28))]
 for i in range(u(descriptor+40)):
  entry=table+u(table+4*(i+len(dirs)))
  n,idx,flags,size,compressed=struct.unpack_from('<IIHII',b,entry)
  if flags==8 and size==0:continue
  if flags!=4:raise ValueError(f'Unexpected file flags {flags}')
  folder=dirs[idx]
  filename=name(n)
  if wanted and filename!=wanted:continue
  pos=u(entry+38)
  end=pos+compressed
  if end>len(b):raise ValueError(filename)
  data=bytearray()
  while pos<end:
   count=struct.unpack_from('<H',b,pos)[0]
   pos+=2
   data+=zlib.decompress(b[pos:pos+count],-15)
   pos+=count
  if len(data)!=size or pos!=end:raise ValueError(f'Invalid size for {filename}')
  yield i,folder,filename,data

def unpack(cab=Path('analysis/disc/creator/data1.cab'),out=Path('analysis/game')):
 files={}
 for i,folder,filename,data in entries(cab):
  if folder:folder=('wav/' if folder in ('help','iface') else 'content/')+folder
  elif i<16:folder="3d control"
  elif i>=1293:folder="tutorial"
  path=Path(folder)/filename
  if str(path) in files:raise ValueError(path)
  dest=out/path
  dest.parent.mkdir(exist_ok=True,parents=True)
  dest.write_bytes(data)
  files[str(path)]=len(data)
 Path('analysis/installed.json').write_text(json.dumps(files,indent=2))
 print('Extracted',len(files),'files and verified',sum(files.values()),'bytes')
 return out

def font(out=Path('public/art')):
 # SETUP.INS installs the font directly from its own temporary directory.
 # It does not appear among the game's installed files in DATA1.CAB.
 filename='horatiom.ttf'
 [(i,folder,name,data)]=entries(Path('analysis/disc/creator/_user1.cab'),filename)
 if data[:4]!=b'\x00\x01\x00\x00':raise ValueError('Invalid HoratioDMed font')
 out.mkdir(parents=True,exist_ok=True)
 (out/filename).write_bytes(data)

def agreement(out=Path('analysis/Creator-License.txt')):
 # SETUP.INS displays this text from _USER1 rather than installing it.
 [(_,_,_,data)]=entries(Path('analysis/disc/creator/_user1.cab'),'license.txt')
 if not data.startswith(b'LEGO MEDIA LICENSE AGREEMENT'):
  raise ValueError('Unexpected Creator license text')
 out.parent.mkdir(parents=True,exist_ok=True)
 out.write_bytes(data)

if __name__=='__main__':unpack()
