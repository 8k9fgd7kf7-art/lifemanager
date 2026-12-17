-- NUR LifeManager: https://supabase.com/dashboard/project/pskikgwlcmvhadfpnebr
begin;
create or replace function public.lm_update_revision() returns trigger language plpgsql set search_path = '' as $$
begin new.updated_at := now(); new.revision := old.revision + 1; return new; end;
$$;
create table if not exists public.lm_products (
 user_id uuid not null references auth.users(id) on delete cascade,
 id uuid not null, data jsonb not null check (jsonb_typeof(data)='object'),
 revision bigint not null default 1, updated_at timestamptz not null default now(),
 primary key(user_id,id)
);
alter table public.lm_products enable row level security;
revoke all on public.lm_products from anon, authenticated;
grant select,insert,update on public.lm_products to authenticated;
drop policy if exists lm_products_owner on public.lm_products;
create policy lm_products_owner on public.lm_products for all to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
drop trigger if exists lm_products_update on public.lm_products;
create trigger lm_products_update before update on public.lm_products for each row execute function public.lm_update_revision();
commit;
