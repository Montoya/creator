"""Select, turn and highlight each Toy Box model in the original CAD code."""
from pathlib import Path
import gc
import json
import sys

from unicorn import UC_HOOK_CODE
import vrt
from fixtures import compressed_reference
from native_checks import base
from play_checks import Master


def sample(main, key):
    vm = Master(main)
    vm.load_world(vrt.read("analysis/game/content/" + key + ".lca"), True)
    oid = next(vm.children(0))
    vm.set(vm.lookup[oid][0] + 38, "3i", 2006400, 0, 2011200)
    vm.cad(0x3610, 40, 32, 16, 821, 1123)
    bodies = vm.get(base + 0x1bc58, "I")[0]
    if not bodies or not vm.get(bodies + 4 * oid, "I")[0]:
        vm.cad(0x3a80, oid, 0)
    vm.cad(0x3c30, oid, 7)
    vm.cad(0x3d60)
    oid = vm.return_value
    assert oid, key
    head = vm.lookup[oid][0]
    blocks = vm.alloc(2048 * 68)
    pool = vm.alloc(0x100000)
    lines = vm.alloc(8192 * 36)
    vm.set(base + 0x1bcd8, "III", lines, 0, 8192)
    vm.set(base + 0x3b998, "6I", 0, 0x100000, 0, pool, 2048, blocks)

    def profiles():
        polygons = []
        n = vm.get(base + 0x3b998, "I")[0]
        assert n <= 2048
        for i in range(n):
            entry = blocks + i * 68
            body, flags, count, _, corners = vm.get(entry, "HH3I")
            if flags & 2:
                continue
            assert count == 4
            # Local bounds occupy the last six words. The renderer
            # writes projected bounds at +20 only when drawing.
            box = vm.get(entry + 44, "6i")
            polygons.append([vm.name(body), box, vm.get(corners, "12i")])
        return polygons

    raw = []
    def before_merge(cpu, pc, size, context):
        raw.append(profiles())
    pc = base + 0x16600
    vm.cpu.hook_add(UC_HOOK_CODE, before_merge, begin=pc, end=pc)
    rows = []
    for turn in range(4):
        if turn:
            vm.cad(0x3b90, oid, 1)
        # HiLite caches the last object number. Clear it before requesting
        # a new set of profiles in the updated orientation.
        vm.cad(0x113e0, 0, 0)
        vm.set(base + 0x3b9a0, "I", 0)
        vm.cad(0x113e0, oid, 3)
        assert len(raw) == 1, (key, oid, turn, len(raw))
        n = vm.get(base + 0x1bcdc, "H")[0]
        assert n <= 8192
        edges = []
        for j in range(n):
            edge = vm.get(lines + j * 36, "6f6H")
            if edge[6] and edge[8] % 3:
                edges.append([int(v) for v in edge[:6]])
        rows.append([vm.get(head + 26, "3i"), raw.pop(), profiles(), edges])
    return key, rows


def record(folder, filters=()):
    main = vrt.read("analysis/game/content/world/creator.vrt")
    directory = Path("analysis/game/content")
    keys = [p.relative_to(directory).with_suffix("").as_posix() for p in sorted(directory.glob("*/*.lca"))
            if p.parent.name not in ("world", "myworlds")]
    target = "carry-subset" if filters else "carry"
    with compressed_reference(folder / (target + ".json.gz")) as stream:
        for i, key in enumerate(keys):
            if filters and not any(text in key for text in filters):
                continue
            result = sample(main, key)
            print("HiLite", i, key, [list(map(len, row[1:])) for row in result[1]], flush=True)
            stream.write(json.dumps(result, separators=(",", ":")) + "\n")
            if i % 5 == 0:
                gc.collect()
                stream.flush()


if __name__ == "__main__":
    record(Path("analysis/cad"), sys.argv[1:])
