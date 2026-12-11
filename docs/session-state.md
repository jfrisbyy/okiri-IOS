# Okiri session state · 10 December 2026

Read [the launch handoff](launch-handoff.md) for product decisions, [the 24-hour plan](plan-24h.md) and
[its status board](plan-24h-status.md) for the push of 9–10 December, [the roadmap](roadmap-full.md) for what
comes after it, and [the deploy record](deploy-2026-12-08.md) for production.

## Update on 11 December, 10:40 UTC (session F1d, the integrator after F1c)

The four bugs the owner found on a phone as a guest are on `main`, from `claude/p24-feed-bugs` (session F13b).
Details and run links are in the "Session F1d" section of [the status board](plan-24h-status.md).

1. **Bug 2** (@ `f59be96`): the store layout only when the server's store mode is on; an App Store build no longer
   forces it.
2. **Bugs 1 and 4** (@ `ef3063d`): the post that plays is the post on screen (frozen video with audio), and the
   feed stays where a flick leaves it (scrolling back up).
3. **Bug 3** (@ `ef3063d`): a guest is shown scene and Say-it cards; their actions ask to sign in.

Checks that stand for this `main` (code tree `b1e2de6`): macOS build gate green (all three builds), Linux harness
2093 tests in 182 suites passed with 1 known issue (the feed-surfacing goldens), the five lints, fixtures,
registries. Simulator: speech green, home-and-playback green (12 UI tests of 12, the six guest home tests among
them); native-kit screenshots green as a guest. No backend file changed, so the backend checks are as F1c left
them. **Nothing has run on a phone**: bug 1 itself and bug 3's four sign-in-on-tap flows need the owner's phone.

**Production is unchanged: nothing was deployed.** The deploy steward's list below (F1c) stands.

## Update on 11 December, later (session F1c, the integrator after F1b)

Engine v3 is on `main`, landed in this order. Details, run links and the deploy steward's list are in the "Session
F1c" section of [the status board](plan-24h-status.md).

1. **Engine v3 backend** (`claude/p24-engine-v3-backend` @ `ef6d0e5`): content-derived item priors (migration
   0072), the server half of decision logging (migration 0071, the events catalogue, the `feed` serve log,
   de-identified training rows), the golden set of 100 French pool items and the topic tagger in `enrich`.
2. **Engine v3 device, items 3 and 4** (`claude/p24-engine-v3-device` @ `896539b`): the level check (D1) and the
   per-learner calibration of P(complete).
3. **Engine v3 device, items 1, 5, 6 and 7** (@ `cb9f9a7`): the decision log's device half with the slot's draw,
   exploration by posterior, three-seed feed goldens, the three dead signals (a "How was the level?" row in the
   details sheet, the line replay).

Checks that stand for this `main` (code tree `dc698aa`): macOS build gate green (all three builds), Linux harness
2063 tests in 178 suites passed with 1 known issue (the feed-surfacing goldens), `deno task test` 1030/0, Node shim
1029/0, `deno task check` clean, 37 pg-checks on Postgres 17, the five lints, fixtures, registries. Simulator:
speech green; home-and-playback fails one test, the Reader phrase drag, now in every run. Nothing has run on a phone.

**Production is unchanged: nothing was deployed.** Before any build of this `main` reaches a device, deploy
`events` from it: the app now sends `decisionId` on its feed events, and an older `events` refuses those events.
The full set is 0071, 0072, then `events`, `feed`, `enrich`, `refresh`, `ingest`, `search`. Kids (0044, 0045, the
`kids` function) stays undeployed until K1; `hq-alerts` and 0081 wait for the owner-held 0080.

Open for the owner: the taste-lift golden reads 1.72 against a bar of 2 since the slot's draw landed (E2 could not
tell a small cost from noise; the switch is `Tuning.feedChoiceSampled`); the level check is on and changes
lessons; the topic tagger's accuracy has never been measured against a real model.

## Update on 11 December (session F1b, the integrator after session 1)

Two handovers that arrived after last call are on `main`, landed in this order. Details, run links and the deploy
steward's list are in the "Session F1b" section of [the status board](plan-24h-status.md).

1. **Okiri HQ v1.1** (`claude/p24-hq` @ `f99b4f1`): provider watch alerts, the pipeline table, rollouts on the
   remote-config wire and in the app, approvals, the `hq-alerts` function, migration 0081. Three fixes were needed
   on landing: `hq-alerts` registered in the function registries, the HQ v1 pg-check's switch count, and a test
   actor whose protocol conformance moved to an extension (the macOS gate refused it after the merge).
2. **Okiri Kids v1 part 3** (`claude/p24-kids` @ `6880322`): parent sign-in, pairing, family sync, weekly packs,
   the kids judge, guided talk, migration 0045. **Code only: migrations 0044 and 0045 and the `kids` function stay
   undeployed until the owner decides where children's data lives (K1).**

Checks that stand for this `main`: macOS build gate green (all three builds), Linux harness 2031 tests in 174
suites passed with the same 3 known issues, Kids harness 155/155 (also green on a simulator), `deno task test`
985/0, Node shim 984/0, `deno task check` clean, 35 pg-checks, the five lints, fixtures, registries, web 14/14, HQ
smoke 17/17. Nothing has run on a phone.

Production is unchanged by this: nothing was deployed. On `main` and not deployed: `events` (engine phase B
batches 2 and 3, as before); HQ v1.1's `remote-config` change, the new `hq-alerts` function and 0081, which needs
the owner-held 0080 first; all of Kids. The sections below are session 1's and are otherwise still current; where
they say HQ v1.1 and the Kids weekly packs are not on `main`, this update replaces them.

## Resume here (written by session 1, the integrator, at 13:00 UTC on 10 December; the push is over)

**`main` is the tip of `claude/p24-integrate`.** Its code is the tree of `1c39211`; every commit after that is docs
only. Session 1 was the only session meant to write `main`: fast-forward only, from `claude/p24-integrate`, after the
checks below. One other session (F3, native UI) pushed to `main` directly twice on 9 December; its status section
says the owner asked for it.

What `main` holds, in landing order (details and commit ids: the status board):

1. The native hub (native-ui, live-class-projector, classroom-social), s00, s09, content-intake, the handoff docs.
2. Backend B1 and B2 (reliability layer, migration 0037) and Okiri HQ v1 (0080).
3. Engine phase A (evaluation harness), lessons (prompt v2, tagging audit, difficulty v2, writer replay and the
   prepared, unexecuted French import), Okiri Kids v1 (0044), languages A and B (44 curricula, the acceptance suite).
4. R6: the salvage pack, the s05 script line, the s02 feed line.
5. Store phases A and B, engine phase B batches 1 to 3 (migrations 0069, 0070), the roadmap.
6. The native kit (slices 1 and 2 and two later handovers, through `claude/p24-native-ui` @ `1dfa50d`).
7. The Codex integration session's branch (Codex packages C1–C4 and C6–C8 with their app wiring), the Codex QA
   reports, and the engine v3 study.
8. The deploy steward's record for `b43f31d` (docs only).

How it was checked (on `1c39211`; nothing but docs has changed since):

- macOS build gate (`.github/workflows/apple-build-gate.yml`): `xcodebuild build-for-testing` green for Okiri,
  Okiri with `OKIRI_SCHOOL_WORKSPACES`, and Okiri Kids. It compiles; it runs no tests.
- Linux harness: 2013 tests in 173 suites passed, 3 known issues (two open engine goldens and the engine v3 study's
  launch goldens). A full run takes about 37 minutes.
- Backend: `deno task test` 924/0, Node shim 923/0, `deno task check` clean, 35 pg-checks, lints, fixture and
  registry checks, Kids harness 139/139, web 12/12, HQ smoke.
- Simulator tests (`native-ui-candidate.yml`, runs on pushes to `main` that touch `ios/`): the speech group is
  green. In the home-and-playback group two tests fail in about half the runs: `ReaderSelectionUITests` phrase drag
  (likely the on-device translation fallback raising Apple's download popover over the word sheet; not proven) and
  `NativeClipPlayerUITests.testLocalClipWindowCaptionAndPause` (not investigated).
- **Nothing has run on a phone.**

Production (from [the deploy record](deploy-2026-12-08.md)): the backend is at `b43f31d`, with migrations 0069 and
0070 applied. Engine phase B batches 2 and 3 changed `events` (official, discover and reverse sources) and are not
deployed: deploy `events` before an iOS build of this `main` ships.

Not on `main`, and why:

- Session 4's `typed-search` fix (`claude/p24-backend` @ `11c5a1e`): bounced. It fails a Deno-only test and makes a
  signed-out catalogue search return 401. `typed-search` and migration 0036 are not deployed. The same branch holds
  the record of the R6 deploy from `14d5604`.
- Okiri HQ v1.1 (`claude/p24-hq` @ `8f4665f`, migration 0081): four commits arrived in the last 15 minutes before
  last call, with no handover line. It changes the app's remote-config read, so it needs the Linux harness and the
  macOS gate. Not checked.
- Okiri Kids weekly packs (`claude/p24-kids` @ `63dcc7c`, migration 0045): one commit at 12:51 UTC, no handover line.
  Not checked.
- `claude/p24-native-ui` after `1dfa50d` (comparison boards and a fixture-feed change): not handed over.

Held, on the tree but not to be deployed or switched on without the owner: Kids `0044_kids_family.sql` and the
`kids` function; the school migrations 0048–0068 and their functions (the school stack is dark, and two learner
columns have no deletion path yet: `user_data_registry_test.ts`, SCH-1); the offline French lesson import
(`backend/tools/lesson_import`, decision O-LES1); every language except French (all gated); store mode (off).

## Branches after the push

Superseded: their content is on `main` through another branch. Kept, not deleted.

| Branch | Where its content went |
|---|---|
| `codex/okiri-20261208/s01`, `s03`, `s04`, `s06`, `s07`, `s12` | squashed into the native hub (`codex/okiri-20261209/native-ui`) |
| `codex/okiri-20261208/s10`, `s11`, `codex/okiri-20261209/school-services` | inside the hub |
| `codex/okiri-20261209/native-ui`, `live-class-projector`, `classroom-social` | merged (the hub) |
| `codex/okiri-20261208/s00`, `s09`, `codex/okiri-20261209/content-intake` | merged (batch 0) |
| `codex/okiri-20261208/s08` | family and Kids half taken by path (`claude/p24-salvage-hub`, Kids) |
| `codex/okiri-20261208/s02`, `codex/okiri-20261209/adaptive-material`, `learning-loop` | merged through `claude/p24-feed-line` (learning-loop: its own changes only) |
| `codex/okiri-20261209/beginner-feed` | research and diagnostics only; its scorer hooks were not taken |
| `codex/okiri-20261208/s05`, `codex/okiri-20261209/script-teaching`, `script-language-runtime` | merged through `claude/p24-script-line` |
| `codex/okiri-20261209/continuous-placement` | `95bcbe0` taken through `claude/p24-salvage-hub` |
| `claude/p24-salvage` | replaced by `claude/p24-salvage-hub` (session 3's own note) |
| `codex/p24-*` | not merged directly; the parts the Codex integration session vetted came through `claude/p24-codex-integration` |

Not merged, on purpose: `codex/okiri-20261209/voice-provider` (parked: Deepgram is an undisclosed vendor) and
`codex/okiri-website-redesign` (held: unreviewed copy). Not handed over and not checked by session 1:
`claude/p24-script-runtime-fixes` and `claude/p24-script-teaching-fixes` (session 3's working branches; whether the
script line contains all of them was not verified).

## Next checks

1. Put a build of `main` on a phone. No commit of this push has run on a device.
2. Give the two intermittent simulator tests an owner (see above), and the slow-drag feed behaviour session F3
   could not explain (`NativeHomeUITests.testGuestSlowDragAndSwipe`; a DEBUG trail `-okiri-feed-debug` is in; it
   passed in the last three runs).
3. Deploy session: deploy `events` from `main` (engine phase B batches 2 and 3). No new migration.
4. Land HQ v1.1 and the Kids weekly packs once their sessions hand them over: merge, `checks`, the Linux harness
   for HQ (it touches the app), the macOS gate, then fast-forward.
5. Session 4: re-hand over `typed-search` (keep guests served under a per-install and per-IP limit, or get the
   owner's decision that guests lose catalogue search).
6. Owner decisions the push left open: whether direct pushes to `main` by other sessions continue; whether the
   Codex integration route was intended; O-LES1 (French lesson import); K1 (where a child's data lives) before any
   Kids deploy; S1–S3 before any school deploy; the `gl` and `af` speech routes (not applied: no worker test).

## State on 8 December (before the push)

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
