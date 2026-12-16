import {randomBytes,pbkdf2Sync,randomUUID} from 'node:crypto';
import {spawnSync} from 'node:child_process';
const {ADMIN_EMAIL,ADMIN_NAME,ADMIN_PASSWORD,D1_DATABASE,D1_TARGET}=process.env;
if(D1_TARGET!=='remote'||!D1_DATABASE||!ADMIN_EMAIL||!ADMIN_NAME||!ADMIN_PASSWORD){console.error('Require D1_TARGET=remote, D1_DATABASE, ADMIN_EMAIL, ADMIN_NAME and ADMIN_PASSWORD.');process.exit(2)}
if(!/^\S+@\S+\.\S+$/.test(ADMIN_EMAIL)||ADMIN_PASSWORD.length<16||ADMIN_PASSWORD.length>128){console.error('Use a valid email and an admin password of 16–128 characters.');process.exit(2)}
const salt=randomBytes(24).toString('hex'),hash=pbkdf2Sync(ADMIN_PASSWORD,salt,310000,32,'sha256').toString('hex'),id=randomUUID();
const quote=value=>`'${String(value).replaceAll("'","''")}'`;
const sql=`INSERT INTO users(id,email,password_hash,role,full_name,status) SELECT ${quote(id)},${quote(ADMIN_EMAIL.trim().toLowerCase())},${quote(`${salt}:${hash}`)},'admin',${quote(ADMIN_NAME.trim().slice(0,120))},'active' WHERE NOT EXISTS(SELECT 1 FROM users WHERE email=${quote(ADMIN_EMAIL.trim().toLowerCase())});`;
const result=spawnSync('npx',['wrangler','d1','execute',D1_DATABASE,'--remote','--command',sql],{stdio:'inherit',shell:false});
if(result.error){console.error(result.error.message);process.exit(1)}process.exit(result.status??1);
