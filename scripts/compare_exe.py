"""Compare a second Creator.exe with the CD without running either program."""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

from vbsource_check import check


def compare(source, root):
    reference = Path("analysis")
    game = reference / "game"
    if not (game / "creator.exe").is_file() or not (reference / "decompiled/control-flow.json").exists():
        raise SystemExit("Import the CD with scripts/import_game.py first.")
    local = root / "analysis"
    local_game = local / "game"
    local_game.mkdir(parents=True)
    # Use the same registration and type information as the CD extraction.
    for pattern in ("*.ocx", "*.dll", "3d control/ss3dlego.ocx", "juggler.exe", "ctxlego.hlp"):
        for path in game.glob(pattern):
            target = local_game / path.relative_to(game)
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(path, target)
    shutil.copyfile(source, local_game / "creator.exe")
    extract = Path(__file__).resolve().with_name("extract.py")
    subprocess.run([sys.executable, str(extract)], cwd=root, check=True)
    check(local)

    differences = []

    def identical(path, other):
        if not other.is_file() or path.read_bytes() != other.read_bytes():
            differences.append(str(path.relative_to(root)))

    for name in ("procedures.json", "operations.json", "forms.json", "dispatch.json",
                 "references.json", "layouts.json", "images.json", "decompiled/control-flow.json", "decompiled/globals.json",
                 "decompiled/form-bindings.json", "decompiled/members.json"):
        identical(local / name, reference / name)
    for name in ("sounds.json", "timers.json"):
        identical(root / "public/art" / name, Path("public/art") / name)
    procedures = json.loads((local / "procedures.json").read_bytes())
    for method in procedures:
        name = "assembly/" + method + ".asm"
        identical(local / name, reference / name)
    docs = sorted((local / "decompiled").glob("*.vb.txt"))
    for doc in docs:
        identical(doc, reference / "decompiled" / doc.name)
    images = sorted((root / "public/art").glob("*.png"))
    for path in images:
        identical(path, Path("public/art") / path.name)

    match = source.read_bytes() == (game / "creator.exe").read_bytes()
    print("Executable files", "are identical" if match else "differ")
    if differences:
        raise SystemExit("Differences in recovered files:\n" + "\n".join(sorted(differences)))
    print(f"{len(procedures)} procedure listings, {len(docs)} VB5 files, the control-flow graph "
          f"and {len(images)} exported pictures match the CD import.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("executable", type=Path)
    args = parser.parse_args()
    with TemporaryDirectory(prefix="creator-compare-") as folder:
        compare(args.executable, Path(folder))
