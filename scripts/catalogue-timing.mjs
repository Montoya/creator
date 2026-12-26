// Marker 1 is switched twice. Reproduce the interval observed in the
// Windows save. The original random draws come from the launcher clock.
const beforeFirstFrame=[11,13,20,32,38]
const afterTiming=new Map([
 // The car in scene 9 has started but has not travelled yet.
 [9,[new Date(2030,0,16,11,12,15),38]],
 // Scene 21 has started the first trailer on its final stationary tick.
 [21,[new Date(2030,0,16,11,13,25),38]],
 // The trike has finished ignition. In 34 both rotors have just
 // reached their initial rate and the pilot is still waiting.
 [30,[new Date(2030,0,1,5,5,0),46]],
 [34,[new Date(2030,0,1,5,5,0),74]]
])
export const returnTiming=i=>afterTiming.get(i)??[new Date(2030,0,1,5,5,0),beforeFirstFrame.includes(i)?0:4]
