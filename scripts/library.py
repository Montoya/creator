"""Compile the local disc files into a small catalogue and a shared mesh dictionary."""
import gzip,json,io,shutil,wave,struct,re
from base64 import b64decode
from pathlib import Path
from PIL import Image
import vrt,scl,saves,engine

game=Path('analysis/game')
root=game/'content'
out=Path('public/art')
out.mkdir(exist_ok=True,parents=True)
library={'meshes':[],'catalog':{},'sprites':{},'shapes':{}}
shared={}

def shape_identity(d):
 # SS3DLEGO 004604D0 compares geometry and base colours. The name,
 # construction description and prelit colour lists are not compared.
 # The empty record at the head of the viewer table has index -1.
 def counted(k):
  return d.get(k) if k in d and struct.unpack_from('<H',d[k])[0] else None
 if not counted(2):return None
 return (counted(2),counted(1),counted(0),d.get(3),d.get(9),d.get(10))

def resident_shapes():
 # 00460CB0 searches from the start and keeps the first match. Retain
 # the individual CD records too, for comparisons before viewer import.
 resident={None:-1}
 main_shapes=set(library['shapes'].values())
 result={}
 incoming={}
 for i,d in enumerate(templates.data['models']):
  key=shape_identity({int(k):b64decode(v) for k,v in d.items()})
  if i in main_shapes:
   resident.setdefault(key,i)
  if key in resident:
   if resident[key]!=i:result[i]=resident[key]
  else:
   incoming.setdefault(key,[]).append(i)
 # Only a few non-resident shapes have an equivalent on this CD. Keep
 # a shared number for those, so each import can choose its first one.
 groups={i:ids[0] for ids in incoming.values() if len(ids)>1 for i in ids}
 return result,groups

def sounds(main):
 audio=out/'audio'
 audio.mkdir(exist_ok=True)
 files=[]
 for folder in ('iface','help'):
  for path in sorted((game/'wav'/folder).glob('*.wav')):
   name=path.stem.upper()+'.wav'
   shutil.copyfile(path,audio/name)
   files.append(name)
 section=vrt.section(main,'SND')
 names=vrt.names(section,6)
 mixer=library['mixer']=engine.audio()
 mixer['base']=section[262]
 assert mixer['base']==52
 # Superscape audio chunks have an eight byte descriptor followed by signed PCM.
 start=256
 while start+4<=len(section):
  kind,size=struct.unpack_from('<HH',section,start)
  if kind==65535:break
  assert kind in (0,1) and size>=12
  data=section[start+12:start+size]
  assert section[start+6]==mixer['base']
  key=names[len(library.setdefault('effects',[]))]
  library['effects'].append(key)
  name=key+'.wav'
  with wave.open(str(audio/name),'wb') as wav:
   wav.setnchannels(1)
   wav.setsampwidth(kind+1)
   # Samples B0001 and B0004 have byte-identical copies at 22,050 Hz in
   # the disc's tutorial. The VRT cues all use the same base pitch (52).
   wav.setframerate(22050)
   wav.writeframes(data if kind else bytes(v^128 for v in data))
  files.append(name)
  start+=size
 # SCL Load User Sounds replaces the five P400x slots at launch.
 for i,key in enumerate(library['effects'][:5],1):
  shutil.copyfile(root/f'av/{i}.wav',audio/(key+'.wav'))
 # Keep short effects together so first use never stalls the game
 # while downloading individual WAVs. Slots 1..5 use their AV files.
 with (out/'effects.bin').open('wb')as bank:
  for key in library['effects']:
   wav=(audio/(key+'.wav')).read_bytes()
   bank.write(struct.pack('<I',len(wav)))
   bank.write(wav)
 (out/'available.json').write_text(json.dumps(files))
 print('Sounds',len(files),'including',len(library['effects']),'VRT effects')

def sprite_sheet(main):
 data=vrt.section(main,'SPR')
 count=struct.unpack_from('<H',data,256)[0]
 paloff=258+count*8
 palette=data[paloff:paloff+768]
 atlas=Image.new('P',(2048,2048))
 atlas.putpalette(palette)
 library['spriteBorders']={}
 # Pack in height order, storing native UVs independently from the atlas.
 rows=[]
 library['hotspots']={}
 for i in range(1,count):
  w,h,start=struct.unpack_from('<HHI',data,258+8*i)
  # SS3DLEGO 00409F86, 0048E357. The optional origin follows the
  # SPR pixels. Images without the 0x4000 flag keep their zero origin.
  if i in (274,275,277):
   end=start+(w&16383)*(h&16383)
   library['hotspots'][i]=struct.unpack_from('<hh',data,end) if w&0x4000 else (0,0)
  rows.append((h&16383,w&16383,i,start))
 x=y=height=0
 for h,w,i,start in sorted(rows,reverse=True):
  if w*h<=1:continue
  if x+w>atlas.width:x=0;y+=height;height=0
  assert y+h<=atlas.height
  im=Image.frombytes('P',(w,h),data[start:start+w*h])
  im.putpalette(palette)
  atlas.paste(im,(x,y))
  library['sprites'][i]=[x,y,w,h]
  # Fixed-point slopes can step one texel beyond either endpoint.
  # Preserve the original neighbours, even when the atlas is repacked.
  end=start+w*h
  library['spriteBorders'][i]=list(data[start-w-1:start]+data[end:end+w+1])
  x+=w; height=max(h,height)
 atlas.save(out/'sprites.png',transparency=0)
 Image.frombytes('L',atlas.size,atlas.tobytes()).save(out/'indices.png')
 pal=vrt.section(main,'PAL')
 p=256
 library['palettes']=[]
 library['patterns']=[]
 while p+4<=len(pal):
  kind,length=struct.unpack_from('<HH',pal,p)
  if kind==65535:break
  assert length>=4 and p+length<=len(pal)
  if kind==0:
   assert length==772
   library['palettes'].append([int.from_bytes(pal[j:j+3],'big') for j in range(p+4,p+length,3)])
  elif kind==1:
   # Four indices followed by four "keep background" bytes for each
   # entry, in the same order as the RGB colours in property 0.
   assert length==2052
   patterns={}
   for i in range(256):
    entry=pal[p+4+i*8:p+12+i*8]
    if entry!=bytes([i]*4+[0]*4):
     assert all(n in (0,255) for n in entry[4:])
     patterns[i]=list(entry)
   library['patterns'].append(patterns)
  elif kind==2:
   assert length==260
   levels=list(pal[p+4:p+length])
   assert library.setdefault('lightLevels',levels)==levels
  p+=length
 assert len(library['palettes'])==len(library['patterns'])==4
 # Only these tiles can require a second, back-to-front draw.
 blend={index for row in library['patterns'] for index,entry in row.items()
        if 0<sum(entry[4:])<4*255}
 library['blendIndex']=sorted(blend)
 library['blendSprite']=[]
 for i,(x,y,w,h) in library['sprites'].items():
  if blend.intersection(atlas.crop((x,y,x+w,y+h)).tobytes()):
   library['blendSprite'].append(i)
 # These two embedded PCX files are the six live viewport bezels.
 for name,data in vrt.sections(main):
  if name.startswith('CONSOL~'):
   Image.open(io.BytesIO(data)).save(out/('views'+name[7]+'.png'))
 for i in (265,266,273,274,275,277):
  x,y,w,h=library['sprites'][i]
  atlas.crop((x,y,x+w,y+h)).save(out/f'target{i}.png',transparency=0)
 library['palette']=[int.from_bytes(palette[j:j+3],'big') for j in range(0,len(palette),3)]
 print('Packed',len(library['sprites']),'textures')
 
def shapes(data,relit):
 groups=list(vrt.records(data))
 metadata=vrt.editor_records(data,1)
 # Editor labels can have additional annotations after their fixed-size name.
 labels={struct.unpack_from('<h',data,m.start()+4)[0]:vrt.text(data[m.start()+6:m.start()+38])for m in re.finditer(rb'\x01\x00\x26\x00',data) if m.start()>groups[-1][0]}
 refs={}
 for i,(p,d) in enumerate(groups,-1):
  if i<0:continue
  key=tuple(d.get(k)for k in (0,1,2,3,5,8))+(labels.get(i),)
  if key not in shared:
   shared[key]=len(library['meshes'])
   item={'name':labels.get(i,'')}
   if 2 in d:
    item['points'],item['faces']=vrt.mesh(d)
    # GRMIX 1E2B8 multiplies two counts in an ordered-surface header.
    # These words are dimensions, even though other SHP records contain
    # directed edge indices at the same offset.
    for j,face in enumerate(item['faces']):
     if face[1]&16:
      assert j==0 and len(face)==6
      width,height=struct.unpack_from('<HH',d[2],6)
      item['surfaceFaces']=width*height
    if rules:=vrt.edge_rules(d):item['edgeRules']=rules
    if frames:=vrt.vertex_frames(d,item['points']):
     item['frames']=frames
    item['colors']=list(d[3])
    if 8 in d:
     # Property 8 supplies its own stride. The L 434900 horizontal
     # jaw has shorter lighting rows than its property 3 face list.
     width,rows=struct.unpack_from('<HH',d[8])
     assert len(d[8])>=4+width*rows
     if width!=len(d[3]):item['lightWidth']=width
     if rows>=4:item['lit']=list(d[8][4:4+width*4])
     elif rows:
      item['firstTable']=list(d[8][4:4+width])
      # ccel() in SCL 955 selects one of the three complete Marker
      # colour lists. The shared green faces do not change with it.
      if rows>1:
       item['cells']=[list(d[8][4+r*width:4+(r+1)*width]) for r in range(rows)]
   if 5 in d:item['spec']=vrt.text(d[5]).replace('\r','\n')
   # Native routine 100068b0 extracts each convex volume by the
   # palette group in one of the SHP colour tables, including table 5.
   patterns=re.findall(r'VOL:\s*\{\s*(\d+)\s+([^}]+)\}',item.get('spec',''))
   if patterns:
    _,hull_faces=vrt.mesh(d,cad=True)
   for row,groupspec in patterns:
    width,count=struct.unpack_from('<HH',d[8])
    start=4+(int(row)-1)*width
    assert 1<=int(row)<=count
    palette=d[8][start:start+width]
    # 10006B42 scans the requested colours as a bit mask. The order
    # in the shape comment need not be palette order.
    colours='YE RE BL GR WH BK GY GD MI PK PR YB YL LM BR TW TY TR TG TB TL'.split()
    for colour in sorted(set(groupspec.split()),key=colours.index):
     c=16+8*colours.index(colour)
     polygons=[hull_faces[i]for i,f in enumerate(item['faces']) if len(f)>4 and f[1]&24==0 and (palette[f[0]-1]&248)==c]
     if polygons:item.setdefault('hulls',[]).append(vrt.hull(polygons))
   library['meshes'].append(item)
   templates.shape(d,metadata.get(i))
  refs[i]=shared[key]
  if i in relit:
   item=library['meshes'][refs[i]]
   # GRMIX 1001D8C8 consumes one signed triplet per corner,
   # including the ordered surface's four header entries.
   n,tables=struct.unpack_from('<HH',d[11])
   assert tables==1 and len(d[11])==8+6*n
   assert n==sum(len(face)-2 for face in item['faces'])
   normals=list(struct.iter_unpack('<3h',d[11][8:]))
   previous=item.setdefault('normals',normals)
   assert previous==normals
 return refs

def compile_model(b,key):
 world=vrt.section(b,'WLD')
 if key!='start':templates.catalog_labels(key,world,b)
 nodes=vrt.objects(world)
 relit={n['shape']for n,_,_,attributes in nodes.values()if 23 in attributes}
 shape_map=shapes(vrt.section(b,'SHP'),relit)
 for offset,(node,_,_,d) in nodes.items():
  # frmWalker requests a Long. Numeric values lose their VRT type
  # in JSON, so retain an explicit tag if this field is actually an
  # integer. The supplied models all store it as Single.
  if type(node.get('props',{}).get('MAXIMUM SPEED')) is int:
   node['integerMaximum']=True
  if 'colors' in node and node['shape']!=-1:
   count=len(library['meshes'][shape_map[node['shape']]].get('colors',[]))
   # A handful of face lists run into the following property header.
   # Preserve those bytes for drawing only. Do not enlarge property 1.
   if len(d[1])<count:
    p=offset
    for tag,body in d.items():
     p+=4+len(body)
     if tag==1:break
    node['colourTail']=list(world[p:p+min(4,count-len(d[1]))])
  if 'colors' in node and node['shape']!=-1 and node['colors']==library['meshes'][shape_map[node['shape']]].get('colors'):
   # A private WLD face table can initially match its SHP defaults.
   # Remember its presence without duplicating the bytes in the library.
   node['ownColors']=True
   del node['colors']
  if node['shape']==-1:del node['shape']
  else:node['shape']=shape_map[node['shape']]
  # Attribute 3 stores live orientation followed by the reset words.
  # The viewer restores the latter on LoadBrick and LoadWorld.
  if 3 in d and d[3][:6]!=d[3][6:12]:
   node['initialRot']=struct.unpack_from('<3h',d[3],6)
  if not any(node.get('rot',())):node.pop('rot',None)
  if not any(node['flags']):del node['flags']
  if 'props' in node:
   node['kind']=node['props'].pop('VB DIALOGUE','')
  if 6 in d:node['script']=True
  if 23 in d:
   assert list(d[23])==library['meshes'][node['shape']]['colors']
   node['relight']=True
  if 15 in d:node['snd']=list(struct.unpack_from('<'+'h'*(len(d[15])//2),d[15]))[:12]
  templates.record(node,d,key=='start')
  if name:=chassis.get(key,{}).get(node['id']):
   group='terrainPrograms' if node.get('kind')=='terrain' else 'chassis'
   library.setdefault(group,{})[node['record']]=name
  if driver:=riders.get(key,{}).get(node['id']):
   library.setdefault('riders',{})[node['record']]=driver
  if version:=versions.get(key,{}).get(node['id']):
   library.setdefault('versions',{})[node['record']]=version
  if mechanism:=mechanisms.get(key,{}).get(node['id']):
   library.setdefault('mechanisms',{})[node['record']]=mechanism
 trees=vrt.hierarchy(nodes)
 assert len(trees)==1
 tree=trees[0]
 if key=='start':
  library['shapes']=shape_map
  children=tree['children']
  # The SCL controller group separates the live construction from hidden
  # runtime templates (camera, highlight markers, stud pool, minifigure parts).
  boundary=next(i for i,n in enumerate(children) if n['id']==785)
  library['studs']=[next(n for n,_,_,_ in nodes.values() if n['id']==i) for i in [23,22,19,17,21,20,18,16]]
  # 10017700 scans matching types in object-number order. The
  # nine shape templates themselves cannot be borrowed by UpdateStuds.
  types=set(library['settings']['Stud Display']['t'])
  stud_shapes={n['shape']for n,_,_,_ in nodes.values()if n['id']in types}
  library['studStock']=sorted(n['id']for n,_,_,_ in nodes.values()if n['id']not in types and n.get('shape')in stud_shapes)
  library['studPrototype']=next(n for n,_,_,_ in nodes.values()if n['id']==library['studStock'][0])
  assert len(library['studStock'])+len(types)==library['settings']['Stud Display']['ns']
  library['systems']={n['id']:n.get('props',{}) for n,_,_,_ in nodes.values() if n['id'] in [913,1024,1142,978,793,953,1139,1133,937,1125,1027,1567]}
  # Catapults adopt the first child of 975 for each launch. The same
  # ten projectile templates are shared by every launcher in a world.
  stock=next(n['children'] for n,_,_,_ in nodes.values() if n['id']==975)
  fragments=next(n['children']for n,_,_,_ in nodes.values() if n['id']==1126)
  library['fragmentStock']=[n['id']for n in fragments]
  assert len(fragments)==50 and all(list(n['flags'])==[0,128,0,0,0]for n in fragments)
  library['projectile']=stock[0]
  library['projectileStock']=[n['id'] for n in stock]
  assert stock[0]['id']==1582 and all(n['props']==stock[0]['props'] and n['size']==stock[0]['size'] for n in stock)
  library['floor']=next(n for n,_,_,_ in nodes.values() if n['id']==302)
  library['guides']={n['id']:n for n,_,_,_ in nodes.values() if n['id'] in [998,1007,922,1121,1122,956,962]}
  library['view']=next(n for n in children if n['id']==1023)
  tree={'children':children[:boundary],'size':[0,0,0],'pos':[0,0,0]}
  templates.start_labels(tree)
  library['apparatus']=next(n for n in children if n['id']==794)
 library['catalog'][key]=tree

def thumbnails():
 sheet=Image.new('RGB',(1600,40*70))
 paths=sorted(root.glob('*/*.bmp'))+sorted(root.glob('color/*.gif'))
 for i,path in enumerate(paths):
  im=Image.open(path).convert('RGB')
  x,y=i%16*100,i//16*70
  im.thumbnail((100,70))
  sheet.paste(im,(x,y))
  library.setdefault('thumbs',{})[str(path.relative_to(root).with_suffix(''))]=[x,y,*im.size]
 sheet.crop((0,0,1600,y+70)).save(out/'catalog.png')
 for file in (game/'wav/iface').glob('*.bmp'):
  Image.open(file).save(out/(file.stem+'.png'))

def outfit_tables(path,limits):
 # frmMinifig.Form_Load reads the four accessory limits and the two
 # arrays in sequence. Both halves of a row are property values.
 lines=iter(path.read_text(encoding='cp1252').splitlines()[2:])
 def count(label):
  number,name=next(lines).split(maxsplit=1)
  if name!=label:raise ValueError(f'Expected {label} in {path}')
  return int(number)
 hats,faces,tools,packs=map(count,('HATS','FACES','TOOLS','BACKPACKS'))
 def pairs(name):
  rows=[]
  for _ in range(count(name)):
   row=next(lines)
   if not re.fullmatch('[0-9]{4}',row):raise ValueError(f'Invalid {name} entry in {path}')
   rows.append([int(row[:2]),int(row[2:])])
  return rows
 legs=pairs('LEGS/HIPS')
 torsos=pairs('TORSOS')
 sizes=[hats,faces,packs,len(torsos),tools,len(legs)]
 if sizes!=[n+1 for n in limits]:raise ValueError('Minifig.dat and the Minifigure script disagree')
 return dict(torsos=torsos,legs=legs)


def build():
 global templates,chassis,mechanisms,riders,versions
 main=vrt.read(root/'world/creator.vrt')
 library['sensitivity'],library['mouse']=engine.decode(main)
 library['joystickButtons']=engine.joystick_buttons(main)
 library['frameMs']=engine.frame_period(main)
 library['viewScale']=engine.view_scale(main)
 library['display']=engine.display(main)
 library['consoles']=engine.consoles(main)
 library['viewpoints']=engine.viewpoints(main)
 library['lighting']=engine.lighting(main)
 library['horizon']=engine.horizon(main)
 templates=saves.Templates(root,main)
 # The editor uses these two small fields while arranging new parts,
 # before the larger native export templates are requested.
 library['handles']={k:templates.data[k] for k in ('tail','vacancies')}
 sounds(main)
 sprite_sheet(main)
 thumbnails()
 config,library['scl'],chassis,mechanisms,riders,versions=scl.build()
 library['settings']={k:config[k] for k in ['Step Movement','Navigation Control','Stud Display','Viewpoint','Update Speed','Cursor Key Control']}
 library['outfits']=outfit_tables(root/'minifig/minifig.dat',
     library['scl']['programs']['minifigure']['fields'][9][1])
 compile_model(main,'start')
 for f in sorted(root.glob('*/*.lca')):
  compile_model(vrt.read(f),str(f.relative_to(root).with_suffix('')))
 library['resident'],library['shapeGroups']=resident_shapes()
 templates.save(out)
 data=json.dumps(library,separators=(',',':'),allow_nan=False).encode()
 packed=gzip.compress(data,compresslevel=6,mtime=0)
 (out/'library.bin').write_bytes(packed)
 print('Compiled',len(library['catalog'])-1,'LCA files and the original startup world;',len(library['meshes']),'unique shapes;',len(packed),'bytes compressed')
if __name__=='__main__':build()
