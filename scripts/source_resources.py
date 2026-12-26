"""Link original Win32 resource blocks, VB5 calls and context help."""
import base64
from collections import defaultdict
import io
import json
from pathlib import Path
import re
import struct
import textwrap
import wave

from PIL import Image
import pefile


def index_resources(db, root):
    art = Path("public/art")
    timers = json.loads((art / "timers.json").read_bytes())
    operations = json.loads((root / "operations.json").read_bytes())
    layouts = json.loads((root / "layouts.json").read_bytes())
    exe = pefile.PE(str(root / "game/creator.exe"), fast_load=True)
    exe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY["IMAGE_DIRECTORY_ENTRY_RESOURCE"]])
    blocks = {}
    for group in exe.DIRECTORY_ENTRY_RESOURCE.entries:
        for item in group.directory.entries:
            key = str(item.name or item.id)
            blocks[group.id, key] = item.directory.entries[0].data.struct

    def read(record):
        return exe.get_data(record.OffsetToData, record.Size)

    def location(record, relative=0):
        rva = record.OffsetToData + relative
        return (f"Creator.exe · file 0x{exe.get_offset_from_rva(rva):08x}"
                f" · VA 0x{exe.OPTIONAL_HEADER.ImageBase + rva:08x}")

    db.group("pictures", "Interface pictures", "Windows bitmaps, icons and mouse pointers")
    db.group("strings", "Messages", "The UTF-16 string table in Creator.exe")
    db.group("help", "Wizard help", "WinHelp pop-ups and spoken context numbers")
    drawings = {}
    texts = {}
    for (kind, name), entry in blocks.items():
        data = read(entry)
        if kind == 6:  # RT_STRING packs 16 strings, each with a length in UTF-16 code units.
            offset = 0
            for n in range(16):
                count, = struct.unpack_from("<H", data, offset)
                begin = offset
                offset += 2 + count * 2
                if not count:
                    continue
                number = str((int(name) - 1) * 16 + n)
                message = data[begin+2:offset].decode("utf-16-le")
                assert message == timers["messages"][number]
                texts[number] = (message, location(entry, begin),
                                 f"Block {name}, slot {n}, {count} UTF-16 units", data[begin:offset])
        if kind not in (2, 12, 14):
            continue
        meta = []
        if kind == 2:
            label = "Bitmap"
            # Decode the original DIB. The browser's imported artwork can
            # contain a transparent colour or a form-specific stretch.
            image = Image.open(io.BytesIO(data), formats=["DIB"]).convert("RGB")
            buf = io.BytesIO()
            image.save(buf, "PNG", compress_level=2)
            png = buf.getvalue()
        else:
            label = "Cursor" if kind == 12 else "Icon"
            size, index = struct.unpack_from("<IH", data, 14)
            picture = blocks[1 if kind == 12 else 3, str(index)]
            data = read(picture)
            assert len(data) == size
            meta.append(f"{label} image {index}     {location(picture)}")
            if kind == 12:
                x, y = struct.unpack_from("<HH", data)
                assert [x, y] == timers["hotspots"]["wand"]
                meta.append(f"Hotspot          ({x}, {y})")
                data = data[4:]
            # LOGO and icon 1 have different records with identical payloads.
            if name == "LOGO":
                assert data == read(blocks[3, "30001"])
            file = {"LOGO": "creator-icon", "1": "creator-icon", "WAND": "wand", "ZBRICK": "brick-cursor"}[name]
            png = (art / (file + ".png")).read_bytes()
        length, = struct.unpack_from("<I", data)
        if length == 12:
            w, h, planes, bpp = struct.unpack_from("<4H", data, 4)
            description = ["BITMAPCOREHEADER", "", f"bcWidth          {w}", f"bcHeight         {h}",
                           f"bcPlanes         {planes}", f"bcBitCount       {bpp}"]
        else:
            assert length == 40
            w, h, planes, bpp, encoding = struct.unpack_from("<iiHHI", data, 4)
            description = ["BITMAPINFOHEADER", "", f"biWidth          {w}", f"biHeight         {h}",
                           f"biPlanes         {planes}", f"biBitCount       {bpp}",
                           f"biCompression    {encoding}"]
        assert planes == 1
        height = abs(h) // (1 if kind == 2 else 2)
        assert struct.unpack_from(">II", png, 16) == (w, height)
        header = [
            f"{label:<17}{name}", f"Size             {w} × {height} pixels",
            f"Depth            {bpp} bits per pixel",
            f"Data             {len(data):,} bytes",
            *meta, "", *description, "",
            data[:length].hex(" ", 4)
        ]
        drawings[name] = (label, w, height, bpp, png, location(entry), "\n".join(header))
    exe.close()

    calls = defaultdict(list)
    sites = 0
    for proc, rows in operations.items():
        owner = "vb/" + proc
        if owner not in db.items:
            continue
        for row in rows:
            target = row.get("argument")
            pc = row["pc"]
            if row.get("bitmap"):
                names = [key for key in row["bitmap"] if key]
                note = row["name"] + "." + row["field"] + " = " + row.get("source", "")
                relation = "Picture assignments"
            elif row.get("op") != "global":
                continue
            elif row["name"] == "LoadResString":
                number = str(target)
                assert number in texts
                key = "strings/" + number
                db.link(owner, key, "Messages", "Read by")
                calls[key].append(f"{pc}  {proc}   LoadResString({number})")
                continue
            elif row["name"] == "LoadResPicture":
                pattern = re.escape(target).replace(r"\{width\}", r"(?:800|1024)").replace(r"\{n\}", r"\d+")
                names = [s for s in drawings if re.fullmatch(pattern, s, re.I)]
                assert names, (proc, row)
                note = f'LoadResPicture("{target}")'
                relation = "Picture loads"
            else:
                continue
            sites += 1
            for name in names:
                assert name in drawings
                key = "pictures/" + name
                db.link(owner, key, relation, "Assigned by" if row.get("bitmap") else "Loaded by")
                calls[key].append(f"{pc}  {proc}   {note}")

    def references(key):
        return "\n".join(sorted(set(calls[key]))) or "No matching call in the recovered procedures."

    for name, (kind, w, h, bpp, png, place, header) in drawings.items():
        key = "pictures/" + name
        detail = f"{kind} · {w} × {h} · {bpp} bits per pixel"
        if any("{n}" in site for site in calls[key]):
            detail += ". A numbered load matches the name pattern. Its loop can select a subset."
        db.add("pictures", name, name, f"{w} × {h}", detail, place,
               [("Picture", header), ("Call sites", references(key))], kind)
        db.pages["pictures"][key]["png"] = base64.b64encode(png).decode("ascii")
        for source, dest in (("800", "1024"), ("1024", "800")):
            other = name.replace(source, dest)
            if other != name and other in drawings:
                db.link(key, "pictures/" + other, "Other screen size")
    for number, (message, place, detail, encoded) in texts.items():
        key = "strings/" + number
        db.add("strings", number, message.strip(), number, detail, place, [
            ("Message", message), ("Call sites", references(key)),
            ("UTF-16", "\n".join(textwrap.wrap(encoded.hex(" ", 2), 59)))])
    db.counts.update(pictures=len(drawings), bitmaps=sum(row[0] == "Bitmap" for row in drawings.values()),
                     pictureSites=sites, linkedPictures=sum(bool(calls["pictures/"+n]) for n in drawings),
                     messages=len(texts))

    # The dispatch procedure takes a string literal or a value chosen
    # earlier in the caller. Six minifigure buttons read a form field.
    help_data = timers["help"]
    topics = help_data["topics"]
    for proc, page in db.pages["vb"].items():
        code = page["tabs"][0][1]
        if "Call Module.sub_5B0550(" not in code:
            continue
        for line in code.splitlines():
            def topic(number, note):
                key = "help/" + str(number)
                assert str(number) in topics
                db.link(proc, key, "Wizard topics", "Referenced by")
                calls[key].append(f"{proc[3:]}\n  {line.strip()}{note}\n")

            for num in re.findall(r'"(10\d{3})"', line):
                topic(num, "")
            if "WhatsThisHelpID" in line and "but_minifig_sound" in line:
                for control in layouts["frmMinifig"]:
                    if control["name"] == "but_minifig_sound":
                        topic(control["help"], "\n  " + control["key"] + " from the form layout")
    for number, words in topics.items():
        key = "help/" + number
        sound = f"wav/help/{number}.wav"
        with wave.open(str(root / "game" / sound)) as voice:
            channels = voice.getnchannels()
            hz = voice.getframerate()
            bits = voice.getsampwidth() * 8
            duration = voice.getnframes() / hz
        detail = f"{sound} · {duration:.2f} s · {hz:,} Hz · {bits} bit · {channels} channel"
        title = textwrap.shorten(words, width=64, placeholder="…")
        db.add("help", number, title, number, detail, "CTXLEGO.HLP · HELP_CONTEXTPOPUP", [
            ("Help", "\n".join(textwrap.fill(s, 68) for s in words.splitlines())),
            ("Call sites", references(key)),
            ("Display", f'{help_data["font"]}   {help_data["points"]:g} pt   {help_data["color"]}')], words)
        db.link(key, "vb/Module.sub_5B0550", "Help dispatcher", "Spoken topics")
        db.link(key, "port/help", "Web implementation", "Wizard topics")
    db.counts.update(helpTopics=len(topics), linkedTopics=sum(bool(calls["help/"+n]) for n in topics))
