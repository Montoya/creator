"""Run the original debris mixer and integrator together. Keep the
individual calls to the sound API, including the random pitch edits,
and observe their effect on later collisions in a busy world.
"""
from pathlib import Path
import json
import vrt
from fixtures import compressed_reference
from native_checks import base
from scl_checks import markers
from world_checks import Town,programmes


class FlightTown(Town):
    def bind_flight_sound(self):
        self.channels=[]
        self.effects=[]
        def effect():
            sound,pitch,level,channel=[self.arg(i) for i in range(4)]
            if sound==36:
                handle=len(self.channels)+1
                self.channels.append(channel)
                self.effects.append(['sound',handle,sound,pitch,level,channel])
                return handle
            self.blast_sounds.append([sound,pitch,level,channel])
            return 0
        def control(kind):
            self.effects.append([kind,self.arg(0),self.arg(1)])
            return 0
        self.intercept(base+0x1740,effect)
        for offset,name in [(0x17a0,'loop'),(0x17d0,'level'),(0x1800,'pitch')]:
            self.intercept(base+offset,lambda name=name:control(name))


def record(main,out):
    key='world/world_001'
    for timers in (False,True):
        scene=FlightTown(main)
        scene.prepare(key,dict(programmes())[key])
        if timers:scene.pending=[]
        rows=[]
        for i in range(320 if timers else 240):
            if timers:scene.set(markers+4,'bb',*{1:(1,2),250:(3,1)}.get(i,(0,0)))
            scene.effects.clear()
            row=scene.step(i)
            rows.append(row+[scene.effects.copy()])
            if not i%80:print('Timed' if timers else 'Traffic',i,len(row[7]),len(scene.effects),flush=True)
        actors=list(map(scene.name,scene.actors))
        name='fuses' if timers else 'traffic'
        with compressed_reference(out/('sound-flight-'+name+'.json.gz')) as f:
            json.dump([actors,rows[0][9],rows],f,separators=(',',':'),allow_nan=False)
        print(name,len(rows),'frames',sum(len(r[7])for r in rows),'fragments',
              sum(len(r[-1])for r in rows),'sound commands',flush=True)


if __name__=='__main__':
    record(vrt.read('analysis/game/content/world/creator.vrt'),Path('analysis/cad'))
