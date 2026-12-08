-- 0017 — speak-transcribe: chunked transcription during a speaking session (the `chunked` tier: Lingala, Haitian
-- Creole and Igbo until live hosting exists; docs/speaking-engine-design.md §11).
-- NOT applied by anyone but the owner. For review.
--
-- What is kept, and why: enough to make chunk re-sends idempotent (one worker job per (session, seq), the same bytes
-- answered as a duplicate, other bytes refused), to count the safety cap per SESSION rather than per chunk, and to say
-- which chunks never arrived after "done". No audio and no words are stored here: the worker holds a recording only
-- with the learner's training consent, and the transcript lives on the phone. Rows are worthless after the session's
-- TTL (CONFIG.speak.transcribe.sessionTtlSeconds, 1 hour) and may be pruned.
-- Needs only auth.users (and 0013's proxy_usage for the cap, through consume_proxy_allowance).

begin;

create table if not exists public.speak_transcribe_sessions (
  user_id     uuid not null references auth.users (id) on delete cascade,
  session_id  text not null check (session_id ~ '^[A-Za-z0-9-]{8,64}$'),
  language    text not null check (language ~ '^[a-z]{2,3}$'),
  consent     text not null check (consent in ('training', 'none')),
  opened_at   timestamptz not null default now(),
  last_seq    integer check (last_seq >= 0),
  primary key (user_id, session_id)
);

create table if not exists public.speak_transcribe_chunks (
  user_id     uuid not null,
  session_id  text not null,
  seq         integer not null check (seq >= 0),
  start_s     double precision not null check (start_s >= 0),
  end_s       double precision not null check (end_s > start_s),
  digest      text not null check (digest ~ '^[0-9a-f]{64}$'),
  job_id      text not null,
  received_at timestamptz not null default now(),
  primary key (user_id, session_id, seq),
  foreign key (user_id, session_id) references public.speak_transcribe_sessions (user_id, session_id) on delete cascade
);

alter table public.speak_transcribe_sessions enable row level security;
alter table public.speak_transcribe_chunks enable row level security;
revoke all on public.speak_transcribe_sessions from anon, authenticated;
revoke all on public.speak_transcribe_chunks from anon, authenticated;

-- Old sessions are worthless; called by the owner or a cron when wanted (chunks go with their session).
create or replace function public.prune_speak_transcribe(p_older_than interval default interval '1 day')
returns integer
language sql
set search_path = public
as $$
  with d as (delete from public.speak_transcribe_sessions where opened_at < now() - p_older_than returning 1)
  select count(*)::integer from d;
$$;

revoke execute on function public.prune_speak_transcribe(interval) from public, anon, authenticated;
grant execute on function public.prune_speak_transcribe(interval) to service_role;

commit;
