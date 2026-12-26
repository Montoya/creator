"""Compare Build screens and Play controls against captures of the CD game."""
import argparse
import json
import zlib
from pathlib import Path

from PIL import Image

PLACEMENTS = json.loads(Path(__file__).with_name("desktop-build.json").read_text())

FOLDERS = {
    "1024-clockdash1024": "clockdash1024",
    "800-cabintrack800": "cabintrack800",
    "1024-cabintrack1024": "cabintrack1024",
    "1024-cabinmix1024": "cabinmix1024",
    "800-cabinmix800": "cabinmix800",
    "800-cabinclock800": "cabinclock800",
    "1024-rockclock1024": "rockclock1024",
    "800-focusclock32": "focusclock32",
    "800-rockclock800": "rockclock800",
    "800-clockfocus800": "clockfocus800",
    "1024-focusclock1024": "focusclock1024",
    "1024-clockfocus16": "clockfocus16",
    "800-sortchopper": "sortchopper",
    "800-clockpilot": "clockpilot",
    "800-clockflight": "clockflight",
    "800-clockrotor": "clockrotor",
    "800-clockheli": "clockheli",
    "1024-lampglass": "lampglass",
    "800-clockglass": "clockglass",
    "800-clockride": "clockride",
    "1024-clockmirrors": "clockmirrors",
    "800-clockempty": "clockempty",
    "800-clockdash": "clockdash",
    "800-clockview": "clockview",
    "800-neighbour1": "neighbour1",
    "800-neighbour1order": "neighbour1order",
    "800-neighbour1sort": "neighbour1sort",
    "800-neighbour1before": "neighbour1before",
    "800-neighbour1early": "neighbour1early",
    "800-neighbour1return": "neighbour1return",
    "800-neighbour2": "neighbour2",
    "800-neighbour3": "neighbour3",
    "800-neighbour4": "neighbour4",
    "800-neighbour5": "neighbour5",
    "800-neighbour6": "neighbour6",
    "800-neighbour1reload": "neighbour1reload",
    "800-legacyroles": "legacyroles",
    "800-clocksites": "clocksites",
    "800-clockcars": "clockcars",
    "1024-clockwide": "clockwide",
    "800-clockstreet": "clockstreet",
    "1024-clocktown": "clocktown",
    "800-hand-tools": "hand-tools-800",
    "800-hand-focus": "hand-focus-800",
    "800-hand-keys": "hand-keys-800",
    "800-import-live": "import-live-800",
    "800-import-swap": "import-swap-800",
    "800-import-paint": "import-paint-800",
    "800-hand-out": "hand-out-800",
    "800-back-shelf": "back-shelf-800",
    "1024-back-shelf": "back-shelf-1024",
    "800-hand-pass": "hand-pass-800",
    "800-hand-world": "hand-world-800",
    "800-hand-click": "hand-click-800",
    "800-hand-move": "hand-move-800",
    "800-catalogue": "catalogue-800",
    "1024-catalogue": "catalogue-1024",
    "800-alert": "alert-800",
    "800-quit-input": "quit-input-800",
    "1024-alert": "alert-1024",
    "1024-quit-input": "quit-input-1024",
    "800-my-box": "my-box-800",
    "800-shelf-pick": "shelf-pick-800",
    "1024-my-box": "my-box-1024",
    "800-edits": "edits",
    "1024-edits": "edits-1024-16",
    "1024-cards": "cards-1024-16",
    "800-vehicle": "vehicle-800-32",
    "800-combined": "combined",
    "800-shortcuts": "shortcuts",
    "800-reopened": "reopen-stack",
    "800-truck": "reopen-truck",
    "800-multiple": "multiple",
    "800-instructions": "instructions",
    "1024-instructions": "instructions-1024-16",
    "800-instruction-keys": "instruction-keys-800",
    "800-drag": "drag",
    "800-climb": "climb",
    "800-key-timing": "key-timing",
    "800-key-overlap": "key-overlap",
    "800-key-modifiers": "key-modifiers",
    "800-stackbuttons": "stackbuttons",
    "800-stackshift": "stackshift",
    "800-stacklock": "stacklock",
    "800-mouse-camera": "mouse-camera-800",
    "1024-mouse-camera": "mouse-camera-1024",
    "800-mouse-edge": "mouse-edge",
    "800-roadclass": "roadclass-800",
    "1024-linkclass": "linkclass-1024",
    "800-dressclass": "dressclass-800",
    "800-chooseclass": "chooseclass-800",
    "1024-moveclass": "moveclass-1024",
    "800-firstbuild": "firstbuild-800",
    "800-steerroad": "steerroad",
    "800-swaps": "swaps800",
    "1024-swaps": "swaps1024",
    "800-aimsave": "aimsave800",
    "1024-aimsave": "aimsave1024",
    "800-bullseye": "bullseye",
    "1024-bullseyehi": "bullseyehi",
    "1024-bullseyetrack": "bullseyetrack",
    "1024-bullseyeflight": "bullseyeflight",
    "1024-bullseyelanding": "bullseyelanding",
    "1024-bullseyepool": "bullseyepool",
    "800-salvolo": "salvolo",
    "1024-salvohi": "salvohi",
    "800-radioroad": "radioroad",
    "1024-radioflight": "radioflight",
    "800-steeringclock": "steeringclock",
    "800-extra-buttons": "extra-buttons",
    "800-target-keys": "target-keys",
    "800-target-repeat": "target-repeat",
    "800-right-edits": "right-edits",
    "1024-middle-menu": "middle-menu-1024",
    "800-right-menu": "right-menu-800",
    "1024-advanced": "advanced-1024",
    "800-advanced": "advanced-800",
    "1024-version": "version-1024",
    "800-version": "version-800",
    "800-key-change": "key-change",
    "1024-instruction-keys": "instruction-keys-1024",
    "800-key-paint": "key-paint",
    "800-key-motion": "key-motion",
    "800-key-priority": "key-priority-800",
    "1024-key-priority": "key-priority-1024",
    "800-tower": "tower-800",
    "1024-tower": "tower-1024",
    "800-camera": "camera-800-disc",
    "1024-camera": "camera-1024",
    "800-ball": "ball-800",
    "1024-ball": "ball-1024",
    "800-lens": "lens-800",
    "1024-lens": "lens-1024",
    "800-powered": "powered-800",
    "1024-powered": "powered-1024",
    "800-monitor-return": "monitor-return-800",
    "800-monitor-hit": "monitor-hit-800",
    "1024-monitor-hit": "monitor-hit-1024",
    "800-fuse": "fuse-800",
    "1024-fuse": "fuse-1024",
    "800-wand": "wand-800",
    "1024-wand": "wand-1024",
    "800-props": "props-800",
    "1024-props": "props-1024",
    "800-joints": "joints-800",
    "1024-joints": "joints-1024",
    "800-springs": "springs-800",
    "1024-springs": "springs-1024",
    "800-fixedback": "fixedback-800",
    "800-driverback": "driverback-800",
    "800-dash": "dash-800",
    "1024-dash": "dash-1024",
    "800-wheel": "wheel-800",
    "1024-wheel": "wheel-1024",
    "800-ignition1": "ignition1",
    "800-ignition3": "ignition3",
    "1024-ignition4": "ignition4",
    "800-street": "street-800",
    "1024-street": "street-1024",
    "800-runway": "runway-800",
    "1024-runway": "runway-1024",
    "800-sweep": "sweep-800",
    "800-chords": "chords-800",
    "1024-chords": "chords-1024",
    "800-turn": "turn-800",
    "1024-turn": "turn-1024",
    "800-tap": "tap-800",
    "1024-tap": "tap-1024",
    "800-palms": "palms-800",
    "1024-palms": "palms-1024",
    "1024-sweep": "sweep-1024",
    "800-lamps": "lamps-800",
    "1024-lamps": "lamps-1024",
    "800-walkway": "walkway-800",
    "1024-walkway": "walkway-1024",
    "800-cabin": "cabin-800",
    "1024-cabin": "cabin-1024",
    "800-prompt": "prompt-800",
    "800-noweb": "noweb-800",
    "1024-noweb": "noweb-1024",
    "800-prompt-disc": "prompt-800-disc",
    "1024-prompt": "prompt-1024",
    "800-targetbuttons": "targetbuttons",
    "800-targetedge": "targetedge800",
    "1024-targetedge": "targetedge1024",
    "800-edges": "edgecontrols800",
    "1024-edges": "edgecontrols1024",
    "800-examkeys": "examkeys800",
    "1024-examkeys": "examkeys1024",
    "800-nav": "navigation",
    "800-aim": "targets",
    "800-early": "early-orbit",
    "1024-nav": "navigation-1024",
    "1024-aim": "targets-1024-disc",
    "800-day": "static-play",
    "800-pin": "pins",
    "800-studs": "studs",
    "800-rocker": "rocker-800",
    "1024-rocker": "rocker-1024",
    "800-return": "reopen-play",
    "800-repeat": "repeat-play",
    "800-sliders": "sliders-800",
    "1024-sliders": "sliders-1024",
    "800-figure": "figure-800",
    "1024-figure": "figure-1024",
    "800-place": "puttwo",
    **{width+"-"+key:key+width+("-disc" if camera=="disc" else "")
       for key,run in PLACEMENTS.items() for width,camera in run.get("camera",{}).items()},
    "800-action": "action-800",
    "1024-action": "action-1024",
    "800-charges": "charges",
    "1024-charges": "charges-1024",
    "800-charge": "single-charge",
    "800-unlit": "unlit",
    "800-stock9-disc": "stock9-disc",
    "800-chargepoint": "chargepoint-disc",
    **{f"800-stock{i}": f"stock{i}" for i in range(10)},
}

def play_window(width):
    return (283,32,475,354) if width==800 else (363,41,608,453)


def controls_only(profile,screen):
    if profile.endswith(("-dash","-cabin")):
        return screen not in ("open","before")
    return screen in ("monitors","monitor-zoom","monitor-right") or (profile.endswith("-rocker") and screen in ("right","again"))


def sample(path,width,screen,profile=""):
    with Image.open(path) as original:
        if original.size != (width,width*3//4):
            raise ValueError(f"Unexpected screen size in {path}")
        image=original.convert("RGB")
        if not controls_only(profile,screen):
            return image.tobytes()
        # The two simulations are running in real time. Compare the
        # surrounding desktop and leave moving objects to the tick tests.
        x,y,w,h=play_window(width)
        boxes=[(0,0,width,y),(0,y,x,y+h),(x+w,y,width,y+h),(0,y+h,width,image.height)]
        return b"".join(image.crop(box).tobytes() for box in boxes)


def repeated_checks(frames,guest,checks):
    # These checks reuse Windows captures, so they do not increase the
    # count of distinct screen comparisons. The later frmError window is
    # unscaled. Its changing Play background is outside the crop.
    for width,folder,n,crc in [
        (800,"dialoginput",121,0x78eba490),(1024,"dialoginputhd",117,0xd0c5de88),
    ]:
        with Image.open(frames/f"alert-{width}"/"reloaded.png") as image:
            actual=image.convert("RGB").tobytes()
            if image.size!=(260,208) or zlib.crc32(actual)!=crc:
                raise ValueError(f"Incorrect second website alert in {width} layout")
        if guest:
            pos=(width-260)//2
            with Image.open(guest/folder/f"{n:03d}.png") as image:
                wanted=image.convert("RGB").crop((pos,pos,pos+260,pos+208))
                if wanted.tobytes()!=actual:
                    raise ValueError(f"Reloaded alert differs from {folder}/{n}")
    for name,(folder,n,crc) in checks["1024-nav"].items():
        actual=sample(frames/"navigation-batch5-1024"/(name+".png"),1024,name)
        if f"{zlib.crc32(actual):08x}"!=crc:
            raise ValueError(f"Camera view changed after a slow update at {name}")
        if guest and actual!=sample(guest/folder/f"{n:03d}.png",1024,name):
            raise ValueError(f"Camera view differs from {folder}/{n}")
    print("Both reloaded warnings and",len(checks["1024-nav"]),"batched camera views matched")


def main():
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--frames",type=Path,default=Path("analysis/frames"))
    cli.add_argument("--guest",type=Path,help="Also require byte equality with the local Windows PNGs")
    cli.add_argument("--only",action="append",help="Limit to a profile or screen, e.g. 1024-16 or 800-32/build. Repeat to add more")
    cli.add_argument("--extra",action="store_true",help="Include the reloaded warnings and slow navigation replay")
    args=cli.parse_args()
    checks=json.loads(Path(__file__).with_name("desktop-frames.json").read_text())
    subset=checks
    if args.only:
        subset={}
        for item in args.only:
            profile,_,screen=item.partition("/")
            if profile not in checks:cli.error(f"Unknown display profile {profile}")
            if screen and screen not in checks[profile]:cli.error(f"Unknown screen {item}")
            subset.setdefault(profile,{}).update({screen:checks[profile][screen]} if screen else checks[profile])
    total=complete=controls=0
    for profile,images in subset.items():
        width=int(profile.split("-")[0])
        for screen,(folder,frame,checksum) in images.items():
            subdir=FOLDERS.get(profile, "game-" + profile)
            web=args.frames/subdir/(screen+".png")
            actual=sample(web,width,screen,profile)
            digest=f"{zlib.crc32(actual):08x}"
            if digest!=checksum:
                raise ValueError(f"{web} differs from the CD reference ({digest} vs {checksum})")
            if args.guest:
                native=args.guest/folder/f"{frame:03d}.png"
                if sample(native,width,screen,profile)!=actual:
                    raise ValueError(f"{web} differs from {native}")
            total+=len(actual)//3
            if controls_only(profile,screen):controls+=1
            else:complete+=1
        print(profile,"matched",", ".join(images))
    print(f"{total:,} RGB pixels in {complete} complete screens and {controls} sets of Play controls")
    if args.extra:repeated_checks(args.frames,args.guest,checks)


if __name__=="__main__":
    main()
