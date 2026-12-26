"""Read native VB5 object tables, associated event stubs and embedded pictures."""
import io
import re
import struct
from PIL import Image
import capstone
import pefile


def imports(pe, game):
    """VB5 also imports intrinsic functions by their runtime ordinal."""
    symbols={}
    for lib in pe.DIRECTORY_ENTRY_IMPORT:
        key=lib.dll.decode().lower()
        exports={}
        if key=='msvbvm50.dll' and (game/key).exists():
            runtime=pefile.PE(str(game/key))
            exports={v.ordinal:v.name for v in runtime.DIRECTORY_ENTRY_EXPORT.symbols}
        for item in lib.imports:
            name=item.name or exports.get(item.ordinal)
            if name:symbols[hex(item.address)]=name.decode()
    return symbols

def methods(pe, prefix):
    data=pe.get_memory_mapped_image()
    base=pe.OPTIONAL_HEADER.ImageBase
    def read(addr,n):
        return data[addr-base:addr-base+n]
    def word(addr):
        return struct.unpack_from("<H",data,addr-base)[0]
    def ptr(addr):
        return struct.unpack_from("<I",data,addr-base)[0]
    def string(addr):
        # The tail of the form name array can be absent for private
        # methods. Never treat a non-pointer as a negative slice.
        if not base<=addr<base+len(data):return ""
        return read(addr,256).partition(b"\0")[0].decode("latin1")

    header = base+data.index(b"VB5!")
    project = ptr(header+48)
    table = ptr(project+4)
    objects={}
    for i in range(word(table + 42)):
        obj = ptr(table + 48) + 48 * i
        info = ptr(obj)
        name = string(ptr(obj + 24))
        count = ptr(obj + 28)
        if not name.startswith(prefix):
            continue
        names = [string(ptr(ptr(obj + 32) + j * 4)) for j in range(count)]
        controls=[]
        owners={}
        for j in range(ptr(info+88)):
            control=ptr(info+92)+40*j
            child=string(ptr(control+32))
            controls.append(child)
            event_table=ptr(control+24)
            if not event_table:continue
            for index in range(word(control+2)):
                entry=ptr(event_table+24+4*index)
                if entry:owners[entry+8]=dict(control=child,eventIndex=index)
        stubs = sorted(ptr(ptr(info + 104) + 4 * j) for j in range(word(info + 96)))
        jumps = [a for a in stubs if read(a, 1) == b"\xe9"]
        assert len(jumps) == count
        methods={}
        bindings={}
        for j, a in enumerate(jumps):
            label = names[j]
            if not re.fullmatch("[A-Za-z_][A-Za-z_0-9]*",label):
                label="unknown_"+str(j)
            elif names.count(label)>1:
                # Separate the property getter and setter.
                label+=f"_{j}"
            if a in owners:bindings[label]=owners[a]
            elif ptr(a-4)==0xffff:bindings[label]=dict(private=True)
            methods[label]=hex((a+5+ptr(a+1))&0xffffffff)
        objects[name]={"controls":controls,"methods":methods,"bindings":bindings}
    return objects


def sliders(path, art, out):
    pe=pefile.PE(str(path))
    data=pe.get_memory_mapped_image()
    objects=methods(pe,("Blue","Yellow"))
    # Each control embeds one long strip with the bead baked in, and
    # separate directional buttons. The original clips the strip in PicClip.
    class_names=list(objects)
    starts={data.index(n.encode()+b"\0("):n for n in class_names}
    count=0
    for m in re.finditer(rb"img?Scrl(800|1024)(L|R)?\x00\x18\x02....lt\0\0(.{4})(?=BM)",data,re.S):
        size=int.from_bytes(m[3],"little")
        owner=starts[max(start for start in starts if start<m.start())]
        name="SLIDER_"+owner.removesuffix("PercentSlider").upper()+"_"+m[1].decode()
        if m[2]:
            name+="_"+m[2].decode()
        image=Image.open(io.BytesIO(data[m.end():m.end()+size]),formats=["BMP"])
        image.convert("RGB").save(art/(name+".png"))
        count+=1
    assert count==12
    disassemble(pe,objects,out/"sliders")
    return objects


def disassemble(pe,objects,listings):
    data=pe.get_memory_mapped_image()
    listings.mkdir(exist_ok=True)
    decoder=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    imports={hex(i.address):i.name.decode() for lib in pe.DIRECTORY_ENTRY_IMPORT for i in lib.imports if i.name}
    addresses=sorted((int(addr,16),owner+"."+method) for owner,o in objects.items() for method,addr in o["methods"].items())
    base=pe.OPTIONAL_HEADER.ImageBase
    for j,(addr,label) in enumerate(addresses):
        end=addresses[j+1][0] if j+1<len(addresses) else base+len(data)
        with (listings/(label+".asm")).open("w") as f:
            for pc,size,op,args in decoder.disasm_lite(data[addr-base:end-base],addr):
                symbol=imports.get(args[11:-1],"") if args.startswith("dword ptr [") else ""
                print(f"{pc:08x}  {op} {args} {symbol}",file=f)
                if j==len(addresses)-1 and op=="ret" and args:
                    break


def form_pictures(pe,art):
    """Serialized VB StdPicture objects outside the PE resource directory."""
    data=pe.get_memory_mapped_image()
    controls={"Image_painticon":"paint","Image1":"sound-slot"}
    for key,name in controls.items():
        match=re.search(key.encode()+rb"\x00\x18(?:\x01\x00\x00)?\x02....lt\0\0(.{4})",data,re.S)
        if not match:
            continue
        size=int.from_bytes(match[1],"little")
        im=Image.open(io.BytesIO(data[match.end():match.end()+size]),formats=["BMP","ICO"])
        im.save(art/(name+".png"))

def icons(pe,art):
    """Mouse icons loaded by the forms and the executable's 32px icon."""
    def resource(kind,key):
        table=next(x for x in pe.DIRECTORY_ENTRY_RESOURCE.entries if x.id==kind)
        entry=next(x for x in table.directory.entries if (str(x.name) if x.name else x.id)==key)
        record=entry.directory.entries[0].data.struct
        return pe.get_data(record.OffsetToData,record.Size)
    points={}
    for kind,group,label in [(12,'WAND','wand'),(14,'ZBRICK','brick-cursor'),(14,1,'creator-icon')]:
        header=resource(kind,group)
        _,ty,count=struct.unpack_from('<3H',header)
        assert count==1
        size,index=struct.unpack_from('<IH',header,14)
        raw=resource(1 if ty==2 else 3,index)
        assert len(raw)==size
        if ty==2:
            points[label]=struct.unpack_from('<HH',raw)
            raw=raw[4:]
        w,h,planes,bpp=struct.unpack_from('<iiHH',raw,4)
        assert (w,h)==(32,64)
        ico=struct.pack('<HHHBBBBHHII',0,1,1,w,h//2,0,0,planes,bpp,len(raw),22)
        image=Image.open(io.BytesIO(ico+raw),formats=['ICO']).convert('RGBA')
        image.save(art/(label+'.png'))
    return points

def instruments(pe,art):
    """frmWalker Line, Shape and PictureBox records, in design twips."""
    data=pe.get_memory_mapped_image()
    def rgb(b):
        return "#"+b[:3].hex()
    controls={}
    for match in re.finditer(rb"(dial|gnomon)\0\x17(?:\x01(..))?\x02(....)\x03(....)\x04(....)\x05(....)\x06(....)\x0c(..)",data,re.S):
        name=match[1].decode()
        if match[2]:name+=str(int.from_bytes(match[2],"little"))
        xy=[int.from_bytes(match[i],"little",signed=True) for i in range(4,8)]
        controls[name]=dict(coords=xy,color=rgb(match[3]),width=int.from_bytes(match[8],"little"))
    for match in re.finditer(rb"(powerminus|powerplus|altitudeneedle)\0\x16\x04(.{8})\x0f(.{4})",data,re.S):
        controls[match[1].decode()]=dict(coords=struct.unpack("<4h",match[2]),color=rgb(match[3]))
    assert set(controls)=={"gnomon","dial0","dial2","dial3","powerplus","powerminus","altitudeneedle"}
    match=re.search(rb"glassAH\0.{1,16}?lt\0\0(.{4})BM",data,re.S)
    start=match.end()-2
    end=start+int.from_bytes(match[1],"little")
    image=Image.open(io.BytesIO(data[start:end]),formats=["BMP"]).convert("RGB")
    assert image.size==(108,104)
    image.save(art/"glass.png",transparency=(255,255,0))
    rect=data.index(b"\x05",end,end+12)
    controls["glass"]=dict(coords=struct.unpack_from("<4h",data,rect+1))
    return controls

def wizard(code):
    """Decode the Variant frame arrays and timer writes in frmWiz."""
    frames=[]
    intervals=[]
    registers={}
    push=None
    for _,_,op,args in code:
        if op=="ret":break
        if op=="mov" and len(frames)<37:
            dest,value=args.split(", ",1)
            if value[0].isdigit() and dest in ("edi","esi"):
                registers[dest]=int(value,0)
            if dest=="dword ptr [ebp - 0xe8]":
                frames.append(registers[value] if value in registers else int(value,0))
        if op=="push" and args[0].isdigit():
            push=int(args,0)
        if op=="call" and args.endswith(" + 0x64]") and push is not None:
            intervals.append(push)
    assert frames[:16]==list(range(1,17))
    assert set(frames[16:])==set(range(17,29))
    assert intervals==[10,150,150,50,50,50,1]
    return dict(enter=frames[:14],mouth=frames[14:16],
                gestures=[frames[i:i+7] for i in (16,23,30)],
                arrival=intervals[0],speech=intervals[1],gesture=intervals[3])


def juggler(path,art,out):
    pe=pefile.PE(str(path))
    data=pe.get_memory_mapped_image()
    objects=methods(pe,"frm")
    objects.update(methods(pe,'JUGGLER'))
    # The class exposes a property pair under the same name in VB5.
    public=objects['JUGGLER']
    for tab in ('methods','bindings'):
        for index,kind in ((3,"Get"),(4,"Let")):
            public[tab]["Iscompleted_"+kind]=public[tab].pop("Iscompleted_"+str(index))
    helpers=extra_procedures(pe,objects)
    # A short procedure has no stack frame. The movie stop event calls
    # this setter immediately after showing the splash.
    flag=bytes.fromhex('66 c7 05 24 90 4b 00 ff ff c3')
    setter=pe.OPTIONAL_HEADER.ImageBase+data.index(flag)
    assert data.count(flag)==1
    helpers['Module.sub_'+format(setter,'X')]=hex(setter)
    objects['Module']={'methods':{label.split('.')[1]:addr for label,addr in helpers.items()},'controls':[],'bindings':{}}
    disassemble(pe,objects,out/"juggler")
    timer=re.search(rb"tmrJuggler\x00\x0b\x03(.{4})",data,re.S)
    frames=[]
    for m in re.finditer(rb"(.{4})lt\0\0(.{4})(?=BM)",data,re.S):
        size=int.from_bytes(m[2],"little")
        im=Image.open(io.BytesIO(data[m.end():m.end()+size]),formats=["BMP"])
        if im.size==(800,600):
            name="splash"
        elif im.size==(117,162):
            index=int.from_bytes(m[1],"little")
            frames.append(index)
            name="juggler-"+str(index)
        else:
            continue
        im.convert("RGB").save(art/(name+".png"))
    assert timer and frames==list(range(1,13))
    return objects,{"ms":int.from_bytes(timer[1],"little"),"frames":frames}

def extra_procedures(pe,forms):
    """Separate VB procedures compiled between event handlers.

    The standard modules have no method names in this executable. Their
    entry points still carry the VB5 native exception frame. Check that
    every public event matches before relying on that frame signature.
    """
    code=pe.get_memory_mapped_image()
    base=pe.OPTIONAL_HEADER.ImageBase
    known={int(a,16) for obj in forms.values() for a in obj['methods'].values()}
    handler=code[min(known)-base+7:min(known)-base+11]
    entry=rb'\x55\x8b\xec\x83\xec.\x68'+re.escape(handler)+rb'\x64\xa1\x00\x00\x00\x00'
    starts={m.start()+base for m in re.finditer(entry,code,re.S)}
    assert known<=starts
    # The shared shutdown routine only closes a handle and tail-calls
    # __vbaEnd. It has no local variables or VB exception prologue.
    # Locate it by the two imported VB runtime targets.
    runtime={i.name:i.address for lib in pe.DIRECTORY_ENTRY_IMPORT for i in lib.imports if i.name}
    epilogue=rb'\xa1....\x50\xe8....\xff\x15'+re.escape(struct.pack('<I',runtime[b'__vbaSetSystemError']))
    epilogue+=rb'\xff\x25'+re.escape(struct.pack('<I',runtime[b'__vbaEnd']))
    for match in re.finditer(epilogue,code,re.S):
        starts.add(match.start()+base)
    # The class's name table starts with a null slot. Its six non-null
    # names match the six native jump stubs.
    table=unpack_pointer(code,unpack_pointer(code,code.index(b'VB5!')+48)-base+4)-base
    procedures={}
    for i in range(struct.unpack_from('<H',code,table+42)[0]):
        obj=unpack_pointer(code,table+48)-base+i*48
        def string(addr):
            return code[addr-base:addr-base+128].split(b'\0',1)[0].decode('latin1')
        owner=string(unpack_pointer(code,obj+24))
        if owner!='ClsMemorySnapshot':continue
        info=unpack_pointer(code,obj)-base
        names=[unpack_pointer(code,unpack_pointer(code,obj+32)-base+j*4) for j in range(unpack_pointer(code,obj+28))]
        stubs=[unpack_pointer(code,unpack_pointer(code,info+104)-base+j*4) for j in range(struct.unpack_from('<H',code,info+96)[0])]
        names=[string(p) for p in names if p]
        assert len(names)==len(stubs)
        for key,addr in zip(names,sorted(stubs)):
            assert code[addr-base]==0xe9
            target=(addr+5+unpack_pointer(code,addr-base+1))&0xffffffff
            assert target in starts
            procedures[owner+'.'+key]=hex(target)
            known.add(target)
    for address in sorted(starts-known):
        procedures[f'Module.sub_{address:06X}']=hex(address)
    return procedures

def unpack_pointer(code,off):
    return struct.unpack_from('<I',code,off)[0]


def literals(path,pe):
    """Resolve length-prefixed VB5 BSTR literals in the text section."""
    binary=path.read_bytes()
    base=pe.OPTIONAL_HEADER.ImageBase
    literals = {}
    for m in re.finditer(
        rb"(?:[ -~]\x00)+\x00\x00",
        binary[: pe.sections[0].PointerToRawData + pe.sections[0].SizeOfRawData],
    ):
        end = m.end() - 2
        for pos in range(m.start(), end, 2):
            if int.from_bytes(binary[pos - 4 : pos], "little") == end - pos:
                literals[hex(base + pe.get_rva_from_offset(pos))] = binary[pos:end].decode(
                    "utf-16-le"
                )
                break
    return literals
