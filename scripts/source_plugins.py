"""Link code that the installed viewer, trainer and their DLLs call indirectly."""
from collections import Counter
import hashlib
import json
from pathlib import Path
import re

import pefile
import vrt

VIEWER="ss3dlego.exe"
IMAGE="visimg.dll"
BROWSER="wwwlinkw.dll"
NET="ss3dnp.dll"
DEMO="demo32.exe"
TRAINER="ds32.dll"
VIEW=0x4dab50
DEVICE=0x4db418
SIZE=DEVICE-VIEW
assert SIZE==0x232*4


class Module:
    """Read addresses from the same image as the local native listing."""
    def __init__(self,root,name):
        base=root/"decompiled/native"/name
        info=json.loads(Path(str(base)+".json").read_bytes())
        if name=="legocad.dll":
            data=vrt.section(vrt.read(root/"game/content/world/creator.vrt"),"DLL")
        else:
            data=(root/"game"/info["source"]).read_bytes()
        assert hashlib.sha256(data).hexdigest()==info["sha256"],name
        self.name=name
        self.functions=info["functions"]
        self.asm=Path(str(base)+".asm").read_text().splitlines()
        pe=pefile.PE(data=data,fast_load=True)
        pe.parse_data_directories(directories=[0,1])
        self.base=pe.OPTIONAL_HEADER.ImageBase
        self.pe=pe
        self.imports={i.address:(entry.dll.decode().lower(),i.name.decode() if i.name else i.ordinal)
                      for entry in getattr(pe,"DIRECTORY_ENTRY_IMPORT",[]) for i in entry.imports}
        self.exports={}
        if hasattr(pe,"DIRECTORY_ENTRY_EXPORT"):
            for exp in pe.DIRECTORY_ENTRY_EXPORT.symbols:
                key=f"{self.base+exp.address:08x}"
                assert key in self.functions,(name,key,exp.name)
                self.exports[exp.ordinal]=key
                if exp.name:self.exports[exp.name.decode()]=key

    def uid(self,key):
        return self.name+"/"+key

    def lines(self,key):
        info=self.functions[key]
        return self.asm[info["asmLine"]-1:info["asmLast"]]

    def string(self,address):
        return self.pe.get_string_at_rva(address-self.base).decode("ascii")

    def imported(self,line,api):
        m=re.fullmatch(r"CALL dword ptr \[0x(\w+)\]",line[10:])
        return m and self.imports.get(int(m[1],16))==("kernel32.dll",api)


def tab(db,uid,title,rows):
    db.pages[uid.split("/")[0]][uid]["tabs"].append((title,"\n".join(rows)))


def trainer(db,player,library):
    """DEMO32 imports these eight functions by ordinal, without the name."""
    names={slot:ordinal for slot,(dll,ordinal) in player.imports.items() if dll==library.name}
    assert len(names)==8 and all(isinstance(n,int) for n in names.values())
    for key,record in player.functions.items():
        if not record.get("thunk"):continue
        line=player.lines(key)[0]
        jump=re.fullmatch(r"JMP dword ptr \[0x(\w+)\]",line[10:])
        if not jump or int(jump[1],16) not in names:continue
        number=names.pop(int(jump[1],16))
        entry=library.exports[number]
        fn=library.functions[entry]["name"]
        assert fn==record["name"]
        uid=player.uid(key)
        tab(db,uid,"Trainer DLL",[line,"",f"{TRAINER} export {number} → {entry}  {fn}"])
        db.link(uid,library.uid(entry),"Trainer DLL","Trainer imports")
        db.counts["trainerImports"]+=1
    assert not names


def browser(db,loader,library):
    """Match each name passed to GetProcAddress to the local export table."""
    entry="10002963"
    asm=loader.lines(entry)
    locations={}
    first=next(i for i,row in enumerate(asm) if loader.imported(row,"LoadLibraryA"))
    name=loader.string(int(asm[first-1].split("PUSH ")[1],16)).lower()
    assert name==library.name and asm[first+1][10:]=="MOV [0x100041f4],EAX"
    for i,line in enumerate(asm):
        if not loader.imported(line,"GetProcAddress"):continue
        name=loader.string(int(asm[i-3].split("PUSH ")[1],16))
        assert asm[i-2][10:].endswith("[0x100041f4]") and asm[i-1][10:]=="PUSH "+asm[i-2][14:17]
        slot=re.fullmatch(r"MOV \[0x(\w+)\],EAX",asm[i+1][10:])[1]
        locations[slot]=(line[:8],name,library.exports.get(name))
    assert len(locations)==12 and [name for _,name,key in locations.values() if not key]==["BrowserWrite"]
    rows=["Lookup     Storage   Export    Function"]
    for slot,(lookup,name,key) in locations.items():
        rows.append(f"{lookup}   {slot}  {key or 'absent  '}  {name}")
        if key:
            db.link(loader.uid(entry),library.uid(key),"Named exports","Loaded by")
            db.counts["browserExports"]+=1
    rows+=["","BrowserWrite has no export in the supplied SS3DNP.DLL.","The caller checks for a null pointer before calling it."]
    tab(db,loader.uid(entry),"Browser DLL",rows)
    for addr in loader.functions:
        calls=[]
        for line in loader.lines(addr):
            jump=re.fullmatch(r"CALL dword ptr \[0x(\w+)\]",line[10:])
            if jump and jump[1] in locations:
                _,name,target=locations[jump[1]]
                if not target:continue
                calls.append(f"{line}  → {NET}  {target}  {name}")
                if addr!=entry:
                    db.link(loader.uid(addr),library.uid(target),"Browser calls","Called through browser DLL")
                db.counts["browserCalls"]+=1
        if calls:tab(db,loader.uid(addr),"Browser calls",calls)


def table_locations(module):
    """Follow the first two APIEntryPoint arguments into the module's globals."""
    key=module.exports["APIEntryPoint"]
    code=[line[10:] for line in module.lines(key)]
    init=code[:code.index("MOVSD.REP ES:EDI,ESI")]
    assert "MOV ECX,0x232" in init
    saved=next(int(line.split(",")[1],16) for line in init if line.startswith("MOV EDI,0x"))
    # On this disc two compilers use ESP after pushing ESI and EDI,
    # or EBP after establishing a frame. Arg 1 is the device table.
    args={"[ESP + 0xc]":DEVICE,"[ESP + 0x10]":VIEW,"[EBP + 0x8]":DEVICE,"[EBP + 0xc]":VIEW}
    inputs={}
    tables={}
    for line in init:
        if m:=re.fullmatch(r"MOV (E..),dword ptr (\[E[SB]P \+ 0x\w+\])",line):
            if m[2] in args:inputs[m[1]]=args[m[2]]
        if m:=re.fullmatch(r"MOV (?:dword ptr )?\[(0x\w+)\],(E..)",line):
            if m[2] in inputs:tables[int(m[1],16)]=inputs[m[2]]
    assert VIEW in tables.values() and len(tables)==(2 if module.name in ("legocad.dll",IMAGE) else 1),module.name
    return tables,saved


def sites(rows,tables,saved):
    """Read direct saved-table calls and short straight-line register loads."""
    for i,row in enumerate(rows):
        call=re.fullmatch(r"(CALL|JMP) dword ptr \[(E..|0x\w+)(?: \+ (0x\w+))?\]",row[10:])
        if not call:continue
        reg=call[2]
        if reg.startswith("0x"):
            offset=int(reg,16)-saved
            if 0<=offset<SIZE and not offset%4:
                yield row,VIEW+offset,"saved viewer"
            continue
        offset=int(call[3] or "0",16)
        for earlier in reversed(rows[:i]):
            op=earlier[10:]
            if op.startswith("MOV "+reg+","):
                m=re.fullmatch(r"MOV E..,(?:dword ptr )?\[(0x\w+)\]",op)
                table=tables.get(int(m[1],16)) if m else None
                if table:
                    assert 0<=offset<(SIZE if table==VIEW else 0x200) and offset%4==0
                    yield row,table+offset,"viewer" if table==VIEW else "device"
                break
            if not op.startswith(("MOV ","PUSH ","LEA ","MOVZX ","MOVSX ")) or " "+reg+"," in op:break


def sound_callback(db,engine,driver):
    """Connect the post-script call to the routine selected by DSOUND.DEV."""
    tables,_=table_locations(driver)
    assert tables[0x10008660]==VIEW
    frame=engine.uid("0040e2d0")
    init=driver.uid("10005b80")
    callback=driver.uid("10002f40")
    update=driver.uid("10002e60")
    def evidence(module,entry,expected):
        rows={row[:8]:row[10:]for row in module.lines(entry)}
        out=[]
        for addr,line in expected:
            assert rows[addr]==line,(module.name,entry,addr,rows.get(addr))
            out.append(f"{addr}  {line}")
        return out
    # These are pointers to the slot's initial target and to the mode
    # byte. Neither one alone identifies the installed runtime target.
    slot=VIEW+0x170
    assert engine.pe.get_dword_at_rva(slot-engine.base)==0x4808f0
    assert engine.pe.get_dword_at_rva(VIEW+0x424-engine.base)==0x535da0
    register=evidence(driver,"10005b80",[
        ("10005c64","MOV EDX,dword ptr [0x10008660]"),
        ("10005c6e","MOV dword ptr [EDX + 0x170],0x10002f40")])
    mode=evidence(engine,"0040e0c0",[
        ("0040e0c3","MOV AL,0x10"),
        ("0040e0c5","MOV [0x00535da0],AL")])
    calls=evidence(engine,"0040e2d0",[
        ("0040e5fd","CALL 0x00421e20"),
        ("0040e61d","CALL dword ptr [0x004dacc0]")])
    gate=evidence(driver,"10002f40",[
        ("10002f45","MOV ECX,dword ptr [EAX + 0x424]"),
        ("10002f4b","CMP byte ptr [ECX],0x10"),
        ("10002f4e","JNZ 0x10002f55"),
        ("10002f50","CALL 0x10002e60")])
    cleanup=evidence(driver,"10002e60",[
        ("10002f11","CALL 0x10001c50"),
        ("10002f16","MOV ESI,dword ptr [0x10007e40]"),
        ("10002f23","MOV ESI,dword ptr [ESI + 0x32]")])
    rows=["Sound after the object scripts","",
          "The DirectSound driver replaces the viewer's original entry at 004dacc0.",
          "ViewerCallbacks starts at 004dab50. The slot is 170 hex bytes into that table.",
          *register,"","Play sets the mode byte at 00535da0.",*mode,"",
          "The viewer runs the object scripts, then calls the installed driver.",*calls,"",
          "The mode check sends Play to UpdateVoices.",*gate,"",
          "After releasing a voice, the driver starts from the current head and",
          "advances one link. If it removed the head, the new head survives this pass.",
          *cleanup,"","In walking sample 32 two footsteps start together on update 127.",
          "The later sound ends first in the list. A quiet step on update 131",
          "can still release the earlier sound. See Sound.retire in audio.js."]
    for entry in [frame,callback,update]:
        tab(db,entry,"Sound update",rows)
    db.link(frame,callback,"Play sound update","Called by viewer")
    db.link(init,callback,"Installs sound callback","Installed by")
    db.link(callback,engine.uid("0040e0c0"),"Play mode","Sound mode check")
    db.link(frame,update,"Voice list","Viewer frame")


def viewer(db,engine,plugins):
    start,stop="0044f450","0044f7e0"
    load=engine.lines(start)
    at={row[:8]:row for row in load+engine.lines(stop)}
    assert engine.string(0x4b2c40)=="APIEntryPoint"
    assert at["0044f5f9"].endswith("MOV ESI,0x4b2c40") and engine.imported(at["0044f600"],"GetProcAddress")
    assert at["0044f61b"].endswith("MOV dword ptr [EDX + 0x5176e0],EAX")
    assert at["0044f6c2"].endswith("PUSH 0x4dab50") and at["0044f6c7"].endswith("PUSH 0x4db418")
    for pc in ("0044f6cf","0044f80c"):assert "CALL dword ptr" in at[pc] and "0x5176e0" in at[pc]
    entries=[]
    for module in plugins.values():
        key=module.exports["APIEntryPoint"]
        uid=module.uid(key)
        db.link(engine.uid(start),uid,"Matching exports","Viewer loader")
        db.link(engine.uid(stop),uid,"Matching exports","Viewer unload")
        entries.append(f"{key}  {module.name}")
    for key,calls in [(start,["0044f5f9","0044f600","0044f61b","0044f6c2","0044f6c7","0044f6cf"]),(stop,["0044f80c"])]:
        tab(db,engine.uid(key),"Plug-ins",["APIEntryPoint",*(at[pc] for pc in calls),"",
            "Exports with this name on the disc",*entries,"",
            "These are possible targets. The selected modules depend on the running viewer."])
    db.counts["pluginExports"]=len(entries)
    # Check each address against the file as well as the disassembly.
    targets={}
    for key,fn in engine.functions.items():
        for slot in fn.get("tableOffsets",[]):
            address=int(slot,16)
            if VIEW<=address<DEVICE+0x200:
                assert engine.pe.get_dword_at_rva(address-engine.base)==int(key,16)
                targets[address]=engine.uid(key)
    totals=Counter()
    replaces={}
    # The image module supplies these callbacks at run time. Their
    # original slots in the viewer's static table contain zeros.
    if IMAGE in plugins:
        image=plugins[IMAGE]
        table,_=table_locations(image)
        assert table[0x4310dc]==VIEW
        asm=image.lines("00412c60")
        assert "00412c74  MOV EDX,dword ptr [0x004310dc]" in asm
        for row in asm:
            m=re.fullmatch(r"MOV dword ptr \[EDX \+ (0x\w+)\],(0x\w+)",row[10:])
            if not m:continue
            slot=VIEW+int(m[1],16)
            assert engine.pe.get_dword_at_rva(slot-engine.base)==0
            key=f"{int(m[2],16):08x}"
            assert key in image.functions and slot not in targets
            targets[slot]=image.uid(key)
            replaces[slot]=row
        assert len(replaces)==5
    for module in plugins.values():
        tables,saved=table_locations(module)
        uid=module.uid(module.exports["APIEntryPoint"])
        desc=[f"{module.name}  APIEntryPoint","",
            "0044f6c2  PUSH 0x4dab50   Viewer table",
            "0044f6c7  PUSH 0x4db418   Device table","",
            "Table pointers in this module"]
        for address,ptr in tables.items():
            desc.append(f"{address:08x} → {ptr:08x}")
        desc+=["",f"{saved:08x}  Local copy of the viewer table (0x232 double words)","",
               "Calls below show the initial destinations of the table entries.",
               "A module may replace individual entries while loaded.",""]
        for key,info in module.functions.items():
            rows=module.lines(key)
            detail=[]
            for row,slot,kind in sites(rows,tables,saved):
                if slot not in targets:
                    if slot in range(VIEW+0x678,VIEW+0x68c,4) and IMAGE not in plugins:continue
                    raise ValueError(f"Unresolved plug-in callback at {module.name} {row}")
                target=targets[slot]
                if slot in replaces:kind="image"
                totals[kind]+=1
                link={"image":"Image callbacks","device":"Device callbacks",
                      "viewer":"Viewer callback","saved viewer":"Saved viewer callback"}[kind]
                db.link(module.uid(key),target,link,"Plug-in wrappers")
                name=db.items[target]["title"]
                desc.append(f"{row[:8]}  {slot:08x} → {target}  {name}")
                detail.extend([row,f"{slot:08x}  {kind} table → {target}  {name}"])
                if slot in replaces:
                    detail+=["Registered by visimg.dll",replaces[slot]]
                else:
                    detail+=["This is the initial target on disk. A plug-in can replace the entry."]
                detail.append("")
            if detail:tab(db,module.uid(key),"Callback table",detail)
        tab(db,uid,"Callback table",desc)
    if "dsound.dev" in plugins:sound_callback(db,engine,plugins["dsound.dev"])
    db.counts["pluginCalls"]=dict(totals)


def index_plugins(db,root,modules):
    db.counts.update(browserExports=0,browserCalls=0,trainerImports=0,pluginExports=0,pluginCalls={})
    images={name:Module(root,name) for name in modules if name in db.groups}
    db.counts["namedExports"]=sum(isinstance(name,str) for m in images.values() for name in m.exports)
    if DEMO in images and TRAINER in images:trainer(db,images[DEMO],images[TRAINER])
    if BROWSER in images and NET in images:browser(db,images[BROWSER],images[NET])
    if VIEWER in images:
        plugins={k:m for k,m in images.items() if "APIEntryPoint" in m.exports}
        viewer(db,images[VIEWER],plugins)
