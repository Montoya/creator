"""Link measured screen controls with the VB form descriptors and web code.
Uses original Windows screenshots and the browser's final control positions.
"""
import base64
from collections import defaultdict
import gzip
import json
from pathlib import Path
import re
import zlib
from desktop_pixels import FOLDERS,controls_only,sample

HERE=Path(__file__).resolve().parent
BASE=HERE.parent/'analysis'
DECODED=BASE/'decompiled'
SCENES=[
    ('build','Build','main','build','Choose'),
    ('advanced','More selections','advanced','advanced','Triangle up'),
    ('toy','LEGO Toy Box','main','toy','Bricks'),
    ('own','My Toy Box','main','own','Save'),
    ('settings','Settings','main','settings','Detail'),
    ('steps','Building instructions','instructions','steps','Next step'),
    ('figure','Minifigure','figure','body','Face'),
    ('sounds','Minifigure sounds','figure','sounds','Greeting'),
    ('paths','Paths','figure','paths','Width'),
    ('spin','Turntable','action','spin','Spin'),
    ('hinge','Hinge','action','hinge','Maximum angle'),
    ('manual','Manual control','action','manual','Remember angle'),
    ('charge','Explosive brick','action','charge','Blast radius'),
    ('play','Play','main','play','Time of day'),
    ('detonators','Detonators','charges','panel','Timer Red'),
    ('drive','Driving','cabin','driver','User control'),
    ('fly','Flying','cabin','pilot-first','First person'),
    ('walk','Walking','cabin','walker-first2','Track'),
]
owners={
    'frmViz':'navigation', 'frmWiz':'wizard', 'frmButsEd':'tools', 'frmPDAEditmain':'panel',
    'frmWalker':'play','frmMinifig':'designer','frmHinge':'designer','frmdestructa':'designer',
    'frmBuildinstructs':'instructions','frmDetonators':'detonator-panel'
}
panels={'steps':'frmBuildinstructs','detonators':'frmDetonators',
    'drive':'frmWalker','fly':'frmWalker','walk':'frmWalker','charge':'frmdestructa',
    **dict.fromkeys(['figure','sounds','paths'],'frmMinifig'),
    **dict.fromkeys(['spin','hinge','manual'],'frmHinge')}
def owner(scene,area,label):
    if area in ('controls','world','overlay'):
        return 'frmWiz' if label in ('Wizard help','Build / Play') else 'frmViz'
    if area=='tools':return 'frmButsEd'
    assert area=='panel',(scene,label,area)
    return panels.get(scene,'frmPDAEditmain')

def read(path):
    return json.loads(path.read_bytes())

def load_scene(scene,width,engine='chromium'):
    tag,title,kind,item,focus=scene
    category=('32' if width==800 else '16') if kind=='main' else kind
    profile=f'{width}-{category}'
    folder=FOLDERS.get(profile,'game-'+profile)
    key=item
    path=BASE/'control-map'/engine/folder/(key+'.json')
    data=read(path)
    assert data['width']==width and data['integerPixels']
    return profile,item,data['controls']

def grouped(rows):
    # The slider ActiveX control owns the two arrows and the drag area.
    # The web implementation uses three accessible elements for it.
    groups=defaultdict(list)
    for r in rows:groups[re.sub('^(Increase|Decrease) ','',r['name'])].append(r)
    for label,group in groups.items():
        assert len(group) in (1,3),(label,len(group))
        x,y,w,h=zip(*(r['rect']for r in group))
        left=min(x);top=min(y)
        bounds=[left,top,max(a+b for a,b in zip(x,w))-left,max(a+b for a,b in zip(y,h))-top]
        yield label,group,bounds

def candidates(timers,forms,width,form):
    controls=timers['controls'][str(width)][form]
    methods=defaultdict(list)
    for key,m in forms[form]['methods'].items():
        if 'control' in m:
            methods[m['control']].append([key,m['destination']])
    names={k.lower():k for k in methods}
    x0=0
    y0=0
    if form=='frmViz':x0=273 if width==800 else 350
    elif form=='frmButsEd':y0=499 if width==800 else 639
    elif form!='frmWiz':y0=140 if width==800 else 180
    for label,(x,y,w,h) in controls.items():
        name=names.get(label.split('(')[0].lower())
        if name:yield label,[x+x0,y+y0,w,h],methods[name]


def source_ids():
    raw=(DECODED/'index.html').read_text().split('id="payload">')[1].split('</script>')[0]
    package=json.loads(raw)
    index=json.loads(gzip.decompress(base64.b64decode(package['index'])))
    return {item['id']for item in index['items']}

def related(label,scene,area,form):
    # Original script IDs refer to objects in the supplied CREATOR.VRT.
    if label=='3D world':
        return ['view','play-pointer' if scene in PLAY else 'pointer'],[885,1024] if scene in PLAY else [885,889]
    if label=='Build / Play':return ['main','play'],[788]
    if label=='Wizard help':return ['wizard'],[]
    if label=='Wizard Trainer':return ['trainer','panel'],[]
    if scene=='settings' and area=='overlay':
        return ['panel','controls'],[1027] if label=='Display quality' else []
    if form=='frmViz':
        if label in ('Navigation ball','Look up or down'):return ['navigation','proportional'],[936]
        return ['navigation','camera'],[936]
    if form=='frmWalker':
        return ['play','instruments'],[1125,1024]
    if form=='frmDetonators':return ['detonator-panel','detonators'],[1225]
    if form=='frmdestructa':return ['designer'],[1225]
    if form=='frmHinge':return ['designer','action'],[1144]
    if form=='frmMinifig':
        ids={'paths':[1139],'sounds':[1567],'figure':[869]}[scene]
        return ['designer'],ids
    if area=='tools':
        scripts={'Undo':[1038],'Redo':[1038],'Trash':[981],'Turn':[911],
            'Choose':[889],'Copy':[970],'Building instructions':[889]}
        if label in scripts:return ['tools','editor'],scripts[label]
        if scene=='advanced' and label not in ('Exit','LEGO website'):
            return ['tools','editor'],[889]
    if label=='Viewpoints':return ['panel','monitors'],[1125]
    return [owners[form]],[]

PLAY={'play','detonators','drive','fly','walk'}
def identify(timers,forms,width,scene,group,bounds,label):
    area=group[0]['area']
    form=owner(scene,area,label)
    choices=list(candidates(timers,forms,width,form))
    def delta(c):return sum(abs(x-y)for x,y in zip(bounds[:2],c[1][:2]))
    # The Play quit picture lies under the shared exit button. Its
    # MouseMove and Click routines belong to the Play version of the tool.
    if scene in PLAY and label=='Exit':
        choices=[c for c in choices if c[0]=='But_Playquit']
    # At exactly the same location on two pages of the designer,
    # Accept closes the editor but Return opens the body page.
    if scene=='figure' and label=='Finish design':
        choices=[c for c in choices if c[0]=='But_Exit']
    elif scene=='sounds' and label=='Minifigure':
        choices=[c for c in choices if c[0]=='But_Minifig_pane(3)']
    choices.sort(key=delta)
    error=delta(choices[0])
    if len(choices)>1:
        assert error<delta(choices[1]),(scene,label,choices[:2])
    assert error<=5 or label=='3D world' and scene=='settings',(label,error)
    key,design,methods=choices[0]
    code,scripts=related(label,scene,area,form)
    return form,key,design,methods,code,scripts

def map_entry(label,group,bounds,scene,width,timers,forms,ids,script_index):
    form,key,design,methods,code,scripts=identify(timers,forms,width,scene,group,bounds,label)
    events=[]
    for method,addr in sorted(methods,key=lambda m:('mousemove' in m[0].lower(),m[0])):
        events.append([method,f'{addr:08X}'])
    refs=['forms/'+form]+['vb/'+form+'.'+name for name,_ in events]+['port/'+name for name in code]
    help_id=next((r['help']for r in group if r.get('help')),None)
    if help_id:refs.append('help/'+help_id)
    assert all(k in ids for k in refs),(label,[k for k in refs if k not in ids])
    assert all(int(r['probes'][4])for r in group),(scene,label,group)
    return dict(name=label,area=group[0]['area'],rect=bounds,form=form,design=design,
        key=key,events=events,code=code,scripts=[script_index[i]for i in scripts],
        help=help_id,disabled=all(r['disabled']for r in group),
        checks=''.join(r['probes']for r in group),parts=len(group))

def screen_image(profile,item,width,refs):
    run,n,crc=refs[profile][item]
    image=BASE/'windows/frames'/run/f'{n:03}.png'
    folder=FOLDERS.get(profile,'game-'+profile)
    data=sample(image,width,item,profile)
    assert '%08x'%zlib.crc32(data)==crc,image
    for engine in ('','webkit','firefox'):
        path=BASE/'frames'/engine/folder/(item+'.png')
        assert sample(path,width,item,profile)==data,path
    return dict(run=run,frame=n,crc=crc,comparison=profile+'/'+item,
                partial=controls_only(profile,item),
                image=base64.b64encode(image.read_bytes()).decode('ascii'))

def make_map():
    forms=read(DECODED/'form-bindings.json')
    timers=read(HERE.parent/'public/art/timers.json')
    refs=read(HERE/'desktop-frames.json')
    ids=source_ids()
    script_index={int(k.split('_')[1]):k for k in ids if re.match(r'^scl/0[0-5]\d_\d+_',k)}
    data={'screens':[],'topics':{}}
    unique=set()
    for entry in SCENES:
        tag,title,kind,item,focus=entry
        screen=dict(tag=tag,title=title,focus=focus,play=tag in PLAY)
        for width in (800,1024):
            profile,key,rows=load_scene(entry,width)
            for engine in ('webkit','firefox'):
                path=BASE/'control-map'/engine/FOLDERS.get(profile,'game-'+profile)/(key+'.json')
                if path.exists():
                    other=load_scene(entry,width,engine)[2]
                    assert rows==other,(engine,tag,width,next(((a,b) for a,b in zip(rows,other) if a!=b),None))
            controls=[]
            for label,group,bounds in grouped(rows):
                # The Settings window covers the four main menu pictures.
                if all(r['probes']=='000000000' for r in group):
                    assert tag=='settings' and all(r['disabled']for r in group)
                    continue
                c=map_entry(label,group,bounds,tag,width,timers,forms,ids,script_index)
                controls.append(c)
                unique.add((c['form'],c['key']))
                if c['help']:data['topics'][c['help']]=timers['help']['topics'][c['help']]
            assert focus in [c['name']for c in controls],entry
            screen[width]=dict(controls=controls,**screen_image(profile,key,width,refs))
        data['screens'].append(screen)
    data['total']=len(unique)
    return data

def save_map():
    data=make_map()
    app=(HERE/'control-map.html').read_text()
    app=app.replace('/* STYLES */',(HERE/'control-map.css').read_text())
    app=app.replace('/* APPLICATION */',(HERE/'control-map.js').read_text())
    payload=json.dumps(data,separators=(',',':')).replace('<','\\u003c')
    path=DECODED/'controls.html'
    path.write_text(app.replace('<!-- CONTROL DATA -->',payload),encoding='utf-8')
    print(data['total'],'form controls,',len(data['screens']),'screens at two sizes,',
          len(data['topics']),'help topics,',path.stat().st_size,'bytes')

if __name__=='__main__':
    save_map()
