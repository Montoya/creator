"""Run LEGOCAD's Play and Build transitions with every placeable model.

This uses the supplied construction DLL and a simulated viewer. It doesn't
claim a Windows desktop run or render the scene. Generate the input with
npm run test:catalogue:combined -- --export after the CD import.
"""
import argparse
import json
from pathlib import Path
import struct

from unicorn import UC_PROT_READ, UC_PROT_WRITE
from catalogue_return import Viewer, main
import vrt

FOLDER = Path("analysis/cad/catalogue-return")


def load_numbers(data, occupied):
    # ImportObjects takes free IDs while the startup world is still in
    # memory. Reserve the temporary holder, then the root and descendants.
    w = vrt.section(data, "WLD")
    objects = vrt.objects(w)
    available = (i for i in range(1, 32700) if i not in occupied)
    next(available)
    ids = {node["id"]: next(available) for node, *_ in objects.values()}
    assert len(ids) == len(objects) == 13579
    out = bytearray(w)
    for offset, (node, _, _, fields) in objects.items():
        struct.pack_into("<H", out, offset + 6, ids[node["id"]])
        for tag, value in fields.items():
            if tag == 4:
                # Each lower-detail shape still belongs to its sibling.
                target = struct.unpack_from("<H", value, 8)[0]
                if target:
                    struct.pack_into("<H", out, offset + 12, ids[target])
            offset += 4 + len(value)
    start = data.index(w)
    return data[:start] + out + data[start + len(w):]


class CombinedViewer(Viewer):
    # Separate data areas for the 8 MB object tree, attribute pointers
    # and temporary CAD allocations. The executable image is unchanged.
    world_regions = Viewer.world_regions + ((0x3000000, 0x4000000),)
    shape_capacity = 0x400000
    heap_limit = 0x9000000
    cad_timeout = 240000000

    def __init__(self, scratch):
        super().__init__(main)
        self.scratch = scratch
        self.pointer = 0x5000000
        for start, end in [(0x3000000, 0x4800000), (self.pointer, self.heap_limit)]:
            self.cpu.mem_map(start, end - start, UC_PROT_READ | UC_PROT_WRITE)

    def world_address(self, w):
        return 0x3000000

    def object_table(self, oid):
        assert 0 <= oid < 32700
        if oid < 4096:
            return super().object_table(oid)
        return 0x4000000 + oid * 256

    def group_id(self):
        # The second pass can use independent high IDs for transient
        # parents. Viewer.name translates those onto the live viewer IDs.
        if self.scratch:
            return next(i for i in range(30000, 20000, -1) if i not in self.remap)
        return next(i for i in range(1, 32700) if i not in self.lookup)

    def prepare(self, data):
        data = load_numbers(data, self.lookup)
        super().prepare(data)
        # The outer file record is released after attaching its children.
        parent = vrt.objects(vrt.section(data, "WLD"))[256][0]["id"]
        del self.lookup[parent]
        self.set(0x563b40 + 4 * parent, "I", 0)
        self.set(0x58bd40 + 2 * parent, "h", -1)

    def create(self):
        oid = super().create()
        if not self.scratch:
            assert self.name(oid) == oid
        return oid


def run(data, scratch=False):
    vm = CombinedViewer(scratch)
    vm.prepare(data)
    vm.cad(0x3610, 40, 32, 16, 821, 1123)
    vm.order_for_play()
    print("Loaded", len(vm.lookup), "viewer objects", flush=True)
    vm.cad(0x3720, 1)
    active = vm.tree()
    vm.cad(0x3720, 0)
    returned = vm.tree()
    print(len(active), "Play roots,", len(returned), "Build roots", flush=True)
    return {"playing": active, "build": returned}


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--twice", action="store_true",
                     help="Repeat with separate temporary group IDs and compare both hierarchies")
    args = cli.parse_args()
    data = vrt.read(FOLDER / "combined.lca")
    result = run(data)
    if args.twice:
        assert run(data, True) == result
        print("Both object allocation orders matched")
    (FOLDER / "combined.json").write_text(json.dumps(result, separators=(",", ":")) + "\n")
