-- NUR LifeManager: https://supabase.com/dashboard/project/pskikgwlcmvhadfpnebr
begin;
create table if not exists public.lm_push_devices (
 user_id uuid not null references auth.users(id) on delete cascade,
 id uuid not null, subscription jsonb not null, name text not null,
 primary key(user_id,id), unique(subscription)
);
create table if not exists public.lm_push_jobs (
 id uuid primary key default gen_random_uuid(), user_id uuid not null,
 device_id uuid not null, due_at timestamptz not null default now(),
 status text not null default 'pending', detail text, created_at timestamptz default now(),
 foreign key(user_id,device_id) references public.lm_push_devices(user_id,id) on delete cascade
);
alter table public.lm_push_devices enable row level security;
alter table public.lm_push_jobs enable row level security;
revoke all on public.lm_push_devices,public.lm_push_jobs from anon,authenticated;
grant select on public.lm_push_jobs to authenticated;
grant select,insert,update,delete on public.lm_push_devices,public.lm_push_jobs to service_role;
drop policy if exists lm_push_read on public.lm_push_jobs;
create policy lm_push_read on public.lm_push_jobs for select to authenticated using (auth.uid()=user_id);
create index if not exists lm_push_due on public.lm_push_jobs(status,due_at);
commit;
