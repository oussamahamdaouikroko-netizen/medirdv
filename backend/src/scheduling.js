const MINUTE=60_000;
export function localWeekday(date){const [y,m,d]=date.split('-').map(Number);const value=new Date(Date.UTC(y,m-1,d));if(value.getUTCFullYear()!==y||value.getUTCMonth()!==m-1||value.getUTCDate()!==d)throw new Error('Invalid local date');return value.getUTCDay()}
export function algiersInstant(date,time){if(!/^\d{4}-\d{2}-\d{2}$/.test(date)||!/^([01]\d|2[0-3]):[0-5]\d$/.test(time))throw new Error('Invalid appointment date/time');localWeekday(date);return new Date(`${date}T${time}:00+01:00`)}
export function calculateSlots({date,periods,breaks=[],blocked=[],appointments=[],now=Date.now()}){
 const weekday=localWeekday(date),slots=[];
 for(const p of periods.filter(x=>x.weekday===weekday)){
  const [sh,sm]=p.start_time.split(':').map(Number),[eh,em]=p.end_time.split(':').map(Number),start=sh*60+sm,end=eh*60+em,duration=Number(p.slot_minutes);
  if(!Number.isInteger(duration)||duration<10)continue;
  for(let minute=start;minute+duration<=end;minute+=duration){const hh=String(Math.floor(minute/60)).padStart(2,'0'),mm=String(minute%60).padStart(2,'0'),starts=algiersInstant(date,`${hh}:${mm}`).getTime(),ends=starts+duration*MINUTE;
   const overlaps=(a,b)=>starts<Date.parse(b)&&ends>Date.parse(a);
   if(ends<=now)continue;
   if(breaks.some(x=>x.weekday===weekday&&minute<x.end&&minute+duration>x.start))continue;
   if(blocked.some(x=>overlaps(x.starts_at,x.ends_at)))continue;
   if(appointments.some(x=>overlaps(x.starts_at,x.ends_at)))continue;
   slots.push({startsAt:new Date(starts).toISOString(),endsAt:new Date(ends).toISOString(),localTime:`${hh}:${mm}`});
  }
 }
 return slots;
}
export function validateRequestedSlot({date,time,periods,breaks=[],blocked=[],appointments=[],now=Date.now()}){
 const requested=algiersInstant(date,time),weekday=localWeekday(date),[hour,minutePart]=time.split(':').map(Number),minute=hour*60+minutePart;
 const period=periods.find(p=>p.weekday===weekday&&minute>=Number(p.start_time.slice(0,2))*60+Number(p.start_time.slice(3))&&minute+Number(p.slot_minutes)<=Number(p.end_time.slice(0,2))*60+Number(p.end_time.slice(3))&&(minute-Number(p.start_time.slice(0,2))*60-Number(p.start_time.slice(3)))%Number(p.slot_minutes)===0);
 if(!period) return {error:'This time is outside the doctor’s working hours.'};
 const end=new Date(requested.getTime()+period.slot_minutes*MINUTE),startISO=requested.toISOString(),endISO=end.toISOString();
 const overlaps=(a,b)=>requested<Date.parse(b)&&end>Date.parse(a);
 if(breaks.some(x=>x.weekday===weekday&&minute<x.end&&minute+period.slot_minutes>x.start))return {error:'This time overlaps a clinic break.'};
 if(blocked.some(x=>overlaps(new Date(x.starts_at),new Date(x.ends_at))))return {error:'The doctor is unavailable at this time.'};
 if(appointments.some(x=>overlaps(x.starts_at,x.ends_at)))return {error:'This time has already been requested.'};
 if(end.getTime()<=now||requested.getTime()>now+180*24*60*MINUTE)return {error:'Choose a future time within the next six months.'};
 return {startsAt:startISO,endsAt:endISO};
}
