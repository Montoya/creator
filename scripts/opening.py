"""Recover the VB5 form, automation class and shutdown routine in JUGGLER.EXE."""
import json
import pefile
from pathlib import Path
import activex, forms, vb5, vbevents, vbsource

def recover(path,out,objects,controls):
    pe=pefile.PE(str(path))
    project=forms.Project(pe)
    folder=out/'juggler'
    methods={obj+'.'+method:addr for obj,d in objects.items()for method,addr in d['methods'].items()}
    imports=vb5.imports(pe,path.parent)
    builtins=vbevents.builtin_types(path.parent/'msvbvm50.dll')
    literals=vb5.literals(path,pe)
    # An empty BSTR also clears the filename when Mode changes to STOP.
    assert pe.get_data(0x22ec,8)==bytes(8)
    literals['0x4022f0']=''
    lifter=vbevents.Lifter(project,builtins,imports,methods,literals,controls)
    rows={key:lifter.run(folder/(key+'.asm'),key) for key in methods}
    for name,data in [('layouts',project.forms),('operations',rows),('procedures',methods)]:
        (folder/(name+'.json')).write_text(json.dumps(data,indent=2))
    notes={
        'Module.sub_4B8370':'Signal that the film has stopped and Creator can initialize the world.',
        'Module.sub_4B82F0':'Cast Nothing to a local object reference and release it on return.',
        'frmstartFOEXE.Form_Load':'Center the 640 by 480 movie and the 800 by 600 loading screen separately.',
        'frmstartFOEXE.Movie_ExtendedModeChange':'Handle the first MCI_MODE_STOP notification (525).',
        'frmstartFOEXE.tmrJuggler_Timer':'Show the twelve images in a loop at 40 ms per frame.',
    }
    return vbsource.export(folder,project,lifter.graphs,controls,rows,{},imports,literals,vbevents.operation,notes,{},builtins)

if __name__=='__main__':
    out=Path('analysis')
    game=out/'game'
    objects,_=vb5.juggler(game/'juggler.exe',Path('public/art'),out)
    (out/'juggler.json').write_text(json.dumps(objects,indent=2))
    recover(game/'juggler.exe',out,objects,activex.read_controls(game,out))
