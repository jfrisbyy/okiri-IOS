-- The Supabase Auth pieces 0080 (Okiri HQ) reads, for a plain local Postgres (test scaffolding only; never applied
-- to a project): auth.jwt() from the request.jwt.claims setting, as on Supabase, and the auth.users columns HQ counts.
create or replace function auth.jwt() returns jsonb language sql stable
  as $$ select coalesce(nullif(current_setting('request.jwt.claims', true), ''), '{}')::jsonb $$;
grant execute on function auth.jwt() to anon, authenticated, service_role;
alter table auth.users add column if not exists email text;
alter table auth.users add column if not exists created_at timestamptz default now();
alter table auth.users add column if not exists last_sign_in_at timestamptz;
alter table auth.users add column if not exists is_anonymous boolean default false;
-- auth.sessions as GoTrue keeps it (aal is an enum there; text here, compared as text in 0080).
create table if not exists auth.sessions (
  id uuid primary key,
  user_id uuid references auth.users (id) on delete cascade,
  factor_id uuid,
  aal text,
  not_after timestamptz,
  created_at timestamptz default now()
);
