-- Apply in Supabase SQL editor before deploying Falla. Existing rounds untouched.
begin;
create table if not exists public.falla_rounds (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id),
 play_date date not null,
 play_time time not null,
 round_number integer not null check (round_number > 0),
 code text check (code in ('T','K','O','L','C','S','G','W','')),
 unique(play_date,round_number)
);
alter table public.falla_rounds enable row level security;
revoke all on public.falla_rounds from anon;
grant select,insert,update,delete on public.falla_rounds to authenticated;
create policy falla_read on public.falla_rounds for select to authenticated using (true);
create policy falla_insert on public.falla_rounds for insert to authenticated with check (lower(auth.jwt()->>'email')='nkm.perso@gmail.com' and user_id=auth.uid());
create policy falla_update on public.falla_rounds for update to authenticated using (lower(auth.jwt()->>'email')='nkm.perso@gmail.com') with check (lower(auth.jwt()->>'email')='nkm.perso@gmail.com');
create policy falla_delete on public.falla_rounds for delete to authenticated using (lower(auth.jwt()->>'email')='nkm.perso@gmail.com');
commit;
