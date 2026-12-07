-- 0004_measurement_events.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply after 0003.
--
-- Why: owner decision (7 December 2026): measurement is built out fully and
-- stored on the same Supabase (no new vendor), with a dashboard for
-- first-session completion, day-1 and day-7 return, cards per session, and
-- learning-card engagement.
--
-- One append-only table. The app sends batches to the `events` Edge Function,
-- which validates them (names from a catalogue, sizes, timestamps) and takes the
-- user id from the verified session — never from the body. Anonymous installs
-- (before sign-in) are identified by a random install id the app generates.
-- Direct inserts through the REST API are also allowed by RLS (own rows only);
-- the CHECK constraints below hold the same basic limits for that path.
--
-- The dashboard is a set of views (security_invoker, not exposed to clients),
-- readable in the SQL editor or any BI tool on the service connection.
-- Days are UTC days of the CLIENT timestamp.

begin;

create table if not exists public.events (
  id           bigint generated always as identity primary key,
  user_id      uuid references auth.users (id) on delete set null,
  install_id   uuid not null,
  session_id   text not null check (session_id ~ '^[A-Za-z0-9_-]{8,64}$'),
  event_name   text not null check (event_name ~ '^[a-z][a-z0-9_]{1,63}$'),
  properties   jsonb not null default '{}'::jsonb
               check (jsonb_typeof(properties) = 'object' and pg_column_size(properties) <= 8192),
  client_ts    timestamptz not null,
  received_at  timestamptz not null default now(),
  app_version  text check (app_version is null or length(app_version) <= 32),
  platform     text check (platform is null or length(platform) <= 32)
);

-- Dashboard access paths.
create index if not exists events_name_time_idx    on public.events (event_name, client_ts);
create index if not exists events_install_time_idx on public.events (install_id, client_ts);
create index if not exists events_user_time_idx    on public.events (user_id, client_ts) where user_id is not null;
create index if not exists events_session_idx      on public.events (session_id);
-- Cheap time-range scans and retention jobs on a large append-only table.
create index if not exists events_received_brin    on public.events using brin (received_at);

alter table public.events enable row level security;

revoke all on public.events from anon, authenticated;
grant insert on public.events to anon, authenticated;

drop policy if exists "Signed-in clients insert their own events" on public.events;
create policy "Signed-in clients insert their own events"
  on public.events
  for insert
  to authenticated
  with check (user_id = (select auth.uid()));

drop policy if exists "Anonymous installs insert events without a user" on public.events;
create policy "Anonymous installs insert events without a user"
  on public.events
  for insert
  to anon
  with check (user_id is null);

-- No select/update/delete policy: clients never read or change events.

-- ---------------------------------------------------------------------------
-- Dashboard views.

-- Each install's first day and the days it was active.
create or replace view public.measurement_install_days
with (security_invoker = true) as
select install_id,
       (client_ts at time zone 'UTC')::date as day
from public.events
group by install_id, (client_ts at time zone 'UTC')::date;

create or replace view public.measurement_install_cohorts
with (security_invoker = true) as
select install_id, min(day) as cohort_day
from public.measurement_install_days
group by install_id;

-- First-session completion: of the installs that started a first session on a
-- day, how many completed it (any time).
create or replace view public.measurement_first_session_completion
with (security_invoker = true) as
with started as (
  select install_id, min((client_ts at time zone 'UTC')::date) as day
  from public.events where event_name = 'first_session_start' group by install_id
),
completed as (
  select distinct install_id from public.events where event_name = 'first_session_complete'
)
select s.day,
       count(*)                                   as installs_started,
       count(c.install_id)                        as installs_completed,
       round(count(c.install_id)::numeric / nullif(count(*), 0), 3) as completion_rate
from started s
left join completed c using (install_id)
group by s.day
order by s.day desc;

-- Day-1 and day-7 return: active exactly 1 / 7 days after the cohort day.
-- (A cohort's d7 is meaningful only once cohort_day + 7 has passed.)
create or replace view public.measurement_retention
with (security_invoker = true) as
select c.cohort_day,
       count(*) as installs,
       count(*) filter (where exists (select 1 from public.measurement_install_days d
                                      where d.install_id = c.install_id and d.day = c.cohort_day + 1)) as returned_d1,
       count(*) filter (where exists (select 1 from public.measurement_install_days d
                                      where d.install_id = c.install_id and d.day = c.cohort_day + 7)) as returned_d7,
       round(count(*) filter (where exists (select 1 from public.measurement_install_days d
                                            where d.install_id = c.install_id and d.day = c.cohort_day + 1))::numeric
             / nullif(count(*), 0), 3) as d1_rate,
       round(count(*) filter (where exists (select 1 from public.measurement_install_days d
                                            where d.install_id = c.install_id and d.day = c.cohort_day + 7))::numeric
             / nullif(count(*), 0), 3) as d7_rate
from public.measurement_install_cohorts c
group by c.cohort_day
order by c.cohort_day desc;

-- Cards per session: feed cards viewed per session that viewed any, by day.
create or replace view public.measurement_cards_per_session
with (security_invoker = true) as
with per_session as (
  select session_id,
         min((client_ts at time zone 'UTC')::date) as day,
         count(*) as cards
  from public.events
  where event_name = 'feed_card_view'
  group by session_id
)
select day,
       count(*)                                              as sessions,
       round(avg(cards), 2)                                  as avg_cards,
       percentile_cont(0.5) within group (order by cards)    as median_cards
from per_session
group by day
order by day desc;

-- Learning-card engagement: views and answers of learning cards by kind
-- (properties.kind: quickCheck, microLesson, speakPrompt, …).
create or replace view public.measurement_learning_card_engagement
with (security_invoker = true) as
select (client_ts at time zone 'UTC')::date as day,
       coalesce(properties ->> 'kind', 'unknown') as card_kind,
       count(*) filter (where event_name = 'learning_card_view')   as views,
       count(*) filter (where event_name = 'learning_card_answer') as answers,
       count(*) filter (where event_name = 'learning_card_answer' and (properties ->> 'correct') = 'true') as correct,
       round(count(*) filter (where event_name = 'learning_card_answer')::numeric
             / nullif(count(*) filter (where event_name = 'learning_card_view'), 0), 3) as answer_rate
from public.events
where event_name in ('learning_card_view', 'learning_card_answer')
group by 1, 2
order by 1 desc, 2;

revoke all on public.measurement_install_days, public.measurement_install_cohorts,
              public.measurement_first_session_completion, public.measurement_retention,
              public.measurement_cards_per_session, public.measurement_learning_card_engagement
  from anon, authenticated;

commit;

-- Verification (run manually):
--   set role anon;
--   insert into public.events (install_id, session_id, event_name, client_ts)
--     values (gen_random_uuid(), 'session-test-1', 'app_open', now());   -- ok
--   select * from public.events;                                          -- ERROR: permission denied
--   select * from public.measurement_retention;                           -- ERROR: permission denied
--   reset role;
--   delete from public.events where session_id = 'session-test-1';
