"""Build a self-contained local index of the Windows and browser screenshots."""
import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import zlib

from PIL import Image, ImageChops

from desktop_pixels import controls_only, FOLDERS, play_window, sample


HERE = Path(__file__).resolve().parent
ROOT = HERE.parent / "analysis"
ENGINES = {"Chromium": "", "WebKit": "webkit/", "Firefox": "firefox/"}


def instrument_areas(key, width, timers):
    # Only compare *different* Windows sessions with these bounds.
    # The Windows/browser check includes all readings in both sessions.
    form = timers["controls"][str(width)]["frmWalker"]
    large = width == 1024
    top = 180 if large else 140
    if "/pilot-" in key:
        item, hand, arm = "flightdeck", "dial3", 20
        x, y, w, h = form["glassAH"]
        yield x + 1, top + y + 1, w, h
    elif "/walker-" in key:
        item, hand, arm = "picboxCompass", None, 50 if large else 39
    elif "-dash/" in key:
        item, hand, arm = "picboxDashboard", "dial2", 35
    else:
        return
    if hand:
        coords = timers["instruments"][hand]["coords"][:2]
        dx, dy = (int(n / 15 * (1 if large else .78)) for n in coords)
    else:
        dx, dy = (74, 110) if large else (56, 88)
    # The PictureBox has a one-pixel border. Allow for the two-pixel pen.
    x, y = form[item][:2]
    r = arm + 2
    yield x + 1 + dx - r, top + y + 1 + dy - r, 2 * r + 1, 2 * r + 1


def companion_links(checks):
    """Pair every control check with a full frame from a separate timed run."""
    pairs = json.loads((HERE / "desktop-panels.json").read_text())
    timers = json.loads((HERE.parent / "public/art/timers.json").read_text())
    frames = {f"{profile}/{row[0]}": row for profile, rows in checks.items() for row in rows}
    if set(pairs) != {key for key, row in frames.items() if row[4]}:
        raise ValueError("Expected one full-screen link for every controls-only comparison")
    links = {}
    for key, target in pairs.items():
        _, source, _, _, mask = frames[key]
        _, other, _, _, masked = frames[target]
        width = int(key.split("-")[0])
        if masked or not target.startswith(str(width) + "-") or Path(source).parent == Path(other).parent:
            raise ValueError(f"Expected another full run of the same size for {key}")
        with Image.open(ROOT / source) as a, Image.open(ROOT / other) as b:
            red, green, blue = ImageChops.difference(a.convert("RGB"), b.convert("RGB")).split()
        diff = ImageChops.lighter(red, ImageChops.lighter(green, blue))

        def changed(x, y, w, h):
            return w * h - diff.crop((x, y, x + w, y + h)).histogram()[0]

        count = changed(0, 0, *diff.size) - changed(*mask)
        readings = sum(changed(*area) for area in instrument_areas(key, width, timers))
        if count != readings:
            raise ValueError(f"Different controls in {key} and {target}")
        links[key] = [target, count]
    return links


def compare():
    cases = json.loads((HERE / "desktop-frames.json").read_text())
    full = panels = pixels = 0
    checks = {}
    for profile, frames in cases.items():
        subdir = FOLDERS.get(profile, "game-" + profile)
        width = int(profile.split("-")[0])
        steps = []
        for name, (run, number, expected) in frames.items():
            source = f"windows/frames/{run}/{number:03d}.png"
            filename = f"{subdir}/{name}.png"
            reference = sample(ROOT / source, width, name, profile)
            if f"{zlib.crc32(reference):08x}" != expected:
                raise ValueError(f"Reference changed in {source}")
            for prefix in ENGINES.values():
                path = ROOT / "frames" / prefix / filename
                if reference != sample(path, width, name, profile):
                    raise ValueError(f"{path} differs from {source}")
            mask = play_window(width) if controls_only(profile, name) else None
            count = len(reference) // 3
            steps.append([name, source, filename, count, mask])
            pixels += count
            panels += bool(mask)
            full += not mask
        checks[profile] = steps
    print(f"{full:,} screens and {panels} Play panels matched on {len(ENGINES)} browsers, {pixels:,} RGB pixels each")
    return dict(engines=ENGINES, checks=checks, full=full, panels=panels, pixels=pixels,
                companions=companion_links(checks),
                date=datetime.now(timezone.utc).isoformat(timespec="seconds"))


def gallery_html(data):
    data = data.replace("<", "\\u003c")
    html = (HERE / "desktop-gallery.html").read_text()
    for token, value in [
        ("/* STYLES */", (HERE / "desktop-gallery.css").read_text()),
        ("/* SCRIPT */", (HERE / "desktop-gallery.js").read_text()),
        ("/* REPORT */", data),
    ]:
        if html.count(token) != 1:
            raise ValueError(f"Missing or duplicate template marker {token}")
        html = html.replace(token, value)
    return html


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--restyle", action="store_true",
                        help="Reuse the previous verification report when editing the page template")
    args = parser.parse_args()
    report = ROOT / "comparison.json"
    if not args.restyle:
        report.write_text(json.dumps(compare(), separators=(",", ":")))
    (ROOT / "comparison.html").write_text(gallery_html(report.read_text()))
    print("Open analysis/comparison.html")


if __name__ == "__main__":
    main()
