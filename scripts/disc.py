"""Unpack the provided ISO and its InstallShield data without executing Windows code."""
from pathlib import Path
import re, sys, pycdlib
from cab import unpack

def extract(root, out):
    files = []
    disc = pycdlib.PyCdlib()
    disc.open(str(root))
    try:
        kind = "joliet_path" if disc.has_joliet() else "iso_path"
        for folder, dirs, names in disc.walk(**{kind: "/"}):
            for leaf in names:
                path = folder.rstrip("/") + "/" + leaf
                name = re.sub(r";\d+$", "", path).lower().lstrip("/")
                if ".." in name.split("/") or "\\" in name or not name:
                    raise ValueError(path)
                dest = out / name
                if not dest.resolve().is_relative_to(out.resolve()):
                    raise ValueError(dest)
                dest.parent.mkdir(parents=True, exist_ok=True)
                disc.get_file_from_iso(str(dest), **{kind: path})
                files.append(name)
    finally:
        disc.close()
    Path("analysis/disc-files.txt").write_text("\n".join(sorted(files)))
    print("Extracted",len(files),"disc files")
    return unpack(out/'creator/data1.cab')

if __name__=='__main__':
    extract(Path(sys.argv[1] if len(sys.argv)>1 else "Creator.iso"),Path("analysis/disc"))
