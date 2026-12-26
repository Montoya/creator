"""Record the scene after leaving Play directly through LEGOCAD.LegoMode."""
import json
from pathlib import Path

import vrt
from play_checks import Master

def record(main, key):
    vm = Master(main)
    if key != 'start':
        vm.load_world(vrt.read('analysis/game/content/' + key + '.lca'))
    vm.cad(0x3610,40,32,16,821,1123)
    vm.cad(0x3720,1)
    vm.cad(0x3720,0)
    return vm.tree()

if __name__ == '__main__':
    main = vrt.read('analysis/game/content/world/creator.vrt')
    scenes = {}
    for key in ['start'] + [f'world/world_{i:03d}' for i in range(10)] + ['myworlds/u0001-target']:
        scenes[key] = record(main, key)
        print(key, len(scenes[key]), 'Build roots', flush=True)
    Path('analysis/cad/return-build.json').write_text(json.dumps(scenes,separators=(',',':')))
