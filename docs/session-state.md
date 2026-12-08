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
