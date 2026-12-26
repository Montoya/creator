"""Check presentation of the 15-bit Windows controls against the 32-bit recordings."""
import argparse
import json
from pathlib import Path

from PIL import Image


# Bounds from the original forms. The active viewer is slightly larger
# than usual after closing Settings. Keep these independent of web layout.
VIEWERS = {
    800: {"default": (283, 32, 475, 354), "settings": (288, 36, 465, 252), "accept": (285, 32, 477, 354)},
    1024: {"default": (363, 41, 608, 453), "settings": (368, 47, 597, 325), "accept": (362, 42, 607, 452)},
}


def display_channel(value):
    return (value & 248) | (value >> 5)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--frames", type=Path, default=Path("analysis/frames"))
    parser.add_argument("--guest", type=Path, default=Path("analysis/windows/frames"))
    args = parser.parse_args()
    cases = json.loads(Path(__file__).with_name("desktop-frames.json").read_text())
    count = pixels = 0
    for width in (800, 1024):
        root = args.frames / f"game-{width}-15"
        for label, (folder, n, _) in cases[f"{width}-32"].items():
            path = root / f"{label}.png"
            with Image.open(path) as shot:
                picture = shot.convert("RGB")
            if picture.size != (width, width * 3 // 4):
                raise ValueError(f"Unexpected desktop size in {path}")
            if picture.tobytes() != picture.point(display_channel).tobytes():
                raise ValueError(f"Colour outside the RGB555 range in {path}")
            with Image.open(args.guest / folder / f"{n:03d}.png") as source:
                expected = source.convert("RGB").point(display_channel)

            # RGB555 texture filtering and blending operate on reduced
            # channels. The native renderer tests cover these separately.
            # The settings panel changes both the size and position of
            # the viewer. The two monitor press images use the same bounds.
            key = "monitors" if label.startswith("monitor-") else label
            controls = json.loads((root / f"{key}.json").read_text())
            bounds = next(tuple(row[2:]) for row in controls if row[:2] == ["CANVAS", "3D world"])
            rects = VIEWERS[width]
            x, y, w, h = rects.get(label, rects["default"])
            if bounds != (x, y, w, h):
                raise ValueError(f"Unexpected viewport {bounds} in {path}")
            rect = (x, y, x + w, y + h)
            for image in (picture, expected):
                image.paste(0, rect)
            if picture.tobytes() != expected.tobytes():
                raise ValueError(f"{path} differs from the Windows controls converted to RGB555")
            pixels += picture.width * picture.height - w * h
            count += 1
    print(f"{count} RGB555 images, {pixels:,} control pixels matched after conversion")


if __name__ == "__main__":
    main()
