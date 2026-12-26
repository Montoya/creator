"""Read the Superscape Control Language symbol tables, source annotations
and postfix bytecode from the supplied engine and game world.
"""
from collections import Counter
from dataclasses import dataclass
from pathlib import Path
from struct import unpack_from
import json, re
import vrt

game=Path('analysis/game')
content=game/'content'
out=Path('analysis/scl')

def u16(data,p=0):return unpack_from('<H',data,p)[0]
def i16(data,p=0):return unpack_from('<h',data,p)[0]

@dataclass(frozen=True)
class Op:
 name:str
 pops:int
 pushes:int

def opcode_table(main):
 # Entries are packed, including the nine-character identifier and its NUL.
 engine=(game/'3d control/ss3dlego.exe').read_bytes()
 p=engine.index(b'end'+bytes(9)+b'\0\0\0\10'+bytes(11)+b'if\0')
 table={}
 while True:
  name=vrt.text(engine[p:p+10])
  k=u16(engine,p+10)
  argc=engine[p+12]
  if k not in table or name in ('endif','endwhile','property'):
   table[k]=Op(name,argc>>4,argc&15)
  p+=27
  if k==0x5ff:break
 # The VRT carries the application-specific SCL extensions in an embedded PE.
 dll=vrt.section(main,'DLL')
 p=dll.index(b'RColl'+bytes(7)+b'!')
 i=0
 while dll[p]!=255:
  name=vrt.text(dll[p:p+10])
  argc=dll[p+12]
  table[1024+i]=Op(name,argc>>4,argc&15)
  p+=32
  i+=1
 # Extension names, argument counts and results come from the
 # descriptors registered by the individual viewer drivers.
 from scl_extensions import DRIVERS,registrations
 for driver in DRIVERS:
  for entry in registrations(game/'3d control'/driver):
   assert entry.code not in table or table[entry.code].name=='APP'
   table[entry.code]=Op(entry.name,entry.pops,entry.pushes)
 assert table[0x407].name=='RotBrick' and table[0x17b].name=='first'
 return table

def debug_info(data):
 names={}
 for number,g in vrt.editor_records(data,0).items():
  raw=g[0]
  title=vrt.text(raw[2:])
  fields={}
  if 2 in g:
   f=g[2]
   for i in range(2,len(f),10):fields[f[i]]=vrt.text(f[i+1:i+10])
  source=g.get(3,b'')
  comments={}
  p=0
  while p+2<len(source):
   offset=u16(source,p)
   end=source.find(b'\0',p+2)
   if end<0:break
   comments[offset]=vrt.text(source[p+2:end]).replace('\r','\n')
   p=end+1
  names[number]=(title,fields,comments)
 return names

def variables(blob,names):
 fields=[]
 if blob[0]!=15:return fields,0
 count=blob[1]
 data=blob[4:4+u16(blob,2)]
 for i in range(count):
  kind=data[3*i];p=u16(data,3*i+1)
  end=u16(data,3*i+4)if i+1<count else len(data)
  raw=data[p:end]
  base=kind&31
  is_array=kind<64
  name=names.get(i,'v'+str(i))
  fmt=['B','h','h','i','i','f','H'][base] if base<7 else None
  if not fmt:val=raw.hex()
  # All byte arrays in this disc use two elements for nTool /
  # nVehNum and 100 for DIR. Other capacities are text buffers.
  # An editor's choice of variable names must not change the values.
  elif is_array and base==0 and u16(raw) not in (2,100):val=vrt.text(raw[2:])
  elif is_array:val=list(unpack_from('<'+str(u16(raw))+fmt,raw,2))if len(raw)>=2 else []
  else:val=unpack_from('<'+fmt,raw)[0]
  fields.append(dict(name=name,type=kind,value=val,length=len(raw)))
 return fields,4+len(data)

def instructions(blob,ops,start):
 p=start
 while p<len(blob):
  offset=p
  k=blob[p];p+=1
  if k>=252:
   k=(k-251)*256+blob[p];p+=1
  arg=None
  if k in (1,2,5,6,7,9,10,12,18,23):
   arg=i16(blob,p);p+=2
  elif k==13:
   arg=unpack_from("<i",blob,p+2)[0];p+=6
  elif k==21:
   arg=u16(blob,p);p+=2+arg
  elif k==14:
   p+=6+blob[p+5]*4+blob[p+4]*6
  elif k==16:
   size=u16(blob,p+1)
   p+=3+size
  elif k==19:
   size=u16(blob,p)
   arg=vrt.text(blob[p+2:p+2+size])
   p+=2+size
  elif k==236:
   arg=unpack_from('<f',blob,p)[0];p+=4
  elif k==238:
   arg=unpack_from('<i',blob,p)[0]/65536;p+=4
  elif k==239:
   arg=u16(blob,p);p+=2
  elif 240<=k<252:
   length=k%4+1
   arg=int.from_bytes(blob[p:p+length],'little',signed=k<244)
   p+=length
  if k not in ops:raise ValueError(f'Unknown opcode {k:x} at {offset} near {blob[offset-10:offset+10].hex(" ")}')
  yield offset,k,arg,p,ops[k]

def name_for(k,arg,op,labels):
 if k==19:return json.dumps(arg)
 if k==239:return '#'+str(arg)+(('_'+re.sub('[^a-zA-Z0-9_]+','_',labels[arg][0]))if arg in labels else '')
 if k in (236,238)or 240<=k<244:return str(arg)
 if 244<=k<252:return hex(arg)
 return op.name

def catalogue_debug(files):
 # In LCAs these keys count records starting at one. They are not
 # the object handles used in creator.vrt. Several identical copies of
 # a program can have different amounts of retained editor information.
 by_image={}
 for path in files:
  world=vrt.section(vrt.read(path),'WLD')
  names=debug_info(world)
  for index,(_,_,_,fields) in enumerate(vrt.objects(world).values(),1):
   if 6 not in fields or index not in names:continue
   blob=fields[6]
   entry=names[index]
   if len(entry[1])!=(blob[1] if blob[0]==15 else 0):continue
   if blob not in by_image or len(entry[2])>len(by_image[blob][2]):
    by_image[blob]=entry
 return by_image


def infer_debug(meta):
 # The editor sometimes kept old label IDs after duplicating an assembly.
 # Match the local layout and the script title first for these families.
 matched={}
 for title,fields,comments in meta.values():
  family=re.sub(r'\[\d+\]$','',title)
  if family in ('Minifigure','Minifigure Walk','Minifigure Drive','Minifigure Fly','Minifigure Face','Destructor Brick','DESTRUCTOR'):
   matched[family]=(family,fields,comments)
 return matched

def code_symbols(raw,key,labels,stock):
 title,fields,comments=labels.get(key,('',{},{}))
 family={6537:'Minifigure',5648:'Minifigure Walk',7682:'Minifigure Drive',7312:'Minifigure Fly',243:'Minifigure Face',610:'Destructor Brick',1041:'DESTRUCTOR'}.get(len(raw))
 n=raw[1] if raw[0]==15 else 0
 if title and n==len(fields):return title,fields,comments
 if family in stock and len(stock[family][1])==n:
  return stock[family]
 if n!=len(fields):return ('',{}, {})
 return title,fields,comments

def lift(blob,ops,labels,key,stock):
 title,names,notes=code_symbols(blob,key,labels,stock)
 fields,start=variables(blob,names)
 stack=[];lines=[];depth=0;tokens=[]
 remaining=iter(sorted(notes.items()))
 note=next(remaining,None)
 def emit(offset,expr):
  nonlocal note
  while note and note[0]<=offset:
   for comment in note[1].splitlines():
    if comment.strip():lines.append('       '+'    '*depth+'// '+comment.strip())
   note=next(remaining,None)
  lines.append(f'{offset:05}  '+'    '*depth+expr)
 def local(index):
  if index.isdigit()and int(index)<len(fields):return fields[int(index)]['name']
  return 'var['+index+']'
 for offset,k,arg,p,op in instructions(blob,ops,start):
  if op.pops>len(stack):raise ValueError((key,offset,op,stack))
  args=stack[-op.pops:] if op.pops else []
  if op.pops:del stack[-op.pops:]
  text=name_for(k,arg,op,labels)
  result=text+'('+', '.join(args)+')'
  tokens.append([offset,k,arg])
  if k==0:
   assert p==len(blob) and not stack,(key,p,stack)
   result='end'
  elif k==3:
   depth=max(depth-1,0);result='end block'
  elif k==1:result='if '+args[0]
  elif k==2:depth=max(depth-1,0);result='else'
  elif k==4:result='do'
  elif k==5:depth=max(depth-1,0);result='until '+args[0]
  elif k==6:depth=max(0,depth-1);result='while '+args[0]
  elif k==7:depth=max(depth-1,0);result='end while'
  elif k==8:result='repeat '+args[0]
  elif k==9:depth=max(depth-1,0);result='next'
  elif k==12:result='switch '+args[0]
  elif k==13:result='case '+str(arg)
  elif k==14:continue
  elif k==16:continue
  elif k==18:result='exit'
  elif k==21:result='alloc('+str(p-offset-3)+')'
  elif k==33:result=args[0]
  elif k==0x8e:result=local(args[0])
  elif k==0x6f:result=args[0]+'['+args[1]+']'
  elif k==0x96:result=args[1]+'.var['+args[0]+']'
  elif k==0x2ea:result=args[0]+'['+args[1]+']'
  elif k in (0x71,0x7b):result=args[0]
  elif k in (0x74,0x75):result=args[0]+text
  elif k in (0x44,0x56,0x63):result=text+args[0]
  elif k in (0x42,0x70,0x72,0x73,0x78,0x79,0x7a)or 0x4b<=k<=0x4f:
   result=args[0]+' '+text+' '+args[1]
  elif k in (48,49,50,51,52,54,55,96,97,98,104,105,106,107) or 0x50<=k<=0x55:
   result='('+args[0]+' '+text+' '+args[1]+')'
  elif k in (19,236,238,239)or 0xf0<=k<0xfc or 0x28<=k<=0x2f:result=text
  if op.pushes:stack.append(result)
  else:
   emit(offset,result)
   if k in (1,2,4,6,8,12):depth+=1
 assert not stack,(key,stack)
 return dict(name=title,fields=fields,code=tokens),'\n'.join(lines)+'\n'

# Signed displacements relative to the next instruction. Case operands
# are values, not destinations, and are kept out of this set.
RELATIVE_BRANCHES = frozenset((1,2,5,6,7,9,12,18))

def compile_program(program,ops,global_fields,float_props):
 # A branch displacement ends at the first byte of the following block.
 # Resolve byte positions once at import, retaining the original op numbers.
 tokens=program['code']
 address={p:i for i,(p,_,_) in enumerate(tokens)}
 # 423777..42675c dispatch on the numeric operands. Resolve their
 # representation once here, using each variable's actual WLD type.
 # 0 = integer, 3 = signed 16.16 fixed point, 4 = IEEE single.
 def field_kind(fields,i):
  if isinstance(i,int) and 0<=i<len(fields):
   return {2:3,4:3,5:4}.get(fields[i]['type']&31,0)
  return 0
 code=[]
 stack=[]
 for p,k,arg in tokens:
  op=ops[k]
  args=stack[-op.pops:] if op.pops else []
  if op.pops:del stack[-op.pops:]
  kind=0
  if k in (67,126,147,236) or 352<=k<=367:kind=4
  if k in (63,189,190,191,238,270) or 304<=k<=309:kind=3
  value=arg if k in (19,236,238,239)or 240<=k<252 else k-40 if 40<=k<=42 else None
  if k in (48,49,50,51,52):
   kind=max(a[0] for a in args)
   if kind:arg=kind
  if k in (66,68,69,75,76,111,113,116,117,123):kind=args[0][0]
  if k==142:kind=field_kind(program['fields'],args[0][1])
  if k==150:kind=field_kind(global_fields.get(args[1][1],[]),args[0][1])
  # A property name can have several types in the same VRT. SPEED
  # is integer on the Stud Display controller, but float on cars.
  if k==47:value='me'
  if k==746 and args[1][1] in float_props and (args[0][1]!='me' or program.get('propertyTypes',{}).get(args[1][1],2)==2):
   kind=4
   arg=101
  if op.pushes:stack.append((kind,value))
  if k in RELATIVE_BRANCHES:arg=address[p+arg+3]
  code.append([k,arg] if arg is not None else [k])
 return {'code':code,'fields':[[f['type'],f['value']]for f in program['fields']]}

def system_order(main):
 # SS3D 421E20 visits the linked scene in depth-first order. Original
 # objects from #785 onward stay in place as CAD inserts assemblies.
 nodes=vrt.objects(vrt.section(main,'WLD'))
 blocked=set()
 order=[]
 system=False
 for p,parent in vrt.parent_offsets(nodes).items():
  n,_,_,attrs=nodes[p]
  if n['id']==785:system=True
  if parent in blocked or n['flags'][3]&0x2000:blocked.add(p)
  elif system and 6 in attrs and not n['flags'][3]&0x40:order.append(n['id'])
 assert len(order)==38 and order.index(888)<order.index(1024)
 return order

def keyboard_tables(main):
 # CFG tag 18 stores three tables of (scan code with modifiers, action).
 # Keep section offsets and empty slots for the source browser.
 raw=vrt.section(main,'CFG')
 pos=256
 tables=[]
 snippets={}
 while pos+4<=len(raw):
  tag,n=unpack_from('<HH',raw,pos)
  if tag==65535:break
  assert 4<=n<=len(raw)-pos
  d=raw[pos+4:pos+n]
  if tag==18:
   assert len(d)==2+u16(d)*6
   tables.append([(pos+4+p,*unpack_from('<HI',d,p)) for p in range(2,len(d),6)])
  if tag==9:
   assert d[0] not in snippets
   snippets[d[0]]=(pos+5,d[1:])
  pos+=n
 assert len(tables)==3
 return tables,snippets

def keyboard(main,ops,selected):
 # The first table belongs to the world viewer. Bit 15 calls a tag 9
 # program, bit 14 writes the low byte into the indicated marker.
 tables,snippets=keyboard_tables(main)
 bindings={}
 for _,scan,action in tables[0]:
  if not action or action==0x46000000:continue
  assert action>>16==0x4600
  bindings[scan]=action&0xffff
 assert len(bindings)==35 and len(snippets)==32
 source=[]
 for number,(_,blob) in snippets.items():
  program,body=lift(blob,ops,{},0,{})
  if (0x8000|number) in bindings.values():
   selected['key'+str(number)]=program
  source.append(f'// CFG program {number}\n{body}')
 (out/'keyboard.txt').write_text(''.join(f'{scan:04x}  {cmd:04x}\n' for scan,cmd in bindings.items())+'\n'.join(source))
 return bindings

def mechanisms(index,programs,selected):
 # Copies of a model in the different worlds refer to their own object
 # numbers. Identify the code family by its opcodes, then KEEP each
 # instance's own handles, initial variables and numeric constants.
 examples={
  'door':[('start',1802),('start',1835),('bricks/13010418_doorlefttb',1)],
  'drawer':[('bricks/13020306_drawer',1)],
  'pennant':[('bricks/16010403_pennant',1)],
  'palm':[('bricks/20111128_palmtree',1)],
  'jack':[('transport/17010207_jack',1)],
  'digger':[('models/6329-digger',967)],
  'lever':[('start',2031),('start',2129),('scenery/ot6330-1',109)],
  'barrier':[('scenery/ot6330-1',2)],
  'dish':[('start',1819),('scenery/ot6332-3',9)],
  'horn':[('start',1897)],
  'phone':[('start',1717)],
  'siren':[('models/6332-trike and minifig',1337)],
  'beacon':[('start',1172),('bricks/16011001_l431900_1',12),('models/6332-trike and minifig',1341)],
 }
 signatures={key:tuple(t[1] for t in p['code']) for key,p in programs.items()}
 kinds={signatures[index[path][obj]]:kind for kind,samples in examples.items() for path,obj in samples}
 result={}
 for path,objects in index.items():
  for node,key in objects.items():
   if kind:=kinds.get(signatures[key]):
    selected[key]=programs[key]
    result.setdefault(path,{})[node]=[kind,key]
 return result

def build():
 out.mkdir(exist_ok=True,parents=True)
 main=vrt.read(content/'world/creator.vrt')
 ops=opcode_table(main)
 w=vrt.section(main,'WLD')
 original=debug_info(w)
 stock=infer_debug(original)
 index={};seen={};symbols={};registry={};float_props=set()
 programs={}
 chassis={}
 files=sorted(content.glob('*/*.lca'))
 local_debug=catalogue_debug(files)
 for file in [None,*files]:
  path=str(file.relative_to(content).with_suffix(''))if file else 'start'
  data=vrt.section(vrt.read(file),'WLD')if file else w
  labels={} if file else original
  listing={}
  for n,_,_,g in vrt.objects(data).values():
   local_types={}
   if 31 in g:
    for i in range(u16(g[31])):
     off=4+i*46
     name=vrt.text(g[31][off+2:off+34])
     local_types[name]=u16(g[31],off)
     if local_types[name]==2:float_props.add(name)
   if 6 not in g:continue
   key=n['id']
   blob=g[6]
   if blob not in seen:
    # Keep file stems stable for runtime mappings and saved links.
    stem=code_symbols(blob,key,labels,stock)[0] or path
    notes={key:local_debug[blob]} if file and blob in local_debug else labels
    program,source=lift(blob,ops,notes,key,stock)
    stem=re.sub(r'[^A-Za-z0-9_-]+','_',stem).strip('_')
    num=len(seen)+1
    filename=f'{num:03}_{key}_{stem}'
    seen[blob]=filename
    name=program['name']or f'{path} object {key}'
    variables=''.join(f"  {i:2}  {f['name']} = {f['value']!r}\n" for i,f in enumerate(program['fields']))
    header=f'// {name}\n// SCL pseudocode. Numbers are byte offsets. Recovered initial memory follows.\n'
    (out/(filename+'.scl')).write_text(header+variables+'\n'+source)
    if local_types:program['propertyTypes']=local_types
    programs[filename]=program
    symbols[filename]={'path':path,'object':key,'length':len(blob),'instructions':len(program['code']),'locals':len(program['fields'])}
   listing[key]=seen[blob]
   # WLD collision controllers belong to both vehicle guides (64)
   # and locked terrain (0x4000). Each script names its own box indices.
   if (g.get(31) and n.get('props',{}).get('VB DIALOGUE')=='vehicle' or
       n.get('flags',[0])[0]&0x4040 and 'cysize' in (ops[k].name for _,k,_ in programs[seen[blob]]['code'])):
    chassis.setdefault(path,{})[key]=seen[blob]
   if not file and key in original and original[key][0].startswith('SCL '):
    fields=programs[seen[blob]]['fields']
    registry[original[key][0][4:]]={f['name']:f['value']for f in fields if len(str(f['value']))<100}
  if listing:index[path]=listing
 (out/'index.json').write_text(json.dumps(dict(objects=index,scripts=symbols),indent=2))
 (out/'instructions.json').write_text(json.dumps(dict(programs=programs,ops={i:vars(op)for i,op in ops.items()}),separators=(',',':')))
 (out/'variables.json').write_text(json.dumps(registry,indent=2))
 print('Decoded',len(programs),'unique script images from',sum(len(l)for l in index.values()),'object scripts across',len(index),'files')
 # Export the routines for which a browser host exists. Each callback is
 # named and mapped explicitly by the JS interpreter.
 execute={'select':('start',889),'properties':('start',997),'brush':('start',787),'undo':('start',1038),'window':('start',885),'count':('start',7),'position':('start',982),'hinge':('start',1144),'hingeOwner':('start',1065),'step':('start',941),
          'rotate':('start',911),'colour':('start',918),'studDisplay':('start',951),'floor':('start',302),
          'lamp':('start',1062),'detonate':('start',2377),'time':('start',1026),'filename':('start',1124),
          'projectile':('start',1582),'forklift':('transport/16020718_fork-lift',1),
          'spring':('action/900_catapult',10)}
 for name,num in {'resetScl':818,'setArena':953,'graphicsMode':1027,'loadSounds':1567,'enableUI':788,'minifigure':869,'copyCollision':970,'wrapMinifigure':1130,'viewpoint':1024,'cameraList':1125,'walk':872,'drive':875,'fly':878,'speed':978,'wheels':980,'terrain':979,
                  'track':1138,'road':1139,'cursor':888,'pitch':1133,'jet':937,
                  'down':1128,'correction':793,'police':1142,'explodeGroup':1225,
                  'studLink':955,'standardPath':998,'eightPath':1007,'hingePath':922,'navigation':936,'tilt':887,
                  'height':983,'land':971,'couple':976,'angle':977,'findDriver':1143}.items():
  execute[name]=('start',num)
 for entry in ('010_mug','010_pizza','030_klaxxon','040_ladder','100_miniradar','110_radar','010_camera','500_010203_wedgelamp','900_catapult'):
  execute[entry.split('_')[-1]]=('action/'+entry,1)
 execute.update({
  'aerial':('action/001_aerial',1),'radioDrive':('action/001_aerial',3),
  'radioFly':('action/001_aerial',4),
  'bike':('transport/18030710_bicycle',4),'motor':('transport/18031810_motorbike',4),
  'rider':('transport/18031910_trike',1),
  'motorRider':('transport/18031810_motorbike',1),
  'trike':('transport/18031910_trike',4),
  'bobTrike':('transport/18031910_bikerbobtrike',4),
  'exhaust':('transport/18031910_bikerbobtrike',55)
 })
 selected={k:programs[index[asset][node]] for k,(asset,node) in execute.items()}
 # Keep the original import and export programs as reference fixtures
 # for the faster typed-array implementation in the browser.
 native_io={k:programs[index['start'][oid]] for k,oid in [('readBlocks',300),('writeBlocks',786)]}
 io_codes=set(i for program in native_io.values() for _,i,_ in program['code'])
 (out/'io.json').write_text(json.dumps(dict(programs={name:compile_program(p,ops,{},float_props) for name,p in native_io.items()},
     ops={i:[ops[i].name,ops[i].pops,ops[i].pushes] for i in sorted(io_codes)})))
 # Two bundled worlds predate the final figure programs. These variants
 # have different code, even though the figure geometry is identical.
 editions={
  'figure1':('world/world_001',2408),'drive1':('world/world_001',2410),
  'figure3':('world/world_003',1531),'walk3':('world/world_003',1532),
  'drive3':('world/world_003',1533),'fly3':('world/world_003',1534),
  'face':('start',884),'face3':('world/world_003',1536),
  'aerialFace':('action/001_aerial',6),
  'oldAerialFace':('mymodels/m19980911174847',872),
  'motorHinge':('models/msc06',2118),
 }
 variants={index[path][obj]:name for name,(path,obj) in editions.items()}
 for key,name in variants.items():selected[name]=programs[key]
 version={path:{oid:variants[key]for oid,key in objects.items()if key in variants}
          for path,objects in index.items()}
 # Each extracted Master Controller block has a balanced stack and
 # ends just before the enclosing branch or loop. Keep internal jumps
 # (including the switch over the seven mouse hit faces) intact.
 master=programs[index['start'][913]]
 selected['master']=master
 for name,first,stop in [('manualHinge',8511,9260),('dragPlane',5051,5505),
                         ('dragHeight',5629,5977),('dragFree',7192,7981),('seed',6232,6897)]:
  block=[t for t in master['code'] if first<=t[0]<stop]
  assert block[0][0]==first and block[-1][0]==stop-1
  selected[name]={'fields':master['fields'],'code':[*block,(stop,0,None)]}
 for table in chassis.values():
  for name in table.values():selected[name]=programs[name]
 keys=keyboard(main,ops,selected)
 parts=mechanisms(index,programs,selected)
 codes={i for v in selected.values() for _,i,_ in v['code']}
 global_fields={oid:programs[name]['fields'] for oid,name in index['start'].items()}
 runtime=dict(keys=keys,systemOrder=system_order(main),floatProperties=sorted(float_props),programs={k:compile_program(v,ops,global_fields,float_props)for k,v in selected.items()},ops={i:[ops[i].name,ops[i].pops,ops[i].pushes] for i in sorted(codes)})
 # The controller reads MouseB ahead of RESUME on every frame while
 # the body waits. Retain original byte offsets at suspension points.
 code=master['code']
 entry=runtime['programs']['master']
 entry['preamble']=next(i for i,(_,k,_) in enumerate(code) if k==14)
 for name in ('master','navigation'):
  code=selected[name]['code']
  entry=runtime['programs'][name]
  entry['waits']={i+1:code[i+1][0] for i,(_,k,_)in enumerate(code) if k==128}
  entry['waits'].update({i:offset for i,(offset,k,_)in enumerate(code) if k==132})
 # Saves change object IDs, filenames and the position within a kit.
 # Select each rider by its bytecode, including the two trike variants.
 rides={index[path][oid]:name for name,(path,oid)in execute.items() if
       name in ('rider','motorRider','bike','motor','trike','bobTrike','exhaust')}
 riders={path:{oid:rides[key]for oid,key in objects.items()if key in rides}
         for path,objects in index.items()}
 return registry,runtime,chassis,parts,riders,version
if __name__=='__main__':build()
