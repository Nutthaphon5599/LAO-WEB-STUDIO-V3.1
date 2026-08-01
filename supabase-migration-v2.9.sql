-- Lao Web Studio V2.9: Calendar + Owner role permissions
alter table public.employees add column if not exists user_id uuid references auth.users(id) on delete set null;
create unique index if not exists employees_user_id_uidx on public.employees(user_id) where user_id is not null;

create table if not exists public.role_permissions(
  id uuid primary key default gen_random_uuid(),
  role text not null check(role in ('owner','manager','staff')),
  module text not null check(module in ('dashboard','customers','quotations','appointments','team','pricing','portfolio','settings')),
  can_view boolean not null default false,
  can_create boolean not null default false,
  can_update boolean not null default false,
  can_delete boolean not null default false,
  updated_at timestamptz not null default now(),
  unique(role,module)
);
insert into public.role_permissions(role,module,can_view,can_create,can_update,can_delete)
select r,m,true,(r<>'staff'),(r<>'staff'),false
from unnest(array['manager','staff']) r cross join unnest(array['dashboard','customers','quotations','appointments','team','pricing','portfolio','settings']) m
on conflict(role,module) do nothing;
update public.role_permissions set can_view=false where role='staff' and module in ('team','pricing','settings');

alter table public.role_permissions enable row level security;
drop policy if exists "Authenticated read role permissions" on public.role_permissions;
create policy "Authenticated read role permissions" on public.role_permissions for select to authenticated using(true);
drop policy if exists "Authenticated manage role permissions" on public.role_permissions;
create policy "Authenticated manage role permissions" on public.role_permissions for all to authenticated using(true) with check(true);

-- Existing projects remain compatible. This migration does not remove any data.
select 'V2.9 migration completed' as result;
