"""Optional native decompilation after importing Creator.iso.

Use Ghidra's headless analyzer on local PE files. The game and the normal
importer are independent of Java. No extracted Windows code is executed.
"""
import argparse
import base64
from collections import Counter
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

from native_symbols import labels
import vrt

modules = {
    "legocad.dll":"Construction, collisions, selection, undo and Play groups",
    "creator.exe":"Visual Basic application and form handlers",
    "ss3dlego.exe":"Superscape viewer, object scripts and scene graph",
    "grmix.dev":"Graphics driver, software rasterizer and Direct3D",
    "ss3dlego.ocx":"Viewer host and Visual Basic communication",
    "legocontrols.ocx":"Creator interface controls",
    "tegods.ocx":"Sound control",
    "dsound.dev":"DirectSound driver",
    "vis.dev":"Display and input device",
    "visimg.dll":"Bitmap and image conversion",
    "juggler.exe":"Opening animation",
    "mciwndx.ocx":"Opening film control and MCI window",
    "sclaudio.ax":"Media audio filter",
    "sclvideo.ax":"Media video filter",
    "dshow.dev":"Movie playback",
    "entity.dll":"Viewer entity support",
    "wwwlinkw.dll":"Script events and browser commands",
    "ss3dnp.dll":"Viewer browser interface",
    "demo32.exe":"Wizard Trainer player",
    "ds32.dll":"Trainer support",
}
control="3d control"
base=Path("analysis")
output=base/"decompiled/native"
script_path=Path(__file__).resolve().with_name("ghidra")


def source(name):
    if name=="legocad.dll":
        return "content/world/creator.vrt / DLL"
    folder="tutorial" if name in ("ds32.dll","demo32.exe") else control if name in (
        "ss3dlego.exe","ss3dlego.ocx","grmix.dev","dsound.dev","dshow.dev","vis.dev","visimg.dll","entity.dll","wwwlinkw.dll","ss3dnp.dll"
    ) else ""
    return str(Path(folder)/name)


def extract(name,folder):
    if name=="legocad.dll":
        data=vrt.section(vrt.read(base/"game/content/world/creator.vrt"),"DLL")
        path=folder/name
        path.write_bytes(data)
    else:
        path=base/"game"/source(name)
        data=path.read_bytes()
    if data[:2]!=b"MZ":raise ValueError(f"{name} is not a Windows executable")
    return path.resolve(),hashlib.sha256(data).hexdigest()


def symbols(name,path,folder):
    entries=labels(name,path)
    lines=[]
    for address,info in sorted(entries.items()):
        lines.append(f"{address:08x}\t{info['name']}\t{info['signature']}\n")
    (folder/(name+".names")).write_text("".join(lines))
    return entries


def text(encoded):
    return base64.b64decode(encoded,validate=True).decode("utf-8")


def publish(name,folder,digest,symbols):
    rows=(folder/(name+".tsv")).read_text().splitlines()
    if len(rows)<3 or rows[0].lower()!=f"image\t{name}\t{digest}":
        raise ValueError(f"Decompilation does not match the local copy of {name}")
    if rows[-1]!=f"complete\t{len(rows)-2}":
        raise ValueError(f"Incomplete decompilation of {name}")
    functions={}
    assembly=[]
    total=0
    no_body=[]
    lines=[
        f"/* {name} | {modules[name]}",
        " * Recovered x86 pseudocode. Types, helper names and control flow are inferred.",
        " * Address labels refer to the original Windows image. Argument and return",
        " * recovery can be incomplete, particularly for indirect calls and VB5.",
        " * Compare critical behavior with the assembly and the native tests.",
        " */","",
    ]
    for row in rows[1:-1]:
        address,fn,size,thunk,targets,code,warning,instructions=row.split("\t")
        address=int(address,16)
        if address in functions:raise ValueError(f"duplicate entry {address:x}")
        info=dict(symbols.get(address,{}))
        info.setdefault("origin","analyzer")
        info.pop("signature",None)
        if "name" in info and info["name"]!=fn:
            info["label"]=info["name"]
        info.update(name=fn,bytes=int(size),calls=targets.split(",")if targets else [],thunk=thunk=="1")
        # The PE import trampoline often decompiles into a recursive
        # expression with the name of the function it jumps to.
        c="" if info["thunk"] else text(code)
        if warning and not info["thunk"]:info["warning"]=text(warning)
        asm=text(instructions)
        if asm:
            info["asmLine"]=len(assembly)+1
            assembly.extend(asm.splitlines())
            info["asmLast"]=len(assembly)
            assembly.append("")
        title=fn.replace("*/","* /").replace("\n"," ")
        lines.append(f"/* {address:08x}  {title}  ({info['origin']}) */")
        info["line"]=len(lines)+1
        if c:
            lines.extend(c.splitlines())
            total+=1
        else:
            if not info["thunk"]:no_body.append(f"{address:08x}")
            lines.append("/* Forwarding thunk. See assembly. */"if info["thunk"]else"/* No pseudocode recovered */")
        info["last"]=len(lines)
        if "WARNING:" in c:info["warnings"]=c.count("WARNING:")
        lines.append("")
        functions[address]=info
    missing=[f"{k:08x}" for k,info in symbols.items() if info["signature"]!="data" and k not in functions]
    report={
        "module":name,"description":modules[name],"source":source(name),"sha256":digest,
        "entries":len(functions),"decompiled":total,"missing":missing,
        "thunks":sum(f["thunk"] for f in functions.values()),
        "noBody":no_body,
        "origins":dict(Counter(s["origin"] for s in functions.values())),
        "globals":{f"{i:08x}":v["name"] for i,v in symbols.items()if v["signature"]=="data"},
        "functions":{f"{i:08x}":v for i,v in functions.items()},
    }
    path=output/(name+".c")
    path.write_text("\n".join(lines),encoding="utf-8")
    path.with_suffix(".asm").write_text("\n".join(assembly),encoding="utf-8")
    path.with_suffix(".json").write_text(json.dumps(report,indent=1))
    print(name,total,"bodies,",len(functions),"entries,",len(missing),"unresolved supplied addresses",flush=True)
    if not total:raise RuntimeError(f"Could not decompile {name}")


def analyze(folder,names,analyzer,project,mode):
    folder=folder.resolve()
    metadata={}
    files=[]
    for name in names:
        path,digest=extract(name,folder)
        mapping=symbols(name,path,folder)
        metadata[name]=(digest,mapping)
        files.append(str(path))
    if mode!="publish":
        common=[str(analyzer),str(folder),project]
        if mode=="import":
            if (folder/(project+".gpr")).exists():
                raise ValueError("Project already exists. Use --reprocess or choose a new directory.")
            args=["-import",*files,"-preScript","CreatorDecompile.java",str(folder)]
        else:
            args=["-process",*([names[0]] if len(names)==1 else []),"-noanalysis"]
        args.extend(["-scriptPath",str(script_path),"-postScript","CreatorDecompile.java",str(folder),"export",*names,
            "-max-cpu","3","-analysisTimeoutPerFile","600"])
        print("Analyzing",len(names),"modules locally. See",folder/"analyze.log",flush=True)
        with (folder/"analyze.log").open("w") as log:
            result=subprocess.run(common+args,stdout=log,stderr=subprocess.STDOUT)
        if result.returncode:
            print((folder/"analyze.log").read_text(errors="replace")[-1800:])
            result.check_returncode()
    output.mkdir(parents=True,exist_ok=True)
    incomplete=[]
    for name in names:
        if (folder/(name+".tsv")).exists():publish(name,folder,*metadata[name])
        else:incomplete.append(name)
    if incomplete:raise RuntimeError("No decompiler output for "+", ".join(incomplete))


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modules",nargs="*",metavar="MODULE",help="Defaults to all game modules")
    parser.add_argument("--ghidra",default=os.getenv("GHIDRA_HOME"),type=Path,help="Unpacked Ghidra folder")
    parser.add_argument("--work",type=Path,help="Keep the local Ghidra project and intermediate files here")
    modes=parser.add_mutually_exclusive_group()
    modes.add_argument("--reprocess",action="store_true",help="Update decompilation of a kept project")
    modes.add_argument("--publish",action="store_true",help="Format a kept export without launching Ghidra")
    args=parser.parse_args()
    names=args.modules or list(modules)
    for key in names:
        if key not in modules:parser.error("Unknown module "+key)
    analyzer=(args.ghidra/"support/analyzeHeadless")if args.ghidra else shutil.which("analyzeHeadless")
    if not args.publish and (not analyzer or not Path(analyzer).is_file()):parser.error("Set --ghidra or GHIDRA_HOME")
    mode="publish"if args.publish else "reprocess"if args.reprocess else "import"
    if args.work:
        args.work.mkdir(parents=True,exist_ok=True)
        analyze(args.work,names,analyzer,"Creator",mode)
    elif mode!="import":parser.error("A saved --work directory is required")
    else:
        with tempfile.TemporaryDirectory(prefix="creator-")as path:
            analyze(Path(path),names,analyzer,"Creator",mode)


if __name__=="__main__":main()
