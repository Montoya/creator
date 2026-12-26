"""Prepare optional local BoxedWine reference runs, or collect their saves.

Start with a clean full installation already made in the guest. The ZIPs
are only for the QA server. Nothing is added to the public web resources.
"""
import argparse
import json
import re
import shutil
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from install_check import verify

windows = Path("analysis/windows")
data = windows / "Boxedwine-26R2-Web-build28/www/data"
drive = "home/username/.wine/drive_c/"
content = drive + "Program Files/LEGO Media/Constructive/CREATOR/Content/"
saves = windows / "saves"

# On Win9x, the viewer expects the 8.3 spelling of .VRT inside a path.
# Wine preserves its case and SS3DLEGO looks for the upper-case suffix.
# Copy the application into the guest's volatile layer before launching.
startup = r"""@echo off
C:
cd "\Program Files\LEGO Media\Constructive\CREATOR"
regsvr32 /s MCIWNDX.OCX
echo MCIWNDX %ERRORLEVEL%
regsvr32 /s C:\windows\system32\TEGODS.OCX
echo TEGODS %ERRORLEVEL%
reg add "HKCU\Software\Wine\Direct3D" /v renderer /t REG_SZ /d gdi /f
reg add "HKCU\Software\Wine\Direct3D" /v DirectDrawRenderer /t REG_SZ /d gdi /f
set WINE_D3D_CONFIG=renderer=gdi
copy C:\local\CreatorCase.exe CreatorCase.exe
reg add "HKCR\.vrt" /v "Content Type" /t REG_SZ /d application/x-superscape /f
mkdir C:\TEMP
set TEMP=C:\TEMP
set TMP=C:\TEMP
set WINEDEBUG=+loaddll,+process,+seh
CreatorCase.exe
echo Exited %ERRORLEVEL%
pause
"""

def staged_application():
    original=Path("analysis/game/creator.exe").read_bytes()
    offset=0x12442
    title="creator.vrt\0".encode("utf-16le")
    if original[offset:offset+len(title)] != title:
        raise ValueError("Unexpected Creator build. Check the VRT path in the supplied disc.")
    altered=bytearray(original)
    altered[offset:offset+len(title)]="creator.VRT\0".encode("utf-16le")
    assert [i for i,(a,b) in enumerate(zip(original, altered)) if a != b] == [0x12452,0x12454,0x12456]
    return altered

def prepare(installation,mfc):
    if not (data / "TinyCore15Wine11.0-web.zip").is_file():
        raise FileNotFoundError(f"Unpack the optional BoxedWine 26R2 Web build in {windows}")
    if mfc.read_bytes()[:2]!=b'MZ':
        raise ValueError("Specify a local 32-bit MFC40.DLL")
    summary=verify(installation)
    if summary["differences"] or summary["matched"]!=1715:
        raise ValueError("This guest installation differs from the imported disc. Run scripts/install_check.py")
    target=data/"installed.zip"
    if target.resolve()!=installation.resolve():
        shutil.copyfile(installation,target)
    with ZipFile(data/"mfc.zip","w",compression=ZIP_DEFLATED) as archive:
        archive.write(mfc,drive+"windows/system32/MFC40.DLL")
    with ZipFile(data/"pathcase.zip","w",compression=ZIP_DEFLATED) as archive:
        archive.writestr(drive+"local/CreatorCase.exe",staged_application())
    with ZipFile(data/"softwin.zip","w") as archive:
        archive.writestr("softwin.bat",startup.replace("\n","\r\n"))
    # The isolated guest has no web browser. Use a missing program for
    # the Windows association to exercise the failure path locally.
    handler=r'reg add "HKCR\htmlfile\shell\open\command" /ve /t REG_SZ /d C:\local\Unavailable.exe /f'
    blocked=startup.replace('\nCreatorCase.exe\n','\n'+handler+'\nCreatorCase.exe\n')
    with ZipFile(data/"noweb.zip","w") as archive:
        archive.writestr("noweb.bat",blocked.replace("\n","\r\n"))
    print("Verified",summary["matched"],"installed files and prepared local reference overlays")

def plan(name,width,depth,actions,duration,layer=None,interval=3,scale=True,viewer=False,program="softwin",timing=False,click_delay=None):
    layers=["pathcase","mfc","installed"]
    if viewer:layers.insert(0,"viewfront-tool")
    if layer:layers.insert(0,layer)
    scaled=[]
    for time,op,*point in actions:
        if scale and op in ("click","move","double","jump"):
            point[:2]=[round(n*width/800) for n in point[:2]]
        scaled.append([time,op,*point])
    script=dict(width=width,bpp=depth,interval=interval,duration=duration,
                program="viewfront-view" if viewer else program,overlay=layers,actions=scaled)
    if timing:script["timing"]=timing
    if click_delay:script["clickDelay"]=click_delay
    (windows/(name+".json")).write_text(json.dumps(script,indent=1)+"\n")

def vb_math():
    # Isolate the CD's VB5 and slider routines. The test program
    # runs alone without modifying the installed game.
    with ZipFile(data/"vbcalcprog.zip","w",compression=ZIP_DEFLATED) as z:
        z.write(windows/"vbcalc.exe",drive+"local/vbcalc.exe")
    with ZipFile(data/"vbcalc.zip","w") as z:
        z.writestr("vbcalc.bat","@echo off\r\nC:\\local\\vbcalc.exe\r\necho Complete %ERRORLEVEL%\r\npause\r\n")
    for name,mode in [("vbcalc","st-jit"),("vbcalcslow","st")]:
        config=dict(program="vbcalc",overlay=["vbcalcprog","installed"],
                    width=800,bpp=32,mode=mode,duration=60,interval=5)
        (windows/(name+".json")).write_text(json.dumps(config,indent=1)+"\n")

def viewer_files():
    # The helper corrects the order of the two guest windows after
    # frmViz.SetFocus. Only recordings that show the monitors use it.
    with ZipFile(data/"viewfront-tool.zip","w",compression=ZIP_DEFLATED)as archive:
        archive.write(windows/"viewfront.exe",drive+"local/viewfront.exe")
    with ZipFile(data/"viewfront-view.zip","w")as archive:
        start=startup.replace('\nCreatorCase.exe\n','\nstart /b /min C:\\local\\viewfront.exe\nCreatorCase.exe\n')
        archive.writestr('viewfront-view.bat',start.replace('\n','\r\n'))

def target_driver_plans():
    # After a pending Target, return from Standard immediately or
    # attach to a driver and reopen the list. Compare both with an
    # ordinary switch back to Build, where the pick survives.
    actions=[[19,"click",14,27],[95,"move",15,78]]
    def press(t,x,y):
        actions.extend([[t-1,"jump",x,y],[t,"down","left"],[t+.26,"up","left"],[t+1,"jump",8,81]])
    press(100,245,56)
    for i,t in enumerate((112,151,211)):
        press(t,658,446)
        actions.append([t+2,"jump",532,336])
        if i==2:
            press(t+5,186,51)
        else:
            press(t+5,151,234)
            if not i:press(t+14,402,144)
            else:
                press(t+14,661,144)
                press(t+25,235,165)
                press(t+34,402,144)
        delta=20 if not i else 42 if i==1 else 13
        press(t+delta,532,336)
        press(t+delta+8,734,421)
    for w,depth in ((800,32),(1024,16)):
        plan('targetdriver'+str(w),w,depth,actions,239,interval=2,viewer=True,timing="navigation")

def target_return_plans():
    # Selecting Standard clears the waiting pick, but 936 still has
    # the last preview coordinates. An orbit reveals the stored centre.
    actions=[[19,"click",14,27],[95,"move",15,78]]
    def press(t,x,y):
        actions.extend([[t-.85,"jump",x,y],[t,"down","left"],[t+.22,"up","left"],[t+1,"jump",8,81]])
    press(100,245,56)
    for i,t in enumerate((112,158)):
        press(t,658,446)
        actions.extend([[t+2,"jump",532,336],[t+3,"jump",461,402]])
        press(t+5,151,234)
        if not i:press(t+14,402,144)
        else:
            press(t+14,531,144)
            press(t+22,151,234)
            press(t+31,402,144)
        delta=38 if i else 20
        press(t+delta,423,439)
        press(t+delta+8,734,421)
    for w,depth in ((800,32),(1024,16)):
        plan('targetreturn'+str(w)+('r' if w==800 else ''),w,depth,actions,212,interval=2,viewer=True,timing="navigation")

def viewer_plans():
    target_driver_plans()
    target_return_plans()
    target_panel_plans()
    # Confirm the navigation strip stays visible. Zoom and pan light up
    # while pressed and the standard camera remains stationary.
    focus=[
        [19,"click",14,27],[101,"move",28,25],[112,"click",245,56],[119,"move",7,86],
        [133,"click",151,234],[146,"move",7,186],[155,"move",354,423],[159,"down","left"],
        [161,"up","left"],[166,"move",9,65],[174,"move",693,450],[179,"down","left"],
        [181,"up","left"],[185,"move",9,65]]
    visit=[
        [195,"move",402,144],[199,"down","left"],[199.35,"up","left"],[206,"move",9,65],
        [222,"click",150,234],[231,"move",9,65],[239,"move",531,144],[243,"down","left"],
        [243.35,"up","left"],[248,"move",9,65],[258,"click",228,398],[265,"move",9,65],
        [272,"click",180,47]]
    plan("focus800",800,16,focus+visit,285,viewer=True)
    plan("focus1024",1024,32,focus+visit,285,viewer=True)
    plan("focus32",800,32,focus,207,viewer=True)
    plan("focus16",1024,16,focus,207,viewer=True)
    # Same two holds with the console and script clocks recorded.
    # The smaller layout can need a Toy Box visit to advance the
    # clocks in Build before the first ignition draws random numbers.
    plan("clockfocus16",1024,16,focus,195,interval=1,viewer=True,timing="console")
    plan("clockfocus800",800,16,opening_actions()+[[t+9,*a] for t,*a in focus[4:]],
         204,interval=1,viewer=True,timing="console")
    for w,tag in [(800,"32"),(1024,"1024")]:
        plan("focusclock"+tag,w,32,[[t+18 if t>=100 else t,*a] for t,*a in focus],
             213,interval=1,viewer=True,timing="console")
    panel_plans()
    timed_panels()
    driver_views()
    driver_views("street")
    driver_views("runway")
    driver_views("walkway")
    radio_views()
    if not Path("analysis/frames/camera-800/scene.zip").exists():return
    save_pairs("camera",[("camera-800/scene","w","myworlds")],Path("analysis/frames"))
    actions=[
        [19,"click",14,27],[98,"move",26,78],[107,"click",152,364],[113,"move",5,1],
        [121,"click",145,268],[130,"move",595,135],[137,"click",594,135],[148,"move",1,1],
        [155,"click",231,163],[160,"move",1,1]]
    for scenario,layer in (("rideback","cabin"),("fixedback","camera")):
        if layer=="cabin" and not Path("analysis/frames/cabin-800/scene.zip").exists():continue
        steps=actions.copy()
        for label,t,x,y,_ in json.loads(Path(__file__).with_name("desktop-ride.json").read_text()):
            if layer=="camera" and label.endswith("attach"):y=145
            steps.extend([[t-3,"move",x,y],[t,"down","left"],[t+.24,"up","left"],[t+3,"move",4,76]])
        plan(scenario,800,32,steps,365,layer,interval=2,viewer=True)
        if layer=="cabin":
            steps=actions.copy()
            for _,t,x,y,_ in json.loads(Path(__file__).with_name("desktop-driverback.json").read_text()):
                steps.extend([[t-3,"move",x,y],[t,"click",x,y]])
            plan("driverback",800,32,steps,360,layer,interval=2,viewer=True)
    for _,t,x,y,*rest in json.loads(Path(__file__).with_name("desktop-tower.json").read_text()):
        actions.extend([[t-4,"move",x,y],[t,"down","left"],[t+.23,"up","left"],[t+4,"move",11,75]])
    plan("fixedcam",800,32,actions,416,"camera",viewer=True)
    plan("fixedwide",1024,16,actions,416,"camera",viewer=True)
    lens_plans()

def lens_plans():
    # Use the same stationary camera, mount, landmarks and monitor.
    for large,source in enumerate(("fixedcam","fixedwide")):
        camera=json.loads((windows/(source+".json")).read_text())
        width=camera["width"]
        actions=[a for a in camera["actions"] if a[0]<220]
        for label,t,op,x,y in json.loads(Path(__file__).with_name("desktop-lens.json").read_text()):
            # Give the guest time to resume drawing after switching
            # views. Its VB5 controls can respond before the viewer.
            if not large or t>396:t+=36
            if op=="click":
                at=[round(z*width/800) for z in (x,y)]
                actions.extend([[t-3,"move",*at],[t,"down","left"],[t+.23,"up","left"],[t+3,"move",1,1]])
            else:
                left,top=(679,576) if large else (530,450)
                if op=="tilt":
                    left,top=(755,574) if large else (589,448)
                    op="left"
                actions.extend([[t-3,"move",left,top],[t,"down",op],[t+4,"jump",left+x,top+y],
                                [t+18,"up",op],[t+21,"move",1,1]])
        plan("lensdelay" if large else "lenswait",width,camera["bpp"],actions,553,"camera",interval=1.5,scale=False,viewer=True)

def ignition_plans():
    # Point at the wheel, torso, engine block, another part of the
    # driver and the chassis. Coordinates address actual detail meshes.
    for label,points in [
        ("ignition1",[(520,214),(524,200),(519,206),(527,201),None,(524,214)]),
        ("ignition3",[(520,214),(524,200),(519,206),(527,201),(524,214),None,(520,214)]),
        ("ignition4",[(662,275),(674,255),(664,264),(676,257),(670,274),None,(662,275)]),
    ]:
        large=label=="ignition4"
        width,depth=(1024,16) if large else (800,32)
        early=label=="ignition1"
        def at(t,x,y,op="jump"):
            return [t,op,round(x*width/800),round(y*width/800)]
        actions=[at(19,14,27,"click"),at(114,9,1,"move"),at(122,152,364,"click"),
                 at(126,1,1,"move"),at(140,145,268,"click"),at(150,595,135,"move"),
                 at(156,594,135,"click"),at(160,1,1,"move"),at(169,231,163,"click"),at(173,1,1,"move")]
        for i,point in enumerate(points):
            t=189+i*(24 if early else 20)
            actions.extend([at(t-3,243,55),[t,"down","left"]])
            if early:
                actions.append([t+.2,"up","left"])
                if point:actions.extend([[t+.42,"jump",*point],[t+.59,"down","left"],[t+.82,"up","left"]])
                actions.extend([[t+1,"jump",4,76],at(t+13,175,55),[t+16,"down","left"],
                                [t+16.22,"up","left"],[t+18,"jump",4,76]])
            else:
                actions.extend([[t+.25,"up","left"],at(t+.55,12,74)])
                if point:actions.extend([[t+1.55,"jump",*point],[t+1.76,"down","left"],[t+2.28,"up","left"]])
                actions.extend([[t+3,"jump",4,76],at(t+12,175,55),[t+14,"down","left"],
                                [t+14.26,"up","left"],[t+16,"jump",4,76]])
        plan(label,width,depth,actions,332 if early else 328,"street",interval=1,viewer=large,scale=False,timing="pick")

def radio_views():
    # Aerial controls travel with the vehicle, without a minifigure.
    # Exercise the keyboard both alone and with two held keys.
    root=Path("analysis/frames")
    def click(t,x,y):
        return [[t-3,"jump",x,y],[t,"down","left"],[t+.24,"up","left"],[t+3,"jump",4,76]]
    intro=[
        [19,"click",14,27],[98,"move",26,78],[107,"click",152,364],[113,"move",5,1],
        [121,"click",145,268],[130,"move",595,135],[137,"click",594,135],[148,"move",1,1],
        [155,"click",231,163],[160,"move",4,76],*click(176,240,55),*click(210,151,233),
        *click(224,531,145),*click(237,77,438)]
    road=[
        [243,"hold","ArrowUp"],[247,"hold","ArrowRight"],[248.25,"release","ArrowRight"],
        [253,"hold","ArrowLeft"],[254.25,"release","ArrowLeft"],[259,"release","ArrowUp"],
        *click(265,232,398),[270,"hold","Space"],[271.2,"release","Space"],
        [276,"hold","ArrowDown"],[282,"release","ArrowDown"],[285,"key","ArrowRight",403],
        [288,"key","Space",420]]
    flight=[
        [243,"hold","ArrowUp"],[245,"hold","ArrowRight"],[246.15,"release","ArrowUp"],
        [248.2,"release","ArrowRight"],[251,"hold","ArrowLeft"],[254.25,"release","ArrowLeft"],
        [256,"hold","ArrowDown"],[258.5,"release","ArrowDown"],*click(265,232,398),
        [271,"hold","Space"],[273,"release","Space"],[276,"hold","ArrowLeft"],
        [277,"hold","ArrowUp"],[278.4,"release","ArrowUp"],[280,"release","ArrowLeft"],
        [284,"key","ArrowRight",424],[288,"key","ArrowDown",466]]
    finish=click(295,232,446)+click(306,74,367)+click(316,232,350)+click(327,189,54)
    for name,scene,width,bpp,actions in [("radioroad","radiocar",800,32,road),
                                         ("radioflight","radioair",1024,16,flight)]:
        stem=scene+"-800/scene"
        if not (root/(stem+".zip")).is_file():continue
        save_pairs(scene,[(stem,"w","myworlds")],root)
        plan(name,width,bpp,intro+actions+finish,336,scene,interval=1,viewer=True,timing="steering")

def driver_views(name="wheel"):
    # Keep the menu and the 3D viewer in each capture. The street,
    # runway and walkway recordings also include sustained key presses.
    root = Path("analysis/frames")
    if not (root / (name+"-800/scene.zip")).is_file():
        return
    save_pairs(name, [(name+"-800/scene","w","myworlds")], root)
    if name=="street":ignition_plans()
    actions = [
        [19,"click",14,27],[98,"move",26,78],[107,"click",152,364],[113,"move",5,1],
        [121,"click",145,268],[130,"move",595,135],[137,"click",594,135],[148,"move",1,1],
        [155,"click",231,163],[160,"move",4,76]]
    steps = json.loads(Path(__file__).with_name("desktop-"+name+".json").read_text())
    for _,t,x,y,*_ in steps:
        if x in ("hold","release"):
            actions.append([t,x,y])
        elif isinstance(x,str):
            actions.append([t,"key",x,y])
        else:
            actions.extend([[t-3,"jump",x,y],[t,"down","left"],[t+.24,"up","left"],[t+3,"jump",4,76]])
    for width,bpp in ((800,32),(1024,16)):
        plan(name+str(width),width,bpp,sorted(actions,key=lambda a:a[0]),steps[-1][1]+10,name,interval=2,viewer=True)

    if name=="street":
        # Board the car as in street800, then exercise the shared
        # keyboard and form writes before and after the turn.
        steering=[a for a in actions if a[0]<=227]+[
            [229,"hold","ArrowUp"],[229,"jump",77,438],[232,"down","left"],[232.24,"up","left"],
            [235,"jump",4,76],[235.8,"release","ArrowUp"],[240,"key","ArrowLeft",131],
            [246,"key","ArrowRight",139],[251,"hold","Shift"],[253,"jump",735,421],[256,"down","left"],
            [256.24,"up","left"],[259,"jump",4,76],[260,"release","Shift"],[263,"jump",735,421],
            [266,"down","left"],[266.24,"up","left"],[269,"jump",4,76],[272,"hold","Control"],
            [273,"jump",735,421],[276,"down","left"],[276.24,"up","left"],[279,"jump",4,76],
            [280,"release","Control"],[287,"hold","ArrowRight"],[288.4,"release","ArrowRight"],
            [296,"hold","ArrowLeft"],[297.4,"release","ArrowLeft"],[302,"jump",232,398],
            [305,"down","left"],[305.24,"up","left"],[308,"jump",4,76],[312,"key","Space",175],
            [318,"hold","ArrowDown"],[321,"release","ArrowDown"],[327,"key","ArrowLeft",238],
            [331,"key","ArrowRight",228],[338,"key","Space",170],[344,"jump",232,446],[347,"down","left"],
            [347.24,"up","left"],[350,"jump",4,76],[354,"jump",74,367],[357,"down","left"],
            [357.24,"up","left"],[360,"jump",4,76],[366,"jump",232,350],[369,"down","left"],
            [369.24,"up","left"],[372,"jump",4,76],[379,"jump",189,54],[382,"down","left"],
            [382.24,"up","left"],[385,"jump",4,76]]
        plan("steerroad",800,32,steering,390,name,interval=1,viewer=True,timing="steering")
    if name=="runway":
        # The same preview can pick a moving part before activating
        # the lens. Toggle the lights twice, then press a different part.
        flight=json.loads((windows/"runway1024.json").read_text())["actions"]
        probes=[[t if t==19 else t+21,*keys] for t,*keys in flight if t<=221]
        for t,x,y in [(258,301,217),(274,680,186),(294,301,217),(310,692,157),(333,255,70)]:
            probes.extend([[t-3,"jump",x,y],[t,"down","left"],[t+.24,"up","left"],[t+3,"jump",5,97]])
        plan("lampglass",1024,16,probes,343,name,interval=1,viewer=True,timing="pick",scale=False)

def track_plans(actions):
    # Capture automatic Track as well as User control for each actor.
    # The earlier mixed trip picked Track after taking manual control.
    # Use the same saved world, opening position and joystick state.
    inputs=actions.copy()
    for t,x,y in [
            (176,245,57),(190,151,233),(205,401,290),(219,232,447),
            (236,76,438),(248,73,367),(260,235,169),(275,661,145),
            (289,232,447),(302,76,438),(314,73,367),(326,236,170),(338,404,145)]:
        inputs.extend([[t-3,"jump",x,y],[t,"down","left"],[t+.24,"up","left"],[t+3,"jump",4,76]])
    for width,bpp in ((800,32),(1024,16)):
        plan(f"cabintrack{width}",width,bpp,inputs,349,"cabin",interval=1,viewer=True,timing="console")

def panel_plans():
    for scene in ("dash","cabin","pilot","walker"):
        if scene!="dash":
            if not Path("analysis/frames/cabin-800/scene.zip").exists():continue
            if scene=="cabin":
                save_pairs("cabin",[("cabin-800/scene","w","myworlds")],Path("analysis/frames"))
            actions=[
                [19,"click",14,27],[98,"move",26,78],[107,"click",152,364],[113,"move",5,1],
                [121,"click",145,268],[130,"move",595,135],[137,"click",594,135],[148,"move",1,1],
                [155,"click",231,163],[160,"move",1,1]]
            names={"cabin":("cabin","cabinwide"),
                   "pilot":("pilotpane","pilotwide"),
                   "walker":("walknear","walkwide")}[scene]
            layer="cabin"
        else:
            actions=[[19,"click",14,27],[99,"move",20,17]]
            names=("dashpanels","dashwide")
            layer=None
        source="gauges" if scene in ("pilot","walker") else scene
        steps=json.loads(Path(__file__).with_name("desktop-"+source+".json").read_text())
        if scene=="cabin":
            # Leave the viewer in Play so the last post-draw sample
            # can check the free camera after dismounting.
            track_plans(actions)
            holds=actions.copy()
            for label,t,x,y,*_ in steps:
                if label!="build":
                    holds.extend([[t-3,"jump",x,y],[t,"down","left"],[t+.24,"up","left"],[t+3,"jump",4,76]])
            for width,bpp in [(800,32),(1024,16)]:
                plan(f"cabinmix{width}",width,bpp,holds,481,layer,interval=1,viewer=True,timing="console")
        if scene=="walker":steps[2][2:4]=[661,145]
        for _,t,x,y,*_ in steps:
            actions.extend([[t-3,"move",x,y],[t,"down","left"],[t+.24,"up","left"]])
            if scene=="dash":actions.append([t+3,"move",4,76])
        for name,width,depth in zip(names,[800,1024],[32,16]):
            plan(name,width,depth,actions,steps[-1][1]+15,layer,interval=2,viewer=True)
        if scene=="cabin":
            plan("cabinclock800",800,32,[r for r in actions if r[0]<=480],
                 481,layer,interval=1,viewer=True,timing="console")

def tower_actions(width):
    steps=json.loads(Path(__file__).with_name('desktop-tower.json').read_text())
    actions=[
        [19,"click",14,27],[105,"click",152,274],[111,"click",237,418],
        [115,"click",237,418],[122,"click",158,437],[132,"move",552,254],
        [148,"move",11,68],[161,"click",235,166],[168,"move",11,70],
    ]
    for _,time,x,y,*_ in steps:
        actions.extend([[time,"click",x,y],[time+5,"move",11,75]])
    if width==1024:
        for action in actions:action[2:]=[round(n*width/800) for n in action[2:]]
        # Fixed-size thumbnails. The bottom card ends before y=559.
        actions[4][3]=522
    return actions

def shelf_plans():
    poses=json.loads(Path(__file__).with_name("desktop-shelf.json").read_text())

    def sequence(key,width=800):
        def point(x,y):return [round(x*width/800),round(y*width/800)]
        own=key=="saved"
        def click(t,x,y):
            if (width==1024 or key in ("picks","returnSteps")) and 233<=x*800/width<=241 and 414<=y*800/width<=421:
                # The first click arms a timer. Give it time to fire once.
                return [[t-.32,"move",x,y],[t,"down","left"],[t+.23,"up","left"]]
            return [[t,"click",x,y]]
        first={"visits":[90,4,4],"picks":[95,5,72],"saved":[93,5,72],"returnSteps":[92,16,79]}[key]
        actions=[[19,"click",*point(14,27)],[first[0],"move",*point(*first[1:])]]
        park=point(14,88) if key=="visits" else point(12,110)
        if key=="returnSteps":park=point(16,80)
        limit=18 if key=="visits" and width==800 else None
        for i,(_,x,y) in enumerate(poses[key][:limit]):
            t=106+(12 if own or key=="returnSteps" else 10)*i
            actions.extend(click(t,*point(x,y)))
            actions.append([t+(5 if own else 4),"move",*park])
        if own:
            # Take all six LCA/BMP pairs before the deletion test.
            actions.append([290,"overlay"])
            if width==1024:
                for i,(_,x,y) in enumerate(poses["erase"]):
                    t=302+12*i
                    actions.extend(click(t,x,y))
                    actions.append([t+5,"move",*park])
        return actions

    for name,width,duration,key in [
        ("shelfback",800,352,"returnSteps"),("shelfbackhd",1024,352,"returnSteps"),
        ("shelftravel",800,294,"visits"),("shelfholdhd",1024,420,"visits"),
        ("shelfpick",800,350,"picks"),("ownscroll",800,300,"saved"),("ownscrollhd",1024,492,"saved"),
    ]:
        plan(name,width,32 if width==800 else 16,sequence(key,width),duration,interval=2,scale=False)

    # The first visit before clicking and the button held on entry
    # produce distinct placements. Save both via the My Toy Box panel.
    choose=[
        [19,"click",14,27],[101,"move",16,80],[110,"click",614,305],
        [117,"move",16,80],[126,"click",153,269],[136,"click",65,347],
        [148,"click",145,276],[155,"move",16,80],[164,"click",242,52],
        [175,"move",16,80]]
    enter=choose+[
        [184,"click",188,54],[192,"move",16,80]]
    save=[
        [226,"move",483,254],[235,"click",483,254],[241,"move",16,80],
        [251,"click",232,163],[260,"click",153,369],[270,"click",69,204],
        [280,"click",69,348],[286,"move",16,80],[298,"overlay"]]
    plan("handmove",800,32,enter+[
        [201,"move",483,236],[208,"move",491,241],[216,"click",491,241]]+save,305,interval=2)
    plan("handclick",800,32,enter+[
        [202,"click",483,236],[211,"move",16,80],[219,"move",491,241]]+save,305,interval=2)
    plan("handout",800,32,enter+[
        [202,"move",483,236],[214,"jump",16,80],[224,"move",26,84],
        [236,"move",483,236],[246,"jump",250,303],[258,"key","F6",205],
        [268,"jump",483,236],[280,"key","F7",210],[290,"jump",16,80],
        [302,"key","Escape",220],[314,"key","F4",230],[326,"move",16,80],
        [336,"click",232,163],[346,"click",153,369],[358,"click",69,204],
        [368,"click",69,348],[375,"move",16,80],[387,"overlay"]],396,interval=2)
    for key,x,y in (("handleft",250,303),("handbelow",508,406)):
        plan(key,800,32,enter+[
            [202,"move",483,236],[214,"jump",x,y],[226,"key","Escape",220],
            [238,"key","F4",230],[250,"move",16,80],[260,"click",232,163],
            [270,"click",153,369],[282,"click",69,204],[292,"click",69,348],
            [299,"move",16,80],[311,"overlay"]],320,interval=2)
    cross=[
        [178,"move",525,207],[190,"move",16,80],[203,"click",188,54],
        [211,"move",16,80],[220,"move",483,236],[229,"click",483,236],
        [240,"move",16,80],[250,"click",145,276],[255,"move",16,80],
        [264,"click",242,52],[271,"move",16,80],[280,"click",188,54],
        [286,"move",16,80],[295,"move",483,236],[307,"click",483,236],
        [318,"move",16,80]]
    question=choose[:4]+[
        [119,"click",247,533],[126,"click",153,269],[136,"click",65,204],
        [148,"click",145,270]]+choose[7:]
    plan("handpass",800,32,choose+cross,328,interval=2)
    plan("handworld",800,32,question+cross,328,interval=2)
    plan("handfocus",800,32,[
        [19,"click",14,27],[98,"move",16,80],[110,"click",614,305],[116,"move",16,80],
        [122,"key","F7",232],[134,"key","F6",232],[146,"click",153,269],[152,"move",16,80],
        [158,"key","F7",232],[170,"click",65,347],[176,"move",16,80],[182,"key","F6",232],
        [194,"click",145,276],[200,"move",16,80],[206,"key","F7",232],[218,"move",483,236],
        [230,"key","F6",232],[242,"key","F7",232],[254,"move",16,80],[266,"key","F6",232],
        [278,"key","F7",232],[290,"key","Escape",232],[302,"move",491,241],[314,"key","F7",232],
        [326,"key","Escape",232],[338,"move",16,80],[350,"key","F7",232],[362,"key","F3",232]],374,interval=2)
    for key in ("handtools","handkeys"):
        commands=[[19,"click",14,27],[98,"move",16,80]]
        for i,(_,x,y,*other) in enumerate(poses[key]):
            t=110+12*i
            action=[t,"key",y,121] if x=="key" else [t,"move",y,*other] if x=="move" else [t,"click",x,y]
            commands.extend([action,[t+6,"move",16,80]])
        plan(key,800,32,commands,110+12*len(poses[key]),interval=2)


def background_plans():
    # The unscaled confirmation and error forms can remain open in Play.
    # These use desktop pixels, including when the error form is reloaded.
    def live(name,width,seconds,actions,program="softwin"):
        plan(name,width,32 if width==800 else 16,actions,seconds,scale=False,interval=2,program=program)
    world_question=[
        [19,"click",14,27],[98,"move",26,78],[109,"click",614,305],
        [114,"move",1,1],[120,"click",247,533],[134,"move",14,88],
        [146,"click",152,274],[151,"move",14,88],[162,"click",158,197],
        [170,"move",552,254],[177,"move",14,88]]
    plan("fastpaint",800,32,[
        [19,"click",14,27],[105,"move",10,80],[114,"move",614,305],[117,"down","left"],
        [117.37,"up","left"],[121,"move",16,80],[127,"key","F7",214],[136,"move",16,80],
        *world_question[6:],[188,"key","Escape",170],[194,"move",6,94],[209,"move",244,53],
        [209.25,"down","left"],[209.55,"up","left"],[211,"jump",552,216],[211.3,"down","left"],
        [211.7,"up","left"],[215,"move",6,94],[225,"click",181,51],[233,"move",6,94]],240,interval=1)
    live("importlive",800,345,world_question+[
        [188,"key","Escape",170],[194,"move",6,94],[210,"click",244,53],
        [216,"move",6,94],[235,"click",552,216],[240,"move",6,94],
        [270,"click",181,51],[279,"move",6,94],[298,"click",153,369],
        [309,"click",66,343],[315,"move",6,94],[334,"overlay"]])
    live("importswap",800,360,world_question+[
        [192,"click",158,349],[197,"move",6,94],[212,"click",552,216],
        [217,"move",6,94],[237,"click",232,161],[241,"move",6,94],
        [262,"click",153,369],[271,"click",67,345],[276,"move",6,94],
        [294,"move",614,307],[302,"move",6,94],[313,"click",66,349],
        [320,"move",6,94],[346,"overlay"]])
    live("dialoginput",800,242,[
        [19,"click",14,27],[103,"move",4,88],[116,"click",51,544],[124,"move",4,88],
        [133,"click",151,272],[137,"move",4,88],[148,"click",354,434],[152,"move",4,88],
        [163,"click",228,52],[172,"move",4,88],[186,"key","Escape"],[193,"move",4,88],
        [202,"click",544,211],[211,"move",4,88],[225,"click",51,544],[229,"move",4,88]],"noweb")
    live("dialoginputhd",1024,268,[
        [19,"click",18,35],[103,"move",5,113],[116,"click",65,696],[124,"move",5,113],
        [133,"click",193,348],[137,"move",5,113],[148,"click",453,556],[152,"move",5,113],
        [163,"click",292,67],[172,"move",5,113],[186,"key","Escape",None],[193,"move",5,113],
        [202,"click",689,260],[211,"move",4,88],[225,"click",65,697],[229,"move",4,88],
        [248,"click",545,518],[254,"move",4,88]],"noweb")
    live("quitinput",800,230,[
        [19,"click",14,27],[98,"move",26,78],[109,"click",614,305],[114,"move",1,1],
        [120,"key","F7",210],[132,"click",743,548],[135,"move",1,1],[153,"key","Escape",100],
        [159,"move",1,1],[164,"click",151,272],[167,"move",4,88],[176,"click",354,434],
        [179,"move",4,88],[188,"key","F7",180],[195,"click",225,54],
        [197,"move",4,88],[208,"click",469,216],[219,"move",4,88]])
    live("quitturnhd",1024,298,[
        [19,"click",18,35],[98,"move",33,100],[109,"click",786,390],[114,"move",1,1],
        [120,"click",316,682],[137,"move",951,701],[147,"down","left"],[147.24,"up","left"],
        [153,"move",1,1],[172,"key","Escape",150],[184,"click",193,348],[190,"move",5,110],
        [207,"click",453,556],[213,"move",5,110],[231,"key","F7",290],[254,"click",287,68],
        [261,"move",5,110],[277,"click",611,268],[284,"move",5,110]])


def lesson_plans():
    # Reuse the web routes so all clicks (including right-click)
    # hit exactly the same point on the 480 x 353 lesson stage.
    # These real seconds include guest startup and movie playback.
    times={
        "firstbuild": [146,202,218,234,248,264,305,319,335,379,390,404,418,460,471,
            483,498,540,554,569,587,613,627,641,655,671,688,704,750,765],
        "moveclass": [146,184,211,232,256,271,307,345,358,388,401,413,443,456,463,
            470,477,484,491,498,505,516,527,534,541,548,559,570,577,584,
            591,602,613,620,627,634,641,648,655,662,673,684,691,698,705,
            712,719,730,741,748,759,801,815],
        "chooseclass": [146,177,191,206,221,237,250,267,280,372,421,502,556,604,615,
            658,671,685,702,719,755,770,784,798,842,856,868,909,928,967,
            981,1041,1055],
        "dressclass": [146,159,199,211,223,235,247,260,276,289,305,316,327,339,351,
            366,381,393,409,420,431,442,453,465,500,513,528,584,606,621,
            637,689,708,749,767,781,795,814,827,843,891,903],
        "roadclass": [146,159,197,209,221,233,246,260,303,316,329,343,362,376,390,
            405,421,437,454,468,482,524,545,566,612,636,688,708,724,740,
            762,777,798,818,834,860,874,887,904,918,959,1001,1015,1076,1125,
            1173,1211,1255,1268],
        "linkclass": [146,159,199,217,235,250,271,290,305,323,341,355,375,395,408,
            429,449,464,487,600,678,724,737,783,796,809,822,835,852,870,
            887,911,926,941,957,974,990,1006,1029,1069,1117,1157,1170],
    }
    routes=json.loads(Path(__file__).with_name("desktop-lessons.json").read_text())
    assert routes.keys()==times.keys()
    for name,lessons in routes.items():
        wide=name in ("moveclass","linkclass")
        left,top=(429,91) if wide else (279,32)
        actions=[
            [19,"click",18,35] if wide else [19,"click",14,27],
            [99,"move",1,1],
            [108,"click",120,406] if wide else [108,"click",94,317],
            [113,"move",4 if wide else 3,1],
        ]
        clicks=[r for rows in lessons.values() for r in rows if len(r)>2 and r[2] is not None]
        assert len(clicks)==len(times[name]),name
        for time,(_,target,x,y,*button) in zip(times[name],clicks):
            actions.append([time,"click",left+x,top+y,*button])
            actions.append([time+3,"move",left+3,top+2])
        plan(name+("wide" if wide else ""),1024 if wide else 800,
             16 if wide else 32,actions,times[name][-1]+17,interval=2,scale=False)

def prompt_plans():
    # The VB shell resizes the toolbar. frmExit and DemoShield use
    # their own unscaled client coordinates at both resolutions.
    for width,bpp in [(800,32),(1024,16)]:
        large=width==1024
        def point(x,y):return [round(x*width/800),round(y*width/800)]
        cancel=[611,303] if large else [469,216]
        start=[19,"click",*point(14,27)]
        move=lambda t:[t,"move",1,1]
        plan("noexternalhd" if large else "noexternal",width,bpp,[
            [19,"click",14,27],[98,"move",10,12],[110,"click",51,544],
            [117,"move",4,88],[145,"click",544,211],[153,"move",4,88]],164,program="noweb")
        edit=[start,[98,"move",*point(26,78)],[109,"click",*point(614,305)],move(114),
              [120,"key","Tab",110] if large else [120,"key","F7",210]]
        if not large:
            plan("quitcheck",width,bpp,[*edit,[132,"click",743,548],move(135),
                [153,"key","Escape",100],move(159),[176,"click",359,418],
                move(180),[188,"click",359,344],move(191)],201)
        plan("confirmtab" if large else "confirmlo",width,bpp,[
            *edit,[137,"move",*point(743,548)],[147,"down","left"],[147.24,"up","left"],
            move(153),[177,"click",*cancel],move(182),[203,"click",*point(152,274)],
            [218,"click",*point(158,197)],[231,"move",*point(552,254)],move(239),
            [263,"click",*cancel],move(273)],297,scale=False)
        plan("erasewide" if large else "erasecheck",width,bpp,[
            start,[99,"move",*point(10,17)],[111,"click",*point(155,365)],
            [116,"move",*point(10,25)],[128,"click",*point(151,274)],
            [135,"move",*point(11,30)],[147,"click",*point(70,416)],move(154),
            [173,"click",*cancel],move(177),[198,"click",*point(66,282)],move(203),
            [218,"click",*point(148,272)],move(223),[237,"click",*point(70,416)],
            move(244),[267,"click",*(cancel if large else [468,216])],move(272)],301,"pairs",scale=False)
        left,top=(429,91) if large else (279,32)
        actions=[start,move(99),[108,"click",*point(94,317)],[113,"move",*point(3,1)]]
        for t,op,x,y in [(146,"move",128,95),(157,"move",308,44),(166,"click",308,44),
                         (171,"move",2,2),(184,"move",147,136),(195,"move",141,99),
                         (206,"click",141,99),(211,"move",1,1),(248,"click",449,323),(254,"move",3,1)]:
            actions.append([t,op,left+x,top+y])
        plan("teachwide" if large else "teachsmall",width,bpp,actions,273,interval=2,scale=False)

def mouse_navigation_plans():
    # SS3DLEGO changes the middle-button state on WM_MOUSEMOVE.
    # Compare stationary clicks with the two one-pixel movements.
    for width,bpp,x,y,suffix in [(800,32,512,200,"small"),(1024,16,640,280,"wide")]:
        for moving in (False,True):
            start=[18,35] if width==1024 else [14,27]
            actions=[[19,"click",*start],[91,"move",1,1]]
            for t,op,*args in [
                [99,"jump",0,0],[105,"down","middle"],[108,"jump",-1,0],[111,"up","middle"],
                [114,"jump",0,0],[117,"jump",0,0],[121,"jump",6,6],[128,"jump",7,0],
                [139,"jump",0,0],[146,"jump",0,-13],[155,"jump",0,0],
                [163,"down"],[167,"jump",0,15],[179,"jump",0,0],
                [184,"jump",-23,0],[193,"jump",0,0],[198,"up"],
                [207,"down","right"],[213,"jump",19,-14],[225,"jump",0,0],
                [231,"jump",-28,16],[240,"jump",0,0],[245,"down"],
                [249,"jump",13,11],[259,"jump",0,0],[265,"up"],[269,"up","right"],
                [278,"jump",-11,7],[288,"jump",0,0],[295,"down","middle"],
                [297,"jump",1,0],[300,"up","middle"],[303,"jump",0,0],[307,"jump",0,0],
                [312,"jump",-138,62],[321,"key","F2",207],[337,"jump",0,0]]:
                if not moving and t in (108,297):continue
                if op=="jump":args=[x+args[0],y+args[1]]
                actions.append([t,op,*args])
            plan(("fly" if moving else "mouse")+suffix,width,bpp,actions,345,
                 interval=1,scale=False,timing="analog")
    # The origin is five pixels from the left edge. Travel across
    # that edge, over the controls and through two mode changes.
    plan("flyexit",800,32,[
        [19,"click",14,27],[91,"move",1,1],[99,"jump",288,235],[105,"down","middle"],
        [108,"jump",287,235],[111,"up","middle"],[114,"jump",288,235],[121,"jump",281,235],
        [127,"jump",288,235],[132,"jump",296,235],[138,"jump",288,235],[142,"jump",279,235],
        [145,"click",279,235],[149,"jump",288,235],[154,"jump",296,235],[160,"jump",288,235],
        [169,"key","F2",153],[184,"jump",295,235],[190,"jump",288,235],[197,"key","Home",123],
        [212,"jump",288,242],[220,"jump",288,235],[226,"jump",298,235],[231,"jump",279,235],
        [237,"jump",288,235],[246,"click",244,54],[254,"jump",288,235],[260,"jump",300,235],
        [267,"jump",288,235],[273,"click",198,54],[284,"jump",288,235],[290,"jump",299,235],
        [296,"jump",288,235],[302,"down","middle"],[306,"jump",290,235],[310,"up","middle"],
        [313,"jump",288,235],[320,"jump",296,235],[326,"jump",288,235],
    ],332,interval=2,timing="analog")

def navigation_ball_plans():
    for width,bpp in ((800,32),(1024,16)):
        large=width==1024
        ball=(679,576) if large else (530,450)
        tilt=(755,574) if large else (589,448)
        home=(942,541) if large else (735,423)
        actions=[[19,"click",14,27],[98,"move",1,1]]
        # Use a single displacement from rest. This avoids counting
        # any unknown number of intermediate cursor messages.
        for t,origin,button,dx,dy in [
            (112,ball,"right",0,62),(166,tilt,"left",0,61),
            (220,tilt,"left",0,-61),(274,ball,"left",0,-65),
            (328,ball,"right",-65,0),(382,ball,"left",9,0)]:
            x,y=origin
            actions.extend([[t-4,"move",x,y],[t,"down",button],
                            [t+7,"jump",x+dx,y+dy],[t+29,"up",button],
                            [t+32,"move",1,1],[t+39,"click",*home],[t+42,"move",1,1]])
        plan("ballwide" if large else "ballsmall",width,bpp,actions,435,interval=1.5,scale=False)
        # Some Windows runs miss an 85 ms click. Repeat with a pause
        # over Home, holding the button across a viewer update.
        repeat=[]
        for t,op,*point in actions:
            if op=="click" and t>100:
                repeat.extend([[t-2,"move",*point],[t,"down","left"],[t+1,"up","left"]])
            else:repeat.append([t,op,*point])
        plan("ballgrid" if large else "ballagain",width,bpp,repeat,435,interval=1.5,scale=False)

def wizard_plans():
    # Ask about Zoom three times. Interrupt with Zoom, the Wizard or
    # Play. The following ordinary press should perform the action.
    steps=[
        [19,"click",14,27],[94,"move",10,10],[102,"click",95,69],
        [106,"click",355,435],[111,"move",1,1],[113,"click",355,435],
        [115,"move",1,1],[123,"click",355,435],[126,"move",1,1],
        [132,"click",736,422],[138,"click",95,69],[140,"click",355,435],
        [142,"click",95,69],[144,"click",355,435],[146,"move",1,1],
        [158,"click",736,422],[164,"click",95,69],[166,"click",355,435],
        [168,"click",241,90],[169,"move",1,1],[180,"click",241,90],
        [183,"move",1,1],[194,"click",190,90],[200,"move",1,1]]
    for width,bpp in ((800,32),(1024,16)):
        plan("wandstopwide" if width==1024 else "wandstop",width,bpp,steps,208,interval=1)

def opening_actions():
    # Wait for the original greeting. Opening and closing the Toy Box
    # also gives the two clocks a chance to advance before Play.
    return [
        [19,"click",14,27],[95,"move",16,70],[104,"click",154,270],
        [106,"move",16,82],[110,"click",233,165],[112,"move",16,80],
        [121,"click",245,55],[128,"move",18,82]]

def timed_panels():
    # Record the clock while opening the live previews. Earlier runs
    # moved the pointer across the panel. The later ones use a single
    # move message before the press, to minimise the guest's event load.
    start=opening_actions()
    for width,bpp,edge,y in [(800,32,222,56),(1024,16,284,72)]:
        intro=[[t,op,round(x*width/800),round(v*width/800)] for t,op,x,v in start[:6]]
        rocker=[[121,"click",edge,y],[126,"move",15,92],[131,"click",edge+1,y],
                [136,"move",12,91],[153,"click",edge+1,y],[158,"move",13,93]]
        plan("rockclock"+str(width),width,bpp,intro+rocker,174,interval=1,scale=False,timing="console")
    first=[[134,"move",151,234],[136,"down","left"],[136.27,"up","left"],[139,"move",6,86]]
    def drag_in(steps,span,hold):
        result=start+first
        for t,x,y in steps:
            result.extend([[t-span,"move",x,y],[t,"down","left"],
                           [t+hold,"up","left"],[t+span,"move",6,86]])
        return result
    view=drag_in([(152,531,145),(167,151,234),(184,661,144)],3,.27)
    view.extend([[199,"move",232,398],[202,"down","left"],[202.3,"up","left"],
                 [205,"move",6,86],[219,"click",188,55],[224,"move",16,80]])
    ride=drag_in([(149,663,144),(162,231,399),(177,231,446),(189,229,349),(202,188,55)],2,.31)
    for name,actions,duration in [("clockview",view,226),("clockride",ride,209)]:
        plan(name,800,32,actions,duration,interval=1,viewer=True,timing="opening")

    def presses(steps):
        result=start.copy()
        for t,x,y in steps:
            result.extend([[t-3,"jump",x,y],[t,"down","left"],
                           [t+.24,"up","left"],[t+3,"jump",4,76]])
        return result
    truck=presses([(136,151,234),(151,661,144),(166,231,399),(177,231,446),(192,189,54)])
    for name,width,bpp in [("clockglass",800,32),("clockmirrors",1024,16)]:
        plan(name,width,bpp,truck,203,interval=1,viewer=True,timing="console")
    impact=presses([(136,151,234)])+[[207,"jump",151,234],[209,"jump",6,78]]
    plan("sortchopper",800,32,impact,211,interval=1,viewer=True,timing="order")
    spectator=presses([(168,151,234),(180,531,145),(194,151,234),(206,661,144),
                       (222,231,399),(234,189,54)])
    plan("clockempty",800,32,spectator,242,interval=1,viewer=True,timing="console")
    # The last column is empty after the two crashes in this recording.
    # Pressing it leaves the panel open until the Standard button.
    dash=presses([(137,151,234),(156,531,145),(174,151,234),(190,661,144),
                  (209,79,438),(222,232,398),(235,232,446),(249,232,350),
                  (262,78,370),(275,236,170),(291,657,290),(309,75,439),
                  (321,232,399),(333,232,448),(345,232,350),(357,74,367),
                  (370,234,171),(387,406,145),(402,189,54)])
    plan("clockdash",800,32,dash,410,interval=1,viewer=True,timing=True)
    # Keep the final Standard view in Play for the last camera sample.
    plan("clockdash1024",1024,16,[r for r in dash if r[0]<398],397,
         interval=1,viewer=True,timing="console")
    # Compare a steering key with the VB forms which write marker 15.
    # Hold modifiers clear of the mouse press and release boundaries.
    steering=presses([(139,151,234),(154,661,144),(167,79,438),(200,735,421),
                      (213,735,421),(224,735,421),(238,101,78),(252,101,78),
                      (280,735,421),(302,74,367),(315,189,54)])
    steering.extend([[177,"key","Space",189],[184,"key","ArrowRight",130],
                     [195,"hold","Shift"],[204,"release","Shift"],
                     [219,"hold","Control"],[229,"release","Control"],
                     [264,"key","ArrowUp",812],[271,"key","ArrowLeft",161],
                     [275,"hold","Shift"],[284,"release","Shift"],[291,"key","Space",195]])
    plan("steeringclock",800,32,sorted(steering),324,interval=1,viewer=True,timing="steering")

    # The button and key order is the same in these two runs.
    # Selection depends on which drivers are still in the opening.
    def cockpit(delay):
        clicks=presses([(131,151,234),(145 if delay else 144,659,292),(159,79,438),(179,232,398),
                        (194,232,446),(204,232,350),(213,78,370),(220,188,54)])
        keys=[[166,"hold","ArrowUp"],[167.1,"release","ArrowUp"],[170,"hold","ArrowRight"],
              [171.7,"release","ArrowRight"],[174,"key","Space",310],
              [185,"hold","ArrowDown"],[186.5,"release","ArrowDown"],
              [188,"hold","ArrowLeft"],[189,"release","ArrowLeft"]]
        return (start if delay else start[:-1])+sorted(
            [[round(t+delay,2),*r]for t,*r in clicks[len(start):]+keys])
    plan("clockpilot",800,32,cockpit(17),241,interval=1,viewer=True,timing="order")
    plan("clockflight",800,32,cockpit(0),225,interval=1,viewer=True,timing="console")

    # Switch to the driver's eye before requesting control.
    def helicopter(first,lead):
        clicks=presses([(first,151,234)]+[(t-lead,x,y)for t,x,y in [
            (144,659,292),(154,232,398),(166,79,438),(189,232,446),(198,232,350),(209,188,54)]])
        keys=[[174,"hold","ArrowUp"],[175.5,"release","ArrowUp"],
              [182,"hold","ArrowRight"],[184,"release","ArrowRight"]]
        if lead:clicks[len(start)][0]=124
        return start[:-1]+sorted(clicks[len(start):]+[[t-lead,*r]for t,*r in keys])
    plan("clockrotor",800,32,helicopter(131,0),216,interval=1,viewer=True,timing="flight")
    plan("clockheli",800,32,helicopter(126,9),206,interval=1,viewer=True,timing="flight")

def timed_drives():
    start=opening_actions()
    drives=[
        ("clocksites",800,32,155,166),("clockcars",800,32,200,208),
        ("clockwide",1024,16,215,220),("clockstreet",800,16,248,255),
        ("clocktown",1024,32,232,240)]
    for name,width,bpp,end,duration in drives:
        actions=start+[[end,"click",188,54],[duration,"move",16,80]]
        plan(name,width,bpp,actions,duration,interval=1,timing=True if name=="clocksites" else "opening")

def form_controls():
    # The version card retains its 800-mode parent while scaling its
    # children. The non-client setup and the pointer park are unscaled.
    small=[[19,"click",14,27],[95,"move",5,72]]
    large=[[19,"click",18,35],[90,"move",5,5]]
    version=[
        [121,"click",69,167,"right"],[125,"jump",14,83],[136,"hold","Shift"],[139,"click",69,167,"right"],
        [143,"jump",14,83],[145,"release","Shift"],[157,"click",128,221,"left"],[161,"jump",14,83],
        [168,"key","Escape",195],[182,"click",148,274,"left"],[186,"jump",14,83],[193,"hold","Shift"],
        [196,"click",69,462,"right"],[200,"jump",14,83],[202,"release","Shift"],
        [212,"click",154,176,"left"],[216,"jump",14,83],[223,"hold","Shift"],[226,"click",69,167,"right"],
        [230,"jump",14,83],[232,"release","Shift"],[240,"click",157,452,"left"],[244,"jump",14,83],
        [254,"click",68,463,"left"],[258,"jump",14,83]]
    for width,depth,start,suffix in [(800,32,small,""),(1024,16,large,"1024")]:
        initial=[[106,"click",195,351],[110,"move",18,113]] if suffix else [[106,"click",153,269],[110,"move",12,110]]
        clicks=[[t,op,*(round(n*width/800)for n in p[:2]),*p[2:]] if op=="click" else [t,op,*p] for t,op,*p in version]
        plan("mediainfo"+suffix,width,depth,start+initial+clicks,268,scale=False)
    clicks=small.copy()
    for i,(x,y) in enumerate([
        [153,269],[68,349],[69,167],[68,462],[233,162],[154,364],[67,273],[233,162],[208,313],[736,318],
        [246,53],[244,545],[194,55],[169,535],[129,567],[169,535],[208,313],[736,318]]):
        t=116+14*i
        clicks.extend([[t,"click",x,y,"right" if i<16 else "middle"],[t+5,"jump",14,85]])
    plan("rightmenus",800,32,clicks,371)
    plan("middlecontrols",1024,16,large+[
        [117,"jump",195,351],[119,"down","right"],[121,"jump",195,462],[123,"up","right"],
        [125,"jump",12,92],[138,"click",195,351,"middle"],[142,"jump",16,96],
        [153,"click",82,445,"middle"],[157,"jump",16,96],[166,"jump",88,210],[168,"down","middle"],
        [170,"jump",90,592],[172,"up","middle"],[174,"jump",12,92],[185,"click",88,592,"middle"],
        [189,"jump",16,96],[201,"click",295,207,"middle"],[205,"jump",16,96],
        [217,"click",216,685,"middle"],[221,"jump",16,96],[234,"click",167,719,"middle"],
        [238,"jump",16,96],[250,"click",216,685,"middle"],[254,"jump",16,96],
        [267,"click",315,65,"middle"],[271,"jump",16,96],[285,"click",243,65,"middle"],[289,"jump",16,96],
        [304,"click",269,394,"middle"],[308,"jump",16,96],[320,"click",941,398,"middle"],
        [324,"jump",16,96]],340,scale=False)
    # Choose acts on MouseDown. The stand-alone dialog recording
    # allows a longer selection press before the colour change.
    plan("auxhold",800,32,[
        [19,"click",14,27],[93,"move",26,78],[103,"jump",169,535],[110,"down","right"],
        [121,"jump",284,486],[127,"up","right"],[138,"jump",169,535],[145,"down","middle"],
        [155,"jump",284,486],[161,"up","middle"]],168,interval=2)
    plan("auxdialog",800,32,[
        [19,"click",14,27],[98,"move",26,78],[106,"jump",614,305],[109,"down","left"],
        [109.36,"up","left"],[114,"move",1,1],[120,"key","F7",218],[135,"click",743,548,"right"],
        [141,"jump",20,78],[154,"click",469,216,"right"],[160,"jump",20,78],
        [174,"click",743,548,"middle"],[180,"jump",20,78],[194,"click",469,216,"middle"],
        [199,"jump",20,78],[210,"click",151,272,"right"],[216,"jump",20,78],
        [226,"click",158,197,"middle"],[234,"move",552,254],[247,"jump",20,78],
        [259,"click",469,216,"right"],[265,"jump",20,78]],284,interval=2)
    plan("retarget",800,32,[
        [19,"click",14,27],[96,"move",26,78],[110,"click",658,446],[124,"click",658,446],
        [137,"jump",614,305],[143,"click",614,305],[149,"jump",22,76],[163,"click",354,434],
        [178,"key","Home",156],[194,"click",658,446,"right"],[207,"click",658,446,"right"],
        [221,"jump",382,190],[228,"click",382,190,"right"],[235,"jump",4,72],[248,"click",423,439],
        [258,"hold","Shift"],[264,"click",734,421],[270,"release","Shift"],[277,"jump",26,78],
        [291,"click",658,446,"middle"],[304,"click",658,446,"left"],[318,"jump",532,336],
        [325,"click",532,336],[330,"jump",24,76],[342,"click",354,434],[354,"key","F2",156],
        [369,"click",658,446],[382,"key","Escape",185],[394,"jump",614,305],[402,"click",614,305],
        [409,"jump",26,84]],421,interval=2)

def stack_controls(load):
    cases=json.loads(Path(__file__).with_name("desktop-mouse.json").read_text())
    for name,sequence in cases.items():
        actions=load[:9]
        t=172
        for _,op,*point in sequence:
            actions.append([t,op,*point])
            t+=10 if op in ("key","click") else 7
        if name=="stackbuttons":
            # Continue the guest recording after the final still for
            # inspection of unlocked, real-time camera travel.
            actions.extend([[352,"move",562,323],[359,"down"],[366,"down","right"],
                            [373,"up"],[380,"up","right"],[387,"move",410,193]])
            t=394
        plan(name,800,32,actions,t+1,"exportstack",interval=2)
    for width,depth,suffix in [(800,32,""),(1024,16,"1024")]:
        # The extra forms overlap differently at 1024. Use the tested
        # points at the centre of the uncovered parts of the images.
        points=[
            [169,535,"right"],[111,537],[562,330],[628,533],[129,567],[78,449],[246,53],[194,55],
            [562,323],[169,535,"right"],[169,535,"right"],[169,535],[562,323],[208,313],
            [116,553],[736,318]]
        if suffix:
            points[1],points[4],points[14]=[118,534],[130.5,562],[121,545]
        actions=load.copy()
        for i,point in enumerate(points):
            t=176+15*i
            actions.extend([[t,"click",*point],[t+5,"jump",284,486]])
        plan("chooseplay"+suffix,width,depth,actions,421,"exportstack",timing="pick" if suffix else False)
    clicks=load.copy()
    for i,(x,y) in enumerate([
        [169,535],[111,537],[562,330],[244,533],[404,533],[479,533],[322,533],[552,533],[404,533],
        [404,533],[562,330],[628,533],[89,265],[216,265],[78,449],[169,535],[659,445],[659,445]]):
        t=176+14*i
        clicks.extend([[t,"click",x,y,"left" if i in (2,10) else "right"],[t+5,"jump",284,486]])
    plan("rightedits",800,32,clicks,430,"exportstack")
    key_actions=load+[
        [174,"click",562,323],[186,"click",658,446],[196,"jump",26,78],[202,"key","F6",138],
        [215,"key","F7",152],[228,"key","F8",136],[241,"key","Delete",121],[254,"key","ArrowRight",136],
        [266,"key","Escape",182],[277,"jump",532,332],[285,"click",532,332],[292,"jump",5,75],
        [302,"key","Home",134],[319,"key","F3",129],[331,"click",658,446],[343,"key","F4",148],
        [355,"jump",540,330],[363,"click",540,330],[369,"jump",10,76],[383,"key","F2",151],
        [400,"key","F3",155]]
    plan("targetkeys",800,32,key_actions,414,"exportstack",interval=2)
    plan("targetreopen",800,32,key_actions,414,"exportstack",interval=2,timing="navigation")

def camera_combo_plans():
    # One press during each 500 ms rotation. Leave the cursor outside
    # the viewer before taking a picture. No resets between commands.
    turns=[(9,1),(9,10),(8,1),(9,3),(9,8),(8,9),(9,7),(8,4),
           (9,2),(9,6),(8,5),(9,10),(8,10),(8,3),(8,9),(9,1)]
    pos={1:[658,446],2:[354,459],3:[354,434],4:[658,414],5:[660,480],
         6:[627,447],7:[694,446],8:[423,439,"right"],9:[423,439],10:[734,421]}
    actions=[[19,"click",14,27],[94,"move",18,78]]
    for i,(a,b) in enumerate(turns):
        t=103+i*8
        actions.extend([[t,"click",*pos[a]],[t+.26,"click",*pos[b]],[t+.67,"move",17,75]])
    for width,bpp in [(800,32),(1024,16)]:
        name="examkeys800" if width==800 else "examkeys1024r"
        plan(name,width,bpp,actions,230,interval=2,timing="navigation")

def target_button_plan():
    # Sample the integer Mouse3D hit, leave the viewer in one move,
    # then turn without picking. The last two trips hold through arrival.
    actions=[[19,"click",14,27],[93,"move",18,78]]
    for i,(x,y,button) in enumerate([(614,305,[423,439]),(532,336,[354,434]),
                                    (382,190,[694,446]),(594,61,[423,439,"right"])]):
        t=102+i*26
        actions.extend([[t,"click",658,446],[t+2,"jump",x,y],[t+5,"jump",*button[:2]],
                        [t+7,"click",*button],[t+8,"move",14,70],
                        [t+15,"click",734,421],[t+16,"move",14,70]])
    for i,button in enumerate(["left","right"]):
        t=206+i*28
        actions.extend([[t,"click",658,446],[t+3,"jump",614,305],[t+5,"down",button],
                        [t+12,"up",button],[t+13,"move",16,72],
                        [t+19,"click",734,421],[t+20,"move",14,70]])
    plan("targetbuttons",800,32,actions,260,interval=1,timing="navigation")

def target_edge_plans():
    # Cross the window boundary in one move. Continue to another
    # control after the mouse script has noticed the exit.
    actions=[[19,"click",14,27],[93,"move",18,78]]
    for i,(before,after,button) in enumerate([
        ([(614,305)],[(461,402),(574,453)],[423,439]),
        ([],[(560,404),(625,489)],[354,434]),
        ([(382,190)],[(434,19),(325,418)],[694,446]),
        ([(532,336),(614,305)],[(582,428),(762,540)],[423,439,"right"]),
        ([(382,190)],[(276,337),(30,123)],[354,459]),
        ([(614,305)],[(771,350),(772,180)],[627,447])
    ]):
        t=102+i*22
        actions.append([t,"click",658,446])
        for j,(x,y) in enumerate(before):
            actions.append([t+1.6+j,"jump",x,y])
        for j,(x,y) in enumerate(after):
            actions.append([t+4+j,"jump",x,y])
        actions.extend([[t+6,"jump",*button[:2]],[t+7,"click",*button],[t+8,"move",14,70],
                        [t+14,"click",734,421],[t+15,"move",14,70]])
    for width,bpp in ((800,32),(1024,16)):
        plan("targetedge"+str(width),width,bpp,actions,234,interval=2,timing="navigation")

def target_lamp_plan():
    # Sampling at an integral second can miss the 100 ms timer.
    actions=[[19,"click",14,27],[94,"move",18,78]]
    buttons=[[354,434],[694,446],[627,447],[354,459],[658,414],[660,480],
             [423,439],[734,421],[15,78],[354,434],[694,446]]
    for i,button in enumerate(buttons):
        t=101+i*16
        actions.append([t,"click",658,446])
        if i<9:actions.append([t+1.7,"jump",614,305])
        actions.extend([[t+3,"jump",*button],[t+4,"click",*button],[t+4.5,"jump",14,70]])
        actions.extend([[round(t+6+.154*j,3),"frame"] for j in range(12)])
        actions.extend([[t+10,"click",734,421],[t+11,"jump",14,70]])
    plan("targetlamp",800,32,actions,278,interval=5)
    # Record the button itself at the display rate, with no burst of
    # screenshot work. Add valid and invalid picks held through arrival.
    plain=[a for a in actions if a[1]!="frame"]
    for i,(x,y,b) in enumerate([(614,305,"left"),(594,61,"left"),(614,305,"right")]):
        t=277+i*16
        plain.extend([[t,"click",658,446],[t+1.7,"jump",x,y],[t+4,"down",b],
                      [t+8,"up",b],[t+8.7,"jump",14,70],[t+10,"click",734,421],[t+11,"jump",14,70]])
    for w,bpp in ((800,32),(1024,16)):
        plan("targetblink"+str(w),w,bpp,plain,324,interval=4)

    # Separate motion, press and release so the guest sees the final
    # pixel before MouseDown even when it coalesces multiple moves.
    firm=[]
    for t,op,*args in plain:
        if op=="click" and t>94:
            firm.extend([[t-.55,"jump",*args],[t,"down","left"],[t+.2,"up","left"]])
        else:firm.append([t,op,*args])
    for w,bpp in ((800,32),(1024,16)):
        plan("targetpress"+str(w)+"r",w,bpp,firm,324,interval=4,timing="navigation")
    # The 1024 guest stopped advancing the viewer for 8 seconds after
    # releasing the invalid scenery pick at t=301. Allow a quiet period
    # before Home. Keep the 14 press/release sequences otherwise intact.
    steady=[[t+(12 if t>=302 else 0),*a] for t,*a in firm]
    plan("targetpress1024s",1024,16,steady,336,interval=4,timing="navigation")
    # Leave the original VB timer running with no navigation actions.
    # Inspect any images presented between its two complete pictures.
    single=[[19,"click",14,27],[95,"move",18,78],[99,"jump",658,446],
            [100,"down","left"],[100.25,"up","left"],[102,"jump",532,336],
            [331,"jump",14,70],[332,"down","left"],[332.25,"up","left"]]
    for w,bpp in ((800,32),(1024,16)):
        plan("targetsteady"+str(w),w,bpp,single,338,interval=6,timing="navigation")

def control_edges():
    # Use index and image dimensions separately at each screen size.
    # Every pair straddles an edge by one Windows pixel.
    for width,depth in ((800,32),(1024,16)):
        large=width==1024
        actions=[[19,"click",14,27],[93,"move",18,78]]
        def xy(x,y):return [round(x*width/800),round(y*width/800)]
        def press(t,at,button="left"):
            actions.extend([[t-1,"jump",*at],[t,"down",button],[t+.2,"up",button],[t+.5,"jump",*xy(14,78)]])
        toy=(224,344) if large else (174,266)
        close=xy(232,164)
        for i,delta in enumerate([0,-1]):
            t=100+12*i
            press(t,[toy[0]+delta,toy[1]])
            press(t+6,close)
        chooser=(219,725) if large else (169,566)
        for i,delta in enumerate([0,-1,-2]):
            t=124+7*i
            press(t,[chooser[0],chooser[1]+delta],"right")
        # Select a visible piece and change it so both history
        # directions can be identified by the brick and tool pictures.
        press(146,xy(614,305))
        actions.append([151,"key","F7",105])
        undo=(560,680) if large else (437,531)
        redo=(657,680) if large else (513,531)
        for i,button in enumerate([undo,redo]):
            x,y=button
            for j,delta in enumerate([0,-1]):
                press(158+i*14+j*7,[x+delta,y])
        # The VB Image and the loaded bitmap also differ vertically.
        for i,at in enumerate([(undo[0]-27,chooser[1]),(redo[0]-27,chooser[1]-1)]):
            press(188+i*7,at)
        press(203,xy(614,305))
        press(209,xy(734,421))
        plan('edgecontrols'+str(width),width,depth,actions,216,interval=1,scale=False)

target_departures=[
        ((14,78),"left",(614,305)),((772,362),"right",(382,190)),
        ((178,533),"left",(614,305)),((174,531),"left",(532,336)),
        ((146,265),"left",(614,305)),((14,78),"left",(382,190)),
        ((244,55),"left",(614,305))
]

def target_panel_plans():
    # A second pass with the normal viewer focus helper, a separate
    # pointer move before every press and time for the pick to settle.
    actions=[[19,"click",14,27],[94,"move",18,78]]
    def press(t,xy,button="left",length=.23):
        actions.extend([[t-.8,"jump",*xy],[t,"down",button],[t+length,"up",button]])
    for i,(depart,button,pick) in enumerate(target_departures):
        t=100+i*23
        press(t,(658,446))
        if i!=5:actions.append([t+2,"jump",532,336])
        press(t+5,depart,button,.55)
        press(t+9,pick,"left",1.35)
        actions.append([t+12,"jump",18,78])
        press(t+16,(734,421))
        actions.append([t+17,"jump",14,70])
        if i==4:press(t+20,(236,165))
    for w,depth in ((800,32),(1024,16)):
        plan('targetpanel'+str(w),w,depth,actions,261,interval=2,viewer=True,timing="navigation")
    # Wait for actual display updates between input groups. Otherwise a
    # guest pause after Choose can cover the next Home or Target press.
    # No button is held at any of these observation points.
    timed=actions.copy()
    for i in range(len(target_departures)):
        for delta,frames in ((1,2),(6,2),(8.5,2),(11,6),(13,4),(18,3)):
            timed.append([100+i*23+delta,"sync",frames])
    timed.sort(key=lambda a:a[0])
    for w,depth in ((800,32),(1024,16)):
        plan('targetsettle'+str(w),w,depth,timed,261,interval=3,viewer=True,timing="navigation")

def target_outside_plan():
    # Event 6 ends the VB lamp. Does a later click in the viewer still
    # pick a target when no other control has overwritten marker 6?
    actions=[[19,"click",14,27],[94,"move",18,78]]
    for i,(depart,button,pick) in enumerate(target_departures):
        t=100+i*25
        actions.append([t,"click",658,446])
        if i!=5:actions.append([t+2,"jump",532,336])
        actions.extend([[t+4,"jump",*depart],[t+5,"down",button],[t+5.6,"up",button],
                        [t+7,"jump",*pick],[t+9,"down","left"],[t+9.65,"up","left"],[t+10,"jump",18,78],
                        [t+16,"click",734,421],[t+17,"jump",14,70]])
        if i==4:actions.append([t+21,"click",236,165])
    plan("targetoutsideb",800,32,actions,275,interval=1,timing="navigation")

def menus():
    control_edges()
    target_outside_plan()
    camera_combo_plans()
    target_lamp_plan()
    target_edge_plans()
    target_button_plan()
    form_controls()
    timed_drives()
    wizard_plans()
    navigation_ball_plans()
    mouse_navigation_plans()
    prompt_plans()
    lesson_plans()
    background_plans()
    shelf_plans()
    # The stock worlds occupy four visible rows. A press on the
    # bottom arrow advances one row and keeps the last slot visible.
    for i in range(10):
        steps=max(i-3,0)
        select=[[111+4*j,"click",237,418] for j in range(steps)]
        rest=[[114,"click",158,197+80*min(3,i)],[124,"move",552,254],
              [140,"move",11,68],[153,"click",235,166],[163,"click",153,369],
              [174,"move",11,72],[186,"click",69,348],[200,"move",11,75],[216,"overlay"]]
        plan("stock"+str(i),800,32,[[19,"click",14,27],[105,"click",152,274]]+
             select+[[t+4*steps,*action] for t,*action in rest],223+4*steps,scale=False)

    # Toy Box, driver property changes and the minifigure editing forms.
    plan("dress",800,32,[
        [19,"click",14,27],[106,"click",152,274],[112,"click",509,175],
        [118,"click",239,458],[124,"click",183,171],[130,"click",184,210],
        [136,"click",183,259],[142,"click",238,192],[148,"click",183,322],
        [154,"click",129,258],[160,"click",236,258],[166,"click",237,414],
        [172,"click",183,412],[178,"click",134,412],[184,"click",71,177],
        [190,"click",141,213],[196,"click",199,212],[202,"click",242,304],
        [208,"click",140,392],[214,"click",69,456],[220,"click",69,225],
        [226,"click",71,401],[232,"click",71,222],[238,"click",71,354],
        [244,"click",70,169],[250,"click",69,278],[256,"click",69,456],
        [262,"click",70,454],[268,"click",467,350],
    ],279,None,interval=3,scale=False)
    plan("dresshd",1024,16,[
        [19,"click",14,27],[106,"click",196,351],[112,"click",652,223],
        [118,"click",306,586],[124,"click",234,220],[130,"click",235,270],
        [136,"click",234,332],[142,"click",304,246],[148,"click",234,413],
        [154,"click",166,331],[160,"click",303,331],[166,"click",304,531],
        [172,"click",234,528],[178,"click",171,528],[184,"click",91,227],
        [190,"click",180,273],[196,"click",254,271],[202,"click",310,390],
        [208,"click",179,503],[214,"click",89,584],[220,"click",89,289],
        [226,"click",91,514],[232,"click",91,285],[238,"click",91,455],
        [244,"click",89,218],[250,"click",89,356],[256,"click",89,584],
        [262,"click",89,582],[268,"click",598,448],
    ],279,None,interval=3,scale=False)
    plan("figureprops",800,32,[
        [19,"click",14,27],[103,"click",153,369],[109,"click",509,175],
        [114,"click",239,458],[119,"click",183,171],[124,"click",184,210],
        [129,"click",183,259],[134,"click",238,192],[139,"click",183,322],
        [144,"click",129,258],[149,"click",236,258],[155,"click",70,454],
        [161,"move",2,23],[168,"click",69,348],[177,"move",11,81],
        [190,"click",239,458],[196,"click",134,412],[202,"click",70,454],
        [209,"move",2,23],[217,"click",69,348],[228,"move",10,82],
        [241,"click",239,458],[248,"click",69,225],[255,"click",71,222],
        [262,"click",71,354],[271,"click",69,456],[278,"click",70,454],
        [287,"move",2,23],[294,"click",69,348],[305,"move",11,81],
        [320,"overlay"],
    ],329,None,interval=3,scale=False)
    plan("bodyonly",800,32,[
        [19,"click",14,27],[106,"click",152,274],[112,"click",509,175],
        [118,"click",239,458],[125,"click",134,412],[131,"click",183,171],
        [137,"click",238,192],[143,"click",236,258],[149,"click",129,258],
        [155,"click",70,454],[161,"click",235,166],[170,"click",152,366],
        [178,"click",69,348],[189,"move",11,71],[199,"click",235,166],
        [209,"click",244,56],[211,"click",190,55],[224,"click",153,369],
        [236,"click",239,458],[245,"click",183,171],[251,"click",183,412],
        [257,"click",236,258],[263,"click",70,454],[274,"click",69,348],
        [281,"move",11,79],[300,"overlay"],
    ],309,None,interval=3,scale=False)
    plan("pathflags",800,32,[
        [19,"click",14,27],[103,"click",152,274],[109,"click",509,175],
        [115,"click",239,458],[121,"click",69,225],[127,"click",71,401],
        [133,"click",71,222],[139,"click",69,278],[145,"click",71,354],
        [151,"click",71,354],[157,"click",71,401],[163,"click",71,401],
        [169,"click",69,456],[175,"click",237,414],[181,"click",237,414],
        [187,"click",69,225],[193,"click",70,169],[199,"click",71,354],
        [205,"click",69,456],[211,"click",134,412],[217,"click",69,225],
        [223,"click",71,401],[229,"click",71,354],[235,"click",69,456],
        [241,"click",70,454],[247,"click",239,458],[253,"click",69,225],
    ],264,None,interval=3,scale=False)
    plan("newbody",800,32,[
        [19,"click",14,27],[104,"click",152,274],[112,"click",69,462],
        [120,"click",70,416],[129,"click",160,196],[136,"move",493,326],
        [141,"click",493,326],[150,"click",239,458],[157,"click",183,171],
        [163,"click",184,210],[169,"click",183,259],[175,"click",238,192],
        [181,"click",183,322],[187,"click",129,258],[193,"click",236,258],
        [199,"click",183,412],[205,"click",134,412],[211,"click",69,225],
        [217,"click",71,222],[223,"click",71,401],[229,"click",69,456],
        [235,"click",70,454],[241,"click",235,166],[249,"click",153,369],
        [257,"click",69,348],[265,"move",11,81],[283,"overlay"],
    ],292,None,interval=3,scale=False)
    plan("soundlabels",800,32,[
        [19,"click",14,27],[103,"click",152,274],[107,"click",509,175],
        [111,"click",239,458],[115,"click",71,177],[119,"click",141,213],
        [123,"click",141,213],[127,"click",141,213],[131,"click",141,213],
        [135,"click",141,213],[139,"click",141,213],[143,"click",242,304],
        [147,"click",242,304],[151,"click",242,304],[155,"click",242,304],
        [159,"click",242,304],[163,"click",140,392],[167,"click",140,392],
        [171,"click",140,392],[175,"click",140,392],[179,"click",140,392],
        [183,"click",198,391],[187,"click",69,456],[191,"click",70,454],
    ],202,None,interval=2,scale=False)
    plan("soundlabelshd",1024,16,[
        [19,"click",14,27],[103,"click",196,351],[107,"click",652,223],
        [111,"click",306,586],[115,"click",91,227],[119,"click",180,273],
        [123,"click",180,273],[127,"click",180,273],[131,"click",180,273],
        [135,"click",180,273],[139,"click",180,273],[143,"click",310,390],
        [147,"click",310,390],[151,"click",310,390],[155,"click",310,390],
        [159,"click",310,390],[163,"click",179,503],[167,"click",179,503],
        [171,"click",179,503],[175,"click",179,503],[179,"click",179,503],
        [183,"click",253,501],[187,"click",89,584],[191,"click",89,582],
    ],202,None,interval=2,scale=False)
    plan("place2",800,32,[
        [19,"click",14,27],[101,"click",152,274],[108,"click",70,349],
        [115,"click",158,197],[121,"move",292,277],[128,"move",480,320],
        [135,"click",480,320],[142,"move",545,312],[149,"click",545,312],
        [156,"move",487,318],[163,"click",480,320],[170,"move",11,73],
        [184,"click",159,197],[191,"move",442,289],[198,"click",442,289],
        [205,"move",34,73],[212,"key","F8",130],[219,"key","F7",98],
        [226,"move",34,69],[235,"click",235,166],[242,"click",153,369],
        [252,"click",69,348],[261,"move",11,81],[268,"key","F3",148],
        [277,"key","F4",132],[285,"key","F3",140],[297,"overlay"],
    ],305,None,interval=3,scale=False)
    plan("brickhit",800,32,[
        [19,"click",14,27],[101,"click",152,274],[108,"click",70,349],
        [115,"click",158,197],[121,"move",292,277],[128,"move",480,320],
        [135,"click",480,320],[145,"move",11,81],[153,"click",235,166],
        [161,"click",153,369],[169,"click",69,348],[179,"move",11,81],
        [191,"click",480,320],[203,"move",11,81],[212,"click",69,348],
        [221,"move",11,81],[229,"click",480,320],[238,"move",11,81],
        [248,"overlay"],
    ],255,None,interval=3,scale=False)
    build=json.loads(Path(__file__).with_name('desktop-build.json').read_text())
    for name,case in build.items():
        actions=[action[1:] for action in case["actions"]]
        if "camera" in case:
            for width,depth in [(800,32),(1024,16)]:
                changes=case.get("overrides",{}).get(str(width),{})
                events=[]
                for label,*action in case["actions"]:
                    step=changes.get(label,action)
                    if step is not None:events.append(step)
                plan(name+str(width),width,depth,events,case["duration"],interval=2,
                     timing="pick" if "clickDelay" in case else False,click_delay=case.get("clickDelay"))
        else:plan(name,800,32,actions,case["duration"],scale=False)
    plan("rocker800",800,32,[
        [19,"click",14,27],[97,"move",29,91],[108,"click",222,56],
        [119,"move",12,102],[127,"click",223,56],[138,"move",13,96],
        [150,"click",223,56],[159,"move",12,92],[172,"click",222,56],
        [181,"move",12,91],[194,"click",172,55],[201,"move",13,90],
        [212,"click",237,52],[218,"move",12,100],[229,"click",209,307],
        [236,"move",21,95],[249,"key","Escape",180],[262,"move",12,96],
        [272,"click",240,55],[283,"move",12,88],[293,"click",242,156],
        [302,"move",13,78],
    ],321,None,interval=3,scale=False)
    plan("rocker1024",1024,16,[
        [19,"click",18,35],[97,"move",29,91],[108,"click",284,72],
        [119,"move",12,102],[127,"click",285,72],[138,"move",13,96],
        [150,"click",285,72],[159,"move",12,92],[172,"click",284,72],
        [181,"move",12,91],[194,"click",220,70],[201,"move",13,90],
        [212,"click",303,67],[218,"move",12,100],[229,"click",268,393],
        [236,"move",21,95],[249,"key","Escape",180],[262,"move",12,96],
        [272,"click",307,70],[283,"move",12,88],[293,"click",310,200],
        [302,"move",13,78],
    ],321,None,interval=3,scale=False)
    plan("viewchoice",800,32,[
        [19,"click",14,27],[98,"move",3,22],[109,"click",243,48],
        [121,"move",25,86],[132,"click",154,231],[141,"move",303,65],
        [153,"click",314,61],[164,"move",174,50],[177,"click",157,236],
        [186,"move",398,140],[196,"click",399,140],[207,"move",28,51],
        [218,"click",153,232],[227,"move",549,151],[237,"click",549,151],
        [248,"move",35,93],[259,"key","Escape",132],[271,"click",155,233],
        [279,"move",490,315],[289,"key","Escape",124],[305,"click",243,53],
        [322,"move",17,85],[337,"click",323,51],[355,"key","Escape",180],
        [369,"move",26,100],
    ],387,None,interval=3,scale=False)
    plan("monitor800",800,16,[
        [19,"click",14,27],[96,"move",28,25],[103,"click",245,56],
        [119,"move",7,86],[133,"click",151,234],[146,"move",7,186],
        [158,"click",407,153],[170,"move",5,81],[187,"key","Escape",125],
        [202,"move",338,266],[219,"click",313,60],[232,"move",268,90],
        [246,"click",179,41],[262,"move",126,169],
    ],273,None,interval=3,scale=False)
    plan("monitor1024",1024,16,[
        [19,"click",18,35],[96,"move",36,32],[103,"click",314,72],
        [119,"move",9,110],[133,"click",193,300],[146,"move",9,238],
        [158,"click",521,196],[170,"move",6,104],[187,"key","Escape",125],
        [202,"move",433,340],[219,"click",401,77],[232,"move",343,115],
        [246,"click",229,52],[262,"move",161,216],
    ],273,None,interval=3,scale=False)
    plan("slidershd",1024,32,[
        [19,"click",18,35],[95,"move",15,131],[112,"click",315,68],
        [116,"click",248,70],[120,"move",17,120],[134,"click",266,401],
        [140,"move",14,116],[153,"click",520,467],[158,"move",14,114],
        [169,"click",631,467],[175,"move",20,140],[186,"click",776,467],
        [192,"move",17,111],[204,"click",896,467],[211,"move",15,131],
        [220,"move",776,467],[222,"down","left"],[226,"move",861,467],
        [230,"up","left"],[232,"move",18,115],[243,"click",936,398],
        [249,"move",40,124],[261,"click",266,401],[266,"move",19,114],
        [277,"click",538,468],[282,"move",17,119],[293,"click",877,466],
        [298,"move",18,124],[309,"click",942,402],[315,"move",17,119],
        [326,"key","F2",90],[332,"move",20,125],
    ],346,None,interval=3,scale=False)
    plan("sliders16",800,16,[
        [19,"click",14,27],[95,"move",12,102],[112,"click",246,53],
        [116,"click",194,55],[120,"move",13,94],[134,"click",208,313],
        [140,"move",11,91],[153,"click",406,365],[158,"move",11,89],
        [169,"click",493,365],[175,"move",16,109],[186,"click",606,365],
        [192,"move",13,87],[204,"click",700,365],[211,"move",12,102],
        [220,"move",606,365],[222,"down","left"],[226,"move",673,365],
        [230,"up","left"],[232,"move",14,90],[243,"click",731,311],
        [249,"move",31,97],[261,"click",208,313],[266,"move",15,89],
        [277,"click",420,366],[282,"move",13,93],[293,"click",685,364],
        [298,"move",14,97],[309,"click",736,314],[315,"move",13,93],
        [326,"key","F2",90],[332,"move",16,98],
    ],346,None,interval=3,scale=False)
    plan("sliderhold",800,32,[
        [19,"click",14,27],[96,"move",12,85],[106,"click",211,313],
        [115,"move",531,365],[127,"down","left"],[127.16,"frame"],
        [127.38,"frame"],[127.7,"frame"],[128.25,"frame"],
        [128.65,"frame"],[129.35,"frame"],[130.1,"up","left"],
        [134,"move",11,96],[143,"move",407,365],[150,"down","left"],
        [150.25,"frame"],[150.55,"frame"],[151.1,"frame"],
        [151.5,"frame"],[152.4,"frame"],[153.3,"frame"],
        [154,"frame"],[154.7,"frame"],[155.1,"up","left"],
        [159,"move",18,94],[172,"click",459,365],[177,"move",598,364],
        [184,"down","left"],[191,"move",634,365],[194,"up","left"],
        [197,"move",14,93],[211,"click",734,312],[219,"move",18,90],
        [228,"click",208,311],[233,"move",20,82],[242,"click",738,317],
        [245,"move",12,93],
    ],254,None,interval=3,scale=False)
    plan("twiceplay",800,32,[
        [19,"click",14,27],[103,"move",27,92],[119,"click",245,50],
        [122,"click",194,50],[128,"move",26,99],[141,"click",243,50],
        [144,"click",190,50],[150,"move",26,98],[167,"click",614,305],
        [170,"move",18,80],[185,"key","F7",95],[191,"move",19,76],
        [202,"click",245,51],[205,"click",184,48],[210,"move",21,78],
        [222,"key","F3",110],[228,"move",25,82],[240,"key","F4",110],
        [248,"move",13,85],[258,"key","F3",110],[266,"move",13,82],
        [277,"click",514,335],[282,"move",9,92],[299,"click",153,369],
        [309,"move",8,90],[322,"click",69,348],[333,"move",11,103],
        [354,"overlay"],
    ],373,None,interval=3,scale=False)
    plan("briefplay",800,32,[
        [19,"click",14,27],[95,"move",23,78],[106,"click",243,51],
        [109,"click",191,50],[115,"move",21,103],[131,"click",153,369],
        [142,"move",5,72],[151,"click",69,348],[160,"move",12,110],
        [179,"overlay"],[188,"click",231,163],[194,"move",1,1],
        [208,"click",243,52],[212,"click",193,53],[219,"move",13,85],
    ],229,None,interval=2,scale=False)
    plan("returnbuild",800,32,[
        [19,"click",14,27],[97,"move",29,91],[108,"click",222,56],
        [119,"move",12,102],[127,"click",223,56],[138,"move",13,96],
        [150,"click",223,56],[159,"move",12,92],[172,"click",222,56],
        [181,"move",12,91],[197,"click",153,369],[206,"move",5,72],
        [218,"click",69,348],[227,"move",12,110],[245,"overlay"],
        [260,"click",231,163],[271,"move",1,1],[285,"click",614,305],
        [293,"move",1,1],[312,"key","F7",146],[325,"key","F3",146],
        [342,"click",245,58],[351,"move",12,65],[373,"click",184,57],
        [381,"move",15,81],
    ],396,None,interval=3,scale=False)
    plan("monitorhd",1024,32,[
        [19,"click",18,35],[96,"move",36,32],[103,"click",314,72],
        [119,"move",9,110],[133,"click",193,300],[146,"move",9,238],
        [158,"click",521,196],[170,"move",6,104],[187,"key","Escape",125],
        [202,"move",433,340],
    ],211,None,interval=3,scale=False)
    target_actions=[
        [19,"click",14,27],[92,"move",648,288],[103,"click",658,446],
        [111,"move",584,291],[119,"move",614,305],[132,"click",614,305],
        [141,"move",645,312],[152,"click",354,434],[168,"click",423,439],
        [183,"click",423,439,"right"],[200,"key","Home",145],[215,"click",658,446],
        [222,"move",419,155],[230,"move",382,190],[241,"click",382,190],
        [258,"click",423,439],[273,"key","F2",142],[285,"click",658,446],
        [294,"move",584,301],[300,"move",532,336],[312,"click",532,336],
        [326,"click",354,434],[342,"click",423,439,"right"],[358,"click",734,421],
        [372,"move",484,296],
    ]
    plan("targetcheck",800,32,target_actions,387)
    plan("aimhd",1024,16,target_actions,387)
    # On the same Windows installation a repeat orbit can change the
    # distance chain on a window through a brief change of visibility.
    repeat=target_actions[:16]
    for t in (273,349,425):
        repeat.extend([
            [t,"key","Home",145],[t+12,"click",658,446],[t+19,"move",419,155],
            [t+27,"move",382,190],[t+39,"click",382,190],[t+55,"click",423,439],
        ])
    plan("orbittimes",800,32,repeat,497)
    camera_actions=[
        [19,"click",14,27],[95,"move",26,78],[109,"click",354,434],
        [125,"click",354,459],[141,"click",658,414],[157,"click",694,446],
        [173,"click",660,480],[189,"click",627,447],[205,"click",423,439],
        [221,"click",423,439,"right"],[237,"click",734,421],[253,"click",658,446],
        [261,"click",614,305],[277,"click",354,434],[293,"click",423,439],
        [309,"key","Home",165],[325,"click",354,459],[341,"key","F2",165],
        [357,"click",423,439,"right"],[373,"click",423,439,"right"],[389,"click",734,421],
    ]
    plan("navigation",800,32,camera_actions,405)
    plan("navhd",1024,16,camera_actions,405)
    plan("towercam",800,32,tower_actions(800),416,scale=False)
    plan("towerlarge",1024,16,tower_actions(1024),416,scale=False)
    # Click well after the title sequence to accommodate different host
    # speeds. Calibration data are checked against the resulting images.
    actions=[[19,"click",14,27],[92,"move",5,5],[110,"click",149,272],[115,"move",4,4],[128,"click",231,166],[135,"click",150,362],[140,"move",6,6],[153,"click",231,166],[163,"click",210,309],[169,"move",6,6],[186,"click",543,364],[192,"move",6,6],[205,"click",732,315],[211,"move",6,6]]
    for w in (800,1024):
        for d in (16,32):
            plan(f"panels{w}x{d}",w,d,actions,222)
    plan("palettesave",1024,16,[[19,"click",18,35],[87,"move",13,19],[100,"click",196,472],[110,"move",6,92],[120,"click",88,445],[129,"move",15,141],[141,"overlay"],[150,"click",296,209],[156,"move",1,1],[166,"click",192,337],[173,"move",1,1],[181,"click",84,442],[190,"move",1,1],[200,"click",84,531],[209,"move",1,1],[218,"click",83,598],[226,"move",1,1],[235,"click",84,442],[244,"move",1,1],[253,"click",84,531],[262,"move",1,1],[271,"click",87,591],[280,"move",1,1],[290,"click",87,442],[299,"move",1,1],[310,"click",86,531],[320,"move",1,1]],330,scale=False)
    plan("seqkeys",800,32,[
        [19,"click",14,27],
        [90,"move",26,78],
        [100,"click",614,305],
        [108,"move",1,1],
        [119,"key","F7",210],
        [131,"key","F6",210],
        [142,"key","Escape",130],
        [147,"move",370,271],
        [153,"move",30,158],
        [159,"key","Tab",180],
        [172,"key","F3",160],
        [185,"key","F4",180],
        [198,"key","PageUp",126]
    ],210)
    plan("staykeys",800,32,[
        [19,"click",14,27],
        [90,"move",26,78],
        [100,"click",614,305],
        [119,"key","F7",210],
        [131,"key","F6",210],
        [143,"key","Escape",130],
        [152,"key","Tab",180],
        [166,"key","F3",170],
        [178,"key","F4",180],
        [190,"key","Delete",170],
        [202,"key","F3",170],
        [214,"key","F8",170],
        [226,"key","F3",160],
        [238,"click",154,272],
        [245,"move",15,90],
        [254,"key","Escape",200],
        [266,"click",231,162],
        [275,"move",15,90],
        [284,"click",344,336],
        [295,"move",15,90],
        [306,"click",614,305],
        [314,"move",15,90],
        [325,"key","Escape",200],
        [335,"key","F7",180]
    ],347)
    plan("glasscase",800,32,[[19,"click",14,27],[90,"move",26,78],[100,"click",614,305],[108,"move",1,1],[119,"key","F7",210],[131,"key","F6",210],[145,"click",153,369],[155,"move",5,72],[165,"click",69,348],[172,"move",12,110],[185,"overlay"],[197,"click",231,163],[204,"move",1,1],[212,"key","F3"],[224,"key","F3"],[236,"click",332,257],[243,"move",1,1],[251,"key","F7"],[262,"key","F6"],[276,"key","F8"]],294)
    # An additional run exercises the GDI redraw with a later settings click.
    plan("panels800x32r3",800,32,[[19,'click',14,27],[101,'click',205,315],[110,'move',1,1],[131,'click',739,312],[143,'move',1,1],[157,'click',209,312],[169,'click',734,314],[185,'move',4,40]],201)
    # Independent Play / Settings runs recorded in guest screen coordinates.
    plan("guest800",800,16,[[19,"click",14,27],[99,"move",10,6],[109,"click",149,271],[118,"move",5,1],[127,"click",232,162],[135,"click",228,53],[145,"move",1,1],[160,"click",222,52],[167,"move",1,1],[185,"click",204,311],[192,"move",1,1],[209,"click",695,338],[215,"move",2,2],[227,"click",66,66]],240,interval=4,scale=False)
    plan("softwin",800,32,[[18,"click",20,12],[101,"move",174,267],[106,"click",148,265],[118,"move",50,247],[131,"move",135,507],[141,"click",243,48],[157,"move",520,270]],172,interval=3,scale=False)
    for d in (16,32):
        plan("menu16" if d==16 else "menu1024",1024,d,[[19,"click",18,35],[104,"move",23,91],[115,"click",189,353],[121,"move",10,10],[131,"click",302,206],[137,"click",192,462],[142,"move",10,10],[154,"click",296,210],[160,"click",296,77],[166,"move",10,10],[181,"click",186,296],[186,"move",10,10],[201,"click",300,209],[207,"click",239,78],[214,"move",10,10],[226,"click",262,408],[231,"move",10,10],[247,"click",938,408],[252,"move",10,10],[264,"click",941,539],[269,"move",10,10],[280,"click",454,548],[285,"move",10,10]],295,interval=3,scale=False)
    plan("settings1024",1024,16,[[19,"click",27,10],[105,"click",262,396],[123,"move",502,488],[135,"click",942,407],[158,"click",264,392],[174,"click",681,463],[185,"click",946,390]],194,interval=4,scale=False)

def save_pairs(layer,entries,folder_root=saves):
    # The browser test saves one .BMP and one .LCA per archive. Never
    # extract the whole ZIP or install user paths into the reference layer.
    with ZipFile(data/(layer+".zip"),"w",compression=ZIP_DEFLATED) as archive:
        for stem,letter,folder in entries:
            with ZipFile(folder_root/(stem+".zip"))as source:
                names=sorted(source.namelist())
                if len(names)!=2 or not re.fullmatch(letter+r"\d{14}\.BMP",names[0]) or names[1]!=names[0][:-3]+"LCA":
                    raise ValueError("Unexpected Creator preview archive")
                for name in names:
                    archive.writestr(content+folder+"/"+name,source.read(name))

def roundtrip():
    save_pairs("complete2",[("complete","w","myworlds")])
    if (saves/"complete16.zip").exists():
        save_pairs("completed16",[("complete16","w","myworlds")])
        plan("extended565",1024,16,[[19,"click",18,35],[90,"move",33,100],[98,"click",195,466],[105,"move",6,1],[117,"click",186,343],[127,"move",762,173],[133,"click",760,173],[144,"move",1,1],[155,"click",296,209],[160,"move",1,1],[168,"click",719,408],[175,"move",1,1],[184,"key","F7"],[197,"key","F6"],[210,"key","ArrowUp"],[223,"key","F3"],[235,"key","F3"],[246,"key","F3"],[260,"key","F8",250],[276,"key","F3"],[292,"click",786,390],[300,"move",1,1],[310,"key","F7"],[320,"key","F6"],[330,"key","F3"],[341,"key","F3"],[353,"click",425,329],[362,"move",1,1]],375,"completed16",scale=False)
    with ZipFile(windows/"nativesave-overlay.zip")as source, ZipFile(data/"reload.zip","w")as output:
        entries=[f for f in source.namelist() if re.fullmatch(re.escape(content)+r"myworlds/w\d{14}\.(bmp|lca)",f,re.I)]
        if len(entries)!=2:
            raise ValueError("Expected one original world and preview in the clean native layer")
        for entry in entries:
            output.writestr(entry,source.read(entry))
    plan("reloadcheck",800,32,[[19,"click",14,27],[90,"move",26,78],[98,"click",152,364],[105,"move",5,1],[117,"click",145,268],[127,"move",595,135],[133,"click",594,135],[144,"move",1,1],[152,"click",232,162],[158,"move",1,1],[168,"click",152,262],[174,"move",1,1],[182,"click",66,344],[189,"move",2,2],[197,"click",66,416],[205,"move",1,1],[215,"click",68,464],[224,"move",1,1],[233,"click",64,345],[240,"move",1,1],[248,"click",64,416],[255,"move",1,1],[264,"click",232,162],[271,"move",1,1]],279,"reload")
    plan("fullcheck4",800,32,[[19,"click",14,27],[90,"move",26,78],[98,"click",152,364],[105,"move",5,1],[117,"click",145,268],[127,"move",595,135],[133,"click",594,135],[144,"move",1,1],[155,"click",231,163],[160,"move",1,1],[168,"click",562,319],[175,"move",1,1],[184,"key","F7"],[197,"key","F6"],[210,"key","ArrowUp"],[223,"key","F3"],[235,"key","F3"],[246,"key","F3"],[260,"key","F8"],[272,"key","F3"],[288,"click",223,52],[296,"move",1,1]],315,"complete2")
    plan("copycheck",800,32,[[19,"click",14,27],[90,"move",26,78],[98,"click",152,364],[105,"move",5,1],[117,"click",145,268],[127,"move",595,135],[133,"click",594,135],[144,"move",1,1],[155,"click",231,163],[160,"move",1,1],[168,"click",562,319],[181,"key","F8",260],[192,"move",1,1],[201,"key","F3"],[211,"key","Insert",250],[224,"key","F3"],[235,"click",322,532],[243,"move",1,1],[254,"key","F3"],[264,"click",614,305],[272,"move",1,1],[282,"key","F7"],[292,"key","F6"],[302,"key","F3"],[313,"key","F3"],[325,"click",332,257],[334,"move",1,1]],348,"complete2")

def pairs():
    save_pairs("pairs",[("w","w","myworlds"),("m","m","mymodels")])
    plan("modelcheck",800,32,[[19,"click",14,27],[97,"move",22,61],[101,"click",153,365],[112,"click",65,279],[118,"move",16,111],[124,"click",144,277],[131,"move",561,320],[136,"move",561,326],[142,"click",561,326],[151,"move",82,183],[161,"click",69,213],[172,"click",75,343],[182,"move",4,44],[195,"click",231,157],[205,"move",1,1],[220,"click",353,428],[226,"move",1,1],[235,"overlay"]],244,"pairs",4)
    plan("pairsmore",800,32,[[19,"click",14,27],[98,"move",32,73],[105,"click",155,365],[112,"move",8,87],[121,"click",151,274],[130,"move",525,192],[140,"click",525,192],[147,"move",6,8],[156,"click",234,162],[166,"move",6,1],[174,"click",155,365],[183,"move",5,110],[192,"click",66,282],[203,"move",14,53],[216,"click",148,272],[231,"move",561,320],[247,"move",561,326],[259,"click",561,326],[276,"move",5,85],[289,"click",69,213],[303,"click",75,346],[314,"move",4,4],[331,"overlay"],[338,"key","Escape"],[349,"click",231,163],[359,"move",1,1],[368,"key","F8"],[385,"move",2,2]],390,"pairs",4)
    plan("nativesave",800,32,[[19,"click",14,27],[89,"move",22,124],[102,"click",153,369],[110,"move",5,72],[119,"click",69,348],[125,"move",12,110],[137,"overlay"],[144,"click",149,193],[152,"move",535,196],[159,"click",535,196],[169,"move",1,1],[177,"overlay"]],185,None,4)
    print("Prepared world and model transfers")

def charge_views():
    # Use the Standard image twice. First span several viewer ticks,
    # then release quickly. The last click hits the same part directly.
    for name,w,depth,x,y in (("chargetap",800,32,412,165),("chargewide",1024,16,528,213)):
        def point(t,op,a,b):
            return [t,op,round(a*w/800),round(b*w/800)]
        actions=[point(19,"click",14,27),point(123,"move",9,1),point(131,"click",152,364),
                 point(135,"move",1,1),point(149,"click",145,268),point(159,"move",595,135),
                 point(165,"click",594,135),point(169,"move",1,1),point(178,"click",231,163),
                 point(182,"move",1,1),point(195,"jump",244,55),[198,"down","left"],
                 [198.18,"up","left"],point(202,"jump",4,76)]
        if w==800:
            # The return icon works on button-down. A blank monitor
            # or a right click on the Standard feed does not switch.
            controls=actions.copy()
            for t,a,b,delay in [(212,151,234,.24),(222,306,62,4),(239,151,234,.24),
                                (251,537,151,4),(265,x,y,4),(281,306,62,4),
                                (295,552,316,.24),(311,199,56,.24)]:
                btn="right" if t==265 else "left"
                controls.extend([[t-3,"jump",a,b],[t,"down",btn],[t+delay,"up",btn],
                                 [int(t+delay)+3,"jump",4,76]])
            plan("glasskeys",w,depth,controls,321,"single",interval=1,scale=False,viewer=True)
        for t,aim in [(212,point(209,"jump",151,234)),(222,[218,"jump",x,y]),
                      (239,point(236,"jump",151,234)),(251,[248,"jump",x,y]),
                      (265,point(262,"jump",552,316)),(281,point(278,"jump",199,56))]:
            end = t+4 if t==222 else t+.24
            actions.extend([aim,[t,"down","left"],[end,"up","left"],point(int(end)+3,"jump",4,76)])
        plan(name,w,depth,actions,291,"single",interval=1,scale=False,viewer=True)

def fuse_plans():
    if not Path("analysis/frames/charges/scene.zip").exists():return
    save_pairs("charges",[("charges/scene","w","myworlds")],Path("analysis/frames"))
    for w,bpp in ((800,32),(1024,16)):
        actions=[[19,"click",14,27],[99,"move",9,1],[107,"click",152,364],[111,"move",1,1],
                 [125,"click",145,268],[135,"move",595,135],[141,"click",594,135],
                 [145,"move",1,1],[154,"click",231,163],[158,"move",1,1]]
        for t,x,y in [(174,244,55),(191,398,534),(205,171,280),(242,232,220),
                      (278,110,250),(300,71,458),(316,205,58)]:
            actions.extend([[t-3,"jump",x,y],[t,"down","left"],[t+.18,"up","left"]])
        plan("fuse800" if w==800 else "fuse1024",w,bpp,actions,332,"charges",interval=1)

def held_plan(name,group,layer,duration,finish):
    # Some parts are under four pixels wide. Explicit coordinates in the
    # fifth and sixth columns also preserve absolute turntable drags.
    rows=json.loads(Path(__file__).with_name(f"desktop-{group}.json").read_text())
    start=[[19,"click",14,27],[114,"move",9,1],[122,"click",152,364],[126,"move",1,1],
           [140,"click",145,268],[150,"move",595,135],[156,"click",594,135],
           [160,"move",1,1],[169,"click",231,163],[173,"move",1,1],
           [185,"move",243,55],[189,"down","left"],[189.22,"up","left"],[190,"jump",1,1]]
    for w,depth,number in ((800,32,name),(1024,16,name+1)):
        steps=[]
        for t,op,*args in start+rows+finish:
            if op=="shot":continue
            if op in ("click","jump","move"):
                if w==800:args=args[:2]
                elif len(args)==4:args=args[2:]
                else:args=[round(n*w/800) for n in args]
            steps.append([t,op,*args])
        prefix="turn" if layer=="joints" else layer
        plan(prefix+str(number),w,depth,steps,duration,layer,interval=2,timing="pick",scale=False)

def lamp_plans():
    frames=Path("analysis/frames")
    actions=[[19,"click",14,27],[99,"move",9,1],[107,"click",152,364],[111,"move",1,1],
             [125,"click",145,268],[135,"move",595,135],[141,"click",594,135],
             [145,"move",1,1],[154,"click",231,163],[158,"move",1,1],
             [170,"move",243,55],[174,"down","left"],[174.22,"up","left"],[175,"jump",1,1],
             [197,"jump",175,55],[199,"down","left"],[199.22,"up","left"],[201,"jump",1,1]]
    if (frames/"sweep-800/scene.zip").is_file():
        save_pairs("sweep",[("sweep-800/scene","w","myworlds")],frames)
        held_plan(1,"sweep","sweep",347,[
            [334,"jump",175,55],[337,"down","left"],[337.24,"up","left"],[339,"jump",2,2]])
        held_plan(3,"chords","sweep",303,[
            [291,"jump",175,55],[294,"down","left"],[294.22,"up","left"],[296,"jump",2,2]])
    if not (frames/"lamps-800/scene.zip").is_file():return
    save_pairs("lamps",[("lamps-800/scene","w","myworlds")],frames)
    actions.extend([174.3+i*.25,"frame"] for i in range(80))
    for w,bpp in ((800,32),(1024,16)):
        plan("lamp"+str(w),w,bpp,sorted(actions),217,"lamps",interval=2)

def powered_plans():
    if not Path("analysis/frames/powered-800/scene.zip").exists():return
    save_pairs("powered",[("powered-800/scene","w","myworlds")],Path("analysis/frames"))
    for w,bpp in ((800,32),(1024,16)):
        actions=[[19,"click",14,27],[99,"move",9,1],[107,"click",152,364],[111,"move",1,1],
                 [125,"click",145,268],[135,"move",595,135],[141,"click",594,135],
                 [145,"move",1,1],[154,"click",231,163],[158,"move",1,1],
                 [170,"move",243,55],[174,"down","left"],[174.22,"up","left"],[177,"move",1,1],
                 [247,"move",175,55],[251,"down","left"],[251.22,"up","left"],[254,"move",1,1]]
        plan("powerlow" if w==800 else "powerhigh",w,bpp,actions,270,"powered",interval=1)

def joint_plans():
    frames=Path("analysis/frames")
    if (frames/"palms-800/scene.zip").exists():
        save_pairs("palms",[("palms-800/scene","w","myworlds")],frames)
        held_plan(1,"palms","palms",298,[
            [284,"jump",175,55],[286,"down","left"],[286.22,"up","left"],[288,"jump",2,2]])
    if not Path("analysis/frames/joints-800/scene.zip").exists():return
    save_pairs("joints",[("joints-800/scene","w","myworlds")],Path("analysis/frames"))
    held_plan(1,"turn","joints",339,[
        [315,"jump",175,55],[317,"down","left"],[317.22,"up","left"],[319,"jump",2,2],
        [327,"jump",243,55],[329,"down","left"],[329.22,"up","left"],[330,"jump",2,2]])
    held_plan(3,"tap","joints",301,[
        [288,"jump",175,55],[290,"down","left"],[290.22,"up","left"],[291,"jump",2,2]])
    controls=json.loads(Path(__file__).with_name("desktop-joints.json").read_text())
    for width,depth in ((800,32),(1024,16)):
        large=width==1024
        def at(t,op,x,y):
            if large and (x,y)!=(1,1):x,y=round(x*1.28),round(y*1.28)
            return [t,op,x,y]
        actions=[at(19,"click",14,27),[99,"move",9,1],
                 at(107,"click",152,364),[111,"move",1,1],at(125,"click",145,268),
                 at(135,"move",595,135),at(141,"click",594,135),[145,"move",1,1],
                 at(154,"click",231,163),[158,"move",1,1],at(174,"click",243,55),[178,"move",1,1]]
        for _,t,x,y,*extra in controls:
            if large and extra:x,y=extra[1:]
            elif large:x,y=round(x*1.28),round(y*1.28)
            actions.append([t-4,"move",x,y])
            if extra and extra[0]:
                actions.extend([[t,"down","left"],[t+4,"move",x+extra[0],y],
                                [t+10,"up","left"],[t+13,"move",1,1]])
            else:actions.extend([[t,"click",x,y],[t+5,"move",1,1]])
        plan("jointhi" if large else "jointlow",width,depth,actions,399,"joints",interval=2,scale=False)

def prop_plans():
    if not Path("analysis/frames/props-800/scene.zip").exists():return
    save_pairs("props",[("props-800/scene","w","myworlds")],Path("analysis/frames"))
    for large in (False,True):
        width,depth=(1024,16) if large else (800,32)
        def click(t,x,y,i=None,j=None,park=True):
            if large:x,y=(i,j) if i is not None else (round(x*1.28),round(y*1.28))
            return [[t,"click",x,y]]+([[t+4,"move",1,1]] if park else [])
        load=click(19,14,27,park=False)+[[99,"move",9,1]]+click(107,152,364)+click(125,145,268,park=False)
        load+=[[135,"move",762,173] if large else [135,"move",595,135]]
        load+=click(141,594,135)+click(154,231,163)+click(174,243,55)
        def target(t,u):
            return click(t,658,446,park=False)+click(u,521,258,669,329)
        def switch_off(t):
            return click(t,460,222,590,284)
        def wedge(t):
            return click(t,554,176,711,224)
        def pizza(t):
            return click(t,590,219,757,280)
        far=click(195,521,258,669,329)+click(220,451,266,578,340)+click(252,451,266,578,340)
        near=click(321,521,209,668,267)+click(346,521,209,668,267)+click(371,425,184,545,235)
        play=load+far+target(281,293)+near+switch_off(392)+wedge(414)+pizza(436)
        play+=click(483,175,55)+click(503,243,55)
        plan("propwide" if large else "propsmall",width,depth,play,529,"props",interval=1.5,scale=False)
        # Additional frames around the click sample all eight slices.
        fast=load+target(191,201)+switch_off(219)+wedge(232)+pizza(246)
        fast+=[[246.13+i*.16,"frame"] for i in range(38)]
        plan("pizzahi" if large else "pizzalo",width,depth,fast,274,"props",interval=5,scale=False)

def flight_plans():
    # Native coordinates avoid rounding the number of pixels travelled
    # during a spring pull. Sample the shot in the air, on impact and
    # throughout the interval before the platform reloads.
    for width,depth,scene in ((800,32,"salvolo"),(1024,16,"salvohi")):
        def at(t,op,x,y):
            return [t,op,round(x*width/800),round(y*width/800)]
        actions=[at(19,"click",14,27),[99,"move",9,1],
                 at(107,"click",152,364),[111,"move",1,1],at(125,"click",145,268),
                 at(135,"move",595,135),at(141,"click",594,135),[145,"move",1,1],
                 at(154,"click",231,163),[158,"move",1,1],at(174,"click",243,55),[178,"jump",1,1]]
        large=width==1024
        left,right,y=(684,770,367) if large else (533,601,287)
        def pull(press,move,release,x,dy):
            actions.extend([[press-.55,"jump",x,y],[press,"down","left"],
                            [move,"jump",x,y+dy],[release,"up","left"]])
        pull(184.3,186.4,189.2,left,2)  # short return
        pull(194.2,196.3,199.25,left,12)
        pull(200.15,200.55,201.19,right,5 if large else 4)
        actions.append([203.66,"jump",1,1])
        pull(216.1,218.4,220.3,right,4 if large else 3)
        actions.append([222.6,"jump",1,1])
        pull(236.2,238.2,240.2,left,21)
        actions.extend([[241.6,"jump",1,1],at(257,"click",185,53),[259,"jump",1,1]])
        for start,end in [(189,191),(199,208),(220,226),(240,248)]:
            for t in range(start,end):
                for ms in (.18,.43,.68):
                    actions.append([t+ms,"frame"])
        plan(scene,width,depth,sorted(actions),264,"springs",interval=1,scale=False,timing="pick")
        if not large:
            plan("crosslo",width,depth,sorted(actions),264,"springs",interval=1,scale=False,timing="shots")
        else:
            # Repeat the first press and shift it one pixel at a time.
            probes=[row for row in actions if row[0]<=178]
            points=[(684,367,0),(684,367,2),(685,367,0),(683,367,0),
                    (684,366,0),(684,368,0),(684,367,0),(684,367,12)]
            for i,(x,y,dy) in enumerate(points):
                t=181+8*i
                probes.extend([[t-1.8,"jump",x,y],[t,"down","left"]])
                if dy:probes.append([t+1.3,"jump",x,y+dy])
                probes.extend([[t+2.6,"up","left"],[t+4,"jump",4,76]])
            plan("salvoaim",width,depth,probes,246,"springs",interval=1,scale=False,timing="spring")

def spring_plans():
    if not Path("analysis/frames/springs-800/scene.zip").exists():return
    save_pairs("springs",[("springs-800/scene","w","myworlds")],Path("analysis/frames"))
    flight_plans()
    controls=json.loads(Path(__file__).with_name("desktop-springs.json").read_text())
    for width,depth in ((800,32),(1024,16)):
        def at(t,op,x,y):
            return [t,op,round(x*width/800),round(y*width/800)]
        actions=[at(19,"click",14,27),[99,"move",9,1],
                 at(107,"click",152,364),[111,"move",1,1],at(125,"click",145,268),
                 at(135,"move",595,135),at(141,"click",594,135),[145,"move",1,1],
                 at(154,"click",231,163),[158,"move",1,1],at(174,"click",243,55),[178,"move",1,1]]
        for _,t,small,large in controls:
            x,y,*moves=large if width==1024 else small
            actions.extend([[t-4,"move",x,y],[t,"down","left"]])
            for i,(_,dy,_) in enumerate(moves):
                actions.append([t+4+i*8,"move",x,y+dy])
            release=t+4+len(moves)*8
            actions.extend([[release,"up","left"],[release+3,"move",1,1]])
        plan("springlo" if width==800 else "springhi",width,depth,actions,390,"springs",interval=1.5,scale=False)

# Second visits deliberately use files from completed runs. Keep them
# separate from prepare, which must work before any worlds are saved.
def reload_trucks(name="neighbour1reload",source="neighbour1return"):
    layer=name+"-card"
    save_pairs(layer,[(source+"/world","w","myworlds")],Path("analysis/frames"))
    plan(name,800,32,[
        [19,"click",14,27],[96,"move",21,83],[105,"click",152,364],[111,"move",1,1],
        [122,"click",145,268],[132,"move",595,135],[142,"click",594,135],[153,"move",11,74],
        [184,"move",12,75],[202,"move",11,74],[220,"click",69,348],[229,"move",1,1],
        [242,"click",235,165],[248,"move",1,1],[262,"click",243,55],[264,"jump",1,1],
        [306,"click",191,50],[312,"move",21,103],[328,"click",153,369],[335,"move",1,1],
        [346,"click",69,348],[353,"move",1,1],[370,"overlay"]
    ],379,layer,interval=1,viewer=True,timing="traffic")


def reopen_six(width,depth):
    # Boot a new viewer with the six saved files from the scroll test.
    # The writable layer must contain only second-generation files.
    source="ownscrollhd" if width==1024 else "ownscroll"
    layer="sixcards"+str(width)
    with ZipFile(windows/(source+"-overlay.zip")) as z, ZipFile(data/(layer+".zip"),"w",compression=ZIP_DEFLATED) as target:
        for key in z.namelist():
            if "/content/myworlds/w" in key.lower() and key.lower().endswith((".lca",".bmp")):
                target.writestr(key,z.read(key))
        assert len(target.namelist())==12
    steps=[[19,"click",14,27],[96,"move",9,1],[106,"click",153,369],[114,"move",11,72]]
    t=126
    for index in range(1,7):
        # Each Save takes the FileListBox back to the first row.
        for i in range(max(0,index-3)):
            steps.extend([[t,"click",237,418],[t+3,"move",200,404]])
            t+=7
        steps.extend([[t,"click",145,[0,269,350,409][min(3,index)]],
                      [t+10,"move",595,135],[t+18,"click",594,135],[t+26,"move",11,76]])
        for j in range(34,103,7):
            steps.append([t+j,"move",10+(j//7)%3,75])
        steps.extend([[t+108,"click",69,348],[t+120,"move",11,72]])
        t+=130
    steps.append([t,"overlay"])
    plan("sixread"+str(width),width,depth,steps,t+8,layer,interval=3)


def displays(first=0):
    # Four sets of ten scenes include every placeable card in each
    # orientation. Each stays close in size to the larger CD levels.
    for i in range(first,40):
        name="display"+str(i)
        layer="card-"+name
        save_pairs(layer,[("display-800/"+name,"w","myworlds")],Path("analysis/frames"))
        steps=[[19,"click",14,27],[96,"move",21,83],[105,"click",152,364],[111,"move",1,1],
               [122,"click",145,268],[132,"move",595,135],[142,"click",594,135],[150,"move",11,75]]
        for t,x,y in [(174,235,165),(190,153,369),(204,69,348),(238,235,165)]:
            steps.extend([[t-.55,"jump",x,y],[t,"down","left"],[t+.095,"up","left"],[t+1,"jump",11,75]])
        steps.append([254,"overlay"])
        plan(name,800,32,steps,260,layer,interval=3)

    # Two views of four flat springs. Each spring's current Y angle
    # follows the camera, but its initial angle stays with the brick.
    layer="card-springangles"
    save_pairs(layer,[("springs-800/scene","w","myworlds")],Path("analysis/frames"))
    steps=[[19,"click",14,27],[96,"move",21,83],[105,"click",152,364],[111,"move",1,1],
           [122,"click",145,268],[132,"move",595,135],[142,"click",594,135],[150,"move",11,75],
           [162,"click",235,165],[167,"move",11,75]]
    for t,x,y in [(185,419,434),(214,153,369),(228,69,348),(254,235,165),
                  (272,419,434),(295,419,434),(320,153,369),(334,69,348),(360,235,165)]:
        steps.extend([[t-.55,"jump",x,y],[t,"down","left"],[t+.095,"up","left"],[t+1,"jump",11,75]])
    steps.append([375,"overlay"])
    plan("springangles",800,32,steps,380,layer,interval=3)

def after_display(number):
    name="displayplay"+str(number)
    layer="card-"+name
    save_pairs(layer,[("display-800/display"+str(number),"w","myworlds")],Path("analysis/frames"))
    steps=[[19,"click",14,27],[96,"move",21,83],[105,"click",152,364],[111,"move",1,1],
           [122,"click",145,268],[132,"move",595,135],[142,"click",594,135],[150,"move",11,75]]
    # Switch with the rocker and save on returning to Build.
    for t,x,y in [(163,235,165),(178,243,51),(181,191,50),(199,153,369),(211,69,348),(241,235,165)]:
        steps.extend([[t-.35,"jump",x,y],[t,"down","left"],[t+.095,"up","left"],[t+.75,"jump",11,75]])
    steps.append([254,"overlay"])
    plan(name,800,32,steps,260,layer,interval=2,scale=False)


def repeat_display():
    # Save Pic uses a wider field of view. A second save can keep
    # detail settings on a brick just outside the large 3D window.
    layer="card-display15repeat"
    save_pairs(layer,[("display-800/display15","w","myworlds")],Path("analysis/frames"))
    steps=[[19,"click",14,27],[96,"move",21,83],[105,"click",152,364],[111,"move",1,1],
           [122,"click",145,268],[132,"move",595,135],[142,"click",594,135],[150,"move",11,75]]
    for t,x,y in [(174,235,165),(190,153,369),(204,69,348),(238,235,165),
                  (252,153,369),(268,69,348),(300,235,165)]:
        steps.extend([[t-.55,"jump",x,y],[t,"down","left"],[t+.095,"up","left"],[t+1,"jump",11,75]])
    steps.append([316,"overlay"])
    plan("display15repeat",800,32,steps,322,layer,interval=3)

def painted():
    # Turn and recolour the revolving door, save it as a model and
    # put a second copy in the scene. Check F7 before and after LoadBrick.
    layer="paint-card"
    save_pairs(layer,[("painted-800/scene","w","myworlds")],Path("analysis/frames"))
    steps=[[19,"click",14,27],[96,"move",21,83],[105,"click",152,364],[111,"move",1,1],
           [122,"click",145,268],[132,"move",595,135],[142,"click",594,135],[150,"move",11,75],
           [161,"click",235,165],[165,"move",11,75]]
    def press(t,x,y):
        steps.extend([[t-.55,"jump",x,y],[t,"down","left"],[t+.095,"up","left"],[t+1,"jump",11,75]])
    press(176,487,324)
    for i,key in enumerate(("F7","F6","F7","F7")):
        steps.append([192+i*14,"key",key,114])
    press(248,153,369)
    press(262,65,279)
    press(276,69,348)
    steps.extend([[300,"click",159,282],[312,"move",670,309],[318,"move",662,325],
                  [324,"click",662,325],[326,"move",11,75],
                  [340,"key","F7",114],[354,"key","F6",114]])
    press(368,69,213)
    press(382,69,348)
    press(408,235,165)
    steps.append([424,"overlay"])
    plan("painted",800,32,steps,428,layer,interval=3)

def cupboards(name="cupboardview",width=800,depth=32):
    # Reopen a card with every cupboard and drawer alongside
    # two trucks, a building and scenery with the same moving surfaces.
    layer="cabinet-card"
    save_pairs(layer,[("cabinets-800/scene","w","myworlds")],Path("analysis/frames"))
    steps=[[19,"click",14,27],[96,"move",21,83],[105,"click",152,364],[111,"move",1,1],
           [122,"click",145,268],[132,"move",595,135],[142,"click",594,135],[150,"move",11,75],
           [161,"click",235,165],[165,"move",11,75]]
    # Move directly onto each control so Wine won't wait on intermediate
    # hover updates as the cursor moves across the ActiveX viewer.
    def press(t,x,y):
        steps.extend([[t-.55,"jump",x,y],[t,"down","left"],[t+.095,"up","left"],[t+1,"jump",11,75]])
    press(176,657,445)
    press(184,483,326)
    for i in range(7):
        press(208+i*18,419,434)
    turns=steps.copy()
    press(337,735,421)
    press(359,483,326)
    for i,key in enumerate(("F6","F6","F3","F3")):
        steps.append([370+i*12,"key",key,114])
    press(418,153,369)
    press(430,69,348)
    steps.append([449,"overlay"])
    plan(name,width,depth,steps,454,layer,interval=2)

    # Repeat the same seven turns with a trace of the camera and glass.
    steps=turns
    press(342,153,369)
    press(354,69,348)
    steps.append([368,"overlay"])
    plan("cupboardlight",width,depth,steps,376,layer,interval=2,timing="cabinet")

def old_roles(name="legacyroles",width=800,depth=32):
    # Two figures from worlds 1 and 3. Their earlier Walk, Drive and
    # Fly programs only run if a player edits the role or vehicle.
    layer="role-card"
    save_pairs(layer,[("roles-800/scene","w","myworlds")],Path("analysis/frames"))
    steps=[[19,"click",14,27],[96,"move",21,83],[105,"click",152,364],[111,"move",1,1],
           [122,"click",145,268],[132,"move",595,135],[142,"click",594,135],[150,"move",11,74],
           [161,"click",235,165],[165,"move",1,1],[178,"click",243,55],[180,"jump",1,1],
           [264,"click",191,50],[272,"move",16,90],[281,"click",153,369],[287,"move",1,1],
           [298,"click",69,348],[305,"move",1,1],[325,"overlay"]]
    plan(name,width,depth,steps,334,layer,interval=1,viewer=True,timing="traffic")

def sample_plans():
    # The six active Toy Box examples. Use a new guest for each Play
    # visit, including the two independent flight and order checks.
    for index,tag,end in [*((i,"",248) for i in range(1,7)),(1,"order",219),(1,"sort",217),
                          (1,"return",297),(1,"early",266),(1,"before",250)]:
        steps=max(0,index-3)
        actions=[[19,"click",14,27],[99,"move",9,1],[105,"click",152,274]]
        for j in range(steps):
            actions.append([111+5*j,"click",237,418])
            if index == 6:
                actions.append([113+5*j,"move",199,404])
        rest=[[116,"click",158,197+80*min(index,3)],[125,"move",552,254],
              [142,"move",11,68],[153,"click",235,166],[157,"move",1,1],
              [173,"click",243,55],[175,"jump",1,1]]
        actions.extend([[t+5*steps,*point] for t,*point in rest])
        if tag in ("return","early","before"):
            # Return with the trucks intact, with pieces still flying
            # or after they have come to rest. Save via My Toy Box.
            actions.extend([[end-72+wait,*point] for wait,*point in [
                [0,"click",191,50],[5,"move",21,103],[22,"click",153,369],
                [26,"move",1,1],[36,"click",69,348],[43,"move",1,1],[61,"overlay"]]])
        plan("neighbour"+str(index)+tag,800,32,actions,end+5*steps,
             interval=1,viewer=True,timing="traffic" if tag else "console")


def bullseye_plans():
    # The installed game includes a Target card in My Toy Box. Keep
    # saves separate from the timed launches so the clock log contains
    # one Play visit. The hot area of the card starts lower at 1024.
    for width,depth in ((800,32),(1024,16)):
        plan("aimsave"+str(width),width,depth,[
            [19,"click",14,27],[99,"move",9,1],[107,"click",152,364],[111,"move",1,1],
            [125,"click",145,210],[135,"move",595,135],[141,"click",594,135],[145,"move",1,1],
            [153,"click",69,348],[162,"move",12,65],[176,"click",231,163],
            [185,"click",243,55],[186,"move",1,1],[194,"click",185,53],[198,"move",11,77],
            [207,"click",152,364],[215,"move",13,64],[221,"click",69,348],[233,"move",14,65],
            [244,"click",145,268],[253,"move",595,135],[258,"click",594,135],[264,"move",11,72],
            [275,"click",69,348],[283,"move",1,1],[293,"overlay"]
        ],300,interval=3)
        large=width==1024
        def at(t,op,x,y):
            return [t,op,round(x*width/800),round(y*width/800)]
        actions=[at(19,"click",14,27),[99,"move",9,1],
                 at(107,"click",152,364),[111,"move",1,1],at(125,"click",145,210 if large else 191),
                 at(135,"move",595,135),at(141,"click",594,135),[145,"move",1,1],
                 at(154,"click",231,163),[158,"move",1,1],at(174,"click",243,55),[176,"jump",1,1]]
        x,y=(657,367) if large else (513,287)
        if large:
            pulls=[(184.19,24),(199.12,24),(214.03,21),(229.02,22),
                   (244.00,25),(259.05,25),(273.20,25),(287.76,27)]
            aim,press,drag,leave=2.14,1.84,.92,.42
            offsets,delays=range(-2,5),(.48,)
            stop,park,end=304,308,311
        else:
            pulls=[(184.03,9),(204.10,11),(218.86,15),(240.3,28)]
            aim,press,drag,leave=3.23,2.8,1.55,.35
            offsets,delays=range(-4,6),(.18,.43,.68)
            stop,park,end=258,261,265
        for release,dy in pulls:
            actions.extend([[release-aim,"jump",x,y],[release-press,"down","left"],
                            [release-drag,"jump",x,y+dy],[release,"up","left"],[release+leave,"jump",1,1]])
            for t in offsets:
                for ms in delays:
                    actions.append([round(release+t+ms,2),"frame"])
        actions.extend([at(stop,"click",185,53),[park,"jump",1,1]])
        plan("bullseyehi" if large else "bullseye",width,depth,sorted(actions),end,
             interval=1,scale=False,timing="pick")

        if large:
            # Stay in the viewer between pulls. A jump directly from
            # outside can deliver several inputs on a single update.
            for name,timing,stop,pulls in [
                ("bullseyetrack","impact",283,[(214.15,24),(224.16,25),(234.02,25),(244,25),(253.86,25),(263.71,26)]),
                ("bullseyeflight","fragments",301,[(204.37,25),(224.13,25),(244,25),(263.71,25),(283.48,25)]),
                ("bullseyepool","fragments",262,[(204.37,25),(214.2,25),(224.13,25),(234.03,25),(244,25)]),
                ("bullseyelanding","landing",242,[(204.37,25),(224.13,25)]),
            ]:
                moves=actions[:11]+[at(176,"move",567,136),at(179,"move",562,139),
                    at(182,"move",586,170),[187,"move",672,361],[190,"move",675,361]]
                for release,dy in pulls:
                    moves.extend([[release-aim,"move",x,y],[release-press,"down","left"],
                        [release-drag,"jump",x,y+dy],[release,"up","left"],[release+leave,"move",719,357]])
                    for t in offsets:
                        moves.append([round(release+t+.48,2),"frame"])
                moves.extend([at(stop,"click",185,53),[stop+4,"jump",1,1]])
                plan(name,width,depth,sorted(moves),stop+7,interval=1,scale=False,timing=timing)

def repeated_saves():
    # Loading Target and then returning to a large world can take more
    # than a minute in the Windows guest. Keep the cursor over the blue
    # border between changes while it catches up with the new picture.
    for width,depth in [(800,32),(1024,16)]:
        actions=[[19,"click",14,27],[99,"move",9,1],[107,"click",152,364],[113,"move",1,1],
                 [122,"click",69,348],[132,"move",11,72]]
        for t,y,wait in [(158,268,48),(240,210,126),(402,268,126),(564,348,78)]:
            actions.extend([[t,"click",145,y],[t+12,"move",595,135],[t+24,"click",594,135],
                            [t+33,"move",11,76]])
            for j in range(39,wait-3,6):
                actions.append([t+j,"move",10+(j//6)%3,75])
            actions.extend([[t+wait,"click",69,348],[t+wait+13,"move",11,72]])
        actions.append([675,"overlay"])
        plan("patient"+str(width),width,depth,actions,684,interval=3)

def exported_worlds():
    repeated_saves()
    bullseye_plans()
    sample_plans()
    prop_plans()
    joint_plans()
    lamp_plans()
    powered_plans()
    fuse_plans()
    spring_plans()

    # Load a browser save on a fresh PC, resave it with My Toy Box,
    # and retain the resulting Windows file pair for comparison.
    load=[[19,"click",14,27],[90,"move",26,78],[98,"click",152,364],
          [105,"move",5,1],[117,"click",145,268],[127,"move",595,135],
          [133,"click",594,135],[144,"move",1,1],[155,"click",231,163],
          [160,"move",1,1]]
    save=[[172,"click",153,369],[179,"move",5,72],[191,"click",69,348],
          [202,"move",12,110],[217,"overlay"],[225,"click",231,163],[234,"move",1,1]]
    if Path("analysis/frames/action-800/scene.zip").exists():
        save_pairs("action",[("action-800/scene","w","myworlds")],Path("analysis/frames"))
        controls=json.loads(Path(__file__).with_name('desktop-actions.json').read_text())
        start=load+[[168,"click",152,274],[172,"move",10,48]]
        # Isolate changes caused by the aerial's first Build tick and
        # the hinge guide polling its properties without any slider edit.
        for check,t,steps in (("actraw",186,[]),("actlook",210,[
            [182,"click",430,331],[184,"move",9,21],[191,"click",239,458],
            [193,"move",9,21],[200,"click",67,452],[202,"move",9,21]])):
            plan(check,800,32,start+steps+[
                [t,"click",235,166],[t+2,"move",9,21],[t+9,"click",153,369],
                [t+11,"move",9,21],[t+18,"click",69,348],[t+20,"move",9,21],
                [t+33,"overlay"]],t+41,"action")
        for name,width,bpp in [("actedit",800,32),("acthd",1024,16)]:
            def pt(x,y):
                return [round(coord*width/800) for coord in (x,y)]
            actions=[[t,op,*pt(x,y)] for t,op,x,y in start]
            t=182
            for label,x,y,*drag in controls['edits']:
                point=controls['wide'].get(label,pt(x,y)) if width==1024 else pt(x,y)
                if drag:
                    actions.extend([[t,"move",*point],[t+1,"down","left"],
                                    [t+2,"move",*pt(*drag)],[t+4,"up","left"]])
                    t+=4
                else:actions.append([t,"click",*point])
                actions.append([t+2,"move",*pt(9,21)])
                t+=9
            actions.append([t+6,"overlay"])
            plan(name,width,bpp,actions,t+14,"action",scale=False)
    if Path("analysis/frames/single-charge/scene.zip").exists():
        save_pairs("single",[("single-charge/scene","w","myworlds")],Path("analysis/frames"))
        charge_views()
        plan("single",800,32,load+[
            [170,"click",241,54],[177,"move",28,59],[187,"click",398,538],
            [193,"move",10,89],[202,"click",110,281],[210,"move",10,89],
            [223,"click",211,58],[230,"move",51,95],[247,"click",153,369],
            [258,"move",8,5],[268,"click",69,348],[280,"move",10,13],
            [291,"overlay"],
        ],300,"single",interval=3,scale=False)
        plan("chargepoint",800,32,load+[
            [170,"click",245,57],[180,"move",14,55],[189,"click",552,316],
            [198,"move",7,41],[215,"click",196,56],[226,"move",21,74],
            [235,"click",153,369],[247,"move",9,6],[260,"click",69,348],
            [272,"move",11,78],[281,"overlay"],
        ],286,"single",interval=3,scale=False)
        plan("unlit",800,32,load+[
            [170,"click",245,57],[180,"move",14,55],[195,"click",195,57],
            [205,"move",20,63],[216,"click",153,369],[225,"move",8,5],
            [239,"click",69,348],[249,"move",10,13],[261,"overlay"],
        ],270,"single",interval=3,scale=False)
        plan("chargesidle",800,32,load+[
            [170,"click",240,54],[178,"move",20,61],[190,"click",399,533],
            [200,"move",14,79],[228,"click",70,456],[236,"move",11,83],
            [245,"click",203,56],[259,"click",152,365],[270,"click",69,348],
            [283,"overlay"],
        ],292,"single",interval=3,scale=False)
    if Path("analysis/frames/charges/scene.zip").exists():
        save_pairs("charges",[("charges/scene","w","myworlds")],Path("analysis/frames"))
        plan("chargesb",800,32,load+[
            [170,"click",241,54],[177,"move",28,59],[187,"click",398,538],
            [193,"move",10,89],[202,"click",110,281],[210,"move",10,89],
            [223,"click",211,58],[230,"move",51,95],[247,"click",153,369],
            [258,"move",8,5],[268,"click",69,348],[280,"move",10,13],
            [291,"overlay"],
        ],300,"charges",interval=3,scale=False)
        plan("chargeshd",1024,16,[
            [19,"click",18,35],[90,"move",33,100],[98,"click",195,466],
            [105,"move",6,1],[117,"click",186,343],[127,"move",762,173],
            [133,"click",760,173],[144,"move",1,1],[155,"click",296,209],
            [160,"move",1,1],[170,"click",308,69],[177,"move",36,76],
            [187,"click",509,689],[193,"move",13,114],[203,"click",219,283],
            [207,"move",13,113],[222,"click",141,361],[230,"move",13,104],
            [244,"click",90,585],[252,"move",13,69],[265,"click",261,72],
            [275,"move",35,92],[287,"click",196,472],[299,"click",88,445],
            [309,"move",13,17],[322,"overlay"],
        ],330,"charges",interval=3,scale=False)
        plan("charges",800,32,load+[
            [170,"click",245,56],[177,"move",8,7],[186,"click",399,533],
            [194,"move",8,7],[204,"click",109,280],[213,"move",8,7],
            [236,"click",70,456],[244,"move",8,7],[254,"click",196,56],
            [264,"move",8,7],[273,"click",153,369],[281,"move",5,72],
            [291,"click",69,348],[301,"move",12,110],[310,"overlay"],
        ],316,"charges",interval=3,scale=False)
    for layer,stem in [("exporttruck","vehicle-800-32/glass"),("exportstack","combined/combined")]:
        save_pairs(layer,[(stem,"w","myworlds")],Path("analysis/frames"))
        edit=[[246,"click",614,305],[257,"key","F7",190],[269,"key","F6",170]] if layer=="exporttruck" else [
            [246,"click",561,326],[257,"key","F8",170],[269,"key","F3",180]]
        plan(layer,800,32,load+save+edit,281,layer)
        if layer=="exportstack":
            save_pairs("stackrefresh",[(stem,"w","myworlds")],Path("analysis/frames"))
            plan("stackrefresh",800,32,load+save+edit,281,"stackrefresh")
        if layer=="exporttruck":
            # Crossing a form boundary during load can leave the Wine
            # window waiting. Leave the pointer inside the viewer.
            slow=load[:7]+[[151,"move",577,145],[163,"click",581,160],
                           [178,"move",597,133],[202,"click",231,163],[213,"move",21,82]]
            tail=[[t+55,*a]for t,*a in save+edit]
            plan("trucklong",800,32,slow+tail,336,layer)
            again=[[270,"click",69,348],[281,"move",12,110],[301,"overlay"],
                   [316,"click",231,163],[328,"move",1,1],[344,"click",614,305],
                   [357,"hold","Control"],[361,"click",581,160],[366,"release","Control"],
                   [373,"move",597,133],[385,"key","F8",190],[401,"key","F3",190]]
            plan("trucktwice",800,32,slow+[a for a in tail if a[0]<270]+again,420,layer)
    stack_controls(load)
    instructions=load+[
        [174,"click",169,535],[181,"move",14,105],[191,"click",561,326],
        [199,"move",515,268],[215,"click",628,533],[225,"move",16,91],
    ]
    plan("stepskeys",800,32,instructions+[
        [232,"key","ArrowLeft",172],[241,"key","ArrowRight",162],[252,"click",89,266],
        [257,"move",20,179],[265,"key","ArrowRight",153],[273,"key","Tab",125],
        [281,"key","F6",145],[290,"key","F8",172],[302,"key","Delete",133],
        [311,"key","F3",160],[321,"key","Escape",181],[334,"click",78,449],
        [343,"move",20,179],[351,"key","F4",160],
    ],365,"exportstack",interval=2,timing="pick")
    lift=[
        [232,"key","PageUp",138],[244,"click",89,266],[247,"move",20,179],
        [253,"key","PageUp",168],[264,"key","ArrowUp",140],[276,"hold","Control"],
        [276.26,"key","ArrowRight",126],[276.61,"release","Control"],[288,"key","PageDown",160],
        [296,"key","F3",158],[306,"click",216,266],[309,"move",20,179],
        [318,"click",78,449],[322,"move",20,179],[330,"key","F3",142],
        [339,"key","F3",142],[348,"key","F3",142],[357,"key","F3",142],
        [366,"key","F3",142],[375,"key","F3",142],[385,"key","F4",133],
    ]
    plan("stepslift",1024,16,instructions+lift,395,"exportstack",interval=2,timing="pick")
    # The viewer stopped advancing for 39 s after crossing to the PDA
    # in stepslift. Keep the pointer in Viz, and start 14 s later.
    for name,hold in (("stepslift2",False),("stepslift3",True)):
        timeline=instructions[:-1]+[[226,"jump",492,223]]
        for time,op,*args in lift:
            t=time+14
            if hold and op=="click" and t in (258,320):
                timeline.extend([[t-3,"jump",*args],[t-.36,"down","left"],[t+.52,"up","left"]])
            else:
                timeline.append([t,op,*args])
        plan(name,1024,16,timeline,409,"exportstack",interval=2,timing="pick")
    plan("stacksteps",800,32,instructions+[
        [237,"click",89,266],[244,"move",20,179],[257,"click",216,266],
        [264,"move",20,179],[277,"click",78,449],[285,"move",20,179],
        [298,"click",169,535,"right"],[307,"move",43,530],[319,"click",111,537],
        [326,"move",38,536],[338,"click",562,330],[347,"move",510,255],
        [361,"click",169,535,"right"],[373,"click",129,569],[381,"move",16,535],
        [396,"click",562,323],[405,"move",544,250],[420,"key","F7",146],
        [434,"key","F3",163],
    ],448,"exportstack",scale=False)
    plan("staticplay",800,32,load+[
        [172,"click",245,57],[182,"move",24,66],[198,"click",291,524],
        [207,"move",39,517],[221,"click",156,237],[232,"move",25,158],
        [246,"click",57,167],[254,"move",16,95],[266,"click",321,524],
        [277,"move",13,80],[289,"click",399,535],[298,"move",37,95],
        [310,"click",57,166],[319,"move",14,195],[330,"click",244,53],
        [340,"move",15,87],[353,"click",194,53],[361,"move",14,95],
    ],372,"exportstack",interval=3,scale=False)
    plan("playclock",800,32,load+[
        [172,"click",245,57],[182,"move",24,66],[198,"click",291,524],
        [207,"move",39,517],[226,"click",321,524],[236,"move",18,90],
        [261,"click",399,535],[270,"move",12,90],[284,"click",255,56],
        [292,"move",12,90],[306,"click",255,56],[314,"move",12,90],
        [329,"click",212,303],[338,"move",12,90],[352,"click",540,363],
        [361,"move",12,90],[380,"key","Escape",132],[394,"click",255,56],
        [403,"move",12,90],
    ],416,"exportstack",interval=3,scale=False)
    plan("stackpin",800,32,load+[
        [174,"click",562,322],[185,"hold","Shift"],[196,"click",562,322],
        [207,"move",541,299],[219,"move",517,306],[232,"click",517,306],
        [244,"move",517,305],[254,"click",517,305],[265,"release","Shift"],
        [273,"move",506,250],[284,"key","F3",146],[298,"key","F4",135],
        [315,"move",562,322],[321,"click",562,322],[333,"hold","Shift"],
        [344,"click",562,322],[357,"move",516,305],[367,"click",516,305],
        [382,"release","Shift"],[397,"move",410,193],[410,"key","F3",113],
    ],422,"exportstack",interval=3,scale=False)
    plan("stackstud",800,32,load+[
        [174,"click",658,446],[182,"move",562,322],[191,"click",562,322],
        [202,"move",504,195],[213,"click",504,195],[223,"hold","Shift"],
        [233,"move",504,195],[241,"click",504,195],[252,"move",536,183],
        [262,"click",536,183],[273,"move",533,193],[284,"click",533,193],
        [295,"move",534,203],[306,"click",534,203],[317,"move",571,226],
        [327,"click",571,226],[339,"release","Shift"],[350,"move",506,183],
        [362,"hold","Shift"],[371,"move",623,293],[381,"click",623,293],
        [395,"release","Shift"],[408,"key","F3",129],[421,"key","F4",156],
    ],435,"exportstack",interval=3,scale=False)
    plan("stackdrag",800,32,load+[
        [172,"click",562,323],[182,"move",562,323],[187,"down","right"],
        [192,"move",562,285],[199,"move",562,249],[207,"up","right"],
        [214,"move",608,216],[225,"key","F3",150],[237,"move",562,323],
        [241,"down"],[245,"move",581,324],[250,"move",610,319],
        [258,"key","Escape",150],[265,"up"],[270,"move",628,275],
        [281,"move",562,323],[285,"down"],[290,"move",586,324],
        [296,"move",607,326],[302,"up"],[307,"move",623,265],
        [319,"key","F3",136],[331,"key","F4",136],[343,"key","F3",136],
        [355,"key","Enter",144],[368,"key","PageUp",110],[382,"key","PageDown",104],
        [397,"key","Delete",140],[412,"key","F3",145],
    ],429,"exportstack",scale=False)
    plan("stackclimb",800,32,load+[
        [173,"click",562,323],[183,"hold","Control"],[188,"down"],
        [195,"move",586,324],[202,"move",607,326],[208,"release","Control"],
        [217,"key","Escape",186],[226,"up"],[231,"move",616,288],
        [244,"key","F4",160],[257,"key","F3",160],[269,"click",169,535,"right"],
        [280,"click",129,567],[291,"move",80,499],[302,"click",562,323],
        [314,"move",540,280],[325,"click",116,553],[337,"click",562,323],
        [350,"move",540,280],[362,"click",128,507],[374,"click",562,330],
        [384,"move",551,292],[398,"click",116,521],[412,"click",562,323],
        [422,"move",551,292],[436,"click",169,535],[448,"move",46,511],
        [460,"click",169,535,"right"],[471,"move",43,500],
    ],488,"exportstack",interval=3,scale=False)
    plan("steps565",1024,16,[
        [19,"click",18,35],[90,"move",33,100],[98,"click",195,466],
        [105,"move",6,1],[117,"click",186,343],[127,"move",762,173],
        [133,"click",760,173],[144,"move",1,1],[155,"click",296,209],
        [160,"move",1,1],[174,"click",216,685],[181,"move",18,134],
        [191,"click",718,417],[199,"move",659,343],[215,"click",804,682],
        [225,"move",20,116],[237,"click",114,340],[244,"move",26,229],
        [257,"click",276,340],[264,"move",26,229],[277,"click",100,575],
        [285,"move",26,229],[298,"click",216,685,"right"],[307,"move",55,678],
        [338,"click",719,422],[350,"move",647,288],[366,"click",167,719],
        [378,"move",35,660],[392,"click",719,413],[405,"move",655,270],
        [420,"key","F7",149],[437,"key","F3",140],
    ],452,"exportstack",interval=3,scale=False)
    edit_keys=load+[
        [171,"click",562,323],[181,"key","Delete",118],[189,"click",562,326],[195,"move",619,264],
    ]
    plan("keyover",800,32,edit_keys+[
        [205,"hold","F7"],[206,"key","Enter",188],[207.1,"key","F6",185],
        [208.1,"release","F7"],[217,"hold","F6"],[217.6,"key","F7",157],
        [219.5,"release","F6"],[228,"hold","Tab"],[228.7,"hold","Enter"],
        [230.5,"release","Enter"],[231.35,"release","Tab"],[242,"hold","Enter"],
        [242.6,"hold","F6"],[243.2,"release","Enter"],[244.4,"release","F6"],
        [256,"key","F3",190],[264,"key","F3",171],[273,"key","F3",155],
        [282,"key","F3",170],[291,"key","F3",166],
    ],300,"exportstack",interval=1,timing="pick")
    plan("keymodifier",800,32,edit_keys+[
        [205,"key","Enter",130],[212,"key","F7",124],[219,"key","Enter",168],
        [226,"key","F7",157],[233,"key","Enter",158],[240,"key","F7",132],
        [247,"key","Enter",151],[254,"key","F7",172],[262,"hold","Control"],
        [262.23,"hold","z"],[262.42,"release","Control"],[263.67,"release","z"],
        [274,"hold","Control"],[274.21,"hold","y"],[274.4,"release","Control"],
        [275.65,"release","y"],[286,"hold","Control"],[286.31,"hold","z"],
        [286.45,"release","z"],[287.95,"release","Control"],[297,"key","F4",150],
        [306,"hold","Control"],[306.24,"hold","z"],[306.79,"hold","y"],
        [307.89,"release","z"],[309.38,"release","y"],[309.95,"release","Control"],
        [319,"key","F3",160],[327,"key","F3",159],[335,"key","F3",170],
        [343,"key","F3",162],
    ],353,"exportstack",interval=1,timing="pick")
    plan("keypriority",1024,16,edit_keys+[
        [205,"hold","F8"],[205.21,"key","F5",184],[206.67,"release","F8"],
        [216,"key","F3",153],[224,"key","F3",139],[232,"key","F3",158],
        [240,"key","F3",159],[248,"key","F3",160],[260,"hold","F8"],
        [260.6,"hold","Delete"],[261.18,"release","Delete"],[262.5,"release","F8"],
        [273,"key","F3",153],[281,"key","F3",165],[289,"key","F3",171],
        [297,"key","F3",172],[305,"key","F3",168],[313,"key","F3",173],
    ],322,"exportstack",interval=1,timing="pick")
    plan("keypriority2",1024,16,edit_keys+[
        [206,"hold","F8"],[206.071,"hold","F5"],[206.251,"release","F5"],
        [206.279,"release","F8"],[221,"key","F3",133],[236,"hold","F8"],
        [236.19,"hold","Delete"],[236.82,"release","F8"],[237.1,"release","Delete"],
        [252,"key","F3",150],[266,"key","F3",159],[282,"key","F4",145],
        [295,"key","F4",150],[311,"key","F3",164],
    ],320,"exportstack",interval=1,timing="pick")
    plan("keypriority3",800,32,edit_keys+[
        [206,"hold","F8"],[206.081,"hold","F5"],[206.235,"release","F5"],
        [206.28,"release","F8"],[219,"key","F3",133],[233,"hold","Insert"],
        [233.16,"hold","Delete"],[233.81,"release","Insert"],[234.1,"release","Delete"],
        [246,"key","F3",140],[257,"key","F3",164],[270,"hold","F8"],
        [272.5,"release","F8"],[284,"key","F3",145],[296,"key","F3",155],
        [308,"key","F3",170],
    ],317,"exportstack",interval=1,timing="pick")
    plan("keypriority4",800,32,edit_keys+[
        [206.46,"hold","F8"],[206.55,"hold","F5"],[206.64,"release","F5"],
        [206.7,"release","F8"],[221,"key","F3",132],[236.45,"hold","Insert"],
        [236.56,"hold","Delete"],[237.21,"release","Insert"],[237.34,"release","Delete"],
        [252,"key","F3",150],[266,"key","F3",159],[282,"key","F4",145],
        [295,"key","F4",150],[311,"key","F3",164],
    ],320,"exportstack",interval=1,timing="pick")
    plan("keymotion",800,32,edit_keys+[
        [205,"hold","ArrowUp"],[205.15,"key","F6",127],[205.58,"release","ArrowUp"],
        [214,"key","F3",156],[221,"key","F3",156],[228,"key","F4",156],
        [235,"key","F4",156],[242,"key","F3",156],[249,"key","F3",156],
        [259,"hold","F7"],[259.49,"key","PageUp",154],[260.62,"release","F7"],
        [269,"key","F3",142],[276,"key","F3",142],[283,"key","F3",142],
        [290,"key","F3",142],[297,"key","F3",142],[304,"key","F3",142],
        [311,"key","F3",142],[320,"key","F4",145],[328,"key","F4",144],
        [336,"key","F4",161],[344,"key","F4",145],[352,"key","F4",140],
        [360,"key","F4",130],[368,"key","F4",141],
    ],378,"exportstack",interval=1,timing="pick")
    plan("keypaint",800,32,edit_keys+[
        [205,"hold","F7"],[205.49,"key","PageUp",154],[206.62,"release","F7"],
        [215,"key","F3",142],[223,"key","F3",142],[231,"key","F3",142],
        [239,"key","F3",142],[247,"key","F3",142],[255,"key","F3",142],
        [265,"key","F4",142],[272,"key","F4",142],[279,"key","F4",142],
        [286,"key","F4",142],[293,"key","F4",142],[300,"key","F4",142],
        [315,"hold","PageUp"],[315.075,"key","Tab",130],[315.237,"release","PageUp"],
        [324,"key","F3",154],[332,"key","F4",153],[339,"key","F3",143],
    ],350,"exportstack",interval=1,timing="pick")
    plan("keychange",800,32,edit_keys+[
        [205.41,"hold","ArrowLeft"],[205.49,"hold","ArrowRight"],[205.59,"release","ArrowRight"],
        [205.65,"release","ArrowLeft"],[213,"key","F3",139],[220,"key","F4",149],
        [227,"key","F3",140],[236.4,"hold","ArrowLeft"],[236.48,"hold","ArrowRight"],
        [236.56,"release","ArrowLeft"],[236.64,"release","ArrowRight"],[244,"key","F3",133],
        [251,"key","F4",153],[258,"key","F3",147],[267.39,"hold","PageUp"],
        [267.51,"hold","ArrowRight"],[267.64,"release","PageUp"],[267.94,"release","ArrowRight"],
        [275,"key","F3",142],[282,"key","F3",146],[289,"key","F4",160],
        [296,"key","F4",146],[305.42,"hold","ArrowRight"],[305.53,"hold","ArrowLeft"],
        [305.68,"release","ArrowRight"],[305.91,"release","ArrowLeft"],[314,"key","F3",135],
        [321,"key","F3",124],[328,"key","F4",157],[335,"key","F4",164],
    ],344,"exportstack",interval=1,timing="pick")
    plan("keytiming",800,32,load+[
        [171,"click",562,323],[181,"key","Delete",118],[189,"click",562,326],
        [195,"move",619,264],[205,"key","Enter",141],[214,"key","PageUp",40],
        [220,"key","F3",155],[226,"key","PageUp",70],[232,"key","F3",155],
        [238,"key","PageUp",100],[244,"key","F3",155],[250,"key","PageUp",110],
        [256,"key","F3",155],[262,"key","PageUp",140],[268,"key","F3",155],
        [274,"key","PageUp",180],[280,"key","F3",155],[286,"key","PageUp",230],
        [292,"key","F3",155],[298,"key","PageUp",280],[304,"key","F3",155],
        [310,"key","PageUp",340],[316,"key","F3",155],[322,"key","PageUp",400],
        [328,"key","F3",155],[334,"key","ArrowUp",110],[342,"key","F3",125],
        [350,"key","ArrowUp",285],[358,"key","F3",158],[366,"key","ArrowUp",420],
        [374,"key","F3",157],[382,"key","PageUp",110],[390,"key","PageDown",115],
        [398,"key","F3",159],[406,"key","F3",169],
    ],416,"exportstack",interval=2,scale=False)


def collect():
    saves.mkdir(parents=True, exist_ok=True)
    cases=[("nativesave","native-start"),("modelcheck","native-model-world")]
    for name,stem in [("glasscase","native-glass"),("palettesave","native-16"),("pairsmore","native-combined")]:
        if (windows/(name+"-overlay.zip")).exists():
            cases.append((name,stem))
    for name,stem in cases:
        with ZipFile(windows/(name+"-overlay.zip"))as session:
            for kind in ("bmp","lca"):
                files=[k for k in session.namelist() if "/myworlds/" in k.lower() and k.lower().endswith("."+kind)]
                if len(files)!=1:
                    raise ValueError(f"Expected one {kind} file in the new {name} layer. Review the session screenshots.")
                (saves/(stem+"."+kind)).write_bytes(session.read(files[0]))
    print("Collected the Windows saves in",saves)

if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("action",choices=("prepare","pairs","collect","menus","roundtrip","exports","monitors","vb-math","reload-trucks","reload-six","roles","cabinets","displays","painted"))
    cli.add_argument("--install",type=Path,default=windows/"full-overlay.zip")
    cli.add_argument("--mfc",type=Path,default=windows/"mfc40.dll")
    args=cli.parse_args()
    if args.action=="prepare":
        prepare(args.install,args.mfc)
        menus()
    elif args.action=="pairs":pairs()
    elif args.action=="roundtrip":roundtrip()
    elif args.action=="exports":exported_worlds()
    elif args.action=="vb-math":vb_math()
    elif args.action=="roles":old_roles()
    elif args.action=="cabinets":cupboards()
    elif args.action=="displays":
        displays()
        repeat_display()
        for i in range(40):after_display(i)
    elif args.action=="painted":painted()
    elif args.action=="reload-trucks":reload_trucks()
    elif args.action=="reload-six":
        reopen_six(800,32)
        reopen_six(1024,16)
    elif args.action=="monitors":
        viewer_files()
        viewer_plans()
    elif args.action=="collect":collect()
    else:menus()
