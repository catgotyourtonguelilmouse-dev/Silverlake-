-- Silverlake shared New Year wishes
-- Run this once in Supabase SQL Editor.
create table if not exists public.silverlake_wishes (
  id bigint generated always as identity primary key,
  name text not null check (char_length(trim(name)) between 1 and 60),
  message text not null check (char_length(trim(message)) between 1 and 3000),
  created_at timestamptz not null default now()
);

alter table public.silverlake_wishes enable row level security;

drop policy if exists "Anyone can read Silverlake wishes" on public.silverlake_wishes;
create policy "Anyone can read Silverlake wishes"
on public.silverlake_wishes for select
to anon, authenticated
using (true);

drop policy if exists "Anyone can submit a Silverlake wish" on public.silverlake_wishes;
create policy "Anyone can submit a Silverlake wish"
on public.silverlake_wishes for insert
to anon, authenticated
with check (
  char_length(trim(name)) between 1 and 60
  and char_length(trim(message)) between 1 and 3000
);

grant select, insert on public.silverlake_wishes to anon, authenticated;
grant usage, select on sequence public.silverlake_wishes_id_seq to anon, authenticated;
