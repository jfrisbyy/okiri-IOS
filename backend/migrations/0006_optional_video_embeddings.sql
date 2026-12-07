-- 0006_optional_video_embeddings.sql
--
-- OPTIONAL — FOR REVIEW ONLY. Nothing in the clip pool needs this yet; it is
-- here so semantic search / "more like this" can land without touching the pool
-- schema. Apply only when an embedding model is chosen (owner decision: which
-- model, and its cost per video). The dimension below must match that model.
--
-- A separate table (not a column on videos) keeps pgvector optional: videos
-- never depends on the extension, and dropping this table removes it cleanly.

begin;

create extension if not exists vector with schema extensions;

create table if not exists public.video_embeddings (
  video_id    text primary key references public.videos (id) on delete cascade,
  model       text not null,                       -- e.g. the embedding model's id
  input_kind  text not null check (input_kind in ('metadata', 'transcript_window')),
  embedding   extensions.vector(1536) not null,    -- CHANGE to the chosen model's dimension
  created_at  timestamptz not null default now()
);

create index if not exists video_embeddings_hnsw
  on public.video_embeddings using hnsw (embedding extensions.vector_cosine_ops);

alter table public.video_embeddings enable row level security;
revoke all on public.video_embeddings from anon, authenticated;

commit;
