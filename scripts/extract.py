from pathlib import Path
from PIL import Image
import pefile, io, json, re, sys
import vb5,activex,forms as designer,vbevents,layout,helpfile,vbflow,vb_bindings

path = Path(sys.argv[1] if len(sys.argv) > 1 else "analysis/game/creator.exe")
pe = pefile.PE(str(path))
art = Path("public/art")
out = Path("analysis")
for folder in (art, out):
    folder.mkdir(exist_ok=True, parents=True)
from windows_pictures import wizard_frames,sound_panel,path_buttons,navigation_images
images = {}
for group in pe.DIRECTORY_ENTRY_RESOURCE.entries:
    if group.id != 2:
        continue
    for entry in group.directory.entries:
        name = str(entry.name or entry.id)
        assert re.fullmatch(r"[\w ._-]+", name)
        item = entry.directory.entries[0].data.struct
        data = pe.get_data(item.OffsetToData, item.Size)
        im = Image.open(io.BytesIO(data), formats=["DIB"]).convert("RGB")
        if re.fullmatch(r"NAV_\d+_(BALL|XHAIR)", name):
            im.info["transparency"] = im.getpixel((0,0))
        im.save(art / (name + ".png"))
        images[name] = im
wizard_frames(art)
navigation_images(art)
json.dump(
    {k: v.size for k, v in images.items()}, open(out / "images.json", "w"), indent=1
)
base = pe.OPTIONAL_HEADER.ImageBase


def read(addr, n):
    return pe.get_data(addr - base, n)


import capstone

decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
forms=vb5.methods(pe, "frm")
project=designer.Project(pe)
project.export(out)
assert forms.keys()==project.forms.keys()
vb5.form_pictures(pe,art)
sound_panel(art)
ocx=path.with_name("legocontrols.ocx")
if ocx.exists():
    json.dump(vb5.sliders(ocx,art,out), open(out/"sliders.json","w"),indent=2)
json.dump(forms, open(out / "forms.json", "w"), indent=2)
# Recover native VB array initializers and the serialized timer intervals.
timers = {"hotspots":vb5.icons(pe,art)}
if (path.parent/'ctxlego.hlp').is_file():
    timers['help']=helpfile.contexts(path.parent/'ctxlego.hlp')
# Native VB resource IDs used by frmExit for unsaved changes, import,
# erase world and erase model. A PE string block contains 16 UTF-16 strings.
messages={}
for group in pe.DIRECTORY_ENTRY_RESOURCE.entries:
    if group.id!=6:continue
    for entry in group.directory.entries:
        item=entry.directory.entries[0].data.struct
        block=pe.get_data(item.OffsetToData,item.Size)
        pos=0
        for i in range(16):
            length=int.from_bytes(block[pos:pos+2],"little")*2
            pos+=2
            if length:messages[16*(entry.id-1)+i]=block[pos:pos+length].decode("utf-16le")
            pos+=length
assert all(key in messages for key in (109,112,113))
timers["messages"]=messages
timers["instruments"]=vb5.instruments(pe,art)
intro=path.with_name("juggler.exe")
if intro.exists():
    objects,timers["JUGGLER"]=vb5.juggler(intro,art,out)
    json.dump(objects, open(out/"juggler.json","w"),indent=2)
assembly = out / "assembly"
assembly.mkdir(exist_ok=True)
imports=vb5.imports(pe,path.parent)
controls=activex.read_controls(path.parent,out)
if intro.exists():
    import opening
    opening.recover(intro,out,objects,controls)
procedures={form+'.'+method:addr for form,desc in forms.items() for method,addr in desc["methods"].items()}
procedures.update(vb5.extra_procedures(pe,forms))
(out/'procedures.json').write_text(json.dumps(procedures,indent=2))
addresses=sorted(int(a,16) for a in procedures.values())
for label,addr in procedures.items():
        form,method=label.split('.')
        start = int(addr, 16)
        # File alignment leaves padding and possibly unrelated data
        # after the last procedure. Use the PE section's virtual end
        # when no later method in the same section bounds the listing.
        section = pe.get_section_by_rva(start - base)
        limit = base + section.VirtualAddress + (section.Misc_VirtualSize or section.SizeOfRawData)
        end = min(next((v for v in addresses if v > start), limit), limit)
        code = vbflow.listing(decoder,read(start,min(65536,end-start)),start)
        with (assembly / f"{form}.{method}.asm").open("w") as f:
            for pc, size, op, args in code:
                symbol = (
                    imports.get(args[11:-1], "")
                    if args.startswith("dword ptr [")
                    else ""
                )
                print(f"{pc:08x}  {op} {args} {symbol}", file=f)
        if form=="frmWiz" and method=="wizardtimer_Timer":
            timers["WIZARD"]=vb5.wizard(code)
        if form not in ("frmButsEd","frmWalker","frmViz") or not method.endswith("_Timer"):
            continue
        timer = method[:-6]
        control=next((c for c in project.forms[form] if c['name'].lower()==timer.lower()),None)
        frames=activex.timer_frames(assembly/(label+'.asm'),imports) if form=='frmButsEd' else []
        if form=='frmButsEd':assert frames
        if control and control.get("ms"):
            timers[timer[4:].upper()] = {
                "ms": control["ms"],
                "frames": frames,
            }
print(len(images), "bitmaps,", len(forms), "forms,", len(addresses), "native procedures")
# Resolve length-prefixed VB string literals referenced by the native code.
literals=vb5.literals(path,pe)
refs = {}
for label in procedures:
    file=assembly/(label+'.asm')
    lines = file.read_text().splitlines()
    strings = {}
    for line in lines:
        for key in re.findall(r"\b0x[0-9a-f]+", line):
            if key in literals:
                strings[line[:8]] = literals[key]
    refs[file.stem] = strings
json.dump(refs, open(out / "references.json", "w"), indent=2, sort_keys=True)
messages["import"]=refs["frmViz.Viz_MouseEnter"]["005ccc77"]
events=activex.dispatch(controls,procedures,literals,out)
if events:activex.toolbar(timers,events)
# Match WAV assignments in CreateSounds to the globals used by click handlers.
sounds = {}
source = "frmButsounds.CreateSounds"
wav = None
for line in (assembly / (source + ".asm")).read_text().splitlines():
    if line[:8] in refs[source]:
        wav = refs[source][line[:8]].split("\\")[-1]
    match = re.search(r"mov ecx, (0x5e[0-9a-f]{4})", line)
    if match and wav:
        sounds[match[1]] = wav
        wav = None
actions = {}
for key in refs:
    code = (assembly / (key + ".asm")).read_text()
    if '0x6fc]' not in code and not key.endswith(("_Click", "_MouseDown", "_MouseUp")):
        continue
    clips = [
        sounds[a]
        for a in re.findall(r"mov edx, (0x5e[0-9a-f]{4})", code)
        if a in sounds
    ]
    if clips:
        actions[key] = clips
json.dump(actions, open(art / "sounds.json", "w"), indent=2)
lifted=vbevents.export(project,path.parent,out,procedures,imports,literals,refs,events or {},actions,timers,controls,images)
vb_bindings.export(project,forms,out)
timers['controls']=layout.layouts(project,out,lifted,images)
timers['version']={item['key']:item['caption'] for item in project.forms['frmPDAEditmain']
                   if item.get('parent')=='legomedia' and item['type']=='Label'}
assert set(timers['version'])=={'Label1(1)','Label1(4)','Label1(5)'}
path_buttons(art,timers['controls'])
# VB has the bitmap header before it displays a form. Include the exact
# dimensions so a browser can lay out the buttons before picture decoding.
timers['bitmapSizes'] = {name: image.size for name, image in images.items()}
json.dump(timers, open(art / "timers.json", "w"),separators=(',',':'))
print(len(actions), "sound handlers")
if not (art / "available.json").exists():
    (art / "available.json").write_text("[]")

# Lift the common control flow from six native click routines. Leave the
# untyped globals and unresolved COM operations visible instead of guessing.
with (out / "frmButsEd.partial.bas").open("w") as vb:
    print(
        "' Partial reconstruction. VB runtime cleanup and error paths omitted.", file=vb
    )
    for tool in ("select", "rotate", "copy", "undo", "redo", "bin"):
        method = f"but_{tool}_Click"
        key = "frmButsEd." + method
        code = (assembly / (key + ".asm")).read_text()
        assert all(
            token in code
            for token in (
                "0x5e017c",
                "__vbaVarTstEq",
                "0x5b0550",
                "0x5abb80",
                "__vbaStrI2",
                " + 0x74]",
                " + 0x5c]",
            )
        )
        topic = next(v for v in refs[key].values() if v.isdigit())
        print(
            f"\nPrivate Sub {method}() ' {forms['frmButsEd']['methods'][method]}",
            file=vb,
        )
        print(
            f'    If global_5E017C = 1 Then\n        sub_5B0550 "{topic}"\n        Exit Sub\n    End If',
            file=vb,
        )
        ops = {
            "call 0x5abb80": "sub_5ABB80",
            "mov word ptr [0x5e0072]": "global_5E0072 = 0",
            " + 0x6fc]": f"frmButsounds.Play soundHandle  ' {actions[key][0]}",
        }
        writes=[e for e in lifted[key] if e['op']=='write']
        assert [e['value']for e in writes[:2]]==['0',-1]
        for e in writes:ops[e['pc']]=vbevents.operation(e).removeprefix('frmButsEd.')
        for line in code.splitlines():
            for marker, statement in ops.items():
                if marker in line:
                    print("    " + statement, file=vb)
        print("End Sub", file=vb)
