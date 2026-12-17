-- NUR LifeManager: https://supabase.com/dashboard/project/pskikgwlcmvhadfpnebr
begin;
create table if not exists public.lm_documents (
 user_id uuid not null references auth.users(id) on delete cascade,
 id uuid not null,
 module text not null check (module in ('contracts','products','tasks')),
 entity_id uuid not null,
 original_name text not null,
 display_name text not null,
 category text not null default 'Sonstiges',
 mime text not null,
 size_bytes bigint not null check (size_bytes between 1 and 20971520),
 created_at timestamptz not null default now(),
 primary key(user_id,id)
);
alter table public.lm_documents enable row level security;
revoke all on public.lm_documents from anon, authenticated;
grant select,insert,update,delete on public.lm_documents to authenticated;
drop policy if exists lm_documents_owner on public.lm_documents;
create policy lm_documents_owner on public.lm_documents for all to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
create index if not exists lm_documents_entity on public.lm_documents(user_id,module,entity_id);
commit;
