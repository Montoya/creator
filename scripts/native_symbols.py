"""Entry points and inferred names for the supplied Creator disc.

Keep game-provided identifiers separate from labels assigned by this
project. These tables are specific to the locally imported English version.
"""
from collections import defaultdict
import json
from pathlib import Path
import re
from struct import unpack_from

import pefile

from scl_extensions import DRIVERS, registrations

base = Path("analysis")


def read_json(name):
    return json.loads((base / name).read_text())


def identifier(name):
    return re.sub("[^A-Za-z0-9_]", "_", name)


# Relative to the base of the embedded DLL. Public SCL bindings are
# extracted directly by cad.py, which also supplies helper entry points.
CAD = {
    0x1100: "HeapAllocate",
    0x1120: "HeapResize",
    0x1140: "HeapRelease",
    0x1180: "ComposeWorldToLocal",
    0x11B0: "ComposeLocalToWorld",
    0x11E0: "TransformVector",
    0x1220: "PushScl",
    0x1240: "PopScl",
    0x1260: "AbsolutePosition",
    0x1370: "GetObjectRecord",
    0x1410: "CreateObject",
    0x1430: "DeleteObject",
    0x1740: "PlayCadSound",
    0x17A0: "SetCadSoundLoop",
    0x17D0: "SetCadSoundVolume",
    0x1800: "SetCadSoundPitch",
    0x1830: "UpdateFragmentSound",
    0x19E0: "ApplyBlast",
    0x2310: "AppendFragment",
    0x2380: "ReadFragmentTime",
    0x23C0: "UpdateFragment",
    0x2700: "RestoreFragments",
    0x5060: "TurnObject",
    0x59D0: "GetGridOffset",
    0x5B80: "ReadBrickColour",
    0x68B0: "DecodeCollisionHulls",
    0x7420: "UndoQuarterTurn",
    0x78C0: "TurnGrid",
    0x7900: "SelectBodies",
    0x7F90: "FindAssembly",
    0x8310: "FindLinkedBody",
    0x83C0: "TouchesFloor",
    0x8810: "MatchStudSurfaces",
    0x8BC0: "CreateSelectionAssembly",
    0x8D10: "CreateAssembly",
    0x8F90: "GroupSelection",
    0x9290: "ReparentSelectionBody",
    0x9610: "OrderConstructionSteps",
    0x9C60: "AttachSectionLoad",
    0xA200: "AttachChassisLoads",
    0xA500: "FindHingeLeaves",
    0xA570: "ActivateHingeGroup",
    0xAC90: "DetectHingeAnchor",
    0xB580: "TestGroupBounds",
    0xB790: "ApplyHingeRotation",
    0xBB40: "PaintCoveredStuds",
    0xBD30: "ClipCoveredSurface",
    0xBF20: "RestoreStudTextures",
    0xC060: "MeasureStructure",
    0xC8F0: "PickBody",
    0xD1B0: "PickDistance",
    0xE4A0: "TransformPointInPlace",
    0xE520: "BuildViewMatrix",
    0xE850: "AbsoluteEyePosition",
    0xF3E0: "ProjectFloor",
    0xF5D0: "DrawFloorStudsAndShadows",
    0xFC50: "AttachHighlightLines",
    0x102D0: "ClipHighlightLine",
    0x104A0: "DrawSelection",
    0x10530: "SplitOutlineSpans",
    0x10FE0: "OutlineBody",
    0x11640: "BodiesIntersect",
    0x12650: "BoundsOverlap",
    0x12810: "ConvexContact",
    0x13230: "FirstTopSurface",
    0x13330: "RememberContact",
    0x13390: "FindCollision",
    0x13640: "IntersectTree",
    0x13B60: "CaptureIndexedFrame",
    0x13D10: "WriteBitmap",
    0x14B80: "PreparePlayShadows",
    0x14D70: "ProjectShadowFaces",
    0x15250: "VisitShadowReceivers",
    0x15440: "ShadeReceiverFaces",
    0x15970: "ShadowBounds",
    0x15A10: "ClipShadowLine",
    0x16010: "CollectShadowFootprints",
    0x163A0: "AllocateShadowPolygon",
    0x16600: "MergeShadowFootprints",
    0x16D50: "FindShadowCasters",
    0x16DF0: "RemoveShadowCaster",
    0x17DC0: "TransformStudBounds",
    0x17F30: "ClassifyStudBounds",
    0x18170: "WrapAssembly",
    0x18560: "PlaceStudRows",
    0x19110: "SelectStudDetail",
}

PROTOTYPES = {
    0x1220:"void valueType:int value:int",
    0x1240:"int objectExpected:int",
    0x1370:"void* objectId:short property:short",
    0x1740:"int sample:int pitch:int volume:int channel:int",
    0x17A0:"void sound:int repeat:int",
    0x17D0:"void sound:int volume:int",
    0x1800:"void sound:int pitch:int",
    0x2310:"void fragment:int*",
    0x8310:"short objectId:short upper:int ordinal:int",
    0xB790:"short objectId:short axis:short degrees:short mode:int",
    0x11640:"int left:byte* right:byte*",
    0x12650:"int a:int* aCount:int b:int* bCount:int rotated:int",
    0x12810:"int left:byte* right:byte*",
    0x13390:"int objectId:short",
    0x13640:"int moving:byte* target:byte*",
}

CAD_GLOBALS={
    0x1B0AC: "FragmentVoiceA",
    0x1B0B0: "FragmentVoiceB",
    0x1B0B4: "FragmentVoiceC",
    0x1BBE4: "FragmentList",
    0x1BBE8: "FragmentCount",
    0x1BBEC: "FragmentCapacity",
    0x1BC58: "CadRecords",
    0x1BC78: "SelectionCount",
    0x1BC80: "SelectionList",
    0x1BC8C: "PlayMode",
    0x1BD30: "RecentContacts",
    0x3B978: "ContactTarget",
    0x3B97C: "ContactSource",
    0x3D1F0: "ViewerCallbacks",
    0x3D1F4: "DeviceCallbacks",
}

VIEWER={
    0x40D010:"RestoreWorldRecords",
    # Called by SCL opcodes 692 and 693 after resolving the path.
    # Both also visit individual attributes and relocate references.
    0x45A410:"ExportViewerFile",0x45BFF0:"ImportViewerFile",
    0x45F170:"RelocateAttributeReferences",
    0x4604D0:"CompareShapeRecords",0x460CB0:"MergeImportedShapes",
    0x47FB00:"TriggerPickedObject",0x47CD90:"RememberPrimaryTrigger",
    0x47EDE0:"SampleViewerInput",0x47F300:"QueueViewerCommand",
    0x446300:"GetCursorSurface",0x446340:"PickConsoleSurface",
    0x48CA80:"ConsumeCursorTriggers",
    0x4839B0:"ShowMouseOrigin",0x483AE0:"DrawMouseOrigin",0x483BA0:"HideMouseOrigin",
    0x48D4D0:"OnViewerMouseMove",0x48D6F0:"CaptureViewerMouse",0x48D740:"ReleaseViewerMouse",
    0x418630:"ComposeWorldToLocal",0x4187C0:"ComposeLocalToWorld",
    0x418950:"ExtractOrientation",0x419BE0:"SortDisplayList",
    0x41A2F0:"CompareDisplayObjects",0x41A900:"SeparateSlopes",
    0x421E20:"RunObjectScripts",0x422216:"RunScl",0x422422:"PopSclInteger",
    0x44F940:"RegisterSclExtension",0x44FB10:"RemoveSclExtension",
    0x47D930:"RegisterSclCallback",0x47D950:"RemoveSclCallback",
    0x47D3B0:"ReadSclInteger",0x4462B0:"IntegerSquareRoot",0x4469B0:"AbsolutePosition",
    0x446D10:"AbsoluteOrientation",0x447000:"VectorAngles",
    0x447410:"FractionalOffset",0x4593D0:"CreateObject",0x459640:"DeleteObject",
}

GRMIX={
    0x1000A6B0:"SelectDistanceObjects",0x1000C7B0:"PickDisplayFace",
    0x1000CA10:"TestProjectedFaces",
    0x10007980:"MixPalettePatterns",0x1000D460:"RasterizeSolidPolygon",
    0x1000C210:"DrawDisplayList",0x1000EA10:"RasterizeLine",
    0x10016CD0:"WalkPolygonEdges",
    0x1001BE14:"WorldToView",0x1001C26E:"ComposeObjectFrame",
    0x1001D560:"TransformShape",0x1001F880:"TransformShapeEdges",
    0x1001E320:"FaceNormal",0x10021550:"ClipFace",
}


# ActiveX methods, DirectShow interfaces, viewer drivers and SCL services
# contain long arrays of function addresses. An indirect CALL can reach a
# method even if there are no direct branches to it. Retain the addresses of
# the slots separately so that the interpretation can be checked in the PE.
TABLE_MODULES = {"ss3dlego.exe", "ss3dlego.ocx", "tegods.ocx", "sclaudio.ax", "sclvideo.ax",
                 "mciwndx.ocx", "entity.dll", "demo32.exe"}


def function_tables(module, path):
    from struct import iter_unpack

    pe = pefile.PE(str(path), fast_load=True)
    pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY["IMAGE_DIRECTORY_ENTRY_BASERELOC"]])
    base_address = pe.OPTIONAL_HEADER.ImageBase
    mem = pe.get_memory_mapped_image()
    code = next(s for s in pe.sections if s.Name.rstrip(b"\0") == b".text")
    start = base_address + code.VirtualAddress
    end = start + code.Misc_VirtualSize
    fixups = {e.rva for block in getattr(pe,"DIRECTORY_ENTRY_BASERELOC",[])
              for e in block.entries if e.type == 3}
    assert bool(fixups) == (module != "ss3dlego.exe")
    # The MSVC unwind map is an array of {next state, cleanup}. These
    # cleanup addresses can even fall on a 16-byte boundary but they run
    # with their parent's EBP and do not start independent functions.
    unwind = set()
    for tag in re.finditer(b"\x20\x05\x93\x19", mem):
        if tag.start()+12>len(mem):
            continue
        count,table=unpack_from("<II",mem,tag.start()+4)
        table-=base_address
        if 0<=table and 0<count<4096 and table+count*8<=len(mem):
            unwind.update(range(table+4,table+count*8,8))
    slots = defaultdict(list)
    for section in pe.sections:
        if section.Name.rstrip(b"\0") not in (b".rdata", b".data"):
            continue
        data = section.get_data()
        addresses = [v for (v,) in iter_unpack("<I", data[:len(data)//4*4])]
        for n, addr in enumerate(addresses):
            if not start <= addr < end:
                continue
            rva = section.VirtualAddress + 4*n
            if rva in unwind or (fixups and rva not in fixups):
                continue
            # Vtables can contain unaligned entries. MFC message and
            # dispatch maps separate each callback with data. Check the
            # target, including the padding or return before its entry.
            adjacent = ((n and start <= addresses[n-1] < end) or
                        (n+1 < len(addresses) and start <= addresses[n+1] < end))
            if not (fixups and adjacent and module not in ("demo32.exe","entity.dll")):
                p = addr-base_address
                thunk = mem[p:p+2] == b"\xff\x25"
                entry = addr%16 == 0 and mem[p-1] in (0x90,0xcc,0xc3,0)
                # One WM_COMMAND handler immediately follows a switch
                # table. It has the standard MSVC SEH prologue instead.
                command = (n>=5 and addresses[n-5]==0x111 and addresses[n-3]==addresses[n-2]
                           and mem[p:p+3]==b"\x6a\xff\x68" and mem[p+7:p+9]==b"\x64\xa1")
                if not (thunk or entry or command):
                    continue
            slots[addr].append(f"{base_address+rva:08x}")
    if module=="ss3dlego.exe":
        # These menu records are packed to two-byte alignment. Half of
        # the 32-bit pointers straddle naturally aligned words.
        for p in range(0xb0b7a,0xb0c20,10):
            tag,addr=unpack_from("<HI",mem,p)
            assert tag==0x4d02 and start<=addr<end
            slot=f"{base_address+p+2:08x}"
            if slot not in slots[addr]:slots[addr].append(slot)
    return slots



# Some drivers construct the dispatch vector at startup or select a
# rasterizer per polygon. Their callbacks never occur in a vtable. Use
# only relocated absolute x86 operands in the reviewed code sections.
CALLBACK_MODULES = {
    "grmix.dev", "dsound.dev", "dshow.dev", "entity.dll", "legocad.dll",
    "ss3dlego.ocx", "tegods.ocx", "mciwndx.ocx", "visimg.dll", "demo32.exe",
}


def callback_operands(path):
    import capstone as cs

    pe = pefile.PE(str(path), fast_load=True)
    pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY["IMAGE_DIRECTORY_ENTRY_BASERELOC"]])
    image = pe.OPTIONAL_HEADER.ImageBase
    mem = pe.get_memory_mapped_image()
    code = next(s for s in pe.sections if s.Name.rstrip(b"\0") in (b".text", b"_TEXT"))
    start = code.VirtualAddress
    end = start + (code.Misc_VirtualSize or code.SizeOfRawData)
    decoder = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    decoder.detail = True
    slots = defaultdict(list)
    for block in pe.DIRECTORY_ENTRY_BASERELOC:
        for fixup in block.entries:
            slot = fixup.rva
            if fixup.type != 3 or not start <= slot < end - 3:
                continue
            # DEMO32 has a switch at 0043C613. Two bytes at the end
            # of one table record look like an x86 MOV instruction.
            if path.name.lower() == "demo32.exe" and image + slot == 0x43c974:
                continue
            address = unpack_from("<I", mem, slot)[0]
            target = address - image
            if not start <= target < end or address % 16 or mem[target-1] not in (0x90, 0xcc, 0xc3, 0):
                continue
            # PUSH imm32, MOV reg,imm32 or MOV r/m32,imm32. An indexed
            # JMP [reg*4+disp32] is a pointer to a switch table and must
            # not be treated as a callable address.
            for size in (1, 2, 3, 4, 6, 7):
                at = slot - size
                if at < start:
                    continue
                opcode = mem[at]
                if size == 1 and not (opcode == 0x68 or 0xb8 <= opcode <= 0xbf):
                    continue
                if size > 1 and opcode != 0xc7:
                    continue
                ins = next(decoder.disasm(mem[at:slot+4], image+at, count=1), None)
                if (ins is None or ins.mnemonic not in ("mov", "push")
                        or ins.imm_offset != size or ins.imm_size != 4):
                    continue
                slots[address].append(f"{image+slot:08x}")
                break
    return slots


DISPATCH = {
    "ss3dlego.ocx": (0x8a10,"ISuperscapeLego3DControl"),
    "tegods.ocx": (0x6378,"_DTegoDS"),
    "mciwndx.ocx": (0x66f0,"_DMCIWndX"),
}

# Member names are from the embedded control. Message numbers are the
# constants it sends to the viewer HWND. They are matched independently
# against the viewer's message map when building the source browser.
VIEWER_MESSAGES = {
    0x404:"SetTrigger",0x405:"SetCounter",0x406:"ModCounter",
    0x407:"SetMarker",0x408:"ModMarker",0x40a:"SetViewpoint",
    0x40c:"GetTrigger",0x40d:"GetMarker",0x40e:"GetCounter",
    0x421:"GetLongProperty",0x422:"SetLongProperty",
    0x423:"GetFloatProperty",0x424:"SetFloatProperty",
    0x425:"GetStringProperty",0x426:"SetStringProperty",
    0x427:"GetBoolProperty",0x428:"SetBoolProperty",
    0x429:"ChangedPriorityClass",0x42a:"EnableGetMovementValues",0x42b:"EnableMouse",
}


def message_handlers(module,path):
    """Read the MFC window messages with signature LRESULT(WPARAM, LPARAM)."""
    pe=pefile.PE(str(path),fast_load=True)
    base_address=pe.OPTIONAL_HEADER.ImageBase
    mem=pe.get_memory_mapped_image()
    first,last=(0xa7720,0xa7a80) if module=="ss3dlego.exe" else (0x87f0,0x89b8)
    for p in range(first,last,24):
        msg,code,lo,hi,signature,fn=unpack_from("<6I",mem,p)
        assert 0x400<=msg<0x440 and not (code or lo or hi) and signature==10
        yield fn,msg,f"{base_address+p:08x}"


def control_methods(module,path):
    """Join MFC dispatch slots to their embedded COM type library."""
    variables = {0:"void",2:"short",3:"int",4:"float",8:"ushort*",11:"int"}
    # MFC converts input BSTRs to narrow strings for these controls.
    arguments = {2:"short",3:"int",4:"float",11:"int",14:"byte*",0x43:"int*"}
    p,interface=DISPATCH[module]
    members={m["name"]:m for m in read_json("controls.json")[interface]["members"]}
    pe=pefile.PE(str(path),fast_load=True)
    image=pe.OPTIONAL_HEADER.ImageBase
    mem=pe.get_memory_mapped_image()
    def string(a):
        if not a:return b""
        k=a-image
        assert 0<k<len(mem)
        return mem[k:mem.index(b"\0",k)]
    ordinal=0
    while True:
        title,dispatch,fmt,result,get,put,offset,stock=unpack_from("<IiIIIIiI",mem,p)
        if not title:break
        ordinal+=1
        name=string(title).decode("ascii")
        member=members[name]
        assert member["id"]==(ordinal if dispatch==-1 else dispatch),(name,dispatch,ordinal)
        params=member.get("params",[])
        encoded=string(fmt)
        assert len(encoded)==len(params)
        method=member.get("invoke")==1
        for write,addr in enumerate((get,put)):
            if not addr or stock or mem[addr-image:addr-image+2]==b"\xff\x25":
                continue
            types=variables[result]
            args=[identifier(x["name"])+":"+arguments[t] for x,t in zip(params,encoded)]
            kind="method" if method else "get"
            if write:
                if offset:kind="changed"
                else:
                    kind="set"
                    args.append("value:"+("byte*" if result==8 else types))
                types="void"
            symbol=name if method else kind.capitalize()+name
            signature=" ".join(["thiscall",types,*args])
            metadata=dict(interface=interface,pointer=f"{image+p+16+write*4:08x}",kind=kind,**member)
            yield addr,symbol,signature,metadata
        p+=32
    assert ordinal==len(members)


def labels(module,path):
    result = {}
    def label(address,name,origin,signature="",**data):
        result[address] = dict(name=identifier(name),origin=origin,signature=signature,**data)

    if module=="legocad.dll":
        for address,info in read_json("cad/functions.json").items():
            address=int(address,16)
            rva=address-0x10000000
            name=info["name"]
            if rva in CAD:
                label(address,CAD[rva],"inferred",PROTOTYPES.get(rva,""),assembly=name)
            elif name.startswith('sub_'):
                label(address,name,"call target",assembly=name)
            else:
                source="registered" if name in read_json("cad/bindings.json") else "viewer hook"
                label(address,name,source,assembly=name)
        for rva,name in CAD_GLOBALS.items():
            label(0x10000000+rva,name,"inferred","data")
    if module in ("creator.exe","juggler.exe"):
        # The PE entry pushes a VB5 project descriptor then calls the
        # non-returning runtime bootstrap from MSVBVM50. Data follows.
        import vb5
        exe=pefile.PE(str(path))
        m=exe.get_memory_mapped_image()
        image=exe.OPTIONAL_HEADER.ImageBase
        start=exe.OPTIONAL_HEADER.AddressOfEntryPoint
        project=unpack_from("<I",m,start+1)[0]
        assert m[project-image:project-image+4]==b"VB5!"
        entry_stub=start+10+unpack_from("<i",m,start+6)[0]
        assert m[entry_stub:entry_stub+2]==b"\xff\x25"
        iat=unpack_from("<I",m,entry_stub+2)[0]
        assert vb5.imports(exe,path.parent)[hex(iat)]=="ThunRTMain"
        label(project,"VB5Project","VB5","data")
        label(image+entry_stub,"ThunRTMain","VB5","noreturn stdcall void project:byte*")
        label(image+start,"CreatorEntry" if module=="creator.exe" else "JugglerEntry","VB5","noreturn void")
    if module in ("legocontrols.ocx","juggler.exe"):
        folder="sliders" if module=="legocontrols.ocx" else "juggler"
        for owner,row in read_json(folder+".json").items():
            for method,addr in row["methods"].items():
                key=owner+"."+method
                label(int(addr,16),"VB_"+key,"VB5",control=folder+"/"+key)
    if module=="creator.exe":
        types={"ByRef Integer":"short*", "ByRef Single":"float*", "Long":"int",None:"word32"}
        for key,proc in read_json("decompiled/control-flow.json").items():
            args=[] if key.startswith("Module.")else ["form:void**"]
            args.extend(f"{arg}:{types[kind]}" for arg,kind in proc["arguments"])
            signature=" ".join(["stdcall","word32",*args])
            label(int(proc["entry"],16),"VB_"+key,"VB5",signature,event=key)
    if module=="ss3dlego.exe":
        m=pefile.PE(str(path),fast_load=True).get_memory_mapped_image()
        ops=read_json("scl/instructions.json")["ops"]
        codes=defaultdict(list)
        # SS3D uses a separate extension table starting at opcode 1024.
        for code,address in enumerate(unpack_from("<832I",m,0xB1138)):
            assert 0x401000<=address<0x4B1000
            codes[address].append(code)
        for address,ids in codes.items():
            names=[ops.get(str(i),{}).get("name","") for i in ids]
            name=next((s for s in names if s.isidentifier()),"")
            if address==0x4226ac:name="Unassigned"
            label(address,f"SCL_{ids[0]:03d}_{name}".rstrip("_"),"SCL dispatch",opcodes=ids)
        for address,name in VIEWER.items():
            result.setdefault(address,dict(name=name,origin="inferred",signature=""))
        for addr in (0x44f940,0x47d930):
            result[addr]["signature"]="short descriptor:byte* handler:void*"
        result[0x47d3b0]["signature"]="int kind:ushort"
        for address,name in [
            (0x4B1138,"SclDispatch"),(0x50E8B0,"SclExtensions"),(0x4DAB50,"ViewerCallbacks"),
            (0x53E784,"SclCursor"),(0x53ED12,"SclStackSize"),(0x542FE0,"SclValues"),
            (0x53EC40,"SclKinds"),(0x54F890,"CurrentObject"),(0x563B40,"ObjectPointers"),
            (0x58BD40,"ObjectAttributeLimits"),(0x505508,"TransferFilename"),
            (0x505788,"RelocationWordCount"),(0x505790,"RelocationPairs"),
            (0x505A68,"NextObjectHandle"),(0x505C48,"ScriptFileTransfer"),
        ]:label(address,name,"inferred","data")
    if module=="ss3dlego.ocx":
        # Follow the MFC asynchronous file callback and the viewer control's
        # temporary file receiver separately. Flag 4 ends the data stream.
        for address, name in {
            0x100015d0: "OnWorldDataAvailable",
            0x10001660: "OnWorldBindingStopped",
            0x10002720: "StartViewerProcess",
            0x10002ad0: "StopViewerProcess",
            0x10002c20: "RestartViewer",
            0x10003350: "ActivateViewer",
            0x100040B0: "RaiseSclEvent",
            0x10004410: "ChooseTemporaryFilename",
            0x100044c0: "OpenTemporaryWorld",
            0x10004590: "LoadEmbeddedWorld",
            0x100045e0: "AppendWorldBytes",
            0x10004610: "FinishWorldAndStartViewer",
            0x10004630: "RemoveTemporaryWorld",
        }.items():
            label(address,name,"inferred")
    if module=="visimg.dll":
        # Unlike the other viewer modules this image has no loader entry
        # and zero virtual section sizes. Start at its named PE export.
        pe=pefile.PE(str(path),fast_load=True)
        pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY["IMAGE_DIRECTORY_ENTRY_EXPORT"]])
        entry,=pe.DIRECTORY_ENTRY_EXPORT.symbols
        assert entry.name==b"APIEntryPoint"
        label(pe.OPTIONAL_HEADER.ImageBase+entry.address,entry.name.decode("ascii"),"PE export")
        # The nonzero mode at 004100CE calls this two-instruction stub.
        assert pe.get_data(0x12ce0,3)==bytes.fromhex("31c0c3")
        label(0x412ce0,"ImageExitStub","inferred","int")
        # Hand-written callback tables at 00412C7A and 00413B05.
        label(0x412c60,"InstallImageCallbacks","inferred")
        label(0x413a90,"SelectImageCallbacks","inferred")
    if module=="dsound.dev":
        # Packet 0x8000 queries the cursor. Test dispatch and the active
        # voice list with sound_device.py and sound_scene.py. In Play,
        # SS3D calls the hook at ViewerCallbacks + 0x170 after scripts.
        for address,name in {
            0x10001180:"DispatchNote",0x10001270:"DecodeNotePacket",
            0x10001430:"DispatchSoundCommand",
            0x10001BE0:"FindMatchingVoice",0x10001C50:"ReleaseVoice",
            0x10001CD0:"LookupVoice",0x10001D20:"StartQueuedVoice",
            0x100022E0:"AllocateVoice",0x10002600:"EditOrQueryVoice",
            0x100029B0:"ReadBufferStatus",0x10002E60:"UpdateVoices",
            0x10002F40:"UpdatePlayAudio",0x10002F60:"ServiceAudioTimer",
            0x10002FB0:"SetAudioTimerEnabled",
        }.items():label(address,name,"inferred")
    if module=="vis.dev":
        for address,name in {
            0x100037A0:"LoadMouseMovementProfile",0x10003976:"ReadMouseMovement",
            0x100061D0:"KeyboardHook",0x100067C4:"SamplePointer",
        }.items():label(address,name,"inferred")
    if module=="demo32.exe":
        # The x87 wrapper at 42bfa0 saves two doubles to the stack, then
        # calls this helper. It also keeps register copies of the operands.
        label(0x42bfc2,"PowerHelper","inferred","double stack:powerInput")
        # DemoShield picture and event callbacks exercised by the Wizard
        # lessons. The executable has no debug names at these addresses.
        for address,name in {
            0x4050f0: "QueueInvalidRectangle",
            0x4054a0: "PaintCompleteScene",
            0x405800: "RepaintObjectRectangle",
            0x406c90: "QueueObjectChange",
            0x406cf0: "ApplyPendingObjectChanges",
            0x40a440: "DrawAnimatedPicture",
            0x40ae10: "DrawPictureInRegion",
            0x40bf40: "OpenAndPlayAvi",
            0x40c0c0: "CloseMovieDevice",
            0x41a820: "StartSceneMovie",
            0x41a980: "UpdateSceneMovie",
            0x420690: "DrawLineObject",
            0x420b60: "BuildArrowHead",
            0x436480: "PresentSceneRectangles",
            0x438820: "PlayMovieAction",
            0x439100: "RunObjectAction",
            0x4393b0: "ReadObjectActionInterval",
            0x439420: "ChangeObjectVisibility",
            0x439550: "ChangeObjectEnabledState",
            0x43c1a0: "BuildDissolvePattern",
            0x43d570: "RunWipeEffect",
            0x43d640: "ComputeWipeBounds",
            0x43dda0: "BuildBlindRegion",
            0x43e490: "SlideObject",
        }.items():
            label(address,name,"inferred")
    if module=="grmix.dev":
        for address,name in GRMIX.items():
            label(address,name,"inferred")
    if module in DRIVERS:
        extensions=registrations(path)
        for ext in extensions:
            label(ext.routine,ext.name,"SCL registration",opcodes=[ext.code],
                  extension=dict(record=f"{ext.descriptor:08x}",instruction=f"{ext.site:08x}",
                                 register=f"{ext.register:08x}",pops=ext.pops,pushes=ext.pushes))
        # These three plug-ins share the viewer callback wrappers. The
        # offsets relative to ViewerCallbacks are stored in each CALL.
        read=0x10002e32 if module=="dshow.dev" else 0x10001352
        label(read,"PopSclInteger","inferred","int kind:ushort",viewerSlot=0x64)
        label(extensions[0].register,"RegisterSclExtension","inferred","short descriptor:byte* handler:void*",viewerSlot=0x130)
    if module in DISPATCH:
        for addr,symbol,signature,member in control_methods(module,path):
            label(addr,symbol,"ActiveX dispatch",signature,dispatch=member)
    for source in sorted((base/"engine").glob("*.asm")):
        name=source.stem
        address=int(source.read_text()[:8],16)
        if address<0x10000000:engine="ss3dlego.exe"
        elif name in ("GetFloatMessage","MovementEvent"):engine="ss3dlego.ocx"
        elif name in ("MouseProfile","MouseMotion"):engine="vis.dev"
        elif name in ("PlayEffect","EffectPitch","MixChannels"):engine="dsound.dev"
        else:raise ValueError(f"Unknown engine listing {source}")
        if module!=engine:continue
        if address not in result:label(address,name,"inferred")
        result[address]["engine"]=name
    if module in CALLBACK_MODULES:
        for addr,operands in callback_operands(path).items():
            if addr not in result:
                if module=="grmix.dev" and 0x10017c10<=addr<0x1001be14:
                    label(addr,f"RasterizeSpan_{addr:08x}","inferred")
                else:
                    label(addr,f"sub_{addr:08x}","code operand")
            result[addr]["codeOffsets"]=operands
    if module in DRIVERS:
        for info in result.values():
            if "extension" not in info:continue
            slot=f"{int(info['extension']['instruction'],16)+1:08x}"
            pointers=info.setdefault("codeOffsets",[])
            if slot not in pointers:pointers.append(slot)
    if module in TABLE_MODULES:
        for addr,slots in function_tables(module,path).items():
            if addr not in result:
                label(addr,f"sub_{addr:08x}","function table")
            result[addr]["tableOffsets"]=slots
    if module in ("ss3dlego.exe","ss3dlego.ocx"):
        for addr,msg,table in message_handlers(module,path):
            incoming=VIEWER_MESSAGES.get(msg) if module=="ss3dlego.exe" else None
            fn=result[addr]
            if fn["origin"]=="function table":
                fn.update(name="On"+(incoming or f"Message_{msg:03X}"),origin="MFC message map")
            fn["signature"]="thiscall int wParam:uint lParam:int"
            fn.setdefault("messages",[]).append(dict(number=msg,table=table,method=incoming))
    return result
