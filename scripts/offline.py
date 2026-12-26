"""Build the Finder HTML edition using only the imported browser assets."""
from base64 import b64decode, b64encode
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

from package_game import ROOT, license_files
from serve import FORMATS

NAME = "Creator Offline"
START = "Play Creator.html"
ART = ROOT / "public/art"
# These are used as file URLs by CSS, the icon, the confirmation form
# and the browser's cursor system. Other PNGs are read by the canvas.
PICTURES = {
    "creator-icon", "ALERTBOX", "BUT_1024_NO", "BUT_1024_OK_OFF", "catalog",
    "wand", "target274", "target275", "target277", "brick-cursor",
}


def assets():
    for path in sorted(ART.rglob("*")):
        item = path.relative_to(ART)
        if not path.is_file() or any(part.startswith(".") for part in item.parts):
            continue
        if path.suffix in FORMATS:
            if not path.resolve().is_relative_to(ART.resolve()):
                raise ValueError(f"File outside the browser assets: {path}")
            yield "art/" + item.as_posix(), path


def make_page(code, images, files, font):
    markup = (ROOT / "index.html").read_text()
    style = (ROOT / "src/game.css").read_text().replace("'/art/", "'./art/")
    style = style.replace("./art/horatiom.ttf", "data:font/ttf;base64," + font)
    table = json.dumps(dict(images=images, files=files), separators=(",", ":")).replace("<", r"\u003c")
    module = f'<script id="creator-data" type="application/json">{table}</script>\n  <script type="module">{code}</script>'
    for old, new in (
        ('<link rel="stylesheet" href="./src/game.css">', f'<style>{style}</style>'),
        ('<script type="module" src="./main.js"></script>', module),
    ):
        if markup.count(old) != 1:
            raise ValueError(f"Expected one {old}")
        markup = markup.replace(old, new)
    return markup.encode()


def verify_payloads(archive):
    """Verify every decoded file against the import, including unused speech."""
    text = archive.read(f"{NAME}/{START}").decode()
    marker = '<script id="creator-data" type="application/json">'
    table = json.loads(text.split(marker, 1)[1].split("</script>", 1)[0])
    files, images = table["files"], table["images"]
    count = 0
    for path, source in assets():
        key = "./" + path
        if key in images:
            data = b64decode(images.pop(key), validate=True)
        elif key in files:
            script = archive.read(NAME + "/" + files.pop(key)[2:])
            prefix = b'document.currentScript.payload="'
            if not script.startswith(prefix) or not script.endswith(b'"\n'):
                raise ValueError(f"Bad container for {path}")
            data = b64decode(script[len(prefix):-2], validate=True)
        elif path == "art/horatiom.ttf":
            encoded = text.split("data:font/ttf;base64,", 1)[1].split("'", 1)[0]
            data = b64decode(encoded, validate=True)
        else:
            data = archive.read(NAME + "/" + path)
        if data != source.read_bytes():
            raise ValueError(f"Decoded bytes changed for {path}")
        count += 1
    if files or images:
        raise ValueError("Unexpected media in archive")
    print(f"Verified all {count:,} offline resources against the imported data")


def build():
    target = ROOT / "analysis" / (NAME + ".zip")
    target.parent.mkdir(exist_ok=True)
    with TemporaryDirectory(dir=target.parent) as tmp:
        js = Path(tmp) / "game.js"
        subprocess.run(["node", "scripts/offline-build.mjs", str(js)], cwd=ROOT, check=True)
        temp = Path(tmp) / target.name
        with ZipFile(temp, "w") as archive:
            def add(file, data):
                info = ZipInfo(NAME + "/" + file)
                info.create_system = 3
                info.external_attr = 0o100644 << 16
                archive.writestr(info, data, compress_type=ZIP_DEFLATED)

            add("Start Here.txt", (ROOT / "scripts/offline-guide.txt").read_bytes())
            for file, path in license_files().items():
                add(file, path.read_bytes())
            files, images = {}, {}
            font = ""
            for key, path in assets():
                data = path.read_bytes()
                if key == "art/horatiom.ttf":
                    font = b64encode(data).decode()
                elif path.suffix == ".png":
                    if key == f"art/{path.stem}.png" and path.stem in PICTURES:
                        add(key, data)
                    else:
                        images["./" + key] = b64encode(data).decode()
                elif path.suffix == ".pdf":
                    add(key, data)
                else:
                    file = f"art/data/{len(files):04d}.js"
                    files["./" + key] = "./" + file
                    add(file, b'document.currentScript.payload="' + b64encode(data) + b'"\n')
            if not font or not all("./art/" + key in files for key in ("library.bin", "native.bin", "trainer/ident.film")):
                raise ValueError("Import the game, font and trainer from the CD before packaging.")
            add(START, make_page(js.read_text(), images, files, font))
        with ZipFile(temp) as archive:
            fault = archive.testzip()
            if fault:
                raise ValueError(f"Corrupt offline archive member: {fault}")
            verify_payloads(archive)
        temp.replace(target)
    print(f"Packed {len(images)} images and {len(files)} on-demand files in {target} ({target.stat().st_size:,} bytes)")


if __name__ == "__main__":
    build()
