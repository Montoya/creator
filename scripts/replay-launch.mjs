import {world} from '../src/data.js'
import {rotateJoint} from '../src/hinges.js'
import {scriptRandom} from '../src/random.js'
import {makeApp,isolatedFragments} from './test-play.mjs'

export function launcher(key,id,turns){
 const {play}=makeApp(world(key))
 const pose=[...play.poses.values()].find(p=>p.ranges[0].node.id===id)
 const r=pose.controls[0].runtime
 const pool=play.projectiles
 for(const [oid,,,angle]of turns){
  const j=play.hinges.joints.find(j=>j.c.range.node.id===oid)
  j.c.angle=j.c.accepted=angle
  rotateJoint(j.pose,j.c)
 }
 play.hinges.update()
 play.space.refresh()

 scriptRandom.seed(128)
 isolatedFragments(play.explosives)
 return {play,pose,r,pool}
}
export function input(r,[time,pressed,height]){
 r.clicked=+pressed&&!r.pressed
 r.pressed=pressed
 r.pull=height
 r.update(time/1000)
}
