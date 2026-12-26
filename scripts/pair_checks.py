"""Compare editing two independent vehicles to the original CAD routines."""
import json
from pathlib import Path

import vrt
from fixtures import compressed_reference
from undo_checks import Editing


def trial(main, order):
    vm = Editing(main)
    vm.cad(0x3610, 40, 32, 16, 821, 1123)
    limits = ("Minimum X", "Minimum Z", "Maximum X", "Maximum Z")
    vm.cad(0x42c0, *(vm.get(*vm.prop(953, key))[0] for key in limits))
    vm.do(2)
    frames = []

    def capture(op):
        vm.cad(0x3d60)
        root = vm.return_value
        assert root
        members = list(vm.children(root)) if vm.get(vm.lookup[root][0] + 58, "H")[0] & 7 == 4 else [root]
        surfaces = {k: [hide, overlays, box] for k, (hide, _, _, overlays, box, _) in vm.surfaces().items()}
        frames.append([op, root, vm.selected(), members, surfaces, vm.textures()])
        return root

    for j, body in enumerate(order):
        vm.choose(body, 5, j > 0)
        root = capture(["select", body, j > 0])

    def turn(root):
        vm.do(3)
        vm.cad(0x3b90, root, 1)
        vm.cad(0xd5c0, root, 0, 0, 0)
        vm.cad(0x13840, root)
        assert vm.return_value == 0
        vm.cad(0x3d20, 2)
        vm.do(4)
        return capture(["turn"])

    for _ in range(4):
        root = turn(root)
    for direction in (0, 1):
        for _ in range(4):
            assert vm.do(direction) == 0
            root = capture(["redo" if direction else "undo"])
    # Link the driver back into the seat after a quarter turn. The
    # two leg contacts go to the end of the seat's existing list.
    root = turn(root)
    vm.choose(2281, 0, False)
    root = capture(["select", 2281, False, 0])
    for dy in (768, -768):
        vm.do(3)
        vm.cad(0xd5c0, root, 0, dy, 0)
        vm.cad(0x3d20, 2)
        vm.do(4)
        capture(["move", dy])
    for direction in (0, 0, 1, 1):
        assert vm.do(direction) == 0
        capture(["redo" if direction else "undo"])
    # Re-select the van and turn it, then Undo across the point at
    # which its lower contacts were broken and reattached. A Move
    # leaves the side textures of the last TurnObject in place.
    vm.choose(2281, 5, False)
    root = capture(["select", 2281, False])
    for _ in range(3):
        root = turn(root)
    for direction in (0, 1):
        for _ in range(11):
            assert vm.do(direction) == 0
            root = capture(["redo" if direction else "undo"])
    return frames


def record():
    main = vrt.read("analysis/game/content/world/creator.vrt")
    with compressed_reference(Path("analysis/cad/pairs.json.gz")) as stream:
        for order in ((1149, 2281), (2281, 1149)):
            frames = trial(main, order)
            print("RotBrick", order, len(frames), "states")
            stream.write(json.dumps(frames, separators=(",", ":")) + "\n")


if __name__ == "__main__":
    record()
