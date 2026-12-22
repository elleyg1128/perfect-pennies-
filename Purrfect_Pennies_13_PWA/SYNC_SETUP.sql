create table public.budget_sync (user_id uuid primary key references auth.users(id) on delete cascade, revision uuid not null, payload jsonb not null);
alter table public.budget_sync enable row level security;
revoke all on public.budget_sync from anon;
grant select, insert, update on public.budget_sync to authenticated;
create policy own_read on public.budget_sync for select to authenticated using (auth.uid() = user_id);
create policy own_insert on public.budget_sync for insert to authenticated with check (auth.uid() = user_id);
create policy own_update on public.budget_sync for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
