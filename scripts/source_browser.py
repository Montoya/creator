"""Create a self-contained, offline index of the local disc analysis."""
from collections import defaultdict
import base64
import gzip
from pathlib import Path
import json
import re

import decompile
import scl
import vb_roles

ROOT=Path("analysis")
DECODED=ROOT/"decompiled"
NATIVE=DECODED/"native"
HERE=Path(__file__).resolve().parent
PORT="port"
VB="vb"
SCL="scl"
CAD="legocad.dll"
VIEWER="ss3dlego.exe"
CREATOR="creator.exe"


def load(path):
    return json.loads(path.read_bytes())


def pack(data):
    raw=json.dumps(data,separators=(",",":"),ensure_ascii=False).encode("utf-8")
    return base64.b64encode(gzip.compress(raw,compresslevel=6,mtime=0)).decode("ascii")


def identifier(group,address):
    return f"{group}/{address}"


class Sources:
    def __init__(self):
        self.items={}
        self.pages=defaultdict(dict)
        self.groups={}
        self.links=defaultdict(lambda:defaultdict(dict))
        self.opcodes={}
        self.operations={}
        self.by_name={}
        self.dispatch={}
        self.receivers={}
        self.counts={}
        self.ignored=[]
        self.web={}
        self.runtime={}
        self.matches={}

    def group(self,key,title,summary):
        self.groups[key]={"title":title,"summary":summary}

    def add(self,group,entry,title,tag,detail,source,tabs,extra=""):
        key=identifier(group,entry)
        assert key not in self.items,key
        self.items[key]=dict(id=key,group=group,title=title,tag=tag,extra=extra)
        self.pages[group][key]=dict(detail=detail,source=source,tabs=tabs)
        return key

    def link(self,a,b,relation,reverse=None):
        if a==b:return
        self.links[a][relation][b]=None
        if reverse:self.links[b][reverse][a]=None

    def save(self,path):
        entries=set(self.items)
        edges=0
        for g,items in self.pages.items():
            self.groups[g]["count"]=len(items)
            for key,page in items.items():
                related={}
                for name,refs in self.links[key].items():
                    valid=[]
                    for ref in refs:
                        if ref in entries:valid.append(ref)
                        else:self.ignored.append((key,name,ref))
                    if valid:related[name]=valid
                    edges+=len(valid)
                page["links"]=related
        assert entries
        index=dict(items=list(self.items.values()),groups=self.groups,counts=self.counts,edges=edges,operations=self.operations)
        packages={k:pack(v) for k,v in self.pages.items()}
        packages["index"]=pack(index)
        template=(HERE/"source-browser.html").read_text()
        content=template.replace("/* STYLES */",(HERE/"source-browser.css").read_text())
        content=content.replace("/* APPLICATION */",(HERE/"source-browser.js").read_text())
        if (path.parent/"controls.html").is_file():
            content=content.replace("<!-- CONTROL MAP -->",'<a id="control-map" href="controls.html">Control map ↗</a>')
        # Never splice a disc string into the document as HTML or JavaScript.
        content=content.replace("<!-- SOURCES -->",json.dumps(packages,separators=(",",":")))
        path.write_text(content,encoding="utf-8")
        totals={k:len(v)for k,v in self.pages.items()}
        print(len(entries),"indexed routines and files,",edges,"cross-references,",path.stat().st_size,"bytes")
        (DECODED/"coverage.json").write_text(json.dumps(dict(totals=totals,counts=self.counts,
            edges=edges,unresolved=self.ignored,matches=self.matches),indent=1))


def index_instructions(db,uid,code,assembly):
    """Map only actual instruction starts. Gaps can include data or padding."""
    addresses=[int(s,16) for s in re.findall(r"^([0-9a-f]{8})\s",assembly,re.M)]
    sites=[int(s,16) for s in re.findall(r"  ' @([0-9a-f]{8})$",code,re.M)]
    assert len(sites)==len(re.findall(r"@[0-9a-f]{8}",code)),uid
    jumps=[int(s,16) for s in re.findall(r"^\w{8}\s+j\w+\s+0x([0-9a-f]+)\b",assembly,re.M)]
    start=int(db.items[uid]['tag'],16)
    assert start==addresses[0] and addresses==sorted(set(addresses)),uid
    known=set(addresses)
    assert set(sites)<=known,uid
    # Only the differences between addresses are needed by the search
    # index. Browsing another module does not decompress the VB listings.
    db.items[uid]['steps']=[b-a for a,b in zip(addresses,addresses[1:])]
    for key,count in (('vbInstructions',len(addresses)),('vbLines',len(sites)),
                      ('vbLocations',len(set(sites))),('vbBranches',sum(j in known for j in jumps))):
        db.counts[key]=db.counts.get(key,0)+count

def vb_sources(db,intro=False):
    root=ROOT/"juggler" if intro else ROOT
    folder=root/"decompiled"
    listings=root if intro else ROOT/"assembly"
    module="juggler.exe" if intro else CREATOR
    flow=load(folder/"control-flow.json")
    operations=load(root/"operations.json")
    dispatch={} if intro else load(ROOT/"dispatch.json")
    vb={}
    for path in sorted(folder.glob("*.vb.txt")):
        text=path.read_text()
        for m in re.finditer(r"^Sub .+?  ' @([0-9a-f]{8})\n.*?^End Sub",text,re.M|re.S):
            vb[m[1]]=(path,1+text.count("\n",0,m.start()),m[0])
    db.group(VB,"Visual Basic","Recovered VB5 event handlers and application procedures")
    for key,record in flow.items():
        address=record["entry"]
        path,line,code=vb[address]
        assembly=(listings/(key+".asm")).read_text()
        tabs=[("Pseudocode",code),("Assembly",assembly)]
        if key in dispatch:tabs.append(("Control messages",json.dumps(dispatch[key],indent=2)))
        if key in operations:tabs.append(("Operations",json.dumps(operations[key],indent=2)))
        tabs.append(("Control flow",json.dumps(record,indent=2)))
        detail=(f"{len(record['blocks'])} basic blocks. Variable names and some argument types are inferred. "
                "Click an @ address to see its instruction. Underlined addresses lead back to pseudocode.")
        purpose=re.search(r"^  ' Inferred purpose — (.+)$",code,re.M)
        uid=db.add(VB,key,key,address,detail,f"{module} · {path.name} · line {line}",tabs,purpose[1] if purpose else "")
        index_instructions(db,uid,code,assembly)
        db.link(uid,identifier(module,address),"Native routine","VB5 handler")
        if intro:
            db.link(uid,identifier(PORT,"tools"),"Opening in the web port","Opening routines")
            if "Movie" in key or key.endswith("Form_Load"):
                db.link(uid,identifier(PORT,"player"),"Movie playback","Opening routines")
        for op in operations.get(key,()):
            if op["op"]=="call" and op.get("name") in flow:
                db.link(uid,identifier(VB,op["name"]),"Calls","Called by")
    assert len(vb)==len(flow)
    db.counts["events"]=db.counts.get("events",0)+len(vb)
    if intro:
        # Out-of-process VB class calls are absent from x86 call graphs.
        for owner,method in [
            ("Module.sub_5ADEA0","JUGGLER.ShowForm"),
            ("JUGGLER.ShowForm","frmstartFOEXE.Form_Load"),
            ("frmstartFOEXE.Form_Load","frmstartFOEXE.Movie_ExtendedModeChange"),
            ("frmstartFOEXE.Movie_ExtendedModeChange","Module.sub_4B8370"),
            ("frmstartFOEXE.Movie_ExtendedModeChange","frmstartFOEXE.tmrJuggler_Timer"),
            ("Module.sub_4B8370","JUGGLER.Iscompleted_Get"),
            ("frmTimer.tmr_elapsedtime_Timer","JUGGLER.Iscompleted_Get"),
            ("frmViz.unknown_14","JUGGLER.Iscompleted_Get"),
        ]:
            db.link(identifier(VB,owner),identifier(VB,method),"Startup sequence","Startup sequence")


def vb_forms(db):
    """Follow the loaded form through its control slots to the executable."""
    import vb_bindings
    source=DECODED/'form-bindings.json'
    forms=load(source) if source.exists() else vb_bindings.rebuild(ROOT)
    layouts=load(ROOT/'layouts.json')
    positions=load(Path("public/art/timers.json"))["controls"]
    db.group("forms","Windows forms","Control arrays, events and method tables in Creator.exe")
    events=helpers=sites=designed=placed=anonymous=seen=0
    for owner,record in forms.items():
        form_id=identifier("forms",owner)
        control=record['controls']
        methods=record['methods']
        lines=['Slot    Handler   Event procedure']
        utility=['Slot    Handler   Calls   Form procedure']
        detail=['Entry     Jump      Code      Procedure']
        for method,m in sorted(methods.items(),key=lambda row:row[1]['slot']):
            name=owner+'.'+method
            key=identifier(VB,name)
            address=m['destination']
            calls=m['callers']
            slot=m['slot']
            page=db.pages[VB][key]
            assert address==int(db.items[key]['tag'],16)
            detail.append(f"{m['methodPointer']:08x}  {m['jump']:08x}  {address:08x}  {name}")
            target=[name,'',f"{record['descriptor']:08x}  Form descriptor",f"{record['info']:08x}  Object information"]
            if 'control' in m:
                child=m['control']
                c=control[child]
                index=m['eventIndex']
                target+=[f"{c['descriptor']:08x}  {child} · {c['kind']}",
                         f"{c['table']:08x}  Event table · {c['count']} slots",
                         f"{m['eventPointer']:08x}  Event {index} → {m['stub']:08x}"]
                db.link(form_id,key,'Event handlers','Windows form')
                events+=1
                lines.append(f"{index:>4}    {address:08x}  {name}")
            else:
                db.link(form_id,key,'Form helpers','Windows form')
                helpers+=1
                utility.append(f"{slot:#05x}   {address:08x}  {len(calls):>5}   {name}")
                target+=['','No control event points to this procedure.']
                if not m['storedName']:
                    anonymous+=1
                    seen+=int(bool(calls))
                    target.append("The executable has no name for this entry. The label uses its method index.")
            target+=['',f"{m['methodPointer']:08x}  Form method at offset {slot:#x} → {m['jump']:08x}",
                     f"{m['stub']:08x}  sub dword ptr [esp + 4], {m['adjustment']:#x}",
                     f"{m['jump']:08x}  jmp {address:08x}",f"{address:08x}  {name}"]
            if calls:
                target+=['','Calls through this form interface','']
                for caller in calls:
                    db.link(identifier(VB,caller['owner']),key,'Calls','Called by')
                    target.append(f"{caller['address']:08x}  {caller['owner']}")
                sites+=len(calls)
            elif 'control' not in m:
                target+=['','No caller identified in the recovered Visual Basic operations.',
                         'A dynamic or external call could be absent from this list.']
            page['tabs'].append(('Form binding','\n'.join(target)))
        count=len(lines)-1
        info=f"{count} event handlers and {len(utility)-1} form helpers. Event slots start at zero. Follow a procedure to its Visual Basic reconstruction and the assembly behind it."
        designer=["Address   Type                   Control"]
        designed+=len(layouts[owner])
        for item in layouts[owner]:
            timer=" · "+str(item['ms'])+" ms" if 'ms' in item else ''
            designer.append(f"{int(item['pc'],16):08x}  {item['type']:<21}  {item['key']}"+timer)
        tabs=[("Events",'\n'.join(lines))]
        if len(utility)>1:tabs.append(("Helpers",'\n'.join(utility)))
        if owner in positions['800']:
            rects=["Control                        800 × 600                  1024 × 768",
                   "                                X    Y    W    H            X    Y    W    H",""]
            def rect(size,item):
                return ' '.join(f"{v:4d}" for v in positions[size][owner][item])
            for item in positions['800'][owner]:
                rects.append(f"{item:<29}"+rect('800',item)+"       "+rect('1024',item))
                placed+=1
            rects+=['','Coordinates are pixels within the form. Hidden panels can overlap.']
            tabs.append(("Positions",'\n'.join(rects)))
        tabs.extend([("Designer",'\n'.join(designer)),("Method table",'\n'.join(detail))])
        db.add('forms',owner,owner,f"{record['descriptor']:08x}",info,
               f"creator.exe · {len(layouts[owner])} designer records",tabs,
               ' '.join(control))
    db.counts.update(forms=len(forms),formEvents=events,formMethods=helpers,formCallSites=sites,
                     formControls=designed,formPositions=placed,unnamed=anonymous,unnamedCalled=seen)


def vb_variables(db):
    """Group VB statements and their native address references by storage slot."""
    symbols=load(DECODED/'globals.json')
    by_name={name:addr for addr,name in symbols.items()}
    assert len(by_name)==len(symbols)
    statements=defaultdict(lambda:defaultdict(list))
    instructions=defaultdict(lambda:defaultdict(list))
    for uid,page in db.pages[VB].items():
        if not page['source'].startswith(CREATOR+' ·'):continue
        (_,code),(_,assembly)=page['tabs'][:2]
        for line in code.splitlines():
            if "  ' @" not in line:continue
            # A property named SelectMode and a literal "SelectMode" do
            # not refer to the variable of that name.
            bare=re.sub(r'"(?:""|[^"])*"','',line.split("  '")[0])
            for key in set(re.findall(r'(?<!\.)\b[A-Za-z_]\w*\b',bare)):
                if key in by_name:
                    statements[by_name[key]][uid].append(line.strip())
        for line in assembly.splitlines():
            for addr in set(re.findall(r'\b0x(5e[0-9a-f]{4})\b',line)):
                if '00'+addr in symbols:instructions['00'+addr][uid].append(line.rstrip())

    def blocks(groups):
        return '\n\n'.join("' "+db.items[uid]['title']+'\n'+'\n'.join(rows)
                           for uid,rows in sorted(groups.items()))
    group='globals'
    db.group(group,'VB globals','Shared variables and interface sound handles in Creator.exe')
    totals=defaultdict(int)
    for address,name in symbols.items():
        reads=statements[address]
        refs=instructions[address]
        if not reads or not refs:raise ValueError(f'Missing source for {name}')
        count=sum(map(len,reads.values()))
        uses=sum(map(len,refs.values()))
        totals['variableUses']+=count
        totals['variableOperands']+=uses
        handlers=sorted(set(reads)|set(refs))
        kind='The name is inferred.' if not name.startswith('g_') else 'Only the storage address is known.'
        detail=(f'{kind} Found in {len(handlers)} procedures. Statements can reuse an earlier read. '
                'Assembly shows direct references to the address, including pointers passed to the VB runtime.')
        code=[('Statements',blocks(reads)),('Assembly',blocks(refs))]
        aliases='g_'+address[2:].upper()+' 0x'+address[2:]
        if name.startswith('Sound_'):aliases+=' '+name[6:]+'.wav'
        key=db.add(group,address,name,address,detail,
                   f'Creator.exe · {count} statements · {uses} instructions',code,aliases)
        for uid in handlers:
            db.link(key,uid,'Procedures','Global variables')
    db.counts.update(totals,variables=len(symbols))


def link_operands(db,module,functions,assembly):
    """Verify each relocated pointer against an instruction in a recovered body."""
    expected={int(slot,16):addr for addr,f in functions.items() for slot in f.get("codeOffsets",())}
    if not expected:
        return 0
    pattern=re.compile(r"([0-9a-f]{8})  (?:PUSH|MOV) .*?0x([0-9a-f]+)$")
    seen=set()
    for addr,f in functions.items():
        for line in assembly[f["asmLine"]-1:f["asmLast"]]:
            m=pattern.match(line)
            if not m:continue
            pc,value=(int(x,16) for x in m.groups())
            for size in (1,2,3,4,6,7):
                target=expected.get(pc+size)
                if target and int(target,16)==value:
                    seen.add(pc+size)
                    db.link(identifier(module,addr),identifier(module,target),"Function addresses","Referenced by")
                    break
    missing=set(expected)-seen
    if missing:
        raise ValueError(f"Unmatched {module} operands at {', '.join(hex(i)for i in sorted(missing))}")
    return len(seen)


def native_sources(db):
    operands=0
    entries=0
    bodies=0
    for module,caption in decompile.modules.items():
        path=NATIVE/(module+".json")
        if not path.exists():continue
        report=load(path)
        code=path.with_suffix(".c").read_text().splitlines()
        assembly_file=path.with_suffix(".asm")
        assembly=assembly_file.read_text().splitlines() if assembly_file.is_file() else []
        db.group(module,module,caption)
        functions=report["functions"]
        entries+=len(functions)
        bodies+=report["decompiled"]
        for address,record in functions.items():
            name=record["name"]
            start=record["line"]
            body="\n".join(code[start-1:record["last"]])
            assert body
            tabs=[("Native C",body)]
            detail=[record["origin"].capitalize()+f" label. {record['bytes']:,} bytes of machine code."]
            imports=[t[1:] for t in record["calls"] if t.startswith("@")]
            if imports:tabs.append(("Imports","\n".join(imports)))
            if record.get("thunk"):detail.append("This entry forwards a call to another routine.")
            if record.get("warning"):detail.append(record["warning"])
            if record.get("warnings"):detail.append("Review the decompiler warnings in this routine.")
            if "assembly" in record:
                tabs.append(("Assembly",(ROOT/"cad"/(record["assembly"]+".asm")).read_text()))
            if "event" in record:
                tabs.append(("Assembly",(ROOT/"assembly"/(record["event"]+".asm")).read_text()))
            if "engine" in record:
                tabs.append(("Assembly",(ROOT/"engine"/(record["engine"]+".asm")).read_text()))
            if "control" in record:
                tabs.append(("Assembly",(ROOT/(record["control"]+".asm")).read_text()))
            if "asmLine" in record and not any(t[0]=="Assembly" for t in tabs):
                tabs.append(("Assembly","\n".join(assembly[record["asmLine"]-1:record["asmLast"]])))
            if record.get("thunk") and any(t[0]=="Assembly" for t in tabs):
                tabs=sorted(tabs[1:],key=lambda t:t[0]!="Assembly")
            if "dispatch" in record:
                member=record["dispatch"]
                k=(module,member["id"],member["kind"])
                assert k not in db.dispatch
                db.dispatch[k]=(identifier(module,address),member["name"],body)
                tabs.append(("ActiveX",json.dumps(member,indent=2)))
                detail.append(f'{member["interface"]}.{member["name"]}, dispatch ID {member["id"]}.')
                if member.get("help"):detail.append(member["help"])
            for message in record.get("messages",[]):
                n=message["number"]
                detail.append(f'Window message 0x{n:03X} in the table at {message["table"]}.')
                if message["method"]:
                    db.receivers[message["method"]]=(identifier(module,address),n)
            pointers=[]
            for field,desc in (("tableOffsets","Table entries"),("codeOffsets","32-bit PUSH or MOV operands")):
                if field in record:
                    pointers.append(desc+" in the loaded image of "+module+" that point to this function.\n\n"+
                        "\n".join(f"{slot} → {address}" for slot in record[field]))
            if pointers:
                tabs.append(("Pointers","\n\n".join(pointers)))
            if record.get("opcodes"):
                detail.append("SCL opcodes "+", ".join(map(str,record["opcodes"]))+".")
                for opcode in record["opcodes"]:db.opcodes[opcode]=identifier(module,address)
            uid=db.add(module,address,name,address," ".join(detail),f"native/{module}.c · line {start}",tabs,
                " ".join([record.get("label",""),record.get("assembly",""),record.get("engine",""),*record.get("tableOffsets",[]),*record.get("codeOffsets",[])]).strip())
            db.by_name[module,name]=uid
            if "control" in record:
                base=record["control"].split("/")[0]
                for file in (["tools","player","movie-window"] if base=="juggler" else ["percent","controls"]):
                    if Path("src",file+".js").is_file():db.link(uid,identifier(PORT,file),"Related port code","VB5 controls")
            for t in record["calls"]:
                if t in functions:db.link(uid,identifier(module,t),"Calls","Called by")
        operands+=link_operands(db,module,functions,assembly)
    db.counts.update(native=entries,bodies=bodies,codePointers=operands)


def link_extensions(db):
    """Follow indirect viewer calls and the script event back to the form."""
    if VIEWER not in db.groups:
        return
    functions=load(NATIVE/(VIEWER+".json"))["functions"]
    slots={int(s,16)-0x4dab50:k for k,v in functions.items() for s in v.get("tableOffsets",[])}
    from scl_extensions import DRIVERS
    registrations=0
    for module in DRIVERS:
        if module not in db.groups:continue
        info=load(NATIVE/(module+".json"))["functions"]
        asm=(NATIVE/(module+".asm")).read_text().splitlines()
        for key,record in info.items():
            uid=identifier(module,key)
            if "viewerSlot" in record:
                slot=record["viewerSlot"]
                lines=asm[record["asmLine"]-1:record["asmLast"]]
                assert any(re.search(rf"CALL dword ptr \[E.X \+ 0x{slot:x}\]",line) for line in lines),uid
                db.link(uid,identifier(VIEWER,slots[slot]),"Viewer callback","Plug-in wrappers")
            if "extension" not in record:continue
            ext=record["extension"]
            assert len(record["opcodes"])==1 and ext["register"] in info
            code=record["opcodes"][0]
            site=ext["instruction"]
            rows=next((asm[i:i+3]for i,line in enumerate(asm)if line.startswith(site+"  ")),[])
            operands=[f"PUSH 0x{key}",f"PUSH 0x{ext['record']}",f"CALL 0x{ext['register']}"]
            assert [row[10:] for row in rows]==operands,(uid,rows)
            body=[f"Operation {code}  {record['name']}",f"Arguments {ext['pops']}    Results {ext['pushes']}",
                  f"Descriptor at {ext['record']} in {module}","",
                  "Registration call",*rows,"","The viewer dispatches the operation through",
                  f"SclExtensions[{code-1024}] at {0x50e8b0+(code-1024)*4:08x}."]
            db.pages[module][uid]["tabs"].append(("Registration","\n".join(body)))
            db.link(uid,identifier(module,ext["register"]),"Registration","Registered operations")
            registrations+=1
    db.counts["extensions"]=registrations
    if 1262 not in db.opcodes or "ss3dlego.ocx" not in db.groups:return
    sender=db.opcodes[1262]
    module="ss3dlego.ocx"
    event=next(t for t in load(ROOT/"controls.json")["ISuperscapeLego3DControlEvents"]["members"]
               if t["name"]=="SCLEvent")
    assert [t["type"]for t in event["params"]]==["Long","Long"]
    source=db.pages["wwwlinkw.dll"][sender]["tabs"][0][1]
    message=int(re.search(r"SendMessageA\([^,]+,(0x[0-9a-f]+),wParam,lParam\)",source)[1],16)
    receivers=load(NATIVE/(module+".json"))["functions"]
    targets=[addr for addr,fn in receivers.items()if any(m["number"]==message for m in fn.get("messages",[]))]
    assert len(targets)==1 and message==0x417
    relay=identifier(module,targets[0])
    page=db.pages[module][relay]
    assembly=dict(page["tabs"])["Assembly"]
    # MFC passes the two parameters in order and uses the type library's
    # event number. The event number differs from VB's method table slot.
    assert f"PUSH 0x{event['id']:x}\n" in assembly and "CALL 0x100061cc" in assembly
    method="Viz_"+event["name"]
    vb=identifier(VB,"frmViz."+method)
    table=load(DECODED/"form-bindings.json")["frmViz"]["methods"][method]
    assert table["control"]=="Viz" and table["destination"]==int(db.items[vb]["tag"],16)
    db.link(sender,relay,"Viewer message","Message sender")
    db.link(relay,vb,"VB5 event","Event source")
    trace=["Script event",f"{sender}  fireevnt(arg1, arg2)",f"Window message 0x{message:x}  wParam, lParam",
           f"{relay}  FireEvent({event['id']})",f"frmViz.{method}  {table['destination']:08x}",
           "", "ActiveX event",json.dumps(event,indent=2)]
    for owner,key in (("wwwlinkw.dll",sender),(module,relay),(VB,vb)):
        db.pages[owner][key]["tabs"].append(("Script event","\n".join(trace)))


def link_controls(db):
    # A dispatch ID is only meaningful within its control interface.
    # The VB runtime's Move, Refresh etc. belong to the form container.
    interfaces={
        "SuperscapeLego3DControlLib.SuperscapeLego3DControl":"ss3dlego.ocx",
        "TEGODSLib.TegoDS":"tegods.ocx",
        "MCIWndX.MCIWnd":"mciwndx.ocx",
    }
    routes=defaultdict(set)
    for folder in (ROOT,ROOT/"juggler"):
        if not (folder/"operations.json").is_file():continue
        for key,ops in load(folder/"operations.json").items():
            for x in ops:
                module=interfaces.get(x.get("type"))
                if not module or not x.get("method"):continue
                # The only assignments to control properties in the
                # reconstructed forms set the two source paths.
                kind={"SRC":"set","Filename":"set","hMCIWnd":"get"}.get(x["method"],"method")
                target=db.dispatch.get((module,x.get("dispatch"),kind))
                if not target:continue
                uid,name,_=target
                assert name==x["method"]
                db.link(identifier(VB,key),uid,"ActiveX calls","Called by VB5")
                routes[uid].add((key,x["pc"]))
    messages=0
    for (module,_,kind), (uid,name,body) in db.dispatch.items():
        if routes[uid]:
            rows=[f"{pc}  {key}" for key,pc in sorted(routes[uid])]
            db.pages[module][uid]["tabs"].append(("VB5 sites","\n".join(rows)))
        if kind=="changed":name="Changed"+name
        if module!="ss3dlego.ocx" or name not in db.receivers:continue
        dst,msg=db.receivers[name]
        # Check each link against the immediate in the sender and the
        # numeric message in the application's separate MFC map.
        pattern=rf"(?:Post|Send)MessageA\s*\([^,]+,\s*0x{msg:x}\s*,"
        assert re.search(pattern,body),name
        db.link(uid,dst,"Viewer message","Viewer control")
        messages+=1
    db.counts.update(activeX=len(db.dispatch),dispatchSites=sum(map(len,routes.values())),viewerMessages=messages)


def port_sources(db):
    db.group(PORT,"Web port","Local browser implementation and original script interpreter")
    for path in [Path("main.js"),*sorted(Path("src").glob("*.js"))]:
        content=path.read_text()
        db.web[path.stem]=content
        key=db.add(PORT,path.stem,str(path),"JS","Browser implementation at the time this index was built.",
            str(path),[("JavaScript",content)])
        for name in re.findall(r"from\s*['\"][.]/(?:src/)?([^'\"]+)\.js",content):
            db.link(key,identifier(PORT,name),"Imports","Imported by")
    db.counts["web"]=len(db.web)


def compact(value):
    return json.dumps(value,ensure_ascii=False,separators=(",",":"))


def runtime_index(db,raw,index):
    # Identify copied instances by comparing the actual resolved instructions,
    # including operands. A matching opcode sequence alone is not sufficient.
    runtime=json.loads(gzip.decompress(Path("public/art/library.bin").read_bytes()))["scl"]
    programs=raw["programs"]
    ops={int(k):scl.Op(**v)for k,v in raw["ops"].items()}
    fields={int(i):programs[n]["fields"]for i,n in index["objects"]["start"].items()}
    exact,code,shape=[defaultdict(list)for _ in range(3)]
    for name,p in runtime["programs"].items():
        # Execution metadata such as wait locations does not change
        # the recovered instructions or the initial local fields.
        exact[compact({"code":p["code"],"fields":p["fields"]})].append(name)
        code[compact(p["code"])].append(name)
        shape[tuple(t[0]for t in p["code"])].append(name)
    for key,program in programs.items():
        match={"status":"unmapped","names":[]}
        try:
            compiled=scl.compile_program(program,ops,fields,set(runtime["floatProperties"]))
        except (KeyError,IndexError):
            # Some system scripts branch into external code. Preserve
            # those targets in the byte-offset listing.
            compiled=None
        if compiled is not None:
            for table,idx,kind in [
                (exact,compact(compiled),"same instructions and initial fields"),
                (code,compact(compiled["code"]),"same instructions, different initial fields"),
                (shape,tuple(t[0]for t in compiled["code"]),"same opcodes, different operands"),
            ]:
                if idx in table:
                    match={"status":kind,"names":table[idx]}
                    break
            if match["names"] and match["status"]!="same instructions and initial fields":
                # The assembled catalogue can use different handles for
                # the same child. Record every changed operand and data
                # field separately, preserving the source byte offsets.
                other=runtime["programs"][match["names"][0]]
                if len(compiled["fields"])!=len(other["fields"]):
                    raise ValueError(f"Mismatched field count in {key}")
                match["operands"]=[
                    [program["code"][i][0],ops[a[0]].name,a[1:],b[1:]]
                    for i,(a,b) in enumerate(zip(compiled["code"],other["code"])) if a!=b
                ]
                match["initial"]=[
                    [i,program["fields"][i]["name"],a,b]
                    for i,(a,b) in enumerate(zip(compiled["fields"],other["fields"])) if a!=b
                ]
        db.matches[key]=match
    originals={alias:key for key,m in db.matches.items()
               if m["status"]=="same instructions and initial fields" for alias in m["names"]}
    for match in db.matches.values():
        if "initial" in match and match["names"][0] in originals:
            match["template"]=originals[match["names"][0]]
    return runtime


def variant_tab(m):
    lines=["The columns compare the extracted data with the shared script before startup.",
           "The viewer can replace these values when the object loads.", ""]
    if m["operands"]:
        lines.append("Offset   Operation             CD operands → shared operands")
        for offset,name,a,b in m["operands"]:
            lines.append(f"{offset:05}    {name:20}  {compact(a)} → {compact(b)}")
        lines.append("")
    if m["initial"]:
        lines.append("Slot    Name                  CD [type,value] → shared [type,value]")
        for index,name,a,b in m["initial"]:
            lines.append(f"{index:4}    {name:20}  {compact(a)} → {compact(b)}")
    return "\n".join(lines)

# Links are a reading guide. The browser ports several callbacks together
# and some original system scripts are superseded by web file and media APIs.
CAD_MODULES={
    "RColl Intersct BodiesIntersect IntersectTree BoundsOverlap FindCollision RememberContact":"play-collision contact-grid volumes connections",
    "ConvexContact":"convex",
    "FindHingeLeaves ActivateHingeGroup DetectHingeAnchor ApplyHingeRotation ActHinge HingeRot":"hinges play-collision play-display",
    "SavePic CaptureIndexedFrame WriteBitmap":"bitmap files main",
    "HiLite SplitOutlineSpans OutlineBody":"highlight",
    "DrawSelection AttachHighlightLines ClipHighlightLine":"highlight outline-projection projector",
    "CreateSelectionAssembly GroupSelection ReparentSelectionBody":"selection-order editor display-tree",
    "Select Selected SelectBodies FindAssembly":"body-selection selection-order editor",
    "MakePin":"pin",
    "LegoInit DelBrick DelMulti LegoMode":"editor play play-tree",
    "AddBrick":"editor play play-tree colours parts shelf",
    "TurnObject RotBrick UndoQuarterTurn TurnGrid":"commands parts turn",
    "ColBrick ReadBrickColour TxSel NewCol":"colours",
    "Unlink Link IsLinked OnChkBrd MatchStudSurfaces ClipCoveredSurface TouchesFloor":"connections structure coverage",
    "LinkedTo FindLinkedBody":"coverage guides body-selection",
    "KbdShift":"input",
    "Mouse3D MoveBy MouseB PickBody PickDistance":"gesture pointer drag picking movement",
    "BuildIns OrderConstructionSteps":"instructions structure",
    "Joystick":"input vehicle",
    "SetArena SetWSize":"projection view",
    "AttachSectionLoad AttachChassisLoads":"chassis",
    "RoadSeg":"motion vehicle",
    "StrucDim MeasureStructure":"body-selection play-target camera guides",
    "Wrap WrapAssembly":"numeric play-display",
    "Explode ApplyBlast UpdateFragment":"blast debris effects detonators",
    "AppendFragment RestoreFragments":"blast debris play",
    "ReadFragmentTime":"debris detonators scl",
    "UpdateFragmentSound":"detonators debris audio mixer",
    "PlayCadSound SetCadSoundLoop SetCadSoundVolume SetCadSoundPitch":"detonators mixer audio",
    "StudInit StudDisp UpdateStuds DrawOverlays EndOverlay PaintCoveredStuds RestoreStudTextures SelectStudDetail":"studs stud-scan colours",
    "LoadWav ShutUp CueSound":"audio sounds mixer",
    "Shadow ProjectFloor ProjectShadowFaces ClipShadowLine":"cad-shadow shadows",
    "VisitShadowReceivers":"cad-shadow studs shadow-casters",
    "ShadeReceiverFaces ShadowBounds":"cad-shadow surface",
    "PreparePlayShadows CollectShadowFootprints FindShadowCasters":"shadow-casters volumes play-target shadows",
    "AllocateShadowPolygon MergeShadowFootprints":"shadow-boxes shadow-casters",
    "RemoveShadowCaster":"shadows blast",
    "DrawFloorStudsAndShadows":"floor cad-shadow shadows projector",
    "BuildViewMatrix AbsoluteEyePosition TransformPointInPlace":"outline-projection driver floor",
    "PlaceStudRows TransformStudBounds ClassifyStudBounds":"studs stud-scan",
    "LegoUndo CanUndo":"history editor",
    "GetObjectRecord":"data",
    "PopScl PushScl":"scl",
    "AbsolutePosition ComposeWorldToLocal ComposeLocalToWorld TransformVector":"numeric attachment",
    "DecodeCollisionHulls":"volumes",
}
MANUAL_PROGRAMS={
    4:"editor gesture pointer drag play hinges instructions handles lca panel",
    15:"selection-order",
    17:"editor commands",
    23:"view display system",
    26:"studs",
    27:"floor studs stud-scan",
    32:"history editor",
    35:"vehicle",
    37:"sounds audio system",
    38:"projection system",
    47:"player film system",
    48:"lca files backup handles",
    49:"lca files panel",
    56:"drag editor",
    64:"action hinges",
    94:"data geometry",
    113:"system shelf lca",
    115:"figures data lca",
    292:"system shelf lca",
    298:"system shelf lca",
    246:"play-collision vehicle",
    247:"play-collision vehicle",
    248:"play-collision vehicle",
    309:"play-collision vehicle",
    310:"play-collision vehicle",
}
HOST_NOTES={
    15:"This helper stops itself on its first call. No direct call from another recovered object script was found. The port calculates assembly bounds in selection-order.js.",
    17:"The web editor removes objects from the model and retains the affected records for Undo. Windows places objects in a temporary bin before calling DelMulti.",
    26:"The four instances belong to the hidden stud and tube templates under object 2. Stud Display refers to their shapes. The activation loop on the templates has no separate web control.",
    32:"The Undo Bin initializes by stopping its own script. The editor and history modules manage saved edits in the browser.",
    35:"This helper stops itself on its first call. No direct reference from another recovered object script was found. The vehicle module handles the active steering programs.",
    47:"The viewer can bind lego.avi to sprite 276. The supplied construction catalogue has no surface using that sprite. The browser decodes this film separately.",
    48:"The browser reads the file blocks in lca.js. The importer also emits an executable copy of this SCL program in analysis/scl/io.json for comparison tests.",
    49:"The browser writes the file blocks in lca.js. Compare the recovered SCL writer in analysis/scl/io.json with npm run test:io.",
}
PROGRAM_MODULES={
    "select properties enableUI position":"editor",
    "rotate colour step":"commands",
    "manualHinge":"hinges",
    "floor studDisplay":"floor studs",
    "dragPlane dragHeight dragFree":"drag",
    "steps":"instructions",
    "seed":"editor",
    "cursor":"input",
    "detonate hinge hingeOwner ladder pizza mug klaxxon miniradar radar camera wedgelamp lamp":"action",
    "minifigure figure1 figure3 walk walk3 drive drive1 drive3 fly fly3 face face3 aerial aerialFace oldAerialFace":"vehicle",
    "speed wheels terrain track road jet height land couple angle findDriver rider bike motor motorRider trike bobTrike exhaust":"vehicle chassis",
    "time":"time",
    "projectile catapult forklift":"launcher projectiles",
    "spring":"launcher geometry projector files lca",
    "explodeGroup":"blast",
    "viewpoint cameraList":"monitors viewpoint",
    "standardPath eightPath hingePath":"guides",
    "studLink":"pin",
    "navigation tilt":"navigation camera proportional play-target",
    "undo":"history",
    "copyCollision wrapMinifigure":"figures",
    "down police pitch correction radioDrive radioFly":"vehicle",
    "aerial":"system",
    "filename":"bitmap",
    "brush count":"commands",
    "window":"drag",
    "motorHinge":"action hinges",
}


def cross_port(db):
    for name,files in [
        ("RestoreWorldRecords","data lca"),
        ("ExportViewerFile","lca handles files parts"),
        ("ImportViewerFile","lca handles data backup editor"),
        ("SCL_692_export","lca files panel"),
        ("SCL_693_import","lca files editor"),
        ("ImportObjects","lca handles"),
        ("RelocateAttributeReferences","lca"),
        ("CompareShapeRecords","data shelf lca"),
        ("MergeImportedShapes","data shelf lca"),
        ("QueueViewerCommand","pointer play-pointer"),
        ("GetCursorSurface","view face-pick"),
        ("PickConsoleSurface","view face-pick projector"),
        ("ConsumeCursorTriggers","editor face-pick lca"),
        ("TriggerPickedObject","editor face-pick play-pointer lca"),
        ("SampleViewerInput","mouse-camera proportional pointer main"),
        ("ShowMouseOrigin","mouse-camera"),
        ("DrawMouseOrigin","mouse-camera"),
        ("HideMouseOrigin","mouse-camera"),
        ("OnViewerMouseMove","mouse-camera pointer main"),
        ("CaptureViewerMouse","mouse-camera pointer main"),
        ("ReleaseViewerMouse","mouse-camera pointer main"),
        ("RememberPrimaryTrigger","editor"),
        ("ConsoleSize","display view projection"),
        ("FrameLimit","time"),
        ("DistanceObjects","detail display-tree lca"),
        ("LightFace","lighting"),
        ("LightSources","lighting"),
        ("LightObjects","lighting"),
        ("ComposeWorldToLocal","numeric display-bounds"),
        ("ComposeLocalToWorld","numeric sky"),
        ("ExtractOrientation","numeric"),
        ("FixedTransform","numeric"),
        ("SortDisplayList","draw-order display-bounds projector"),
        ("CompareDisplayObjects","draw-order"),
        ("SeparateSlopes","draw-order"),
        ("HorizonPolygon","sky"),
        ("Horizon","sky geometry view viewpoint"),
        ("RotateVelocity","proportional"),
        ("RunObjectScripts","schedule play"),
        ("RunScl","scl"),
        ("Sound","audio sounds"),
        ("ModifySound","mixer"),
        ("Bearing","numeric sky"),
        ("IntegerSquareRoot","numeric"),
        ("AbsolutePosition","numeric sky"),
        ("AbsoluteOrientation","numeric viewpoint"),
        ("VectorAngles","numeric viewpoint"),
        ("InputDispatch","input proportional"),
        ("ObjectRotation","proportional"),
        ("ObjectTranslation","proportional"),
        ("ViewRotation","proportional"),
        ("MovementValues","navigation proportional"),
    ]:
        key=db.by_name.get((VIEWER,name))
        if key:
            for f in files.split():db.link(key,identifier(PORT,f),"Web implementation","Viewer routines")
    for name,files in [
        ("LoadMouseMovementProfile","proportional"),
        ("ReadMouseMovement","mouse-camera proportional"),
        ("KeyboardHook","input main"),
        ("SamplePointer","mouse-camera pointer main"),
    ]:
        key=db.by_name.get(("vis.dev",name))
        if key:
            for f in files.split():db.link(key,identifier(PORT,f),"Web implementation","Input device")
    for name,files in [
        ("DispatchSoundCommand","mixer audio"),
        ("DispatchNote","mixer audio"),("DecodeNotePacket","mixer"),
        ("FindMatchingVoice","mixer"),("ReleaseVoice","mixer audio"),
        ("StartQueuedVoice","audio"),("UpdateVoices","audio play"),
        ("UpdatePlayAudio","play audio"),
        ("LookupVoice","mixer"),("AllocateVoice","mixer audio"),
        ("EditOrQueryVoice","mixer audio"),("ReadBufferStatus","mixer audio"),
        ("PlayEffect","mixer audio"),("EffectPitch","mixer"),
        ("MixChannels","mixer audio"),
    ]:
        key=db.by_name.get(("dsound.dev",name))
        if key:
            for f in files.split():db.link(key,identifier(PORT,f),"Web implementation","Sound driver")
    for (module,_,_),(uid,name,_) in db.dispatch.items():
        files=""
        if module=="mciwndx.ocx" and name in ("Filename","hMCIWnd","AutosizeMovie","AutosizeWindow","Mode","Position","Playbar"):
            files="movie-window player film"
        if module=="tegods.ocx" and name in ("PlayMs","Stop","StopAllSounds","IsPlaying","CreateSound","DeleteSound"):
            files="audio track sounds"
        if module=="ss3dlego.ocx":
            if name.endswith(("Marker","Counter")):files="commands editor scl"
            elif name.endswith("Property"):files="designer parts scl"
            elif name in ("EnableMouse","EnableGetMovementValues"):files="pointer input main"
            elif name=="SetViewpoint":files="view viewpoint"
            elif name=="SRC":files="data main"
            elif name.endswith("Trigger"):files="scl play"
        for f in files.split():
            db.link(uid,identifier(PORT,f),"Related port code","ActiveX controls")
            if module=="ss3dlego.ocx" and name in db.receivers:
                db.link(db.receivers[name][0],identifier(PORT,f),"Related port code","Viewer routines")
    for name,files in [
        ("RasterizeSolidPolygon","scanlines floor"),("MixPalettePatterns","palette geometry"),
        ("WalkPolygonEdges","scanlines"),("DrawDisplayList","projector surface"),
        ("SelectDistanceObjects","detail projector"),("PickDisplayFace","face-pick view"),
        ("TestProjectedFaces","face-pick"),
        ("RasterizeLine","outline-projection scanlines"),
        ("FaceNormal","driver lighting"),("ClipFace","driver projector floor"),
        ("WorldToView","driver"),("ComposeObjectFrame","driver"),
        ("TransformShape","driver surface"),("TransformShapeEdges","driver surface"),
    ]:
        key=db.by_name.get(("grmix.dev",name))
        if key:
            for f in files.split():db.link(key,identifier(PORT,f),"Web implementation","Graphics driver")
    for (module,name),key in db.by_name.items():
        if module=="grmix.dev" and name.startswith("RasterizeSpan_"):
            for f in ("texture-mapper","scanlines"):
                db.link(key,identifier(PORT,f),"Related port code","Graphics driver")
    for names,files in CAD_MODULES.items():
        for name in names.split():
            key=db.by_name.get((CAD,name))
            if key:
                for f in files.split():db.link(key,identifier(PORT,f),"Web implementation","CAD routines")
    # The CAD module calls SCL through the viewer's opcode table at
    # ViewerCallbacks + 0x6a0. Ghidra cannot follow those indirect calls.
    for caller,opcode in [
        ("PlayCadSound","SCL_368_sound"),("SetCadSoundLoop","SCL_754_setloop"),
        ("SetCadSoundVolume","SCL_369_modvol"),("SetCadSoundPitch","SCL_371_modpitch"),
        ("ReadFragmentTime","SCL_157_vrtime"),
    ]:
        src=db.by_name.get((CAD,caller))
        dst=db.by_name.get((VIEWER,opcode))
        if src and dst:db.link(src,dst,"Viewer opcode","CAD callers")
    # Exact addresses named in comments in the web implementation.
    for filename,source in db.web.items():
        for comment in re.findall(r"//(.*)",source):
            for match in re.findall(r"\b(?:0x)?([0-9A-Fa-f]{6,8})\b",comment):
                address=f"{int(match,16):08x}"
                refs=[identifier(group,address)for group in db.groups if identifier(group,address) in db.items]
                if len(refs)==1:
                    db.link(refs[0],identifier(PORT,filename),"Mentioned in","Named addresses")
    mapped=0
    original=set()
    for key,rec in db.items.items():
        if rec["group"]!=VB:continue
        files=vb_roles.related(rec["title"])
        reason=vb_roles.WINDOWS_ONLY.get(rec["title"])
        if reason:
            assert not files
            original.add(rec["title"])
            db.pages[VB][key]["tabs"].append(("Port notes",reason))
        if files:mapped+=1
        for f in files:
            assert f in db.web,(key,f)
            db.link(key,identifier(PORT,f),"Related port code","VB5 procedures")
    assert original==set(vb_roles.WINDOWS_ONLY)
    db.counts.update(vbPortLinks=mapped,vbPortNotes=len(original))


def script_listing(db,key,program,source,ops,cad):
    """Pair postfix instructions with their terminal statement labels."""
    branches=bound=0
    instructions=["Offset   Code   In  Out  Operation and operand"]
    references=set()
    opcodes=set()
    offsets=[row[0] for row in program["code"]]
    locations=set(offsets)
    assert offsets==sorted(locations) and offsets[-1]<100000,key
    statements=[]
    depth=0
    for pc,code,arg in program["code"]:
        op=ops[str(code)]
        mnemonic=op["name"]
        if code==239:references.add(arg)
        opcodes.add(code)
        depth-=op['pops']
        assert depth>=0,(key,pc)
        depth+=op['pushes']
        if not op["pushes"] and code not in (14,16):
            # The address on a source line is the last instruction
            # in the postfix expression. Return links may cover
            # earlier operands only if nothing is left on the stack.
            assert depth==0,(key,pc)
            statements.append(pc)
        operand=" "+compact(arg) if arg is not None else ""
        if code in scl.RELATIVE_BRANCHES:
            dest=pc+3+arg
            assert dest in locations,(key,pc,dest)
            operand+=f"  → {dest:05}"
            branches+=1
        instructions.append(f"{pc:05}    {code:4}   {op['pops']:2}  {op['pushes']:3}  {mnemonic}{operand}")
        target=cad.get(code,db.opcodes.get(code))
        if target:
            assert db.operations.setdefault(code,target)==target
            bound+=1
    assert statements==list(map(int,re.findall(r"^(\d{5})\s",source,re.M))),key
    return instructions,references,opcodes,offsets,statements,branches,bound


def scl_sources(db):
    raw=load(ROOT/"scl/instructions.json")
    index=load(ROOT/"scl/index.json")
    runtime=runtime_index(db,raw,index)
    ops=raw["ops"]
    # The embedded DLL registers its operations consecutively, in the
    # order recovered by cad.py. Driver numbers are a separate set.
    cad={}
    if CAD in db.groups:
        for code,(name,address) in enumerate(load(ROOT/"cad/bindings.json").items(),1024):
            target=identifier(CAD,f"{int(address,16):08x}")
            assert ops[str(code)]["name"]==name and db.by_name[CAD,name]==target
            cad[code]=target
    labels=operations=branches=bound=refs=0
    sites=defaultdict(list)
    for asset,objects in index["objects"].items():
        for oid,key in objects.items():sites[key].append((asset,oid))
    db.group(SCL,"Game scripts","Superscape Control Language from the main world and object files")
    for key,program in raw["programs"].items():
        num=int(key[:3])
        ids=sites[key]
        descriptor=index["scripts"][key]
        image=ROOT/"scl"/(key+".scl")
        name=program["name"]or f"{ids[0][0]} · #{ids[0][1]}"
        aliases=" ".join(db.matches[key]["names"])
        source=image.read_text()
        instructions,references,opcodes,offsets,statements,jumps,linked=script_listing(db,key,program,source,ops,cad)
        branches+=jumps
        bound+=linked
        labels+=len(statements)
        operations+=len(offsets)
        instances="\n".join(f"#{object_id:<6}  {asset}" for asset,object_id in ids)
        tabs=[("Pseudocode",source),("Instructions","\n".join(instructions)),
            ("Local data",json.dumps(program["fields"],indent=2)),("Instances",instances)]
        match=db.matches[key]
        status=match["status"]
        description=f"{descriptor['instructions']:,} instructions · {len(ids):,} object records · {descriptor['length']:,} bytes."
        if aliases:description+=f" Runtime comparison with {aliases} shows the {status}."
        if "initial" in match:tabs.append(("Runtime differences",variant_tab(match)))
        if num==4:
            blocks=[("dragPlane",5051,5505),("dragHeight",5629,5977),("seed",6232,6897),("dragFree",7192,7981),
                    ("manualHinge",8511,9260),("steps",9264,9482)]
            description+=" Build gestures enter this controller at the beginning. Six ranges can also be run in isolation."
            tabs.append(("Ported blocks","\n".join(f"{start:05}–{stop-1:05}   {role}"for role,start,stop in blocks)))
        elif num in HOST_NOTES:
            match["note"]=HOST_NOTES[num]
            description+=" "+match["note"]
        elif not aliases:description+=" No complete matching instruction stream in the browser library."
        uid=db.add(SCL,key,name,key[:3],description,f"../scl/{key}.scl",tabs,
            aliases+" "+" ".join(sorted(set(a for a,b in ids))))
        if "template" in match:
            db.link(uid,identifier(SCL,match["template"]),"Shared script","Object variants")
        db.items[uid]['offsets']=[offsets[0],*(b-a for a,b in zip(offsets,offsets[1:]))]
        for opcode in sorted(opcodes):
            target=db.operations.get(opcode)
            if not target:continue
            if target.startswith(CAD+"/"):db.link(uid,target,"CAD callbacks","Game scripts")
            elif opcode>=1024:db.link(uid,target,"Viewer extensions","Game scripts")
            else:db.link(uid,target,"Interpreter","Scripts")
        objects=index["objects"]
        targets={}
        for ref in sorted(references):
            resolved={objects[asset].get(str(ref)) or objects["start"].get(str(ref)) for asset,_ in ids}
            if ref and None not in resolved and len(resolved)==1:
                dest=identifier(SCL,resolved.pop())
                targets[ref]=dest
                db.link(uid,dest,"Object references","Referenced by")
        db.pages[SCL][uid]["objects"]=targets
        refs+=sum(c==239 and v in targets for _,c,v in program["code"])
        files=set(MANUAL_PROGRAMS.get(num,"").split())
        for alias in db.matches[key]["names"]:
            for group,targets in PROGRAM_MODULES.items():
                if alias in group.split():files.update(targets.split())
            if alias[:3].isdigit():
                files.add("chassis" if "cysize" in [ops[str(n)]["name"]for n in opcodes] else "mechanism")
        for f in sorted(files):
            db.link(uid,identifier(PORT,f),"Related port code","Game scripts")
    db.counts.update(scripts=len(sites),instances=sum(map(len,sites.values())),runtime=len(runtime["programs"]),
                     sclInstructions=operations,sclStatements=labels,sclBranches=branches,sclLinked=bound,
                     sclMethods=len(db.operations),sclObjects=refs)


def main():
    db=Sources()
    vb_sources(db)
    vb_forms(db)
    vb_variables(db)
    if (ROOT/"juggler/decompiled/control-flow.json").exists():
        vb_sources(db,True)
    native_sources(db)
    from source_plugins import index_plugins
    index_plugins(db,ROOT,decompile.modules)
    link_extensions(db)
    link_controls(db)
    scl_sources(db)
    port_sources(db)
    from source_keyboard import index_keyboard
    index_keyboard(db,ROOT,script_listing)
    from source_members import index_members
    index_members(db,ROOT)
    from source_resources import index_resources
    index_resources(db, ROOT)
    from source_lessons import index_lessons
    index_lessons(db)
    cross_port(db)
    db.save(DECODED/"index.html")


if __name__=="__main__":main()
