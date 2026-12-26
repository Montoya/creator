"""Inferred purposes for Creator procedures with no symbol in VB5.

Keep original keys and addresses in the listings. The port references
name the relevant implementation files. Windows-only setup and registry
functions have no browser equivalent.
"""
import re

MODULES={
    'Module.sub_5ABB80':('Restore the arrow pointer','main'),
    'Module.sub_5ABC20':('Re-enable the editor and viewer after a tutorial','trainer panel main'),
    'Module.sub_5AC310':('Read a string from the Windows registry',''),
    'Module.sub_5AC710':('Display an error message from the resource table','main tools controls lettering'),
    'Module.sub_5ACAB0':('Scale and position a form for the selected layout','display controls'),
    'Module.sub_5ADEA0':('Select the screen layout and start the opening sequence','display main tools'),
    'Module.sub_5AE740':('Read Creator settings and build the catalogue paths','data storage'),
    'Module.sub_5AED50':('Store the display settings and unload the forms','storage main tools'),
    'Module.sub_5AF3F0':('Report a missing installation setting',''),
    'Module.sub_5AF7B0':('Load the editor, audio and Play forms','main panel tools'),
    'Module.sub_5AFCD0':('Enable or disable slider movement','controls help'),
    'Module.sub_5B0530':('Close the instance handle and exit',''),
    'Module.sub_5B0550':('Request a WinHelp topic and play its Wizard recording','tools help audio wizard track'),
    'Module.sub_5B0A20':('Cancel spoken help and restore the arrow pointer','tools help audio'),
    'Module.sub_5B0B60':('Update editing buttons for the current selection','tools editor'),
    'Module.sub_5B20F0':('Enable or dim the editing tools','tools'),
    'Module.sub_5B50F0':('Choose the arrow, brick, wand or hourglass pointer','main tools'),
    'Module.sub_5B5B40':('Lock or release the editor during a file operation','tools main'),
    'Module.sub_5B5DD0':('Show Settings and resize the viewport','main panel display'),
    'Module.sub_5B6500':('Toggle the backdrop and main forms','main trainer'),
    'Module.sub_5B6940':('Switch between Build and Play','tools main play'),
    'Module.sub_5B83C0':('Size the Toy Box scroll track','panel'),
    'Module.sub_5B8AC0':('Fill the four Toy Box slots and scroll the list','panel shelf-picture'),
    'Module.sub_5BA280':('Position the Toy Box scroll handle','panel'),
    'Module.sub_5BA690':('Convert the scroll position to the first visible item','panel'),
    'Module.sub_5BA9C0':('Dispatch the selected brick, model, colour or world','panel editor data handles backup'),
    'Module.sub_5BC2B0':('Position the highlight over a Toy Box slot','panel'),
    'Module.sub_5BC4D0':('Update the Toy Box category buttons','panel'),
    'Module.sub_5BDCF0':('Choose a save slot and request a world or model save','panel files storage lca detail'),
    'Module.sub_5BEBD0':('Refresh the Toy Box tabs for the active category','panel'),
    'Module.sub_5C0AF0':('Choose a catalogue folder for the current topic','panel data'),
    'Module.sub_5C13A0':('Refresh the list after the catalogue changes','panel'),
}

# The first matching pattern is the most specific association.
# Do not match a whole form against every source file that mentions it.
FORMS={
    'frmWiz':[
        ('wizardtimer','wizard random tools audio'),
        ('wizard','tools wizard help audio'),
        ('modeswitch','tools main play'),
        ('form_click','tools help'),
        ('form_load','tools wizard'),
    ],
    'frmButsEd':[
        ('(.*_mousemove|form_click)','history tools'),
        ('.*buildinstr|tmr_steps','tools instructions'),
        ('.*select|unknown_40','tools editor selection-order'),
        ('.*clock','tools time'),
        ('.*explode','tools detonator-panel'),
        ('.*photo','tools files'),
        ('.*quit|.*web','tools main'),
        ('.*','tools commands'),
    ],
    'frmWalker':[
        ('tmr_','instruments'),
        ('but_viewpoints|viewcontrol|unknown_3','play viewpoint'),
        ('.*','play instruments'),
    ],
    'frmViz':[
        ('viz_getmovementvalues','proportional navigation'),
        ('(console|unknown_3[34]|imgpitch|setnavball|settiltbar)','navigation proportional'),
        ('(speedslider|detailslider|cycledisplay)','panel controls display'),
        ('(viz_sclevent|viz_mouseenter)','main editor play'),
        ('unknown_14','main tools'),
        ('(viz_beforefirstframe|form_load)','main display navigation'),
        ('(homebutton|but_examine|pan_|pic_|tmr_|but_selector|unknown_23)','navigation camera'),
        ('form_click','tools help'),
    ],
    'frmPDAEditmain':[
        ('(but_topicscroll_mousedown|label1_click)','panel version-panel'),
        ('(but_tutor|unknown_24)','panel trainer'),
        ('but_tools','panel main'),
        ('(but_propchange|tmr_propertybutton)','panel action designer'),
        ('playpdabut','panel play monitors'),
        ('(warepicture|warepane)','panel shelf-picture editor handles'),
        ('.*','panel'),
    ],
    'frmblankscreen':[('form_load','play display')],
    'frmDetonators':[('.*','detonator-panel detonators')],
    'frmMinifig':[
        ('.*sound','designer sound-label sounds'),
        ('.*path','designer figures'),
        ('.*','designer figures'),
    ],
    'frmHinge':[('.*slider|show_labels','action hinge-label controls'),('.*','action hinges')],
    'frmdestructa':[('.*','action controls')],
    'frmBuildinstructs':[('.*','instructions')],
    'frmExit':[('.*','tools main controls lettering')],
    'frmError':[('Form_Click','main tools help'),('.*','tools main controls lettering')],
    'frmButsounds':[('.*','audio sounds')],
    'frmSound':[('.*','audio')],
    'frmTimer':[('.*','tools main')],
    'frmTutlauncher':[('.*','trainer')],
    'frmTutorialhandler':[('.*','trainer')],
    'frmstart':[('.*','tools')],
}


# Keep these entries distinct from the 11 opening procedures in
# Juggler. Their port links are attached by the opening indexer.
WINDOWS_ONLY={
    **{'ClsMemorySnapshot.'+method:
       'This class reads physical and virtual memory through Kernel32.GlobalMemoryStatus. The browser manages memory for the game.'
       for method in ('FreeMemory','TotalMemory','TotalVirtualMemory','AvailableVirtualMemory','Class_Initialize','Refresh')},
    'Module.sub_5AC310':
        'This routine reads the Windows registry. The browser loads the imported catalogue and keeps settings locally.',
    'Module.sub_5AF3F0':
        'This warning concerns the installed Windows paths. The browser reads the data that the importer extracted from the CD.',
    'Module.sub_5B0530':
        'This procedure closes the Windows instance handle before exit. The browser owns the lifetime of each tab.',
    'frmViz.unknown_13':
        'This method increments a timer tag and sets the interval to 500 ms. No control event points to it and no form caller was recovered. See Form binding for the original slot.',
}


def related(key):
    if key in MODULES:return MODULES[key][1].split()
    owner,method=key.split('.',1)
    for pattern,files in FORMS.get(owner,()):
        if re.match(pattern,method,re.I):return files.split()
    return []
