-- Lao Web Studio V2.8 Settings
create table if not exists public.app_settings (
  key text primary key,
  value jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.app_settings enable row level security;
drop policy if exists "Authenticated users can read settings" on public.app_settings;
create policy "Authenticated users can read settings" on public.app_settings for select to authenticated using (true);
drop policy if exists "Authenticated users can insert settings" on public.app_settings;
create policy "Authenticated users can insert settings" on public.app_settings for insert to authenticated with check (true);
drop policy if exists "Authenticated users can update settings" on public.app_settings;
create policy "Authenticated users can update settings" on public.app_settings for update to authenticated using (true) with check (true);
insert into public.app_settings(key,value) values ('admin','{}'::jsonb) on conflict (key) do nothing;
