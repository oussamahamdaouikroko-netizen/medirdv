import test from 'node:test';
import assert from 'node:assert/strict';
import {calculateSlots,validateRequestedSlot,localWeekday} from '../../backend/src/scheduling.js';
const monday='2030-01-07'; // Monday
const period={weekday:1,start_time:'09:00',end_time:'11:00',slot_minutes:30};
test('converts Algiers wall time to UTC and returns aligned slot times',()=>{
 assert.equal(localWeekday(monday),1);
 const slots=calculateSlots({date:monday,periods:[period],now:Date.parse('2030-01-01T00:00:00Z')});
 assert.equal(slots.length,4);assert.equal(slots[0].localTime,'09:00');assert.equal(slots[0].startsAt,'2030-01-07T08:00:00.000Z');
});
test('availability excludes breaks, blocked dates, and active appointments',()=>{
 const all=calculateSlots({date:monday,periods:[period],breaks:[{weekday:1,start:570,end:630}],blocked:[{starts_at:'2030-01-07T09:30:00+01:00',ends_at:'2030-01-07T10:00:00+01:00'}],appointments:[{starts_at:'2030-01-07T10:30:00+01:00',ends_at:'2030-01-07T11:00:00+01:00'}],now:Date.parse('2030-01-01')});
 assert.deepEqual(all.map(x=>x.localTime),['09:00']);
});
test('booking validation rejects outside-hours and conflicting slots',()=>{
 const outside=validateRequestedSlot({date:monday,time:'11:00',periods:[period],now:Date.parse('2030-01-01')});assert.match(outside.error,/outside/);
 const conflict=validateRequestedSlot({date:monday,time:'09:30',periods:[period],appointments:[{starts_at:'2030-01-07T08:30:00Z',ends_at:'2030-01-07T09:00:00Z'}],now:Date.parse('2030-01-01')});assert.match(conflict.error,/already/);
});
test('rejects invalid calendar dates and times',()=>{
 assert.throws(()=>localWeekday('2030-02-30'),/Invalid/);
 assert.throws(()=>validateRequestedSlot({date:'2030-01-07',time:'25:70',periods:[]}),/Invalid/);
});
