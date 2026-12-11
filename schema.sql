-- ============================================================
-- Accrington Incentive Hub — Supabase schema
-- Run this once in the Supabase SQL Editor (Dashboard -> SQL Editor
-- -> New query -> paste -> Run).
--
-- SECURITY NOTE (intentional): this is a link-only team tool with
-- no login. The policies below deliberately give the anonymous
-- role full read/write access to these four tables, so anyone
-- with the page link can view and enter sales. Only first names
-- and sales counts are stored. Do not store anything sensitive
-- in these tables.
-- ============================================================

create extension if not exists pgcrypto;

-- Colleagues ---------------------------------------------------
create table if not exists public.colleagues (
  id         uuid primary key default gen_random_uuid(),
  name       text not null,
  created_at timestamptz not null default now()
);

-- Incentives ---------------------------------------------------
create table if not exists public.incentives (
  id           uuid primary key default gen_random_uuid(),
  title        text not null,
  description  text not null default '',
  prize        text not null default '',
  start_date   date,
  end_date     date,
  target       integer not null default 0,
  daily_target integer not null default 0,
  status       text not null default 'active'
               check (status in ('active', 'archived')),
  created_at   timestamptz not null default now()
);

-- Sales --------------------------------------------------------
create table if not exists public.sales (
  id           uuid primary key default gen_random_uuid(),
  incentive_id uuid not null references public.incentives(id) on delete cascade,
  colleague_id uuid not null references public.colleagues(id) on delete cascade,
  quantity     integer not null default 1 check (quantity > 0),
  sale_date    date not null default current_date,
  created_at   timestamptz not null default now()
);

-- Settings (key/value, e.g. expectations text) -----------------
create table if not exists public.settings (
  key   text primary key,
  value text not null default ''
);

-- Seed the team (only if the table is empty) -------------------
insert into public.colleagues (name)
select name from (values
  ('Paul'), ('Jordan'), ('Kim'), ('Pete'), ('Richard'), ('Jake'),
  ('Jack'), ('Taylor'), ('Umera'), ('Samaira'), ('Malaika'),
  ('Aliza'), ('Alyssia'), ('Arbaaz'), ('Scott'), ('Jenny')
) as seed(name)
where not exists (select 1 from public.colleagues);

-- Default expectations text ------------------------------------
insert into public.settings (key, value)
values ('expectations', '')
on conflict (key) do nothing;

-- Row Level Security: open policies for the anon role ----------
-- (see security note at the top — deliberate for this link-only app)
alter table public.colleagues enable row level security;
alter table public.incentives enable row level security;
alter table public.sales      enable row level security;
alter table public.settings   enable row level security;

drop policy if exists "anon full access" on public.colleagues;
drop policy if exists "anon full access" on public.incentives;
drop policy if exists "anon full access" on public.sales;
drop policy if exists "anon full access" on public.settings;

create policy "anon full access" on public.colleagues
  for all to anon using (true) with check (true);
create policy "anon full access" on public.incentives
  for all to anon using (true) with check (true);
create policy "anon full access" on public.sales
  for all to anon using (true) with check (true);
create policy "anon full access" on public.settings
  for all to anon using (true) with check (true);
