"""Decode the MSFT and SLTG type libraries in the disc’s ActiveX controls."""
from struct import unpack_from
from pathlib import Path
import json,re
from collections import Counter
import pefile

TYPES={0:'Empty',2:'Integer',3:'Long',4:'Single',5:'Double',8:'String',11:'Boolean',12:'Variant',24:'Void',25:'HRESULT'}

TYPES.update({1:'Null',6:'Currency',7:'Date',9:'IDispatch',10:'Error',13:'IUnknown',16:'Char',17:'Byte',18:'UInt16',19:'UInt32',20:'Int64',21:'UInt64',22:'Int',23:'UInt',30:'LPStr',31:'LPWStr'})

def sound_typelib(data):
    """Walk the linked SLTG dispatch records in the supplied TegoDS control."""
    def word(p):return unpack_from('<H',data,p)[0]
    def size(p):return unpack_from('<I',data,p)[0]
    first=36+8*(word(4)-1)+word(8)+9
    assert word(first)==0x501
    block=first+size(first+10)
    base=block+9
    end=base+size(block+5)
    strings=data.index(b'TEGODSLib\0')
    def name(offset):
        start=strings+offset
        return data[start:data.index(b'\0',start)].decode('cp1252')
    def scalar(t):return TYPES.get(t&63,str(t))
    members=[]
    offset=word(end+8)
    for _ in range(word(end)):
        p=base+offset
        assert p<end and word(p)==0x10cb
        offset=word(p+2)
        params=[]
        for j in range((word(p+16)&255)>>3):
            arg=base+word(p+14)+4*j
            assert word(arg)&1
            params.append(dict(name=name(word(arg)&~1),type=scalar(word(arg+2))))
        members.append(dict(id=unpack_from('<i',data,p+6)[0],name=name(word(p+4)),type=scalar(word(p+18)),params=params,invoke=1))
    assert offset==65535 and members[9]['name']=='PlayMs'
    return {'_DTegoDS':dict(members=members)}

def movie_typelib(data):
    """Recover MCIWndX.OCX's film properties, methods and event parameters."""
    def word(p):return unpack_from('<H',data,p)[0]
    def size(p):return unpack_from('<I',data,p)[0]
    def signed(p):return unpack_from('<i',data,p)[0]
    strings=data.index(b'MCIWndX\0',data.index(b'_DMCIWndXEvents\0')-100)
    def name(offset):
        start=strings+offset
        return data[start:data.index(b'\0',start)].decode('cp1252')
    first=36+8*(word(4)-1)+word(8)+9
    # The two enum blocks precede the control and event dispatch tables.
    start=first+size(36)+size(44)
    interfaces={}
    for ordinal,interface in enumerate(('_DMCIWndX','_DMCIWndXEvents'),2):
        assert word(start)==0x501
        block=start+size(start+10)
        base=block+9
        end=base+size(block+5)
        def typename(t,inline):
            code=t if inline else word(base+t)
            if code&63==29:return "OLE_HANDLE"
            return TYPES.get(code&63,str(code&63))
        members=[]
        off=word(end+8)
        for _ in range(word(end)):
            p=base+off
            assert p<end and word(p) in (0x10cb,0x10eb)
            params=[]
            for j in range((word(p+16)&255)>>3):
                param=base+word(p+14)+4*j
                idx=word(param)
                params.append(dict(name=name(idx&~1),type=typename(word(param+2),idx&1)))
            members.append(dict(id=signed(p+6),name=name(word(p+4)),type=typename(word(p+18),True),params=params,invoke=1))
            off=word(p+2)
        assert off==65535
        off=word(end+10)
        for _ in range(word(end+2)):
            p=base+off
            assert p<end and word(p) in (0x420a,0x422a,0x400a)
            members.append(dict(id=signed(p+10),name=name(word(p+4)),type=typename(word(p+8),word(p)&512),params=[],invoke=2))
            off=word(p+2)
        assert off==65535
        interfaces[interface]=dict(members=members)
        start+=size(36+8*ordinal)
    return interfaces

def typelib(path,number=1):
    pe=pefile.PE(str(path))
    entry=next(e for e in pe.DIRECTORY_ENTRY_RESOURCE.entries if str(e.name)=='TYPELIB')
    item=entry.directory.entries[number-1].directory.entries[0].data.struct
    data=pe.get_data(item.OffsetToData,item.Size)
    if data[:4]==b'SLTG' and path.name=='tegods.ocx':return sound_typelib(data)
    if data[:4]==b'SLTG' and path.name=='mciwndx.ocx':return movie_typelib(data)
    assert data[:4]==b'MSFT'
    def u(p):
        return unpack_from('<I',data,p)[0]
    def s(p):
        return unpack_from('<i',data,p)[0]
    def word(p):
        return unpack_from('<H',data,p)[0]
    count=u(32)
    first=84+(4 if u(20)&256 else 0)
    directory=first+4*count
    def section(n):
        return s(directory+16*n)
    def name(i):
        if i<0:return None
        p=section(7)+i
        return data[p+12:p+12+data[p+8]].decode('cp1252')
    def text(i):
        if i<0 or section(8)<0:return None
        p=section(8)+i
        return data[p+2:p+2+word(p)].decode('cp1252')
    def typename(t):
        if t&0x80000000:return TYPES.get(t&65535,str(t))
        off=section(9)+t
        tag=word(off)
        child=u(off+4)
        if tag==26:return 'ByRef '+typename(child)
        if tag==27:return typename(child)+'()'
        if tag==29:
            if child&3:return f'External_{child:X}'
            return name(s(section(0)+child+52))
        return f'Type_{tag:X}'
    result={}
    for i in range(count):
        off=section(0)+u(first+4*i)
        funcs,variables=word(off+24),word(off+26)
        if not funcs+variables:continue
        records=u(off+4)
        n=funcs+variables
        # The three arrays after the records map each member to its
        # dispatch ID, name offset and offset into the variable-size body.
        ids=records+4+u(records)
        members=[]
        for j in range(n):
            p=records+4+u(ids+4*(2*n+j))
            size=word(p)
            member=dict(id=s(ids+4*j),name=name(s(ids+4*(n+j))),type=typename(u(p+4)))
            if j<funcs:
                argc=word(p+20)
                member['slot']=word(p+12)&~3
                member['params']=[]
                for k in range(argc):
                    a=p+size-12*(argc-k)
                    member['params'].append(dict(name=name(s(a+4)),type=typename(u(a)),flags=u(a+8)))
                member['invoke']=(u(p+16)>>3)&15
                if size-12*argc>=32:member['help']=text(s(p+28))
            elif size>=28:member['help']=text(s(p+24))
            members.append(member)
        guid=s(off+44)
        iid=data[section(5)+guid:section(5)+guid+16].hex() if guid>=0 else None
        result[name(s(off+52))]=dict(help=text(s(off+60)),members=members,iid=iid)
    return result

def read_controls(game,analysis):
    controls={}
    for path in (game/'3d control'/'ss3dlego.ocx', game/'legocontrols.ocx',game/'comctl32.ocx',game/'picclp32.ocx',game/'tegods.ocx',game/'mciwndx.ocx',game/'juggler.exe'):
        if path.exists():
            controls.update(typelib(path))
    (analysis/'controls.json').write_text(json.dumps(controls,indent=2))
    return controls

# Native VB5 emits an indirect form control getter followed by one of
# __vbaLateIdCall / CallLd / St. The two words preceding the receiver
# are a dispatch ID and argument count. Above those, the 16-byte VARIANTs
# appear in reverse stack order, with the value at offset 8.

def instructions(path):
    code=[]
    for line in path.read_text().splitlines():
        addr,asm=line.split('  ',1)
        op,_,args=asm.strip().partition(' ')
        args=re.sub(r'\b(?:dword|word|byte|qword) ptr ','',args)
        code.append((addr,op,*args.split(', ',1)))
    return code

def register(v):
    if v in ('ax','bx','cx','dx','si','di'):return 'e'+v
    return v

def value(code,i,key,limit):
    """Back-slice a constant supplier. Stop at opaque or computed values."""
    while i>limit:
        if re.fullmatch(r'-?(?:0x[0-9a-f]+|[0-9]+)',key):return int(key,0)
        key=register(key)
        if not re.fullmatch(r'e(?:[abcd]x|di|si)|\[ebp - 0x[0-9a-f]+\]',key):return
        i-=1
        addr,op,dst,*tail=code[i]
        if op=='call' and key in ('eax','ecx','edx'):return
        if register(dst)!=key or op in ('test','cmp','push'):continue
        if op=='xor' and tail==[dst]:return 0
        if op=='or' and tail==['0xffffffff']:return -1
        if op=='and' and tail==['0']:return 0
        if op in ('mov','movsx','movzx') and tail:key=tail[0]
        else:return

def variant(code,i,end):
    ptr=None
    # Argument initializers can be interleaved with pushes, including a
    # final store just before the control getter.
    for j in range(i+1,end):
        _,op,dst,*tail=code[j]
        if op!='mov':continue
        if tail==['esp']:ptr=dst
        elif ptr and dst==f'[{ptr} + 8]':return value(code,j,tail[0],max(i-256,0))

def trace(code,owner,members,literals):
    for i,(pc,op,slot,*_) in enumerate(code):
        if op!='call' or not re.fullmatch(r'\[e.. \+ 0x34c\]',slot):continue
        recent=range(i-1,max(0,i-100),-1)
        pushes=[j for j in recent if code[j][1]=='push']
        if len(pushes)<2:continue
        if owner!='frmViz' and not any('0x5e0588' in ' '.join(code[j]) for j in recent):continue
        mid=value(code,pushes[1],code[pushes[1]][2],max(0,i-80))
        if mid not in members:continue
        method=members[mid]
        if 'params' not in method:continue
        n=len(method['params'])
        if len(pushes)<3:continue
        length=value(code,pushes[2],code[pushes[2]][2],max(0,i-80))
        if length is not None and length!=n:continue
        blocks=[j for j in recent if code[j][1:]==('sub','esp','0x10')][:n]
        if len(blocks)!=n:continue
        blocks.reverse()
        args=[]
        for j,(a,b) in enumerate(zip(blocks,blocks[1:]+[i])):
            v=variant(code,a,b)
            arg=method['params'][j]
            if v is not None:
                if arg['type']=='String':v=literals.get(hex(v))
                elif arg['type']=='Integer':v=((v+32768)&65535)-32768
                elif arg['type']=='Boolean':v=bool(v)
                elif arg['type']=='Single':v=unpack_from('<f',(v&0xffffffff).to_bytes(4,'little'))[0]
                elif arg['type']=='Long':v=((v+2**31)&0xffffffff)-2**31
                else:v=None
            args.append(v)
        yield {'pc':pc,'id':mid,'method':method['name'],'args':args}


def calls(code,owner,members,literals):
    # Several Select Case arms in the native binary end in the same
    # getter. Walk the last direct jump into that argument block too,
    # retaining each distinct set of constants and its branch address.
    rows=list(trace(code,owner,members,literals))
    if not rows:return
    index={int(a,16):i for i,(a,*_) in enumerate(code)}
    joins=[]
    for j,(pc,op,dest,*_) in enumerate(code):
        if op!='jmp' or not dest.startswith('0x'):continue
        a=index.get(int(dest,16))
        if a is not None and a>j+10:joins.append((a,j))
    for row in rows:
        yield row
        seen=[row['args']]
        i=index[int(row['pc'],16)]
        for a,j in joins:
            if not i-46<=a<i:continue
            block=code[max(0,j-300):j]+code[a:i+1]
            for other in trace(block,owner,members,literals):
                if other['pc']!=row['pc'] or other['id']!=row['id']:continue
                args=other['args']
                covered=any(all(x is None or x==y for x,y in zip(args,known)) for known in seen)
                if not covered:
                    seen.append(args)
                    yield dict(other,branch=code[j][0])

def dispatch(controls,procedures,literals,out):
    key='ISuperscapeLego3DControl'
    if key not in controls:return
    members={m['id']:m for m in controls[key]['members']}
    # VB5's extended control methods come from the form host. The
    # native Move calls use a Single and three Integer variants.
    members[0x80011002]=dict(name='Move',params=[dict(type=t)for t in ['Single','Integer','Integer','Integer']])
    result={}
    for label in procedures:
        code=instructions(out/'assembly'/(label+'.asm'))
        events=list(calls(code,label.split('.')[0],members,literals))
        if events:result[label]=events
    (out/'dispatch.json').write_text(json.dumps(result,indent=2))
    print('Engine calls:',Counter(c['method'] for rows in result.values() for c in rows))
    return result

def timer_frames(path,imports):
    """Integer and Variant arrays assembled on entry to a button timer."""
    code=instructions(path)
    frames={}
    slots=set()
    for i,(_,op,dst,*tail) in enumerate(code):
        if op=='call' and ' + 0x70]' in dst:break
        if op=='mov' and tail and imports.get(tail[0].strip('[]'))=='__vbaVarMove':
            slots.add(dst)
        if op=='call' and dst in slots:
            source=next((r[-1] for r in code[i-1:i-8:-1] if r[1:3]==('lea','edx') and r[-1].startswith('[ebp - ')),None)
            if not source:continue
            offset=int(source[7:-1],0)
            frames[len(frames)+1]=value(code,i,f'[ebp - {hex(offset-8)}]',0)
        if op=='mov' and (m:=re.fullmatch(r'\[e(?:ax|bx|cx|dx|si|di) \+ (\w+)\]',dst)):
            offset=int(m[1],0)
            if offset%2==0 and 2<=offset<=32:frames[offset//2]=value(code,i,tail[0],0)
    return [v for k,v in sorted(frames.items()) if v]

def toolbar(timers,events):
    timers['viewport']={}
    for label,key in [('Module.sub_5B5DD0','settings'),('frmViz.But_selector_Click','accept')]:
        moves=[r['args'] for r in events[label] if r['method']=='Move']
        assert len(moves)==2 and all(isinstance(n,(int,float))and n>0 for row in moves for n in row)
        timers['viewport'][key]={'1024':moves[0],'800':moves[1]}
    for label,items in events.items():
        if not label.startswith('frmButsEd.tmr_'):continue
        key=label.split('_')[1].upper()
        for row in items:
            if row['method']=='SetMarker':
                timers[key]['marker']=row['args']
    for name in ['UNDO','REDO','ROTATE','COPY','BIN','STEPS','PHOTO']:
        assert all(isinstance(i,int) for i in timers[name]['marker'])
    for name,values in [('Pan_MouseDown',[4,5,6,7]),('pic_Zoom_MouseDown',[2,3]),('tmr_examine_Timer',[8,9])]:
        assert sorted(t['args'][1] for t in events['frmViz.'+name] if t['method']=='SetMarker' and t['args'][0]==6)==values

if __name__=='__main__':
    read_controls(Path('analysis/game'),Path('analysis'))
