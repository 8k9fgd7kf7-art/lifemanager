-- NUR LifeManager: https://supabase.com/dashboard/project/pskikgwlcmvhadfpnebr
begin;
create table if not exists public.lm_contracts (
 user_id uuid not null references auth.users(id) on delete cascade,
 id uuid not null, data jsonb not null check (jsonb_typeof(data)='object'),
 revision bigint not null default 1, updated_at timestamptz not null default now(),
 primary key(user_id,id)
);
alter table public.lm_contracts enable row level security;
revoke all on public.lm_contracts from anon, authenticated;
grant select,insert,update on public.lm_contracts to authenticated;
drop policy if exists lm_contracts_owner on public.lm_contracts;
create policy lm_contracts_owner on public.lm_contracts for all to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
drop trigger if exists lm_contracts_update on public.lm_contracts;
create trigger lm_contracts_update before update on public.lm_contracts for each row execute function public.lm_update_revision();
commit;
