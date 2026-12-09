# 24-hour push: status (session 4, backend, `claude/p24-backend`)

Times UTC. Newest last.

- 2026-12-09 — **Batch B1 ready to land** (commit "Backend small fixes: Deno check, pinned Deno, smoke, fr lexiconVersion"):
  - `deno task check` green on Deno 2.5.6 and 2.9.9 (three `as BufferSource` casts; no logic change). Deno pinned in `backend/supabase/functions/.dvmrc` (2.5.6).
  - `backend-tests.yml`: runs on `main` and `claude/p24-*` too; adds the smoke script and a Deno job (`deno task check` + `deno task test`) using the pinned version.
  - `smoke.mjs`: the ingest allowance is computed from config, not the stale literal; the functions path is relative (it was `/home/user/...`).
  - `CONFIG.languages.fr.lexiconVersion: 1` (matches the live `languages.lexicon_version = 1`). Tests adjusted.
  - Checks: Node shim 652/652, `deno task test` 652/652, `deno task check` OK, smoke OK.
  - No hot files touched. Deploy after landing: `lexicon`, `enrich`, `feed`, `level_versions`, `rewrite`, `lessons`, `pack_pregen`, `lesson_starter` (they import config.ts).
