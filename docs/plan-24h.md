# The 24-hour push: 9–10 Dec 2026

Built from the eight audit reports in `docs/audit-2026-12-09/*.md` (on the `claude/audit-*` branches). Every session reads **`docs/launch-handoff.md`** first, then this file. Times are UTC. The push starts when the owner approves.

## Revision 1: the owner's answers (9 Dec, ~16:50 UTC). This section overrides everything below it.

**Decided**
- **Expo keys:** the ones in `expo/` are old and unused; the live keys are only in Supabase. Not a blocker.
- **OpenRouter stays unfunded during this push.** Nothing in production generates. Sessions test lesson and engine quality **with Claude itself as the writer and judge**: the session's own subagents, given the exact production prompts. Caveat: production uses `openai/gpt-4o-mini`, so the writer model is a separate decision; it is recorded in the roadmap.
- **Merge all the Codex work.** The hub is the trunk. Superseded branches are dropped once their content is in.
- **Not doing:**
  - voice-provider / Deepgram (ElevenLabs stays);
  - the business side (the old session 8);
  - flipping store mode live: it stays off, and becomes a **switch in the owner dashboard (Okiri HQ)**;
  - stopping YouTube caption pulls: they continue.
- **Okiri Kids v1 is built now**, even if it slips past 18 Dec.
- **The top priorities are the engine and the learning material:**
  - the algorithm (ranking, surfacing, likes, dislikes, patterns, mastery and review);
  - lesson and micro-lesson generation;
  - mapping content to concepts correctly;
  - complete, reviewed concept maps and curricula for **all 44 languages**, so we can genuinely teach everything.
- **A complete roadmap for the whole remaining scope** (about 1,650–2,300 agent-hours), step by step to the finished product. A Fable 5.2 session at max effort writes it and reviews this plan.

**The session lineup (replaces §4's sessions 4–8; sessions 1–3 stay as written, except voice-provider is dropped)**

| # | Branch | Mission |
|---|---|---|
| 1 | `claude/p24-integrate` | Integrator A, the main keeper (§4). The only writer of main. Land order: session 4's fixes first, then the hub, salvage, s05 line, s02 line, then the others as they hand over. |
| 2 | `claude/p24-feed-line` | The s02 feed line (§4). |
| 3 | `claude/p24-script-line` | The s05 script line and the salvage pack (§4). No voice-provider. |
| 4 | `claude/p24-backend` | Backend plumbing and reliability: observability (R3), `fr lexiconVersion: 1`, the Deno type fixes, the smoke fix, and the reliability layer (standby keys, fallbacks, health smoke, alerts on 401/402 or reserves outrunning settles). Remove `tmp_lexicon_load` and the legacy functions once nothing calls them. Deploy verified main; **no generation runs** until the owner funds OpenRouter. **The lesson prompt and checker fix moves to session 6.** |
| 5 | `claude/p24-engine` | **Engine accuracy.** Audit and fix the algorithm end to end: candidate selection, ranking, preference and dislike learning, pattern detection, mastery and spaced review, what gets surfaced and when, and placement and level drift. Phase A (now): build an offline **simulation and evaluation harness** in new files (simulated learners with known profiles, golden expectations, metrics) and write the findings. Phase B (after "R6 landed"): fix the engine on the integrated main. Hot files are touched only in phase B. |
| 6 | `claude/p24-lessons` | **Lesson generation and content→concept mapping.** Fix the prompt/checker mismatch (R2). Make micro-lessons, word packs, comprehension and scene items correct. Audit and fix how videos, news and Discover are tagged to concepts and levels. Build a **golden set and Claude-as-writer/judge evaluation** for every lesson type, measure pass rates, and fix until each type passes reliably. Backend `_shared/lesson_*`, `lesson_prompts.ts`, `lesson_checks.ts`, the concept-tagging code and tests. Coordinate any `lessons/index.ts` edit with session 3. |
| 7 | `claude/p24-langs-a` | **Languages A: the Romance and Germanic/Nordic families** (the language lists in `docs/content-sources/by-language/romance.md` and `germanic-nordic.md`, plus en). Owns the **shared standard**: the per-language curriculum template, the concept-map completeness checklist against the A1–C2 taxonomy (`docs/curriculum-map.md`, `ConceptTaxonomy.swift`), and the readiness gate and acceptance suite. For each language: a complete concept map A1–C2 mapped to the shared taxonomy, plus language-specific concepts; the grammar and usage notes per concept; frequency vocabulary plans with a licensed source named and licence-checked; pronunciation and phoneme notes; and a two-independent-AI-reviewer pass with disagreements resolved and logged. Then wire the languages that pass into config behind the gate. |
| 8 | `claude/p24-langs-b` | **Languages B: Slavic/Greek/Turkish, Asian, African and Creole** (`slavic-greek-turkish.md`, `asian.md`, `african-creole.md`). The same deliverables, using session 7's template: pull it from session 7's branch once posted. Until then, inventory and draft. Also the script and writing-system layer: fonts, RTL, readings and romanisation, IME, and tone marking; as a spec plus gap list, with code where small. |
| 9 | `claude/p24-store` | App Store readiness, 18+ (§4 session 5), minus anything about store mode. |
| 10 | `claude/p24-kids` | Okiri Kids v1 (§4 session 6). |
| 11 | `claude/p24-hq` | **Okiri HQ v1, the owner dashboard** (launch-handoff §11). An owner-only web page under `web/hq/`, admin role plus MFA via Supabase Auth, showing: users, usage, LLM/TTS/Supadata spend, content per language, job health from `ingest_runs` and cron, function errors, and remote-config switches including the **store mode toggle** (written through an owner-only RPC that is audited). Read-only views plus that one audited write path. A migration only if needed, additive only. |
| 12 | `claude/p24-roadmap` (Fable 5.2, max effort) | **The full roadmap.** It reads everything: the handoff, every spec, all 8 audits, and this plan. It writes `docs/roadmap-full.md`: every remaining work item for the full scope (about 1,650–2,300 agent-hours), grouped into phases and waves with dependencies, hours, owner decisions, acceptance criteria and the parallel-session layout for each wave. It ends at the complete product (both apps, all 44 languages, dashboards, college, own voice pipeline, library, outreach). It also critiques this plan and lists what it would change. Docs only. |

**Hot files** (the §4 shared rules) apply to sessions 4–11 until "R6 landed". Sessions 5 and 6 have the most at stake. Session 5 works in new files until then. Session 6 works in backend `_shared/lesson_*`, which are not hot.

## 1. Where we are

### Production (Supabase `ubclvjqvddglcsvgxlaz`)
- Wave 5 is live: 35 functions, migrations 0029–0035. The French lexicon is loaded: 65,141 lemmas, 181,223 forms.
- Content: 188 ready French videos, with 3,808 waiting behind Supadata's 100-credit daily cap. 139 French level versions. 113 news items and 12 Discover items, all English source text.
- **Every LLM path has been down since 07:17 UTC on 9 Dec.** OpenRouter returns 402. The OpenRouter and Perplexity keys sit in plain text in the public repo (`expo/dist/…entry-*.js`).
- **`lesson_library` has never held a row.** All 366 generations on 8 Dec failed our own rule checks, because the prompt and `lesson_checks.ts` disagree. Core packs and AI lesson questions are empty.
- `CONFIG.languages.fr.lexiconVersion` is null while the database says 1.
- Live `store_mode` is false. `video_captions` holds 79 caption rows scraped through Supadata.

### main (a3355e0)
- iOS harness passes: 1,622 tests. Lints and fixture sync are clean. Backend: 652/652 with `--no-check`.
- `deno task check` fails on 3 `BufferSource` type errors (Deno version, not code).
- What a guest sees:
  - **Works:** the French feed and the bundled lessons.
  - **Fails:** Talk, Speak, Kiri, word glosses and caption translation, with "not available in this build", which reads as broken to App Review.

### Overnight Codex work (26 branches, none on main)
The branches form 5 lines, not 26 features (see `merge-map.md`).
- **Native hub.** native-ui → live-class-projector → classroom-social. It squashes s01, s03, s04, s06, s07 and s12, and contains school-services and s10.
- **s02 feed line:** beginner-feed, learning-loop, adaptive-material.
- **s05 script line:** script-teaching, script-language-runtime.
- **Single salvage commits:** continuous-placement, voice-provider, content-intake.
- **Independents:** s00, s08 (family half), s09, website-redesign.

Every branch merges onto main cleanly on its own. Together, 77 of 190 pairs conflict.

Most new behaviour ships off or has no caller: the school backend is inert, Kids is library-only, the adaptive resolver is dormant. The tests are mostly green, but every tip ends in "Record … evidence" commits that are documentation only.

### Store readiness
- **The 18+ app is close structurally:** privacy manifest, one SDK, Sign in with Apple and account deletion are all in place.
- **It is blocked by:**
  - no Apple team and no final bundle ID (still Rork's);
  - the legal pages returning 404, because `web/company.json` still holds placeholders;
  - no screenshots;
  - an age-rating contradiction (13+ in the docs, 18+ by owner rule);
  - "Okiri Beta… thank you for testing" copy;
  - review notes that rely on an email login that doesn't exist;
  - store mode being off live.
- **Okiri Kids does not exist on any branch:** no target, no bundle ID and no parental gate.

### Size
The full launch scope is about 1,650–2,300 agent-hours (`launch-scope-gaps.md`). This push delivers roughly 250–350. The order below puts the submission-critical path first.

## 2. Verdicts on the Codex branches

| Branch | Verdict | Why / fixes |
|---|---|---|
| native-ui | **merge (batch 1)** | Trunk. Carries the squashed s01/s03/s04/s06/s07/s12. Check that s06's Darwin compile error (`FoundationContentLoader.swift:236`) did not come along. |
| live-class-projector | **merge (batch 1), dark** | Fix the 0058→0059 references in 2 pg-checks and in `docs/live-class-verification.md`. Not deployed until owner decisions S1–S3. |
| classroom-social | **merge (batch 1), dark** | **Revert 7465b98**, which turns `OKIRI_SCHOOL_WORKSPACES` on in Release. Add `import Foundation` to the 4 `NativeClassroom*` views. Union the 4 conflicts. |
| school-services, s10, s11 | absorbed | Already inside the hub. Do not merge separately. |
| s01, s03, s04, s07, s12 | **drop** | Squashed into the hub. s06 lost one test: re-add `qualifiedFoundationFilesKeepDuplicateConceptsAndProbeMissesInTheirTarget`. |
| s00 | merge (batch 0) | CI plumbing. Re-point its S12 pin after s12 is dropped. |
| s08 | **salvage the family/Kids half by path** | `functions/family/**`, `_shared/family_*`, 3 tests, `tools/family-local-check`, 5 school pg-checks, the privacy-retention block. Add `[functions.family]` to config.toml and the deno check entry. |
| s09 | merge (batch 0) | Kids library. Overlaps nothing; pairs with s08's family half. |
| s02 line | **needs work** | Fix s02's 5 failing harness tests first. **beginner-feed:** take its experiment tooling and docs only, because its own result says "retain the shipping scorer". **learning-loop:** port its deltas onto the hub's Speak journal and evidence; don't take its byte-copies of s01/s04/s07 files. **adaptive-material:** merge (dormant resolver). Squash. |
| s05 line | **needs work** | script-teaching caps every ko/ru learner at A1 through a hook that is never set; fix it. script-language-runtime is closest. Reconcile `target_pack.ts` with the hub's s06 design and the config.ts `TargetAdmissionProfile` removal. Squash. |
| continuous-placement | **needs work** | Take only `95bcbe0`. Fix "figure it out" leaving learners unplaced forever. |
| content-intake | merge `5a8795b` | Tooling and docs only. |
| voice-provider | **park** | Deepgram is an undisclosed vendor, excluded for Kids. Salvage nothing now. |
| website-redesign | **hold** | Unreviewed Spanish and French copy, an unexplained photorealistic hero image, a lost Support link. |
| claude/okiri-ios-handoff-f2gnkx | merge | Docs only. |

## 3. Launch blockers, ranked

1. **Leaked keys in a public repo, and OpenRouter drained.**
   - Owner: rotate the OpenRouter, Perplexity and ElevenLabs keys (plus Gemini, Rork and Upload-Post if they were ever in Expo); make the repo private; top up only after rotating.
   - Then remove `expo/dist/`; this needs owner approval because agents never touch `expo/`.
2. **Lesson generation can never pass its own checks.** Fix it: session 4.
3. **No integrated tree.** The hub plus two lines need about 30 agent-hours: sessions 1–3.
4. **Apple enrolment and final bundle IDs** (owner). The bundle ID cannot change after the first upload.
5. **Legal pages 404.** Owner fills in `web/company.json`; session 8 builds and deploys.
6. **Store mode off live, and caption scraping continues.** This makes App Review and the YouTube application untruthful. Session 4, after owner decisions D4 and D5.
7. **The age contradiction and missing age gate; beta copy; guest AI surfaces; the review demo path; screenshots.** Session 5.
8. **Okiri Kids does not exist.** Session 6.
9. **The school stack is inert, and has privacy gaps in account deletion and retention.** Merge it dark; its live use waits for owner decisions S1–S3.
10. **No language readiness gate; only French is wired.** Session 7.
11. **No reliability layer:** standby keys, fallbacks, alerts, smoke tests. Session 4.

## 4. The eight sessions

### Shared rules for every session
- Work on your own branch, `claude/p24-<name>`. Push a WIP checkpoint about every 2 hours.
- Only **session 1** writes `main`, and only verified commits. Every other session hands its branch to session 1 to land.
- Only **session 4** deploys to production, and only from `main`.
- Never modify `expo/`. Never invent target-language text.
- Constants live in Tuning.swift and config.ts. The engine is view-free. No closure ternaries in views.
- No destructive migrations, outreach sends, render spending or vendor sign-ups without the owner.
- Run the checks before handing over: the iOS harness `bash ios/tools/linuxbuild/run.sh`; the Node shim, plus `deno test --no-check` (and `deno task check` once session 4 fixes it); the lints; `sync_feed_fixtures.py --check`; the pg-checks you touched.
- **Hot files** that sessions 2–3 own during integration: `AppStore.swift`, `FeedModel.swift`, `FeedView.swift`, `Gloss.swift`, `MediaSupport.swift`, `Speak*.swift`, `WatchPlayerView.swift`, `ContentScreens.swift`, `engine-files.txt`, `config.toml`, `functions/deno.json`. Sessions 4–8 avoid them until session 1 posts "R6 landed" in `docs/plan-24h-status.md`. If one is unavoidable, keep the edit minimal and say so in the handover.

### Session 1: Integrator A, "main keeper" (`claude/p24-integrate`)
**Mission:** one integration branch with everything verified, landed on `main` in batches.
1. **R0:** create `integration/2026-12-10` from main. Write the union helper for `engine-files.txt` (dedupe by path), the `deno.json` check line and the `config.toml` sections.
2. **Batch 0:** s09, s00 (re-point its pin), content-intake `5a8795b`, the handoff docs.
3. **Batch 1, the hub:** native-ui → live-class-projector → classroom-social, resolving the 4 union conflicts as in the merge-map trial. Then:
   - revert 7465b98;
   - 0058→0059 references;
   - `import Foundation` ×4;
   - copy the 3 fixtures into `backend/supabase/functions/tests/fixtures`;
   - tolerant waits for the 8 timing-flaky tests (SmartSearch, SpeakJournal, SpeakHintScheduler);
   - check the s06 Darwin compile error at `FoundationContentLoader.swift:236`;
   - re-add the lost s06 test.

   Full checks. **Post "hub ready" in `docs/plan-24h-status.md` (target: +5h).**
4. Land session 4's backend-fix branch on main as soon as it is verified. It is small and comes first, so production can be fixed early.
5. **R6:** land session 3's salvage pack, then session 3's s05 line, then session 2's s02 line, serially, with the full harness after each. Resolve the AppStore/FeedModel conflicts.
6. Fast-forward `main` after each verified batch. Post "R6 landed".
7. Then land sessions 5–8 as they hand over, in order of readiness.
8. Keep `docs/session-state.md` and the status file current. After R6, mark the 8 superseded branches in docs (don't delete them).

**Done when:** main holds the hub, both lines and the salvage, the harness is green, and every handed-over branch has landed or been bounced with reasons.

### Session 2: Integrator B, the s02 feed line (`claude/p24-feed-line`)
1. Wait for "hub ready", or start on the s02 fixes in parallel.
2. Fix s02's 5 failing harness tests.
3. Combine s02 + adaptive-material + learning-loop's unique deltas + beginner-feed's experiment tooling and docs (not its product hooks). Squash.
4. Merge onto the hub: about 17 files, about 112 hunks. Keep the hub's Speak journal and evidence (s04 lineage) and port learning-loop's deltas onto it.
5. Full checks, then hand to session 1.

**Done when:** green on top of the hub, with a written list of the behaviour changes a user would see.

### Session 3: Integrator C, the s05 script line + salvage (`claude/p24-script-line`, `claude/p24-salvage`)
1. **Salvage branch first** (smallest, on the hub):
   - continuous-placement `95bcbe0`, with the unplaced-state fix;
   - s08's family/Kids half by path, plus the config.toml/deno entries, its pg-checks and the privacy block.

   Hand to session 1.
2. **s05 line:** combine script-teaching + script-language-runtime and fix the A1 cap. Reconcile `target_pack.ts`, `starter_transforms.ts`, `captions.ts`, `lessons/index.ts` and `manifest.py` with the hub's s06 design. Settle the config.ts structural clash. Squash, merge onto the hub, full checks, hand over.

**Done when:** both are green on the hub and handed over.

### Session 4: Backend, production and reliability (`claude/p24-backend`); the only deployer
1. **Lesson generation (R2):**
   - the prompt states the required `prompt` and `statement` per kind, gives one valid JSON example per kind, and forbids `accepted`/`closeEnough` duplicates;
   - a deterministic de-dup in `readGenerated`;
   - fixtures from the 8 Dec rejection shapes;
   - an offline replay of about 20 stored rejection candidates to measure the pass rate;
   - bump `promptVersion`.
2. **Observability (R3):**
   - `generateItem` records a rejection at stage `llm` with the status;
   - pack_pregen and lesson_starter stats count failures by reason;
   - `news_ingest` and `discover_agent` close their `ingest_runs` row on a throw.
3. **Small fixes:** `CONFIG.languages.fr.lexiconVersion: 1`; the Deno `BufferSource` type errors, with the Deno version pinned; the stale value in `smoke.mjs`.
4. **Reliability layer** (launch-handoff reliability plan):
   - a primary and a standby key per provider, same account;
   - fallback routing in the LLM, TTS and STT proxies;
   - a health smoke function run by cron;
   - an alert row or email hook when reserves outrun settles or a provider returns 401/402.
5. **Hand items 1–4 to session 1 early (target: +4h).** Once on main and the owner has rotated keys, deploy and run in this order:
   - lesson_starter;
   - `pack_pregen` for fr bands 1–2 until `present` reaches 24;
   - news_ingest and discover_agent once each;
   - smoke tests on tts, llm and remote-config.
6. **Store mode and YouTube (after owner decisions D4 and D5):**
   - live `store_mode` on;
   - stop Supadata caption pulls for YouTube in `enrich` and `lessons`;
   - make the server caption guard honour store mode;
   - purge `video_captions` and `transcript_cache` only if the owner approves D5.
7. **After R6 lands:** prepare the ordered deploy of migrations 0036+ and the new functions. Deploy only what the owner approved: 0036 and typed-search yes; school migrations wait for S1–S3. Remove `tmp_lexicon_load` and the 3 legacy functions once a grep of `ios/` shows no callers.

**Done when:** lessons and packs exist live, the LLM paths are green, the reliability smoke runs every hour, and a deploy record is written.

### Session 5: App Store readiness for Okiri 18+ (`claude/p24-store`)
**Phase A** (no hot files; start now):
- Age 18+ everywhere: kit, terms, policy, and an in-app age statement at sign-up.
- The privacy policy gaps:
  - web search via Perplexity;
  - speech-worker transcripts;
  - the server trusting the client's training consent (fix it server-side or reword);
  - Rork.
- The review notes, and a demo path that works without email login: guest mode, plus Sign in with Apple notes, or a hidden review login if the owner picks D7.
- The metadata: no subscription claims if launching open.
- A screenshot pipeline: simulator UI tests in GitHub Actions that capture 6.9" (and iPad if D6 keeps it) on the main screens with seeded content.
- Update `app-privacy-labels.md` against the real flows.

**Phase B** (after "R6 landed", on the integrated main):
- Remove the "Okiri Beta / thank you for testing" copy.
- Guests get a sign-in call to action instead of "not available in this build" on Talk, Speak, Kiri, scene cards, glosses and caption translate. Route through `FeatureGate`; scene and Say-it cards are not composed for guests.
- A guest feed fallback: retry `feed` v2, then a bundled starter set.

**Done when:** a submission checklist in `docs/launch-kit/` is all green except the owner-only rows.

### Session 6: Okiri Kids v1 (`claude/p24-kids`)
**Scope v1** (from `docs/okiri-kids-spec.md` and `kid-safe-voice-stack.md`):
- a second iOS target with its own bundle ID placeholder, until the owner gives the real one;
- Kids Category rules: no third-party analytics or ads; a parental gate on links, settings and purchases;
- Rhymes & tales items, word games and listen-and-repeat;
- on-device speech recognition only; ElevenLabs only for our own pre-generated text;
- no YouTube, no AI chat, no free text;
- a parent area: PIN, time limits, progress summary.
- Backend: wire s08's family half and s09 into real tables and functions, on the main project with Kids-only schemas for now. The spec's separate project is an owner decision (K1). Note it.

**Avoid:** shared hot files. Kids code lives under `ios/OkiriKids/` and `ios/Shared/` only where needed. Coordinate any shared-file edit through session 1.

**Done when:** the Kids target builds and passes its own harness suite, the parental gate works, and there is no third-party data flow from Kids code (enforced by a lint).

### Session 7: Languages (`claude/p24-languages`)
1. A per-language **acceptance suite and readiness gate**: concept map, licensed lexicon, TTS voice, STT, script support, content-seed volume. Running it gives a pass/fail table for all 44.
2. Wire the languages that can pass in this window, in the order of `docs/content-sources/by-language/README.md`. Likely first: es, de, it, pt-BR, then nl, sv and the rest of the Latin scripts. For each:
   - backend `CONFIG.languages.<code>`;
   - iOS `TargetLanguageConfig`;
   - a licensed lexicon via `seed_lexicon.sh`: add a pinned source per language, licence-checked; never hand-written lists;
   - the content seeds imported;
   - the voice picked from ElevenLabs voices.
3. Non-Latin scripts (ja, ko, zh, ar, hi, ru, el, am): a design spike only (fonts, RTL, readings, IME) and a gap list; no shipping.
4. **Avoid:** the hot files. Use `TargetLanguageConfig` and `config.ts` language blocks only. Lexicon loads go through session 4.

**Done when:** the readiness table is committed, and as many languages as pass are wired behind the gate, with tests.

### Session 8: Business side (`claude/p24-business`)
- **Legal pages and the site:** make `web/` build with clear placeholders, and deploy as soon as the owner fills in `company.json`. Review the website-redesign branch's copy (no invented target-language text; flag for owner review) and restore the Support link.
- **Okiri HQ v1** (launch-handoff §11): a Claude artifact dashboard over read-only Supabase views covering users, usage, LLM spend, content per language, job health and the store-mode switch state.
- **Inbox:** MX is Google Workspace, so use the Gmail connector design. Document the addresses (`support@`, `privacy@`, `hello@`, `teachers@`) for the owner to create.
- **YouTube quota application:** finalise the draft truthfully against the post-session-4 state.
- **Newsletters:** connect the consumer newsletter adapter (dry run). Build the teacher newsletter from the existing templates. The provider choice is the owner's (D8).
- **Education outreach pipeline:** a prospect-list builder plus templates plus a review queue, in **dry run only**. Nothing is sent without the owner.
- **Social:** per-language account config for the languages session 7 passes; the posting pipeline stays dry run until Upload-Post is connected.

**Done when:** each item is committed and either live (pages, HQ) or dry-run ready with an owner checklist.

## 5. Timeline

| Hour | Milestone |
|---|---|
| +0 | Owner rotates keys and answers the decisions. All 8 sessions start. |
| +4 | Session 4's backend fixes handed over. Session 1 lands them on main. Session 4 deploys and fills the lessons and packs (if keys are rotated). |
| +5 | Hub ready (session 1). Sessions 2 and 3 merge onto it. |
| +8 | Salvage landed. s05 line handed over. |
| +12 | s02 line handed over. R6 landed. Sessions 5 and 6 start their hot-file work. |
| +16 | Store-readiness phase B and the Kids target handed over. Languages batch 1 handed over. |
| +20 | Final landings. Session 4 runs the ordered deploy and smoke tests. |
| +23 | Every session writes its handover. Session 1 updates session-state and lists what's still open. |

## 6. Kickoff prompts

Each session gets this prompt. Fill in `<N>` and `<name>`. Its source is branch `claude/okiri-ios-handoff-f2gnkx`.

> You are session <N> (<name>) of the Okiri 24-hour push. Read `docs/launch-handoff.md`, then `docs/plan-24h.md` (your section 4 entry and the shared rules), then the audit reports in `docs/audit-2026-12-09/` that your section names (fetch the `claude/audit-*` branches). Work on branch `claude/p24-<name>`, push a WIP checkpoint every ~2 hours, and post status lines in `docs/plan-24h-status.md` on your branch. Use subagents and workflows to parallelise inside your scope. Never touch the hot files or `main` unless your section says so. Never touch `expo/`. Destructive changes, spending and sends wait for the owner. Work autonomously until your "done when" is met, then write a handover section in `docs/plan-24h-status.md` on your branch.

## 7. Owner decisions

**Needed now:**
1. Rotate the leaked keys and make the repo private. May an agent delete `expo/dist/`?
2. Accept the hub as trunk and drop s01, s03, s04, s07, s10, s11, s12 and school-services? (Recommended: yes.)
3. Turn on live store mode now? (Recommended: yes.)
4. Stop Supadata YouTube caption pulls, and purge the 79 `video_captions` rows plus the `transcript_cache`? (Destructive.)
5. Park Deepgram (voice-provider)? (Recommended: yes.)
6. iPhone-only for v1? (Recommended: yes. It drops the iPad screenshots.)
7. Review demo path: guest mode plus Sign in with Apple notes, or a hidden review login?
8. Newsletter provider, outreach sending domain, Upload-Post: choose them now or later.

**Needed before submission:**
- Apple enrolment (individual or company); final bundle IDs for Okiri and Okiri Kids.
- The `web/company.json` details: legal name, address, contact emails.

**School decisions (these gate any school deploy):**
- **S1.** Where does classroom data for 13–17-year-olds live: the main backend, as the branches build it, or Kids, as the handoff says?
- **S2.** Is any school UI in the 18 Dec build? (Recommended: no. Merge it dark and ship teachers via the web later.)
- **S3.** Migration numbering: keep the branches' 0048–0068, or renumber?

**Kids decisions:**
- **K1.** Separate Supabase project for Kids now, or Kids-only schemas in the main project for v1?
- **K2.** The fox's name and design.
- **K3.** The verifiable-consent method.

## 8. Likely still open after 24 hours
- Most of the 44 languages: voices, licensed lexicons and native-level content are the limits, not agent hours.
- The non-Latin scripts.
- The teacher and parent dashboards UI (web).
- The college layer.
- Okiri HQ beyond v1.
- The own voice pipeline.
- Read, the library and comics.
- Live social posting and outreach sends.
- A device-tested release build: it needs the owner's Mac/Xcode or a Rork build, plus the Apple team.

## Revision 2: Fable phase and Sonnet quality checks (9 Dec, ~19:20 UTC)

**Models.** From 19:11 UTC, all work runs on Fable. Fable 5.2 is used for hard reasoning, Fable 5.1 and Fable 5 for lighter work (all three were probed and work). At most 4 sessions on 5.2 and 2 on 5.1/5 at once.

| Session | Model, effort | Branch |
|---|---|---|
| F1 Integrator | 5.2, high | `claude/p24-integrate` |
| F2 Engine phase B | 5.2, high | `claude/p24-engine` |
| F3 Lessons (replay and import prep) | 5.2, medium | `claude/p24-lessons` |
| F4 App Store phase B | 5.2, medium | `claude/p24-store` |
| F5 Languages verification | 5.1, medium | `claude/p24-langs-a`, then `-b` |
| Queued: deploy steward | 5, low | `claude/p24-backend` |
| Queued: Kids continuation | 5.1, medium | `claude/p24-kids` |
| Queued: HQ v1.1 | 5, low | `claude/p24-hq` |

Sessions delegate mechanical work to Sonnet subagents and keep the judgement on Fable.

**Quality checks on Sonnet's work (owner-approved):**

- **Q1: lesson judge check.** Runs after F3 hands over. Fable 5.1, medium, on `claude/p24-lessons`.
  1. Draw a stratified sample of what F3's Sonnet judge decided: at least 20% of items, at least 10 per item type, both passes and fails.
  2. Re-judge the sample independently with Fable 5.1, using the exact production judge prompt, without seeing Sonnet's verdict.
  3. Report agreement per item type, the false-pass rate (Sonnet passed, Fable failed) and the false-fail rate.
  4. **Gate:**
     - False-pass rate at most 5% for an item type: Sonnet's numbers for that type stand.
     - Otherwise: re-judge every item of that type with Fable 5.1, and replace the numbers in `docs/lesson-quality-report.md`.
  5. No item enters the import set for `lesson_library` until it has passed the Fable judge (sampled or full). The import itself still waits for the owner (O-LES1).
- **Q2: language verification spot-check.** Runs before any language is marked ready, and after F5 finishes a batch of languages. Fable 5.1, medium, on the same branch.
  1. Randomly sample 10% of the claims F5 upgraded from `[I]` to `[V]` or `[V-att]` (at least 5 per language).
  2. Re-fetch each cited source and confirm the page says what the claim says.
  3. **Gate:**
     - Error rate at most 5% for a language: its upgrades stand.
     - Otherwise: re-check all of that language's upgrades on Fable, and downgrade any claim that doesn't hold back to `[I]`.

     Record the result next to C6 in that language's review file.

Both checks write their results into the branch's `docs/plan-24h-status.md` and the relevant report.
