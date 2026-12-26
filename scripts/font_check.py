"""Check the CD typeface against TextOutA in scripts/font-reference.c."""
import hashlib
import json
from lettering import art,metrics,read_font

def check():
    alphabet=set(chr(n) for n in [*range(32,127),176])
    fonts=read_font({(point,bold):alphabet for point in metrics for bold in (False,True)})
    digest=hashlib.sha256()
    ramp=[0,104,124,140,154,167,178,189,199,208,217,225,233,240,248,255]
    count=0
    for name,font in fonts.items():
        point=0 if name.startswith('dialog') else int(name.rstrip('b'))
        size,height,ascent=metrics[point]
        assert font['height']==height
        digest.update(bytes([size,name.endswith('b'),height,ascent]))
        for char,(dx,left,top,w,mask) in font['letters'].items():
            data=bytearray(48*48)
            for i,c in enumerate(mask):
                x=5+left+i%w
                y=4+top+i//w
                assert 0<=x<48 and 0<=y<48
                data[y*48+x]=ramp[int(c,16)]
            digest.update(bytes([ord(char),dx]))
            digest.update(data)
            count+=1
    assert digest.hexdigest()=='fe1c66c1bd8b781707df1d23db3baf3f81470ae98f67b44dd2ccae95149c31a0',digest.hexdigest()
    used=json.loads((art/'letters.json').read_text())
    total=0
    for name,face in used.items():
        assert face['height']==fonts[name]['height']
        for c,data in face['letters'].items():
            assert data==fonts[name]['letters'][c],(name,c)
            total+=1
    assert total==258
    print('HoratioDMed matched Win32',count,'glyphs,',total,'used in lessons and prompts')

if __name__=='__main__':check()
