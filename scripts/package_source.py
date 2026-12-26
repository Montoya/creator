"""Export the editable project, recovered listings and a compact local viewer."""
import base64
import gzip
import json
import posixpath
import re
from io import BytesIO
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.parse import unquote, urlsplit
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from desktop_gallery import ENGINES, gallery_html
from desktop_pixels import controls_only, sample
from package_game import LAUNCHER, ROOT, license_files

FOLDER = "Creator Source"
ANALYSIS = ROOT / "analysis"
READER = ANALYSIS / "decompiled"
OUTPUT = ANALYSIS / (FOLDER + ".zip")


def embedded(name, tag):
    page = (READER / name).read_text()
    return json.loads(page.split(f'id="{tag}">', 1)[1].split("</script>", 1)[0])


def read(path):
    if path.is_symlink() or not path.resolve().is_relative_to(ROOT):
        raise ValueError(f"Unexpected source path {path}")
    return path.read_bytes()


def sample_saves(files):
    # Keep just the sample worlds and the matching saves used by the tests.
    # Never distribute the rest of the guest disk or registry.
    for name in ("native-start.lca", "native-start.bmp", "native-model-world.lca",
                 "native-model-world.bmp", "w.zip", "m.zip"):
        key = "analysis/windows/saves/" + name
        files[key] = read(ROOT / key)
    scenes = [f"analysis/frames/{name}-800/scene.zip"
              for name in ("cabinets", "painted", "springs")]
    # Include one of each entry. The 30 further quarter-turn variations
    # can be rebuilt from the same library with --prepare-displays.
    scenes.extend(f"analysis/frames/display-800/display{i}.zip" for i in range(10))
    for scene in scenes:
        files[scene] = read(ROOT / scene)
        with ZipFile(BytesIO(files[scene])) as src:
            check_pair(src.namelist(), "w", scene)
            if src.testzip():
                raise ValueError(f"Damaged Creator save in {scene}")

    for guest, cards in (("cupboardview", {"myworlds": 1}),
                         ("painted", {"myworlds": 1, "mymodels": 1}),
                         ("springangles", {"myworlds": 2}),
                         ("display2", {"myworlds": 1})):
        key = f"analysis/windows/{guest}-overlay.zip"
        content = BytesIO()
        with ZipFile(BytesIO(read(ROOT / key))) as src, ZipFile(content, "w") as dst:
            for shelf, count in cards.items():
                names = sorted(k for k in src.namelist()
                               if re.search(rf"/Content/{shelf}/[mw]\d{{14}}\.(LCA|BMP)$", k, re.I))
                if len(names) != count * 2:
                    raise ValueError(f"Expected {count} pairs for {shelf} in {guest}")
                for idx in range(0, len(names), 2):
                    check_pair([posixpath.basename(k) for k in names[idx:idx+2]], shelf[2], key)
                for name in names:
                    info = ZipInfo(f"Creator/Content/{shelf}/" + posixpath.basename(name))
                    dst.writestr(info, src.read(name), compress_type=ZIP_DEFLATED)
        files[key] = content.getvalue()


def check_pair(names, prefix, scene):
    if len(names) == 2:
        stem = names[0][:-4].lower()
        if re.fullmatch(prefix + r"\d{14}", stem) and \
                {s.lower() for s in names} == {stem + ".bmp", stem + ".lca"}:
            return
    raise ValueError(f"Expected one Creator {prefix} save pair in {scene}")


def catalogue_references(files):
    # Retain every projected vertex. The browser test can then distinguish
    # a change to a hidden polygon from a change to its final pixel.
    folder = ANALYSIS / "cad/catalogue-return"
    if not folder.is_dir():
        return
    combined = folder / "combined.json"
    blob = read(combined)
    graph = json.loads(blob)
    groups = [node for node in graph["build"] if node[1] & 6 == 4]
    if (len(graph["playing"]), len(graph["build"]), len(groups),
            sum(len(node[4]) for node in groups)) != (578, 687, 76, 1026):
        raise ValueError("Recreate the combined scene with scripts/catalogue_combined.py")
    files[combined.relative_to(ROOT).as_posix()] = blob
    atlas = ANALYSIS / "cad/driver-sprites.bin"
    files[atlas.relative_to(ROOT).as_posix()] = read(atlas)
    for i in range(40):
        def reference(suffix):
            path = folder / f"{i}{suffix}.json"
            content = read(path)
            files[path.relative_to(ROOT).as_posix()] = content
            return json.loads(content)

        graph = reference("")
        monitors = reference("-monitors")
        frames = reference("-frames")
        settings = reference("-settings")
        approach = reference("-approach")
        if not approach or any(len(request) != 4 for request in approach):
            raise ValueError(f"Recreate the camera tests with scripts/catalogue_return.py --approach {i}")
        drivers, callbacks, samples = reference("-traffic")
        if (len(callbacks) != 3 * len(drivers) or len(samples) != (361 if drivers else 0)
                or any(len(row[1]) != len(drivers) for row in samples)):
            raise ValueError(f"Recreate the vehicle traces with scripts/catalogue_return.py --traffic {i}")
        staff, sequence, starting = reference("-ignition")
        if (staff != drivers or sequence != callbacks or len(starting) != (7 if drivers else 0)
                or (drivers and (starting[0] != samples[0] or starting[2][0] != [d[0] for d in drivers]))):
            raise ValueError(f"Recreate the startup traces with scripts/catalogue_return.py --ignition {i}")
        pilots = [driver for driver, kind in drivers if kind == 3]
        if pilots:
            landings = reference("-landings")
            if ([driver for driver, _ in landings] != pilots
                    or any(len(angles) != 90 or any(len(row) != 4 for row in angles) for _, angles in landings)):
                raise ValueError(f"Recreate the floor tests with scripts/catalogue_return.py --landings {i}")
        crew, first, start, order, frames_in_motion = reference("-handoff")
        if (crew != drivers or first != callbacks or (drivers and start != samples[0])
                or len(order) != (len(first) + 2 if drivers else 0)
                or len(frames_in_motion) != (320 if drivers else 0)
                or any(len(row) != 8 or len(row[3][1]) != len(drivers) for row in frames_in_motion)):
            raise ValueError(f"Recreate the controls with scripts/catalogue_return.py --handoff {i}")
        spatial_crew, spatial_first, initial, spatial_order, mixed = reference("-spatial")
        if (spatial_crew != drivers or spatial_first != callbacks or spatial_order != order
                or (drivers and initial[:3] != start[:3]) or len(mixed) != len(frames_in_motion)
                or any(len(row) != 8 or row[:3] != baseline[:3] or len(row[3][1]) != len(drivers)
                       for row, baseline in zip(mixed, frames_in_motion))):
            raise ValueError(f"Recreate the driver sound commands with scripts/catalogue_return.py --spatial {i}")
        walkers, setup, start_walk, walk_order, gait = reference("-walking")
        if (not walkers or any(role != 1 for _, role in walkers)
                or len(setup) != 3 * len(walkers) or len(walk_order) != len(setup) + 2
                or len(gait) != 320 or any(len(row) != 8 for row in gait)
                or any(len(frame[1]) != len(walkers) or any(len(pose) != 72 for pose in frame[1])
                       for frame in (start_walk, *(row[3] for row in gait)))):
            raise ValueError(f"Recreate the walking controls with scripts/catalogue_return.py --walking {i}")
        if not settings or any(len(row) != 4 for row in settings) or len({row[0] for row in settings}) != len(settings):
            raise ValueError(f"Recreate the saved fields with scripts/catalogue_return.py --settings {i}")
        if (not all(graph.get(k) for k in ("detail", "playing", "build"))
                or not {"previews", "selected"}.issubset(monitors)
                or len(frames) != 4
                or not all(args[:2] == [244, 182] and rows and rgb and depth
                           for args, rows, rgb, depth in frames)):
            raise ValueError(f"Recreate sample {i} with scripts/catalogue_return.py --monitors --frames")


def project():
    files = {"Start Here.txt": read(ROOT / "scripts/source-guide.txt")}
    # Keep the repository listing links in the packaged README usable offline.
    for path in (ROOT / "decompiled").rglob("*"):
        if path.is_file() and path.suffix in {".c", ".asm", ".txt", ".scl", ".json"}:
            files[path.relative_to(ROOT).as_posix()] = read(path)
    sample_saves(files)
    catalogue_references(files)
    # A small native reference lets an extracted project repeat the model
    # image tests after importing the CD, without a second Windows install.
    data = ANALYSIS / "cad/model-reload.json.gz"
    if data.is_file():
        blob = read(data)
        rows = [json.loads(row) for row in gzip.decompress(blob).splitlines()]
        if (len(rows), sum(row[2] for row in rows), sum(len(row[3]) for row in rows),
                sum(len(row[4]) for row in rows)) != (2088, 53800, 34136, 108):
            raise ValueError("Recreate the model reference with scripts/model_reload.py")
        files[data.relative_to(ROOT).as_posix()] = blob
    data = ANALYSIS / "cad/palm-reload.json"
    blob = read(data)
    palms = json.loads(blob)
    if (list(map(len, palms)) != [0, 6, 6, 6] or any(
            len(a) != 7 or len(b) != 7 or a[0] != b[0] or a[2] != b[2]
            or a[4:] != b[4:] or a == b for edits in palms for a, b in edits)):
        raise ValueError("Recreate the palm reference with scripts/model_reload.py --palm")
    files[data.relative_to(ROOT).as_posix()] = blob
    data = ANALYSIS / "cad/painted-reload.json.gz"
    if data.is_file():
        blob = read(data)
        rows = [json.loads(row) for row in gzip.decompress(blob).splitlines()]
        if (len(rows), sum(row[1] for row in rows),
                *(sum(len(row[i]) for row in rows) for i in range(2, 6))) != (
                2744, 88496, 59224, 1554, 18400, 85064):
            raise ValueError("Recreate the paint reference with scripts/model_reload.py --painted")
        files[data.relative_to(ROOT).as_posix()] = blob
    for name, path in license_files().items():
        files[name] = read(path)
    # Both playable packages read this file from the import directory.
    # Preserve the same input even before the user reimports their CD.
    files["analysis/Creator-License.txt"] = files["Licenses/Creator-License.txt"]
    for name in (LAUNCHER, ".gitignore", "public/og-image.png", "index.html", "main.js", "package.json",
                 "package-lock.json", "requirements.txt", "vite.config.js"):
        files[name] = read(ROOT / name)
    # Keep the original assembly and pseudocode available as plain files.
    # Do not copy the Windows installation, emulator, profiles or caches.
    patterns = {
        "src": "js css",
        "scripts": "py mjs js css html c json txt",
        "scripts/ghidra": "java",
        "scripts/desktop-times": "json",
        "analysis/assembly": "asm",
        "analysis/decompiled": "html json vb.txt",
        "analysis/decompiled/native": "c asm json",
        "analysis/juggler": "asm json",
        "analysis/juggler/decompiled": "json vb.txt",
        "analysis/scl": "scl txt json",
    }
    for folder, extensions in patterns.items():
        for extension in extensions.split():
            paths = list((ROOT / folder).glob(f"*.{extension}"))
            if not paths:
                raise ValueError(f"Missing {folder}/*.{extension}")
            for path in paths:
                if not path.name.startswith("."):
                    files[path.relative_to(ROOT).as_posix()] = read(path)
    payload = embedded("index.html", "payload")
    port = json.loads(gzip.decompress(base64.b64decode(payload["port"])))
    for page in port.values():
        if files[page["source"]] != page["tabs"][0][1].encode():
            raise ValueError("Regenerate the source browser before exporting " + page["source"])
    if len(port) != 1 + len(list((ROOT / "src").glob("*.js"))):
        raise ValueError("Missing JavaScript in the source browser")
    for module in (key for key in payload if "." in key):
        for suffix in (".asm", ".c", ".json"):
            if "analysis/decompiled/native/" + module + suffix not in files:
                raise ValueError(f"Missing original listing for {module}")
    return files


def examples(files):
    # Only the small benchmark reports linked by the guide. Each is a
    # recording of an isolated test world on the machine that built it.
    for subdir in ENGINES.values():
        for report in ("server", "file", "software", "monitors", "stress", "catalogue"):
            path = ANALYSIS / "frames" / subdir / f"profile-{report}-1024.json"
            if path.is_file():
                files[path.relative_to(ROOT).as_posix()] = read(path)
    # Every link from the control map should work without the full collection
    # of test captures. Include each controls-only check's timed run as well.
    controls = embedded("controls.html", "data")
    report = json.loads((ANALYSIS / "comparison.json").read_bytes())
    wanted = {s[width]["comparison"] for s in controls["screens"] for width in ("800", "1024")}
    paired = {k: v for k, v in report["companions"].items() if k in wanted}
    wanted.update(v[0] for v in paired.values())
    scenes = json.loads(files["scripts/portable-scenes.json"])
    if len(scenes) != 140 or len(set(scenes) - wanted) != len(scenes):
        raise ValueError("Check the set of gameplay examples in portable-scenes.json")
    wanted.update(scenes)
    checks = {}
    full = panels = pixels = 0
    for profile, steps in report["checks"].items():
        width = int(profile.split("-")[0])
        for step in steps:
            name, guest, web, count, mask = step
            key = profile + "/" + name
            if key not in wanted:
                continue
            expected = sample(ANALYSIS / guest, width, name, profile)
            if len(expected) != count * 3 or bool(mask) != controls_only(profile, name):
                raise ValueError(f"Different sample area for {key}")
            files["analysis/" + guest] = read(ANALYSIS / guest)
            for engine in ENGINES.values():
                path = ANALYSIS / "frames" / engine / web
                if sample(path, width, name, profile) != expected:
                    raise ValueError(f"Different pixels in {path}")
                files[path.relative_to(ROOT).as_posix()] = read(path)
            checks.setdefault(profile, []).append(step)
            panels += bool(mask)
            full += not mask
            pixels += count
    if full + panels != len(wanted) or len(paired) != panels:
        raise ValueError("The source guide references an incomplete comparison")
    report.update(engines=ENGINES, checks=checks, full=full, panels=panels, pixels=pixels, companions=paired)
    data = json.dumps(report, separators=(",", ":"))
    files["analysis/comparison.json"] = data.encode()
    files["analysis/comparison.html"] = gallery_html(data).encode()
    print(f"Control map includes {full} full screens and {panels} panels, verified in all three browsers")
    return wanted


def guide(name, files, views):
    # Retain the instructions for the full set. Link only to local examples
    # included in this copy and to the game server that the project builds.
    def replace(match):
        label, address = match.groups()
        u = urlsplit(address)
        path = posixpath.normpath(posixpath.join(posixpath.dirname(name), unquote(u.path)))
        if u.scheme or not path.startswith("analysis/"):
            return match.group()
        if path not in files or (path == "analysis/comparison.html" and u.fragment and u.fragment not in views):
            return label
        return match.group()
    text = read(ROOT / name).decode()
    text = re.sub(r"\[([^\]\n]+)\]\(([^)\n]+)\)", replace, text)
    heading, rest = text.split("\n", 1)
    note = ("> This source copy includes the control map and its comparison screens. "
            "The full workspace has the other recordings and playable packages. "
            "To play from this folder, first rebuild from the CD image.")
    if note in rest:
        return text.encode()
    return (heading + "\n\n" + note + "\n" + rest).encode()


def package():
    files = project()
    views = examples(files)
    for name in ("README.md", "scripts/desktop-tests.md"):
        files[name] = guide(name, files, views)
    with TemporaryDirectory(dir=ANALYSIS) as tmp:
        out = Path(tmp) / OUTPUT.name
        with ZipFile(out, "w") as archive:
            for name, data in sorted(files.items()):
                if ".." in Path(name).parts or Path(name).is_absolute() or "\\" in name:
                    raise ValueError(f"Unexpected archive name {name}")
                item = ZipInfo(FOLDER + "/" + name)
                item.create_system = 3
                item.external_attr = (0o100755 if name == LAUNCHER else 0o100644) << 16
                archive.writestr(item, data, compress_type=ZIP_DEFLATED)
        with ZipFile(out) as archive:
            for name, data in files.items():
                item = archive.getinfo(FOLDER + "/" + name)
                if archive.read(item) != data or bool((item.external_attr >> 16) & 0o100) != (name == LAUNCHER):
                    raise ValueError(f"Damaged file or lost permission for {name}")
        out.replace(OUTPUT)
    print(f"Verified {len(files)} files, {OUTPUT.stat().st_size:,} bytes in {OUTPUT}")


if __name__ == "__main__":
    package()
