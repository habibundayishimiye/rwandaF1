-- Rwanda F1 admin: run once in the SQL editor of a Supabase project.
-- Then add the owner's email with the last command of this file (do not save the email in this public repository).
-- Players can only read the settings and add one to a counter. Everything else is checked here, on the server.
begin;
create schema if not exists private;
revoke all on schema private from public, anon, authenticated;

create table if not exists public.settings (
  id int primary key default 1 check (id = 1),
  data jsonb not null default '{}',
  version int not null default 0);
insert into public.settings default values on conflict do nothing;
alter table public.settings enable row level security;
revoke all on public.settings from public, anon, authenticated;
grant select on public.settings to anon, authenticated;
drop policy if exists "everyone reads settings" on public.settings;
create policy "everyone reads settings" on public.settings for select to anon, authenticated using (true);

create table if not exists private.owners (email text primary key check (email = lower(email)));
create table if not exists private.members (
  user_id uuid primary key references auth.users on delete cascade,
  role text not null default 'waiting' check (role in ('waiting', 'admin', 'owner', 'blocked')),
  asked_at timestamptz not null default now());
create table if not exists private.history (
  id bigint generated always as identity primary key,
  at timestamptz not null default now(), who text not null, what text not null, data jsonb);
create table if not exists private.counts (k text primary key, n bigint not null default 0);
alter table private.owners enable row level security;
alter table private.members enable row level security;
alter table private.history enable row level security;
alter table private.counts enable row level security;

-- the role of the person asking, or null. Needs a confirmed email, a password and phone code, and a session under 12 hours old that was not signed out
create or replace function private.my_role() returns text language sql stable security definer set search_path = '' as $$
  select m.role from private.members m
  join auth.users u on u.id = m.user_id
  join auth.sessions s on s.user_id = u.id
  where u.id = auth.uid() and u.email_confirmed_at is not null
    and s.id::text = auth.jwt() ->> 'session_id'
    and auth.jwt() ->> 'aal' = 'aal2' and s.aal::text = 'aal2'
    and s.created_at > now() - interval '12 hours'
    and m.role in ('admin', 'owner') $$;
create or replace function private.need(p_owner boolean default false) returns text language plpgsql stable security definer set search_path = '' as $$
declare r text := private.my_role();
begin
  if r is null or (p_owner and r <> 'owner') then raise exception 'not allowed' using errcode = '42501'; end if;
  return r;
end $$;
create or replace function private.my_email() returns text language sql stable security definer set search_path = '' as $$
  select lower(email) from auth.users where id = auth.uid() $$;

-- called after sign in: puts new people on the waiting list and says what they may do
create or replace function public.my_access() returns text language plpgsql security definer set search_path = '' as $$
declare e text; r text;
begin
  select lower(email) into e from auth.users where id = auth.uid() and email_confirmed_at is not null;
  if e is null then raise exception 'not allowed' using errcode = '42501'; end if;
  if exists (select 1 from private.owners o where o.email = e) then
    insert into private.members (user_id, role) values (auth.uid(), 'owner') on conflict (user_id) do update set role = 'owner';
  else
    insert into private.members (user_id) values (auth.uid()) on conflict do nothing;
  end if;
  select role into r from private.members where user_id = auth.uid();
  return r;
end $$;

create or replace function public.save_settings(p_data jsonb, p_version int) returns int language plpgsql security definer set search_path = '' as $$
declare v int;
begin
  perform private.need();
  if p_data is null or jsonb_typeof(p_data) <> 'object' or length(p_data::text) > 20000 then raise exception 'bad settings' using errcode = '22023'; end if;
  update public.settings set data = p_data, version = version + 1 where id = 1 and version = p_version returning version into v;
  if v is null then raise exception 'changed by someone else' using errcode = 'P0001'; end if;
  insert into private.history (who, what, data) values (private.my_email(), 'Saved the settings', p_data);
  return v;
end $$;

create or replace function public.get_history() returns table (id bigint, at timestamptz, who text, what text, data jsonb) language plpgsql stable security definer set search_path = '' as $$
begin perform private.need(); return query select h.id, h.at, h.who, h.what, h.data from private.history h order by h.id desc limit 20; end $$;

create or replace function public.get_members() returns table (user_id uuid, email text, role text, asked_at timestamptz) language plpgsql stable security definer set search_path = '' as $$
begin perform private.need(true); return query select m.user_id, u.email::text, m.role, m.asked_at from private.members m join auth.users u on u.id = m.user_id order by (m.role = 'waiting') desc, m.asked_at desc limit 100; end $$;

-- only an owner can let people in or out, and nobody can change an owner here
create or replace function public.set_member(p_user uuid, p_role text) returns void language plpgsql security definer set search_path = '' as $$
declare e text;
begin
  perform private.need(true);
  if p_role is null or p_role not in ('admin', 'blocked') then raise exception 'bad role' using errcode = '22023'; end if;
  update private.members m set role = p_role from auth.users u where u.id = m.user_id and m.user_id = p_user and m.role <> 'owner' returning u.email into e;
  if e is null then raise exception 'not found' using errcode = '22023'; end if;
  insert into private.history (who, what) values (private.my_email(), case p_role when 'admin' then 'Let in ' else 'Blocked ' end || e);
end $$;

-- players' games call this. Days follow the time in Rwanda
create or replace function public.hit(p_keys text[]) returns void language plpgsql security definer set search_path = '' as $$
begin
  if p_keys is null or cardinality(p_keys) > 6 then return; end if;
  insert into private.counts as c (k, n)
    select distinct case when x like 'day-%' then to_char(now() at time zone 'Africa/Kigali', 'YYYY-MM-DD') || substr(x, 4) else x end, 1
    from unnest(p_keys) x where x in ('tot-p', 'tot-m', 'tot-v', 'tot-r', 'tot-f', 'tot-l', 'day-p', 'day-r') order by 1
  on conflict (k) do update set n = c.n + 1;
end $$;
create or replace function public.get_counts() returns jsonb language plpgsql stable security definer set search_path = '' as $$
begin perform private.need(); return (select coalesce(jsonb_object_agg(c.k, c.n), '{}') from private.counts c where c.k like 'tot-%' or c.k >= to_char(now() - interval '10 days', 'YYYY-MM-DD')); end $$;

revoke all on all tables in schema private from public, anon, authenticated;
revoke all on all functions in schema private from public, anon, authenticated;
revoke all on function public.my_access(), public.save_settings(jsonb, int), public.get_history(), public.get_members(), public.set_member(uuid, text), public.hit(text[]), public.get_counts() from public, anon, authenticated;
grant execute on function public.my_access(), public.save_settings(jsonb, int), public.get_history(), public.get_members(), public.set_member(uuid, text), public.get_counts() to authenticated;
grant execute on function public.hit(text[]) to anon, authenticated;
commit;

-- Last step: put in the owner's email, then run only this line.
-- insert into private.owners values (lower('owner@example.com'));
