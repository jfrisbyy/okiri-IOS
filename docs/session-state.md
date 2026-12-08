# Okiri session state · 8 December 2026

Read [the launch handoff](launch-handoff.md) for product decisions, [the verifier](wave5-verifier.md) for the release checks, and [the deploy record](deploy-2026-12-08.md) for production details.

## Resume here

The verified Wave 5 baseline is `a481fea`. Rork subsequently fixed the ElevenLabs build on `main` at `28268f7`. This working branch incorporates that build fix and the deployment notes through `7c1dfd6`. Use the current Git refs and Supabase migration history when resuming.

- All 35 Wave 5 Edge Functions were active in the Okiri production project. Confirmed the final four individually (feed v12, enrich v11, lessons v11, source v2). The three legacy conversation/token functions were outside the rollout.
- Migrations 0029 through 0035 are recorded live. Both news-quality scheduling and all four retention schedules are active. The owner explicitly approved 0035. The data-coverage check returned zero uncovered entries.
- The first news-quality run completed: 59 classified, 20 passed, 11 gentle, 18 ready headline lines, 11 line-generation failures. A French A2 candidate query returned 4 distinct French-country/international news candidates. The A1 discover query returned 9 candidates.
- Guest HTTP smoke checks passed for a French v2 first-open feed (20 cards), the official source page, remote configuration and speech routing. The remote config returned store mode off and honest player identity. Release-build behavior and playback on hardware still need verification.
- The caption change in this branch withholds a transcript when the permission check fails or returns a non-boolean result. Both endpoint paths have regression coverage. The full repository Node backend test shim passed 647 tests.

## Next checks

1. Check the deploy record for the caption endpoint versions. Exercise signed-in TTS and a guest-to-account merge on a test device. Confirm third-party YouTube uses the release player and owned content keeps its learning features.
2. Load the pinned French Lexique 4.15 archive via `backend/tools/lexicon/seed_lexicon.sh fr` and generate starter packs. Production had zero French lemmas at this check. Check reverse-subtitle coverage, the empty story catalogue, caption backfill and headline-line failures.
3. Follow up the one-off `captions-backfill-once` and `lesson-starter-fr-tonight` jobs at their documented cutoffs. Then check the first scheduled retention runs. No recurring Claude session is assumed to be active.
4. Resume Wave 6 in the launch handoff. Full launch scope includes both apps, 44 languages, the teacher, parent and owner dashboards. The December 18 submission target still needs an actual iOS build and device verification.
