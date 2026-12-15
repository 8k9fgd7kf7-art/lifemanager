import { createClient } from 'npm:@supabase/supabase-js@2';
import webpush from 'npm:web-push@3.6.7';
const db=createClient(Deno.env.get('SUPABASE_URL')!,Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!);
const origin='https://8k9fgd7kf7-art.github.io';
const headers={'Access-Control-Allow-Origin':origin,'Access-Control-Allow-Headers':'authorization, apikey, content-type, x-client-info','Access-Control-Allow-Methods':'POST, OPTIONS','Content-Type':'application/json','Cache-Control':'no-store'};
const reply=(x:unknown,status=200)=>new Response(JSON.stringify(x),{status,headers});
function check(r:{error:unknown}){if(r.error)throw Error('Datenbankoperation fehlgeschlagen');}
function valid(s:any){try{const u=new URL(s.endpoint);return u.protocol==='https:'&&!u.username&&!u.password&&!u.port&&(u.hostname.endsWith('.push.apple.com')||u.hostname==='fcm.googleapis.com'||u.hostname==='updates.push.services.mozilla.com'||u.hostname.endsWith('.notify.windows.com'))&&typeof s.keys.p256dh==='string'&&typeof s.keys.auth==='string'&&s.keys.p256dh.length<200&&s.keys.auth.length<100&&s.endpoint.length<2048}catch{return false}}
async function dispatch(uid?:string){
 webpush.setVapidDetails(Deno.env.get('VAPID_SUBJECT')!,Deno.env.get('VAPID_PUBLIC_KEY')!,Deno.env.get('VAPID_PRIVATE_KEY')!);
 let q=db.from('lm_push_jobs').select('*').eq('status','pending').lte('due_at',new Date().toISOString()).limit(20);if(uid)q=q.eq('user_id',uid);const jobs=await q;check(jobs);
 for(const j of jobs.data||[]){const claim=await db.from('lm_push_jobs').update({status:'sending'}).eq('id',j.id).eq('status','pending').select('id');check(claim);if(!claim.data?.length)continue;
 let status='accepted',detail='Vom Push-Dienst angenommen (keine Empfangsbestätigung)';try{const d=await db.from('lm_push_devices').select('subscription').eq('user_id',j.user_id).eq('id',j.device_id).single();check(d);if(!valid(d.data.subscription))throw Error('Ungültiger Endpunkt');await webpush.sendNotification(d.data.subscription,JSON.stringify({title:'LifeManager – Test',body:'Deine Pushbenachrichtigung ist angekommen!',tag:j.id}),{TTL:300,timeout:10000});}catch(e:any){status='failed';detail='Versand fehlgeschlagen'+(e.statusCode?' (HTTP '+e.statusCode+')':'');}check(await db.from('lm_push_jobs').update({status,detail}).eq('id',j.id));}
}
Deno.serve(async req=>{if(req.method==='OPTIONS')return new Response(null,{headers});if(req.method!=='POST')return reply({},405);try{const b=await req.json();if(b.action==='cron'){const secret=Deno.env.get('LM_CRON_SECRET');if(!secret||req.headers.get('authorization')!=='Bearer '+secret)return reply({},401);await dispatch();return reply({ok:true});}
 const token=req.headers.get('authorization')?.replace(/^Bearer /,'');if(!token)return reply({},401);const {data,error}=await db.auth.getUser(token);if(error||!data.user)return reply({},401);const uid=data.user.id;
 if(b.action==='key')return reply({key:Deno.env.get('VAPID_PUBLIC_KEY')});
 if(b.action==='list'){const r=await db.from('lm_push_devices').select('id,name').eq('user_id',uid);check(r);return reply(r.data);}
 if(typeof b.id!=='string'||!/^[0-9a-f-]{36}$/i.test(b.id))return reply({error:'Geräte-ID ungültig'},400);
 if(b.action==='register'){if(!valid(b.subscription))return reply({error:'Push-Endpunkt nicht unterstützt'},400);check(await db.from('lm_push_devices').upsert({user_id:uid,id:b.id,subscription:b.subscription,name:String(b.name||'Gerät').slice(0,80)}));return reply({ok:true});}
 if(b.action==='disable'){check(await db.from('lm_push_devices').delete().eq('user_id',uid).eq('id',b.id));return reply({ok:true});}
 if(b.action==='test'){if(![0,2,10].includes(b.delay))return reply({},400);const count=await db.from('lm_push_jobs').select('id',{count:'exact',head:true}).eq('user_id',uid).gte('created_at',new Date(Date.now()-3600000).toISOString());check(count);if((count.count||0)>=20)return reply({error:'Maximal 20 Tests pro Stunde'},429);check(await db.from('lm_push_jobs').insert({user_id:uid,device_id:b.id,due_at:new Date(Date.now()+b.delay*60000).toISOString()}));if(!b.delay)await dispatch(uid);return reply({ok:true});}return reply({},400);
 }catch{return reply({error:'Push-Vorgang fehlgeschlagen. Edge-Function-Konfiguration prüfen.'},500)}});
