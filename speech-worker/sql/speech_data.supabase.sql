-- speech_data.supabase.sql
--
-- FOR REVIEW ONLY — not applied by any automation, and not numbered as a
-- migration on purpose. When approved, copy it into backend/migrations with
-- the next free number.
--
-- Why: owner decision (8 December 2026) — Lingala builds on Meta MMS while
-- pre-commercial, and "the lasting asset is the data, not the MMS weights".
-- Every clip's audio, captions and corrections are kept with provenance so a
-- commercially licensed model (XLS-R / w2v-BERT / Whisper fine-tune) can be
-- trained on the same data later.
--
-- Same tables as the worker's local SQLite store (okiri_speech/store.py), in
-- their own schema. Audio lives in a private Storage bucket `speech-audio`,
-- content-addressed (sha256). Only the service role (the speech worker and
-- Edge Functions) reads or writes; no client policies are granted. Learners
-- reach their own clips through Edge Functions, which check the session.

begin;

create schema if not exists speech;

create table if not exists speech.clips (
  id             uuid primary key default gen_random_uuid(),
  lang           text not null check (lang ~ '^[a-z]{2,3}$'),
  audio_sha256   text not null check (audio_sha256 ~ '^[0-9a-f]{64}$'),
  audio_format   text not null default 'wav' check (audio_format ~ '^[a-z0-9]{2,5}$'),
  duration_s     real not null check (duration_s >= 0 and duration_s <= 10800),
  sample_rate    integer not null check (sample_rate between 8000 and 48000),
  source_kind    text not null check (source_kind in
                   ('learner_speech','feed_clip','recorded_prompt','public_dataset','synthetic')),
  source_ref     text check (length(source_ref) <= 512),     -- URL / video id / dataset id
  licence        text not null check (length(licence) between 1 and 128),
  consent_scope  text not null check (consent_scope in ('training','service_only','none')),
  -- the learner, when the clip is theirs; used for deletion requests only,
  -- never exported. speaker_ref is the pseudonymous id used for splits.
  user_id        uuid references auth.users (id) on delete set null,
  speaker_ref    text check (length(speaker_ref) <= 128),
  split          text not null check (split in ('train','heldout')),
  meta           jsonb not null default '{}'::jsonb
                 check (jsonb_typeof(meta) = 'object' and pg_column_size(meta) <= 8192),
  created_at     timestamptz not null default now(),
  deleted_at     timestamptz
);
create index if not exists clips_lang_split on speech.clips (lang, split) where deleted_at is null;
create index if not exists clips_user on speech.clips (user_id) where user_id is not null;

create table if not exists speech.captions (
  id             uuid primary key default gen_random_uuid(),
  clip_id        uuid not null references speech.clips (id) on delete cascade,
  version        integer not null check (version >= 1),
  kind           text not null check (kind in ('asr','asr+llm','human','imported')),
  model          text,                 -- e.g. 'facebook/mms-1b-all:lin'
  model_licence  text,                 -- e.g. 'CC-BY-NC-4.0'
  text           text not null,
  heard_text     text not null,        -- the recogniser's own words, corrections undone
  segments       jsonb not null,       -- words with source heard|corrected, corrections
  created_at     timestamptz not null default now(),
  unique (clip_id, version)
);

create table if not exists speech.corrections (
  id              uuid primary key default gen_random_uuid(),
  clip_id         uuid not null references speech.clips (id) on delete cascade,
  caption_id      uuid not null references speech.captions (id) on delete cascade,
  start_s         real not null check (start_s >= 0),
  end_s           real not null,
  heard_text      text not null check (length(heard_text) <= 2000),
  corrected_text  text not null check (length(corrected_text) <= 2000),
  corrector_kind  text not null check (corrector_kind in ('llm','learner','native_reviewer','owner')),
  corrector_ref   text check (length(corrector_ref) <= 128),
  status          text not null default 'proposed' check (status in ('proposed','accepted','rejected')),
  created_at      timestamptz not null default now(),
  reviewed_at     timestamptz,
  check (end_s >= start_s),
  -- an LLM correction is only ever accepted by a person (review sets reviewed_at)
  check (corrector_kind <> 'llm' or status = 'proposed' or reviewed_at is not null)
);
create index if not exists corrections_clip on speech.corrections (clip_id);

create table if not exists speech.provenance_events (
  id        bigint generated always as identity primary key,
  clip_id   uuid not null,
  event     text not null check (event in ('created','captioned','corrected','correction_reviewed',
                                            'consent_changed','exported','deleted')),
  detail    jsonb not null default '{}'::jsonb,
  at        timestamptz not null default now()
);
create index if not exists provenance_clip on speech.provenance_events (clip_id, at);

create table if not exists speech.jobs (
  id          uuid primary key default gen_random_uuid(),
  kind        text not null,
  status      text not null check (status in ('queued','running','done','failed')),
  lang        text,
  input       jsonb not null default '{}'::jsonb,
  result      jsonb,
  error       text,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

-- Training export: consented, not deleted. Quality filtering (human or
-- reviewed transcripts) is done by the exporter, as in store.py.
create or replace view speech.training_clips
  with (security_invoker = true) as
  select c.* from speech.clips c
  where c.consent_scope = 'training' and c.deleted_at is null;

-- Service role only. RLS on, no policies: anon/authenticated get nothing.
alter table speech.clips enable row level security;
alter table speech.captions enable row level security;
alter table speech.corrections enable row level security;
alter table speech.provenance_events enable row level security;
-- Privacy (additive): a finished job's result is nulled when first delivered
-- (delivered_at), and every job row is deleted 24 hours after created_at
-- (store.job_retention_hours; Store.prune_jobs does both locally).
alter table speech.jobs add column if not exists delivered_at timestamptz;
create index if not exists jobs_created on speech.jobs (created_at);

alter table speech.jobs enable row level security;
revoke all on schema speech from anon, authenticated;
revoke all on all tables in schema speech from anon, authenticated;

-- Storage: private bucket for audio (objects at <sha[0:2]>/<sha>.<fmt>).
insert into storage.buckets (id, name, public)
values ('speech-audio', 'speech-audio', false)
on conflict (id) do nothing;

commit;
