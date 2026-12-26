"""Retain VRT record templates for interoperability with local .lca saves.

Only original shapes and script streams from the supplied media are eligible
for export. The browser only needs these tables when it opens a VRT save.
"""
from base64 import b64encode,b64decode
from pathlib import Path
from struct import unpack_from as unpack,pack_into
from collections import Counter
import gzip,json
import vrt,scl

def encode(data):
 return b64encode(data).decode('ascii')

def object_offsets(blob,ops):
 # Type 6 is an object handle. Instructions also contain literal object
 # references (opcode 239). Both must follow each copy of a part.
 offsets=[]
 start=0
 if blob[0]==15:
  start=4+unpack('<H',blob,2)[0]
  for i in range(blob[1]):
   kind,addr=unpack('<BH',blob,4+i*3)
   if kind&31!=6:continue
   p=addr+4
   if kind<64:
    count=unpack('<H',blob,p)[0]
    offsets.extend(p+2+2*j for j in range(count))
   else:offsets.append(p)
 for off,k,arg,end,_ in scl.instructions(blob,ops,start):
  if k==239:offsets.append(off+1)
 return offsets

def export_header(sample,source,revision_step=1):
 # Keep the temporary VCA name from the disc for deterministic exports.
 # A world save advances the shape revision twice, other sections once.
 header=bytearray(sample[:256])
 revision=unpack('<I',source,250)[0]+revision_step
 at=header.index(b'revision ')+9
 size=header.index(b'\n',at)-at
 assert len(str(revision))==size
 header[at:at+size]=str(revision).encode()
 pack_into('<I',header,250,revision)
 return bytes(header)


def annotation(fields):
 # These names, variable lists and comments come only from the disc.
 # A WLD object has label type 0 and an SHP shape has label type 1.
 return {str(k):encode(v) for k,v in fields.items() if k in (0,1,2,3)}


class Templates:
 def __init__(self,root,main):
  sample=vrt.read(root/'world/world_000.lca')
  shp=vrt.section(sample,'SHP')
  wld=vrt.section(sample,'WLD')
  self.ops=scl.opcode_table(main)
  palette=vrt.section(main,'PAL')
  main_world=vrt.section(main,'WLD')
  shapes=vrt.section(main,'SHP')
  self.labels=vrt.editor_records(main_world,0)
  names=[d[0][2:].split(b'\0')[0].decode('latin-1') for d in self.labels.values()]
  # Only palette attributes 0 and 1 travel in a Creator save.
  start,record=next(vrt.records(palette))
  assert list(record)[:2]==[0,1]
  end=start+sum(4+len(record[k]) for k in (0,1))
  occupied={n['id'] for n,_,_,_ in vrt.objects(main_world).values()}
  # ImportObjects takes successive unused handles in the live VRT.
  # Store just the holes before the consecutive tail of the handle space.
  vacancies=[i for i in range(1,max(occupied)) if i not in occupied]
  self.data={'header':encode(sample[:324]),
             'palette':encode(export_header(vrt.section(sample,'PAL'),palette)+palette[256:end]+b'\xff'*2),
             'firstHandle':vacancies[0],'vacancies':vacancies,'tail':max(occupied)+1,
             'world':encode(export_header(wld,main_world)),
             'shapes':encode(export_header(shp,shapes,2)+shapes[256:274]),
             'models':[],'objects':[],'shapeInfo':[],'worldInfo':{},'catalogInfo':{},'padding':{},
             'residentNames':names}
  self.sprite_source=vrt.section(main,'SPR')
  self.dedup={}
  self.defaults={}

 def shape(self,d,metadata):
  self.data['models'].append({str(k):encode(v) for k,v in d.items()})
  self.data['shapeInfo'].append({'order':list(d),'editor':annotation(metadata) if metadata else None})

 def catalog_labels(self,key,world,header):
  # LoadBrick matches editor indices against old handles before
  # reassigning them. Keep this data in the on-demand save templates.
  fields=vrt.editor_records(world,0)
  if fields:self.data['catalogInfo'][key]={i:annotation(d) for i,d in fields.items()}
  count=unpack('<H',header,256)[0]
  self.data['padding'][key]=[header[271+i*22] for i in range(count)]
  # A small number of scenery objects carry attribute 28. Their
  # texture table travels in a fourth section before SHP. The disc
  # supplies a single local sprite sheet, also in the main VRT.
  if count==4 and b'.SPR' in header[258:272]:
   sprites=vrt.section(header,'SPR')
   raw=export_header(sprites,self.sprite_source)+sprites[256:]
   base=b64decode(self.data['header'])
   name=base[base.index(b'TMP'):base.index(b'.VCA')]
   old=header[header.index(b'TMP'):header.index(b'.VCA')]
   data={'header':encode(header[:346].replace(old,name)),
         'image':encode(raw[:256].replace(old,name)+raw[256:])}
   assert self.data.setdefault('sprites',data)==data

 def start_labels(self,tree):
  def collect(node):
   oid=node.get('id')
   if oid in self.labels:
    self.data['worldInfo'][oid]={'record':node['record'],'editor':annotation(self.labels[oid])}
   for child in node.get('children',[]):collect(child)
  collect(tree)

 def state_key(self,code,offsets):
  # The bytecode and variable declarations identify a program even when
  # its object literals have already moved with a particular assembly.
  end=4+unpack('<H',code,2)[0]
  program=bytearray(code)
  for p in offsets:
   if p>=end:program[p:p+2]=bytes(2)
  return code[:4+3*code[1]],bytes(program[end:])

 def record(self,node,d,startup=False):
  head=bytearray(d[0])
  # The offsets, sizes, coordinates, shape index and runtime handle are
  # filled at serialization. The original reserved flag bytes are retained.
  head[:20]=bytes(20)
  head[22:46]=bytes(24)
  head[50:52]=bytes(2)
  key=tuple((k,bytes(head)if k==0 else v) for k,v in d.items() if k!=1)
  if key not in self.dedup:
   self.dedup[key]=len(self.data['objects'])
   record={str(k):encode(v) for k,v in key}
   record['order']=list(d)
   if 6 in d:
    record['references']=object_offsets(d[6],self.ops)
   self.data['objects'].append(record)
  node['record']=self.dedup[key]
  # Colour tables live on individual instances. Two variants can share
  # a template while placing their palette between different fields.
  order=self.data['objects'][node['record']]['order']
  if 1 in d and order!=list(d):
   node['fieldOrder']=list(d)
  if not startup and d.get(6,b'')[:1]==b'\x0f':
   b=d[6]
   offsets=self.data['objects'][node['record']]['references']
   key=self.state_key(b,offsets)
   self.defaults.setdefault(key,set()).add(b[:4+unpack('<H',b,2)[0]])

 def save(self,out):
  # creator.vrt snapshots live scripts in the opening scene. In particular
  # five figures already have limbs and shared controller handles assigned.
  # ImportObjects only relocates instructions, never live SCL variables.
  # Use the disc's uninitialised variable image when unambiguous. Retain the
  # original table indices for projects stored before this normalisation.
  for record in self.data['objects']:
   if '6' not in record:continue
   code=b64decode(record['6'])
   if code[0]!=15:continue
   key=self.state_key(code,record['references'])
   candidates=self.defaults.get(key,set())
   if len(candidates)==1:
    header=next(iter(candidates))
    record['6']=encode(header+code[len(header):])
  data=gzip.compress(json.dumps(self.data,separators=(',',':')).encode(),compresslevel=6,mtime=0)
  (out/'native.bin').write_bytes(data)
  print('Stored',len(self.dedup),'VRT object templates;',len(data),'bytes compressed')
