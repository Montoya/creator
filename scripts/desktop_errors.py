"""Match VB runtime error 11 in local Wine traces to compiled event handlers."""
from pathlib import Path
from collections import Counter
import argparse
import json
import re

def event_index():
    result = {}
    # Every VB5 native handler registers the address of its method's
    # exception record in the stack frame. MSVBVM50 passes the same
    # address in EDI during the first RtlUnwind.
    for path in Path("analysis/assembly").glob("*.asm"):
        m = re.search(r"mov dword ptr \[ebp - 8\], (0x[0-9a-f]+)",path.read_text())
        if m:
            result[int(m[1],16)] = path.stem
    lines = Path("analysis/decompiled/native/legocontrols.ocx.asm").read_text()
    sliders = json.loads(Path("analysis/sliders.json").read_text())
    for group,info in sliders.items():
        for name,address in info["methods"].items():
            start = int(address,16)
            r = re.search(rf"^{start:08x}  .*?(?=\n\n|\Z)",lines,re.M|re.S)
            if not r:continue
            m = re.search(r"MOV dword ptr \[EBP \+ -0x8\],0x([0-9a-f]+)",r[0])
            if m:
                result[int(m[1],16)] = group+'.'+name
    return result

def errors(path,methods):
    frames = 0
    loaded = {}
    pending = set()
    for line in path.read_text(errors="replace").splitlines():
        m = re.match(r"(\d+)\.png ",line)
        if m:frames = int(m[1])
        parts = line.split(':')
        thread = parts[0]
        m = re.search(r'\\legocontrols\.ocx" at ([\da-f]+): native',line,re.I)
        if m:loaded[thread] = int(m[1],16)
        if "seh:dispatch_exception esi=800a000b" in line:
            pending.add(thread)
        if thread not in pending:continue
        m = re.search(r"seh:__regs_RtlUnwind esi=\w+ edi=([\da-f]+)",line,re.I)
        if not m:continue
        value = int(m[1],16)
        if thread in loaded and 0 <= value-loaded[thread] < 0x15000:
            value += 0x11000000-loaded[thread]
        yield frames,value,methods.get(value,"unidentified")
        pending.remove(thread)

def arithmetic():
    """Check the result of the separate, controlled VB5 calculations."""
    for case in ("vbcalc","vbcalcslow"):
        log=(Path("analysis/windows/frames")/case/"windows.log").read_text(errors="replace")
        # The guest console sometimes emits one ANSI cursor sequence
        # between each pair of characters and another instead of spaces.
        text=re.sub(r"\x1b\[[0-9;?]*[A-Za-z]|\s","",log)
        for line in ("Slider 00000000 flags 0","Passed 2048 VB5 row tests",
                     "Passed 100 VB5 timer decrements","Complete 0"):
            if line.replace(" ","") not in text:
                raise ValueError(f"{case} failed to report {line}")
        results=re.findall(r"prior(\d+),decrement(\d+),Buildswitch(\d+),values993125",text)
        if results!=[("0","0","0"),("4","4","4")]:
            raise ValueError(f"{case} unexpected status flags {results}")
        print(case,"2048 row tests and 100 decrements passed. Both calculations preserved the prior flag.")

def traces(methods):
    """Distinguish an actual zero from a stale tag in the local interpreter."""
    import struct
    import pefile
    root=Path("analysis/windows/frames")
    def load(run):
        path=root/run/"windows.log"
        raw=path.read_text(errors="replace")
        rows=[]
        for line in raw.splitlines():
            if not line.startswith("x87 "):continue
            _,ms,thread,pc,op,*values=line.split()
            before,after,*rest=[int(s,16) for s in values]
            rows.append(dict(t=int(ms),thread=int(thread),pc=int(pc,16),op=int(op),
                             before=before&13,after=after&13,registers=rest))
        return rows,list(errors(path,methods))
    def changes(log):
        return [row for row in log if row['before']!=row['after']]
    for run in ("math-vbcalcslow","tag-vbcalcslow"):
        rows,events=load(run)
        assert not events
        # The standalone control deliberately divides by zero twice
        # and clears the flag with FNCLEX on both occasions.
        assert [(r['op'],r['before'],r['after']) for r in changes(rows)]==[(1850,0,4),(1812,4,0)]*2
        print(run,"two genuine zero divisors detected and cleared")
    exe=pefile.PE("LEGO_Creator_NoCD/Creator.exe",fast_load=True)
    vb=pefile.PE("analysis/game/msvbvm50.dll",fast_load=True)
    def code(pe,addr,data):
        target=bytes.fromhex(data)
        assert pe.get_data(addr-pe.OPTIONAL_HEADER.ImageBase,len(target))==target
    code(exe,0x5a8e0e,"d835001d4000")
    code(exe,0x5a8e33,"d835081d4000")
    assert struct.unpack("<3f",exe.get_data(0x1d00,12))==(1024.,1000.,15.)
    # Convert the signed low word of the mouse position to a Single,
    # followed by the X scale lookup and division at 0f06c03f.
    code(vb,0xf048d78,"0fbf45140faf056421110f8945f8db45f8d91c2457e81639fdff")
    code(vb,0xf01c6a8,"558b4c24088bec83ec04f64110010f8580f90400")
    code(vb,0xf06c03c,"d9450cd87108d801")
    for run in ("math-crossrow","math-skiprow","math-rowpoints","math-green","math-movevalue","math-directvalue"):
        rows,events=load(run)
        change=changes(rows)
        assert len(change)==2,run
        first,last=change
        rocker=run=="math-directvalue"
        assert first['pc']==(0x5a8e0e if rocker else 0xf06c03f)
        assert (first['op'],first['before'],first['after'])==(1756,0,4)
        assert (last['pc'],last['before'],last['after'])==(0xf0fd1f4,4,0)
        assert first['thread']==last['thread']
        expected="frmWiz.modeswitch_MouseDown" if rocker else "frmViz.Viz_GetMovementValues"
        assert [ev[2] for ev in events]==[expected]
        if not rocker:
            assert first['registers'][:3]==[0xf048d86,0xf048d89,0xf06c03c]
        if run.endswith("value"):
            # The two successful divisions on entering Play provide
            # known operands and tag values from the same process.
            assert rows[0]['registers'][3:7]==[800,0x401d00,0x44800000,0]
            assert rows[1]['registers'][3:7]==[800,0x401d08,0x41700000,0]
            eax,addr,bits,tag,cached=first['registers'][3:8]
            value=struct.unpack("<f",struct.pack("<I",bits))[0]
            assert (eax,value,tag,cached)==((800,1024,1,1) if rocker else (7*15,15,1,1))
            if rocker:assert addr==0x401d00
            if len(first['registers'])>=10:assert first['registers'][9]==bits
            print(run,"nonzero divisor",value,"marked zero in the guest interpreter")
        else:print(run,"mouse scaling set flag before",expected)
    rows,events=load("math-closed")
    assert not changes(rows) and not events
    print("Panel closed, no arithmetic exception")
    for run in ("tag-directvalue","tag-movevalue","tag-green"):
        rows,events=load(run)
        assert not changes(rows) and not events,(run,changes(rows),events)
        assert [r['pc'] for r in rows]==[0x5a8e0e,0x5a8e33]*2,(run,rows)
        assert all(r['registers'][6]==0 for r in rows)
        print(run,"entered Play and returned to Build without a flagged division")

def compare_panel(engine):
    """Compare complete screens using the camera from each guest run."""
    from PIL import Image
    root=Path("analysis/windows/frames")
    web=Path("analysis/frames")/("" if engine=="chromium" else engine)
    count=0
    for run in ("directvalue","movevalue","green"):
        folder=root/("tag-"+run)
        def pixels(path):
            with Image.open(path) as source:
                assert source.size==(800,600)
                return source.convert("RGB").tobytes()
        # The stored eye and the Home calculation differ by one unit.
        # Select it from the initial world only. Never switch mid-run.
        candidates=[web/("panel-"+run+suffix) for suffix in ("","-disc")]
        first=pixels(folder/"060.png")
        matches=[path for path in candidates if pixels(path/"60.png")==first]
        assert len(matches)==1,(run,matches)
        path=matches[0]
        for n in (60,64,69,73,78,81,83,85):
            assert pixels(folder/f"{n:03d}.png")==pixels(path/f"{n}.png"),(engine,run,n)
            count+=1
        print(engine,run,path.name,"all eight screen comparisons passed")
    print(engine,count,"full screens from the separate operand-tag test")

if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--arithmetic",action="store_true",help="Verify the separate VB5 arithmetic guest logs")
    cli.add_argument("--trace",action="store_true",help="Verify the arithmetic observer and operand-tag controls")
    cli.add_argument("--panel",choices=("chromium","webkit","firefox"),help="Check the browser's separate panel replays")
    args=cli.parse_args()
    if args.panel:compare_panel(args.panel)
    if args.arithmetic:arithmetic()
    methods = event_index()
    if args.trace:traces(methods)
    counts = Counter()
    for path in sorted(Path("analysis/windows/frames").glob("*/windows.log")):
        for frames,value,method in errors(path,methods):
            print(f"{path.parent.name} after {frames:03}  {value:08X}  {method}")
            counts[method]+=1
    print(sum(counts.values()),"reports across",len(counts),"handlers")
