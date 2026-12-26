"""Recover the camera control map and movement calculations from the CD.

The VB form sends six signed 16-bit values to the control. The control
forwards those values to SS3DLEGO.EXE as COPYDATA message 6. Each viewpoint
selects a bank of proportional input actions in CREATOR.CFG.
"""
from pathlib import Path
from struct import unpack_from
import json
import math

import pefile
import capstone
import vrt
import vb5

root=Path('analysis/game/3d control')
out=Path('analysis/engine')

def desktop_palette():
    """The viewer's supplied Windows palette, stored as RGBQUADs."""
    data=(root/'ss3dlego.exe').read_bytes()
    palette=unpack_from('<256I',data,0xe2560)
    assert palette[0:4]==(0,0x800000,0x008000,0x808000) and palette[255]==0xffffff
    return palette

def display(main):
    """GRMIX console parameters selected by the viewer's DEV dispatch table."""
    cfg=next(vrt.records(vrt.section(main,'CFG')))[1][36]
    flags=unpack_from('<I',cfg)[0]
    near,far=unpack_from('<2i',cfg,20)
    # 40B8A1 puts property 36 in 50D0C8. The DEV API at 4DAB50
    # exposes it via slot 830h. The driver receives a 98-byte copy.
    assert len(cfg)==98 and 0<near<far
    driver=pefile.PE(str(root/'grmix.dev'),fast_load=True)
    caps=unpack_from('<I',driver.get_memory_mapped_image(),0x273c8)[0]
    # 40F29B takes the driver projection when display flag 10h is set.
    assert caps&16
    palette=desktop_palette()
    return dict(caps=caps,flags=flags,near=near,far=far,reserved=palette[:10]+palette[246:])

def frame_period(main):
    """The viewer's frame limiter for the active world, in milliseconds."""
    cfg=next(vrt.records(vrt.section(main,'CFG')))[1][0]
    flags=unpack_from('<I',cfg,0x17)[0]
    period,_,time_scale=unpack_from('<3H',cfg,0x2b)
    # 0040b3e1, 0040b44b and 0040eb23. The viewer waits until the
    # minimum period has elapsed. SCL 147 reads 1000 / elapsed ms.
    assert flags&0x10000 and time_scale in (0,256)
    return period or 50

def audio():
    """Pitch, volume, stereo attenuation and bearing tables in the two PEs."""
    image=pefile.PE(str(root/'dsound.dev')).get_memory_mapped_image()
    code=pefile.PE(str(root/'ss3dlego.exe')).get_memory_mapped_image()
    notes=unpack_from('<14I',image,0x70f0)
    full,limit,step,bias=unpack_from('<4d',image,0x60b0)
    assert notes[0]==11025 and notes[12]==22050 and full==127
    volume=[0.0]+[10**(math.trunc(limit*math.log(v)/math.log(full)-limit)/2000) for v in range(1,128)]
    pan=[max(1,int(abs(math.cos(i*step))*full-bias)) for i in range(128)]
    angles=unpack_from('<1025h',code,0xb2200)
    assert angles[0]==0 and angles[-1]==16384
    return dict(notes=notes,volume=volume,pan=pan,angles=angles)

def horizon(main):
    """Root world color, band count and signed palette step on either side."""
    cfg=next(vrt.records(vrt.section(main,'CFG')))[1][0]
    flags=unpack_from('<H',cfg,0x17)[0]
    raw=next(vrt.records(vrt.section(main,'WLD')))[1][1]
    top,n,ds,bottom,m,dg=unpack_from('<BBbBBb',raw)
    assert n<=8 and m<=8
    return dict(top=top,n=n,ds=ds,bottom=bottom,m=m,dg=dg,constant=bool(flags&0x400))

def lighting(main):
    """Read the directional source in Creator's root WLD record."""
    cfg=next(vrt.records(vrt.section(main,'CFG')))[1][0]
    flags=unpack_from('<I',cfg,23)[0]
    light=next(vrt.records(vrt.section(main,'WLD')))[1][14]
    brightness,_,mode,x,y,z=unpack_from('<iiH3i',light)
    beam=unpack_from('<i',light,46)[0]
    dispersion=unpack_from('<H',light,50)[0]
    # 40b3e1, 40cd54 and 414b40. Only the enabled, directional source
    # with no cone is present on this disc.
    assert flags&0x200 and mode==0xe000 and beam==0
    pal=vrt.section(main,'PAL')
    offset=256
    while unpack_from('<H',pal,offset)[0]!=2:
        size=unpack_from('<H',pal,offset+2)[0]
        assert size>=4
        offset+=size
    assert unpack_from('<H',pal,offset+2)[0]==260
    colour=next(vrt.records(vrt.section(main,'CFG')))[1][36][68:71]
    return dict(ambient=cfg[8]/256,ambientByte=cfg[8],ambientColour=list(colour),vector=[x,y,z],brightness=brightness,
                power=dispersion/100,span=list(pal[offset+4:offset+260]))

def view_scale(main):
    views=next(vrt.records(vrt.section(main,'WLD')))[1][17]
    # The active offset record in the first viewpoint overrides the
    # default scale unless it contains one of the two sentinel values.
    offset=2+26+16*(unpack_from('<H',views,2+18)[0]&4095)
    scale=unpack_from('<H',views,2+22)[0]
    if unpack_from('<H',views,offset+2)[0]==0x8000:
        override=unpack_from('<H',views,offset+10)[0]
        if override<65534:scale=override
    assert scale==8192
    return scale

def viewpoints(main):
    """Offsets selected by setvp() during SCL 1125. At this point
    the console holds the authored lens, before 0040F343 composes
    the displayed position at the end of the script pass."""
    world=vrt.section(main,'WLD')
    views=next(vrt.records(world))[1][17]
    blank=next(n for n,_,_,_ in vrt.objects(world).values() if n['id']==886)
    assert 'rot' not in blank
    values=[]
    pos=2
    for index in range(1,9):
        size,owner=unpack_from('<HH',views,pos)
        assert size==54 and owner==(1024 if index==1 else 886 if index==8 else 0)
        xyz=unpack_from('<3i',views,pos+30)
        angles=unpack_from('<3h',views,pos+46)
        if index==8:
            xyz=[n+v for n,v in zip(blank['pos'],xyz)]
        values.append(dict(offset=xyz,rotation=angles))
        pos+=size
    return values

def consoles(main):
    """Read the main projection and both sets of six camera consoles."""
    cfg=vrt.section(main,'CFG')
    pos=256
    frames=[]
    following=[]
    while pos+4<=len(cfg):
        tag,size=unpack_from('<HH',cfg,pos)
        if tag==65535:break
        if size<4 or pos+size>len(cfg):raise ValueError('Invalid console record')
        if tag==2:
            body=cfg[pos+4:pos+size]
            rx,ry,cx,cy,x,right,y,bottom=unpack_from('<8H',body)
            sx,sy,sz=unpack_from('<3H',body,48)
            link,count=unpack_from('<HH',body,105)
            following.append(link)
            assert len(body)==119+20*count
            assert (cx-rx,cx+rx,cy-ry,cy+ry)==(x,right,y,bottom)
            frame=dict(rx=rx,ry=ry,cx=cx,cy=cy,sx=sx,sy=sy,sz=sz)
            if count:
                frame['instruments']=[]
                for i in range(count):
                    a,b,w,h,kind,index=unpack_from('<6H',body,119+i*20)
                    assert kind==4
                    frame['instruments'].append(dict(x=a,y=b,width=w,height=h,index=index))
            frames.append(frame)
        pos+=size
    assert len(frames)==13
    # CFG stores the drawing order as a linked list of one-based
    # console numbers. The first six previews are out of file order.
    current=1
    for order in range(len(frames)):
        assert 1<=current<=len(frames) and 'order' not in frames[current-1]
        frames[current-1]['order']=order
        current=following[current-1]
    assert current==0xffff
    return frames

def joystick_buttons(main):
    """Recover the one-based button numbers accepted by LEGOCAD.Joystick."""
    cad=pefile.PE(data=vrt.section(main,'DLL'),fast_load=True)
    m=cad.get_memory_mapped_image()
    base=cad.OPTIONAL_HEADER.ImageBase
    # 100028BD passes ESP+14h as JOYINFOEX. 1000290D tests the
    # dwButtonNumber word at +24h, one slot after dwButtons.
    assert m[0x290d:0x2913]==bytes.fromhex("8b5424388d42")
    assert m[0x2913:0x2917]==bytes.fromhex("ff83f807")
    table=unpack_from('<I',m,0x291c)[0]-base
    buttons=[0]
    for target in unpack_from('<8I',m,table):
        p=target-base
        if p==0x2950:buttons.append(0)
        else:
            assert m[p:p+2]==b'\xc7\x07'
            buttons.append(unpack_from('<I',m,p+2)[0])
    return buttons

def mouse_profile():
    """Read the VIS.DEV mouse setup from the installer’s S3D.CFG template."""
    defaults=next(vrt.records((root/'s3d_dflt.cfg').read_bytes()))[1][33]
    # 00461AA4..00461B3C indexes device assignments by class and ID.
    # Class 5, ID 6 is the Mouse Movement entry at VIS.DEV 10011470.
    p=0
    while p+6<=len(defaults):
        kind,length,count=unpack_from('<HHH',defaults,p)
        if kind==65535:break
        if length<6 or p+length>len(defaults):raise ValueError('Invalid input assignment')
        q=p+6
        for _ in range(count):
            device,enabled,size=unpack_from('<HBH',defaults,q)
            end=q+5+size
            if end>p+length:raise ValueError('Invalid input device')
            if (kind,device,enabled)==(5,6,1):
                # 0040977F transfers these bytes to profile offset 50h.
                # VIS.DEV 100037A0 reads flags, six pairs and two powers.
                flags,*banks=unpack_from('<H6B2b',defaults,q+5)
                assert size==10 and flags&0x66==0x64 and banks[6:]==[0,0]
                axes=[[v&15,v>>4]for v in banks[:6]]
                assert all(k<6 for pair in axes[:3]for k in pair)
                return dict(flags=flags,axes=axes)
            q=end
        p+=length
    raise ValueError('Missing default mouse device')

def decode(main):
    out.mkdir(exist_ok=True,parents=True)
    profiles=[]
    cfg=vrt.section(main,'CFG')
    pos=256
    while pos<len(cfg)-2:
        tag,n=unpack_from('<HH',cfg,pos)
        if tag==65535:break
        if n<4 or pos+n>len(cfg):raise ValueError('Invalid control record')
        if tag==15:
            item=cfg[pos+4:pos+n]
            assert item.startswith(b'EDIT_D_SBALL') and len(item)>=496
            profiles.append(dict(name=vrt.text(item[16:32]),shift=list(item[34:40]),deadzone=list(item[40:46]),
                actions=[unpack_from('<I',item,256+20*i)[0] for i in range(12)]))
        pos+=n
    views=next(vrt.records(vrt.section(main,'WLD')))[1][17]
    attach,control=unpack_from('<HH',views,4)
    index=views[2+0x19]
    assert (attach,control,index)==(1024,1023,39)
    selected=profiles[index]
    assert selected['actions'][:10]==[0x46000000+i for i in (19,20,17,18,21,22,67,68,2,1)]
    device=pefile.PE(str(root/'ss3dlego.ocx'))
    engine=pefile.PE(str(root/'ss3dlego.exe'))
    code=engine.get_memory_mapped_image()
    base=engine.OPTIONAL_HEADER.ImageBase
    assert base==0x400000
    # 13-bit lookup index, 14-bit fixed-point amplitudes. Reproduce the
    # values in JS instead of shipping the lookup table.
    wave=unpack_from('<8192h',code,0xb7860)
    assert all(v==round(math.sin(i*math.tau/8192)*16384)for i,v in enumerate(wave))
    handlers={}
    for profile in profiles:
        for action in profile['actions']:
            slot=action-0x46000000
            if 0<=slot<352:
                handlers[slot]=hex(unpack_from('<I',code,0xdb670+slot*4)[0])
    analysis=dict(viewpoint=attach,object=control,profile=index,profiles=profiles,dispatch=handlers)
    (out/'controller.json').write_text(json.dumps(analysis,indent=2))
    decoder=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    def listing(image,methods):
        data=image.get_memory_mapped_image()
        base=image.OPTIONAL_HEADER.ImageBase
        imports=vb5.imports(image,root.parent)
        for name,(addr,end)in methods.items():
            with (out/(name+'.asm')).open('w')as f:
                for at,size,op,args in decoder.disasm_lite(data[addr-base:end-base],addr):
                    label=imports.get(args[11:-1],'')if args.startswith('dword ptr [') else ''
                    print(f'{at:08x}  {op} {args} {label}',file=f)
    listing(device,{'GetFloatMessage':(0x10003d80,0x10003df8),'MovementEvent':(0x100040f0,0x10004173)})
    listing(pefile.PE(str(root/'dsound.dev')),{
        'PlayEffect':(0x10001ec0,0x100021fd),
        'EffectPitch':(0x10002200,0x100022d5),
        'MixChannels':(0x100026f0,0x1000293e)
    })
    listing(pefile.PE(str(root/'vis.dev')),{
        'MouseProfile':(0x100037a0,0x10003976),
        'MouseMotion':(0x10003976,0x10003ed0),
    })
    listing(engine,{
        'MouseToggle':(0x47ede0,0x47ef21),
        'MouseOrigin':(0x4839b0,0x483c20),
        'NamedProperty':(0x48b3c0,0x48b4bd),
        'GetLongProperty':(0x48b4c0,0x48b4e4),
        'SetLongProperty':(0x48b4f0,0x48b522),
        'GetFloatProperty':(0x48b530,0x48b554),
        'SetFloatProperty':(0x48b560,0x48b592),
        'ConsoleSize':(0x40a650,0x40aa62),
        'FrameLimit':(0x40eaf5,0x40eb99),
        'FrameRate':(0x42915d,0x429182),
        'DistanceObjects':(0x40ffe0,0x410200),
        'EdgePoint':(0x413d9c,0x4140c9),
        'FaceVisibility':(0x4199e0,0x419bd7),
        'Horizon':(0x41d010,0x41df3f),
        'HorizonPolygon':(0x41c6d0,0x41c9d1),
        'FaceFlags':(0x4158dc,0x415b7f),
        'ImportObjects':(0x45e980,0x45f024),
        'Bearing':(0x4461d0,0x4462af),
        'Sound':(0x42b1fd,0x42b61c),
        'ModifySound':(0x42b68a,0x42bb1b),
        'SoundPan':(0x42bb93,0x42bc50),
        'ReadProfile':(0x4094b0,0x4098f1),
        'LoadViewpoint':(0x447d80,0x44828a),
        'MovementValues':(0x489880,0x489a6f),
        'PollMovement':(0x489860,0x48987f),
        'InputDispatch':(0x47f470,0x47f60e),
        'ObjectRotation':(0x47f670,0x47f8a4),
        'ObjectTranslation':(0x47f8e0,0x47fa24),
        'ViewRotation':(0x47ff80,0x480078),
        'RotateVelocity':(0x41ed90,0x41f25d),
        'ApplyVelocity':(0x4204f0,0x4205a6),
        'FixedTransform':(0x4189f0,0x418b98)
        ,'LightFace':(0x414480,0x414b3e)
        ,'LightSources':(0x414b40,0x415120)
        ,'LightObjects':(0x415120,0x415528)
    })
    print(len(profiles),'view controller maps, current',index,selected['name'])
    mouse=mouse_profile()
    mouse['deadzone']={i:profiles[i]['deadzone'] for i in (index,35)}
    return {i:profiles[i]['shift'] for i in (index,35)},mouse
