"""Make a private local Mac copy from a completed Creator web build."""
import argparse
import re
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

from serve import FORMATS

ROOT = Path(__file__).resolve().parents[1]
FOLDER = "Creator Web"
LAUNCHER = "Play Creator.command"
# Keep only the Vite chunks reachable from this index. An in-place update
# can leave old chunks in dist/assets for tabs that are still running.
CHUNK = re.compile(r"""['"](?:\./)?(?:assets/)?([\w.-]+-[\w-]{8}\.(?:js|css))['"]""")


def license_files():
    return {
        "Licenses/Creator-License.txt": ROOT / "analysis/Creator-License.txt",
        "Licenses/Three.txt": ROOT / "node_modules/three/LICENSE",
        "Licenses/fflate.txt": ROOT / "scripts/fflate-LICENSE.txt",
    }


def game_files(build):
    for name in ("index.html", "art/library.bin", "art/native.bin"):
        if not (build / name).is_file():
            raise SystemExit(f"Missing {build / name}. Import your disc and build the game first.")
    files = {
        LAUNCHER: ROOT / LAUNCHER,
        "Start Here.txt": ROOT / "scripts/start-here.txt",
        "scripts/serve.py": ROOT / "scripts/serve.py",
        **license_files(),
    }
    chunks = ["index.html"]
    while chunks:
        name = chunks.pop()
        key = "dist/" + name
        if key in files:
            continue
        source = build / name
        files[key] = source
        refs = CHUNK.findall(source.read_text(encoding="utf8"))
        if name == "index.html" and not any(r.endswith(".js") for r in refs):
            raise SystemExit("Expected a Vite production build with a JavaScript entry point.")
        chunks.extend("assets/" + r for r in refs)
    for source in (build / "art").rglob("*"):
        relative = source.relative_to(build)
        if any(s.startswith(".") for s in relative.parts):
            continue
        if source.suffix in FORMATS and source.is_file():
            files["dist/" + relative.as_posix()] = source
    for name, source in files.items():
        base = build if name.startswith("dist/") else ROOT
        if not source.is_file() or not source.resolve().is_relative_to(base):
            raise SystemExit(f"Missing or outside the game folder: {source}")
    return files


def package(build, output):
    if output.suffix.lower() != ".zip" or output.is_relative_to(build):
        raise SystemExit("Choose a ZIP file outside the build folder.")
    files = game_files(build)
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output.parent) as work:
        archive = Path(work) / output.name
        with ZipFile(archive, "w") as z:
            for name, source in sorted(files.items()):
                # Stable timestamps, no Finder metadata or local paths.
                info = ZipInfo(FOLDER + "/" + name)
                info.create_system = 3
                info.external_attr = (0o100755 if name == LAUNCHER else 0o100644) << 16
                z.writestr(info, source.read_bytes(), compress_type=ZIP_DEFLATED)
        with ZipFile(archive) as z:
            broken = z.testzip()
            if broken:
                raise SystemExit(f"Archive integrity check failed for {broken}")
            if not (z.getinfo(FOLDER + "/" + LAUNCHER).external_attr >> 16) & 0o100:
                raise SystemExit("Launcher lost its executable permission.")
        archive.replace(output)
    print(f"Verified {len(files)} files, {output.stat().st_size:,} bytes in {output}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build", type=Path, default=ROOT / "dist")
    parser.add_argument("--output", type=Path, default=ROOT / "analysis/Creator Web.zip")
    args = parser.parse_args()
    package(args.build.resolve(), args.output.resolve())
