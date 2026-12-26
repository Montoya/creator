"""Check the level and stereo balance of CD audio in two guest sessions.

Requires desktop-check.mjs --measure-audio. No host or microphone capture.
"""
from pathlib import Path
from collections import defaultdict
import json
import wave
import numpy as np

ROOT = Path("analysis/windows/frames")
RATE = 11025

def devices(name,prefix="mix-"):
    directory=ROOT/(prefix+name)
    groups=defaultdict(list)
    for row in json.loads((directory/"sound.json").read_bytes()):
        groups[row["id"]].append(row)
    result={}
    for i,rows in groups.items():
        channels=rows[0]["channels"]
        end=0
        for block in rows:
            assert block["rate"]==RATE and block["channels"]==channels
            assert block["from"]==block["first"]==end, (name,i,"lost guest samples",end)
            end=block["end"]
        file=directory/f"audio-{i}.f32"
        assert file.stat().st_size==end*channels*4,(name,i,"incomplete capture")
        pcm=np.memmap(file,dtype="<f4",mode="r").reshape(-1,channels)
        result[i]=(pcm,[r["ms"]/1000 for r in rows],[r["end"] for r in rows])
    return result

def reference(clip):
    with wave.open("public/art/audio/"+clip+".wav","rb") as f:
        width=f.getsampwidth()
        assert width in (1,2) and f.getframerate()==2*RATE
        data=f.readframes(f.getnframes())
        raw=np.frombuffer(data,dtype="u1" if width==1 else "<i2").astype(float)
        pcm=(raw-128)/128 if width==1 else raw/32768
        pcm=pcm.reshape(-1,f.getnchannels())
    # Low-pass each channel before decimation. The conversion uses
    # the odd input samples. Alignment also allows for the filter delay.
    taps=np.arange(-64,65)
    kernel=np.sinc((taps-1)/2)*np.hamming(len(taps))
    kernel/=kernel.sum()
    return np.stack([np.convolve(pcm[:,min(i,pcm.shape[1]-1)],kernel,"same")[::2]
                     for i in range(2)],axis=1)

def level(clip,actual):
    # Ignore edge transients and the resampler's transition band.
    # A Hann window also lets us measure a single period of a loop.
    n=len(clip)
    taper=np.hanning(n)[:,None]
    hz=np.fft.rfftfreq(n,1/RATE)
    bins=(hz>90)&(hz<3500)
    def magnitude(x):
        return np.linalg.norm(np.fft.rfft(taper*x,axis=0)[bins],axis=0)
    return magnitude(actual)/magnitude(clip)

def correlate(observed,source):
    n=len(source)
    size=1<<(len(observed)+n-1).bit_length()
    spectrum=np.fft.rfft(observed[:,0],size)*np.fft.rfft(source[:,0],size).conj()
    return np.fft.irfft(spectrum,size)[:len(observed)-n+1]

def check(device,clip,at,repeat=1,left=0,right=0):
    x,times,ends=device
    assert x.shape[1]==2
    source=reference(clip)[:int(RATE*1.6)]
    # Search by sample, including a margin for interpreter speed.
    start=int(np.interp(at-2,times,ends))
    end=int(np.interp(at+max(5,repeat*.65),times,ends))
    observed=x[start:end]
    if clip=="P1021":
        # The horn keeps looping beneath the nine clicks. Subtract
        # a preceding stretch that has the same phase of the horn.
        period=len(reference("P1512"))
        shift=((end-start)//period+1)*period
        observed=observed-x[start-shift:end-shift]
    n=len(source)
    corr=correlate(observed,source)
    values=[]
    locations=[]
    for _ in range(repeat):
        offset=int(np.argmax(corr))
        actual=observed[offset:offset+n]
        match=[np.corrcoef(source[:,i],actual[:,i])[0,1] for i in range(2)]
        assert min(match)>.91,(clip,at,match)
        locations.append(offset)
        corr[max(0,offset-n+1):offset+n]=0
        values.append(level(source,actual))
    # The local Wine mixer has 6 dB per doubling. Inspect the driver's
    # hundredths of a dB independently of the Web Audio transfer curve.
    db=600*np.log2(values)
    error=float(np.max(np.abs(db-[left,right])))
    assert error<1,(clip,at,left,right,db)
    if repeat>1:
        intervals=np.diff(sorted(locations))/RATE
        assert np.all((intervals>.26)&(intervals<.50)),(clip,intervals)
    l,r=np.mean(values,axis=0)
    print(f"{clip} at {at:3} s  {repeat:2} cues  L {l:.5f} R {r:.5f}  max error {error:.3f} hundredths of a dB")
    return repeat

def main():
    controls=devices("wandstop")[3]
    props=devices("propsmall")[2]
    clips=[("I0013",71),("I2001",72),("10014",110),("I0508",123),("I0035",132),
           ("I0508",144),("I0035",158),("I0002",180),("I0002",194)]
    total=sum(check(controls,clip,at) for clip,at in clips)
    rows=json.loads(Path(__file__).with_name("desktop-levels.json").read_text())
    total+=sum(check(props,**r) for r in rows)
    print(f"{total} stereo cues matched the original recordings")

if __name__=="__main__":
    main()
