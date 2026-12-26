// frmDetonators stores the remaining tenths in each clock's Tag. All
// eight rows are serviced by one 100 ms timer. An armed random fuse
// lives on the brick, so resetting this form cannot cancel that fuse.
const sounds={instant:'det',timer:'expl_clock',random:'expl_bang'}
export class DetonatorPanel {
 constructor(redraw,trigger,sound){
  this.redraw=redraw
  this.trigger=trigger
  this.sound=sound
  this.rows=Array.from({length:8},(_,col)=>({col,charges:[],hidden:false}))
 }
 open(mask,now){
  this.origin??=now
  this.tick=Math.floor((now-this.origin)/100)
  for(const row of this.rows){
   row.enabled=!!(mask&(1<<row.col))
   row.count=null
   row.plunger=row.enabled
   row.clock=null
   row.random=false
   this.redraw(row)
  }
 }
 click(row,kind){
  if(!row.enabled||row.hidden)return
  this.press(row,kind)
 }
 press(row,kind){
  this.sound('frmDetonators.'+sounds[kind]+'_Click')
  if(kind==='instant'){
   row.hidden=true
   this.trigger(row,1)
  }else{
   row.plunger=false
   row.random=kind==='random'
   row.clock=row.random?null:0
   // The random timer compares the same Tag against "Running" and
   // "flash off". Its normal path leaves image 4 lit throughout.
   if(row.random)this.trigger(row,2)
   else row.count=100
  }
  this.redraw(row)
 }
 advance(now){
  if(this.origin==null)return
  const until=Math.floor((now-this.origin)/100)
  while(this.tick<until){
   this.tick++
   for(const row of this.rows){
    if(!(row.count>0))continue
    if(--row.count===0)this.press(row,'instant')
    else if(row.count%10===0){
     row.clock=9-row.count/10
     this.redraw(row)
    }
   }
  }
 }
}
