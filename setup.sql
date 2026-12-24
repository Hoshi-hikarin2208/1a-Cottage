-- Run in the Supabase SQL Editor of a new project.
begin;
create table if not exists public.cottage_1a_notes (
  id uuid primary key,
  author text not null check (author in ('Kris','Isaiah','Christlee','Leuk','Vincent','Layka','Kassandrah','Renz','Jazmine','Kent','Jetro','Carter','Ram')),
  message text not null check (char_length(message) between 1 and 500 and message ~ '[^[:space:]]'),
  created timestamptz not null default now()
);
create index if not exists cottage_1a_recent on public.cottage_1a_notes (created desc,id desc);
alter table public.cottage_1a_notes enable row level security;
revoke all on public.cottage_1a_notes from public,anon,authenticated;
grant usage on schema public to anon;
grant select on public.cottage_1a_notes to anon;
grant insert (id,author,message) on public.cottage_1a_notes to anon;
drop policy if exists cottage_read on public.cottage_1a_notes;
drop policy if exists cottage_write on public.cottage_1a_notes;
create policy cottage_read on public.cottage_1a_notes for select to anon using (true);
create policy cottage_write on public.cottage_1a_notes for insert to anon with check (true);
-- Limit repeated posts under the same name. Names are not verified identities.
create or replace function public.cottage_1a_check() returns trigger
language plpgsql security invoker set search_path = '' as $$
begin
 perform pg_catalog.pg_advisory_xact_lock(9721,pg_catalog.hashtext(new.author));
 if exists(select 1 from public.cottage_1a_notes where author=new.author and id<>new.id and created>now()-interval '10 seconds') then
  raise exception 'cottage_wait';
 end if;
 return new;
end;
$$;
revoke execute on function public.cottage_1a_check() from public,anon,authenticated;
drop trigger if exists cottage_1a_limit on public.cottage_1a_notes;
create trigger cottage_1a_limit before insert on public.cottage_1a_notes for each row execute function public.cottage_1a_check();
commit;
