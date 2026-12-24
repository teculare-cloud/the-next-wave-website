-- Run this in Supabase SQL Editor.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  full_name text not null default '',
  creative_id text unique,
  category text not null default '',
  bio text default '',
  location text default '',
  portfolio_url text default '',
  is_approved boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
drop policy if exists "Approved profiles are public" on public.profiles;
create policy "Approved profiles are public" on public.profiles
 for select using (is_approved = true or auth.uid() = id);
drop policy if exists "Members can create own profile" on public.profiles;
create policy "Members can create own profile" on public.profiles
 for insert with check (auth.uid() = id);
drop policy if exists "Members can update own profile" on public.profiles;
create policy "Members can update own profile" on public.profiles
 for update using (auth.uid() = id) with check (auth.uid() = id);

-- Admin-only approvals should be performed from the Supabase dashboard initially.
-- Do NOT expose a service_role key in the website.
