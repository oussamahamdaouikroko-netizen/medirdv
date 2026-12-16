import test from 'node:test';
import assert from 'node:assert/strict';
import worker from '../../backend/src/index.js';

test('health endpoint responds without exposing private information', async()=>{
 const r=await worker.fetch(new Request('https://example.test/api/health'),{});
 assert.equal(r.status,200);assert.deepEqual(await r.json(),{ok:true});assert.equal(r.headers.get('cache-control'),'no-store');
});
test('unknown API routes return JSON 404',async()=>{
 const r=await worker.fetch(new Request('https://example.test/api/not-a-route'),{});
 assert.equal(r.status,404);assert.match((await r.json()).error,/Not found/);
});
test('appointment requests require an authenticated patient',async()=>{
 const r=await worker.fetch(new Request('https://example.test/api/appointments',{method:'POST',headers:{'content-type':'application/json'},body:JSON.stringify({doctorId:'doctor',date:'2030-01-01',time:'10:00'})}),{});
 assert.equal(r.status,401);
});
test('malformed JSON requests are rejected cleanly',async()=>{
 const r=await worker.fetch(new Request('https://example.test/api/register',{method:'POST',headers:{'content-type':'application/json'},body:'{' }),{});
 assert.equal(r.status,400);
});
test('mutating requests reject foreign origins',async()=>{
 const r=await worker.fetch(new Request('https://example.test/api/logout',{method:'POST',headers:{origin:'https://attacker.invalid'}}),{});
 assert.equal(r.status,403);
});
