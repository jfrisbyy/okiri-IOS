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
