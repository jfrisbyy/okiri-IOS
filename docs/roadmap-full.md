# Okiri: the full roadmap, from 9 December 2026 to the finished product

Written on 9 December 2026 by session 12 of the 24-hour push, on `claude/p24-roadmap`. Docs only.

**What this is.** One plan that covers every remaining piece of work for the whole product: both apps, all
44 languages, the engine, lesson generation, Okiri Kids, the teacher, parent and college layers, Okiri HQ, the
own voice pipeline, the content library with Read and comics, reliability, the App Store submissions, and
marketing, outreach and newsletters. Each item sits in a phase and a wave, with its dependencies, hours, owner
decisions and acceptance criteria, and each wave has a parallel-session layout.

**What it is built from.** `docs/launch-handoff.md` (binding), `docs/launch-roadmap.md`, `docs/plan-24h.md`
with Revision 1, every spec in `docs/`, the eight audits of 9 December (`docs/audit-2026-12-09/*.md` on the
`claude/audit-*` branches), a survey of the code on `main` and on the Codex branches, and the commits and
status files of the other eleven push sessions as they stood at 17:40 UTC on 9 December.

## 0. The short version

**The size.** The audits' 1,650–2,300 agent-hours buys a first working version of each surface. The finished
product, counted item by item, is **about 11,000 agent-hours** (8,700–13,400): 203 items in 35 waves. Plan
on 9,000 to 11,000. The difference is mostly the 44 languages: in the code a language is still French, and
"complete curricula and content" multiplies every per-language task by 44 (§3).

**The dates.** The fast calendar is one wave a day and is the earliest possible. The expected calendar adds
App Review, the YouTube audit and the other outside answers (§4).

| Milestone | Fast | Expected |
|---|---|---|
| Okiri 1.0 submitted (French, plus up to four languages that pass) | 17 Dec | 17–22 Dec |
| Okiri Kids 1.0 submitted (ages 4–12, on the device only) | 18 Dec | when two outside answers arrive |
| 28 languages switched on | 21 Dec | first half of January |
| Okiri 1.1 submitted (paywall, Read, Kiri) | 23 Dec | mid-January |
| 43 languages learnable at A1–A2 (English, the 44th, follows on 5 Jan with the interface in other languages) | 1 Jan | February |
| Both 2.0 releases submitted (everything, all 44 languages to their final level) | 14 Jan | late February to March 2027 |

**The order.** Phase 1 (W1–W3) closes the push, takes French through every gate and builds the machine that
adds a language without editing code. Phase 2 (W4–W7) takes Okiri 1.0 to App Review, with Okiri Kids 1.0 in
a lane beside it. Phase 3 (W8–W13) uses the review window for languages, the paywall, content and the first
live marketing. Phase 4 (W14–W25) builds schools, families, voice and the script languages. Phase 5
(W26–W35) is depth: every language to C2, speaking, pronunciation and Kids content in every language, and a
final audit (§7).

**What only the owner can do this week** (§5.2, §9): revoke the three leaked keys; enrol with Apple; write
to ElevenLabs about a product for under-18s; brief a lawyer; fund OpenRouter on a capped key; give the
company details; choose both bundle IDs; say which audience Okiri Kids declares to Apple; approve the end of
YouTube caption pulls and the purge.

**What could stop it** (§11). Four outside answers: YouTube's audit, on a quota that today allows about a
thirtieth of the searches 44 languages need; ElevenLabs' written approval, without which Okiri Kids has no
voice; Apple's Kids Category, which stops at age 11 while the handoff puts ages 4–17 in one app; and App
Review of a first app in late December. One inside limit: usage. The plan is 35 pushes the size of this one.

**What to change in the push that is running** (§10): make a real Apple build a condition of every
fast-forward of `main`; give every audit fix an owner; measure the production lesson writer, not a
stand-in; do not deploy the Kids tables until the owner has chosen where a child's data lives; decide
whether Kids has its own engine or the shared one.

## Contents

0. The short version
1. Ground rules and how this plan is built
2. Where we are on 9 December
3. The estimate, checked
4. Releases, phases and calendar
5. Critical path to the App Store submission
6. Critical path to the complete product
7. The work, wave by wave (W1–W35, and the gated backlog W36)
8. The language programme
9. Owner decisions
10. Critique of `plan-24h.md`, and what to change in the remaining hours
11. Risks
12. Appendices: gates, item index, sources, limits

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

- **Agent-hour (h):** one hour of one agent, whether a session or one of its subagents, ending in verified
  output. This is the unit the audits use: they put one 24-hour window of 8 to 15 parallel agents at 200 to
  350 agent-hours. All hours in this document are agent-hours unless they say "owner" or "calendar".
- **Hours in the wave tables are landed hours.** About 70 to 75% of an item's hours is building. The rest is
  the item's share of integration, verification and deploy, which the integrator and the verifier-deployer
  spend. Those two roles are therefore not costed as separate items, except in W1 where they have named
  work.
- **Wave:** one usage window of parallel work, in practice one day: up to eight feature sessions, one
  integrator and one verifier-deployer, plus up to three more sessions when a lane shares no file with the
  others (the Kids lane in W4 to W8). This is the handoff's planning unit (§1 there).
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

1. **Reserves 25–30% of every item** for integration, verification and deploy (§1.2).
2. **Gives every session in a wave its own files.** The session layout of each wave names the directories
   each session owns. Shared registries (`engine-files.txt`, `config.toml`, the `deno.json` check line) are
   merged by the union tool the integrator wrote in the push (`tools/integrate/union_registries.py`).
   `Tuning.swift` and `config.ts` get one clearly marked block per session, appended at the end.
3. **Lands in small verified slices**, not one drop per session at the end of the window.
4. **Counts a feature as done only when it has a caller, a test and a switch**, never when its library and
   its evidence document exist.

**How big a wave is.** The 35 waves of this plan carry between 165 and 415 agent-hours each at the midpoint,
315 on average. That is the size of the present push: ten to thirteen sessions working most of a day, or
fewer sessions that fan work out to subagents. If a usage window carries less, the wave does not shrink. It
takes two windows, and every later date moves by one.

Three calendars follow from this (§4.3):

- The **fast calendar** assumes one wave on every calendar day with no lost window: 35 pushes of this size
  in a row. Dates in this plan are fast-calendar dates unless they are marked otherwise. Treat them as the
  earliest possible dates, not as a forecast.
- The **steady calendar** assumes one wave a day until the Okiri submission (W7), then four waves a week.
- The **expected calendar** adds the waits nobody in a session controls: App Review, the YouTube audit, the
  ElevenLabs and partner answers, and one rework wave in five.

### 1.4 The wave protocol (the same in every wave)

| Role | Count | What it does |
|---|---|---|
| **Integrator** ("main keeper") | 1 | The only writer of `main`. Opens `integration/<date>` from `main`, lands handed-over slices in a fixed order, runs the full checks after each, fast-forwards `main` only when the Linux harness, the backend suites, the lints and the macOS simulator build are all green. |
| **Verifier-deployer** | 1 | The only session that deploys to Supabase, and only from `main`. Runs the pg-checks, the ordered migration and function deploy, the post-deploy smoke, and writes the dated deploy record. Applies data loads (lexicons, seeds, library imports). |
| **Feature sessions** | up to 8 (A–H), plus a lane of up to 3 (J–L) | Each works on `claude/w<NN>-<stream>-<letter>`, owns the files its row names, pushes a WIP checkpoint every two hours, merges current `main` into its branch before handing over, and hands over slices that are already green. |

Standing rules for every wave:

- **Migration numbers are reserved before the wave starts.** Wave N owns the five numbers 0085+5N to
  0089+5N (W1: 0090–0094, W2: 0095–0099, and so on). The push has used numbers up to 0080 (0037 reliability,
  0044 Kids, 0048–0068 the school range, 0080 HQ). A migration may depend only on lower-numbered files, and
  never on a range that is not deployed ("dark") unless it is dark too. The ledger is
  `backend/migrations/LEDGER.md` (item INT-4).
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

### 2.2 What the push is producing (branches read at about 17:35 UTC on 9 December)

| Session | State |
|---|---|
| 1 integrate | Batch 0 and the hub (native-ui → live-class-projector → classroom-social) are merged on `claude/p24-integrate` with the audit's mechanical fixes. Session 4's batch B1 is landed on the integrated tree. Full checks were running. |
| 2 feed line | The five s02 failures were test-fixture errors, not a product bug. Adaptive-material is merged; beginner-feed is kept as research only. The line is merged onto the hub as an unverified checkpoint with one activation token (`LearnerActivation`). |
| 3 script line, salvage | The s08 family half is salvaged by path. The script line and its runtime fixes are in progress on two branches; continuous placement has its constants in `Tuning`. |
| 4 backend | B1 (Deno check, pinned Deno, smoke, `fr.lexiconVersion: 1`) is landed. B2 is ready: failure reasons, standby keys with failover, a circuit breaker, `provider_events`, `ops_alerts`, the hourly `health_smoke`. Migration `0037_reliability.sql` is claimed. Backend CI now runs on `main` and `claude/p24-*`. |
| 5 engine | Phase A is done: `docs/engine-accuracy-audit.md`, a harness with simulated learners, 46 device goldens (33 met), 33 backend goldens (5 met) and nine tier-1 defects. No product code is changed yet. |
| 6 lessons | Prompt v2, reader repairs, concept briefs, an unknown-concept guard, a replay fixture from the 8 December rejections and an evaluation harness with a 22-case golden set. Round 1 used stand-in agents as writer and judge: 7 of 10 micro lessons were saved, and every case of the other five types. The production writer has not been measured. |
| 7 languages A | The standard is posted: `docs/languages/STANDARD.md` and the suite `ios/tools/languages/acceptance.py`. Baseline: 0 of 44 languages pass the curriculum gate. Afrikaans is the first to pass it, by its commit message. |
| 8 languages B | All 28 of its languages have an A1–C2 map. It has adopted session 7's standard and written `docs/writing-systems.md` (28 languages, gaps G1–G20) with a dormant `script_text.ts`. |
| 9 store | Phase A is running: 18+ everywhere, policy gaps, the server-side consent check, speech-worker retention, review notes, the screenshot pipeline. |
| 10 Kids | Handover posted. `OkiriKids` and `OkiriKidsTests` targets with a placeholder bundle ID; a Kids engine of its own under `ios/OkiriKids/Engine/` with a Linux harness; a French pack of 148 picture words and 39 sentences; the iPhone's on-device voice for audio; on-device speech recognition only; a Kids safety lint; `0044_kids_family.sql` and a `kids` function, which put a `kids` schema in the main project. Nothing is deployed. |
| 11 HQ | Handover ready. `web/hq/`, `0080_okiri_hq.sql` and the `hq-logs` function: an owner-only page behind a pinned TOTP factor, read-only panels, and one audited write path (`hq_set_config`) that includes the store mode switch. An independent security review led to four fixes. |

This plan treats the push as **Phase 0**. Phase 1 starts from whatever the push has landed on `main`; the
first item of Phase 1 is to write down exactly what landed and what bounced.

## 3. The estimate, checked

### 3.1 The verdict

The audits' figure of **1,650–2,300 agent-hours** is a fair price for a first working version of each
surface at the handoff's launch bar. It is not the price of the finished product. Counted item by item
against the specs and the code, the full scope is **8,700–13,400 agent-hours, about 11,000 at the midpoint**:
203 items in 35 waves, plus 460–730 hours of work that waits for scale or for a contract (W36).

**Plan on 9,000 to 11,000 agent-hours.** That is roughly five times the audits' figure.

The gap has four causes. None of them is an error in the audits; they answered a narrower question.

1. **The audits treated a language as configuration. In the code a language is French.** `ConceptTaxonomy`
   is one French enum read at about twenty call sites. The Learn path, placement, the lexicon builder and
   the teaching content are French. The lint baseline lists 5 French hard-codings; a search finds 233 in 58
   files. No code loads a per-language concept map, and the lesson generator receives a concept as an opaque
   id. The audit allowed 14 to 23 hours a language to wire 43 languages. The work is a language machine
   (W2, about 280 hours) and then, for each language, an A1–A2 course that passes a quality gate, depth to
   C2, a placement pool, speaking and pronunciation data, Kids content and a marketing account.
2. **"All 44 languages with complete curricula and content" multiplies everything by 44.** The 43 maps hold
   9,015 concepts with 8,595 example tags marked unverified and 516 open judgement calls. French itself is
   authored only to B1: 117 of its 234 concepts and 1,426 items. Nothing is authored for any other language.
3. **The audits sized each surface at its first version.** Okiri Kids at 170–200 hours is the v1 app. The
   Kids specs also ask for a backend, parent accounts and consent, kid-safe speech, ten more games, the fox
   as an animated character, the 13–17 band, the classroom route, and content in every language. The same
   holds for the teacher dashboard (about 250 in the audit against a spec that runs to the AI assistant,
   curriculum upload, effect charts and four roster partners) and for voice (130–170 for the talk pipeline
   against a spec that also covers the speaking journal, pronunciation and six languages that need Okiri's
   own recogniser).
4. **Audit and fix rounds were not in the sum.** Every release in this plan has an audit round and a fix
   round, as the handoff requires. Together they are 8% of the total.

### 3.2 Area by area

| Area | Audit (h) | This plan (h) | What the difference is |
|---|---|---|---|
| The 44 languages, scripts, native-language interface | 590–1,010 | 2,275–3,694 | The audit priced wiring. The plan prices the language machine, five batches to A1–A2 behind a quality gate, eight script languages, seven languages that need their own recognition, depth to C2, English as a target, and the interface and content overlays in five more native languages. |
| Okiri Kids and age bands | 200–230 | 1,057–1,716 | v1 against the full Kids spec, plus Kids content for 44 languages (328–624 of the total) and the teen band. |
| Teacher, parent, college, school business | 335–425 | 968–1,426 | The audit sized merge and first screens. The plan sizes the dashboards to their specs, moderation, standards, roster partners, family seats, licences and the sales pack. |
| Voice, speaking, pronunciation, workers | 130–170 | 855–1,184 | The audit sized the talk pipeline for French. The plan adds the hosts and workers, talk in every language, the speaking journal, pronunciation, and own recognition for six languages. |
| Content supply, library, Read, comics | 165–245 | 921–1,369 | The audit sized the library and Read builds. The plan adds content supply for every wired language, rights-clean media beyond YouTube, the archive pilot, library runs 2 and 3, book audio and the rhymes backlog. |
| Engine | not itemised | 549–825 | The nine tier-1 defects, a store-mode level signal, the gate ledger, the beginner track, the three-part placement programme with pools for every language, retention, the tuning loop. |
| Lesson generation and content mapping | small fixes | 177–273 | Pipeline v2 measured on the production writer, the library as the source of teaching material, concept and level tagging of video and news, French to C2. |
| Money | 16–24 | 280–411 | The audit marked the paywall out of scope. The plan builds it to the three-plan spec with metering, family and school money, web checkout and offers. |
| Store submissions, audits and review | 15–25 in the scope table | 720–1,074 | Seven submissions across two apps, each with an audit and a fix round, the YouTube application, review on-call, and the final completeness audit. |
| Marketing, outreach, newsletters | 80–125 | 468–709 | One French proof against accounts, templates and gates for 44 languages, the growth kit, outreach and both newsletters. |
| Okiri HQ | 40–60 | 115–175 | v1 is built in the push. The plan adds health, unit economics, controls per language and per app, approvals, content, marketing, CRM, support and "Ask". |
| Integration, security, reliability, operations | 150–200 | 206–292 | Close to the audits. The plan adds the deploy pipeline in the repository, feedback and crash triage, and school-grade security. |
| Okiri features (Kiri and smaller promises) | 18–25 | 139–208 | Kiri to its spec, and the list of small promised features in the product docs. |

The audit column is my reading of the item table in `launch-scope-gaps.md` and of the three other audits it
sums; where an audit gave no figure the cell says so.

### 3.3 The bottom-up count

By phase:

| Phase | Waves | Items | Hours (low–high) | Midpoint |
|---|---|---|---|---|
| Phase 1 | W1–W3 | 30 | 609–911 | 760 |
| Phase 2 | W4–W7 (Kids lane to W8) | 29 | 633–937 | 785 |
| Phase 3 | W8–W13 | 30 | 1,519–2,308 | 1,913 |
| Phase 4 | W14–W25 | 66 | 3,407–5,030 | 4,218 |
| Phase 5 | W26–W35 | 48 | 2,562–4,170 | 3,366 |
| **All phases** | W1–W35 | 203 | **8,730–13,356** | **11,043** |
| Gated backlog (outside the totals) | W36 | 3 | 462–730 | 596 |

By workstream:

| Workstream | Items | Hours (low–high) | Midpoint | Share |
|---|---|---|---|---|
| Integration, security, reliability and operations | 14 | 206–292 | 249 | 2% |
| Engine | 13 | 549–825 | 687 | 6% |
| Lesson generation and content mapping | 5 | 177–273 | 225 | 2% |
| The 44 languages, scripts and the native-language interface | 37 | 2,275–3,694 | 2,984 | 27% |
| Okiri app features (Kiri and the smaller promises) | 3 | 139–208 | 173 | 2% |
| Okiri Kids and age bands | 23 | 1,057–1,716 | 1,386 | 13% |
| Teacher, parent, college and school business | 27 | 968–1,426 | 1,197 | 11% |
| Okiri HQ | 3 | 115–175 | 145 | 1% |
| Voice, speaking and the workers | 18 | 855–1,184 | 1,019 | 9% |
| Content supply, library, Read and comics | 17 | 921–1,369 | 1,145 | 10% |
| Money | 8 | 280–411 | 345 | 3% |
| Store submissions, audits and review | 23 | 720–1,074 | 897 | 8% |
| Marketing, outreach and newsletters | 12 | 468–709 | 588 | 5% |
| **Total** | 203 | **8,730–13,356** | **11,043** | 100% |

### 3.4 Two cross-checks

**By code volume and per-language operations.** `main` holds about 94,000 lines of Swift in the app, 42,000
in tests, 37,000 of backend TypeScript, 8,000 of SQL and 26,000 in `marketing/`. The remaining surfaces (the
Kids app, two dashboards, HQ, the talk pipeline and workers, the library and Read, the paywall, language
plug-ins, the native-language interface) are, by my reading of the specs, two and a half to four times
that. The Codex night cost 250 to 285 hours per 70,000 landed lines once the audits' landing work is added,
so the code alone is 1,800 to 3,400 hours. Operating 43 languages through every milestone at 60 to 120
hours each adds 2,600 to 5,200. Together: **4,400 to 8,600 hours**, before audit and fix rounds, compliance documents and content
sourcing, which are about a quarter of the bottom-up count. The two methods agree on the order of size.

**By throughput.** At the audits' own rate of 200 to 350 agent-hours per 24-hour window, 11,000 hours is 31
to 55 windows. The plan's 35 waves assume the upper part of that range.

### 3.5 Where the uncertainty is

Three multipliers carry most of it. Each is a number of hours per language, times 43 or 44.

| Multiplier | Items | Low | High | What decides it |
|---|---|---|---|---|
| Depth from A2 to C2 | LNG-L3a, LNG-L3b, LNG-L4a, LNG-L4b | 301 | 602 | Whether the pipeline that fills French to C2 (LES-5) runs for other languages without per-language repair. The low figure assumes 7 hours a language across both steps; the first batch will show the real number. |
| Kids content | KID-9, KID-17, KID-18a, KID-18b | 328 | 624 | How many cited public-domain rhymes and stories exist per language, and how many pass the kids suitability judge. |
| Speaking and pronunciation | SPK-3, SPK-5 | 200 | 300 | Recogniser quality per language. Today's routing table covers 13 of the 44, and quality is measured for fewer. |

Two more are structural. The eight script languages (SCR-1 to SCR-6, 410–600 hours) depend on licence
answers for stroke and reading data. The seven low-resource languages (LNG-LR1, LNG-LR2, 310–460 hours)
depend on recognisers that do not exist yet.

**Re-estimate at three points:** after W3 (the first four languages show the real cost of a language),
after W11 (28 languages on), and after W27 (the first depth batch). Each wave's status file records actual
hours against the table so that the re-estimate is arithmetic, not opinion.

## 4. Releases, phases and calendar

### 4.1 The release train

Nothing waits for "everything". Each release carries what has passed its gates, and languages are switched
on from the server between releases.

| Release | What it carries | Submitted in | Fast date |
|---|---|---|---|
| **Okiri 1.0** | The 18+ app with no purchases. French, plus each of Spanish, German, Italian and Brazilian Portuguese that passes acceptance (QA-3). Guest use and Sign in with Apple. Store mode as the release default. The feed, lessons from the library, Talk, Speak and Kiri chat as they stand after the Phase 1 fixes. No school screens. | W7 | 17 Dec, buffer 18 Dec |
| **Okiri Kids 1.0** | Ages 4 to 12 unless Apple's answer allows more (O-KID0). Everything stays on the device. French and Spanish. Today's adventure, five games, rhymes and storybooks, the sticker book, the parental gate, the fox. | W8 | 18 Dec, if its checklist is green |
| Language switch-ons | Dutch, Swedish, Romanian, Indonesian, Danish, Norwegian (W8); Polish, Turkish, Finnish, Czech, Hungarian, Catalan (W9); Croatian, Slovak, Malay, Vietnamese, Tagalog, Afrikaans (W10); Galician, Cebuano, Swahili, Hausa, isiZulu (W11). No app update, provided the open language registry shipped in 1.0. If QA-3 holds it back, these arrive with 1.1. | none | 18–21 Dec |
| **Okiri 1.1** | The paywall with three plans, Read core, Kiri as specified, the small promised features. | W13, after 1.0 is approved | 23 Dec |
| Web | `okiri.app/teacher`, the parent dashboard and HQ sections deploy as each passes (W8–W19). | none | |
| **Okiri Kids 1.1** | The Kids backend, parent account and consent, the parent dashboard, five more games, the fox in full, kid-safe speech, bedtime and learn-together modes, offline packs. | W19 | 29 Dec |
| **Okiri 1.2** | The college class layer, the speaking journal, the own talk pipeline for French and Spanish, Russian, Greek and Korean. | W20 | 30 Dec |
| **Okiri 1.3, Kids 1.2** | Hindi, Japanese, Chinese, Arabic, Amharic; the seven low-resource languages that have passed; family; library depth; the 13–17 band and the Kids classroom route if Apple and ElevenLabs have cleared them. | W26 | 5 Jan |
| **Okiri 2.0, Kids 2.0** | All 44 languages at their final milestone or a recorded exception; speaking and pronunciation in every language; the interface in six native languages; Kids content in every language. | W35 | 14 Jan |

### 4.2 Phases and their exit gates

| Phase | Waves | Exit gate |
|---|---|---|
| 0. The push | 9–10 Dec | Whatever is verified is on `main`; everything else has a handover line. |
| 1. One trunk, French through every gate, the language machine | W1–W3 | `main` builds in Xcode for both targets and deploys by script. French passes C1–C6, R1–R7 and Q1–Q6 with lessons in production. Spanish, German, Italian and Brazilian Portuguese have been through the onboarding kit. The owner has run a build on a phone. |
| 2. Okiri 1.0 to App Review, with the Kids 1.0 lane | W4–W7, Kids to W8 | Okiri 1.0 is "Waiting for Review". The YouTube application is true of the submitted build and is sent once the owner has stopped the caption pulls (O-YT2). A Kids 1.0 candidate exists. |
| 3. The review window, launch, money and reach | W8–W13 | Okiri 1.0 is live with store mode on. 28 languages are at L2. The paywall passes its sandbox cases. Okiri 1.1 is submitted. |
| 4. Schools, families, voice and scripts | W14–W25 | The teacher and parent dashboards are live. Kids 1.1 and Okiri 1.2 are submitted. Every language except English is at L2 or has a recorded exception; English needs the interface in another language and follows in W26. The own talk pipeline serves every language whose numbers pass. |
| 5. Depth and completion | W26–W35 | All 44 languages are at L4 or have a recorded exception. The final audit is clean. Both 2.0 releases are submitted. |

### 4.3 Three calendars

| Milestone | Fast (a wave every day) | Steady (four waves a week after W7) | Expected (with the waits in §4.4) |
|---|---|---|---|
| Okiri 1.0 submitted | 17 Dec | 17 Dec | 17–22 Dec |
| Okiri 1.0 approved | 19 Dec | 21 Dec | late December to mid-January |
| Okiri Kids 1.0 submitted | 18 Dec | 18 Dec | when O-KID0 and O-EL1 are answered |
| 28 languages at L2 | 21 Dec | 24 Dec | first half of January |
| Okiri 1.1 submitted | 23 Dec | 28 Dec | mid-January |
| Okiri Kids 1.1 submitted | 29 Dec | 8 Jan | late January to February |
| Okiri 1.2 submitted | 30 Dec | 10 Jan | late January |
| 43 languages at L2 (all but English) | 1 Jan | 13 Jan | February |
| Okiri 1.3 and Kids 1.2 submitted | 5 Jan | 20 Jan | February |
| Both 2.0 releases submitted | 14 Jan | 5 Feb | late February to March 2027 |

The fast calendar is arithmetic: 35 waves, 35 days, no lost window, no rework, every outside answer on
time. Use it to order work, not to make promises. The expected column adds one rework wave in five, which
is what the first Okiri audit round already assumes, and the waits below.

### 4.4 The waits nobody in a session controls

| Wait | Starts | Published or observed time | What it holds | What carries on meanwhile |
|---|---|---|---|---|
| Apple Developer enrolment (O-APL1) | The day the owner applies | A day or two for an individual. An organisation needs a D-U-N-S number first; Apple publishes no duration. | STO-7, the first TestFlight build, both submissions | Everything that does not need a signed build |
| App Review, first submission | W7 | Apple's goal is 90% within 48 hours, and it says apps with little review history take longer. Apple has posted no holiday notice for 2026; in 2024 it warned of slower reviews on 20–26 December. | Launch, and Okiri 1.1 behind it | W8–W13 are built to be useful whatever the answer |
| App Review, Kids Category | W8 | No published time. The Kids choice is permanent once approved. | Kids launch | The Kids 1.1 lane |
| YouTube audit and quota extension (STO-12) | W7 | No service level; third-party reports say weeks to months. | Search and import volume beyond 100 searches and 10,000 units a day, for all languages together | Languages switch on inside the default quota, split by LNG-7; rights-clean sources (CNT-3 to CNT-5) carry the thin languages |
| ElevenLabs written approval for a product for under-18s (O-EL1) | Now | Unknown | Any ElevenLabs audio in Okiri Kids, and the teen band | The Kids build, with the on-device voice in test builds |
| Lawyer (O-LEG1) | Now | One to three weeks is usual | The children's privacy policy, consent method, school terms | Drafts, and the adult policy the owner self-certifies |
| Roster partners (O-SCH6) | W19 | Partner programmes review applications over weeks | SCH-17 | CSV import and class codes (SCH-3) |
| Rights-holder replies (CNT-10) | W34, earlier for any the owner wants sooner | Weeks, and many never answer | The sources in W36 | Public-domain and CC sources |

## 5. Critical path to the App Store submission

### 5.1 What Okiri 1.0 is

Okiri 1.0 is the 18+ app with no purchases: the feed, lessons from the library, Learn, Talk, Speak and Kiri
chat, in French and in each of Spanish, German, Italian and Brazilian Portuguese that passes acceptance.
A guest can use it; Sign in with Apple unlocks the paid-provider features. Store mode is the default in
every released build. It has no school screens, no paywall, no Read tab and no language beyond those five.

The Okiri items of W1 to W7 total **1,002–1,491 hours**. The longest chain inside them is eight items and
**196–296 hours**:

`INT-1` push ledger and landing (W1) → `ENG-1` engine tier-1 fixes (W1) → `ENG-3` store-mode engine (W3) →
`STO-3` stop Supadata on YouTube video (W4) → `QA-1` audit round (W5) → `QA-4` fix round (W6) → `STO-9`
TestFlight and the owner's device pass (W6) → `STO-11` submit (W7).

Four shorter chains join it and must not be late:

| Chain | Joins at | Why it is on the path |
|---|---|---|
| `INT-2` macOS build gate (W1) → `STO-8` screenshots and metadata kit (W4) → `STO-10` App Store Connect answers (W6) | `STO-11` | No Mac has compiled the integrated tree. Screenshots need a simulator build with seeded content. |
| `INT-3` hub fixes (W1) → `STO-2` store mode as the release default and `STO-4` guest copy (W4) | `QA-1` | The submitted binary must behave in review exactly as it will in the store. |
| Owner: enrolment → `STO-7` final identity (W4) | `STO-9` | Without a team there is no signed build, no TestFlight and no submission. |
| Owner: company details → `STO-6` legal site live (W4) | `STO-11` | App Store Connect requires a working privacy policy URL, and the YouTube form asks for a screenshot of it. |

The language chain (`LES-1` → `LNG-4` → `LNG-5` → `LNG-9` → the four languages → `QA-3`) decides how many
languages are in the first binary. It does not decide the date: if it is late, 1.0 ships in French.

### 5.2 What the owner must supply, and when

Dates are fast-calendar dates. A late input moves the submission day for day unless the row says otherwise.

| By | Input | Decision | Owner time |
|---|---|---|---|
| Today | Revoke the three keys in `expo/dist/` in the provider dashboards, and open the OpenRouter activity page | O-SEC1 | 15 min |
| Today | Apply for the Apple Developer Program. Choose individual or organisation: an organisation needs a D-U-N-S number first. | O-APL1 | 30 min, then Apple's wait |
| Today | Write to ElevenLabs about a product for under-18s, and send the lawyer the Kids questions | O-EL1, O-LEG1 | 30 min |
| 11 Dec (W1) | Fund OpenRouter on a key with a hard cap and a balance alert, and name the writer and judge models. This is a condition of submission: App Review will open Talk, Speak and Kiri. | O-LLM1, O-LLM2 | 20 min |
| 11 Dec (W1) | Approve or decline the import of checked lesson items written offline | O-LES1 | 5 min |
| 11 Dec (W1) | Run device checklist v1 on a build from `main` | STO-1 | 2 h |
| 13 Dec (W3) | Company details for `web/company.json`: legal name, postal address, support and privacy addresses | O-WEB1 | 15 min |
| 13 Dec (W3) | How a video gets a level when its captions may not be used | O-YT3 | 10 min |
| 14 Dec (W4) | Bundle IDs and names for both apps; iPhone only or iPad too | O-APL2, O-APL3 | 15 min |
| 14 Dec (W4) | Store mode as the release default; stop Supadata on YouTube video and purge what it produced | O-YT1, O-YT2 | 10 min |
| 14 Dec (W4) | The 18+ rating override, the first-run age statement, the Declared Age Range entitlement | O-AGE1 | 10 min |
| 14 Dec (W4) | How App Review signs in | O-APL4 | 5 min |
| 16 Dec (W6) | Run device checklist v2 on TestFlight; enter the privacy labels, age-rating answers, export compliance and review notes from the prepared sheet | STO-9, STO-10 | 4–5 h |
| 17 Dec (W7) | Submit; record the screencast for the YouTube form and send the form | STO-11, STO-12, O-YT4 | 2 h |
| W8–W13 | Answer App Review within hours | REV-1 | as needed |

### 5.3 What cannot be changed afterwards

| Property | Rule (Apple's documentation, read 9 December 2026) | What to do |
|---|---|---|
| Bundle ID | "You can't change this property after you upload a build." | Decide both bundle IDs before STO-7. The project still carries Rork's ID and a Kids placeholder derived from it. |
| SKU | Fixed when the app record is created. | Choose a neutral scheme, for example `okiri-ios` and `okiri-kids-ios`. |
| Kids Category | "You can't change this selection once your app is approved by App Review. The app and all subsequent updates will need to follow the Kids category guidelines." | Do not tick it until O-KID0 is settled. |
| Name | Editable until submission, then only with a new version. | Reserve both names when the records are created. Outside the Kids Category a name may not imply a children's audience. |
| Age rating and categories | Changed only with a new version. | Answer the questionnaire once, from the sheet STO-10 prepares, and use "Override to Higher Age Rating" for 18+. |
| Removing an app | The SKU cannot be reused, nor the bundle ID once a build was uploaded. | Never delete a record to fix a mistake; ask first. |
| Individual to organisation | By request to Apple; Apple support says the Team ID stays the same. No duration is published. | If the company will own the apps, enrol as the organisation now. |
| Two apps from one code base | Guideline 4.3(a): "Don't create multiple Bundle IDs of the same app." | Okiri Kids must look and behave like a different app, which it does. The Kids review notes say so (KID-10). |

### 5.4 If something slips

| What slips | Effect | What the plan does |
|---|---|---|
| No Apple team by 14 Dec | STO-7, STO-9 and the submission move day for day | Nothing else waits. Screenshots run on the simulator. |
| OpenRouter stays unfunded | No generated lessons, rewrites, Kiri or Talk replies | The import (O-LES1) gives French real lessons. The submission still waits: a reviewer who opens Talk must get an answer. |
| The four extra languages fail QA-3 | 1.0 ships in French | They are switched on later from the server if the open registry shipped, or arrive with 1.1. |
| QA-1 finds more than one wave of fixes | The buffer day, then day for day | Scope is cut by switch (`feature_off`), not by removing code the night before. |
| The feed is thin with store mode on | Fewer tap-to-learn videos in 1.0 | Store mode ships regardless. ENG-3 gives third-party video a level without captions; Okiri's own items, news and Discover carry tap-to-learn. |
| The legal pages are not live | No submission: the privacy URL is required | STO-6 needs only the owner's company details. |
| No answer on the caption pulls (O-YT2) | The App Store submission is not blocked. The YouTube application is: it cannot say the app uses only API data while the pulls run. | STO-3 lands the switch and the purge migration, both off. STO-12 waits for the owner's word. |

### 5.5 The earliest possible submission

A French-only 1.0 does not need W2 and W3. The release items of W4 and ENG-3 would run on 12 December, the
audit on 13 December, fixes on 14 December and the submission on 15 December.

I do not recommend it. The open language registry (LNG-1) rewrites 58 files; landing it after the audit
means auditing twice, and landing it after the submission means the first binary cannot switch a language on
without an update. The longer wait is App Review of a first app from a new account, not these two days.

### 5.6 Okiri Kids 1.0

The Kids lane runs in sessions J, K and L of W4 to W8 and shares no file with the Okiri sessions. Its ten
items total **270–402 hours**. The push's Kids session has already built part of them (§2.2); the lane
starts by subtracting that.

- **Build chain:** `KID-1` scope lock (W4) → `KID-2` shared engine in the Kids target and the safety lint
  (W4) → `KID-3` UI kit, audio prompts, profile picker, parental gate (W4) → `KID-4` Today's adventure and
  the parent area (W5) → `KID-6` five games and the sticker book (W6) → `KID-10` store pack and audit (W8).
- **Content chain:** `KID-1` → `KID-8` content pipeline with the kids suitability judge (W5) → `KID-9`
  French and Spanish content (W7) → `KID-10`.
- **Beside them:** `KID-5` rhyme and storybook players (W5), `KID-7` the fox (W6).

Kids 1.0 has no account, sends nothing about a child to any server, plays only stored Okiri audio, shows no
YouTube video and sells nothing. That is what lets it ship without verifiable parental consent.

Three answers decide whether it can be submitted in W8:

| Question | Why it blocks | If there is no answer by W8 |
|---|---|---|
| **O-KID0.** Which audience does the app declare? Apple's Kids Category has three bands, "5 and under, 6–8, or 9–11", and the choice is permanent. The handoff puts everyone under 18 in this app. | An app in the category is bound to its rules for good. An app outside it may not call itself "Kids". | Kids 1.0 is built for ages 4 to 12 and waits for the owner's choice of band before the record is created. The teen band (KID-15) waits for Apple's answer. |
| **O-EL1.** Does ElevenLabs approve Okiri Kids in writing? Its policy prohibits products "directed at individuals under 18 … unless we have assessed and approved them in writing", and the policy covers output. | Every Kids voice line is ElevenLabs output. | No ElevenLabs audio ships in Kids without the approval. The owner chooses between waiting and a temporary exception to the ElevenLabs rule that uses the iPhone's on-device voice, which the push's Kids session has built. I cannot make that choice by default: the rule is binding. |
| **O-LEG1.** The children's privacy policy and the notice of on-device speech recognition | Guideline 5.1.4 and COPPA's notice rule | The draft from KID-1 is published as the owner's own statement; the lawyer's review follows. |

## 6. Critical path to the complete product

### 6.1 What "complete" means here

| Area | The finish line |
|---|---|
| Languages | Each of the 44 is at L4 (§8.1): a course from A1 to C2 that passes the quality gate, a calibrated placement pool, speaking and pronunciation data, a Talk route, Kids content and a marketing account. Where the evidence cannot support a level, the language carries a recorded exception that says what is missing and why (O-LNG2). |
| Okiri | The feed, Learn, Read, Talk on the own pipeline, the speaking journal, pronunciation, Kiri, the paywall, the college class layer, and the interface in six native languages. |
| Okiri Kids | The app to its specs for every age band Apple and ElevenLabs allow, the parent account and dashboard, family seats, kid-safe speech, the classroom route, content in every language. |
| Schools | The teacher dashboard to its spec with moderation, standards, roster partners and the sales pack; school and university licences. |
| Content | Supply for every language inside the real quotas, rights-clean media beyond YouTube, the library at scale, Read with audio, comics. |
| Operations | HQ complete, the reliability layer drilled, feedback and crash triage, school-grade security under way. |
| Growth | An account set for every accepted language, outreach live, both newsletters. |
| Deferred by design (W36) | Self-hosted talk transport, recommender v2 and v3, and sources that need a contract or a platform's consent. They have triggers, not dates. |

### 6.2 The chains

The plan has 203 items, and its longest dependency chain is **12 items deep**. With unlimited sessions the
product would still need 12 waves. It takes 35 because of capacity: 23 of the 35 waves exist to fit the
hours, not the order. Usage sets the date, as the handoff says.

| Chain | Depth | Ends | Hours on the chain |
|---|---|---|---|
| **Languages to C2.** `INT-1` → `LES-1` → `LNG-4` → `LNG-9` → `LNG-es` → `QA-3` → `LNG-W2` → `LNG-L3a` → `LNG-L4a` → `LNG-L4b` → `QA-8` → `STO-16` | 12 | W35 | 667–1,123 |
| **Kids and family.** `INT-2` → `KID-2` → `KID-3` → `KID-4` → `KID-6` → `KID-10` → `KID-11` → `KID-12` → `PAR-1` → `PAR-2a` → `PAR-2b` → `STO-15` | 12 | W26 | 482–698 |
| **Marketing in every language.** `LNG-es` → `MKT-2` → `MKT-3` → `MKT-4a` → `MKT-4b` → `MKT-4c` → `MKT-4d` | 11 | W32 | 411–614 |
| **Speaking in every language.** … `LNG-W2` → `LNG-L3a` → `SPK-3` → `SPK-7` | 10 | W32 | 511–812 |
| **Teen band and Kids classroom.** … `KID-10` → `KID-11` → `SCH-2` → `KID-15` | 9 | W23 | 304–462 |
| **Scripts and overlays.** `LNG-1` → `LNG-3` → `SCR-1` → `SCR-6` → `SCR-2` → `LNG-L3b` → `NAT-5` | 8 | W29 | 434–727 |
| **Own talk pipeline.** `OPS-1` → `MED-0` → `VOX-1` → `VOX-2` → `VOX-3` → `VOX-4` → `VOX-5` → `VOX-7` | 8 | W32 | 264–346 |
| **Kids content in every language.** `OPS-1` → `MED-0` → `MED-1` → `LIB-2` → `KID-17` → `KID-18a` → `KID-18b` | 7 | W32 | 424–750 |
| **Schools.** `INT-1` → `SCH-1` → `SCH-3` → `SCH-5` → `SCH-6` → `SCH-12` → `SCH-17` | 7 | W24 | 217–313 |
| **Low-resource languages.** … `LNG-9` → `LNG-LR1` → `LNG-LR2` | 6 | W22 | 402–593 |

### 6.3 What is really critical

1. **The language machine in W2.** Five of the ten chains pass through `LNG-1`, `LNG-3`, `LNG-4` or
   `LNG-9`. If W2 slips, everything behind Phase 2 slips with it. W2 is also the wave with the most hot-file
   risk, so it gets no other work.
2. **The workers and their host (`MED-0`, `MED-1`, W8–W10).** The library, book audio, own recognition,
   moderation, kid-safe speech and the low-resource languages all wait for them. They need the owner's
   choice of host (O-VOX3) by W8.
3. **Depth for 43 languages (W26–W31).** It is the largest block that cannot start early: it needs the
   batches at L2 and the placement contracts (`ENG-6`). It is also the least certain number in the plan
   (§3.5).
4. **Four outside answers.** The YouTube audit limits how much third-party video 44 languages can have. The
   ElevenLabs answer decides Kids audio and the teen band. Apple's answer on the Kids band decides who
   Okiri Kids may serve. The roster partners decide `SCH-17`. Ask all four at the earliest date shown in
   §4.4; none of them costs agent-hours to ask.

### 6.4 Where there is slack

Marketing beyond the French proof, HQ beyond v2, the money items after the paywall, the teacher extras of
W24, comics and the retention work of W33 can all move later without moving a release. If usage runs short,
shed in this order: W34's growth kit and HQ sections, W24's teacher extras, W25's library runs 2 and 3,
W33's web checkout and offers. Do not shed audit rounds, the language gates or the Kids compliance items.

### 6.5 What the finished product will honestly not contain

- **C1–C2 for every language.** The Lingala brief itself says C1–C2 is out of reach on the evidence
  available. Expect recorded exceptions above B2 for Lingala, Twi, Cape Verdean Creole, Jamaican Patwa and
  Nigerian Pidgin, and possibly Somali and Haitian Creole. LNG-L4b records each one.
- **A voice for a language ElevenLabs does not serve.** The acceptance suite's R4 fails today for Haitian
  Creole, Nigerian Pidgin, Twi and Cape Verdean Creole: none is in ElevenLabs' published language lists.
  VOX-9 tests what the current models actually do with each. The rules allow no other voice. A language
  that fails the voice test ships without Talk and without spoken lines, or does not ship, until ElevenLabs
  supports it or the owner rules otherwise (O-EL2).
- **Tap-to-learn on third-party YouTube video.** Store mode is permanent. Tap-to-learn lives on Okiri's own
  items, licensed and public-domain media, news and books.
- **The W36 items**, until their triggers arrive.

## 7. The work, wave by wave

**How to read the tables.**

- Every wave has an **exit gate**, an **item table** and a **session layout**.
- **Hours** are landed agent-hours, low to high (§1.2).
- **Depends on** lists item IDs. A dependency in the same wave means the two are sequenced inside the wave:
  the second starts when the first hands over.
- **Owner input** names the decision in §9, or the thing only the owner can do.
- **Done when** is the item's acceptance line. The definition of done in §1.5 applies on top of it.
- In the layout, **Owns** names the files only that session edits in that wave. A letter range such as
  "A–C" means the item is split across those sessions by language or by area, in the order the title lists
  them.
- The integrator and the verifier-deployer work in every wave (§1.4). They appear in a layout only when
  they also hold a named item.
- No path is owned by two sessions in the same wave, and no session carries more than about 70 hours at
  the midpoint. A session of that size runs most of its work in subagents.
- Paths marked "(new)" do not exist yet. The others are as on `main` or on the push branches on 9 December;
  INT-1 corrects them against what actually landed.

**Item prefixes.** `INT` integration · `SEC` security · `REL` reliability · `OPS` operations · `ENG` engine ·
`LES` lessons · `LNG` languages · `SCR` script languages · `NAT` native-language interface · `STO` store ·
`QA` audit and fix rounds · `REV` review on-call · `KID` Okiri Kids · `PAR` parents and family · `AGE` age
tags · `SCH` schools · `COL` college · `BIZ` school business · `HQ` Okiri HQ · `VOX` voice and talk · `SPK`
speaking and pronunciation · `MED` workers and media host · `CNT` content supply · `LIB` library · `RD` Read
and comics · `PAY` money · `MKT` marketing · `OUT` outreach · `NL` newsletters · `KIR` Kiri · `FEA` smaller
features.

### 7.1 Phase 1: one trunk, French through every gate, the language machine

**Waves:** W1–W3. **Fast calendar:** 11–13 Dec. **Steady calendar ends:** 13 Dec. **Hours:** 609–911.

The push ends with branches; this phase ends with one trunk that builds on a Mac, a French course that passes every gate the push defined, and a way to add a language without editing code. Nothing in Phase 2 is safe to start in the hot files until W1's exit gate is met. The owner's inputs for the submission (Apple team, bundle ID, company details) are due during this phase; STO-6 and STO-7 start in whatever wave is running the hour those inputs arrive.

#### W1 · Close the push (11 Dec) · 165–243 h

**Exit gate.** `main` is the single trunk, builds in Xcode for both targets and deploys by script; French lessons exist in production; the owner has run a build on a phone.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **INT-1** | Write the push ledger (landed, bounced, superseded) in `docs/session-state.md`; land what is left of the push in the fixed order; mark the eight superseded Codex branches | 12–18 | — | — | `main` holds every push branch that passed its checks; each bounced branch has a reason and an item in this plan |
| **INT-4** | Migration ledger `backend/migrations/LEDGER.md`, the per-wave reservation table, and a check that compares the files with the live history | 3–4 | — | — | The check runs in CI; drift between the repository and production is zero or listed |
| **OPS-2** | Reconcile production with `main`: lexicon version, regenerated types, leftover functions removed, legacy rows decided; a staging project or Supabase branch for pre-deploy runs | 4–6 | OPS-1 | O-OPS2 | The drift check reports zero; the pg-checks run against staging |
| **INT-2** | macOS build gate in CI: `push` triggers for `main`, `integration/**` and `claude/w*`; `build-for-testing` for Okiri, Okiri Kids and the school configuration; the whole verifier list on Linux with pinned Deno and Postgres 17; a secret scan | 10–14 | — | O-CI1 | A red Apple build or a found secret blocks the fast-forward; the first green run on `main` is recorded |
| **SEC-1** | Close the key leak: old keys revoked by the owner; `expo/dist/` removed with the owner's approval; ignore rules; history purge or private repository; a lint that fails if `Config.swift` references a paid-provider key; a `strings` check of the built binary | 4–6 | — | O-SEC1 | Provider dashboards show the old keys revoked; the scan is clean on every kept branch; the binary holds only the Supabase URL and anon key |
| **INT-3** | Hub fixes still open from §10.3: closure ternaries, the SwiftUI import in an engine file, search topics and history migration, one activation token, span-capture duplicates, the IME nil path | 12–18 | INT-1 | — | Closure-ternary grep is empty; the search-topic and taste goldens pass; the Xcode build is green |
| **STO-1** | First device build from `main` and the owner's device checklist v1: the 16 UX device checks, Talk, Speak, the IME field, store mode on and off | 4–6 | INT-2, INT-3 | Owner runs it (2 h) | The checklist is filed in `docs/launch-kit/`; every failure has an item |
| **OPS-1** | Deploy pipeline in the repository: bundle, deploy, read-back compare, smoke matrix, changed-function detection, a migration runner with checksums and a destructive-change gate, a generated deploy record, function rollback, a drift check | 18–26 | — | — | One command deploys a function set from `main` and writes the record; one rollback is rehearsed |
| **LES-1** | Lesson pipeline v2 landed and measured: replay of all 366 stored candidates, a golden set per item type, the writer behind an adapter, a judge from a second model family, larger token ceilings, LLM errors recorded | 20–30 | INT-1 | O-LLM1, O-LLM2 | Pass rate ≥ 80% per item type on the golden set with the chosen production writer; the judge has run on ≥ 200 items; no swallowed error |
| **LES-2** | Fill the French library: core packs for bands 1–4, one micro lesson per authored A1–B1 concept, and an import path that puts offline-written items through the same checks | 12–18 | LES-1, LNG-0 | O-LES1 | `lesson_library` holds ≥ 96 French packs and ≥ 110 micro lessons, each with a judge verdict; a guest sees a core pack in the feed |
| **ENG-1** | Engine tier-1 device fixes from the accuracy audit: level ratchet and demotion, the unplaced default, the placement staircase, guess-corrected mastery, same-sitting review compounding, order- and length-dependent taste, the two-tap domain mute | 30–45 | INT-1 | — | The tier-1 goldens pass without `withKnownIssue`; the full harness is green |
| **ENG-2** | Engine backend fixes: the page tail keeps news, official, Discover, search and vocabulary items; `œ`/`æ` folding; clitic lemmatisation; server-side dislikes; the outlet-name guard | 12–18 | INT-1 | — | ≥ 30 of the 33 backend goldens are met; deployed and smoke-checked |
| **LNG-0** | French as the reference language: `docs/curriculum/fr.md` generated from the Swift taxonomy; C1–C6 for `fr`; `lexiconVersion: 1` deployed and lexical profiles backfilled; flag lists by two AI reviews; `feed_ready` set by the gate | 14–20 | INT-1, OPS-1 | O-LNG1 | The acceptance row for `fr` passes C1–C6 and R1–R7; ≥ 150 ready French videos carry a lexical profile |
| **REL-1** | Deploy reliability v1 (migration 0037, `health_smoke`); alert delivery to the owner; provider balance polling so that a 402 is warned of in advance; provider hard limits set | 10–14 | INT-1 | O-OPS1, O-LLM1 | A forced 401 fails over to the standby key; a simulated low balance raises an alert within 15 minutes |

| Session | Branch | Items | Owns |
|---|---|---|---|
| Integrator | `integration/w01` | INT-1, INT-4 | `docs/session-state.md`, merge commits only; `backend/migrations/LEDGER.md`, `backend/tools/pg-check/` |
| Verifier-deployer | deploys from `main` | OPS-2 | production and staging only; `backend/types.ts` |
| A | `claude/w01-int-a` | INT-2, SEC-1 | `.github/workflows/`, `ios/tools/ci/` (new); `.gitignore`, `ios/Okiri/Config.swift`, `ios/tools/secret-scan/` (new); the `expo/` removal is the owner's |
| B | `claude/w01-int-b` | INT-3, STO-1 | `ios/Okiri/Views/{DeckView,ContentScreens,WatchPlayerView}.swift`, `Services/{TalkCallAudio,SearchHistory,PoolFeedService}.swift`; the `AppStore.capture()` fix goes to session E as a patch; `docs/launch-kit/device-checklist.md` (new) |
| C | `claude/w01-ops-c` | OPS-1 | `backend/tools/deploy/` (new), `docs/deploy-*.md` |
| D | `claude/w01-les-d` | LES-1, LES-2 | `_shared/lesson_*`, `lesson_prompts.ts`, `lesson_checks.ts`, `backend/tools/lesson-eval/` (new); data loads; `backend/tools/lesson-import/` (new) |
| E | `claude/w01-eng-e` | ENG-1 | `ios/Okiri/Models/{FSRS,Concept,FeedTaste}.swift`, `Services/{AssessmentService,MasteryRule}.swift`, `State/AppStore.swift` (hot, this session only) |
| F | `claude/w01-eng-f` | ENG-2 | `_shared/{official_accounts,first_open,reverse,lemmatise}.ts`, `_shared/lang/fr.ts`, `backend/tools/lexicon/` |
| G | `claude/w01-lng-g` | LNG-0 | `docs/curriculum/**/fr.md`, `_shared/config.ts` (`fr` block), `ios/tools/frequency-flags/` |
| H | `claude/w01-rel-h` | REL-1 | `backend/supabase/functions/{health_smoke,_shared/proxy.ts}`, `docs/reliability-layer.md` |

**Migrations reserved:** 0090–0094. **Hot files and notes:** `AppStore.swift` belongs to session E; `project.pbxproj` to the integrator.

#### W2 · The language machine (12 Dec) · 224–328 h

**Exit gate.** A second language can be added with a manifest and data and no code edit; the library teaches from the concept map.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LNG-1** | Open the language registry on the device: target languages as data, language-neutral field names with decode aliases, the 233 French hard-codings removed, `language_lint` over all product Swift and inside `run.sh` | 35–50 | INT-1 | O-LNG4 | Lint baseline 0 over all 270 files; a synthetic second language runs the Learn path in the harness; Xcode build green |
| **LNG-2** | One manifest per language that generates the device config, `CONFIG.languages`, the `languages` row and the voice and recogniser tables; the alias table (`pt-BR`/`pt`, `nb`/`no`, `tl`/`fil`, `tw`/`ak`, `zh`); `originalsLanguages` set to the 44 | 20–30 | — | O-LNG4 | Editing one manifest changes all four outputs; R1–R2 pass for a gated test language |
| **LNG-3** | Concept maps as data: a bundle format (the seven fields plus recognition-only, script and gate flags), an exporter from `docs/curriculum/<code>.md`, a per-language loader that replaces the French-only call sites, base sets, graph tests, French in the same format | 45–65 | LNG-1 | O-LNG5 | The app loads the `es` map in the harness; no call site reads a French-only taxonomy; French ids are unchanged |
| **LNG-4** | The lesson library becomes the source of teaching material: writer and judge receive the map's description, notes, variety and contrast lines; item shapes for probes, teaching cards, Say-it and scenes; a lexicon attestation check; rules for scripts without spaces | 35–50 | LES-1 | — | A generated `es` micro lesson cites its concept brief; an item with a word missing from the lexicon is rejected |
| **LNG-5** | Device wiring of the library: `LessonLibraryClient` in the feed and in Learn; library items count as teachable; `lesson_set` feeds full lessons; the placement ceiling rises above B2 | 35–55 | LNG-3, LNG-4 | — | With the bundled file removed in a test build, French A1 is still taught from the library |
| **LNG-6** | Lexicon pipeline beyond Lexique: source adapters, a licence allow-list read from each frequency plan's gate block, loading through the deploy pipeline, per-language sanity checks, flag lists by two AI reviews | 16–24 | OPS-1 | O-LNG3 | `seed_lexicon.sh es` builds and loads from a pinned, licence-checked source with no throwaway function |
| **LNG-7** | Per-language scheduling and quota: jobs take a language; YouTube units and the 100-search bucket are split by language; two-bucket quota accounting; enrichment ordered by starter band | 18–26 | — | — | Two languages ingest on one key inside the caps for 24 hours; the ledger shows both buckets |
| **LNG-8** | Runtime acceptance, live half: a per-language smoke (feed fills at level, nothing in the wrong language, lessons and packs exist, voice plays, recognition answers, placement runs); promotion from gated to learnable by remote config; JSON for HQ | 20–28 | REL-1 | — | `acceptance.py --live fr` passes against production; a failing check hides the language in the picker within one config refresh |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w02-lng-a` | LNG-1 | `ios/Okiri/Models/{LanguagePair,TargetLanguageConfig,GapItem}.swift`, every Swift file the lint names, `ios/tools/language_lint.py` |
| B | `claude/w02-lng-b` | LNG-2 | `languages/manifest/` (new), `backend/tools/manifest/` (new), generated blocks in `config.ts` and `TargetLanguageConfig.swift` |
| C | `claude/w02-lng-c` | LNG-3 | `ios/Okiri/Models/ConceptTaxonomy.swift`, `Resources/ConceptMaps/` (new), `docs/curriculum/validate.py`, `ios/tools/curriculum/` |
| D | `claude/w02-lng-d` | LNG-4 | `_shared/lesson_{prompts,checks,library}.ts`, `_shared/concept_briefs.ts` (new) |
| E | `claude/w02-lng-e` | LNG-5 | `ios/Okiri/Services/{LessonLibrary*,FeedModel,LessonService}.swift`, `Views/Lesson/` |
| F | `claude/w02-lng-f` | LNG-6 | `backend/tools/lexicon/` |
| G | `claude/w02-lng-g` | LNG-7 | `backend/migrations/` (cron), `_shared/quota.ts`, `ingest/`, `enrich/`, `refresh/` |
| H | `claude/w02-lng-h` | LNG-8 | `ios/tools/languages/acceptance.py`, `backend/tools/acceptance/` (new), `remote-config/` |

**Migrations reserved:** 0095–0099. **Hot files and notes:** `LanguagePair.swift`, `TargetLanguageConfig.swift` and `GapItem.swift` belong to session A; `config.ts` language blocks to B; `lesson_*` to D; `FeedModel.swift` to E.

#### W3 · First four languages (13 Dec) · 220–340 h

**Exit gate.** Spanish, German, Italian and Brazilian Portuguese pass every gate at A1–A2, or are held with reasons; the engine passes its gates in the store-mode variant.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LNG-9** | Language onboarding kit: one command that runs manifest → lexicon → tokeniser plug-in → seeds → AI-written query bank → automatic starter set (36 items × 3 bands) → voice pick with a TTS→ASR check → placement bank → starter lessons and packs → acceptance | 25–35 | LNG-2, LNG-4, LNG-6, LNG-8 | — | The kit takes `es` from gated to a full acceptance report with no hand edit outside the manifest |
| **LNG-es** | Spanish to L2 (the first language through the factory) | 35–55 | LNG-9, LNG-5 | O-LNG1 | C1–C6, R1–R7 and Q1–Q6 at A1–A2 pass; live acceptance green for 48 hours; switched on by config |
| **LNG-de** | German to L2 | 20–35 | LNG-9, LNG-5 | — | As LNG-es |
| **LNG-it** | Italian to L2 | 20–35 | LNG-9, LNG-5 | — | As LNG-es |
| **LNG-pt** | Brazilian Portuguese to L2 | 20–35 | LNG-9, LNG-5 | — | As LNG-es |
| **ENG-3** | Store-mode engine: a level and clip-window signal for third-party YouTube video without caption text (channel and creator priors, metadata features, "too hard / too easy", skip calibration); source tags on every caption-derived row; a store-mode variant of the feed simulation | 25–40 | ENG-1 | O-YT3 | Every simulation gate that passes today also passes in the store-mode variant, or is re-baselined in the gate ledger |
| **CNT-1** | Vet the content, not the list: per-video vetting, automatic channel standing, the approved-channel gate removed; a quota-aware import of the 410 channel seeds; per-domain news vetting with a cached verdict and the owner's block list; the 342 outlet seeds | 45–60 | LNG-7 | — | A new channel's video reaches the pool with no owner action; an `excluded` handle makes the import fail loudly |
| **LES-3** | Content schema for the rest of the map: situational fields (`whenToUse`, `situation`, `frame`), `ask`/`options` on items, the mediation task format; the content file split by band and language with lazy loading | 30–45 | LNG-3 | — | The validator accepts the new shapes; the 1.12 MB file is no longer loaded whole |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w03-lng-a` | LNG-9 | `backend/tools/onboard-language/` (new) |
| B | `claude/w03-lng-b` | LNG-es | `languages/manifest/es.*`, `_shared/lang/es.ts`, `docs/curriculum/**/es.md`, data loads |
| C | `claude/w03-lng-c` | LNG-de | the same paths for `de` |
| D | `claude/w03-lng-d` | LNG-it | the same paths for `it` |
| E | `claude/w03-lng-e` | LNG-pt | the same paths for `pt-BR` |
| F | `claude/w03-eng-f` | ENG-3 | `_shared/difficulty.ts`, `enrich/`, `ios/OkiriTests/FeedSim/`, `Services/Comprehensibility.swift` |
| G | `claude/w03-cnt-g` | CNT-1 | `_shared/{vetting,channel_standing,news_domains}.ts` (new), `ingest/`, `news_ingest/`, `backend/seed/` |
| H | `claude/w03-les-h` | LES-3 | `ios/Okiri/Resources/FoundationContent*`, `ios/tools/validate_foundation_content.py`, `Services/FoundationContentLoader.swift` |

**Migrations reserved:** 0100–0104. **Hot files and notes:** Language sessions touch only their own language's files; the kit (A) is frozen once B starts.

### 7.2 Phase 2: Okiri 1.0 to App Review, with the Okiri Kids 1.0 lane

**Waves:** W4–W7 (Kids lane to W8). **Fast calendar:** 14–17 Dec. **Steady calendar ends:** 17 Dec. **Hours:** 633–937.

Four waves take Okiri 1.0 to App Review: release behaviour, an audit, a fix round, the submission. Three more sessions (J, K, L) run the Okiri Kids 1.0 lane beside them in the same waves; the Kids lane shares no file with the Okiri sessions. Kids is submitted in W8 if its checklist is green, and in the first wave after it turns green otherwise. Hours for the Kids items are for the whole item; subtract what the push's Kids session landed.

#### W4 · Release behaviour (14 Dec) · 205–295 h

**Exit gate.** A TestFlight build behaves as the YouTube application will describe it; the legal pages are live; the final identity is in place.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **STO-2** | Store mode as the release default: on for TestFlight, sandbox and unknown channels; `fs:0` and `disablekb:1` dropped; the made-for-kids filter on the app fallback, or the fallback retired; Okiri-hosted media plays with tap-to-learn in store mode | 8–12 | INT-3 | O-YT1 | A TestFlight build shows YouTube's own captions, nothing over the player, a "Watch on YouTube" link and a player ≥ 200 pt; the owner's device session is recorded |
| **STO-3** | Stop Supadata on YouTube video: `enrich` and `lessons` gated; rejected channels' data deleted within 30 days; the API key in a header; the purge migration for `video_captions`, `transcript_cache` and tagged derived rows written and held | 8–12 | ENG-3 | O-YT2 | With the owner's go: no Supadata call for a YouTube id in 24 hours of logs. Without it: the switch and the held purge pass on staging, and STO-12 waits. Either way the purge dry run lists every tagged row |
| **STO-4** | Guests and copy: sign-in prompts instead of "not available in this build" on Talk, Speak, Kiri, glosses and caption translation; the guest feed fallback; "Okiri Beta" and subscription wording removed for the open launch | 10–14 | INT-3 | — | A signed-out reviewer meets no dead end; a search finds no beta or subscription copy |
| **STO-5** | 18+: a first-run age statement, the declared age range honoured, a pointer to Okiri Kids; policy, terms, kit and guardrail audience at 18+; a terms version bump with re-acceptance | 8–12 | — | O-AGE1 | A declared minor cannot pass; documents and code agree on 18+ |
| **STO-6** | Legal site live: `company.json`, the full build deployed, a privacy link on the home page, policy corrections (web search through Perplexity, the Rork path removed, speech-worker wording, vendors named), the takedown table and rights text | 10–14 | — | O-WEB1, O-LEG1 | `/privacy`, `/terms`, `/support` and `/delete-account` return 200; the policy names every data flow in the audit |
| **STO-7** | Final identity: team and bundle ID in the project, the Supabase Apple provider and the YouTube origin; the Sign in with Apple key and `apple-notifications`; speech-worker per-user deletion; Rork checked to sign custom IDs and two targets | 6–9 | — | O-APL1, O-APL2, O-APL3 | An archive signed with the final ID installs from TestFlight; Sign in with Apple and deletion work on it |
| **STO-8** | Screenshot pipeline on the macOS runner with seeded content; a store metadata kit with a limits linter, held to wired languages and free of subscription claims; review notes for guest mode plus Sign in with Apple | 12–18 | INT-2 | O-APL4 | Screenshots regenerate from one command; the linter passes for every locale kept |
| **SEC-2** | Security launch items: the `events` throttle, CAPTCHA and custom SMTP, `net.*`/`cron.*` grants, throttled public reads, server-built prompts in `llm-proxy`, server-measured speech duration, a per-user cap on shared-voice misses and a server check that the shared tier voices only known fixed text, slug validation, the anonymous-abuse fixes, advisor clean-up | 30–40 | — | — | Every finding in `security-audit-2026-12-08.md` and the store audit's security rows is closed or accepted in writing |
| **REL-2** | Hourly live smoke per language wired to alerts; kill switches completed (server `feature_off`, per-language off, forced update, maintenance banner, history); point-in-time recovery on, with one restore rehearsed; the incident runbook | 22–32 | REL-1, LNG-8 | O-OPS2 | Every switch flips within 30 seconds with no dead card; the restore rehearsal is timed and recorded |
| **ENG-4** | Gate ledger and measurement: a multi-seed feed simulation with intervals, the 60-day suite recorded, G5 gated, reachable bars agreed for G4 and G8, remote ranker config, a 5% holdout, value terms logged on impressions | 35–50 | ENG-1, ENG-3 | O-ENG1 | One ledger lists every gate with its state and seed count; no expected-to-fail marker is left without an owner-approved bar |
| **KID-1** | Kids 1.0 scope lock: both Kids specs rewritten to the 18+ and AI-only decisions; a local-only data model; drafts of the children's privacy policy, notices, retention policy, security programme and DPIA; the letters to Apple and ElevenLabs for the owner to send | 14–20 | — | O-KID0, O-EL1, O-LEG1 | One Kids 1.0 contract that names every data flow; both letters sent |
| **KID-2** | The shared engine inside the Kids target with no behaviour change in Okiri; the Kids safety lint (no SDK, an egress allow-list, no third-party host); the Kids privacy manifest; macOS CI for the Kids scheme | 20–30 | INT-2 | — | Okiri's harness is unchanged and green; the lint fails the build on any analytics or advertising SDK |
| **KID-3** | Kids UI kit, audio prompts, the local profile picker, and the parental gate before links, purchases, permissions and the parent area | 22–32 | KID-2 | — | Every link-out, the microphone prompt and the parent area sit behind the gate in a UI test |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w04-sto-a` | STO-2 | `ios/Okiri/Services/{StoreMode,RemoteConfigLaunch,YouTubeService,NativeClipPlayer}.swift`, `Models/RemoteConfig.swift` |
| B | `claude/w04-sto-b` | STO-3 | `enrich/`, `lessons/`, `_shared/lesson_store.ts`, `refresh/`, one held migration |
| C | `claude/w04-sto-c` | STO-4, STO-5 | `ios/Okiri/Services/{TalkSupport,FeatureGate,PaywallPolicy,TranslationService}.swift`, `Views/{ConverseView,ProfileView}.swift`, `Models/WatchCatalog.swift`; `ios/Okiri/Views/WelcomeView.swift`, `Services/AgeSignal.swift` (new), `docs/legal/terms.md`, `docs/app-store-submission-kit.md` |
| D | `claude/w04-sto-d` | STO-6, STO-7 | `web/` (legal pages, `company.json`), `docs/legal/privacy-policy.md`, one migration (takedown); `ios/Okiri.xcodeproj` (hot, this session only), `backend/supabase/functions/apple-notifications/` (new) |
| E | `claude/w04-sto-e` | STO-8 | `.github/workflows/screenshots.yml` (new), `marketing/aso/` (new), `ios/OkiriUITests/` |
| F | `claude/w04-sec-f` | SEC-2 | `events/`, `_shared/{anon_limits,availability,proxy,tts_routing}.ts`, `llm-proxy/`, `stt-proxy/`, one migration |
| G | `claude/w04-rel-g` | REL-2 | `_shared/ops_flags.ts` (new), `ios/Okiri/Services/RemoteFlags.swift` (new), `docs/runbook.md` (new) |
| H | `claude/w04-eng-h` | ENG-4 | `ios/OkiriTests/FeedSim/`, `Services/RankerConfig.swift`, `docs/engine-gates.md` (new); event fields it needs go to session F as a patch |
| J | `claude/w04-kid-j` | KID-1 | `docs/okiri-kids-*.md`, `docs/legal/kids-*` (new) |
| K | `claude/w04-kid-k` | KID-2 | `ios/OkiriKids/Engine/`, `ios/tools/kidsbuild/`, `ios/tools/kids_safety_lint.py` |
| L | `claude/w04-kid-l` | KID-3 | `ios/OkiriKids/Views/`, `ios/OkiriKids/Gate/` (the parental gate) |

**Migrations reserved:** 0105–0109. **Hot files and notes:** `project.pbxproj` belongs to session D; `FeedModel.swift` is frozen except for H.

#### W5 · Audit (15 Dec) · 168–244 h

**Exit gate.** The findings ledger is complete; drills and the load test are recorded; the day-one language list is decided.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **QA-1** | Audit round 1 of the release candidate with the generalised audit workflow: security and privacy re-audit, the App Store guideline checklist, accessibility (VoiceOver, Dynamic Type), offline and network loss, crash and memory, honesty of copy, privacy labels against manifest and code | 45–65 | STO-2, STO-3, STO-4, STO-5, SEC-2 | — | A findings ledger with three-lens refutation; every confirmed finding has an owning area |
| **QA-2** | Failure drills and load: revoke each primary key, exhaust a budget, flip every switch, fire every alert once; a load test of `feed`, `captions` and `events` at an agreed launch-day target | 14–20 | REL-2 | — | The drill log shows failover and an alert for each provider; p95 is inside the target at the test load |
| **QA-3** | Acceptance run for every language proposed for day one, and the decision whether the open language registry ships in 1.0 or waits for 1.1 | 15–25 | LNG-es, LNG-de, LNG-it, LNG-pt | O-LNG1 | The acceptance report is committed; a language that fails stays gated; the registry decision is recorded |
| **KID-8** | Kids content pipeline: the kid cut of Rhymes & tales, the CC BY storybook ingest with a licence filter, the kids suitability judge (two AI reviews), a kid core list of 300–500 words, the illustration library, pre-generated audio packs | 50–70 | KID-1 | O-EL1 | The ingest rejects anything that is not CC BY; no item is active without both reviews |
| **KID-4** | "Today's adventure": a bounded session with the sleep ending, local time limits, and a minimal parent area (PIN, limits, progress summary) | 26–38 | KID-3 | — | A session ends without autoplay or a countdown; more play needs the parent's setting |
| **KID-5** | Rhyme and storybook players with karaoke captions and the attribution panel | 18–26 | KID-3 | — | Each storybook shows its licence and credit; captions follow the audio |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–F | `claude/w05-qa-a-f` | QA-1 | read-only; `docs/audit-findings.md`, `docs/workflows/audit-round.js` |
| G | `claude/w05-qa-g` | QA-2 | `backend/tools/loadtest/` (new), `docs/drills/` (new) |
| H | `claude/w05-qa-h` | QA-3 | `docs/languages/acceptance-report.*` |
| J | `claude/w05-kid-j` | KID-8 | `ios/tools/kids/`, `marketing/ideas/data/rhymes/`, `backend/tools/kids-content/` (new) |
| K | `claude/w05-kid-k` | KID-4 | `ios/OkiriKids/Views/{Adventure,Parent}/` |
| L | `claude/w05-kid-l` | KID-5 | `ios/OkiriKids/Views/Players/` |

**Migrations reserved:** 0110–0114. **Hot files and notes:** Auditors do not edit product files.

#### W6 · Fix and second candidate (16 Dec) · 132–199 h

**Exit gate.** No open blocker; the owner's checklist is green on TestFlight.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **QA-4** | Fix round in disjoint-file waves by area, then the recheck | 60–90 | QA-1 | — | No open blocker or high finding; the recheck passes |
| **STO-9** | TestFlight build to the internal group; the owner's device checklist v2 (every surface, and store mode as a reviewer sees it); fixes | 10–16 | QA-4, STO-7 | Owner runs it (3 h) | The checklist is all green or waived in writing |
| **STO-10** | Final metadata, privacy label answers, age-rating answers, export compliance, the content-rights statement and review notes | 8–12 | STO-8 | Owner enters them | Two independent AI reviews of every non-English string; the label matches the manifest |
| **KID-7** | The fox: a canonical character sheet from the 12-pose reference, simple animations, one voice from stored Okiri lines; the `kidSafe` route plays stored lines only, enforced by a lint | 18–28 | KID-1 | O-KID2 | The owner has approved the sheet; no Kids code path calls a voice proxy |
| **KID-6** | Five games (listen and tap, memory match, sing-along, teach the fox, sentence blocks) and the sticker book | 36–53 | KID-4 | — | Each game uses engine items and proves words only by the two-day rule; no timers, lives or coins |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–F | `claude/w06-qa-a-f` | QA-4 | by area, disjoint files, as the audit assigns |
| G | `claude/w06-sto-g` | STO-9 | fixes only |
| H | `claude/w06-sto-h` | STO-10 | `marketing/aso/`, `docs/launch-kit/` |
| J | `claude/w06-kid-j` | KID-7 | `ios/OkiriKids/Assets.xcassets/`, `ios/OkiriKids/Platform/KidsAudio.swift` |
| K–L | `claude/w06-kid-k-l` | KID-6 | `ios/OkiriKids/Views/Games/`, `ios/OkiriKids/Engine/KidsGames.swift` |

**Migrations reserved:** 0115–0119. **Hot files and notes:** Fix sessions own the files the audit assigned to their area.

#### W7 · Submit Okiri (17 Dec, buffer 18 Dec) · 128–199 h

**Exit gate.** Okiri 1.0 is waiting for review; the YouTube application is ready to send.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **STO-11** | Submit Okiri 1.0: final candidate, upload, phased release, the review on-call rota | 6–10 | STO-9, STO-10 | Owner submits | "Waiting for Review" by 18 December |
| **STO-12** | The YouTube quota application rewritten to the true state and sized for the real language plan; the evidence pack; the owner records the screencast and submits | 6–9 | STO-2, STO-3, STO-6 | O-YT4 | Every statement in the form is true of the submitted build |
| **ENG-5** | Beginner and review track: beginner-band content beyond the starter set, the pre-teach card, graded pack-word checks, due reviews and topic affinity fed to the planner, a graded due-review card | 40–60 | ENG-4, LES-2 | — | G17b and G8 pass, or meet their re-baselined bars; a due word returns as a graded card |
| **LES-4** | Video, news and Discover tagged to concepts and to measured levels: concept tagging from lexical and pattern evidence, an independent level check on rewrites, an AI-rated difficulty set per language in place of hand calibration | 40–60 | LNG-4, ENG-3 | — | The feed can ask for media that exercises a named concept; a level that nothing measured is served as an estimate |
| **KID-9** | Kids content for the first two languages (French, Spanish): 30 rhymes, 50 storybooks and the kid core list each | 36–60 | KID-8 | O-KID4 | Both languages meet the counts with every item reviewed and credited |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w07-sto-a` | STO-11 | `docs/launch-kit/submission-1.0.md` (new) |
| B | `claude/w07-sto-b` | STO-12 | `docs/youtube-quota-application.md`, `docs/launch-kit/youtube-evidence/` (new) |
| C–D | `claude/w07-eng-c-d` | ENG-5 | `ios/Okiri/Services/{LearningSlotPlanner,FeedProving,PreTeach}.swift`, `Models/FeedItem.swift` |
| E–F | `claude/w07-les-e-f` | LES-4 | `_shared/{concept_tagging,difficulty}.ts`, `rewrite/`, `level_versions/` |
| J–K | `claude/w07-kid-j-k` | KID-9 | `ios/OkiriKids/Resources/KidsContent-{fr,es}.json` |

**Migrations reserved:** 0120–0124. **Hot files and notes:** Release branch frozen after the upload; engine and lesson work continues on `main`.

### 7.3 Phase 3: the review window, launch, money and reach

**Waves:** W8–W13. **Fast calendar:** 18–23 Dec. **Steady calendar ends:** 28 Dec. **Hours:** 1,519–2,308.

While Apple reviews, one session stays on call in every wave. The others switch on languages in batches (two languages per session), build the paywall for Okiri 1.1, start the content machine, prove the marketing pipeline live in French, and build outreach dry. Languages reach learners through the manifest and remote config, with no app update, provided the open registry shipped in 1.0 (decided in QA-3). Okiri 1.1 is submitted in W13, after 1.0 is approved.

#### W8 · Review window opens (18 Dec) · 324–505 h

**Exit gate.** Okiri Kids 1.0 is submitted if its checklist is green; six more languages are on; French marketing is live.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LNG-W2** | Language wave 2 to L2: Dutch, Swedish, Romanian, Indonesian, Danish, Norwegian Bokmål | 110–180 | LNG-9, QA-3 | — | Per language as LNG-es |
| **LNG-10** | The `lang-nlp` analyser service and the central text layer: analysers behind one interface (server-side only for GPL tools), NFC and locale casing, diacritic restoration, span tagging, neighbour-language and variety checks | 40–60 | MED-0 | O-LNG3 | A Polish and a Turkish sentence lemmatise through the service; a Czech sentence in a Slovak item is caught |
| **MED-0** | Host for the Python services (analyser now, speech and media workers later): a container host with deploy script, secrets and health checks | 6–10 | OPS-1 | O-VOX3 | The service answers a health check from an Edge Function |
| **MKT-1** | French live proof of the social pipeline: content gaps fixed, hosted review and picks endpoints, the Upload-Post webhook, the French profile connected, scheduled tasks, a first live week at one to three posts a day; the marketing site merged into okiri.app; the daily newsletter on with double opt-in | 38–56 | STO-6 | O-MKT1, O-MKT2, O-NL1 | Seven days of live posts with no guard alert; `official_items` is above zero in the app; the first newsletter is delivered |
| **PAY-1** | Paywall v2 specification and data model: the owner's decision sheet, the spec rewrite, entitlement model v2 (plans, the sources `web`, `class`, `family_seat`, fixtures, contract, Swift enum), revenue rows kept on account deletion | 30–44 | — | O-PAY1 | Fixtures v2 pass on device and server; no v1 plan name remains |
| **HQ-2** | HQ v2: health, unit economics, full controls per language and per app, the approvals queue, the alerts feed, the acceptance report view | 40–60 | REL-2, LNG-8 | O-HQ1 | Every kill switch flips from HQ with an audit row; the spend panel is within 15% of the provider bills |
| **REV-1** | Review on-call for both apps until approval (one session in every wave W8–W13): answer App Review within hours, the hotfix path, resubmission | 30–50 | STO-11 | Owner replies in App Store Connect | Each rejection is answered within 4 hours of receipt with a fix or a reply |
| **KID-10** | Kids store pack and audit: the `/kids` page and children's privacy policy, the label sheet, review notes that explain the parental gate, the age band, metadata, screenshots; the Kids audit round and fixes; submission | 30–45 | KID-6, KID-7, KID-9 | O-KID0, O-APL2, O-LEG1, O-EL1 | The Kids Category checklist is green; the lawyer has read the policy, or the owner has published it in writing as their own statement; "Waiting for Review" |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–C | `claude/w08-lng-a-c` | LNG-W2 | per-language paths for `nl sv ro id da nb` |
| D | `claude/w08-lng-d` | LNG-10, MED-0 | `lang-nlp/` (new service), `_shared/lang_nlp_client.ts` (new), `_shared/text_layer.ts` (new); `infra/` (new): container host, deploy script |
| E | `claude/w08-mkt-e` | MKT-1 | `marketing/{publish,review,site,languages}/`, `web/french/` (site merge) |
| F | `claude/w08-pay-f` | PAY-1 | `docs/monetization-spec.md`, `backend/migrations/` (entitlements v2), `_shared/entitlement_*`, `ios/Okiri/Models/Entitlement.swift` |
| G | `claude/w08-hq-g` | HQ-2 | `web/hq/`, `backend/supabase/functions/admin/` |
| H | `claude/w08-rev-h` | REV-1 | hotfixes only, through the integrator |
| J–L | `claude/w08-kid-j-l` | KID-10 | `web/kids/` (new), `docs/legal/kids-privacy.md`, `marketing/aso/kids/` |

**Migrations reserved:** 0125–0129. **Hot files and notes:** Language sessions take two languages each.

#### W9 · Money on the server, content for every language (19 Dec) · 248–376 h

**Exit gate.** Entitlements follow sandbox purchases; every wired language has its own news and Discover; crashes and feedback reach HQ.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LNG-W3** | Language wave 3 to L2: Polish, Turkish, Finnish, Czech, Hungarian, Catalan | 115–190 | LNG-10 | O-LNG3 | Per language as LNG-es |
| **PAY-2** | Paywall server: Apple JWS verification, store notifications, the reconcile job, `sync`, `startOpenWeek`, restore, enforcement by plan | 40–56 | PAY-1 | — | Sandbox notifications update entitlements idempotently; a free account gets 403 on a paid operation |
| **CNT-2** | Content supply for every wired language: the rewrite stack for all targets with an independent language-and-level check; local-language news and Discover; news pre-warming and the five-value licence tier; the topic classifier wired, with an AI double-judge audit | 55–80 | CNT-1, LES-4 | O-ENG2 | Each wired language has ≥ 20 current news items and ≥ 10 Discover pieces at two levels; tag agreement ≥ 85% on a 200-item audit |
| **OPS-3** | Feedback, crash and triage without third-party SDKs: the in-app feedback channel, MetricKit crash capture, the log privacy lint, the triage and fix-round loop with App Store review import | 38–50 | REL-2 | — | The same crash from two devices becomes one issue; an offline report arrives after reconnect |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–C | `claude/w09-lng-a-c` | LNG-W3 | per-language paths for `pl tr fi cs hu ca` |
| D | `claude/w09-pay-d` | PAY-2 | `backend/supabase/functions/{store-notifications,store-reconcile,entitlements}/`, `_shared/apple_jws.ts` (new) |
| E–F | `claude/w09-cnt-e-f` | CNT-2 | `rewrite/`, `news_ingest/`, `discover_agent/`, `_shared/topic_classifier.ts` |
| G | `claude/w09-ops-g` | OPS-3 | `backend/supabase/functions/{feedback,diagnostics}/` (new), `ios/Okiri/Services/{FeedbackService,Diagnostics}.swift` (new) |

**Migrations reserved:** 0130–0134.

#### W10 · Paywall on the device, library foundation, workers (20 Dec) · 257–386 h

**Exit gate.** A sandbox purchase works on a device; the rights gate refuses what it should; the Python workers are hosted.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LNG-W4** | Language wave 4 to L2: Croatian, Slovak, Malay, Vietnamese, Tagalog, Afrikaans | 115–190 | LNG-10 | — | Per language as LNG-es |
| **PAY-3** | Paywall client: `StoreService`, products and consumables, paywall and plan views for three plans, family and talk packs, gates at every paid entry point | 54–76 | PAY-2 | O-PAY1, O-PAY3 | Sandbox purchase, renewal, cancellation, restore and a family seat pass on a device; the paywall never appears before or over a video |
| **LIB-1** | Library foundation: contracts for the new card kinds with the skip rule for unknown subtypes; library and rights tables; the rights gate (rules L1–L21) with dated fixtures and storefront mapping; render templates | 36–48 | — | O-CNT1 | A text first published in 1931 is refused; a Spain-blocked author is hidden on the Spanish storefront; the deletion-coverage test passes |
| **MED-1** | Workers and storage: the Omnilingual backend in the speech worker (MMS stays development-only), the worker hosted for batch jobs, the media worker (ffmpeg, job runner), the storage bucket and domain | 52–72 | MED-0 | O-VOX3, O-CNT3 | A licence check fails the build on any non-commercial route; one audio file is aligned end to end on the hosted worker |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–C | `claude/w10-lng-a-c` | LNG-W4 | per-language paths for `hr sk ms vi tl af` |
| D–E | `claude/w10-pay-d-e` | PAY-3 | `ios/Okiri/Services/StoreService.swift` (new), `Views/Paywall/` (new), `Okiri.storekit` |
| F | `claude/w10-lib-f` | LIB-1 | `backend/migrations/` (library), `_shared/lib_rights.ts` (new), `backend/tools/library/` |
| G | `claude/w10-med-g` | MED-1 | `speech-worker/`, `media-worker/` (new), `infra/` |

**Migrations reserved:** 0135–0139. **Hot files and notes:** `FeatureGate.swift` belongs to sessions D–E.

#### W11 · Twenty-eight languages on (21 Dec) · 329–500 h

**Exit gate.** Every well-resourced Latin-script language except English is at L2; storybooks are ingested; metering, placement and outreach are built.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LNG-W5** | Language wave 5 to L2: Galician, Cebuano, Swahili, Hausa, isiZulu (second model family on every shared item; attested examples only) | 110–190 | LNG-10, MED-1 | O-LNG2 | Per language as LNG-es, with the evidence grade recorded |
| **LIB-2** | Library ingest: resolver and manifests, nine adapters with normaliser and atomiser, enrichment, withdrawal and the storefront filter, the Kids export, review surfaces in HQ; run 1 (CC BY storybooks, 2,228 rows) | 56–78 | LIB-1, MED-1 | O-CNT1 | ≥ 1,500 storybook editions live with per-item licence evidence; a test withdrawal removes every derivative within 48 hours |
| **PAY-4** | Usage metering v2 and money views: monthly pooled counters, the talk-minute meter, fair-use steps, a per-user cost ceiling, 80% alerts, revenue and paywall events, the experiments table | 58–82 | PAY-2 | — | A user past the fair-use line is stepped down, not cut off; HQ shows cost per plan |
| **ENG-6** | Placement programme, part 1: contracts, the ability model reconciled with continuous placement, simulation gates P1–P10, the assessment pool with generation checks and calibration | 50–65 | ENG-1, LNG-4 | — | In the harness, A1–B1 learners are placed in the exact band ≥ 70% of the time and within one band ≥ 97% |
| **OUT-1** | Education outreach, built dry: the sending domain bought and warming, the inbox through the Gmail connector, a prospect builder from public directories, a suppression list, templates, per-inbox caps, the CAN-SPAM footer, reply drafts, demo booking, pilot tracking | 55–85 | STO-6 | O-OUT1, O-OPS3 | A dry run produces 50 personalised drafts and sends nothing; HQ shows the warm-up day count |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–C | `claude/w11-lng-a-c` | LNG-W5 | per-language paths for `gl ceb sw ha zu` |
| D | `claude/w11-lib-d` | LIB-2 | `backend/supabase/functions/library_*` (new), `backend/tools/library/`, `web/hq/library/` (review pages) |
| E | `claude/w11-pay-e` | PAY-4 | one migration (usage), `_shared/usage_meter.ts` (new), `web/hq/money/` |
| F | `claude/w11-eng-f` | ENG-6 | `ios/Okiri/Services/{AssessmentService,ContinuousPlacement*}.swift`, `backend/supabase/functions/assessment/` (new) |
| G | `claude/w11-out-g` | OUT-1 | `marketing/outreach/` (new), one migration (CRM) |

**Migrations reserved:** 0140–0144.

#### W12 · Read, Kiri, the native-language foundation (22 Dec) · 187–275 h

**Exit gate.** The French shelf reads end to end; the paywall passes its acceptance cases; no hard-coded English is left in views.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **RD-1** | Read core: level rewrites with an AI faithfulness-and-language audit and dollar caps; excerpt cards; the book page and "Add to my library"; My books and the Library segment; the reader with tap-to-learn | 72–100 | LIB-2 | O-CNT1 | A French starter shelf of 30 books, each with a rights record, a first chapter at two levels and an excerpt card in the feed |
| **PAY-5** | Paywall proof and terms: sandbox steps 1–9 and acceptance cases AC1–AC8 on a device; the paid-launch terms pack; the transition rule for open accounts | 20–30 | PAY-3, PAY-4 | O-PAY1, O-LEG1 | Every acceptance case passes; the terms are reviewed |
| **NAT-1** | Native-language foundation: locale types, the string catalogue and glossary, `AppFormat`, and extraction of about 1,500 strings from 67 view files and the copy enums | 50–75 | LNG-1 | O-NAT1 | A pseudo-locale run shows no hard-coded English; plural and placeholder lints pass |
| **KIR-1** | Kiri as specified: the thread on the Today card, local notifications in the target language at level, day and week recaps, a visible and deletable memory | 45–70 | — | — | The memory screen lists and deletes every stored fact; a notification opens the thread |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–C | `claude/w12-rd-a-c` | RD-1 | `ios/Okiri/Views/Read/` (new), `Services/Library*.swift` (new), `backend/supabase/functions/books/` (new) |
| D | `claude/w12-pay-d` | PAY-5 | `docs/legal/`, `docs/launch-kit/` |
| E–F | `claude/w12-nat-e-f` | NAT-1 | `ios/Okiri/Resources/Localizable.xcstrings` (new), and every existing view file for one pass of string extraction (see the hot-file note) |
| G | `claude/w12-kir-g` | KIR-1 | `ios/Okiri/Views/Kiri/` (new), `Services/Kiri*.swift` |

**Migrations reserved:** 0145–0149. **Hot files and notes:** NAT-1 touches every view file: it runs alone on `Views/` in this wave, and RD-1 and KIR-1 add only new files.

#### W13 · Launch and Okiri 1.1 (23 Dec) · 174–266 h

**Exit gate.** Okiri is live or in its last review round; Okiri 1.1 is submitted once 1.0 is approved.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **REL-3** | Launch day: the runbook, live `store_mode` on, caps checked against launch traffic, a monitoring shift, the first-week incident rota | 10–16 | REV-1 | O-YT1 | The launch checklist is signed; no S0 incident is open after 24 hours |
| **STO-13** | Okiri 1.1 candidate (paywall, Read core, Kiri thread) with its own audit and fix round, then submission | 40–60 | PAY-5, RD-1, KIR-1 | Owner submits | Submitted with products and a paywall review screenshot |
| **MKT-2** | Marketing, stage 1 widened: Spanish, German and Italian accounts after acceptance; the Shorts cutter; the Supabase state adapter; the funnel (install source, AdServices token, marketing events, weekly funnel, App Store Connect pull); the rights policy pack | 60–90 | MKT-1, LNG-es, LNG-de, LNG-it | O-MKT1, O-MKT3 | Four language accounts post inside the caps; the funnel report shows installs by language and channel |
| **NL-1** | Newsletters: the weekly teacher issue builder with a worksheet PDF and sign-up page; consumer lists per wired language | 14–22 | MKT-1 | O-NL1 | The first teacher issue passes the compliance checklist in a dry run; double opt-in works |
| **FEA-1** | Small promised features: hashtag follows, light mode, the daily sequence, Chill ↔ Push me, "Check my understanding", the shareable recap, books in search | 50–78 | — | — | Each sits behind a switch with a harness test; light mode passes the contrast check |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w13-rel-a` | REL-3 | `docs/runbook.md`, production flags |
| B–C | `claude/w13-sto-b-c` | STO-13 | fixes; `docs/launch-kit/submission-1.1.md` |
| D–E | `claude/w13-mkt-d-e` | MKT-2 | `marketing/{publish,languages,render,analytics}/` |
| F | `claude/w13-nl-f` | NL-1 | `marketing/newsletter/`, `marketing/site/` |
| G–H | `claude/w13-fea-g-h` | FEA-1 | `ios/Okiri/Views/` (settings, feed chrome), `Theme/`, `_shared/follows.ts` |

**Migrations reserved:** 0150–0154.

### 7.4 Phase 4: schools, families, voice and scripts

**Waves:** W14–W25. **Fast calendar:** 24 Dec–4 Jan. **Steady calendar ends:** 18 Jan. **Hours:** 3,407–5,030.

Twelve waves in lanes that share no files: the school lane (teacher web, class layer, moderation, live class), the Kids 1.1 lane (backend, parent account and dashboard, speech, more of the app), the voice lane (the own talk pipeline, the speaking journal), the script lane (eight non-Latin languages), the low-resource lane (seven languages that need their own recognition), and a content lane (rights-clean media, library at scale). Web dashboards deploy as they pass; the apps ship as Kids 1.1 (W19), Okiri 1.2 (W20), and Okiri 1.3 with Kids 1.2 (W26).

#### W14 · School stack made safe; Kids backend; scripts core (24 Dec) · 255–364 h

**Exit gate.** The school stack passes its privacy tests and builds in Xcode; the Kids backend exists; the script core passes on a synthetic language.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **SCH-1** | School stack made safe: the account-deletion sweep for the activity ledger, assignment and focus targets and gradebook snapshots; retention crons; a prunable access log; constants into `Tuning.swift` and `config.ts`; `WorkspaceNavigation` resolved; the school build configuration in CI | 30–45 | INT-1 | O-SCH1, O-SCH2 | `user_data_registry_test` has no blanket exemption; the school configuration builds in Xcode |
| **SCH-3** | Classes for real: the age provider, a class code with link and QR, CSV roster import, endpoints to create a class, assign, set a focus and record activity | 25–35 | SCH-1 | — | On staging a teacher creates a class and a student joins with a six-character code, end to end |
| **KID-11** | Kids backend: the separate project (or schemas, as decided), database adapters for the catalogue, controls and device libraries, functions, private assets, retention and deletion jobs | 45–70 | KID-10 | O-KID1 | No learner row crosses between the two backends; a deletion reaches the backend inside the published time |
| **SCR-1** | Non-Latin foundation, shared core: script profile and gate, script cards, the reading-aid model with ruby text, tiles and romanised input, the script normaliser, script metrics, a licence manifest with CI checks | 70–100 | LNG-3, LNG-10 | O-LNG3, O-LNG5 | A synthetic Cyrillic language passes the script gates; the licence check fails on a non-commercial asset |
| **VOX-1** | Live talk spike and contracts on the chosen streaming recogniser, French only, with a latency results file | 12–16 | MED-0 | O-VOX1, O-VOX2 | p50 and p90 response times are recorded; the contract fixtures are pinned |
| **VOX-9** | Voice foundation: the premium voice tier removed; cached lines moved to the current model with a cache version bump; a voice ID per language in the manifest; a pre-warm job with its own cap; long read-aloud chunked; every call site tagged | 60–80 | LNG-2 | O-EL2 | Every wired language has a voice that passed the 20-line round trip; no code path names a premium voice tier |
| **OPS-4** | Support and the launch-quality report: the support page with 18 topics and reply templates, inbound mail readable in HQ, a quality report whose gates are automated (no native-tester gate) | 13–18 | OPS-3, HQ-2 | O-OPS3 | A message to support@ appears in HQ with a draft reply; the report generates from live data |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w14-sch-a` | SCH-1 | `backend/migrations/` (school fixes), `delete-account/`, `tests/user_data_registry_test.ts`, `ios/Okiri/State/WorkspaceNavigation.swift` |
| B | `claude/w14-sch-b` | SCH-3 | `backend/supabase/functions/{classroom-*,school-scope}/`, `_shared/classroom_*.ts` |
| C | `claude/w14-kid-c` | KID-11 | the Kids backend project; `backend/kids/` (new) |
| D–E | `claude/w14-scr-d-e` | SCR-1 | `ios/Okiri/Services/Script*.swift`, `Views/Script/` (new), `_shared/script_*.ts` (new), `licences/manifest.json` (new) |
| F | `claude/w14-vox-f` | VOX-1 | `talk-worker/` (new) |
| G | `claude/w14-vox-g` | VOX-9 | `_shared/tts_routing.ts`, `tts-proxy/`, `ios/Okiri/Services/{VoiceRouting,ElevenLabsTTS}.swift` |
| H | `claude/w14-ops-h` | OPS-4 | `web/content/support.md`, `web/hq/` |

**Migrations reserved:** 0155–0159. **Hot files and notes:** School migrations take the wave's block; nothing school-related deploys before O-SCH1.

#### W15 · Teacher web, class data, parent accounts, talk backend (25 Dec) · 286–415 h

**Exit gate.** A teacher signs in with MFA and assigns work; a parent account links a child with a consent receipt; a French call runs on the own pipeline.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **SCH-4** | `okiri.app/teacher`: the two staff web apps unified and hosted, staff sign-in with MFA | 20–30 | SCH-3, STO-6 | — | A staff account without MFA cannot open a class |
| **SCH-5** | Class analytics data: the class-tagged activity and concept-state writer on the device, rollups, the analytics API, alert rules | 25–35 | SCH-3 | — | No dashboard reads raw events; cells under 10 students are suppressed for admins; personal history never leaves the personal layer |
| **SCH-7** | Assignments end to end: builder, minutes per activity, due dates, per-level variants, the `assigned` source, device placement, due chips, the Class space | 40–55 | SCH-3 | — | At most 2 assigned cards per 12 and never in the first 2; completion rules as written in TD-4 |
| **KID-12** | Parent account, sibling profiles, device pairing, and delivery of verifiable parental consent | 45–65 | KID-11 | O-KID3, O-LEG1 | A consent receipt is versioned and revocable; withdrawal purges the child's data |
| **SCR-6** | Reading-aid gold sets and sign-off files for seven script languages, built from cited human-made sources with a recorded licence; an aid is shown only where two deterministic tools agree | 25–40 | SCR-1 | O-LNG3 | Each aid type has a gold set with a source and licence; disagreements are held back, never shown |
| **VOX-2** | Talk backend and worker: `talk-token`, `talk-events`, the routing block, `talk_calls`; the worker with recogniser router, streamed LLM, the voice socket, greeting pre-generation, metering | 46–60 | VOX-1 | O-VOX2 | French and Spanish calls run end to end; 50 concurrent calls pass a load test; the kill switch is tested |
| **NAT-2** | Native languages, data and runtime: persistence and telemetry fields, the content base/overlay split with the `gloss` rename and migration, a grader independent of English, prompts by native language with LLM-judged evaluations | 85–130 | NAT-1 | — | A Spanish-speaking learner of French sees Spanish glosses, notes and prompts; the evaluation set passes for each native language |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w15-sch-a` | SCH-4 | `web/teacher/{shell,auth}/`, `web/teacher/build.mjs`, `web/classroom-staff/` (folded in) |
| B | `claude/w15-sch-b` | SCH-5 | `ios/Okiri/Services/ClassActivityWriter.swift` (new), `backend/supabase/functions/class-analytics/` (new) |
| C | `claude/w15-sch-c` | SCH-7 | `_shared/classroom_assignment*.ts`, `ios/Okiri/Services/FeedComposer.swift` (assigned source), `web/teacher/assignments/` (new) |
| D | `claude/w15-kid-d` | KID-12 | `backend/kids/family/`, `ios/OkiriKids/Views/Parent/` |
| E | `claude/w15-scr-e` | SCR-6 | `backend/tools/script-gold/` (new) |
| F | `claude/w15-vox-f` | VOX-2 | `talk-worker/`, `backend/supabase/functions/{talk-token,talk-events}/` (new) |
| G–H | `claude/w15-nat-g-h` | NAT-2 | `ios/Okiri/Models/GapItem.swift`, `Services/{LessonService,ConceptTagger,TranslationService}.swift`, `backend/tools/translate-content/` (new) |

**Migrations reserved:** 0160–0164.

#### W16 · Teacher screens, steering, moderation; Russian, Greek, Korean (26 Dec) · 281–407 h

**Exit gate.** The heatmap, steering and moderation pass their gates; three script languages are at L2.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **SCH-6** | Teacher screens: classes, overview, students, student detail, the mastery heatmap with evidence drill-down, at-risk alerts, time on task, level series, vocabulary growth, CSV export, Settings | 50–70 | SCH-5, SCH-4 | — | The WCAG 2.1 AA check passes; the heatmap shows six states and colour is never the only signal |
| **SCH-8** | Silent steering: `SteeringPlan` in the Swift engine with `Tuning` constants, the `focus` source, sync, theme push, and the class simulation gates | 25–40 | ENG-4, SCH-3 | O-SCH5 | A Strong slider raises targeted learning cards 1.4–2.2× with content share and level mix in bounds; no card names the teacher |
| **SCH-9** | Moderation for real: word lists per language by checked generation, a personal-data detector, an own-hosted classifier, an approve path for held items, the trust-and-safety console | 45–70 | SCH-3, MED-1 | O-SCH4 | False-hold rate under 5% on a labelled set; two reports hide an item |
| **KID-13a** | Five more Kids games: Simon says, home hunt (no camera), colouring pages kept on the device, story order, say it to open | 30–45 | KID-10 | — | Practice-only games book no evidence; nothing leaves the device |
| **SCR-2** | Script languages 1 to L2: Russian, Greek, Korean | 75–110 | SCR-1, SCR-6, LNG-9 | O-LNG3 | Each passes C1–C6, R1–R7, Q1–Q6 and the script gates |
| **VOX-3** | Talk client and turn-taking: the client with voice-processing input and reconnect; voice activity detection, the patience policy by level, backchannels, barge-in | 56–72 | VOX-2 | Owner runs the device matrix | False interruptions ≤ 4% at A1 on the test callers; no echo at full volume on the device matrix |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–B | `claude/w16-sch-a-b` | SCH-6 | `web/teacher/{classes,students,analytics}/` |
| C | `claude/w16-sch-c` | SCH-8 | `ios/Okiri/Services/{SteeringPlan,LearningSlotPlanner,FeedComposer}.swift`, `Tuning.swift` (one block) |
| D | `claude/w16-sch-d` | SCH-9 | `_shared/class_moderation_scan.ts`, `moderation-worker/` (new), `web/teacher/moderation/` (new) |
| E | `claude/w16-kid-e` | KID-13a | `ios/OkiriKids/Views/Games/` |
| F–G | `claude/w16-scr-f-g` | SCR-2 | per-language paths for `ru el ko`, `Resources/Scripts/` (new) |
| H | `claude/w16-vox-h` | VOX-3 | `ios/Okiri/Services/Talk*.swift`, `Views/Talk/` |

**Migrations reserved:** 0165–0169. **Hot files and notes:** `FeedComposer.swift` and `LearningSlotPlanner.swift` belong to session C.

#### W17 · Class feed, live class, parent dashboard, speaking journal (27 Dec) · 257–385 h

**Exit gate.** An adult class can post, message and play a live quiz; a parent's limit reaches the child's device; a journal books evidence.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **SCH-2** | The K-12 data decision implemented: the school schema in the Kids backend, or the recorded exception | 25–40 | SCH-1, KID-11 | O-SCH1 | Class-isolation tests pass; no minor's row sits in the main project, or the exception is approved in writing |
| **SCH-10** | Class feed and messages finished for adult classes: the visibility banner, reactions, nicknames, teacher settings (off, with approval, free), teacher↔student threads visible to school admins | 32–50 | SCH-9 | O-SCH4 | Every message is logged and visible to a school admin; no student-to-student private path exists |
| **SCH-11** | Live class finished: the bridge from checked items to cards and questions, the transport decision, presence, teacher-set teams, never a bottom rank, hosting | 25–40 | SCH-4 | O-SCH3 | 40 concurrent students on staging inside the latency budget; the owner's multi-device run is recorded |
| **PAR-1** | Parent dashboard, web and in-app: progress, usage, limits, content settings, assigning, the weekly digest | 60–85 | KID-12 | — | A parent sets a limit on the web and the child's device enforces it offline |
| **KID-14** | Kid-safe speech: the Apple recogniser survey harness (the owner runs it on devices), an on-device closed-set verifier, an in-memory server verifier with a "no audio persisted" CI test, guided talk | 55–85 | MED-1, KID-10 | O-LEG1 | CI proves no audio or transcript is written; voice games are off in any language without a passed threshold |
| **SPK-1** | Speaking journal, launch scope: the journal wired end to end on the transcript path, recap picker and card, Practice drills, written mode, a consent sheet naming the real processors, deletion paths, events | 60–85 | INT-3 | — | A five-minute journal books evidence only through the guards; noise never unmasters a concept in the simulation |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w17-sch-a` | SCH-2 | `backend/kids/school/` or the exception record |
| B | `claude/w17-sch-b` | SCH-10 | `backend/supabase/functions/class-social/`, `ios/Okiri/Views/NativeClassroom*.swift` |
| C | `claude/w17-sch-c` | SCH-11 | `backend/supabase/functions/live-class/`, `web/teacher/`, `ios/Okiri/Views/LiveClass*.swift` |
| D–E | `claude/w17-par-d-e` | PAR-1 | `web/parent/` (new), `ios/OkiriKids/Views/Parent/` |
| F | `claude/w17-kid-f` | KID-14 | `ios/OkiriKids/Platform/KidsSpeech.swift`, `speech-worker/` (in-memory endpoint) |
| G–H | `claude/w17-spk-g-h` | SPK-1 | `ios/Okiri/Services/Speak*.swift`, `Views/SpeakView.swift`, `backend/supabase/functions/speak-*` |

**Migrations reserved:** 0170–0174.

#### W18 · College layer, school money, age tags; Hindi, Japanese (28 Dec) · 302–436 h

**Exit gate.** The college class layer passes its isolation tests; an invoice reconciles; the teen-appeal gate passes.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **BIZ-2** | Sales-readiness pack: student privacy policy, the national data privacy agreement with exhibits and state addenda, FERPA and COPPA school terms, a VPAT from an accessibility audit, the security overview, the incident plan | 25–35 | SCH-6 | O-LEG1 | Each document exists and is dated, and the lawyer has read it before it goes to a school |
| **COL-1** | College class layer: boosts limited to the class layer, tests that a professor never sees personal history, class access credited against an existing subscription, the term-end offer | 30–45 | SCH-7, SCH-8, PAY-4 | — | Isolation tests pass; a subscriber who joins a class is not billed twice |
| **BIZ-1** | School and university money: licences, seats, terms, quotes, purchase orders, invoices, admin views, the class talk pool | 60–90 | PAY-4, SCH-3 | O-PAY1 | An invoice for a three-class pilot is generated and reconciles with the seats |
| **AGE-1** | Age and appeal tags: the ratings schema, a classifier with fail-closed rules and an AI-labelled set of 1,000 items, tagging of generated content, the composer's maturity filter and appeal weight, two synthetic learners | 70–100 | CNT-2, ENG-4 | — | At A1 in teen mode ≥ 60% of content cards have teen appeal ≥ 0.5; an unrated item never reaches an under-18 profile |
| **VOX-4** | Talk pedagogy and analytics: the ramp from native to target language, live code-switch help, way-off nudges, scenario slots and missions, speed and length by level, a recap identical across routes, cost per call | 42–56 | VOX-3, SPK-1 | — | Mode fixtures pass; coach and in-character modes behave as the pass-3 rules say |
| **SCR-3** | Script languages 2 to L2: Hindi, Japanese | 75–110 | SCR-1, SCR-6 | O-LNG3 | As SCR-2; furigana appears only where two tools agree |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w18-biz-a` | BIZ-2, COL-1 | `docs/schools/` (new); `ios/Okiri/State/Workspace*.swift`, `_shared/entitlement_*` |
| B–C | `claude/w18-biz-b-c` | BIZ-1 | one migration (licences), `web/teacher/admin/` (new) |
| D–E | `claude/w18-age-d-e` | AGE-1 | one migration (ratings), `_shared/content_ratings.ts` (new), `ios/Okiri/Services/FeedComposer.swift` (maturity filter) |
| F | `claude/w18-vox-f` | VOX-4 | `talk-worker/`, `ios/Okiri/Services/Talk*.swift` |
| G–H | `claude/w18-scr-g-h` | SCR-3 | per-language paths for `hi ja` |

**Migrations reserved:** 0175–0179.

#### W19 · Okiri Kids 1.1 (29 Dec) · 298–446 h

**Exit gate.** Kids 1.1 is submitted; the class acceptance runs are recorded.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **SCH-12** | Standards and staff sign-in: the ACTFL, World-Readiness, CEFR, AP and IB crosswalk and theme lists; staff Google and Microsoft sign-in; the Clever and ClassLink applications sent | 40–55 | SCH-6 | O-SCH6 | A class shows "≈ Novice High (A2)"; both partner applications are acknowledged |
| **SCH-19** | The weekly parent email from a class, and the in-app teacher view (my classes, queue, announce) | 15–25 | SCH-5, SCH-9 | — | The email carries no tracking pixel; a teacher clears the queue from the phone |
| **SCH-20** | Class acceptance: the class simulation gates, a 40-student load test, the Mac compile with the school flag, device runs, the accessibility check | 15–25 | SCH-6, SCH-7, SCH-8, SCH-10, SCH-11 | Owner runs devices | Every pilot success measure in the dashboards spec has a test or a recorded run |
| **KID-13b** | The fox in full: the in-app rig (idle, blink, talk with mouth shapes timed to audio, wave, cheer, sleep), outfits earned not bought, the den, one world per language | 50–80 | KID-7 | O-KID2 | The rig plays from stored timings; no outfit can be purchased |
| **KID-13c** | Bedtime and learn-together modes, and weekly offline packs | 40–60 | KID-11 | — | A week's pack plays in flight mode; bedtime mode shows no games or rewards |
| **PAR-2a** | Family: seats, invites and pools; the Kids and Family purchases behind the parental gate | 48–66 | PAR-1, PAY-3 | O-PAY3, O-KID3 | A Family plan unlocks Kids seats; the purchase sheet in Kids sits behind the gate |
| **KID-19** | Kids 1.1 compliance: the children's policy updated for accounts and consent, the published retention policy, the security programme, the DPIA, the SDK lint, the per-band release checklist | 30–45 | KID-12 | O-LEG1 | Counsel has reviewed the consent flow; the checklist is green |
| **QA-6** | Kids 1.1 audit and fix round, then submission (parent account and dashboard, more games, the full fox, speech, offline packs) | 60–90 | KID-12, KID-13a, KID-13b, KID-13c, KID-14, PAR-1, KID-19 | Owner submits | No open blocker; "Waiting for Review" |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w19-sch-a` | SCH-12, SCH-19 | `_shared/standards.ts` (new), `web/teacher/` (sign-in); `web/teacher/`, `ios/Okiri/Views/Teacher/` (new) |
| B | `claude/w19-sch-b` | SCH-20 | tests and run records only |
| C | `claude/w19-kid-c` | KID-13b | `ios/OkiriKids/Views/Fox/` (new), `Assets.xcassets/` |
| D | `claude/w19-kid-d` | KID-13c | `ios/OkiriKids/Views/Modes/` (new), `ios/OkiriKids/Engine/KidsPacks.swift` (new) |
| E | `claude/w19-par-e` | PAR-2a | `backend/migrations/` (family), `_shared/family_*.ts`, `ios/OkiriKids/Views/Parent/` |
| F | `claude/w19-kid-f` | KID-19 | `docs/legal/kids-*` |
| G–H | `claude/w19-qa-g-h` | QA-6 | fixes; `docs/launch-kit/submission-kids-1.1.md` |

**Migrations reserved:** 0180–0184.

#### W20 · Okiri 1.2; Lingala, Haitian Creole, Somali (30 Dec) · 312–458 h

**Exit gate.** Okiri 1.2 is submitted; three low-resource languages are at L2 with evidence grades; a self-hosted clip is tappable in store mode.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **QA-7** | Okiri 1.2 audit and fix round, then submission (college class layer, speaking journal, own talk pipeline for French and Spanish, Russian, Greek and Korean) | 80–115 | COL-1, SPK-1, VOX-4, SCR-2, SCH-20 | Owner submits | No open blocker; the review notes cover the class layer with a demo class |
| **LNG-LR1** | Low-resource languages 1 to L2: Lingala, Haitian Creole, Somali (commercial recogniser fine-tunes, plug-ins, attested-only content, voices tested) | 150–220 | MED-1, LNG-9, LNG-10 | O-EL2, O-LNG2, O-VOX3 | Each reaches L2 with its evidence grade recorded and a recogniser inside the stated error bar |
| **CNT-3** | Rights-clean media beyond YouTube: the feed contract revised once for self-hosted media, the iOS player card with tap-to-learn over the media, an AI-only caption gate with a golden set, the VOA Learning English ingest | 82–123 | MED-1, LIB-1 | O-CNT1 | A self-hosted clip shows tappable lines in store mode; the caption gate's bar is stated per language |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–B | `claude/w20-qa-a-b` | QA-7 | fixes; `docs/launch-kit/submission-1.2.md` |
| C–E | `claude/w20-lng-c-e` | LNG-LR1 | per-language paths for `ln ht so`, `speech-worker/config/` |
| F–H | `claude/w20-cnt-f-h` | CNT-3 | `_shared/feed_v2_*`, `ios/Okiri/Services/NativeClipPlayer.swift`, `Views/Feed/`, `media-worker/` |

**Migrations reserved:** 0185–0189. **Hot files and notes:** The audit sessions (A–B) change product files only through fixes the integrator lands.

#### W21 · Chinese, Arabic, Amharic; the interface in six languages (31 Dec) · 299–456 h

**Exit gate.** All eight script languages are at L2; the interface passes both reviews in five more languages.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **SCR-4** | Script languages 3 to L2: Chinese, Arabic (right-to-left blocks), Amharic (an Ethiopic pack, specified first) | 145–210 | SCR-1, SCR-6 | O-LNG3 | As SCR-2; Arabic passes the right-to-left device pass |
| **NAT-3** | The interface in five more native languages: machine translation with glossary, placeholder, plural and length lints, back-translation and two independent AI reviews; the content overlay pipeline; overlays for the French course | 90–150 | NAT-2 | O-NAT1 | 100% of strings pass both reviews; a pseudo-locale snapshot run is clean |
| **MKT-3** | Marketing machinery for many languages: the language onboarding kit, non-Latin and right-to-left templates, a render farm with a per-item cost ledger and caps, a cheap judge model with batching, the stage-2 switch | 64–96 | MKT-2 | O-MKT2 | A new language account is configured from one file; the daily render fits its budget cap |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–D | `claude/w21-scr-a-d` | SCR-4 | per-language paths for `zh ar am` |
| E–F | `claude/w21-nat-e-f` | NAT-3 | `ios/Okiri/Resources/Localizable.xcstrings`, `Resources/FoundationContent.*.json` |
| G–H | `claude/w21-mkt-g-h` | MKT-3 | `marketing/` |

**Migrations reserved:** 0190–0194. **Hot files and notes:** NAT-3 owns the string catalogue.

#### W22 · Patwa, Pidgin, Twi, Kriolu; talk in every language (1 Jan) · 294–418 h

**Exit gate.** All 44 languages are at L2 except English, or have a recorded reason per surface; every language has a tested talk route or is off.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LNG-LR2** | Low-resource languages 2 to L2: Jamaican Patwa, Nigerian Pidgin, Twi, Cape Verdean Creole (own recognition, spelling tables, attested-only content; voice as the owner decides) | 160–240 | LNG-LR1 | O-EL2, O-LNG2 | Each reaches L2 for the surfaces it can honestly support; any surface without a voice or recogniser is off with a reason |
| **VOX-5** | Talk in every language: recogniser adapters, hesitation lexicons and fillers by checked generation, the 20-line synthesis test per language scored by round trip | 74–90 | VOX-4, VOX-9 | O-EL2 | Every launch language has a tested route or is `off` with a reason |
| **VOX-6** | Own recognition live on a GPU for Haitian Creole and Lingala, then Patwa, Pidgin, Kriolu and Twi | 20–28 | MED-1, LNG-LR1 | O-VOX3 | Haitian Creole and Lingala calls answer at ≤ 1.3 s p50 |
| **MKT-4a** | Language accounts, batch 1 (ten languages that have passed acceptance) | 40–60 | MKT-3 | O-MKT1 | Each account posts evergreen formats inside the caps after its warm-up |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–D | `claude/w22-lng-a-d` | LNG-LR2 | per-language paths for `jam pcm tw kea` |
| E–F | `claude/w22-vox-e-f` | VOX-5 | `talk-worker/config/`, `languages/manifest/` |
| G | `claude/w22-vox-g` | VOX-6 | `speech-worker/`, `infra/` |
| H | `claude/w22-mkt-h` | MKT-4a | `marketing/languages/` |

**Migrations reserved:** 0195–0199. **Hot files and notes:** VOX-5 edits only the voice and talk blocks of a manifest. LNG-LR2 owns the manifests of its four languages and takes VOX-5's lines as a patch.

#### W23 · Teens, family, effect charts, worksheets (2 Jan) · 273–407 h

**Exit gate.** The teen band is built if Apple's answer allows it; a family plan works end to end; an effect card shows a verdict.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **KID-15** | The 13–17 band and the Kids classroom route | 90–140 | AGE-1, SCH-2, KID-12 | O-KID0, O-EL1, O-SCH1 | Built only after Apple's answer; a teen profile gets teen-appeal content at its level and no open chat |
| **PAR-2b** | Family with Kids: seats tied to child profiles, parent controls synced, sibling management, the family digest | 60–85 | PAR-2a | — | Progress never mixes between siblings; the digest reaches only the parent |
| **PAR-2c** | Parent sliders (no Strong setting) and the family feed | 28–42 | SCH-8, PAR-1 | O-KID3 | A parent slider follows the same bounds as a teacher's; a child's post needs the parent's approval |
| **SCH-18** | Effect charts: concept groups for all 44 languages by checked generation, slider screens, the nightly `steering-report`, the effect card, the expiry summary | 45–70 | SCH-8, SCH-5 | — | A verdict reads helped, no clear change or too early; "too early" until 10 graded first attempts and 7 days |
| **SCH-13** | Printable worksheets and conference sheets from rights-cleared items; portfolios with export | 50–70 | SCH-6, LIB-2 | — | A worksheet holds only stored, checked items; a portfolio exports as PDF |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–B | `claude/w23-kid-a-b` | KID-15 | `ios/OkiriKids/Teen/` (new), `backend/kids/school/` |
| C–D | `claude/w23-par-c-d` | PAR-2b | `backend/kids/family/` (seats, controls), `ios/OkiriKids/Views/Parent/` |
| E | `claude/w23-par-e` | PAR-2c | `web/parent/` (sliders), `backend/kids/family_feed/` (new) |
| F–G | `claude/w23-sch-f-g` | SCH-18 | `web/teacher/steering/` (new), `backend/supabase/functions/steering-report/` (new) |
| H | `claude/w23-sch-h` | SCH-13 | `web/teacher/print/` (new), `backend/supabase/functions/class-export/` |

**Migrations reserved:** 0200–0204.

#### W24 · Teacher extras; the VOA pilot (3 Jan) · 290–433 h

**Exit gate.** The assistant, uploads and partner sign-in pass their tests; the pilot's three numbers are measured.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **SCH-14** | Challenges, optional leaderboards and badges, auto groups, the substitute role, the fair test | 40–58 | SCH-6 | — | Boards are off by default and never show a bottom rank |
| **SCH-15** | The teacher AI assistant: chat, a dry-run mode on every teacher function, the diff, apply and undo, the pseudonymiser, the audit log, a cost cap | 35–50 | SCH-6, SCH-7, SCH-8 | O-SCH4 | Nothing changes before Apply; undo works for 7 days; no student name or free text reaches the vendor |
| **SCH-16** | Curriculum uploads: parsers, concept mapping with confidence, the review screen, units, checked generation of aligned lessons, quizzes and worksheets, takedown | 40–60 | SCH-15, LNG-4 | — | An uploaded syllabus yields a unit the teacher approves; uploads are private and never used for training |
| **SCH-17** | Roster and sign-in partners: Clever, ClassLink, Google Classroom, Canvas | 35–55 | SCH-12 | O-SCH6 | Built as each partner accepts the application; a sandbox roster syncs |
| **CNT-4** | The VOA archive pilot: 500 clips each for Amharic, Hausa, Swahili and Somali, then Haitian Creole, through rights screen, recognition, alignment, segmentation, encoding, checks and publication | 100–150 | CNT-3 | O-CNT1, O-CNT3 | The three pilot numbers are measured; a clip that fails the caption gate ships without tappable text |
| **MKT-4b** | Language accounts, batch 2 (ten more) | 40–60 | MKT-4a | O-MKT1 | As MKT-4a |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w24-sch-a` | SCH-14 | `web/teacher/challenges/` (new), `_shared/class_challenges.ts` (new) |
| B | `claude/w24-sch-b` | SCH-15 | `backend/supabase/functions/teacher-assistant/` (new), `web/teacher/assistant/` (new) |
| C | `claude/w24-sch-c` | SCH-16 | `backend/supabase/functions/curriculum-upload/` (new), `web/teacher/curriculum/` (new) |
| D | `claude/w24-sch-d` | SCH-17 | `backend/supabase/functions/roster-sync/` (new) |
| E–G | `claude/w24-cnt-e-g` | CNT-4 | `media-worker/`, `backend/tools/voa/` (new) |
| H | `claude/w24-mkt-h` | MKT-4b | `marketing/languages/` |

**Migrations reserved:** 0205–0209.

#### W25 · Library at scale (4 Jan) · 260–405 h

**Exit gate.** Every wired Latin-script language has a shelf; book audio and comics are in.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LIB-3** | Library at scale: run 2 (about 18,000 strict public-domain texts), run 3 (Hindawi, Kalliope, LibriVox matching), and a starter shelf for each Latin-script language | 92–153 | RD-1 | O-CNT1 | Every live book has a rights record that the rule re-run confirms; each wired language has a shelf of ≥ 20 books |
| **RD-2** | Book audio: ElevenLabs narration under a dollar cap, LibriVox alignment with low-confidence spans dropped | 40–60 | RD-1, MED-1 | O-EL1, O-CNT3 | Read-along highlights follow the audio within the stated tolerance |
| **RD-3** | Comics: Pepper&Carrot verbatim with glosses only; public-domain strips | 30–50 | RD-1 | O-CNT2 | Built only after the author's reply; no AI rewrite touches a Tier C work |
| **RD-4** | The Kids picture page for storybooks | 10–14 | LIB-2, KID-10 | — | Each page shows its credit; the Kids export contains CC BY items only |
| **CNT-5** | More rights-clean sources: German CC explainers, the news licence tier (Global Voices, SINC, VOA text), Lingua Libre and Tatoeba on word cards, Vikidia, an audio card, the monthly source re-check and quarterly audit | 88–128 | CNT-3 | O-CNT1 | Each source has a licence tier and evidence row; the re-check runs on a schedule |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–B | `claude/w25-lib-a-b` | LIB-3 | `backend/tools/library/`, data loads |
| C | `claude/w25-rd-c` | RD-2 | `backend/supabase/functions/books/`, `speech-worker/` (align) |
| D | `claude/w25-rd-d` | RD-3, RD-4 | `ios/Okiri/Views/Read/Comic*` (new), `media-worker/`; `ios/OkiriKids/Views/Players/` |
| E–G | `claude/w25-cnt-e-g` | CNT-5 | `backend/tools/sources/` (new), `_shared/news_licence.ts` (new) |

**Migrations reserved:** 0210–0214.

### 7.5 Phase 5: depth and completion

**Waves:** W26–W35. **Fast calendar:** 5–14 Jan. **Steady calendar ends:** 5 Feb. **Hours:** 2,562–4,170.

The last phase is depth: every language from A2 to C2, placement pools, speaking and pronunciation data, Kids content and marketing accounts for every language, then the remaining money, HQ and security items, a final audit of the whole product, and the 2.0 releases. W36 is not a wave: it lists the items that wait for scale, a contract or a platform's consent.

#### W26 · Okiri 1.3 and Kids 1.2; depth to B2 begins (5 Jan) · 250–404 h

**Exit gate.** Both updates are submitted; 22 languages pass at B1–B2; English is a target.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **STO-15** | Okiri 1.3 and Kids 1.2 audit, fix round and submissions (remaining scripts, the teen band and Kids classroom if cleared, family, library depth) | 80–115 | SCR-3, SCR-4, PAR-2b, LIB-3 | Owner submits | No open blocker; both builds waiting for review |
| **LNG-L3a** | Depth to B1–B2 (milestone L3), first 22 languages: content generated and gated, placement pool extended, audit round per language | 86–172 | LNG-W2, LNG-W3, LNG-W4, ENG-6 | — | Q2–Q3 pass at B1 and B2 for each language |
| **ENG-7a** | Placement programme, part 2: the adaptive test engine, the test screens and results profile, planner probes with commit logic, "Finding your level" | 54–72 | ENG-6 | — | Simulation gates P1–P10 pass; a learner can take a placement test from the level card |
| **LNG-en** | English as a target language (for learners whose interface is not English) | 30–45 | NAT-3, LNG-9 | — | As LNG-es, run with a Spanish interface |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–B | `claude/w26-sto-a-b` | STO-15 | fixes; submission records |
| C–E | `claude/w26-lng-c-e` | LNG-L3a | per-language data loads; `docs/languages/acceptance-report.*` |
| F | `claude/w26-eng-f` | ENG-7a | `ios/Okiri/Services/Assessment*.swift`, `Views/Assessment/` |
| G | `claude/w26-lng-g` | LNG-en | per-language paths for `en` |

**Migrations reserved:** 0215–0219.

#### W27 · Depth to B2 for all; French to C2 (6 Jan) · 271–459 h

**Exit gate.** All 44 languages are at L3; every French concept is teachable.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LNG-L3b** | Depth to B1–B2, remaining 22 languages (English included) | 86–172 | LNG-W5, SCR-2, SCR-3, SCR-4, LNG-LR1, LNG-LR2, LNG-en | O-LNG2 | As LNG-L3a; for evidence grade C languages the levels offered are stated |
| **ENG-7b** | Placement programme, part 3: level checks, retention probes and snapshots, the measurement backend and dashboard panels, experiments, the claims report | 45–60 | ENG-7a | — | HQ shows placement accuracy and progress per language cohort |
| **NAT-4** | Native-language rollout: onboarding and settings, fonts and Dynamic Type for non-Latin interface text, speech contexts, tests, per-language acceptance | 65–107 | NAT-3 | — | A phone set to Hindi opens the app in Hindi with no clipped text |
| **LES-5** | French to C2: the 117 unauthored concepts through the pipeline, with double review above B1 | 75–120 | LES-3, LNG-4 | — | Every French concept is teachable; a learner can be certified through B2 and beyond |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–C | `claude/w27-lng-a-c` | LNG-L3b | per-language data loads |
| D | `claude/w27-eng-d` | ENG-7b | `backend/migrations/` (measurement), `web/hq/` |
| E–F | `claude/w27-nat-e-f` | NAT-4 | `ios/Okiri/Views/Onboarding/`, `Theme/` |
| G–H | `claude/w27-les-g-h` | LES-5 | `ios/Okiri/Resources/FoundationContent*`, library loads |

**Migrations reserved:** 0220–0224.

#### W28 · Placement pools and speaking in every language (7 Jan) · 267–431 h

**Exit gate.** Every language has a placement pool and a measured journal route.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **ENG-7c** | Assessment pools for every language (about 1,000 items each, generated, judged and loaded) | 90–170 | ENG-7a, LNG-L3a | — | Each language's pool passes its generation checks and the placement gates in simulation |
| **SPK-2** | Speaking evidence: an AI-only test set of code-switched speech from public data, each recogniser tier measured, the confidence floor re-set, the 200-pair key fixture, a synthetic speaker in the simulation | 25–36 | SPK-1, MED-1 | — | ≤ 2% of counted misses fall on correctly said words in the test set |
| **SPK-3** | Speaking in every language: routing entry, recogniser measurement, filler and connector lists, about 30 checked prompt templates, the phonetic-key decision | 100–150 | SPK-2, LNG-L3a | O-LNG2 | Each language has a measured journal route or the journal is off with a reason |
| **SPK-4** | Pronunciation, shared build: a scoring endpoint that deletes audio at once, the perception card, sound of the day, shadowing with a pitch line, the tone drill, the French and English phone path | 52–75 | MED-1 | — | No audio is stored; the perception card works with no recogniser |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–B | `claude/w28-eng-a-b` | ENG-7c | data loads; `backend/tools/assessment-pool/` (new) |
| C | `claude/w28-spk-c` | SPK-2 | `ios/OkiriTests/`, `backend/tools/speak-eval/` (new) |
| D–E | `claude/w28-spk-d-e` | SPK-3 | `languages/manifest/`, `ios/Okiri/Resources/SpeakPrompts/` (new) |
| F | `claude/w28-spk-f` | SPK-4 | `backend/supabase/functions/pronounce/` (new), `ios/Okiri/Views/Pronunciation/` (new), `pronunciation-lab/` |

**Migrations reserved:** 0225–0229.

#### W29 · Pronunciation in every language; overlays (8 Jan) · 263–433 h

**Exit gate.** Every language has pronunciation drills; every (target, native) pair has its overlay.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **SPK-5** | Pronunciation in every language: orthography config, inventory, 5–7 drills, tone-marked lines for tonal languages; a path for scripts that are not near-phonemic | 100–150 | SPK-4, SCR-4 | O-LNG2 | Each language has drills checked against cited audio or two tools; feedback never counts toward level |
| **SPK-6** | The pronunciation reference library from licensed sources, and the calibration loop without volunteer raters | 37–51 | SPK-4 | O-CNT1 | Every reference clip has a licence row; calibration reports per language |
| **NAT-5** | Content overlays for every target language in the five other native languages | 86–172 | NAT-3, LNG-L3b | — | Each (target, native) pair passes the hint-leak lint and both reviews |
| **MKT-4c** | Language accounts, batch 3 (ten more) | 40–60 | MKT-4b | O-MKT1 | As MKT-4a |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–C | `claude/w29-spk-a-c` | SPK-5 | `pronunciation-lab/configs/`, `ios/Okiri/Resources/SoundDrills/` (new) |
| D | `claude/w29-spk-d` | SPK-6 | `pronunciation-lab/reference/` (new), `backend/tools/reference-audio/` (new) |
| E–F | `claude/w29-nat-e-f` | NAT-5 | `Resources/ConceptMaps/` overlays, library loads |
| G | `claude/w29-mkt-g` | MKT-4c | `marketing/languages/` |

**Migrations reserved:** 0230–0234.

#### W30 · Depth to C2 begins; Kids content widens (9 Jan) · 255–439 h

**Exit gate.** 22 languages are complete at L4; Kids has content in twelve languages.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LNG-L4a** | Depth to C1–C2 (milestone L4), first 22 languages, with a second model family on every shared item | 65–129 | LNG-L3a | — | Q2–Q3 pass at C1 and C2; the language is marked complete in the manifest |
| **KID-17** | Kids content for ten more languages | 100–180 | KID-8, LIB-2 | O-KID4 | Each language meets the rhyme, storybook and word-list counts, or states what it has |
| **CNT-7** | Rhymes & tales backlog for 40 languages: public-domain texts with page references, ready for the kid cut and the social format | 90–130 | LIB-2 | O-CNT1 | ≥ 30 sourced items per language, or the count the sources allow |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–C | `claude/w30-lng-a-c` | LNG-L4a | per-language data loads |
| D–F | `claude/w30-kid-d-f` | KID-17 | `ios/OkiriKids/Resources/`, `backend/tools/kids-content/` |
| G–H | `claude/w30-cnt-g-h` | CNT-7 | `marketing/ideas/data/rhymes/` |

**Migrations reserved:** 0235–0239.

#### W31 · Depth to C2 for all (10 Jan) · 240–451 h

**Exit gate.** All 44 languages are at L4 or carry a recorded exception.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **LNG-L4b** | Depth to C1–C2, remaining 22 languages, with recorded exceptions where the evidence cannot support the level | 64–129 | LNG-L3b, LNG-L4a | O-LNG2 | As LNG-L4a, or a recorded exception per language |
| **KID-18a** | Kids content, the next 16 languages | 96–192 | KID-17 | O-KID4 | As KID-17 |
| **CNT-6** | Feed plans for thin languages: cross-language news retold, a music-led feed, daily proverb and verse cards | 40–60 | CNT-2 | O-LNG2 | Each thin language fills a first feed at level without YouTube captions |
| **CNT-8** | Storybook audio and translations for thin languages by checked generation and the approved voice | 40–70 | LIB-2, VOX-9 | O-EL2 | No translation ships without both reviews and an attested-vocabulary check |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–C | `claude/w31-lng-a-c` | LNG-L4b | per-language data loads |
| D–F | `claude/w31-kid-d-f` | KID-18a | `ios/OkiriKids/Resources/` |
| G | `claude/w31-cnt-g` | CNT-6 | `_shared/thin_feed.ts` (new) |
| H | `claude/w31-cnt-h` | CNT-8 | `backend/tools/kids-content/` |

**Migrations reserved:** 0240–0244.

#### W32 · Kids in every language; live speaking tier (11 Jan) · 279–455 h

**Exit gate.** Kids content exists for all 44 languages or states what each has; the own talk pipeline has replaced the vendor route wherever it passes.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **KID-18b** | Kids content, the last 16 languages | 96–192 | KID-18a | O-KID4 | As KID-17 |
| **KID-16** | Kids "Show time" on an owner allowlist, and kid news for ages 7–12 | 40–60 | KID-11 | O-KID0 | Built only if Apple's answer and the advertising check allow it |
| **SPK-7** | The live speaking tier: token, capture, streaming client, session card, the bridge spot; the on-device transcriber; fallbacks, the style model, backup and trends | 73–97 | SPK-3, VOX-5 | O-VOX1 | A five-minute device session drops no chunk; the microphone is off within 50 ms of the swipe |
| **SCR-5** | Script scenarios end to end, and the device pass for input methods, shaping and right-to-left | 20–30 | SCR-4 | Owner runs devices | Each script language has a recorded device pass |
| **VOX-7** | The comparability report on the numeric bars, and the switch from Agents-style routing to the own pipeline per language | 10–16 | VOX-5, VOX-6 | O-VOX1 | Each language that passes the bars runs on the own pipeline |
| **MKT-4d** | Language accounts, the last batch | 40–60 | MKT-4c | O-MKT1 | As MKT-4a |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–C | `claude/w32-kid-a-c` | KID-18b | `ios/OkiriKids/Resources/` |
| D | `claude/w32-kid-d` | KID-16 | `ios/OkiriKids/Views/Show/` (new) |
| E–F | `claude/w32-spk-e-f` | SPK-7 | `ios/Okiri/Services/Speak*.swift`, `backend/supabase/functions/speak-token/` (new) |
| G | `claude/w32-scr-g` | SCR-5, VOX-7 | `ios/OkiriUITests/`, run records; `docs/talk-comparability.md` (new), routing config |
| H | `claude/w32-mkt-h` | MKT-4d | `marketing/languages/` |

**Migrations reserved:** 0245–0249.

#### W33 · Retention, tuning, checkout (12 Jan) · 280–408 h

**Exit gate.** The tuning loop runs on real data; web checkout works behind its switch.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **ENG-8** | Retention lifecycle: local notifications finished, measurement and holdout, remote push, six-locale copy, lifecycle email on custom SMTP, referral, the Kids notification policy | 80–105 | NAT-3, PAY-4 | — | No notification goes to a child; the holdout arm receives none |
| **ENG-10** | Legacy removal and small engine items: the direct YouTube path, old cadences and the bundled catalogue removed; artist hints; reverse subtitles on demand | 28–40 | ENG-4 | — | The harness passes with the legacy paths deleted; no YouTube metadata is bundled |
| **ENG-9** | The tuning loop on real data: weekly ranker tuning through remote config, the viewer model refitted at about 50,000 impressions, real-log replay | 20–30 | ENG-4 | — | Gates G3 and G4 are re-measured against the holdout |
| **ENG-11** | The speech-model improvement loop, adults only: collect with consent, filter, retrain monthly, held-out evaluation, ship only if better | 40–70 | MED-1 | O-VOX3 | A retrained model ships only with a recorded improvement; no Kids audio enters |
| **FEA-2** | Search, captions and availability finished: ElevenLabs audio in search, guest translation, per-language intents, Books in search, region filter, daily status re-check of served videos | 44–60 | RD-1 | — | Smart search works in every wired language |
| **CNT-9** | Music card, phases 0 and 1: the lyric-exposure fix and the listen card | 20–30 | — | O-CNT2 | At most two lyric lines are ever shown; no music-only control exists |
| **PAY-6** | US web checkout behind a switch: Stripe, webhooks, tax, portal, dunning, refunds, the double-subscription guard, a US-only link | 30–45 | PAY-4 | O-PAY2 | The link shows only on the US storefront; a web subscriber is never charged twice |
| **PAY-7** | Regional price groups, the launch offer, guest passes, end-of-term offers | 18–28 | PAY-3 | O-PAY1 | Each offer has a sandbox test |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–B | `claude/w33-eng-a-b` | ENG-8 | `ios/Okiri/Services/{Retention*,NotificationScheduler}.swift`, `backend/supabase/functions/lifecycle/` (new) |
| C | `claude/w33-eng-c` | ENG-10, ENG-9 | `ios/Okiri/Services/{YouTubeService,FeedSourceService}.swift`, `Models/WatchCatalog.swift` (removed); `remote-config/` (ranker), `backend/tools/replay/` (new) |
| D | `claude/w33-eng-d` | ENG-11 | `speech-worker/training/` |
| E | `claude/w33-fea-e` | FEA-2 | `search/`, `web-search/`, `ios/Okiri/Services/SmartSearch*.swift` |
| F | `claude/w33-cnt-f` | CNT-9 | `ios/Okiri/Views/Feed/MusicCard*.swift` |
| G | `claude/w33-pay-g` | PAY-6 | `backend/supabase/functions/web-checkout/` (new), `web/` |
| H | `claude/w33-pay-h` | PAY-7 | `_shared/entitlement_*`, App Store Connect configuration |

**Migrations reserved:** 0250–0254.

#### W34 · HQ complete; growth; school-grade security (13 Jan) · 257–390 h

**Exit gate.** Every HQ section in the handoff reads live data; outreach is live on approved templates.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **PAY-8** | Unlimited-plan perks: the language-count limit on lower plans, own scenario, certificate | 30–50 | PAY-3 | O-PAY1 | Each perk is gated server-side |
| **HQ-3** | HQ sections for content operations, marketing, the outreach CRM and newsletters | 45–70 | HQ-2, OUT-1, MKT-3 | O-HQ1 | Each section reads live data; approvals for posts and sends sit in one queue |
| **HQ-4** | HQ support and reviews with reply drafts, the "Ask" box, and the App Store Connect and Stripe connections | 30–45 | HQ-3 | O-HQ1 | A store review appears with a draft reply; "Ask" answers from the read-only views |
| **MKT-5** | Growth kit: store pages per locale, the Apple Ads kit and weekly report, the promotion test, referral and sharing | 55–84 | MKT-2 | O-MKT2 | The four-week promotion report is produced; sharing links carry the language |
| **MKT-6** | Official Okiri items beyond rhymes, and self-hosted video for Kids | 12–20 | CNT-3 | — | A Kids item never plays through a third-party player |
| **CNT-10** | Rights-holder and licence requests (about 60 threads) drafted and tracked, and the lawyer packet | 25–35 | — | O-CNT2, O-LEG1 | Every thread has a status in HQ; nothing is sent without approval |
| **OUT-2** | Outreach live after the owner approves the templates; the conference pack (ACTFL 2027 proposal, spring regional calendar, one-pager) | 10–16 | OUT-1 | O-OUT1 | The first approved batch is sent inside the per-inbox caps |
| **SEC-3** | School-grade security: class-isolation tests in CI, a booked penetration test, SOC 2 tooling started, the Supabase plan decision | 20–30 | SCH-20 | O-OPS2 | Isolation tests run on every school migration |
| **VOX-10** | Speech-worker follow-ups: the speech-data migration and private bucket, the LLM corrector with an automated acceptance rule, code-switch detection tested on real speech, more languages configured | 30–40 | MED-1 | — | Each new route has a licence field and a measured error rate |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A | `claude/w34-pay-a` | PAY-8 | `ios/Okiri/Services/FeatureGate.swift`, `entitlements/` |
| B | `claude/w34-hq-b` | HQ-3 | `web/hq/{content,marketing,crm,newsletters}/` |
| C | `claude/w34-hq-c` | HQ-4 | `web/hq/{support,ask}/`, `backend/supabase/functions/admin/` |
| D | `claude/w34-mkt-d` | MKT-5 | `marketing/aso/`, `marketing/analytics/` |
| E | `claude/w34-mkt-e` | MKT-6 | `marketing/publish/official.mjs`, `media-worker/` |
| F | `claude/w34-cnt-f` | CNT-10, OUT-2 | `docs/outreach/` (new); `marketing/outreach/` |
| G | `claude/w34-sec-g` | SEC-3 | `backend/tools/pg-check/`, `docs/schools/` |
| H | `claude/w34-vox-h` | VOX-10 | `speech-worker/`, `backend/migrations/` (speech data) |

**Migrations reserved:** 0255–0259.

#### W35 · Final audit and the 2.0 releases (14 Jan) · 200–300 h

**Exit gate.** Both apps are submitted as 2.0 with every item in the handoff's inventory built, switched on or held behind a recorded external gate.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **QA-8** | Final completeness audit and fix round: all 44 languages at their milestone, both apps, the dashboards, HQ, and every policy against the real data flows | 180–270 | LNG-L4b, KID-18b, SCH-17, HQ-4 | — | The acceptance report shows every language at L4 or with a recorded exception; no open blocker in either app |
| **STO-16** | Okiri 2.0 and Okiri Kids 2.0 submissions | 20–30 | QA-8 | Owner submits | Both builds are waiting for review |

| Session | Branch | Items | Owns |
|---|---|---|---|
| A–F | `claude/w35-qa-a-f` | QA-8 | by area, disjoint files |
| G–H | `claude/w35-sto-g-h` | STO-16 | submission records |

**Migrations reserved:** 0260–0264.

#### W36 · Gated backlog (when its trigger arrives) · 462–730 h

**Exit gate.** Each item starts only when its trigger (scale, a contract, a platform's consent) is on file.

| ID | Item | Hours | Depends on | Owner input | Done when |
|---|---|---|---|---|---|
| **CNT-11** | Sources that need a contract or a platform's consent: the creator original-file pilot, a TikTok connection, a Dailymotion player, licensed series, music phases 2 and 3 | 320–530 | CNT-3 | O-CNT2 | Each starts only with a signed permission on file |
| **ENG-12** | Recommender v2 (embeddings) after the pool and traffic triggers, and v3 (learned ranking) after about a million impressions | 110–160 | ENG-9 | — | Each version beats the previous one on the holdout |
| **VOX-8** | Self-hosted talk transport, once talk passes about 300,000 minutes a month | 32–40 | VOX-7 | O-VOX2 | Cost per minute ≤ $0.025 with the same metrics |

**Note:** Outside the totals.

## 8. The language programme

The handoff promises 44 languages "with complete curricula and content". Today one language is wired and
none passes the gate the push wrote. This section defines what a language has to pass, in what order the 44
arrive, and how AI-only evidence stands in for a native reviewer.

### 8.1 Five milestones

| Milestone | Meaning | Gate | Who sees it |
|---|---|---|---|
| **L0 Mapped** | The five curriculum files exist and pass: map, notes, phonology, frequency plan, two independent AI reviews. | C1–C6 (`docs/languages/STANDARD.md`) | Nobody |
| **L1 Wired** | Device and server configuration, a licensed lexicon, a voice, a recogniser route, content seeds and proving content exist. The language is behind a gate. | R1–R7 (the same standard) | Test builds |
| **L2 Learnable** | A learner can take the A1–A2 course and nothing in it is known to be wrong. The owner switches it on. | Q1–Q6 at A1–A2 (§8.2) | Everyone |
| **L3 Deep** | B1–B2 passes the same gate, and the placement pool is calibrated. | Q1–Q6 at B1–B2, placement gates P1–P10 | Everyone |
| **L4 Complete** | C1–C2 passes or carries a recorded exception. Speaking and pronunciation data, a Talk route, Kids content and a marketing account exist. | Q1–Q6 at C1–C2, plus the per-language lines of SPK-3, SPK-5, VOX-5, KID-17/18 and MKT-4 | Everyone |

The standard says of its own runtime gate that R4 and R5 "say a service exists for the language, not that
its quality is measured". The quality gate below is what measures it. It is built in LNG-8 and LNG-9 and
runs inside `acceptance.py`, so one report shows C, R and Q for every language.

### 8.2 The quality gate (new in this plan)

| Check | What must hold for the levels being offered | Evidence |
|---|---|---|
| **Q1 Lexicon and profiles** | A licensed lexicon is loaded. At least 80% of ready items carry a lexical profile, or a store-mode level signal where captions may not be used. | Counts from production, in the acceptance report |
| **Q2 Lesson coverage** | Every concept of the offered levels has at least one micro lesson, three probes and proving items, each with a judge verdict. The core word packs for the level bands exist. | `lesson_library` counts per concept |
| **Q3 Generation quality** | On the golden set, the production writer passes at least 80% per item type. A judge from a second model family reviews a random sample of 50 stored items and finds at most 2% with a wrong answer key. Every target-language word in a stored item is an attested form in the lexicon or in a cited text. | The lesson evaluation harness (LES-1), the sample report |
| **Q4 Voice** | Twenty lines synthesised with the language's ElevenLabs voice are transcribed back by a recogniser with a word error rate of at most 10% (20% for grade C languages). | The round-trip report (LNG-9, then VOX-9 for the full voice table) |
| **Q5 Recognition** | The recogniser route meets its bar on a public test set and on 40 synthesised lines. For Okiri Kids, a device or own-server route is named, or voice games are off for the language. | The recogniser report |
| **Q6 Supply** | A starter set of 36 items in each of three bands; at least 150 ready feed items; at least 30 rights-clean items with tappable text; the hourly live smoke green for 48 hours. | The live smoke (LNG-8, REL-2) |

A language that fails one check stays off. A language that passes and later fails its live smoke is hidden
from the language picker at the next config refresh (LNG-8) and raises an alert (REL-2). Learners already
on it keep their course; the owner decides in HQ whether to switch it off for them too.

### 8.3 What replaces a native reviewer

Every language brief was written for a human team: native panels, a linguist, paid readers, volunteer
raters. The rules allow none of them. Each human step has an automated replacement, and where there is no
honest replacement the feature is withheld for that language.

| The briefs ask for | The plan uses | If that is not possible |
|---|---|---|
| A native review of every example in the map (8,595 examples are tagged unverified) | Reviewer A must fetch a cited source and change the tag to verified or attested. Two reviewers who read nothing count as agreement, not evidence. | The example is not taught. |
| Native naturalness ratings of generated text | Retrieval from cited text, an attestation rate, a judge from a second model family, and for grades B and C a second family on every shared item | The item is dropped. |
| A native-labelled speech test set | Public human-labelled sets (FLEURS, Common Voice, WAXAL and similar), plus disagreement between two recognisers calibrated on them | Tap-to-learn on speech is gated by recogniser confidence. |
| "Check by ear" of synthesised speech | The recogniser round trip (Q4); for tonal pairs, a pitch-contour comparison against cited native audio | The line is not spoken. |
| Native-checked reading aids (stress marks, furigana, harakat) | Gold sets from cited human-made sources with a recorded licence; two deterministic tools must agree (SCR-6) | The aid is hidden for that word. |
| Stroke-order sign-off | Two independent machine-readable sources must agree | No tracing for that character. |
| Paid voice recordings, community partners | Not allowed | The language has no voice until ElevenLabs serves it (O-EL2). |
| A lawyer's opinion on a licence | The owner's decision (O-LNG3), or data with no open question | The data is not used. |

### 8.4 Three evidence grades

| Grade | Languages | What the evidence supports | Rules that follow |
|---|---|---|---|
| **A** | fr es en pt-BR de it nl pl id vi ca da nb sv fi ro cs ru el, and on judgement hr sk ms af | Large licensed lexicons, strong model output, public speech test sets | One writer, automated audits, the Q3 sample judge. |
| **B** | sw tl ceb gl hu ko hi ja zh ar ha zu tr | Good models with known failure modes: neighbour-language leak, register drift, readings, tone | A second model family reviews every shared item. Leak checks against the named neighbour language. |
| **C** | so tw kea ht ln am jam pcm | Thin lexicons, weak or unmeasured recognition, no agreed spelling for some, no ElevenLabs language for four | Attested text only: an item may use a form only if a cited source contains it. Two recognisers must agree before a spoken form is taught. The course may stop below C2 with a recorded exception. |

### 8.5 The 44 languages

**Class:** F = the standard factory; N = also needs the `lang-nlp` analyser service (LNG-10); S = a script
language (SCR items); R = needs its own recognition and attested-only content (LNG-LR items).
**Kids speech:** "device" means Apple lists on-device dictation for the language, so a child's speech can
stay on the phone; "server" means it needs Okiri's own server route (KID-14) or voice games stay off.
Apple publishes no locale list for the speech API itself, so KID-14 checks each language on a device.

| # | Language | Code | Grade | Class | L2 in | Kids speech | First blocker |
|---|---|---|---|---|---|---|---|
| 1 | French | fr | A | F | W1 | device | French is hard-coded in 58 files; content is authored only to B1; `docs/curriculum/fr.md` is missing |
| 2 | Spanish | es | A | F | W3 | device | First through the factory; it finds the factory's faults |
| 3 | German | de | A | F | W3 | device | 7 channel seeds; compound splitting |
| 4 | Italian | it | A | F | W3 | device | Elision and clitics in the tokeniser |
| 5 | Portuguese (Brazil) | pt-BR | A | F | W3 | device | The language-code pattern rejects `pt-BR`; `pt` alias |
| 6 | Dutch | nl | A | F | W8 | device | Flemish is unmeasured; corpus licences |
| 7 | Swedish | sv | A | F | W8 | device | Leak checks against Danish and Norwegian |
| 8 | Romanian | ro | A | F | W8 | server | Diacritic loss (ș, ț) |
| 9 | Indonesian | id | A | F | W8 | server | Colloquial gap; Malay leak |
| 10 | Danish | da | A | F | W8 | device | Two channel seeds |
| 11 | Norwegian Bokmål | nb | A | F | W8 | device | `no` against `nb` in vendor lists |
| 12 | Polish | pl | A | N | W9 | server | Morphology; GPL and non-commercial models |
| 13 | Turkish | tr | B | N | W9 | device | Dotted and dotless i; suffix chains |
| 14 | Finnish | fi | A | N | W9 | device | Colloquial normaliser |
| 15 | Czech | cs | A | N | W9 | server | Non-commercial licences on the usual tools |
| 16 | Hungarian | hu | B | N | W9 | server | No commercially clean lemmatiser |
| 17 | Catalan | ca | A | N | W9 | server | Spanish interference; no Valencian voice |
| 18 | Croatian | hr | A | N | W10 | server | Drift toward neighbouring standards |
| 19 | Slovak | sk | A | N | W10 | server | Czech drift; empty catalogue |
| 20 | Malay | ms | A | F | W10 | device | Indonesian drift; empty catalogue |
| 21 | Vietnamese | vi | A | N | W10 | device | The text layer: NFC, tone marks, segmenter |
| 22 | Tagalog | tl | B | N | W10 | server | Taglish spans; `fil` against `tl` |
| 23 | Afrikaans | af | A | F | W10 | server | Recognition is only "good"; six voices |
| 24 | Galician | gl | B | F | W11 | server | Thin feed; no Galician voice; Spanish leak |
| 25 | Cebuano | ceb | B | N | W11 | server | Tagalog leak; no recogniser of known accuracy |
| 26 | Swahili | sw | B | N | W11 | server | Agglutinative lemmatiser |
| 27 | Hausa | ha | B | N | W11 | server | Tone and vowel length cannot be verified; hooked letters dropped |
| 28 | isiZulu | zu | B | N | W11 | server | Clicks; recognition near 30% word error |
| 29 | Russian | ru | A | S | W16 | device | Lemmatiser licence; stress marks |
| 30 | Greek | el | A | S | W16 | server | A lemmatiser has to be built |
| 31 | Korean | ko | B | S | W16 | device | Speech-level drift |
| 32 | Hindi | hi | B | S | W18 | server | The tokeniser cuts combining marks; stroke data licence |
| 33 | Japanese | ja | B | S | W18 | device | Kanji readings; share-alike stroke data |
| 34 | Lingala | ln | C | R | W20 | server | The only good recogniser is non-commercial; C1–C2 out of reach |
| 35 | Haitian Creole | ht | C | R | W20 | server | No caption source; not in ElevenLabs' language list |
| 36 | Somali | so | C | R | W20 | server | No automatic captions; recognition near 42% word error |
| 37 | Chinese (Mandarin) | zh | B | S | W21 | device | Tone scoring; stroke data licence; segmentation |
| 38 | Arabic | ar | B | S | W21 | device | Right-to-left layout; dialect track; GPL analyser data |
| 39 | Amharic | am | C | S | W21 | server | No specification yet; the reading aid |
| 40 | Jamaican Patwa | jam | C | R | W22 | server | No spelling table; recognition unmeasured; no ElevenLabs language |
| 41 | Nigerian Pidgin | pcm | C | R | W22 | server | Models write English with Naija words; not in ElevenLabs' list |
| 42 | Twi | tw | C | R | W22 | server | No ElevenLabs voice; no caption source |
| 43 | Cape Verdean Creole | kea | C | R | W22 | server | No voice anywhere |
| 44 | English | en | A | F | W26 | device | Needs the interface in another language first (NAT-3) |

Not on the list, and not in this plan: Yoruba, Tigrinya, Oromo, Fula, Kikongo.

### 8.6 What one language costs to reach L2

The onboarding kit (LNG-9) runs these steps for a language with one command and writes the acceptance
report: manifest → licensed lexicon → tokeniser plug-in → content seeds → an AI-written query bank → an
automatic starter set (36 items in each of three bands) → a voice chosen by the round-trip check → a
placement bank → A1–A2 lessons and packs generated, judged and stored → the acceptance run with the live
smoke.

| Class | Languages | Hours each to L2 (from the wave tables) | On top, shared |
|---|---|---|---|
| F, first | Spanish | 35–55 | The language machine, W2: 224–328 |
| F and N | 26 more; English is 30–45 | 18–38 | `lang-nlp` for class N: 40–60 |
| S | 8 | 25–70 | The script core and gold sets: 95–140 |
| R | 7 | 40–73 | Workers, host and a GPU: 78–110 |

After L2 a language still needs depth (7–14 hours across L3 and L4 if the pipeline holds), a placement pool
(2–4), speaking and pronunciation data (5–7), Kids content (8–14) and a marketing account (4–6).

### 8.7 Supply inside the real YouTube quota

One Google Cloud project has 100 `search.list` calls a day and 10,000 units for everything else, and the
rules forbid a second project. The ingest design in the specs needs about 3,170 searches and 44,000 to
51,000 units a day for 44 languages. The drafted application asks for 1,500 searches and 20,000 units.

So until Google answers (§4.4):

- LNG-7 splits both buckets by language and gives new languages priority for their starter set.
- A language's first 150 items are built over several days, from channel uploads lists (1 unit a page)
  before searches.
- STO-12 rewrites the application to ask for what 44 languages need, with the arithmetic shown.
- The thin languages get their supply from rights-clean sources that cost no quota (CNT-3 to CNT-6).

## 9. Owner decisions

There are 55 open decisions. Each row gives the date it is first needed and what the sessions do if there is
no answer.

- **A default is taken at its deadline when it is reversible.** It is recorded in the wave's status file,
  and changing it later costs a config change or a small edit.
- **"Waits for you" means no session will act.** These are the irreversible choices, anything that spends
  money, anything that sends a message to a person outside, and facts only the owner has. There are 25.

**The ten that matter this week, in the order to do them:** O-SEC1 (revoke the keys), O-APL1 (enrol),
O-EL1 and O-LEG1 (write the two letters), O-LLM1 (fund the capped key), O-WEB1 (company details), O-APL2
(bundle IDs), O-KID0 (the Kids audience), O-YT2 (stop the caption pulls and approve the purge), O-OPS2
(recovery and staging).

Beyond decisions, the owner's hands are needed for device runs (STO-1, STO-9, VOX-3, SCH-20, SCR-5), for
entering answers in App Store Connect (STO-10) and for each submission.

### Now: before W1 starts (10–11 December)

| ID | Decision | Needed by | If there is no answer | First needed in |
|---|---|---|---|---|
| **O-SEC1** | The three keys in `expo/dist/` and the public repository. Revoke the keys in the provider dashboards whatever their age. Then choose: make the repository private, or purge the history, and approve removing `expo/dist/` (the rules say never to touch `expo/` without you). | Now | **Waits for you.** SEC-1 adds ignore rules, a secret scan and a lint, and waits. Nothing is deleted or rewritten. | SEC-1 |
| **O-APL1** | Enrol in the Apple Developer Program. Individual, or organisation (needs a D-U-N-S number first). Schools contract with a legal entity, and Apple says a later move to an organisation keeps the Team ID. | Now | **Waits for you.** Recommended: the organisation if the company and its D-U-N-S number exist today; otherwise individual now. | STO-7 |
| **O-EL1** | Ask ElevenLabs in writing for three things: approval of Okiri Kids as a product for under-18s that plays pre-generated speech of Okiri's own text; approval of use by public schools and universities ("Government Entity"); and an Enterprise quote with Zero Retention Mode. | Now | **Waits for you.** No ElevenLabs audio ships in Okiri Kids, and no public-school contract is signed, until the approval is in writing. Only you can grant a temporary exception that uses the iPhone's on-device voice. | KID-1, KID-8, KID-10, KID-15 and 1 more |
| **O-LEG1** | A lawyer, and the list to send: the adult policy and terms at 18+, the children's privacy policy, the consent method, the retention policy and security programme COPPA now requires, the school terms, the paid-launch terms, the content rights rules, outreach email. | Now | **Waits for you.** Adult documents ship as your own statements. Anything that collects a child's data waits for the review. | KID-1, STO-6, KID-10, PAY-5 and 5 more |
| **O-LLM1** | Fund OpenRouter. Recommended: a new key with a hard monthly cap, a balance alert at 50% and 80%, and the old key revoked. Check the activity page first: the account ran dry while the app's ledger shows well under a dollar a day. | W1 (11 Dec) | **Waits for you.** Without it there are no generated lessons, rewrites, Kiri or Talk replies, and no submission. | LES-1, REL-1 |
| **O-LLM2** | Which model writes lessons and which judges them. Today one small model does both. | W1 (11 Dec) | The configured writer stays if it passes 80% per item type on the golden set; otherwise the cheapest model that does. The judge comes from a different model family. | LES-1 |
| **O-LES1** | Import the lesson items that the push's agents wrote offline and that pass the rule checks and the judge, for French bands 1–2 and A1–A2. | W1 (11 Dec) | Yes. Each row is tagged with its source so one query removes them. | LES-2 |
| **O-LNG1** | What "reviewed" means with no native speakers: two independent AI reviews, the first of which must fetch a cited source for every example it passes (§8.3). | W1 (11 Dec) | As §8.3. | LNG-0, LNG-es, QA-3 |
| **O-OPS1** | Where alerts go. | W1 (11 Dec) | Email to your support address and the HQ alerts feed. Push comes with HQ v2. | REL-1 |
| **O-OPS2** | The Supabase plan: point-in-time recovery, and a staging project or branch. | W1 (11 Dec) | **Waits for you.** No spend. The pg-checks run against a local Postgres in CI, and the missing point-in-time recovery is recorded as an open risk. | OPS-2, REL-2, SEC-3 |
| **O-CI1** | If the repository becomes private, macOS CI is metered: $0.062 a minute against $12 (Free) or $18 (Pro) of included use a month, about 190 to 290 minutes. | W1 (11 Dec) | Public repository: GitHub's macOS runner. Private: Xcode Cloud for the build gate (25 hours a month come with the Developer Program) and Linux runners for everything else. | INT-2 |

### For the language machine and the store-mode engine (12–13 December, W2–W3)

| ID | Decision | Needed by | If there is no answer | First needed in |
|---|---|---|---|---|
| **O-LNG3** | Licences for language data. Proposed allow-list: public domain, CC0, CC BY, Apache, MIT, BSD; CC BY-SA with attribution, the derived table kept separate and publishable; GPL tools only on the server behind a service boundary; never non-commercial or no-derivatives data. | W2 (12 Dec) | The proposed allow-list. Data with an open licence question is not loaded. | LNG-6, LNG-10, LNG-W3, SCR-1 and 4 more |
| **O-LNG4** | Language codes. Canonical codes are the handoff's 44. Aliases: `pt` → `pt-BR`, `no` → `nb`, `fil` → `tl`, `ak` → `tw`. | W2 (12 Dec) | The alias table as listed. | LNG-1, LNG-2 |
| **O-LNG5** | How a script is taught: a script track with its own gate before A1, with romanisation as an aid that fades per learner. | W2 (12 Dec) | As stated. | LNG-3, SCR-1 |
| **O-YT3** | How a third-party YouTube video gets a level when its captions may not be used. | W3 (13 Dec) | Channel and creator priors, title and metadata features, and the learner's own "too hard" and "too easy" signals. A video with no usable signal appears only in Discover. | ENG-3 |
| **O-WEB1** | Company details for `web/company.json`: legal name, postal address, support and privacy addresses. | W3 (13 Dec) | **Waits for you.** The legal pages cannot go live without them. | STO-6 |

### For the release behaviour of Okiri 1.0 and the Kids scope (14 December, W4)

| ID | Decision | Needed by | If there is no answer | First needed in |
|---|---|---|---|---|
| **O-APL2** | Bundle IDs and store names for both apps. Fixed for good at the first build upload. | W4 (14 Dec) | **Waits for you.** No session acts. | STO-7, KID-10 |
| **O-APL3** | iPhone only, or iPad too. | W4 (14 Dec) | iPhone only. iPad can be added in a later version; it cannot be taken away. | STO-7 |
| **O-APL4** | How App Review signs in. | W4 (14 Dec) | Guest use, plus a prepared account with history, named in the review notes. | STO-8 |
| **O-AGE1** | The 18+ rating. Apple's questionnaire will calculate a lower rating; a EULA with a higher minimum age makes "Override to Higher Age Rating" mandatory. Also a first-run age statement and the Declared Age Range entitlement. | W4 (14 Dec) | Override to 18+. A neutral age statement at first run. The declared range is honoured wherever the system provides it. The pointer to Okiri Kids appears once Kids is live. | STO-5 |
| **O-YT1** | Store mode as the default in every released build, including TestFlight, sandbox and unknown channels; and the live flag on at launch. | W4 (14 Dec) | Yes for the build default: it is a binding rule and the YouTube application attests to it. You flip the live flag in HQ on launch day (REL-3). | STO-2, REL-3 |
| **O-YT2** | Stop pulling YouTube captions through Supadata, and purge what was derived from them. The Developer Policies forbid obtaining scraped YouTube data (III.E.6). | W4 (14 Dec) | **Waits for you.** Recommended: stop when the submission build is cut (W6) and purge after it. Your decision for the push was that the pulls continue, so no session stops them or deletes anything without you. Rows are tagged by source from W1. The YouTube application (STO-12) is not sent while the pulls run. | STO-3 |
| **O-ENG1** | The bars for engine gates G4, G3 and G8, which the present design cannot reach as written. | W4 (14 Dec) | The bars the 60-day simulation supports, recorded in the gate ledger with the reason. | ENG-4 |
| **O-KID0** | Who Okiri Kids is for in Apple's terms. The Kids Category has three bands (5 and under, 6–8, 9–11) and is permanent once approved; outside it, the name and screenshots may not imply a children's audience. The handoff puts ages 13–17 in this app. | W4 (14 Dec) | **Waits for you.** Kids 1.0 is built for ages 4–12. The record is not created until you choose the band. Ask Apple about a teen audience before KID-15. | KID-1, KID-10, KID-15, KID-16 |
| **O-SCH2** | Any school screen in Okiri 1.0? | W4 (14 Dec) | No. The school stack stays behind its compile flag; teachers arrive through the web from W15. | SCH-1 |

### For the submissions and the review window (16–19 December, W6–W9)

| ID | Decision | Needed by | If there is no answer | First needed in |
|---|---|---|---|---|
| **O-KID2** | The fox: a name and a canonical character sheet. | W6 (16 Dec) | Unnamed ("the fox"), the existing pose sheet without the sad, grumpy and crying poses. | KID-7, KID-13b |
| **O-KID4** | Kids languages and their order. | W7 (17 Dec) | French and Spanish at 1.0, then the order in which languages reach L2. | KID-9, KID-17, KID-18a, KID-18b |
| **O-YT4** | Submit the YouTube audit and quota form from your Google account, with the screencast. | W7 (17 Dec) | **Waits for you.** No session acts. | STO-12 |
| **O-HQ1** | HQ connections: an App Store Connect key, Stripe, a Supabase management token, and a separate origin `hq.okiri.app`. | W8 (18 Dec) | **Waits for you.** Nothing is connected; the panels say so. | HQ-2, HQ-3, HQ-4 |
| **O-MKT1** | Social accounts. 44 languages on four platforms is 176 accounts, about 90 hours of your time to create, plus the posting service account, the handle scheme and the daily volumes. | W8 (18 Dec) | **Waits for you.** French only. No account is created and nothing is posted without you. | MKT-1, MKT-2, MKT-4a, MKT-4b and 2 more |
| **O-MKT2** | Render credits and the judge budget for marketing. On the configured model the judge alone would cost $10,000 to $18,000 a month at 44-language volume. | W8 (18 Dec) | **Waits for you.** A cost cap per item and per day; French only; the judge samples. | MKT-1, MKT-3, MKT-5 |
| **O-NL1** | The newsletter provider and a postal address (CAN-SPAM requires one). | W8 (18 Dec) | **Waits for you.** Lists collect sign-ups; nothing is sent. | MKT-1, NL-1 |
| **O-PAY1** | Prices, the minutes in each plan, and what happens to accounts opened before the paywall. | W8 (18 Dec) | **Waits for you.** PAY-1 prepares a one-page decision sheet with the unit costs. | PAY-1, PAY-3, PAY-5, BIZ-1 and 2 more |
| **O-VOX3** | A host for the Python services (analyser, speech and media workers) and a GPU for own recognition. | W8 (18 Dec) | **Waits for you.** No spend. The analyser runs in CI only, and every item that needs a host waits. | MED-0, MED-1, LNG-LR1, VOX-6 and 1 more |
| **O-ENG2** | Turn the topic classifier on for every wired language. | W9 (19 Dec) | On, inside the LLM cap. | CNT-2 |

### For money, content, reach and the low-resource languages (20–23 December, W10–W13)

| ID | Decision | Needed by | If there is no answer | First needed in |
|---|---|---|---|---|
| **O-CNT1** | The rights rules for the library and media (L1–L21) and the lawyer packet. | W10 (20 Dec) | Strict: public domain and CC0, CC BY and CC BY-SA text; no non-commercial or no-derivatives work; the storefront filter by country. | LIB-1, LIB-2, RD-1, CNT-3 and 5 more |
| **O-CNT3** | A host for Okiri's own audio and video. | W10 (20 Dec) | **Waits for you.** No spend. Text and images only until answered. | MED-1, CNT-4, RD-2 |
| **O-PAY3** | Apple Family Sharing for subscriptions. | W10 (20 Dec) | Off. Families use the Family plan's own seats (PAR-2a). | PAY-3, PAR-2a |
| **O-LNG2** | Low-resource languages: may a language ship with a course that stops below C2, or without Talk, if the evidence does not support more? | W11 (21 Dec) | Yes, with the limit stated in the language picker and recorded as an exception. No "beta" label. | LNG-W5, LNG-LR1, LNG-LR2, LNG-L3b and 4 more |
| **O-OPS3** | The inbox. The domain's mail is on Google Workspace, so the planned Cloudflare worker would never see it. | W11 (21 Dec) | The Gmail connector: read and draft only. Nothing is sent without you. | OUT-1, OPS-4 |
| **O-OUT1** | The outreach domain, the sending service and the templates. | W11 (21 Dec) | **Waits for you.** The system is built dry. Buying the domain and every send wait for you. | OUT-1, OUT-2 |
| **O-NAT1** | Interface languages: five, or six with French. | W12 (22 Dec) | Six: English, Spanish, Chinese, Hindi, Brazilian Portuguese, French. | NAT-1, NAT-3 |
| **O-MKT3** | Which formats go to the next languages, and whether formats built on third-party clips are published at all. | W13 (23 Dec) | Formats on Okiri's own or licensed footage only. | MKT-2 |

### For schools, families, voice and scripts (24–29 December, W14–W19)

| ID | Decision | Needed by | If there is no answer | First needed in |
|---|---|---|---|---|
| **O-EL2** | A language with no ElevenLabs voice (Cape Verdean Creole, Twi; Haitian Creole and Nigerian Pidgin are not in the published lists). | W14 (24 Dec) | The language ships without spoken lines and without Talk if it fails the voice test, and says so. No other voice is used. | VOX-9, LNG-LR1, LNG-LR2, VOX-5 and 1 more |
| **O-KID1** | The Kids backend: a separate Supabase project, as the spec says, or a `kids` schema in the main project, as the push built it. | W14 (24 Dec) | **Waits for you.** Recommended: a separate project, the only choice that keeps a child's data apart from adult data by construction. `0044_kids_family.sql` is deployed nowhere until you choose. | KID-11 |
| **O-SCH1** | Where classroom data for under-18s lives: with Kids, as the handoff says, or in the main backend, as the Codex branches build it. | W14 (24 Dec) | With Kids. Until SCH-2 lands, classes are for adults only. | SCH-1, SCH-2, KID-15 |
| **O-VOX1** | The streaming recogniser for live talk. | W14 (24 Dec) | ElevenLabs' real-time recogniser, measured against the numeric bars in VOX-1. | VOX-1, SPK-7, VOX-7 |
| **O-VOX2** | The live transport (LiveKit Cloud) and a separate LLM key for live talk. | W14 (24 Dec) | **Waits for you.** The spike runs on free tiers; production use waits. | VOX-1, VOX-2, VOX-8 |
| **O-KID3** | The verifiable parental consent method. | W15 (25 Dec) | **Waits for you.** Kids 1.1 does not create a child's server record until the lawyer has agreed the method. | KID-12, PAR-2a, PAR-2c |
| **O-SCH4** | Student media, under-13s in classes, and who may message whom. | W16 (26 Dec) | No student media. No under-13 class accounts. Messages are teacher-to-class with approval; no student-to-student private messages. | SCH-9, SCH-10, SCH-15 |
| **O-SCH5** | The wording that tells a student their teacher can steer their feed. | W16 (26 Dec) | A plain banner in the class space, drafted in SCH-8. | SCH-8 |
| **O-SCH3** | The transport for live class. | W17 (27 Dec) | The transport the live-class branch already uses and load-tested with 40 streams. | SCH-11 |
| **O-SCH6** | The order of sign-in and roster partners, and the partner applications. | W19 (29 Dec) | **Waits for you.** Google and Microsoft sign-in first; then Clever, ClassLink, Google Classroom, Canvas. The applications are yours to send. | SCH-12, SCH-17 |

### Later

| ID | Decision | Needed by | If there is no answer | First needed in |
|---|---|---|---|---|
| **O-CNT2** | Emails to rights holders and licensors (about 60 threads). | W25 (4 Jan) | **Waits for you.** Drafted and tracked. None is sent without you. | RD-3, CNT-9, CNT-10, CNT-11 |
| **O-PAY2** | US web checkout through Stripe. | W33 (12 Jan) | **Waits for you.** Built behind a switch that stays off. | PAY-6 |

## 10. Critique of `plan-24h.md`, and what to change in the remaining hours

Written at about 17:40 UTC on 9 December, in the first hour of the push, against the commits and status
files on the `claude/p24-*` branches. Where a session has already done something, the row says so.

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
| 1 | **Make a real Apple build a condition of every `main` fast-forward.** The quickest route: the hub brought a second workflow, `native-ui-candidate.yml`, that already runs `xcodebuild test` on a macOS runner in two groups, but only for pushes to the old Codex branch. Point its trigger, and the trigger of `ios-simulator.yml`, at `main`, `integration/**` and `claude/p24-**`. Add a `build-for-testing` step for `OkiriKids` when it lands, and one for a configuration with `OKIRI_SCHOOL_WORKSPACES` set. Until that lands, dispatch the workflow by hand on `claude/p24-integrate` before each fast-forward. | At 17:40 UTC no macOS workflow fires on the integration branch: `ios-simulator.yml` triggers only on the old handoff branch and runs four tests. The Linux harness compiles no views. The hub brings about 30,000 lines of SwiftUI that Xcode has never compiled with the school flag on, the Kids targets were added to the project file without a Mac, and Rork builds from `main`. The audits already found one Darwin-only compile error and five closure ternaries, the pattern that crashes Xcode. | Session 1, 0.5 h. The repository is public today, so the macOS runner costs nothing; see change 7. |
| 2 | **Give every audit fix an owner.** The plan assigns the merge mechanics but not the correctness fixes in the table in §10.3. | Without owners they land on `main` as known defects. Two of them (the closure ternaries, the open `typed-search` endpoint) block a build or a deploy. | Sessions as listed in §10.3, about 14–20 h in total |
| 3 | **Post one migration table now.** The hub holds 0036, 0048–0052, 0056–0062, 0066 and 0068. Sessions have since picked their own numbers: 0037 (session 4), 0044 (session 10), 0080 (session 11). Nothing collides, by luck. Reserve the rest: 0038–0039 backend follow-ups (session 4); 0045–0047 Kids (session 10); 0069–0074 lessons and engine (sessions 5, 6); 0075–0079 languages and store (sessions 7, 8, 9); 0081–0089 spare. Rule: a migration depends only on lower numbers, and never on the undeployed school range 0048–0068. | Three sessions each needed "the next free number" in the first hour. The Codex night produced two different `0058` files this way. From W1 the numbers are reserved per wave (§1.4). | Session 1 posts the table, 0.2 h |
| 4 | **Treat `Tuning.swift`, `config.ts`, `project.pbxproj`, `LanguagePair.swift`, `TargetLanguageConfig.swift` and `user_data_registry_test.ts` as hot files.** For the two constants files, each session appends one block at the end under its own `MARK`, and never reorders. | The rules send every new constant to two files of 2,835 and 2,150 lines, so every session edits them. The script line is rewriting `LanguagePair` (`targetCode`) while the language sessions plan to wire configs. Sessions 9 and 10 and the hub all touch the project file. | Session 1 posts the rule; no cost |
| 5 | **Languages: finish a few, in order, before touching the rest; and do not wire anything before R6.** Order: `fr` (the reference: generate `docs/curriculum/fr.md` from `ConceptTaxonomy.swift`), `es`, `de`, `it`, `pt-BR`, then `nl`, `sv`, `pl`, `tr`, `id`. Reconcile session 8's draft notes standard with `STANDARD.md` now, not at the end. Require reviewer A to fetch sources and turn `[I]` tags into `[V]` or `[V-att]`; a pass by two reviewers who read nothing is agreement, not evidence. Record an evidence grade next to C6 for `ln`, `ht`, `jam`, `pcm`, `kea`, `tw`, `so`, `ha`, `am` and `zu`. Leave R1–R2 wiring until the script line has landed and the target-pack design is settled. | The gate reports 0 of 44. The 43 maps carry 8,595 unverified tags and 516 open judgement calls. Forty-four languages at C3 are worth less at hour 24 than ten languages through C1–C6 plus a proven method. C5 needs the licence text actually read; if a session cannot reach the licence host it must say so and leave C5 failing. | Sessions 7 and 8 |
| 6 | **Lessons: measure the production writer, and let the evaluation feed production.** (a) Replay all 366 stored rejection candidates, which are real output of the configured production writer, through the new reader and checks; the audit suggested 20. (b) Keep the writer behind an adapter so the same golden set runs against any model. (c) Report pass rates per item type per writer. (d) Offer the owner one decision (§9, O-LES1): import the items that the push's own agents wrote offline and that pass the rule checks and the judge into `lesson_library` for French bands 1–2 and the A1–A2 concepts, through session 4, so that French has real lessons when the push ends with OpenRouter still unfunded. | Round 1 on `claude/p24-lessons` saved 19 of 22 golden cases, with stand-in agents as writer and judge. That says the prompt and the checker now agree. It says little about the model production uses, which has still never passed the rule checks. The replay costs nothing and measures the real one. The import turns a test into the first content the library has ever held. | Session 6; session 4 for the import if approved |
| 7 | **Keys: "old and unused" is not "revoked".** Ask the owner to revoke the three keys in `expo/dist/` in the provider dashboards whatever their age, and to open the OpenRouter activity page: the account ran out of credit while the app's own ledger shows about $0.60–0.70 a day. Then decide between a private repository and a history purge. A private repository makes the macOS CI in change 1 a metered cost. | The repository was still public at 17:05 UTC. Revoking an unused key costs nothing. Spend that the ledger does not explain would mean someone else is using a key. | Owner, 15 minutes |
| 8 | **Store mode: two things that cannot wait for the HQ switch.** (a) Tag every row derived from Supadata captions of YouTube videos (levels, lexical profiles, clip windows, lesson items) with its source, so the later purge is one query. (b) Write down that the submitted binary must default to store mode for TestFlight, sandbox and unknown channels; today those follow the live flag, which is off, and App Review and Google's auditor both run in that state. | Revision 1 keeps caption pulls running and takes store mode out of session 9. Each day adds rows that a later purge must trace. The release default is a change to the reviewed binary, so it must be scheduled, not forgotten. | (a) session 4, 2 h. (b) is item STO-2 in Phase 2 |
| 9 | **Engine: start the backend half of phase B now.** Findings 6 and 10–13 (the page tail that drops news and the learner's own vocabulary items, `œ` folding, clitic lemmatisation, server-side dislikes, the outlet-name guard) are in backend files that are not hot. Only the device fixes need R6. | Session 5 is idle until R6, which the plan puts at +12 h and which will more likely be +14 to +16 h. | Session 5, coordinating with session 4 |
| 10 | **Kids: keep v1 on the device, and do not deploy `0044_kids_family.sql` yet.** Session 10's handover keeps a child's data on the phone, which is right. It also adds a `kids` schema and a `kids` function in the main project, on the assumption that the owner will answer K1 that way. Hold that migration until the owner has answered O-KID1 (separate project or schema) and O-KID3 (consent method). Before the app name is reserved, put one question to the owner (§9, O-KID0): Apple's Kids Category bands stop at 9–11 and "For Kids" wording is reserved for that category, while the handoff puts 13–17 in this app. | A local-only v1 needs no verifiable parental consent, which is the Kids spec's own design. Tables deployed now would be migrated again if the owner chooses a separate project, and a table that can hold a child's record changes what the privacy policy must say. | Session 10; session 4 holds the deploy |
| 10b | **Kids: decide whether there are one or two engines.** Session 10 built a Kids engine of its own under `ios/OkiriKids/Engine/`, with its own mastery rule (right recognition and right recall on two days) and its own daily plan. The handoff says Kids runs on the same engine as Okiri. | Two engines mean two mastery rules, two schedulers and two sets of goldens to keep true in 44 languages. Recommended: the Kids game builders, session limits and rewards stay Kids-only; anything that schedules review or decides mastery calls the shared engine, which is item KID-2. If the owner prefers a separate small engine for ages 4–12, amend the handoff so later sessions do not "fix" it. | Owner, one line; sessions 10 and 5 |
| 11 | **HQ: say what the store-mode switch really does.** Session 11's one write path is typed, needs a reason, is concurrency-checked and audited, which is the hard part. Add two things: a warning that turning store mode off after release contradicts the YouTube application, and a line that shows what each client follows (an App Store build forces store mode on whatever the flag says; TestFlight and unknown channels follow the flag until STO-2). | The owner will read this switch as "store mode for everyone". Today it is not. | Session 11, 1 h |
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
| School privacy gaps (deletion sweep for the activity ledger, student media, retention jobs). They can wait while the stack is dark, but the widened exemptions in `user_data_registry_test.ts` should be narrowed now | codex-school-0912 | Session 1 notes it; fixed in Phase 4 (SCH-1) |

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
   YouTube captions, and no build has run on a phone. Those are Phase 1 and Phase 2 of this plan (§7).

## 11. Risks

Facts about third parties in this section were read from the primary pages on 9 December 2026; the pages
are listed in appendix C. Quotation marks mean the words are theirs. This is not legal advice.

### 11.1 The twelve that could change the plan

| # | Risk | If it happens | First mitigation | Detail |
|---|---|---|---|---|
| 1 | YouTube captions are still obtained outside the API, and levels and lexical profiles are built from them | A key revoked or a quota cut, and an audit form that could not be signed truthfully | Store mode as the release default; the owner's word to stop the pulls and purge (STO-2, STO-3, O-YT2) | Y1 |
| 2 | The default YouTube quota allows about a thirtieth of the searches and a fifth of the units that 44 languages need, and the audit has no service level | Thin feeds in most languages for weeks or months | Quota split by language, uploads lists before searches, rights-clean sources (LNG-7, CNT-3 to CNT-6) | Y2 |
| 3 | ElevenLabs has not approved a product for under-18s | No voice in Okiri Kids, no teen band, no public-school contract | Ask today (O-EL1) | E1, E2 |
| 4 | Apple's Kids Category stops at age 11 and is permanent; the handoff puts ages 4–17 in one app | The teen band has no home, or the app is bound to rules it cannot keep | Decide the band before the record exists (O-KID0); build 1.0 for ages 4–12 | K1 |
| 5 | The plan needs 35 usage windows the size of this push | Every date moves | Three calendars, a shed order, three re-estimate points (§3.5, §4.3, §6.4) | C1 |
| 6 | Parallel work is not integrated as it is written | A repeat of the Codex night: output that costs more to land than to write | The wave protocol, file ownership, the macOS build gate (§1.4, INT-2) | C2 |
| 7 | AI-only evidence is too weak for eight languages | Wrong forms taught with nobody able to notice | Attested text only, two recognisers must agree, recorded exceptions, a kill switch per language (§8.4) | C7 |
| 8 | The production lesson writer has never passed the rule checks | No lessons in any language, or bad ones | Measure the real writer first, a judge from a second model family (LES-1, O-LLM2) | C5, C6 |
| 9 | Provider keys sit in a public repository and one provider's balance ran out without explanation | Someone else's spend, or data exposure | Revoke today; close the leak (O-SEC1, SEC-1) | S1 |
| 10 | The first submission comes from a new account in late December | Approval in January, not December | A review on-call session and six waves that do not depend on the answer (REV-1, W8–W13) | A1 |
| 11 | The amended COPPA rule is in force and Kids 1.1 creates child records | Enforcement exposure | Kids 1.0 stays on the device; consent, retention policy and security programme before any record (KID-12, KID-19) | K2 |
| 12 | 176 automated social accounts look like a spam network | Accounts actioned across the brand | Ten languages at a time, only accepted languages, AI labels always, stop at the first action (MKT-4a to MKT-4d) | P1 |

### 11.2 YouTube

| # | What is known | What the plan does | What remains |
|---|---|---|---|
| **Y1** | Developer Policies III.E.6: an API client must not "directly or indirectly, scrape YouTube Applications or Google Applications, or obtain scraped YouTube data or content". III.I.14 bans "any technology other than YouTube API Services to access or retrieve API Data". The official `captions.download` needs the video owner's permission. Sanctions listed in the policy guide: "reduction of your API quota, revoking your API keys… termination of the Google account". Production pulls captions through Supadata by the owner's decision for the push; every French level and lexical profile comes from them. | STO-2 makes store mode the default in every released build. STO-3 switches the pulls off, moves the API key into a header and writes the purge migration. ENG-3 gives third-party video a level without caption text. Rows are tagged by source now (§10.2, change 8). STO-12 states the true position in the application. | Both the stop and the purge wait for the owner (O-YT2): the owner's decision for the push was that the pulls continue. I found no public case of a key revoked specifically for third-party transcripts; the policy text is clear regardless. |
| **Y2** | Default quota per project: "100 search.list calls, 100 videos.insert calls, and 10,000 units per day combined for all other endpoints". III.D.1.c: "exactly one (1) API Project" per client. More needs the audit form, answered "as soon as possible"; one third-party report says weeks to months. Quota unused for 90 days can be reduced. The specs' ingest design needs about 3,170 searches and 44,000–51,000 units a day for 44 languages. | LNG-7 splits both buckets by language. The kit builds a starter set from uploads lists first. STO-12 asks for what the plan needs and shows the arithmetic. CNT-3 to CNT-6 supply the thin languages without quota. | The answer's date. At the design's rates the default covers the units of about nine languages and the searches of fewer than two. Searches are the constraint, which is why the kit reads uploads lists first. |
| **Y3** | Required Minimum Functionality: the player is at least 200 by 200 pixels and "You must not display overlays, frames, or other visual elements in front of any part of a YouTube embedded player". III.I.9 bans background play. III.F.3.a: "API Clients must not charge users to watch content in an embedded YouTube player". | QA-1 checks each rule on the release candidate. The paywall (PAY-3) never gates playback of an embedded video. Tap-to-learn panels sit outside the player rectangle. | Whether an auditor accepts learning panels beside the player is not stated anywhere. The evidence pack shows them. |
| **Y4** | III.E.4.d: stored API data is refreshed or deleted within 30 calendar days; III.E.4.g: within 7 days of a user's request. | STO-3 adds the refresh-or-delete job and deletes rejected channels' data. | None, once the job runs. |
| **Y5** | III.E.4.j: a client "must look up the Made For Kids status of each YouTube video that it embeds" and turn tracking off for those. III.J: a child-directed client must notify Google. YouTube's terms set a minimum age of 13. Apple rates unrestricted web access 16+. | Okiri Kids 1.0 shows no YouTube video. Okiri filters Made for Kids video out (STO-2). KID-16 ("Show time" on an owner allowlist) is sized and gated on O-KID0 and on a child-directed notice to Google. | Whether App Review accepts a gated embedded player in a Kids Category app is not documented. Assume not, until asked. |

### 11.3 Vendor terms

| # | What is known | What the plan does | What remains |
|---|---|---|---|
| **E1** | ElevenLabs' Prohibited Use Policy (9 October 2026): "Apps, products, or experiences directed at individuals under 18 are prohibited unless we have assessed and approved them in writing. Where approved, you must obtain any parental consent required by applicable law and maintain records of that consent." The policy covers output, so stored speech in a children's app is in scope. | O-EL1 asks today. The Kids content pipeline (KID-8) keeps the voice behind an adapter. No ElevenLabs audio ships in Kids before the approval. | The answer, and its conditions. The fallback voice breaks a binding rule and is the owner's call alone. |
| **E2** | The same policy requires prior written approval for use by a "Government Entity", which includes bodies "owned or controlled by a government". Public schools and universities fall within it on a plain reading. | The same letter asks. BIZ-1 and BIZ-2 do not sign a public-school contract before the answer. | The answer. |
| **E3** | "You may not submit voice recordings of anyone under 18 to create or train a voice model." Nothing permits sending a child's speech to the recogniser or to an agent. | Already a rule: a child's speech is recognised on the device or on Okiri's own server and deleted at once (KID-14, with a CI test that nothing is stored). ENG-11 trains on adult speech only. | None. |
| **E4** | Zero Retention Mode is for Enterprise customers. Otherwise content is retained and licensed "to improve the Services". | The adult privacy policy says so (STO-6). The speaking journal has its own consent screen (SPK-1). The Enterprise quote is part of O-EL1. | Cost of the Enterprise tier. |
| **E5** | Published language lists do not include Cape Verdean Creole, Twi, Haitian Creole or Nigerian Pidgin. | VOX-9 tests each on the current models by the round trip. O-EL2 sets what happens on a fail. | A language without spoken lines. |
| **E6** | Multi-accounting is prohibited: "creating multiple accounts to abuse free plans or evade enforcement". | The owner's rule already forbids it. A standby key is a second key on the same account (REL-1). | A standby key does not help when the account's balance is empty. |
| **L1** | The LLM provider returned 402 from 07:17 UTC on 9 December and every LLM path stopped. The app's ledger did not predict it. | REL-1 polls the balance and alerts before it runs out, and sets hard limits. The new key has a cap (O-LLM1). | A fallback route to a different provider is a reliability choice the owner may add. It is not a second account with the same provider. |
| **P1** | TikTok: a cap of about 15 posts a day per account; an in-house uploader for one's own accounts is "Not acceptable" for audit, so the posting service is the audited client; spam rules name "Using automation to run many accounts or send repetitive content". Instagram: 50 or 100 API posts per 24 hours (Meta's pages disagree; the limit endpoint decides). All three platforms require AI labels (`is_aigc`, `is_ai_generated`, `containsSyntheticMedia`). YouTube's spam policy covers "coordinated networks of channels". | Posting goes through the service (MKT-1). Volumes stay far below the caps. Every item carries the AI flag. Accounts open ten languages at a time and only for accepted languages (MKT-4a to MKT-4d). Each language's content is made for that language, not translated copies. The guard stops an account at the first takedown, and the batch after it does not start. | No platform publishes a threshold for a multilingual brand network. |
| **M1** | CAN-SPAM: "The law makes no exception for business-to-business email"; a valid postal address, a working opt-out honoured within 10 business days, up to $53,088 per email; address harvesting carries additional penalties. Germany requires prior express consent for any advertising email. Gmail's bulk-sender rules do not cover Workspace recipients; school domains filter on their own. | OUT-1 is built dry and United States first. The prospect builder skips any site with a no-harvesting notice and prefers published role addresses. Every template and list is approved by the owner (O-OUT1) and seen by the lawyer (O-LEG1). One-click unsubscribe and a suppression list are in from the first send. | District procurement rules and state public-records limits were not verifiable. |

### 11.4 Licences

| # | What is known | What the plan does | What remains |
|---|---|---|---|
| **LIC1** | "The MMS code and model weights are released under the CC-BY-NC 4.0 license": no commercial use. The speech worker on `main` is MMS-only. Omnilingual ASR is Apache 2.0, and its standard models accept audio "shorter than 40 seconds". | MED-1 adds the Omnilingual backend with chunking and keeps MMS for development only. A licence manifest is checked in CI. | Measured quality of the replacement per language (LNG-LR1, LNG-LR2). |
| **LIC2** | Lexique is CC BY-SA 4.0: attribution, and share-alike for adaptations. | Derived lexicon tables are kept separate and publishable, with an attribution page (LNG-6, O-LNG3). | How far share-alike reaches into app content is an open question for the lawyer. |
| **LIC3** | The usual analysers and corpora for Polish, Czech, Hungarian, Russian and Arabic are GPL or non-commercial. | `lang-nlp` runs GPL tools only on the server behind a service boundary; non-commercial data is never loaded (LNG-10). The curriculum gate's C5 passes only when the licence text was actually read. | A weaker lemmatiser where the good one is non-commercial. |
| **LIC4** | Stroke-order and reading data carry open questions: share-alike for the Japanese set, the Arphic licence for the Chinese set, traced font medians for Hindi and Arabic. | A reading aid or a tracing exercise is shown only with a recorded licence and two agreeing sources (SCR-6). | No tracing for a script whose data is not cleared. |
| **LIC5** | Public-domain status differs by country. CC licences on storybooks, news and comics differ in what they allow. | The rights gate (LIB-1, rules L1–L21) with withdrawal and a storefront filter; strict defaults (O-CNT1); the lawyer packet (CNT-10). | Sources that need a contract wait in W36. |
| **LIC6** | The social formats use news photos and real footage under a rights tier. | Only formats on Okiri's own or licensed footage are promoted or widened to new languages (O-MKT3). The guard handles takedowns. | A claim on an organic post. |

### 11.5 Minors

| # | What is known | What the plan does | What remains |
|---|---|---|---|
| **K1** | Apple: Kids Category apps are "designed specifically for children ages 11 and under" in one of three bands, "5 and under, 6–8, or 9–11". "You can't change this selection once your app is approved". Outside the category an app "cannot include any terms in app name, subtitle, icon, screenshots or description that imply the main audience for the app is children", and "For Kids" is reserved for the category. | Kids 1.0 is built for ages 4–12 and the record waits for O-KID0. The teen band and the Kids classroom route (KID-15, 90–140 hours) are planned but gated on Apple's answer. | **The largest open product question in the plan.** If Apple will not accept teens in a Kids Category app, the handoff's "no third app" and "everyone under 18 in Okiri Kids" cannot both hold with the name "Kids". Only the owner can resolve it. |
| **K2** | The amended COPPA rule's compliance date, 22 April 2026, has passed. It requires separate verifiable parental consent for disclosure to third parties, a written retention policy published in the notice, and a written security programme. A voiceprint is personal information. A voice recording is exempt only if it is used to answer the child's request, not disclosed, and deleted immediately (§312.5(c)(9)). The FTC's FAQ says data that never leaves the device is not collected; that answer is about photos. School consent was not codified. | Kids 1.0 keeps everything on the device. KID-12 delivers consent before any server record. KID-19 writes the retention policy, the security programme and a DPIA. KID-14 proves in CI that no audio or transcript is stored. | The consent method (O-KID3) and the lawyer's review. |
| **K3** | The UK Children's Code defines a child as under 18 and covers services "likely to be accessed by children". GDPR Article 8 sets the consent age between 13 and 16 by country. | I recommend that Okiri Kids opens in the United States first and adds storefronts after KID-19's DPIA. STO-10 and KID-10 carry the availability list for the owner to confirm with the lawyer. | A country table for consent ages. |
| **K4** | Texas's app-store age law is in force and not enjoined; Apple applies it to new Texas accounts since 4 June 2026. Alabama follows on 1 January 2027, Utah on 6 May 2027, Louisiana on 1 July 2027. Duties: use the store's age category and parental consent signal, and notify significant changes. Apple: for an 18+ app, "In regions where legally required, you need to check the age of the people using your app", and since 24 February 2026 18+ downloads are blocked for unconfirmed adults in Australia, Brazil and Singapore. New age-rating declarations are due for all apps by 12 January 2027. | STO-5 adds the Declared Age Range entitlement, honours the range and shows a first-run age statement. AGE-1 completes the age handling. STO-10 answers the new declarations at the first submission. | Rules still moving in several states. |
| **K5** | Apple lists on-device dictation for 19 of the 44 languages and publishes no list for the speech API itself. | KID-14 surveys each language on a device, builds an on-device closed-set verifier and an in-memory server verifier. Voice games are off in any language without a passed threshold. | Languages with no device route until the server verifier is live. |
| **K6** | Teenagers will install the 18+ app. | The age statement, the declared range, and a pointer to Okiri Kids once it is live (STO-5). No feature is designed for under-18s in Okiri. | The UK code's "likely to be accessed" test. |
| **K7** | The Codex school branches keep classroom data for 13–17-year-olds in the main backend, and their account-deletion sweep misses the activity ledger and student media. | The stack stays dark and adults-only until SCH-1 fixes deletion and retention and SCH-2 moves under-18 classroom data to the Kids backend (O-SCH1). | Nothing ships to a school before SCH-20's acceptance. |

### 11.6 Apple and review timing

| # | What is known | What the plan does | What remains |
|---|---|---|---|
| **A1** | "App Review works around the clock with the goal of reviewing at least 50% of submissions in less than 24 hours and 90% in less than 48 hours", slower for "Apps with little or no prior App Review history". No holiday notice for 2026 exists; the 2024 notice said reviews "may take longer to complete from December 20-26". | REV-1 keeps one session on call from W8 to W13. Those six waves are useful whatever Apple answers. No launch date is promised. | The date. |
| **A2** | Guideline 4.3(a): "Don't create multiple Bundle IDs of the same app." | Okiri Kids differs in audience, interface, content and data handling; KID-10's review notes say so. | A reviewer's reading. |
| **A3** | Common causes of a first rejection, all of which the release audit checks: sign-in that a reviewer cannot pass, no in-app account deletion, privacy labels that do not match the binary, rights to third-party content, and an age rating that contradicts the terms. | QA-1 runs the guideline checklist. STO-10 prepares every answer from the code, not from memory. O-APL4 settles reviewer access. | One rejection round is in the expected calendar. |
| **A4** | The bundle ID is fixed at the first upload and the Kids Category at approval (§5.3). | Both decisions wait for the owner. | None if they are made on time. |
| **A5** | Rork builds from `main`, and no Mac has compiled the integrated tree. | INT-2 makes a macOS build a condition of every fast-forward. | CI cost if the repository goes private (O-CI1). |

### 11.7 Capacity, process and quality

| # | What is known | What the plan does | What remains |
|---|---|---|---|
| **C1** | The plan is about 11,000 agent-hours in 35 waves of 165–415 hours. The audits put one 24-hour window at 200–350. | Three calendars (§4.3). A shed order (§6.4). Re-estimates after W3, W11 and W27 (§3.5). | Usage is the limit, as the handoff says. |
| **C2** | The Codex night: 70,000 lines, none merge-ready, 77 of 190 branch pairs in conflict, 125–160 hours to land. | Every session owns named files. Hot files have one owner per wave. Slices land small and green. A feature counts only with a caller, a test and a switch (§1.3). | Discipline under time pressure. |
| **C3** | One integrator and one deployer per wave. | Status files and handover lines let any session take the role. Deploys run by script (OPS-1), not by memory. | A stopped integrator costs half a wave. |
| **C4** | The owner holds 55 decisions, about 90 hours of account creation for marketing, a device run for every release and every App Store Connect entry. | Defaults with deadlines (§9). Accounts in batches of ten languages. A prepared answer sheet for each submission. | The owner's hours are the scarcest resource in the plan. |
| **C5** | The production writer failed the rule checks on all 366 generations of 8 December. Round 1 of the push's evaluation used stand-in agents, not the production model. | LES-1 replays the 366 candidates and measures the real writer per item type before anything else is generated. | The model choice (O-LLM2) and its cost. |
| **C6** | Writer and judge are the same model in the configuration. A judge that shares the writer's blind spots passes its mistakes. | A judge from a second model family; the Q3 sample review; for grades B and C, a second family on every shared item. | Cost of the second pass. |
| **C7** | For eight languages the briefs themselves lean on a human queue or a linguist. | Grade C rules (§8.4): attested text only, two recognisers must agree, a course that may stop early with a recorded exception, the hourly smoke and the per-language switch. | Errors no automated check can see. The in-app report button (OPS-3) is the only human signal. |
| **C8** | The engine's comprehension model was built on caption-derived profiles and has never been evaluated in store mode. | ENG-3 builds the store-mode signal; ENG-4 re-runs the gates on it and records the result. | A weaker level match for third-party video than today. |
| **C9** | Many specs contradict the binding rules: native reviewers, other voice vendors, no mention of Okiri Kids. | KID-1 rewrites the two Kids specs. §8.3 replaces every human step. Each language's notes are regenerated under the standard. | Readers of old specs. `docs/README.md` should mark superseded documents (INT-1). |

### 11.8 Security and money

| # | What is known | What the plan does | What remains |
|---|---|---|---|
| **S1** | The repository was public at 17:05 UTC on 9 December with three provider keys in `expo/dist/`. "Old and unused" has not been verified in the dashboards. | O-SEC1 today; SEC-1 in W1: ignore rules, a secret scan in CI, a lint on `Config.swift`, a `strings` check of the built binary. | Git history keeps the keys until a purge; revocation is what makes that harmless. |
| **S2** | Known unit prices: ElevenLabs speech $0.08 per 1,000 characters, or $0.04 on the faster models; recognition about $0.20 an hour; the marketing judge on the configured model $10,000–18,000 a month at 44-language volume. | Caps per job and per user (PAY-4), a cost ledger on every generated item, unit economics in HQ (HQ-2), a sampling judge for marketing (O-MKT2). | Total content cost for 44 languages is not yet known; PAY-1's decision sheet carries the first figure. |
| **S3** | There is no point-in-time recovery and no staging project. | O-OPS2; REL-2 rehearses one restore and times it. | Until answered, a bad migration is recoverable only from the daily backup. |
| **S4** | Open items from the security audit: the `events` throttle, CAPTCHA and custom SMTP, public reads without throttles, client-built prompts in `llm-proxy`. | SEC-2 in W4, before the release audit. | None after QA-1's re-audit. |
| **S5** | Schools will ask for isolation tests, a penetration test and a SOC 2 path. | SEC-3 in W34; BIZ-2's sales pack states what exists. | Certification takes months and money. |

## 12. Appendices

### A. Gates this plan refers to

| Gate | Defined in | Checked by | Owned by item |
|---|---|---|---|
| C1–C6, the curriculum gate: map valid, map complete, notes complete, phonology complete, frequency plan licensed, reviewed | `docs/languages/STANDARD.md` on `claude/p24-langs-a` | `ios/tools/languages/acceptance.py` | LNG-0 for French, then each language item |
| R1–R7, the runtime gate: device config, server config, lexicon, speech synthesis, speech recognition, content seeds, proving content | The same standard | The same suite | LNG-2, LNG-9 |
| Q1–Q6, the quality gate | §8.2 of this document | The suite's live half | LNG-8, LNG-9 |
| The engine goldens: 46 on the device (33 met), 33 on the backend (5 met) | `docs/engine-accuracy-audit.md` on `claude/p24-engine` | `ios/OkiriTests/EngineEval/`, `backend/tools/engine-eval/` | ENG-1, ENG-2 |
| The feed-engine gates (G3, G4, G5, G8 and G17b are open) | `docs/feed-engine-build-plan.md` | The 60-day simulation suite | ENG-4 |
| The placement gates P1–P10 | `docs/placement-and-progress-measurement.md` | Simulation | ENG-6 |
| The lesson golden set, per item type | `backend/tools/lesson_eval/` on `claude/p24-lessons` | The evaluation harness | LES-1 |
| The paywall acceptance cases AC1–AC8 and sandbox steps 1–9 | `docs/monetization-spec.md` | A device, in the sandbox | PAY-5 |
| The class simulation gates and the 40-student load test | `docs/teacher-parent-dashboards-spec.md`, and `docs/live-class-verification.md` on the live-class branch | Simulation and a load run | SCH-8, SCH-20 |
| The definition of done | §1.5 | The integrator | Every item |

### B. Item index by workstream

| Workstream | Items (wave) |
|---|---|
| Integration, security, reliability and operations | INT-1 (W1), INT-2 (W1), INT-3 (W1), INT-4 (W1), OPS-1 (W1), OPS-2 (W1), REL-1 (W1), SEC-1 (W1), REL-2 (W4), SEC-2 (W4), OPS-3 (W9), REL-3 (W13), OPS-4 (W14), SEC-3 (W34) |
| Engine | ENG-1 (W1), ENG-2 (W1), ENG-3 (W3), ENG-4 (W4), ENG-5 (W7), ENG-6 (W11), ENG-7a (W26), ENG-7b (W27), ENG-7c (W28), ENG-10 (W33), ENG-11 (W33), ENG-8 (W33), ENG-9 (W33), ENG-12 (W36) |
| Lesson generation and content mapping | LES-1 (W1), LES-2 (W1), LES-3 (W3), LES-4 (W7), LES-5 (W27) |
| The 44 languages, scripts and the native-language interface | LNG-0 (W1), LNG-1 (W2), LNG-2 (W2), LNG-3 (W2), LNG-4 (W2), LNG-5 (W2), LNG-6 (W2), LNG-7 (W2), LNG-8 (W2), LNG-9 (W3), LNG-de (W3), LNG-es (W3), LNG-it (W3), LNG-pt (W3), LNG-10 (W8), LNG-W2 (W8), LNG-W3 (W9), LNG-W4 (W10), LNG-W5 (W11), NAT-1 (W12), SCR-1 (W14), NAT-2 (W15), SCR-6 (W15), SCR-2 (W16), SCR-3 (W18), LNG-LR1 (W20), NAT-3 (W21), SCR-4 (W21), LNG-LR2 (W22), LNG-L3a (W26), LNG-en (W26), LNG-L3b (W27), NAT-4 (W27), NAT-5 (W29), LNG-L4a (W30), LNG-L4b (W31), SCR-5 (W32) |
| Okiri app features (Kiri and the smaller promises) | KIR-1 (W12), FEA-1 (W13), FEA-2 (W33) |
| Okiri Kids and age bands | KID-1 (W4), KID-2 (W4), KID-3 (W4), KID-4 (W5), KID-5 (W5), KID-8 (W5), KID-6 (W6), KID-7 (W6), KID-9 (W7), KID-10 (W8), KID-11 (W14), KID-12 (W15), KID-13a (W16), KID-14 (W17), AGE-1 (W18), KID-13b (W19), KID-13c (W19), KID-19 (W19), KID-15 (W23), KID-17 (W30), KID-18a (W31), KID-16 (W32), KID-18b (W32) |
| Teacher, parent, college and school business | SCH-1 (W14), SCH-3 (W14), SCH-4 (W15), SCH-5 (W15), SCH-7 (W15), SCH-6 (W16), SCH-8 (W16), SCH-9 (W16), PAR-1 (W17), SCH-10 (W17), SCH-11 (W17), SCH-2 (W17), BIZ-1 (W18), BIZ-2 (W18), COL-1 (W18), PAR-2a (W19), SCH-12 (W19), SCH-19 (W19), SCH-20 (W19), PAR-2b (W23), PAR-2c (W23), SCH-13 (W23), SCH-18 (W23), SCH-14 (W24), SCH-15 (W24), SCH-16 (W24), SCH-17 (W24) |
| Okiri HQ | HQ-2 (W8), HQ-3 (W34), HQ-4 (W34) |
| Voice, speaking and the workers | MED-0 (W8), MED-1 (W10), VOX-1 (W14), VOX-9 (W14), VOX-2 (W15), VOX-3 (W16), SPK-1 (W17), VOX-4 (W18), VOX-5 (W22), VOX-6 (W22), SPK-2 (W28), SPK-3 (W28), SPK-4 (W28), SPK-5 (W29), SPK-6 (W29), SPK-7 (W32), VOX-7 (W32), VOX-10 (W34), VOX-8 (W36) |
| Content supply, library, Read and comics | CNT-1 (W3), CNT-2 (W9), LIB-1 (W10), LIB-2 (W11), RD-1 (W12), CNT-3 (W20), CNT-4 (W24), CNT-5 (W25), LIB-3 (W25), RD-2 (W25), RD-3 (W25), RD-4 (W25), CNT-7 (W30), CNT-6 (W31), CNT-8 (W31), CNT-9 (W33), CNT-10 (W34), CNT-11 (W36) |
| Money | PAY-1 (W8), PAY-2 (W9), PAY-3 (W10), PAY-4 (W11), PAY-5 (W12), PAY-6 (W33), PAY-7 (W33), PAY-8 (W34) |
| Store submissions, audits and review | STO-1 (W1), STO-2 (W4), STO-3 (W4), STO-4 (W4), STO-5 (W4), STO-6 (W4), STO-7 (W4), STO-8 (W4), QA-1 (W5), QA-2 (W5), QA-3 (W5), QA-4 (W6), STO-10 (W6), STO-9 (W6), STO-11 (W7), STO-12 (W7), REV-1 (W8), STO-13 (W13), QA-6 (W19), QA-7 (W20), STO-15 (W26), QA-8 (W35), STO-16 (W35) |
| Marketing, outreach and newsletters | MKT-1 (W8), OUT-1 (W11), MKT-2 (W13), NL-1 (W13), MKT-3 (W21), MKT-4a (W22), MKT-4b (W24), MKT-4c (W29), MKT-4d (W32), MKT-5 (W34), MKT-6 (W34), OUT-2 (W34) |

### C. Sources

**Repository documents.** `docs/launch-handoff.md` (binding), `docs/launch-roadmap.md`, `docs/plan-24h.md`
with Revision 1, `docs/session-state.md`, `docs/README.md`, and all 178 Markdown files under `docs/`: 67
files at the top level, 50 curriculum files, 43 language briefs, 10 content-source surveys, the legal
drafts and the launch kit. The eight audits of 9 December on the `claude/audit-*` branches: `merge-map`,
`main-and-production`, `codex-learner-0812`, `codex-learning-0912`, `codex-school-0912`,
`codex-school-kids-0812`, `store-compliance`, `launch-scope-gaps`.

**Code.** `main` at a3355e0, the Codex branches through the audits and by direct reading of the hub, and
the `claude/p24-*` branches as they stood at 17:40 UTC on 9 December, including
`docs/languages/STANDARD.md` and its baseline report, `docs/engine-accuracy-audit.md`,
`docs/okiri-kids-v1-build.md`, the lesson evaluation round 1 and each session's status file.

**External pages, all read on 9 December 2026.**

| Topic | Pages |
|---|---|
| Apple review and categories | developer.apple.com/app-store/review/guidelines/ · /app-store/categories/ · /kids/ · /help/app-review/after-submitting-for-review/review-status |
| Apple age ratings and age assurance | developer.apple.com/help/app-store-connect/manage-app-information/set-an-app-age-rating/ · /help/app-store-connect/reference/app-information/age-ratings-values-and-definitions · /support/age-assurance/ · /documentation/declaredagerange/ |
| Apple app records | developer.apple.com/help/app-store-connect/reference/app-information/app-information/ · /help/app-store-connect/create-an-app-record/remove-an-app/ · /help/account/membership/updating-your-account-information |
| Apple speech | developer.apple.com/documentation/speech/sfspeechrecognizer/supportsondevicerecognition · apple.com/ios/feature-availability/ |
| State laws | capitol.texas.gov (SB 2420) · le.utah.gov (HB 498, 2026) · legis.la.gov (Act 185, 2026) |
| COPPA and children's codes | ecfr.gov/current/title-16/chapter-I/subchapter-C/part-312 · govinfo.gov (Federal Register, 22 April 2025) · ftc.gov COPPA FAQ · ico.org.uk Children's Code · gdpr-info.eu/art-8-gdpr/ |
| YouTube | developers.google.com/youtube/terms/developer-policies · /terms/required-minimum-functionality · /terms/developer-policies-guide · /terms/api-services-terms-of-service · /v3/determine_quota_cost · /v3/guides/quota_and_compliance_audits · /v3/docs/captions/download · youtube.com/t/terms |
| ElevenLabs | elevenlabs.io/terms-of-use · /use-policy · /agents-terms · /privacy-policy · /pricing/api · /docs/overview/models · /docs/eleven-api/resources/zero-retention-mode |
| Posting platforms | developers.tiktok.com/doc/content-sharing-guidelines · tiktok.com/community-guidelines (integrity and authenticity) · developers.facebook.com/docs/instagram-platform/content-publishing · transparency.meta.com/policies/community-standards/spam/ · support.google.com/youtube/answer/2801973 · developers.pinterest.com/docs/key-concepts/access-tiers/ |
| Email | ftc.gov CAN-SPAM compliance guide · support.google.com/a/answer/81126 · senders.yahooinc.com/best-practices/ · ico.org.uk business-to-business marketing · gesetze-im-internet.de/uwg_2004/__7.html |
| Licences | github.com/facebookresearch/fairseq (MMS README) · github.com/facebookresearch/omnilingual-asr · lexique.org · creativecommons.org/licenses/by-sa/4.0/ |
| CI cost | docs.github.com/en/billing/reference/actions-runner-pricing · developer.apple.com/xcode-cloud/ |

### D. What this document does not establish

- **No build was run for it.** No Mac compiled anything, and I ran none of the test suites myself for this
  document. Test counts and production figures come from the audits and from the other sessions' status
  files.
- **Hours are estimates** by one planning session from specs and code, with no measured history beyond the
  Codex night and the first hour of this push. §3.5 says where they are weakest.
- **The per-language blockers** in §8.5 come from the language briefs and the audits, not from tests. The
  acceptance suite will replace them with measurements.
- **Vendor and legal facts** are as the pages stood on 9 December 2026. Items marked as not verifiable in
  the text were not found in a primary source. Nothing here is legal advice.
- **Provider dashboards were not visible to me.** Whether a key is revoked, what a balance is and what an
  account's limits are must be read by the owner.
- **The push was 45 minutes old** when the critique in §10 was written. Its first entry in W1 (INT-1) is to
  replace §2.2 with what actually landed.
