-- LifeManager only: pskikgwlcmvhadfpnebr
begin;
alter table public.lm_task_push_sent enable row level security;
grant select on public.lm_task_push_sent to authenticated;
drop policy if exists lm_task_push_read on public.lm_task_push_sent;
create policy lm_task_push_read on public.lm_task_push_sent for select to authenticated using ((select auth.uid()) = user_id);
commit;
