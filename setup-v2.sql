create table public.founders (user_id uuid primary key references auth.users(id) on delete cascade);
alter table public.founders enable row level security;
create policy "see self" on public.founders for select to authenticated using (user_id = auth.uid());
grant select on public.founders to authenticated;
insert into public.founders select id from auth.users where email = 'sixtusobiorah70@gmail.com';

create table public.inbox (
  id bigint generated always as identity primary key,
  name text not null check (length(name) between 1 and 100),
  email text not null check (length(email) between 3 and 200),
  message text not null check (length(message) between 1 and 2000),
  consent boolean not null check (consent),
  created_at timestamptz not null default now()
);
alter table public.inbox enable row level security;
create policy "anyone submits" on public.inbox for insert to anon, authenticated with check (true);
create policy "founder reads" on public.inbox for select to authenticated using (exists (select 1 from public.founders where user_id = auth.uid()));
create policy "founder clears" on public.inbox for delete to authenticated using (exists (select 1 from public.founders where user_id = auth.uid()));
grant insert on public.inbox to anon, authenticated;
grant select, delete on public.inbox to authenticated;
