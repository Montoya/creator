"""Compare the imported mesh table with SS3DLEGO's own comparison routine."""
import gzip
import json
from base64 import b64decode
from pathlib import Path
from struct import pack

from unicorn import UC_PROT_READ
from library import shape_identity
from model_checks import Model, base


def table(name):
    return json.loads(gzip.decompress(Path('public/art', name + '.bin').read_bytes()))


def compare():
    library = table('library')
    native = table('native')
    local = Model()
    start = 0x3200000
    streams = bytearray()
    positions = []
    groups = []
    for record, meta in zip(native['models'], native['shapeInfo'], strict=True):
        attrs = {k: b64decode(record[str(k)]) for k in meta['order']}
        positions.append(start + len(streams))
        groups.append(shape_identity(attrs))
        for tag, content in attrs.items():
            streams.extend(pack('<HH', tag, len(content) + 4))
            streams.extend(content)
        streams.extend(b'\xff\xff')
    local.cpu.mem_map(start, (len(streams) + 4095) & ~4095, UC_PROT_READ)
    local.cpu.mem_write(start, bytes(streams))
    print(len(groups), "shape records,", len(streams), "bytes", flush=True)
    # Check both argument orders. Include empty group records and
    # different CAD descriptions on exactly the same visible geometry.
    same = 0
    for a, x in enumerate(positions):
        for b, y in enumerate(positions):
            equal = (local.execute(0x4604D0 - base, x, y) & 0xffff) == 0
            if equal != (groups[a] == groups[b]):
                raise ValueError(f"Shape comparison disagreed on {a} and {b}")
            same += equal and a != b
        if not (a + 1) % 250:
            print(a + 1, "rows checked", flush=True)

    resident = {None: -1}
    for i in library['shapes'].values():
        resident.setdefault(groups[i], i)
    matches = {str(i): resident[g] for i, g in enumerate(groups) if g in resident and resident[g] != i}
    assert matches == library['resident']

    first = {}
    duplicates = set()
    for i, group in enumerate(groups):
        if group not in resident and first.setdefault(group, i) != i:
            duplicates.add(group)
    shared = {str(i): first[g] for i, g in enumerate(groups) if g in duplicates}
    assert shared == library['shapeGroups']
    print(len(groups)**2, "comparisons,", same, "matches between different records")
    print(len(matches), "resident replacements,", len(duplicates), "groups of", len(shared), "incoming shapes")


if __name__ == '__main__':
    compare()
