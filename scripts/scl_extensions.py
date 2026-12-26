"""SCL callback records registered by the viewer's own plug-ins."""
from dataclasses import dataclass
from struct import unpack_from
import re

import pefile

# Number of registration calls in these drivers on the English disc.
DRIVERS = {"wwwlinkw.dll": 5, "dshow.dev": 9, "entity.dll": 1}


@dataclass(frozen=True)
class Extension:
    code: int
    name: str
    pops: int
    pushes: int
    routine: int
    descriptor: int
    site: int
    register: int


def registrations(path):
    """Pair the two constant arguments at each registration call.

    The viewer copies 27 bytes from the descriptor. Its dispatcher uses
    the low byte of the opcode to call the registered native function.
    Both pointers are relocated. These callbacks need not be aligned.
    """
    with pefile.PE(str(path), fast_load=True) as pe:
        pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY["IMAGE_DIRECTORY_ENTRY_BASERELOC"]])
        image = pe.OPTIONAL_HEADER.ImageBase
        mem = pe.get_memory_mapped_image()
        blocks = {s.Name.rstrip(b"\0"): range(s.VirtualAddress, s.VirtualAddress + s.Misc_VirtualSize)
                  for s in pe.sections}
        code, data = blocks[b".text"], blocks[b".data"]
        refs = {r.rva for b in pe.DIRECTORY_ENTRY_BASERELOC for r in b.entries if r.type == 3}
    entries = []
    for slot in sorted(refs):
        if slot - 1 not in code or slot + 5 not in refs:
            continue
        # PUSH handler, PUSH descriptor, CALL Register, ADD ESP,8
        if mem[slot-1:slot+10:5] != b"\x68\x68\xe8" or mem[slot+14:slot+17] != b"\x83\xc4\x08":
            continue
        fn, ptr, delta = unpack_from("<IxIxi", mem, slot)
        start, dest = ptr - image, slot + 14 + delta
        if fn - image not in code or start not in data or start + 26 not in data or dest not in code:
            continue
        raw, op, arity = unpack_from("<10sHB", mem, start)
        if not 1024 <= op < 1280 or not re.fullmatch(rb"[a-z]\w{0,8}\x00+", raw):
            continue
        entries.append(Extension(op, raw.rstrip(b"\0").decode("ascii"), arity >> 4, arity & 15,
                                 fn, ptr, image + slot - 1, image + dest))
    if (len(entries) != DRIVERS[path.name] or len({row.code for row in entries}) != len(entries)
            or len({row.register for row in entries}) != 1):
        raise ValueError(f"Unexpected SCL function registrations in {path}")
    return entries
