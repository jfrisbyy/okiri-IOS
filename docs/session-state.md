# Session state: how to resume if the session stops (updated 8 December 2026, night)

**Start with `docs/launch-handoff.md`** (the whole product, rules and wave briefs). This file exists so nothing in flight is lost if usage runs out or the container is reclaimed.
The repository is the only durable store; the scratchpad and running agents are not.

## Branches
- `main` = last VERIFIED state (Rork builds from it): 7da6a0a (wave 4 + today's fixes).
- `claude/okiri-ios-handoff-f2gnkx` = working branch. Commits titled "WIP checkpoint (unverified)"
  hold in-progress wave work saved so it survives a stop; they are NOT verified and must not be
  fast-forwarded to `main` until the wave's verifier passes.

## In flight at the last checkpoint
- **Wave 5** (workflow run `wf_096bc3d6-688`, script under the session's workflows/scripts): eight
  packages (first open + sign-up, card overhaul + headline sandwich, reverse videos + cognates,
  source pages, store mode + remote config, TTS routing, news quality + content seeding, privacy
  follow-ups), then a verifier. Migrations reserved: 0029–0035. If the run died: resume it with
  `resumeFromRunId`; finished packages replay from cache. If the run is gone, the WIP checkpoint
  has the files: run the verifier step alone (its prompt is in the script).
- **Editor pass** on the three video scripts (quatre-vingts, Corbeau et Renard, Haiti part 1): if
  lost, re-run per `.claude/skills/social-engine/SKILL.md` "Editor pass".
- **Content plan synthesis**: `docs/content-sources/by-language/README.md` and
  `backend/seed/content_seeds/*.json` from the five committed surveys.
- **Pricing, family, classroom and content-cost study**: `docs/pricing-family-classroom.md`.

## Live jobs to clean up (Supabase cron)
- `captions-backfill-once` (`*/2 0-1 * * *`): remove after the 9 Dec 02:00 UTC run
  (`select cron.unschedule('captions-backfill-once')`).
- `lesson-starter-fr-tonight` (`*/20 19-23 * * *`): remove after 9 Dec 00:00 UTC.
- Reminders scheduled for 02:15 and 02:20 UTC on 9 Dec do both checks.

## After wave 5 verifies
Commit, push, fast-forward `main`, deploy migrations 0029–0035 + changed functions (bundles via
esbuild, byte-exact 15k chunks, one or two functions per deploy agent), run the post-deploy steps
the verifier lists, update `docs/deploy-2026-12-08.md` and `docs/beta-plan.md`, tell the owner to
rebuild. Then task #43 (vet content, not source lists).

## Wave 5 deploy status (8 Dec, ~23:30 UTC) — PARTIAL, resume here
- `main` = a481fea (wave 5, verified). Migrations **0029–0033 applied live**. **0034 and 0035 NOT applied** (apply only after news_quality and feed are deployed).
- Functions deployed with wave 5 code: remote-config (new), consent, entitlements, ai-report, delete-install-data, delete-account, news-proxy.
- **Still to deploy** (two container restarts killed the deploy agents; discover_agent v10 and follows v9 did land): feed, enrich, lessons, pack_pregen (new), source (new), lesson_starter, news_ingest, level_versions, news_quality (new), reverse (new), rewrite, ingest, captions, lexicon (verify_jwt true), events, refresh, search, originals, llm-proxy, tts-proxy, stt-proxy, transcript-proxy, web-search, youtube-proxy, speak-route, speak-transcribe.
- Rebuild bundles (scratchpad may be gone): the esbuild + 15k-chunk recipe in `docs/launch-handoff.md` §8; deploy one or two functions per agent; then 0034, 0035; then the post-deploy runs in `docs/wave5-verifier.md`.
- Live is consistent meanwhile: old function versions + additive migrations. The new app build degrades gracefully until feed/events are deployed.
- **Some deploy agents survived the restarts and are still landing functions** (seen: level_versions v9, reverse v1, ingest v11, follows v9, discover_agent v10). The list above is out of date: before resuming, run `list_edge_functions` and redeploy only functions whose `updated_at` is before 1796772000000 (8 Dec ~23:00 UTC), plus any wave-5 new function that's missing (pack_pregen, source, news_quality).
