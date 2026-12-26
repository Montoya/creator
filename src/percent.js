// Native VB5 integer conversions use the x87 nearest-even rule.
export const vbRound=n=>{
 const floor=Math.floor(n)
 const result=n-floor===.5?floor+(floor&1):Math.round(n)
 return result===0?0:result
}

// Position, clip offset and Value in LegoSlider.*PercentSlider. The narrow
// yellow track spans 90 screen pixels and the blue one spans 95 at 800x600.
// The getter rounds after converting to percent. Keep the exact position
// across repeated arrow events so each timer tick moves a single pixel.
export function sliderScale(blue,large=false){
 const min=large?20:blue?7:12
 const range=large?126:blue?95:90
 // In both 1024 controls the display width is local -0x64 (148).
 // The distinct 137 / 143 values in -0x24 are initial clip offsets.
 const width=large?148:blue?110:105
 const origin=large?blue?163:157:117
 // Both controls save their cursor in a VB Single at offset 0x3c
 // after each setter, pointer movement and individual timer tick.
 const clamp=x=>Math.fround(Math.min(min+range,Math.max(min,x)))
 return {
  min,range,width,clamp,
  toX:percent=>clamp(min+range*percent/100),
  fromX:x=>vbRound((clamp(x)-min)*100/range),
  clip:x=>vbRound(origin-clamp(x)),
 }
}

// Module 005b83c0 sets the PictureClip dimensions. 005ba280 computes
// pixels per entry as a Single, then takes Int(index * pixels) to position
// the clip. 005ba690 converts pointer height back to the first list row.
// The PictureBox is a few pixels shorter than the clip at both sizes.
export function catalogueScale(max,large,height){
 const thumb=large?50:43
 const travel=(large?235:185)-thumb
 const start=large?275:214
 const interval=max?Math.fround(travel/max):0
 return {
  clip:first=>start-Math.floor(first*interval),
  first:y=>{
   if(!interval)return 0
   const offset=Math.max(0,y-thumb/2)
   if(offset>height-thumb)return max
   return Math.min(max,Math.floor(offset/interval))
  }
 }
}

// frmHinge.speedslider_Cursormoved stores a signed period in milliseconds.
// Negative periods reverse motion. A centered slider supplies zero.
export function periodAt(value){
 const d=2*value-100
 return Math.sign(d)*(10250-100*Math.abs(d))
}
function signedSpeed(period){
 return Math.sign(period)*(10250-Math.abs(period))/100
}
export function periodPercent(period){
 return vbRound((100+signedSpeed(period))/2)
}

export const phaseAt=value=>Math.fround(value/100)

export function hingeSliderValues(props){
 const {PhysRRange:span,PhysRMin:base,AutoRMin,AutoRRange}=props
 const period=vbRound(Math.fround(props.Period))
 const low=span>0?Math.floor((AutoRMin-base)*100/span):0
 const high=span>0?Math.floor(low+AutoRRange*100/span):0
 // Show_the_Hinge_form writes to the same OCX twice, at 57c445
 // and 57c547. The second value is signed, so negative settings are
 // rejected in YellowPercentSlider.Value and leave the first in place.
 const phase=vbRound(Math.fround(props.Phase)*100)
 const second=vbRound(signedSpeed(period))
 return {low,high,speed:periodPercent(period),start:second>=0&&second<=100?second:phase}
}

export function anglesAt(values,low,high){
 const range=values.PhysRRange
 return {
  AutoRMin:vbRound(values.PhysRMin+low*range/100),
  AutoRRange:vbRound((high-low)*range/100),
 }
}
