-- 1) Roles: 'team' (shared company workspace) and 'demo' (private sandbox for judges and testers)
alter table public.founders add column if not exists role text not null default 'team' check (role in ('team','demo'));

-- 2) Shared company workspace (one row, with a revision number to prevent silent overwrites)
create table if not exists public.company (id int primary key, data jsonb not null default '{}', rev int not null default 0);
alter table public.company enable row level security;
create policy "team reads" on public.company for select to authenticated
  using (exists (select 1 from public.founders f where f.user_id = (select auth.uid()) and f.role = 'team'));
create policy "team inserts" on public.company for insert to authenticated
  with check (exists (select 1 from public.founders f where f.user_id = (select auth.uid()) and f.role = 'team'));
create policy "team updates" on public.company for update to authenticated
  using (exists (select 1 from public.founders f where f.user_id = (select auth.uid()) and f.role = 'team'))
  with check (exists (select 1 from public.founders f where f.user_id = (select auth.uid()) and f.role = 'team'));
grant select, insert, update on public.company to authenticated;

-- 3) Only the team may read or clear public enquiries (demo accounts may not)
drop policy if exists "founder reads" on public.inbox;
drop policy if exists "founder clears" on public.inbox;
create policy "team reads inbox" on public.inbox for select to authenticated
  using (exists (select 1 from public.founders f where f.user_id = (select auth.uid()) and f.role = 'team'));
create policy "team clears inbox" on public.inbox for delete to authenticated
  using (exists (select 1 from public.founders f where f.user_id = (select auth.uid()) and f.role = 'team'));
