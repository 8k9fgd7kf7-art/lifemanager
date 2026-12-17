-- Nur im LifeManager-Projekt pskikgwlcmvhadfpnebr ausführen.
-- NUR LifeManager: https://supabase.com/dashboard/project/pskikgwlcmvhadfpnebr
begin;
create or replace function public.lm_update_revision() returns trigger language plpgsql set search_path = '' as $$
begin new.updated_at := now(); new.revision := old.revision + 1; return new; end;
$$;
create table if not exists public.lm_tasks (
 user_id uuid not null references auth.users(id) on delete cascade,
 id uuid not null, data jsonb not null check (jsonb_typeof(data)='object'),
 revision bigint not null default 1, updated_at timestamptz not null default now(),
 primary key(user_id,id)
);
alter table public.lm_tasks enable row level security;
revoke all on public.lm_tasks from anon, authenticated;
grant select,insert,update on public.lm_tasks to authenticated;
drop policy if exists lm_tasks_owner on public.lm_tasks;
create policy lm_tasks_owner on public.lm_tasks for all to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
drop trigger if exists lm_tasks_update on public.lm_tasks;
create trigger lm_tasks_update before update on public.lm_tasks for each row execute function public.lm_update_revision();
commit;
