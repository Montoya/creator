"""Import a local LEGO Creator CD image. No Windows software is run."""
from pathlib import Path
import argparse
import os
import shutil
import subprocess
import sys


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("image", nargs="?", default="Creator.iso", type=Path)
    parser.add_argument("--reuse", action="store_true", help="reuse analysis/game and analysis/disc")
    parser.add_argument("--ffmpeg", type=Path, help="path to FFmpeg, otherwise use FFMPEG or PATH")
    args = parser.parse_args()
    if not args.reuse and not args.image.is_file():
        parser.error(f"Cannot read {args.image}. Pass a path to your Creator CD image.")
    if args.ffmpeg:
        os.environ["FFMPEG"] = str(args.ffmpeg.resolve(strict=True))
    if "FFMPEG" in os.environ and not shutil.which(os.environ["FFMPEG"]):
        parser.error("FFMPEG needs to point to an executable file")

    def run(script, *args):
        subprocess.run([sys.executable, Path(__file__).with_name(script), *args], check=True)

    if not args.reuse:
        run("disc.py", args.image)
    for file in ("analysis/game/creator.exe", "analysis/game/ctxlego.hlp", "analysis/game/content/world/creator.vrt",
                 "analysis/game/tutorial/creator.dbd", "analysis/disc/manual/manual.pdf",
                 "analysis/disc/creator/_user1.cab"):
        if not Path(file).is_file():
            parser.error(f"Missing {file}. Check the disc edition and run without --reuse.")
    run("extract.py")
    run("cad.py")
    run("library.py")
    run("media.py")
    print("Import complete. Run npm test to check this data or npm run dev to play.")


if __name__ == "__main__":
    main()
