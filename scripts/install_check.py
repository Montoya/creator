"""Compare a clean full Creator installation with the Mac importer, without executing either copy."""
import argparse
from pathlib import Path
import json
from zipfile import ZipFile

# InstallShield can retain a newer system version of these components.
SHARED={"comcat.dll","msvcrt.dll","oleaut32.dll","olepro32.dll","stdole2.tlb"}

def verify(installation, imported=Path("analysis/game")):
    with ZipFile(installation) as archive:
        index={entry.filename.replace("\\","/").casefold():entry for entry in archive.infolist() if not entry.is_dir()}
        starts=[k[:-len("creator.exe")] for k in index if k.endswith("/creator.exe")]
        if len(starts)!=1:
            raise ValueError("Expected a full install archive containing one game directory with Creator.exe")
        prefix=starts[0]
        # A BoxedWine Save Overlay puts C: under home/username/.wine/drive_c/.
        roots=[k[:-len("creator.ini")] for k in index if k.endswith("/windows/creator.ini")]
        if len(roots)!=1:raise ValueError("Include the Windows folder with the install")
        win=roots[0]
        files=json.loads((imported.parent/"installed.json").read_text())
        summary={"matched":0,"bytes":0,"shared":[],"differences":[]}
        def check(source, key):
            entry=index.get(key)
            path=imported/source
            if entry is None:reason="missing in installation"
            elif not path.is_file():reason="missing in extraction"
            elif entry.file_size!=path.stat().st_size or archive.read(entry)!=path.read_bytes():
                reason="different content"
            else:
                summary["matched"]+=1
                summary["bytes"]+=entry.file_size
                return
            summary["differences"].append([source,reason])
        for name in files:
            if name in SHARED:
                summary["shared"].append(name)
                continue
            paths=[prefix+name,win+name,win+"system32/"+name,win+"system/"+name]
            check(name,next((p for p in paths if p in index),paths[0]))
        # Setup writes a second copy under the active configuration name.
        check("3d control/s3d_dflt.cfg",prefix+"3d control/s3d.cfg")
        return summary

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("zipfile",type=Path,help="BoxedWine Save Overlay ZIP after a full install, before first launch")
    args=p.parse_args()
    result=verify(args.zipfile)
    print(f'{result["matched"]} identical files including the active 3D configuration, {result["bytes"]:,} bytes')
    print("Version-dependent system components excluded:",", ".join(sorted(result["shared"])))
    for file,reason in result["differences"]: print(file,reason)
    if result["differences"]: raise SystemExit(1)
