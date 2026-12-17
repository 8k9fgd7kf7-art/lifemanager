-- NUR LifeManager: pskikgwlcmvhadfpnebr
begin;
grant select on public.lm_tasks to service_role;
create table if not exists public.lm_task_push_sent (
 user_id uuid not null, device_id uuid not null, task_id uuid not null,
 event_key text not null, created_at timestamptz not null default now(),
 primary key(user_id,device_id,task_id,event_key),
 foreign key(user_id,device_id) references public.lm_push_devices(user_id,id) on delete cascade,
 foreign key(user_id,task_id) references public.lm_tasks(user_id,id) on delete cascade
);
alter table public.lm_task_push_sent enable row level security;
revoke all on public.lm_task_push_sent from anon,authenticated;
grant select,insert,delete on public.lm_task_push_sent to service_role;
commit;
