"""Make a separate diagnostic build of the local BoxedWine interpreter.

Log transitions of the x87 status word, leaving the guest and the
comparison emulator unmodified. This is specific to Web build 28 (st).
"""
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse
import json
import subprocess

ROOT = Path("analysis/windows")
SOURCE = ROOT/"Boxedwine-26R2-Web-build28/www/st/boxedwine.wasm"
TARGET = ROOT/"watch-arithmetic.wasm"
CONTROL = ROOT/"operand-tag.wasm"
DIGEST = "adc44242e18b2f03874597df20d6a9d7e84bbc0c2312ea4ef66d8355bf9a93f0"

def observe(lines):
    # Interpreter CPU + 112 is the current instruction. FNINIT stores
    # the initial control word and zero status at 312 + 84 and +88.
    # FNCLEX masks that status by 0x7f00. The VB code tests bits 0,2,3.
    index=next(i for i,s in enumerate(lines) if s.startswith("  (func "))
    lines[index:index]=['  (import "env" "creatorArithmetic" (func $watch (param'+' i32'*15+')))',
                        '  (global $address (mut i32) (i32.const 0))',
                        '  (global $operand (mut i32) (i32.const 0))',
                        *[f"  (global $prev{i} (mut i32) (i32.const 0))" for i in range(3)]]
    functions={int(s.split()[1][2:]):i for i,s in enumerate(lines)
               if s.startswith("  (func $f") and s.split()[1][2:].isdigit()}
    assert "i64.const 895" in lines[functions[1989]+2]
    # The m32real load reads a guest address and holds the raw bits
    # in local 1 before promotion to a temporary floating-point register.
    load=functions[1994]
    assert lines[load+9:load+12]==["    local.get $p2","    call $f1873","    local.set $p1"]
    lines.insert(load+12,"""    local.get $p2
    global.set $address
    local.get $p1
    global.set $operand""")
    for n in range(1868,1741,-1):
        start=functions[n]
        body=lines[start:functions[n+1]]
        assert body[0].endswith("(type $t1) (param $p0 i32) (param $p1 i32)")
        assert body.count("    i32.store offset=600")==1 and body.count("    i32.store offset=112")==1
        here=body.index("    i32.store offset=112")
        # Log both divisions in modeswitch_MouseDown on success as
        # well as on failure, for a control from the very same run.
        extra="""    local.get $p0
    i32.load offset=112
    i32.const 0x005a8e0e
    i32.eq
    i32.or
    local.get $p0
    i32.load offset=112
    i32.const 0x005a8e33
    i32.eq
    i32.or""" if n==1756 else ""
        body.insert(here,f"""    local.get $p0
    i32.load offset=400
    local.tee $post
    local.get $prior
    i32.xor
    i32.const 13
    i32.and
{extra}
    if
      local.get $p0
      local.get $p0
      i32.load offset=112
      i32.const {n}
      local.get $prior
      local.get $post
      global.get $prev2
      global.get $prev1
      global.get $prev0
      local.get $p0
      i32.load offset=4
      global.get $address
      global.get $operand
      local.get $p0
      i32.load8_u offset=392
      local.get $p0
      i32.load8_u offset=584
      i32.const 433992
      i32.load8_u
      local.get $p0
      f64.load offset=376
      f32.demote_f64
      i32.reinterpret_f32
      call $watch
    end
    global.get $prev1
    global.set $prev2
    global.get $prev0
    global.set $prev1
    local.get $p0
    i32.load offset=112
    global.set $prev0""")
        body.insert(body.index("    i32.store offset=600")+1,"""    local.get $p0
    i32.load offset=400
    local.set $prior""")
        body.insert(1,"    (local $prior i32) (local $post i32)")
        lines[start:functions[n+1]]=body
    return lines

def build(tools):
    from wasmtime import wat2wasm
    assert sha256(SOURCE.read_bytes()).hexdigest()==DIGEST,"Unexpected interpreter build"
    with TemporaryDirectory() as tmp:
        text=Path(tmp)/"interpreter.wat"
        subprocess.run([tools/"wasm2wat","--generate-names","--enable-all",SOURCE,"-o",text],check=True)
        original="\n".join(observe(text.read_text().splitlines()))
        TARGET.write_bytes(wat2wasm(original))
        # f2003 checks the tag of register 8, a scratch register for
        # memory operands. f1994 replaces its value but can leave the
        # old 'zero' tag behind. The control build marks a freshly read
        # normal finite f32 as valid. No changes to zeros of either sign,
        # subnormals, infinities, NaNs, guest instructions or status flags.
        marker="    global.set $operand"
        assert original.count(marker)==1
        corrected=original.replace(marker,marker+"""
    local.get $p1
    i32.const 23
    i32.shr_u
    i32.const 255
    i32.and
    i32.const 1
    i32.sub
    i32.const 254
    i32.lt_u
    if
      local.get $p0
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if
        local.get $p0
        i32.const 0
        i32.store8 offset=80
      end
    end""")
        CONTROL.write_bytes(wat2wasm(corrected))
    print("Observing 127 x87 instruction handlers",TARGET,"and testing the operand tag separately in",CONTROL)

def routes():
    # Single green charge. Give the interpreter longer to open each form
    # and keep the final OK and Build clicks away from the colour rows.
    common=[[26,"click",14,27],[166,"move",26,78],[175,"click",152,364],
            [182,"move",5,1],[193,"click",145,268],[202,"move",595,135],
            [210,"click",594,135],[221,"move",1,1],[232,"click",231,163],
            [237,"move",1,1],[247,"click",240,54],[255,"move",20,61],
            [267,"click",399,533]]
    exit_panel=[[305,"jump",70,456],[308,"click",70,456],[315,"jump",203,56],[319,"click",203,56]]
    variants={"crossrow":[[277,"move",14,79]],"skiprow":[[277,"jump",14,79]],
              "closed":[[277,"jump",14,79]],
              "directok":[],
              "green":[[277,"jump",110,281],[283,"click",110,281]],
              "outside":[[277,"jump",400,534],[283,"jump",364,170],[289,"jump",7,100],[295,"jump",80,71]],
              "rowpoints":[[277,"jump",303,420],[283,"jump",206,306],[289,"jump",110,193],[295,"jump",14,79]]}
    variants["directvalue"]=variants["directok"]
    variants["movevalue"]=variants["outside"]
    for name,points in variants.items():
        # Keep the final pointer position in the closed-panel control.
        before,after=common,exit_panel
        if name=="closed":
            before=common[:-1]+[[267,"move",399,533]]
            after=exit_panel[2:]
        p=dict(mode="st",width=800,bpp=32,interval=4,duration=340,program="softwin",
               overlay=["single","pathcase","mfc","installed"],actions=before+points+after)
        (ROOT/(name+".json")).write_text(json.dumps(p,indent=1))

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tools",type=Path,help="Path to the WABT bin directory")
    build(parser.parse_args().tools)
    routes()
