"""Capture the real Play shadow profiles before and after merging the footprints."""
import json
from pathlib import Path

from unicorn import UC_HOOK_CODE
import vrt
from native_checks import base
from play_checks import Master


def sample(main, key):
    vm = Master(main)
    if key != "start":
        vm.load_world(vrt.read("analysis/game/content/" + key + ".lca"))
    vm.cad(0x3610, 40, 32, 16, 821, 1123)
    # Provide the same private scratch areas as the isolated projection
    # check. No video driver or window is needed to prepare the casters.
    blocks = vm.alloc(2048 * 68)
    pool = vm.alloc(0x100000)
    vm.set(base + 0x3b998, "6I", 0, 0x100000, 0, pool, 2048, blocks)

    def shapes(start, end):
        assert 0 <= start <= end <= 2048
        result = []
        for i in range(start, end):
            oid, flags, count, _, corners = vm.get(blocks + i*68, "HH3I")
            if flags & 2:
                continue
            assert count == 4
            result.append([vm.name(oid), *[vm.get(corners + j*12, "3i") for j in range(count)]])
        return result

    # Capture the input in the order of the original linked list before
    # FUN_10016600 changes, splits and retires its rectangles in place.
    before = {}
    def entering(cpu, pc, length, ctx):
        i = vm.arg(0)
        n = vm.get(base + 0x3b998, "I")[0]
        before[i] = shapes(i, n)
    pc = base + 0x16600
    vm.cpu.hook_add(UC_HOOK_CODE, entering, begin=pc, end=pc)
    vm.cad(0x3720, 1)
    entries = []
    n = vm.get(base + 0x3b9b0, "I")[0]
    assert n <= 20
    for i in range(n):
        oid, start, end = vm.get(base + 0x3ba60 + i*36, "3I")
        oid &= 65535
        attrs = vm.lookup[oid]
        pivot = vm.get(attrs[3]+18, "3i") if 3 in attrs else [0,0,0]
        entries.append([vm.name(oid), pivot, before.get(start, []), shapes(start,end)])
    if key == "start":
        assert len(entries) == 5 and all(item[3] for item in entries)
    print(key, len(entries), "casters,", sum(len(r[2]) for r in entries), "inputs,",
          sum(len(r[3]) for r in entries), "merged footprints", flush=True)
    return entries


def record(out):
    main = vrt.read("analysis/game/content/world/creator.vrt")
    keys = ["start"] + [f"world/world_{i:03d}" for i in range(10)]
    rows = {key: sample(main, key) for key in keys}
    (out/"play-shadows.json").write_text(json.dumps(rows, separators=(",", ":")))


if __name__ == "__main__":
    record(Path("analysis/cad"))
