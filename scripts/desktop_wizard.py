"""Compare the Wizard's changing portrait with the two startup recordings."""
from pathlib import Path
import json
import zlib
import numpy as np
from PIL import Image
from desktop_sound import ROOT, RATE, devices, reference, correlate

def portraits(log):
    mask=np.uint8([248,252,248] if log["depth"]==16 else [255,255,255])
    ids={}
    for n in range(1,29):
        p=Path("public/art")/f'WIZ_{log["width"]}-{n}.png'
        with Image.open(p) as source:
            assert list(source.size)==log["rect"][2:]
            data=np.asarray(source.convert("RGB")) & mask
            ids[zlib.crc32(data)]=n
    assert len(ids)==28
    frames=[]
    for ms,crc in log["frames"]:
        # Ignore the loading screen. Once the first Wizard painting is
        # visible, require every change to identify a complete portrait.
        if not frames and crc not in ids:continue
        frames.append((ms/1000,ids[crc]))
    return frames

def match(device,clip,t):
    samples,times,ends=device
    start=int(np.interp(t-.7,times,ends))
    end=int(np.interp(t+4,times,ends))
    source=reference(clip)[:RATE*2]
    offset=start+int(np.argmax(correlate(samples[start:end],source)))
    for i in range(2):
        assert np.corrcoef(source[:,i],samples[offset:offset+len(source),i])[0,1]>.97
    return np.interp([offset,offset+len(source)],ends,times)

def session(name):
    prefix="wizard-mix-"
    log=json.loads((ROOT/(prefix+name)/"wizard.json").read_bytes())
    frames=portraits(log)
    ids=[n for t,n in frames]
    last=ids.index(14)
    # Windows can skip a ten-millisecond frame on a display refresh.
    entry=ids[:last+1]
    assert entry==sorted(set(entry)) and len(entry)>=10
    assert entry[:1]==[1] and entry[-2:]==[13,14]
    t13,t14=(frames[i][0] for i in (last-1,last))
    audio=devices(name,prefix)[3]
    start,end=match(audio,"I0013",t13)
    voice,_=match(audio,"I2001",t14)
    # The output clock can advance slightly ahead of the displayed
    # picture. The busy wait prevents picture 14 from painting during
    # the body of the arrival clip.
    assert t13-.12<=start and end<=t14+.12 and abs(voice-t14)<.45
    assert t14-t13>.95
    assert ids[last+1]==16 and ids[-1]==15
    frameset=set(ids)
    print(log["width"],len(frames),"identified pictures,",len(frameset),"distinct,",
          f"{t14-t13:.3f} s on 13, voice {voice-t14:+.3f} s from frame 14")
    return frameset

if __name__=="__main__":
    observed=session("wandstop")|session("wandstopwide")
    assert observed==set(range(1,29))
    print("All 28 Wizard images identified across both layouts")
