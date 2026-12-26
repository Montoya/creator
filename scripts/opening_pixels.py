"""Compare browser RGB screenshots with JUGGLER.EXE in BoxedWine."""
import argparse
import json
import zlib
from pathlib import Path

from PIL import Image

# The sample list maps IDENT.AVI frame numbers to Windows captures and
# records all twelve poses of the loading animation in sprite order.
CAPTURES = json.loads(Path(__file__).with_name("opening-frames.json").read_text())


def pixels(path, size):
    with Image.open(path) as image:
        if image.size != size:
            raise ValueError(f"Unexpected capture size in {path}: {image.size}")
        return image.convert("RGB").tobytes()


def check(path, size, references, guest, source):
    data = pixels(path, size)
    key = f"{zlib.crc32(data):08x}"
    for number, digest, *alternate in references:
        if key != digest:
            continue
        if guest:
            folder = alternate[0] if alternate else source
            other = pixels(guest / folder / f"{number:03d}.png", size)
            if data != other:
                raise ValueError(f"{path} differs from guest capture {folder}/{number}")
        return
    raise ValueError(f"{path} has no matching Windows capture ({key})")


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--guest", type=Path, help="Also compare each byte with captures in this directory")
    cli.add_argument("--frames", type=Path, default=Path("analysis/frames"))
    cli.add_argument("--only", choices=list(CAPTURES))
    args = cli.parse_args()
    total = 0
    for profile, images in CAPTURES.items():
        if args.only and profile != args.only:
            continue
        w = int(profile.split("-")[0])
        size = (w,w*3//4)
        folder = args.frames / f"intro-{profile}"
        for frame, reference in images["film"].items():
            check(folder / f"{frame}.png", size, [reference], args.guest, images["source"])
        check(folder / "splash.png", size, images["splash"], args.guest, images["source"])
        count = len(images["film"])
        total += w*size[1]*(count+1)
        print(f"{profile} matched {count} movie frames and the loading screen")
    print(f"Matched {total:,} pixels across complete Windows desktops")


if __name__ == "__main__":
    main()
