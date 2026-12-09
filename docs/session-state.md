# Okiri session state · 8 December 2026

Read [the launch handoff](launch-handoff.md) for product decisions, [the verifier](wave5-verifier.md) for the release checks, and [the deploy record](deploy-2026-12-08.md) for production details.

## Resume here

The verified Wave 5 baseline is `a481fea`. Rork subsequently fixed the ElevenLabs build on `main` at `28268f7`. This working branch incorporates that build fix and the deployment notes through `7c1dfd6`. Use the current Git refs and Supabase migration history when resuming.

- All 35 Wave 5 Edge Functions were active in the Okiri production project. Confirmed the final four individually (feed v12, enrich v11, lessons v11, source v2). The three legacy conversation/token functions were outside the rollout.
- Migrations 0029 through 0035 are recorded live. Both news-quality scheduling and all four retention schedules are active. The owner explicitly approved 0035. The data-coverage check returned zero uncovered entries.
- The first news-quality run completed: 59 classified, 20 passed, 11 gentle, 18 ready headline lines, 11 line-generation failures. A French A2 candidate query returned 4 distinct French-country/international news candidates. The A1 discover query returned 9 candidates.
- Guest HTTP smoke checks passed for a French v2 first-open feed (20 cards), the official source page, remote configuration and speech routing. The remote config returned store mode off and honest player identity. Release-build behavior and playback on hardware still need verification.
- Production captions v5 and transcript-proxy v11 withhold timed text when the permission check fails. A guest feed-video caption request returned 503 while the upstream transcript service was rate-limited. The iOS feed requests YouTube captions for optional clips when Okiri has no timed text. Clips that require timed text keep their existing eligibility rules.
- All nine published Discover originals have verified lead images. Twelve licensed photos across these articles were checked against their Wikimedia records and image responses. Production discover_agent v12 validates new Commons photos before saving them. The iOS feed, outlet article lists and article reader use bundled editorial artwork whenever a photo is missing or fails to load. Opening a source-list story now keeps its story ID when loading inline photos.
- The iOS feed gives the visible video card sole ownership of its player view and releases vertical swipes from its speed control. The article reader uses a native stationary long press for phrase selection and avoids invalidating the whole article on geometry changes.
- The backend suite passed all 648 tests in [GitHub Actions](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48194036191).

- The iPhone simulator built `9760349`, passed all 26 playback and caption policy tests, and passed the return-scroll UI regression on both a short news article and a long Discover piece. [Simulator run](https://github.com/jfrisbyy/okiri-IOS/actions/runs/48196734584). `main` was fast-forwarded to this tested commit. The next device check is a real YouTube feed card on an iPhone, including audio, visible motion, caption availability, and a swipe away.

## Next checks

1. Check the deploy record for the caption endpoint versions. Exercise signed-in TTS and a guest-to-account merge on a test device. Confirm third-party YouTube uses the release player and owned content keeps its learning features.
2. Load the pinned French Lexique 4.15 archive via `backend/tools/lexicon/seed_lexicon.sh fr` and generate starter packs. Production had zero French lemmas at this check. Check reverse-subtitle coverage, the empty story catalogue, caption backfill and headline-line failures.
3. Follow up the one-off `captions-backfill-once` and `lesson-starter-fr-tonight` jobs at their documented cutoffs. Then check the first scheduled retention runs. No recurring Claude session is assumed to be active.
4. Resume Wave 6 in the launch handoff. Full launch scope includes both apps, 44 languages, the teacher, parent and owner dashboards. The December 18 submission target still needs an actual iOS build and device verification.
