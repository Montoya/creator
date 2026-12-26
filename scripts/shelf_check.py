"""Compare the web shelf decoder with Pillow for every installed LCA preview."""
import argparse
import json
import subprocess
from pathlib import Path

from PIL import Image

DECODE = """
import {previewPixels} from './src/shelf-picture.js'
import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'
let compressed = false
for(const path of JSON.parse(readFileSync(0, 'utf8'))){
 const bytes = readFileSync(path)
 const {width, height, rgba} = previewPixels(bytes)
 const dims = Buffer.alloc(4)
 dims.writeUInt16LE(width)
 dims.writeUInt16LE(height,2)
 process.stdout.write(dims)
 process.stdout.write(rgba)
 if (!compressed && bytes.readUInt32LE(30) === 1) {
  compressed = true
  const start = bytes.readUInt32LE(10)
  assert.throws(()=>previewPixels(bytes.subarray(0,start+1)),/picture/)
  for(const [offset, value] of [[18, 9999],[28, 32],[10, 40],[start, 255],[46, 257]]){
   const copy = Buffer.from(bytes)
   copy.writeUInt32LE(value,offset)
   assert.throws(()=>previewPixels(copy),/picture/)
  }
 }
}
assert.ok(compressed)
"""


def check(paths):
    from struct import unpack_from

    pixels = subprocess.check_output(
        ["node", "--input-type=module", "-e", DECODE],
        input=json.dumps([str(p) for p in paths]).encode(),
    )
    start = 0
    for path in paths:
        with Image.open(path) as image:
            assert image.size == unpack_from("<HH", pixels, start), path
            start += 4
            expected = image.convert("RGBA").tobytes()
            end = start + len(expected)
            assert pixels[start:end] == expected, path
            start = end
    assert start == len(pixels)
    print(f"{len(paths)} matching pictures, {(start // 4 - len(paths)):,} RGBA pixels")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--saves", type=Path, help="Also check a folder of original saved BMP pictures")
    args = parser.parse_args()
    paths = sorted(p.with_suffix(".bmp") for p in Path("analysis/game").rglob("*.lca"))
    assert len(paths) == 533, "Import the CD first"
    if args.saves:
        saved = sorted(args.saves.glob("*.bmp"))
        assert saved, args.saves
        paths.extend(saved)
    check(paths)
