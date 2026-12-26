"""Identify recorded calls by byte spacing in the six active Toy Box scenes."""
from collections import Counter


def sample_sites(index, initial, prior, stable, changed, roles, site, candidates, bind, imported=False):
    # Palette 1026:258 starts a traversal before its repeated read at
    # 670. Master 913 calls the CAD update during both traversals, even
    # when no fragments are flying and CAD takes no clock reading.
    palette, = [x for x in initial if x in prior and x in stable and site(x, -412) in prior]
    middle = initial.index(palette)
    master = next(x for x in reversed(initial[:middle]) if x in prior and x in stable)
    roles[master] = "update"
    bind("time", "022", [palette], 278)
    count = Counter(initial)

    def group(name, key, signature, total, left=0, right=None, keep=None):
        rows = [q for q in candidates(key, signature, left, right)
                if count[q] == 1 and (keep is None or keep(q))]
        assert len(rows) == total, (name, rows)
        if isinstance(name, tuple):
            for program in dict.fromkeys(name):
                instances = [pc for key, pc in zip(name, rows) if key == program]
                bind(program, program, instances, signature[0])
        else:
            bind(name, key, rows, signature[0])
        return rows

    def hinge(owners, returns, modes=0):
        # One shared copy of 1144 runs once per owner. A second read
        # depends on the hinge's saved mode in its owner's locals.
        pc, = [q for q in count if count[q] == owners and count[site(q, 172)] == returns
               and count[site(q, 40)] == modes and q not in stable and q not in roles
               and (owners > 1 or q in changed)]
        bind("hinge", "030", [pc], 265)
        return initial.index(pc)

    def lights(n):
        return group("lamp", "063", [199, 221, 254], n)

    if index == "roles":
        # The passenger in World 3 and the pilot in World 1 carry
        # earlier controller revisions, with different VRTime sites.
        group("walk3", "252", [383, 672, 684], 1, right=middle)
        group("fly3", "254", [796, 882, 923, 1335, 1367, 1379], 1)
        group("drive3", "253", [806, 892, 933, 1350, 2041, 2053], 1)
        group("drive1", "235", [819, 905, 946, 1367, 2058, 2070], 1)
    elif index == 1:
        # The two long vehicles have a different program from the car.
        # Their lamp, driver and destructor sites are interleaved.
        # Program 122 differs from the two saved variants only by
        # three object references, relocated when the world is imported.
        group("122" if imported else ("231", "226"), "231", [845, 1111, 1150, 1318, 1930, 1942], 2)
        lights(2)
        after = hinge(7, 2)
        group("walk", "059", [396, 685, 697], 4, 0, after)
        group(("242", "243"), "242", [80, 121], 2, after, middle)
        group("237", "237", [68, 105, 122], 1, after, middle)
        group("drive", "060", [819, 905, 991, 1418, 2109, 2121], 1, middle)
        group("fly", "061", [809, 895, 936, 1348, 1380, 1392], 1, middle)

        # An idle charge only calls VRTime at byte 423. In a run of
        # adjacent copies, that reading can always equal the previous
        # one. The three, six and five adjacent copies in these scenes
        # keep a fixed 1286-byte spacing after import.
        charges = {q for q in initial if q not in roles and q in changed and q in stable}
        charges.update([q for q in initial if q not in roles and q in stable
                        and (site(q, -1286) in stable or site(q, 1286) in stable)])
        rows = [q for q in initial if q in charges]
        assert len(rows) == 21, rows
        bind("detonate", "087", rows, 243)
    elif index == 2:
        group("miniradar", "097", [84, 173], 1, 0, middle)
        group("radioFly", "090", [810, 896, 937, 1349, 1381, 1393], 1, middle)
        lights(4)
        hinge(10, 3, 6)
        charge, = [q for q in initial[:middle] if q in stable and q in changed and q not in roles]
        bind("detonate", "087", [charge], 243)
    elif index == 3:
        # Five copies of the same moving model precede the palette.
        group("walk", "059", [396, 685, 697], 1, 0, middle)
        group(("264", "263", "262", "261", "260"), "264", [80, 121], 5, 0, middle)
        group("185", "185", [16, 28, 40], 1, 0, middle)
        group("266", "266", [68, 105, 122], 1, middle)
        drivers = group("drive", "060", [819, 905, 991, 1418, 2109, 2121], 3, middle)
        lights(2)
        # Between the last two engines, 1144 reads its setup clock
        # between the opcodes at bytes 344 and 808.
        pivot, = [q for q in initial[initial.index(drivers[1]):initial.index(drivers[2])]
                  if q not in roles and site(q, -169) in count and site(q, 295) in count]
        bind("hinge", "030", [pivot], 265)
    elif index == 4:
        group("walk", "059", [396, 685, 697], 1, 0, middle)
        dish, = group("185", "185", [16, 28, 40], 1, 0, middle)
        group("067", "067", [21, 32], 1, 0, initial.index(dish),
              lambda q: q not in stable and site(q, 13) in stable)
        group("273", "273", [137, 174, 191], 1, 0, middle)
        lights(5)
        group(("272", "268", "269"), "272", [80, 121], 3)
        hinge(3, 1)
        drivers = group("drive", "060", [819, 905, 991, 1418, 2109, 2121], 2, middle)
        group("miniradar", "097", [84, 173], 1, initial.index(drivers[0]), initial.index(drivers[1]),
              lambda q: q not in stable and site(q, 150) in stable)
        group("fly", "061", [809, 895, 936, 1348, 1380, 1392], 1, middle)
    elif index == 5:
        # Both moving mechanisms make exactly the same three readings,
        # 66 and 87 bytes from the first, at different program offsets.
        beacons = lights(2)
        split = initial.index(beacons[0])
        group("280", "280", [68, 105, 122], 1, 0, split)
        group("291", "291", [137, 174, 191], 1, split, middle)
        group(("276", "277", "282", "283"), "276", [80, 121], 4)
        group("185", "185", [16, 28, 40], 1, middle)
    elif index == 6:
        lights(10)
        group("300", "300", [68, 105, 122], 1)
        group(("305", "306"), "305", [80, 121], 2)
        dishes = group(("185", "073", "185"), "185", [16, 28, 40], 3)
        group("067", "067", [21, 32], 1, initial.index(dishes[-1])+1, middle,
              lambda q: q not in stable and site(q, 13) in stable)
    else:
        raise ValueError(index)
    return palette
