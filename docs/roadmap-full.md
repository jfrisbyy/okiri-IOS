# Okiri: the full roadmap, from 9 December 2026 to the finished product

> **WIP checkpoint (unverified).** Sections 1 and 2 are written. The estimate review, the phase and wave
> plan, the critical paths, the decisions register, the critique of `plan-24h.md` and the risk register are
> being written and will replace this note.

Written on 9–10 December 2026 by session 12 of the 24-hour push, on `claude/p24-roadmap`. Docs only.

**What this is.** One plan that covers every remaining piece of work for the whole product: both apps, all
44 languages, the engine, lesson generation, Okiri Kids, the teacher, parent and college layers, Okiri HQ, the
own voice pipeline, the content library with Read and comics, reliability, the App Store submissions, and
marketing, outreach and newsletters. Each item sits in a phase and a wave, with its dependencies, hours, owner
decisions and acceptance criteria, and each wave has a parallel-session layout.

**What it is built from.** `docs/launch-handoff.md` (binding), `docs/launch-roadmap.md`, `docs/plan-24h.md`
with Revision 1, every spec in `docs/`, the eight audits of 9 December (`docs/audit-2026-12-09/*.md` on the
`claude/audit-*` branches), a survey of the code on `main` and on the Codex branches, and the status files of
the other eleven push sessions as they stood while this was written.

## 1. Ground rules and how this plan is built

### 1.1 Binding rules (from the handoff; nothing in this plan overrides them)

| Rule | What it means for the plan |
|---|---|
| **AI only.** No native speakers, no paid human reviewers, no recordings by the owner. | Every language ships on automated evidence: licensed word lists, cited texts, rule checks, two independent AI reviews, and kill switches. Where that evidence is weak (low-resource languages), the plan ships less of the language rather than unverified text. |
| **ElevenLabs voices** on every plan and surface. | Fallback voices (Azure, Apple) exist only as a reliability layer. A language with no usable ElevenLabs voice is a named risk with its own item, not a silent substitution. |
| **No multiple accounts, projects or keys to multiply a quota.** | A standby key means a second key on the same account. YouTube stays in one Cloud project. Content volume is planned inside the real quotas. |
| **Kids data rules.** No third-party analytics or ads; a parental gate before links, purchases and permissions; no child data to third parties; ElevenLabs receives only Okiri's own text; children's speech is recognised on the device or on Okiri's own server and deleted at once. | Kids v1 keeps a child's data on the device. Anything that sends child data to a server waits for verifiable parental consent and the Kids backend decision. |
| **Okiri is 18+.** Everyone under 18, high school included, uses Okiri Kids. No third app. | K-12 classrooms run in Okiri Kids; the college class layer runs in Okiri. |
| **Never invent target-language text.** Cited sources or checked generation only. | Generated lesson text must pass the rule checks, the judge and, where a lexicon exists, a check that every word is an attested form. |
| **Store mode for YouTube in released apps**, and a truthful quota application. | Release builds default to store mode. Tap-to-learn captions exist only on content Okiri has rights to. |
| **Engineering rules.** Constants in `Tuning.swift` and `config.ts`; the engine is view-free; no closure ternaries in views; never touch `expo/`; only verified commits reach `main`; destructive migrations, sends and spending wait for the owner. | These are part of every item's definition of done (§1.5). |

### 1.2 Units

- **Agent-hour (ah):** one hour of one session's focused work, including its own subagents, ending in
  verified output. All hours in this document are agent-hours unless they say "owner" or "calendar".
- **Wave:** one usage window of parallel work, in practice one day: up to eight feature sessions, one
  integrator and one verifier-deployer. This is the handoff's planning unit (§1 there).
- **Owner time** and **calendar lead time** (Apple, Google, vendors, lawyers) are listed separately. They
  set the dates more often than agent-hours do.

### 1.3 Capacity, and what the Codex night taught

The 25 Codex sessions of 9 December each ran 3.5 to 7 hours (commit times 04:06–11:20 UTC) and produced
about 70,000 lines of unique diff across 26 branches. The audits then priced the work needed before that
output could ship at 125–160 agent-hours: about 30 to merge, 24–32 for the learner branches, 30–45 for the
learning branches, 40–55 for the school stack. None of the 26 branches was merge-ready, 77 of 190 branch
pairs conflicted, and most new behaviour had no caller.

The lesson is that parallel output which is not integrated and verified as it is written costs more to land
than to write. So this plan:

1. **Reserves 25–30% of every wave** for integration, verification and deploy. A wave of eight feature
   sessions delivers about 100–130 agent-hours of landed work, not 190.
2. **Gives every session in a wave its own files.** The session layout of each wave names the directories
   each session owns. Shared registries (`engine-files.txt`, `config.toml`, the `deno.json` check line) are
   merged by the union tool the integrator wrote in the push (`tools/integrate/union_registries.py`).
   `Tuning.swift` and `config.ts` get one clearly marked block per session, appended at the end.
3. **Lands in small verified slices**, not one drop per session at the end of the window.
4. **Counts a feature as done only when it has a caller, a test and a switch**, never when its library and
   its evidence document exist.

Two calendars follow from this. The **fast calendar** assumes one wave on every calendar day with no lost
window. The **steady calendar** assumes four waves a week. Dates in this plan are fast-calendar dates unless
they are marked otherwise; each phase also gives its steady-calendar end date.

### 1.4 The wave protocol (the same in every wave)

| Role | Count | What it does |
|---|---|---|
| **Integrator** ("main keeper") | 1 | The only writer of `main`. Opens `integration/<date>` from `main`, lands handed-over slices in a fixed order, runs the full checks after each, fast-forwards `main` only when the Linux harness, the backend suites, the lints and the macOS simulator build are all green. |
| **Verifier-deployer** | 1 | The only session that deploys to Supabase, and only from `main`. Runs the pg-checks, the ordered migration and function deploy, the post-deploy smoke, and writes the dated deploy record. Applies data loads (lexicons, seeds, library imports). |
| **Feature sessions** | up to 8 | Each works on `claude/w<NN>-<name>`, owns the files its row names, pushes a WIP checkpoint every two hours, merges current `main` into its branch before handing over, and hands over slices that are already green. |

Standing rules for every wave:

- **Migration numbers are reserved in the wave table** before the wave starts. A migration may depend only on
  lower-numbered files, and never on a range that is not deployed ("dark") unless it is dark too. The
  ledger is `backend/migrations/LEDGER.md` (item INT-4).
- **Hot files** for the wave are named in its layout. Only the session that owns a hot file edits it.
- **Status** goes in `docs/status/w<NN>.md` on each session's branch; the integrator keeps the canonical
  copy. Evidence goes in the status file and the tests, not in "Record … evidence" commits.
- **Handover line:** `HANDOVER <branch> @ <sha>: <what>, checks run, files touched outside ownership`.
- **A decision with a default** (§9) is taken at its deadline if the owner has not answered, provided it is
  reversible. Irreversible ones (bundle IDs, purges, sends, spending) always wait.

### 1.5 Definition of done (applies to every item)

An item is done when all of these hold:

1. The Linux harness (`bash ios/tools/linuxbuild/run.sh`), the Node shim, `deno task check` and
   `deno task test`, the four iOS lints, `sync_feed_fixtures.py --check`, the pg-checks for touched
   migrations, the view parse and the closure-ternary grep all pass on the integration branch.
2. The macOS simulator build passes for every target the item touches (Okiri, Okiri Kids, and the school
   configuration when classroom code changed).
3. New constants are in `Tuning.swift` or `config.ts`; new engine code is view-free; no target-language text
   was written by hand.
4. Every new table that holds personal data is in the user-data registry and the deletion path; every new
   scheduled job closes its `ingest_runs` row on a throw.
5. The feature has a remote switch, and the item's own acceptance line (in its wave table) is met and
   recorded in the status file.
6. Anything user-visible has been through the owner's device checklist on a Rork or TestFlight build before
   it is called shipped.

## 2. Where we are on 9 December

### 2.1 Production and `main` before the push

| Area | State (sources: the eight audits) |
|---|---|
| Production | Supabase `ubclvjqvddglcsvgxlaz`: wave 5 live, migrations to 0035, 35 functions plus four leftovers. French lexicon loaded (65,141 lemmas, 181,223 forms). 188 ready French videos, 3,808 waiting behind Supadata's 100-credit daily cap. 139 French level versions, 113 news items, 12 Discover items. |
| LLM | OpenRouter has returned 402 since 07:17 UTC on 9 December; every LLM path is down. The owner has decided it stays unfunded during the push. |
| Lessons | `lesson_library` has never held a row: all 366 generations on 8 December failed the rule checks because the prompt and the checker disagreed. No item has ever reached the judge. No word pack has ever reached the rule checks. |
| `main` (a3355e0) | 1,622 iOS harness tests and 652 backend tests pass. A guest gets a working French feed and bundled lessons; Talk, Speak, Kiri, glosses and caption translation fail with "not available in this build". |
| Languages | Only French is wired. Concept maps exist as documents for all 44. No acceptance suite existed before the push. |
| Codex work | 26 unmerged branches in five lineages; a "native hub" carries most of it. School, Kids and family code is library-only or inert. |
| Store | The adult app is structurally close but has no Apple team, no final bundle ID, no live legal pages and no screenshots. Okiri Kids had no target on any branch. |
| Security | The repository is public (checked at 17:05 UTC on 9 December) and `expo/dist/` holds OpenRouter, Perplexity and ElevenLabs keys in plain text. The owner says these keys are old and unused. |

### 2.2 What the push is producing (status files read at about 17:10 UTC on 9 December)

| Session | Early result |
|---|---|
| 1 integrate | Batch 0 and the hub (native-ui → live-class-projector → classroom-social) are merged on `claude/p24-integrate` with the audit's mechanical fixes; full checks were running. |
| 2 feed line | The five s02 failures were diagnosed as test-fixture errors, not a product bug; adaptive-material merged; beginner-feed kept as research only. |
| 3 script line, salvage | The s08 family half is salvaged by path; the script line is in progress. |
| 4 backend | Batch B1 (Deno check, pinned Deno, smoke, `fr.lexiconVersion: 1`) and B2 (failure reasons, standby keys with failover, circuit breaker, `provider_events`, `ops_alerts`, the hourly `health_smoke`) are ready to land. Migration `0037_reliability.sql` is claimed. Backend CI now also runs on `main` and `claude/p24-*`. |
| 5 engine | A backend golden evaluation script is in progress. |
| 6 lessons | Lesson prompt v2, reader repairs and concept briefs are in progress. |
| 7 languages A | The standard is posted: `docs/languages/STANDARD.md` and the suite `ios/tools/languages/acceptance.py`. Baseline: 0 of 44 languages pass the curriculum gate. |
| 8 languages B | All 28 of its languages already have an A1–C2 map; per-language author → two reviewers → resolver runs have started. |
| 9 store | Phase A is running: 18+ everywhere, policy gaps, server-side consent check, speech-worker retention, review notes, the screenshot pipeline. |
| 10 Kids | `OkiriKids` and `OkiriKidsTests` targets exist in the Xcode project with a placeholder bundle ID, a Kids privacy manifest and a Kids safety lint. |
| 11 HQ | No status posted yet. |

This plan treats the push as **Phase 0**. Phase 1 starts from whatever the push has landed on `main`; the
first item of Phase 1 is to write down exactly what landed and what bounced.

## 10. Critique of `plan-24h.md`, and what to change in the remaining hours

Written at about 17:15 UTC on 9 December, roughly half an hour into the push, against the status files on the
`claude/p24-*` branches. Where a session has already done something, the row says so.

### 10.1 What the plan gets right

- **The hub is the trunk and one session writes `main`.** The merge-map trial showed 57 conflicted files this
  way against 130 the naive way. Session 1 had batch 0 and the hub merged within the first half hour.
- **The backend fixes land first and one session deploys.** Session 4's two batches were ready to land in the
  first half hour.
- **The engine session measures before it changes anything.** Session 5's phase A is already done: a harness
  with simulated learners of known truth, 46 device goldens (33 met) and 33 backend goldens (5 met), and a
  ranked list of nine tier-1 defects (`docs/engine-accuracy-audit.md` on `claude/p24-engine`).
- **One session owns the language standard.** `docs/languages/STANDARD.md` and the acceptance suite give
  "ready" a definition a script can check. The baseline is honest: 0 of 44 pass.
- **Voice-provider and the business side are out.** Both were the right cuts for this window.

### 10.2 Changes for the remaining hours, most valuable first

| # | Change | Why | Who, how long |
|---|---|---|---|
| 1 | **Make a real Apple build a condition of every `main` fast-forward.** Add `main`, `integration/**` and `claude/p24-**` to the `push` triggers of `.github/workflows/ios-simulator.yml`, add an `xcodebuild build-for-testing` step for the `Okiri` scheme, then for `OkiriKids` when it lands and for a configuration with `OKIRI_SCHOOL_WORKSPACES` set. Until that lands, dispatch the workflow by hand on `claude/p24-integrate` before each fast-forward. | On the integration branch the simulator workflow still fires only on the old handoff branch, and it runs four tests. The Linux harness compiles no views. The hub brings about 30,000 lines of SwiftUI that Xcode has never compiled with the school flag on, the Kids targets were added to the project file without a Mac, and Rork builds from `main`. The audits already found one Darwin-only compile error and five closure ternaries, the pattern that crashes Xcode. | Session 1, 0.5 h. The repository is public today, so the macOS runner costs nothing; see change 7. |
| 2 | **Give every audit fix an owner.** The plan assigns the merge mechanics but not the correctness fixes in the table in §10.3. | Without owners they land on `main` as known defects. Two of them (the closure ternaries, the open `typed-search` endpoint) block a build or a deploy. | Sessions as listed in §10.3, about 14–20 h in total |
| 3 | **Reserve migration numbers now.** The hub holds 0036, 0048–0052, 0056–0062, 0066 and 0068; session 4 has claimed 0037. Reserve: 0038–0039 backend follow-ups (session 4); 0069–0072 Kids and family (session 10); 0073–0074 HQ (session 11); 0075–0076 lessons and engine (sessions 5, 6); 0077–0079 languages (sessions 7, 8); 0080–0081 store (session 9: takedown table, advisor fix). Rule: a migration depends only on lower numbers, and never on the undeployed school range 0048–0068. | Three sessions each need "the next free number". The Codex night produced two different `0058` files this way. | Session 1 posts the table, 0.2 h |
| 4 | **Treat `Tuning.swift`, `config.ts`, `project.pbxproj`, `LanguagePair.swift`, `TargetLanguageConfig.swift` and `user_data_registry_test.ts` as hot files.** For the two constants files, each session appends one block at the end under its own `MARK`, and never reorders. | The rules send every new constant to two files of 2,835 and 2,150 lines, so every session edits them. The script line is rewriting `LanguagePair` (`targetCode`) while the language sessions plan to wire configs. Sessions 9 and 10 and the hub all touch the project file. | Session 1 posts the rule; no cost |
| 5 | **Languages: finish a few, in order, before touching the rest; and do not wire anything before R6.** Order: `fr` (the reference: generate `docs/curriculum/fr.md` from `ConceptTaxonomy.swift`), `es`, `de`, `it`, `pt-BR`, then `nl`, `sv`, `pl`, `tr`, `id`. Reconcile session 8's draft notes standard with `STANDARD.md` now, not at the end. Require reviewer A to fetch sources and turn `[I]` tags into `[V]` or `[V-att]`; a pass by two reviewers who read nothing is agreement, not evidence. Record an evidence grade next to C6 for `ln`, `ht`, `jam`, `pcm`, `kea`, `tw`, `so`, `ha`, `am` and `zu`. Leave R1–R2 wiring until the script line has landed and the target-pack design is settled. | The gate reports 0 of 44. The 43 maps carry 8,595 unverified tags and 516 open judgement calls. Forty-four languages at C3 are worth less at hour 24 than ten languages through C1–C6 plus a proven method. C5 needs the licence text actually read; if a session cannot reach the licence host it must say so and leave C5 failing. | Sessions 7 and 8 |
| 6 | **Lessons: measure the production writer, and let the evaluation feed production.** (a) Replay all 366 stored rejection candidates, which are real `gpt-4o-mini` output, through the new reader and checks; the audit suggested 20. (b) Keep the writer behind an adapter so the same golden set runs against any model. (c) Report pass rates per item type per writer; nothing has ever reached the judge, and no word pack has reached the rule checks. (d) Offer the owner one decision (§9, L1): import the Claude-written items that pass the rule checks and the judge into `lesson_library` for French bands 1–2 and the A1–A2 concepts, through session 4, so that French has real lessons when the push ends with OpenRouter still unfunded. | Pass rates measured with Claude as the writer say little about the model production uses. The replay costs nothing and measures the real one. The import turns a test into the first content the library has ever held. | Session 6; session 4 for the import if approved |
| 7 | **Keys: "old and unused" is not "revoked".** Ask the owner to revoke the three keys in `expo/dist/` in the provider dashboards whatever their age, and to open the OpenRouter activity page: the account ran out of credit while the app's own ledger shows about $0.60–0.70 a day. Then decide between a private repository and a history purge. A private repository makes the macOS CI in change 1 a metered cost. | The repository was still public at 17:05 UTC. Revoking an unused key costs nothing. Spend that the ledger does not explain would mean someone else is using a key. | Owner, 15 minutes |
| 8 | **Store mode: two things that cannot wait for the HQ switch.** (a) Tag every row derived from Supadata captions of YouTube videos (levels, lexical profiles, clip windows, lesson items) with its source, so the later purge is one query. (b) Write down that the submitted binary must default to store mode for TestFlight, sandbox and unknown channels; today those follow the live flag, which is off, and App Review and Google's auditor both run in that state. | Revision 1 keeps caption pulls running and takes store mode out of session 9. Each day adds rows that a later purge must trace. The release default is a change to the reviewed binary, so it must be scheduled, not forgotten. | (a) session 4, 2 h. (b) is item STO-5 in Phase 2 |
| 9 | **Engine: start the backend half of phase B now.** Findings 6 and 10–13 (the page tail that drops news and the learner's own vocabulary items, `œ` folding, clitic lemmatisation, server-side dislikes, the outlet-name guard) are in backend files that are not hot. Only the device fixes need R6. | Session 5 is idle until R6, which the plan puts at +12 h and which will more likely be +14 to +16 h. | Session 5, coordinating with session 4 |
| 10 | **Kids: keep v1 on the device.** No account, no server writes of a child's data, audio from stored Okiri lines only. Do not create child-data tables in the main project until the owner has answered K1 (separate project) and K3 (consent method). Before the app name is reserved, put one question to the owner (§9, K0): Apple's Kids Category bands stop at 9–11 and the word "Kids" in a name requires that category, while the handoff puts 13–17 in this app. | A local-only v1 needs no verifiable parental consent, which is the Kids spec's own design. Tables built now would be rebuilt if K1 says "separate project". | Session 10 |
| 11 | **HQ: guard the store-mode switch.** Turning it off after release breaks the attestation in the YouTube application. The switch should need a typed confirmation, write an alert, and show the state the released client will actually follow. | The switch is the one audited write path in HQ v1. | Session 11, 1 h |
| 12 | **Fix a landing order and a last call.** Order: backend B1 and B2 → hub → salvage → script line → feed line → engine phase A (additive) → store phase A → HQ → lessons → engine phase B → Kids → languages. Each session merges current `main` into its branch and runs the full checks before handing over, and hands over in slices. Nothing is accepted after +20 h; a session that is not landable by then writes its handover instead. | With one integrator, eleven branches arriving in the last four hours would repeat the Codex night. | Session 1 posts it |
| 13 | **Let store phase B start at "hub ready".** Only one of its edits (`FeedModel.swift`, scene cards for guests) is in the feed line's path. The beta copy, the guest sign-in prompts in Talk, Speak and Kiri, and the guest feed fallback touch files neither line changes. | It buys session 9 seven to ten hours. | Session 9 |
| 14 | **If usage runs short, shed in this order:** HQ, languages B, Kids, languages A, store phase B, engine phase B. Keep sessions 1, 4, 2, 3 and 6 running to the end. | An unintegrated tree is the one outcome that wastes the whole window. | Owner |

### 10.3 Audit fixes with no owner in the plan

| Fix | Source | Proposed owner |
|---|---|---|
| Closure ternaries in views: `DeckView.swift:964`, `ContentScreens.swift:1245`, `WatchPlayerView.swift:1435` on the hub; `ContentScreens.swift:1304`, `WatchPlayerView.swift:1378` on the script line | codex-school-0912, codex-learning-0912 | Sessions 1 and 3 |
| `import SwiftUI` in the engine file `TalkCallAudio.swift` | codex-school-0912 | Session 1 |
| Search topics no longer reach the feed (`SearchHistory.activeTopicIds` returns `[]`, still called at `PoolFeedService.swift:546`); search history reset with no migration | codex-learner-0812; engine audit E1 | Session 2 |
| One activation token: `LearnerActivation` canonical, the feed's scope derived from it, the two guards (`acceptsResults`, `readsActiveLearningTarget`) on one epoch | codex-learner-0812; engine audit E5 | Session 2 |
| `typed-search`: verified-user gate for personal access, a rate limit, constants in `config.ts`; `0036`: `collate "C"` in the order-by, drop the needless `security definer` | codex-learner-0812 | Session 4, before any deploy of it |
| `speak-analyze` and `speak-assist`: model, timeout and limits in `config.ts`; cost booked under their own task; the OpenRouter and ElevenLabs line restored in `LegalLinks.swift`; consent version | codex-learner-0812 | Sessions 4 and 9 |
| Span captures create two cards for one word (`AppStore.capture()`); the UIKit `LessonIMEField` now serves French too and `check()` returns silently when the field is nil | codex-learner-0812 | Session 3, plus a device check in Phase 1 |
| School privacy gaps (deletion sweep for the activity ledger, student media, retention jobs). They can wait while the stack is dark, but the widened exemptions in `user_data_registry_test.ts` should be narrowed now | codex-school-0912 | Session 1 notes it; fixed in Phase 4 (SCH-2) |

### 10.4 What I would change in the plan itself

1. **Gates, not sessions.** The plan's "done when" lines are mostly activity ("committed", "handed over").
   Three gates would have served better: `main` builds in Xcode with both targets; French passes the language
   gate end to end, lessons included; no audit fix is without an owner.
2. **Decisions need defaults and deadlines.** K1–K3 and S1–S3 are listed with no default, so a session either
   waits or guesses. §9 of this document gives each open decision a default and a date.
3. **A document is not a deliverable for a language.** Sessions 7 and 8 produce files. A learner is taught
   by data the app loads, and today no code loads a per-language map: `ConceptTaxonomy` is one French enum
   read at about twenty call sites, and the lesson generator receives the concept as an opaque id. The first
   language item after the push is the loader, not more notes (LNG-1 to LNG-3 in Phase 1).
4. **The timeline is optimistic by two to four hours at R6.** The feed line is 112 hunks in the hottest files
   plus the token unification. Changes 9 and 13 above keep the waiting sessions busy.
5. **The plan does not say what the push leaves undone on the submission path.** After 24 hours the legal
   pages still return 404, the bundle ID is still Rork's, store mode is still off, Supadata still pulls
   YouTube captions, and no build has run on a phone. Those are Phase 1 and Phase 2 below.
