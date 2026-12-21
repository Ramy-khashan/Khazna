-- Force upgrade: one row per platform build. Set enabled = false to block a build.
create table if not exists public.app_versions (
  platform   text        not null check (platform in ('android', 'ios')),
  version    integer     not null check (version > 0),
  enabled    boolean     not null default true,
  note       text,
  updated_at timestamptz not null default now(),
  primary key (platform, version)
);

alter table public.app_versions enable row level security;

-- Everyone (signed in or not) can read; nobody can write from the app.
-- Rows are managed from the Supabase dashboard / SQL editor only.
create policy "app_versions are readable by everyone"
  on public.app_versions for select
  to anon, authenticated
  using (true);

grant select on public.app_versions to anon, authenticated;

create or replace function public.app_versions_touch()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

create trigger app_versions_touch
  before update on public.app_versions
  for each row execute function public.app_versions_touch();

-- First release on both platforms.
insert into public.app_versions (platform, version, note) values
  ('android', 1, 'First release'),
  ('ios', 1, 'First release')
on conflict do nothing;

-- ── Admins: only these accounts can manage app_versions from the app ──────────
-- Not readable from the app at all (RLS on, no policies); the app only asks
-- is_app_admin(), so admin emails never ship inside the APK.
create table if not exists public.app_admins (
  email text primary key check (email = lower(email))
);

alter table public.app_admins enable row level security;
revoke all on public.app_admins from anon, authenticated;

insert into public.app_admins (email) values ('ramykhashan99@gmail.com')
on conflict do nothing;

-- The email comes from the JWT Supabase signs, so it can't be forged by the app.
create or replace function public.is_app_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.app_admins a
    where a.email = lower(coalesce(auth.jwt() ->> 'email', ''))
  );
$$;

revoke execute on function public.is_app_admin() from public, anon;
grant execute on function public.is_app_admin() to authenticated;

create policy "admins can add app_versions"
  on public.app_versions for insert
  to authenticated
  with check (public.is_app_admin());

create policy "admins can update app_versions"
  on public.app_versions for update
  to authenticated
  using (public.is_app_admin())
  with check (public.is_app_admin());

create policy "admins can delete app_versions"
  on public.app_versions for delete
  to authenticated
  using (public.is_app_admin());

grant insert, update, delete on public.app_versions to authenticated;
