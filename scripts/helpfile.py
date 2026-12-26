"""Read the supplied uncompressed WinHelp context-popups and font runs."""
from pathlib import Path
import struct

def contexts(path):
 data=path.read_bytes()
 def read(fmt,offset,src=data):
  return struct.unpack_from('<'+fmt,src,offset)
 def container(addr):
  allocated,used,_=read('IIB',addr)
  assert used+9<=allocated and addr+allocated<=len(data)
  return data[addr+9:addr+9+used]
 magic,address,_,length=read('4I',0)
 assert magic==0x35f3f and len(data)==length
 # The disc's directory is a single B-tree leaf.
 directory=container(address)
 signature,flags,page_size=read('3H',0,directory)
 assert signature==0x293b and page_size==1024 and len(directory)==38+page_size
 offset=38
 free,entries,previous,following=read('4H',offset,directory)
 assert previous==following==65535
 offset+=8
 files={}
 for _ in range(entries):
  end=directory.index(0,offset)
  name=directory[offset:end].decode('ascii')
  files[name]=container(read('I',end+1,directory)[0])
  offset=end+5
 topics=files['|TOPIC']
 links=files['|CTXOMAP']
 ids={where:context for context,where in struct.iter_unpack('<II',links[2:])}
 assert len(ids)==read('H',0,links)[0]==101
 fonts=files['|FONT']
 names,count,name_start,style_start=read('4H',0,fonts)
 width=(style_start-name_start)//names
 _,points,_,index,r,g,b=read('BBBHBBB',style_start+3*11,fonts)
 start=name_start+width*index
 font=fonts[start:start+width].rstrip(b'\0').decode('cp1252')
 content={}
 address=12
 previous=0xffffffff
 page=0
 chars=0
 while address!=0xffffffff:
  # Record addresses use a 14-bit offset. Context IDs use the number
  # of characters (including formatting markers) since the block start.
  block,relative=divmod(address,16384)
  assert relative>=12 and relative<4096 and block>=page
  if block!=page:
   chars=0
   page=block
  start=block*4096+relative
  size,length,back,next_record,offset,kind=read('5IB',start,topics)
  assert kind in (2,32) and back==previous and size==offset+length
  end=(block+1)*4096
  record=topics[start:min(end,start+size)]
  if len(record)<size:
   record+=topics[end+12:end+12+size-len(record)]
  assert len(record)==size
  identifier=ids.get(block*32768+chars)
  if length and identifier is not None:
   # NUL introduces a formatting command. A change of font surrounds
   # curly quotation marks and apostrophes. Preserve paragraph breaks.
   runs=record[offset:].decode('cp1252').split('\0')
   assert not runs[0] and not runs[-1]
   fmt=record[21:offset]
   pos=fmt.index(b'\x80\x03\x00')
   text=''
   for run in runs[1:]:
    code=fmt[pos]
    assert code in (0x80,0x82,0xff)
    if code==0x82:text=text.rstrip()+'\n'
    text+=run
    pos+=3 if code==0x80 else 1
   assert pos==len(fmt) and code==0xff
   content[identifier]=text.strip()
  chars+=length
  previous,address=address,next_record
 assert set(ids.values())==set(content) and all(content.values())
 return dict(font=font,points=points/2,color='#%02x%02x%02x'%(r,g,b),topics=dict(sorted(content.items())))

if __name__=='__main__':
 help_data=contexts(Path('analysis/game/ctxlego.hlp'))
 print(len(help_data['topics']),help_data['font'],help_data['points'],help_data['color'])
