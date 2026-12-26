"""Store disc frames in lossless, independently seekable one-second groups."""
import io
from pathlib import Path
import struct
import subprocess
import wave
import zlib
from PIL import Image, ImageChops

RATE=22050

def decode(ffmpeg,source):
    # Use the stream bitmap header, not avih. join2.avi declares a
    # 190x190 presentation rectangle around a 188x188 video stream.
    header=source.read_bytes()[:4096]
    assert header[:4]==b'RIFF' and header[8:12]==b'AVI '
    stream=header.index(b'strh')+8
    assert header[stream:stream+4]==b'vids'
    scale,rate,start,n=struct.unpack_from('<4I',header,stream+20)
    w,h=struct.unpack_from('<ii',header,header.index(b'strf',stream)+12)
    assert scale and not start and rate%scale==0 and 0<w<=324 and 0<h<=244
    fps=rate//scale
    def raw(*opts):
        return subprocess.check_output([ffmpeg,'-v','error','-i',str(source),*opts,'-'])
    video=raw('-an','-pix_fmt','rgb24','-f','rawvideo')
    assert len(video)==w*h*3*n,(source,len(video),w,h,n)
    sound=raw('-vn','-ac','1','-ar',str(RATE),'-f','s16le') if b'auds' in header else b''
    # The audio element is the playback clock, including for silent films.
    samples=max(n*RATE//fps,len(sound)//2)
    track=io.BytesIO()
    with wave.open(track,'wb') as out:
        out.setparams((1,2,RATE,samples,'NONE','not compressed'))
        out.writeframes(sound.ljust(2*samples,b'\0'))
    return w,h,n,fps,video,track.getvalue()

def convert(ffmpeg,source,target):
    w,h,count,fps,video,wav=decode(ffmpeg,source)
    stride=w*h*3
    palette=b''
    pixels=video
    sheet=Image.frombytes('RGB',(w,h*count),video)
    if sheet.getcolors():
        indexed=sheet.quantize(dither=Image.Dither.NONE)
        if indexed.convert('RGB').tobytes()==video:
            palette=bytes(indexed.getpalette()).ljust(768,b'\0')
            pixels=indexed.tobytes()
        del indexed
    del sheet
    size=w*h if palette else stride
    checks=[]
    chunks=[]
    for first in range(0,count,fps):
        group=bytearray()
        prev=None
        for i in range(first,min(first+fps,count)):
            rgb=video[i*stride:(i+1)*stride]
            checks.append(zlib.crc32(rgb))
            data=pixels[i*size:(i+1)*size]
            frame=Image.frombytes('L' if palette else 'RGB',(w,h),data)
            group.extend(data if prev is None else ImageChops.subtract_modulo(frame,prev).tobytes())
            prev=frame
        direct=zlib.compress(pixels[first*size:(first+fps)*size],6)
        delta=zlib.compress(group,6)
        chunks.append(b'\1'+delta if len(delta)<len(direct) else b'\0'+direct)
    # 4-byte version, dimensions, frames, frames per second, offsets of
    # each deflated group followed by the offset of the PCM WAV stream.
    pos=12+len(palette)+4*(len(chunks)+1)
    offsets=[pos]
    for block in chunks:
        pos+=len(block)
        offsets.append(pos)
    with target.open('wb') as out:
        out.write(struct.pack('<4s4H',b'PAL1' if palette else b'RGB1',w,h,count,fps))
        out.write(struct.pack('<%dI'%len(offsets),*offsets))
        out.write(palette)
        for block in chunks:
            out.write(block)
        out.write(wav)
    return dict(width=w,height=h,fps=fps,frames=checks,audio=zlib.crc32(wav))
