"""Recover Creator's HoratioDMed glyphs from the font on the CD.

Use FreeType from the existing Pillow installation. The outline operation
used for synthetic bold isn't exposed by Pillow's high-level font API.
The structures below are the public FT_FaceRec and FT_GlyphSlotRec prefixes.
"""
import ctypes as ct
from ctypes.util import find_library
import json
from pathlib import Path
from PIL import _imagingft

art=Path('public/art')
# Requested size, line height and ascent in pixels. DemoShield (0042B3F0)
# truncates points * 96 / 72. VB rounds the same 14 pt size up to 19.
metrics={0:(19,22,17),8:(11,13,10),14:(18,20,16),16:(21,24,19),18:(24,28,22),20:(26,29,23),22:(29,33,26)}

class Bitmap(ct.Structure):
    _fields_=[('rows',ct.c_uint),('width',ct.c_uint),('pitch',ct.c_int),
              ('buffer',ct.c_void_p),('grays',ct.c_ushort),('mode',ct.c_ubyte),
              ('palette_mode',ct.c_ubyte),('palette',ct.c_void_p)]

class Point(ct.Structure):
    _fields_=[('x',ct.c_long),('y',ct.c_long)]

class Outline(ct.Structure):
    _fields_=[('contours',ct.c_short),('count',ct.c_short),('points',ct.POINTER(Point)),
              ('tags',ct.c_void_p),('ends',ct.c_void_p),('flags',ct.c_int)]

class Slot(ct.Structure):
    _fields_=[('links',ct.c_void_p*3),('index',ct.c_uint),('generic',ct.c_void_p*2),
              ('metrics',ct.c_long*8),('linear',ct.c_long*2),('advance',Point),
              ('format',ct.c_uint),('bitmap',Bitmap),('left',ct.c_int),
              ('top',ct.c_int),('outline',Outline)]

class Face(ct.Structure):
    _fields_=[('description',ct.c_long*5),('family',ct.c_char_p),('style',ct.c_char_p),
              ('sizes_count',ct.c_int),('sizes',ct.c_void_p),('maps_count',ct.c_int),
              ('maps',ct.c_void_p),('generic',ct.c_void_p*2),('bounds',ct.c_long*4),
              ('design',ct.c_short*8),('glyph',ct.POINTER(Slot))]

def check(code):
    if code:
        raise ValueError(f'FreeType returned {code} for the CD font')

def convert(face,ft,pixels,height,ascent,bold,char):
    check(ft.FT_Load_Char(face,ct.c_ulong(ord(char)),0))
    ptr=face.contents.glyph
    slot=ptr.contents
    if slot.format!=0x6F75746C: # FT_GLYPH_FORMAT_OUTLINE
        raise ValueError('Expected a TrueType outline')
    if bold:
        check(ft.FT_Outline_Embolden(ct.byref(slot.outline),ct.c_long(pixels*64//24)))
    check(ft.FT_Render_Glyph(ptr,0))
    bitmap=slot.bitmap
    if bitmap.mode!=2 or max(bitmap.width,bitmap.rows)>64 or bitmap.pitch<bitmap.width:
        raise ValueError('Unexpected HoratioDMed glyph size or pixel format')
    # Each glyph is quantised before blending over its neighbour.
    # The first two coverage bins both leave the background alone.
    # The last fringe pixel on a low descender can fall below
    # tmHeight. GDI clips it at the edge of the cell (14 pt bold j).
    bottom=min(bitmap.rows,height-ascent+slot.top)
    rows=(ct.string_at(bitmap.buffer+y*bitmap.pitch,bitmap.width) for y in range(bottom))
    coverage=''.join(format(max(0,(v-1)//15-1),'x') for row in rows for v in row)
    return [round(slot.advance.x/64)+bold,slot.left,ascent-slot.top,bitmap.width,coverage]

def freetype():
    # On macOS the Python module exposes its linked FreeType directly.
    # Linux and Windows wheels may keep it in a separate shared library.
    path=Path(_imagingft.__file__)
    for folder in [path.parent,path.parent/'.dylibs',path.parents[1]/'pillow.libs',path.parents[1]/'Pillow.libs']:
        options=[path] if folder==path.parent else []
        for lib in [*options,*sorted(folder.glob('*freetype*'))]:
            try:
                ft=ct.CDLL(str(lib))
                if hasattr(ft,'FT_Outline_Embolden'):return ft
            except OSError:
                continue
    system=find_library('freetype')
    if system:return ct.CDLL(system)
    raise RuntimeError('Install the FreeType shared library to import the Creator font')

def read_font(chars):
    ft=freetype()
    engine=ct.c_void_p()
    check(ft.FT_Init_FreeType(ct.byref(engine)))
    try:
        face=ct.POINTER(Face)()
        source=(art/'horatiom.ttf').read_bytes()
        check(ft.FT_New_Memory_Face(engine,source,ct.c_long(len(source)),ct.c_long(0),ct.byref(face)))
        try:
            if face.contents.family!=b'HoratioDMed':raise ValueError('Unexpected CD font')
            result={}
            for (pt,bold),alphabet in sorted(chars.items()):
                pixels,height,ascent=metrics[pt]
                check(ft.FT_Set_Pixel_Sizes(face,0,pixels))
                letters={c:convert(face,ft,pixels,height,ascent,bold,c) for c in sorted(alphabet-set('\r\n'))}
                key=(str(pt) if pt else 'dialog')+('b' if bold else '')
                result[key]=dict(height=height,letters=letters)
            return result
        finally:
            ft.FT_Done_Face(face)
    finally:
        ft.FT_Done_FreeType(engine)

def build():
    messages=json.loads((art/'timers.json').read_text())['messages']
    chars={(0,False):set(''.join(messages.values())),(8,False):set(messages['107'])}
    book=json.loads((art/'trainer/scenes.json').read_text())
    for scene in book['scenes'].values():
        for item in scene:
            if item['kind']==2:
                key=(item['font'],item.get('bold',False))
                chars.setdefault(key,set(' ')).update(item['text'])
    result=read_font(chars)
    (art/'letters.json').write_text(json.dumps(result,separators=(',',':'))+'\n')
    print('Imported',sum(len(v['letters']) for v in result.values()),'CD glyphs')

if __name__=='__main__':build()
