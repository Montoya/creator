"""Replay the exported Toy Box models through the disc's AddBrick routine."""
from pathlib import Path
import json
import gc
import vrt
from fixtures import compressed_reference
from play_checks import Master

FOLDER = Path("analysis/cad/model-saves")


def palm_positions(vm, objects, ids, oid):
    # AddBrick does not move the trunk. On the first Build pass the
    # original program reads its saved locals and writes the joint axes.
    from scl_checks import counters, markers
    def poses():
        rows = []
        for node, *_ in objects.values():
            key = node["id"]
            row = vm.lookup[ids.get(key, key)]
            pos = vm.get(row[0] + 38, "3i")
            rot = vm.get(row[3] + 4, "3h") if 3 in row else (0, 0, 0)
            rows.append([key, *pos, *rot])
        return rows

    original = poses()
    vm.set(0x4fc5b0, "II", 0, 2000)
    vm.set(counters + 4, "i", 40)
    vm.clock, vm.pressed, vm.clicked = 2000, 0, False
    vm.controls()
    vm.set(markers + 1, "b", 0)
    vm.set(0x54f890, "H", oid)
    vm.run(vm.lookup[oid][6] + 4)
    return [[a, b] for a, b in zip(original, poses()) if a != b]


def record_palms():
    main = vrt.read("analysis/game/content/world/creator.vrt")
    models = json.loads((FOLDER / "index.json").read_text())
    rows = [add_model(main, FOLDER / f"{i}.lca", palm=True)
            for i, (key, _) in enumerate(models) if key == "bricks/20111128_palmtree"]
    assert list(map(len, rows)) == [0, 6, 6, 6]
    (FOLDER.parent / "palm-reload.json").write_text(json.dumps(rows, separators=(",", ":")) + "\n")
    print("Palm script restored six joint positions in each of three turns")


def add_model(main, path, *, paint=False, palm=False):
    raw = vrt.read(path)
    objects = vrt.objects(vrt.section(raw, "WLD"))
    vm = Master(main)
    vm.load_world(raw, True)
    ids = {old: new for new, old in vm.remap.items()}
    root = objects[256][0]["id"]
    oid = ids.get(root, root)
    vm.set(vm.lookup[oid][0] + 38, "3i", 2005600, 0, 2011200)

    # Keep the model out of the initial scan. Master Controller 913
    # calls AddBrick(o, 0) separately after the viewer imports the LCA.
    scene = vm.lookup[0][0]
    start = vm.get(scene + 8, "i")[0]
    vm.set(scene + 8, "i", vm.lookup[785][0] - scene)
    vm.cad(0x3610, 40, 32, 16, 821, 1123)
    vm.set(scene + 8, "i", start)

    def attributes():
        result = {}
        for node, _, _, fields in objects.values():
            k = node["id"]
            if 1 not in fields and 32 not in fields:
                continue
            row = vm.lookup[ids.get(k, k)]
            colors = textures = None
            if 1 in fields:
                colors = vm.cpu.mem_read(row[1] + 4, len(fields[1])).hex()
            if 32 in fields:
                tex = vrt.textures(vm.cpu.mem_read(row[32] + 4, len(fields[32])))
                textures = [v[0] for _, v in sorted(tex.items())]
            result[k] = [colors, textures]
        return result

    original = attributes()
    vm.cad(0x3a80, oid, 0)
    if palm:
        return palm_positions(vm, objects, ids, oid)
    final = attributes()
    changed = {k: final[k] for k in original if original[k] != final[k]}
    info = (len(objects), original, changed)
    if not paint:
        return info
    # The viewer selects the complete freshly loaded hierarchy in mode 7.
    # Use the original colour script on that selection, including failed
    # requests and the special first part of a rotating door.
    from paint_checks import sample
    vm.cad(0x3c30, oid, 7)
    vm.cad(0x3d60)
    selection = vm.return_value
    assert selection
    return (*info, *sample(vm, selection))


def record():
    main = vrt.read("analysis/game/content/world/creator.vrt")
    cases = json.loads((FOLDER / "index.json").read_text())
    if len(set(map(tuple, cases))) != 2088:
        raise ValueError("Re-export the 522 Toy Box entries in four orientations")
    records = checked = altered = files = 0
    with compressed_reference(FOLDER.parent / "model-reload.json.gz") as stream:
        for i, (key, turn) in enumerate(cases):
            count, original, changed = add_model(main, FOLDER / f"{i}.lca")
            records += count
            checked += len(original)
            altered += len(changed)
            files += bool(changed)
            stream.write(json.dumps([key, turn, count, original, changed], separators=(",", ":")) + "\n")
            if i % 5 == 0:
                gc.collect()
            if i % 100 == 0:
                print(i + 1, key, turn, "files with changes", files, flush=True)
    print(len(cases), "models,", records, "objects,", checked, "colour or texture records")
    print(files, "files with changes,", altered, "updated records")


def record_painted():
    folder = FOLDER.with_name("painted-saves")
    cases = json.loads((folder / "cases.json").read_text())
    if len(cases) != 2744 or len(set(map(tuple, cases))) != len(cases):
        raise ValueError("Run node scripts/shelf-paint-check.mjs --export first")
    main = vrt.read("analysis/game/content/world/creator.vrt")
    records = attributes = altered = commands = 0
    with compressed_reference(folder.with_name("painted-reload.json.gz")) as stream:
        for i, entry in enumerate(cases):
            result = add_model(main, folder / f"{i}.lca", paint=True)
            count, original, changes, _, events = result
            records += count
            attributes += len(original)
            altered += len(changes)
            commands += len(events)
            stream.write(json.dumps([entry, *result], separators=(",", ":")) + "\n")
            if i % 5 == 0:
                gc.collect()
            if i % 100 == 0:
                print(i + 1, entry, records, commands, flush=True)
                stream.flush()
    print(len(cases), "painted models,", records, "objects,", attributes, "colour or texture records")
    print(altered, "updated records,", commands, "colour commands")


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--painted", action="store_true")
    parser.add_argument("--palm", action="store_true")
    args = parser.parse_args()
    if args.painted:
        record_painted()
    else:
        if not args.palm:
            record()
        record_palms()
