"""Read the Superscape 5.10 streams embedded in the Creator data.

Lengths inside a block include its 4-byte header. Each list ends at 0xffff.
SHP and WLD have separate trailing tables of editor names and annotations.
"""
from pathlib import Path
from struct import unpack_from,iter_unpack
import re

def read(path):
    b=Path(path).read_bytes()
    if b.startswith(b'LEGO'):
        # LCA stores a decimal record before every 5,000 bytes of VRT payload.
        chunks=[]
        if text(b[8:16])!='1000':raise ValueError(f'Unsupported LCA version in {path}')
        if len(b)<24 or (len(b)-16)%5008<8:raise ValueError(f'Incomplete final LCA record in {path}')
        for o in range(16,len(b),5008):
            data=b[o+8:o+5008]
            # SCL 300 and 786 also process a final zero-length record
            # after a whole number of full-size buffers (REPEAT 0).
            total=sum(memoryview(data).cast('b')) if data or o==16 else unpack_from('<b',b,o-5000)[0]
            if o+8>len(b) or int(text(b[o:o+8]))!=total:
                raise ValueError(f'Invalid LCA record in {path} at byte {o}')
            chunks.append(data)
        b=b''.join(chunks)
    if b[244:248]!=b'.VRT': raise ValueError(path)
    return b

def text(data):
    return data.split(b'\0')[0].decode('latin1').strip()

def sections(b):
    for i in range(unpack_from('<H',b,256)[0]):
        name,o,s=unpack_from('<14sII',b,258+i*22)
        if o+s>len(b):raise ValueError(name)
        yield text(name),b[o:o+s]

def section(b,ext):
    return next(data for name,data in sections(b) if name.endswith('.'+ext))

def records(data, start=256):
    p=start
    while p+2<=len(data):
        group={}
        origin=p
        while True:
            kind=unpack_from('<H',data,p)[0]
            if kind==65535:
                p+=2
                break
            size=unpack_from('<H',data,p+2)[0]
            if size<4 or p+size>len(data):raise ValueError((p,kind,size))
            group[kind]=data[p+4:p+size]
            p+=size
        if not group:break
        yield origin,group

def editor_records(blob, kind):
    """Read the separate SHP/WLD editor stream, including local names and comments."""
    start=unpack_from('<I',blob,240)[0]
    # LCA exports and SHP have an extra terminator before the first name.
    # The main WLD instead starts directly with a type 4 editor record.
    if blob[start:start+2]==b'\xff\xff':
        start+=2
    return {unpack_from('<h',fields[kind])[0]:fields for _,fields in records(blob,start)
            if len(fields.get(kind,b''))==34}


def names(blob,kind):
    prefix=bytes([kind,0,38,0])
    return {unpack_from('<h',blob,m.start()+4)[0]:text(blob[m.start()+6:m.start()+38]) for m in re.finditer(re.escape(prefix)+rb'.{34}\xff\xff',blob,re.S)}

def edge_point(start,end,ratio):
    # SHP vertex type 2. In the viewer (413E0B–413FA9) a zero high
    # byte selects a single arithmetic shift. Otherwise that byte is
    # the multiplier itself. LEGO CAD 10006AA1 does the same in model
    # space when constructing a volume.
    shift=ratio&255
    numerator=(ratio>>8)&255 or 1
    return tuple(a+(((b-a)*numerator)>>shift)for a,b in zip(start,end))

def vertex_frames(d,points):
    # Only moving vertices have a sequence of XYZ triples. On the disc
    # most multi-cell shapes vary the palette only and have no extra XYZ.
    v=d.get(0)
    if not v:return
    count,frames=unpack_from('<HH',v)
    if len(v)==4+8*count:return
    result=[points.copy() for _ in range(frames)]
    pos=4
    for i in range(8,len(points)):
        flags,x,y,z=unpack_from('<Hhhh',v,pos)
        pos+=8
        if flags&0x8000:
            for cell in result[1:]:
                cell[i]=unpack_from('<hhh',v,pos)
                pos+=6
        elif flags==2:
            for cell in result[1:]:
                cell[i]=edge_point(cell[x],cell[y],z)
    assert pos==len(v)
    return result

def edge_rules(d):
    """Retain the interpolation operands for GRMIX 1001F9F4."""
    raw=d.get(0)
    if not raw:return []
    n,frames=unpack_from('<HH',raw)
    p=4
    result=[]
    for i in range(n):
        flags,a,b,ratio=unpack_from('<4H',raw,p)
        if flags&7==2:
            result.append([i+8,a&32767,b&32767,(ratio>>8)or 1,ratio&31])
        p+=8+(6*(frames-1)if flags&0x8000 else 0)
    return result

def mesh(d,cad=False):
    # First eight vertices are implicit bounding box corners. Other vertices
    # use 14 fractional bits and may include additional animation frames.
    points=[tuple(int(bool(i&bit))*16384 for bit in (4,2,1))for i in range(8)]
    if 0 in d:
        v=d[0]
        count,frames=unpack_from('<HH',v)
        p=4
        for _ in range(count):
            flags,x,y,z=unpack_from('<Hhhh',v,p)
            if flags&7==2:
                points.append(edge_point(points[x],points[y],z))
            else:
                points.append((x,y,z))
            p+=8+((frames-1)*6 if flags&0x8000 else 0)
        assert p==len(v)
    edges=list(iter_unpack('<HH',d[1][2:]))
    f=d[2]
    p=2
    faces=[]
    for _ in range(unpack_from('<H',f)[0]):
        flags,face=unpack_from('<HH',f,p)
        sides=flags&255
        ids=unpack_from(f'<{sides}H',f,p+4)
        # A directed edge references its other endpoint when the high bit is set.
        if cad:
            faces.append([(edges[e&32767],e>>15)for e in ids])
            p+=4+sides*2
            continue
        indices=[edges[e&32767][e>>15] for e in ids]
        assert all(i<len(points) for i in indices)
        faces.append([face,flags>>8,*indices])
        p+=4+sides*2
    assert p==len(f)
    return points,faces

def hull(polygons):
    # 10006BE3 preserves original (undirected) edge endpoints in first
    # encounter order. 10006C4D writes a separate, outward-facing triple
    # for each plane. The compact vertex list follows the SHP index order.
    edges=list(dict.fromkeys(e for polygon in polygons for e,reverse in polygon))
    order=sorted(set(i for edge in edges for i in edge))
    faces=[]
    for polygon in polygons:
        (first,r),(second,s)=polygon[:2]
        faces.append((first[1-r],first[r],second[1-s]))
    def local(rows):
        return [[order.index(i) for i in row]for row in rows]
    return {'order':order,'edges':local(edges),'faces':local(faces)}

def textures(d):
    result={}
    p=4
    for _ in range(unpack_from('<H',d)[0]):
        face,n,tex,base=unpack_from('<HHHH',d,p)
        coords=unpack_from(f'<{2*n}f',d,p+20)
        # Preserve the upper detail bits. CAD sets all three when swapping
        # to clear plastic so a later paint operation can recover the decal.
        result[face]=[tex,base,*coords]
        p+=20+8*n
    assert p==len(d)
    return result

def properties(d):
    result={}
    for i in range(unpack_from('<H',d)[0]):
        k,field,val,length,limit=unpack_from('<H32siii',d,4+i*46)
        if k==1:val=text(d[val-4:val-4+length])
        elif k==2:val=unpack_from('<f',d,38+i*46)[0]
        elif k==3:val=bool(val&255)
        result[text(field)]=val
    return result

def objects(data):
    # The names in an LCA use ordinal keys. Object IDs in the game can be
    # sparse. Child and sibling links are relative offsets from the object.
    groups=list(records(data))
    nodes={}
    for offset,d in groups:
        head=d.get(0,b'')
        if len(head)!=64:break
        size,oid,child,sibling=unpack_from('<HHii',head)
        dims=unpack_from('<3i',head,22)
        pos=unpack_from('<3i',head,34)
        shape=unpack_from('<h',head,50)[0]
        flags=unpack_from('<5H',head,54)
        node={'pos':pos,'size':dims,'shape':shape,'flags':flags,'id':oid}
        if 3 in d:
            x,y,z,_,_,_,_,*pivot=unpack_from('<7h3i',d[3])
            node.update(rot=(x,y,z),pivot=pivot)
        if 4 in d:
            assert len(d[4])==10
            node['lod']=unpack_from('<IIH',d[4])
        if 20 in d:
            b=d[20]
            count=unpack_from('<H',b)[0]
            if len(b)==2+48*count:
                node['volumes']=[unpack_from('<12i',b,2+48*i)for i in range(count)]
        if 31 in d:node['props']=properties(d[31])
        if 32 in d:
            node['tex']=textures(d[32])
            if d[32][2]&16:node['texLight']=True
        if 1 in d:node['colors']=list(d[1])
        nodes[offset]=(node,child,sibling,d)
    if not nodes:raise ValueError('No world entries')
    return nodes

def parent_offsets(nodes):
    """Resolve links in tree order, including siblings at lower offsets."""
    parents={}
    def visit(offset,parent):
        while offset:
            if offset in parents:raise ValueError('Circular object list')
            parents[offset]=parent
            _,child,sibling,_=nodes[offset]
            if child:visit(offset+child,offset)
            offset=offset+sibling if sibling else 0
    visit(min(nodes),0)
    if len(parents)!=len(nodes):raise ValueError((len(parents),len(nodes)))
    return parents

def hierarchy(nodes):
    result=[]
    def walk(offset):
        while offset:
            item,child,next_sibling,d=nodes[offset]
            result.append(offset)
            if child:item['children']=list(walk(offset+child))
            yield item
            offset=offset+next_sibling if next_sibling else 0
    trees=list(walk(min(nodes)))
    if len(result)!=len(nodes):raise ValueError((len(result),len(nodes)))
    return trees
