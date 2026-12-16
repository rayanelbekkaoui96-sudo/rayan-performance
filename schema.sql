create table public.athlete_state (user_id uuid primary key references auth.users(id) on delete cascade, payload jsonb not null, revision bigint not null default 1);
alter table public.athlete_state enable row level security;
revoke all on public.athlete_state from anon;
grant select, insert, update on public.athlete_state to authenticated;
create policy own_select on public.athlete_state for select to authenticated using (auth.uid() = user_id);
create policy own_insert on public.athlete_state for insert to authenticated with check (auth.uid() = user_id);
create policy own_update on public.athlete_state for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
