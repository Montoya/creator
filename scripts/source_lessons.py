"""List the original DemoShield lesson triggers and their DBD offsets."""
from collections import Counter, defaultdict
import json
import textwrap

import trainer

KINDS = {0: "Line", 1: "Picture", 2: "Text", 3: "Button", 5: "Hotspot",
         7: "Event", 8: "Movie", 11: "Group"}
TRIGGERS = {4: "Click", 7: "Right click", 16: "Enter", 17: "Alternate entry",
            18: "Leave", 19: "Pointer enters", 20: "Pointer leaves"}
OPERATIONS = {131: "Hide", 132: "Enable", 133: "Disable", 143: "Show"}
EFFECTS = {100: "Slide left edge", 101: "Slide right edge", 110: "Wipe from right",
           111: "Wipe from left", 112: "Wipe from top", 113: "Wipe from bottom",
           114: "Wipe from top right", 115: "Wipe from top left",
           116: "Wipe from bottom right", 117: "Wipe from bottom left",
           118: "Vertical blinds", 119: "Horizontal blinds",
           172: "Pattern dissolve", 173: "Random dissolve"}


def raw_listing(data, offset):
    return "\n".join(f"{offset+j:08x}   {data[j:j+20].hex(' ')}" for j in range(0, len(data), 20))


def index_lessons(db):
    source = trainer.trainer / "creator.dbd"
    book = json.loads((trainer.out / "scenes.json").read_bytes())
    data = source.read_bytes()
    positions = {}
    assets, streams, scenes = trainer.directory(data, positions)
    chapters = list(scenes)
    assert chapters == list(book["scenes"])
    db.group("lessons", "Wizard Trainer", "DemoShield lesson pages, actions and scene order")
    counts = Counter()
    used = set()
    for page, name in enumerate(chapters):
        items = book["scenes"][name]
        key = "lessons/" + name
        body = scenes[name]
        start = positions["scenes", name]
        number = trainer.u16(body, 0)
        assert len(items) == number
        props = book["flow"][name]
        duration = props["duration"]
        stage = book["stage"]
        lines = [f'Scene "{name}"', f"  Stage {stage['width']} × {stage['height']}     Time {duration} ms",
                 f"  Background {props['background']}     Escape exits"]
        geometry = ["Offset     Type         X    Y    W    H    Start    Leave   Name", ""]
        dialog = []
        raw = [f"Scene header   {name}", raw_listing(body, start)]
        for stream_name in (name + "Property", "SECRET_NATIVE_RECT"):
            raw += ["", stream_name, raw_listing(streams[stream_name], positions["streams", stream_name])]
        photos = {}
        native = {0x4054a0, 0x436480}
        port = {"trainer"}
        queries = []
        p = 2
        total = clicks = 0

        def goto(target):
            current = next(s for s in chapters if s.lower() == target.lower())
            db.link(key, "lessons/" + current, "Goes to", "Reached from")
            return f'GoTo("{current}")'

        def resource(symbol, ext):
            ident = (symbol.lower(), ext)
            info = assets[ident]
            used.add(ident)
            details = (f"{info['w']} × {info['h']}    DBD 0x{info['offset']:08x}"
                       if ext == "bmp" else info["file"])
            photos[info["id"]] = f'{info["id"]:4d}   {ext.upper()}   {symbol:<29} {details}'
            return info

        resource(props["background"], "bmp")
        if "next" in props:
            lines.append(f"  At {duration} ms   " + goto(props["next"]))
        else:
            lines.append("  Wait for input at the end")
        for i, item in enumerate(items):
            kind = body[p]
            label, p = trainer.cstr(body, p+1)
            assert (kind, label) == (item["kind"], item["name"])
            sid = name + str(i)
            stream = streams[sid]
            offset = positions["streams", sid]
            records = []
            desc = trainer.node(label, kind, stream, records)
            # The imported page applies GDI sizing and movie time conversion
            # after decoding. Events must retain their original order and values.
            assert desc.get("events", {}) == {int(k): v for k, v in item.get("events", {}).items()}
            events = defaultdict(list)
            for pos, trigger, opcode, rec in records:
                if opcode == 130:
                    assert rec == b"\x03\x00\x82\x00\x00\x00"
                    counts["emptyRecords"] += 1
                    continue
                events[trigger].append((offset + pos, opcode, rec[4:]))
            assert events.keys() == desc.get("events", {}).keys()
            title = KINDS[kind]
            x, y, w, h = item["box"]
            begin = item.get("start", 0)
            end = item.get("leave", item.get("finish", 0))
            status = "".join(" " + prop for prop in ("hidden","disabled") if item.get(prop))
            geometry.append(f"{offset:08x}   {title:9} {x:4} {y:4} {w:4} {h:4} {begin:8} {end:8}   {label}{status}")
            raw.extend(["", f"{title}  {label}   ({len(stream)} bytes)", raw_listing(stream, offset)])
            queries.append(label)
            if "text" in item:
                words = item["text"].replace("\r", "")
                dialog += [f"{offset:08x}   {label}", "", *[textwrap.fill(s, 68) for s in words.splitlines()], ""]
                port.add("lettering")
            if "resource" in item:
                resource(item["resource"], "avi" if kind == 8 else "bmp")
            if kind == 8:
                native.update([0x41a820, 0x41a980, 0x40bf40, 0x40c0c0])
                port.update(["player", "film"])
                lines += ["", f'{offset:08x}   Movie "{item["resource"]}"  at ({x}, {y})  {begin}–{end} ms']
            if kind == 0:
                native.update([0x420690, 0x420b60])
                port.add("lesson-arrow")
            if kind in (1, 3):
                native.add(0x40ae10)
            if item.get("animation"):
                native.add(0x40a440)
            for trigger, actions in events.items():
                counts["lessonTriggers"] += 1
                if trigger in (4, 7):
                    clicks += 1
                condition = item.get("condition")
                clause = ""
                if trigger in (16, 17) and condition:
                    clause = " if " + condition + (" = 0" if trigger == 16 else " <> 0")
                lines.extend(["", f'{label}   {TRIGGERS[trigger]}{clause}'])
                for address, code, payload in actions:
                    total += 1
                    v = trainer.action(code, payload)
                    if code in OPERATIONS:
                        native.update([0x439100, 0x4393b0])
                        visible = code in (131, 143)
                        native.add(0x439420 if visible else 0x439550)
                        interval = trainer.u32(payload, 0)
                        immediate = visible and interval & 0x80000000
                        if visible:
                            interval &= 0x7fffffff
                            native.add(0x405800 if immediate else 0x4050f0)
                        command = f'{OPERATIONS[code]}("{v}")'
                        if interval:
                            command += f" for {interval} ms"
                            native.update([0x406c90, 0x406cf0])
                            counts["highlights"] += 1
                        if immediate:
                            command += "    // immediate paint flag"
                    elif code in EFFECTS:
                        port.add("transitions")
                        if code < 110:
                            native.add(0x43e490)
                        elif code < 120:
                            native.update([0x43d570, 0x43d640])
                            if code in (118, 119):
                                native.add(0x43dda0)
                        else:
                            native.add(0x43c1a0)
                        millis = item.get("enter", begin) - begin if trigger == 16 else item.get("finish", 0)
                        command = f"{EFFECTS[code]}   {millis} ms"
                    elif code == 123:
                        command = "Exit()"
                    elif code == 124:
                        command = goto(v)
                    elif code == 145:
                        command = f"{v[0]} = {v[1]}"
                    elif code in (180, 181):
                        target = chapters[page + (1 if code == 180 else -1)]
                        command = goto(target) + ("    // next" if code == 180 else "    // previous")
                    elif code == 188:
                        clip = resource(v[0], "wav")
                        command = f'PlaySound("{clip["file"]}", channel {v[1]})'
                        port.add("track")
                    elif code == 189:
                        clip = resource(v[0], "avi")
                        command = f'PlayMovie("{clip["file"]}", {v[1]}, {v[2]})'
                        native.update([0x438820, 0x40bf40, 0x40c0c0])
                        port.update(["player","film"])
                    else:
                        raise ValueError((name, address, code))
                    lines.append(f"  {address:08x}  {code:3d}   {command}")
        assert p == len(body)
        catalog = ["  ID   Type  Name                          Source", ""]
        catalog.extend(photos[k] for k in sorted(photos))
        tabs = [("Actions", "\n".join(lines)), ("Layout", "\n".join(geometry))]
        if dialog:
            tabs.append(("Text", "\n".join(dialog)))
        tabs += [("Media", "\n".join(catalog)), ("Records", "\n".join(raw))]
        detail = (f"{number} objects and {total} actions. The first column gives hexadecimal file offsets. "
                  "Numbers before commands are the original action codes. Times use the lesson clock.")
        db.add("lessons", name, name, f"{page+1:03}", detail,
               f"tutorial/creator.dbd · 0x{start:08x}", tabs, " ".join(queries + dialog + catalog))
        for addr in sorted(native):
            target = f"demo32.exe/{addr:08x}"
            if target in db.items:
                db.link(key, target, "DemoShield player", "Trainer lessons")
        for module in sorted(port):
            db.link(key, "port/" + module, "Web implementation", "Trainer lessons")
        counts.update(lessons=1, lessonActions=total, lessonObjects=number, lessonClicks=clicks)
    db.counts.update(counts, lessonMedia=len(assets), referencedMedia=len(used))
