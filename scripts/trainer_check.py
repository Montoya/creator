"""Verify disc graphics, colour keys and per-object layout after import."""
from collections import Counter
import io
import struct
import json
from PIL import Image
from trainer import DCL,directory,trainer,out

def reference(dib):
    if struct.unpack_from('<HI',dib,14)!=(16,0):
        return Image.open(io.BytesIO(dib),formats=['DIB']).convert('RGB')
    # Read the source words directly. Each DIB row ends on a DWORD.
    start,w,h=struct.unpack_from('<Iii',dib)
    assert start==40 and w>0 and h>0
    stride=(2*w+3)&~3
    lookup=[bytes(((p>>k&31)*8+(p>>(k+2)&7)) for k in (10,5,0)) for p in range(32768)]
    row=struct.Struct('<'+str(w)+'H')
    data=b''.join(lookup[p&32767] for y in reversed(range(h))
                  for p in row.unpack_from(dib,start+stride*y))
    return Image.frombytes('RGB',(w,h),data)

def check():
    b=(trainer/'creator.dbd').read_bytes()
    assets,streams,scenes=directory(b)
    decoder=DCL((trainer/'demo32.exe').read_bytes())
    book=json.loads((out/'scenes.json').read_text())
    # Cross-check the scene end time against the exit button's own
    # lifetime. Named and sequential title transitions both occur.
    assert book['stage']==dict(width=480,height=353,dpi=[96,96],first="Contents",exitKey=27)
    flow=book["flow"]
    assert list(flow)==list(scenes)
    assert Counter(x['mode'] for x in flow.values())=={8:84,2:18,0:4}
    for i,(key,info) in enumerate(flow.items()):
        assert book["bmp"][info['background']]==205
        buttons=[n for n in book["scenes"][key] if n['name'].lower()=="b_exit"]
        assert len(buttons)==1 and info["duration"]==buttons[0]["leave"]
        raw=streams[key+"Property"]
        if info["mode"]==8:
            assert "next" not in info
        else:
            assert info["next"]==list(scenes)[i+1]
            if info["mode"]==2:assert b"("+info["next"].encode()+b"\0" in raw
    print("Trainer navigation matched 84 manual pages, 18 named and 4 sequential transitions")
    checks={}
    types=Counter()
    for title,items in book['scenes'].items():
        for i,item in enumerate(items):
            if item['kind'] not in (1,3):continue
            asset=assets[item['resource'].lower(),'bmp']
            flags=streams[title+str(i)]
            header=flags.index(b'\x33',10)
            assert flags[header+2]==52 and flags[header+4]==44
            assert ('key'in item)==bool(flags[header+1])
            size=item['box'][2:]
            frames=item.get('animation',(0,1))[1]
            expected=[asset['w']//frames,asset['h']]
            design=list(struct.unpack_from('<hh',flags,6))
            if 'designSize'in item:
                types['autosized']+=1
                assert b'\x20\x00\x80' in flags[:header]
                assert design==item['designSize'] and design!=size and size==expected
            else:
                assert design==size
                if size!=expected:
                    assert b'\x20\x00\x80'not in flags[:header]
                    assert item['blit']==[0,0,*expected]
                    types['default sizing']+=1
            if frames>1:types['animated']+=1
            key=tuple(item.get('key',[]))
            types['keyed' if key else 'opaque']+=1
            pair=(asset['id'],key)
            identifier=item.get('bitmap',asset['id'])
            if 'highBitmap' in item:assert item['highBitmap']==str(identifier)+'-555'
            if identifier in checks:assert pair==checks[identifier]
            checks[identifier]=pair
    assert types=={'opaque':509,'keyed':680,'animated':95,'autosized':55,'default sizing':4}
    assert len(checks)==235
    alternates=set()
    for (name,ext),asset in assets.items():
        if ext!='bmp':continue
        identifier=asset['id']
        checks.setdefault(identifier,(identifier,()))
        dib,_=decoder.read(b,asset['offset'])
        rgb=reference(dib)
        if struct.unpack_from('<HI',dib,14)==(16,0):types['RGB555 strips']+=1
        for suffix,(num,key)in checks.items():
            if num!=identifier:continue
            with Image.open(out/'images'/f'{suffix}.png')as png:
                assert rgb.size==png.size and rgb.tobytes()==png.convert('RGB').tobytes()
                expected=bytes(0 if px==key else 255 for px in rgb.get_flattened_data()) if key else bytes([255])*(rgb.width*rgb.height)
                assert png.convert('RGBA').getchannel('A').tobytes()==expected,(name,suffix)
                types['pixels']+=rgb.width*rgb.height
            if key:
                scaled=tuple(c>>3 for c in key)
                high=bytes(0 if tuple(c>>3 for c in px)==scaled else 255 for px in rgb.get_flattened_data())
                if high!=expected:
                    alt=str(suffix)+'-555'
                    alternates.add(alt)
                    with Image.open(out/'images'/f'{alt}.png') as png:
                        assert rgb.size==png.size and rgb.tobytes()==png.convert('RGB').tobytes()
                        assert png.getchannel('A').tobytes()==high
                        types['extra masked pixels']+=expected.count(255)-high.count(255)
    assert types['RGB555 strips']==19
    assert len(alternates)==13
    assert alternates=={n['highBitmap'] for scene in book['scenes'].values() for n in scene if 'highBitmap' in n}
    print('DemoShield',len(checks),'bitmaps',dict(types))

if __name__=='__main__':check()
