# Okiri: where everything stands, and what Codex can take (12 Dec 2026)

One page to decide the next Codex handoff. Sources: `docs/session-state.md` on `main`; the deploy record on
`claude/p24-deploy`; the Codex C5–C8 reports on the `codex/p24-*` branches; `docs/roadmap-full.md`; live
Supabase checks.

## 1. Where things stand

### On `main` (`41026a1`)

- **Native-kit UI.** All handovers: post-first feed, captions on the picture, Talk and Speak inside their posts,
  Search, reader and Learn restyled.
- **Engine.**
  - Phase A: the evaluation harness.
  - Phase B: the level read moves both ways, guess-corrected mastery, order-free taste, "Too hard" and
    "Show again later" consumed.
  - Engine v3: the level check (D1), per-learner calibration, decision logging (D2, 24 months), content
    priors from YouTube statistics (D3), exploration by posterior, three-seed goldens, three dead signals
    wired, the topic tagger (D4; today's tags were wrong on 43/100 pool items).
- **Content.**
  - 44 curricula pass the curriculum gate.
  - Codex C1–C4: lexicons 42/44, 930 lessons, 71,437 editions, 684 rhymes and tales.
  - C6–C8: Spanish B1, the Russian and Greek primers, 32 French and Indonesian readers.
  - The Q1–Q4 quality reports.
  - **Only French passes the runtime gate (1/44).**
- **Store.** Store phases A and B (18+, guest prompts). Store mode now follows the server only. Guests see every
  card kind, with sign-in on tap.
- **The owner's four phone bugs: fixed** (frozen video, store layout, card variety, scroll-back). Checked in the
  simulator only, not on a phone.
- **HQ v1 and v1.1** (dashboard, provider alerts, store-mode switch): code only.
- **Kids v1** (sign-in, pairing, sync, weekly packs, guided talk): code only.
- **Checks:** macOS build gate green; Linux harness 2093 tests with 1 known issue; deno 1030/0.
  **Nothing has run on a phone.**

### In production (Supabase `ubclvjqvddglcsvgxlaz`)

- **Backend deployed from `0d7404c`:** migrations through 0072 (0069–0072 included), and the engine v3
  functions (`events`, `feed`, `enrich`, `refresh`, `ingest`, `search`, `remote-config` v7).
- **Content pipeline**, on the last check (10 Dec):
  - French: 3,871 videos ready, about 850 waiting for captions;
  - news and Discover running again (OpenRouter is working);
  - **the other 43 languages have 0 videos** (the ingest timer runs French only);
  - **reverse videos have 0 AI subtitles.**
- **Held, not deployed:**
  - HQ 0080, 0081 and `hq-alerts` (owner);
  - Kids 0044, 0045 and `kids` (decision K1);
  - school migrations 0048–0068;
  - 0036 and `typed-search` (bounced);
  - `lessons`, `lesson_starter` and `pack_pregen` (the owner's CLI deploy: too big for the tool).

## 2. Not on `main`

| Branch | What it is | Status |
|---|---|---|
| `codex/p24-content-wave2` (C5) | A1–A2 for ca, ro, nb, da, fi, hu, cs, hr, sw | Paused: Catalan 85 of 101 skills; the other 8 languages not started |
| `codex/p24-content-b1` (C6) | B1 for es, de, it, pt-BR | Spanish landed (needs the Q4 corrections); German 40/52 drafted; Italian 10 concepts; pt-BR not started |
| `codex/p24-scripts` (C7) | Script primers | Russian and Greek landed; Mandarin checkpoint; Arabic and Hindi drafts; ja, ko, am not done |
| `codex/p24-readers` (C8) | Graded readers | 32 landed; the remaining manuscripts kept as drafts |
| `claude/p24-backend` | `typed-search` fix | Bounced: a guest search returns 401 |
| `codex/okiri-website-redesign` | Marketing site | Held: copy not reviewed |
| `codex/okiri-20261209/voice-provider` | Voice transport | Parked (Deepgram: owner said no) |
| `claude/p24-script-*-fixes` | Session 3 working branches | Not verified as contained in the script line |

Every other `codex/okiri-*` branch is superseded: its content reached `main` through the hub, the salvage pack or
the feed and script lines.

## 3. Waiting on the owner

1. **A phone test of `main`.** No build has run on a device.
2. **HQ:** release 0080 and 0081. Then add yourself as an HQ admin and set up an authenticator app.
3. **Kids data location (K1):** a separate Supabase project or a separate schema.
4. **X feed:** the official API (about $660 a month at 100 posts per language per day), or hold. F10 is paused.
5. **TikTok "Okiri Lab" prototype**, internal only: yes or no.
6. **The CLI deploy** of `lessons`, `lesson_starter` and `pack_pregen`.
7. **O-LES1:** the French lesson import (222 items prepared, not run).
8. **School decisions S1–S3** before any school deploy.
9. **`typed-search`:** keep guest catalogue search under a per-install limit, or drop it.

## 4. Known issues

- **43 languages have no video supply.** The ingest cron sends no language. The YouTube quota is one project:
  100 searches and 10,000 units a day. The roadmap's LNG-7 splits the quota by language.
- **Reverse videos produce no subtitles** even with OpenRouter back. Likely a bug; not yet investigated.
- **Intermittent simulator tests:** `ReaderSelectionUITests` phrase drag, and
  `NativeClipPlayerUITests.testLocalClipWindowCaptionAndPause`.
- **The taste-lift golden** reads 1.72 against a bar of 2 since the sampled slot choice landed
  (`Tuning.feedChoiceSampled`).
- **The topic tagger** has never been scored against a real model.

## 5. Candidate Codex packages

Proven pattern from waves 1–2:
- Codex works on its own `codex/*` branch with a progress file and a RESUME prompt.
- A Claude integration session vets and lands the parts that passed.
- A Fable quality session samples 10% with a 5% gate.

Codex never writes `main`, never deploys and never makes owner decisions.

Ranked by value per risk:

### CX1. Finish content wave 2 (lowest risk; Codex's strongest work)

Resume C5–C8 from their own progress files and RESUME prompts. Stopping points:
- **C5:** Catalan from `quarts-time-system`, then ro, nb, da, fi, hu, cs, hr and sw A1–A2.
- **C6:** apply Q4's Spanish corrections; finish German concepts 41–52; Italian B1; pt-BR B1.
- **C7:** finish Mandarin, Arabic and Hindi; add ja, ko and am.
- **C8:** resolve the B1 notes, check the witnesses and glossary forms, then the C1 screen.

All of it is content only, in its own files. A large volume of work.

### CX2. Multi-language video supply (biggest product gap)

The work:
- Make `ingest`, `enrich` and `refresh` language-aware.
- Split the YouTube quota by language (roadmap LNG-7).
- Build each language's first ~150 items from channel uploads (1 unit per page) before searches.
- Seed channels and queries per language from the culture survey (`docs/content-sources/`).
- Fix the reverse-video subtitle path.

Backend only, with tests under `backend/`. The deploy steward ships it. It needs a hard rule: never exceed the
daily quota, never use multiple projects.

### CX3. Runtime readiness for the next languages (L1 Wired)

For es, de, it, pt-BR, then the rest in order of supply: R1–R7 per `docs/languages/STANDARD.md`. That means
device and server config, the lexicon load, a voice, a recogniser route and the proving content. Languages stay
behind the gate. It is wide, but each language is its own slice, and `acceptance.py` shows the result.

### CX4. Test hardening

- Make the two intermittent simulator tests deterministic, or find the real bug.
- Explain or fix the taste-lift 1.72.
- Score the topic tagger on the 100-item golden set.

This touches tests and small fixes. A Claude integrator should land it, because it is near hot files.

### CX5. Small backend fixes

- Re-do `typed-search` with guest limits (once the owner picks).
- Verify the `claude/p24-script-*-fixes` branches are contained in the script line; port what is missing.

### Not for Codex now

- Kids deploy, HQ release, the X feed and TikTok Lab (owner decisions).
- The website (copy needs the owner's review).
- Anything that needs a phone.

## 6. How to hand off

- **Wave 1 and 2 prompts:** `docs/codex/prompts/C1–C8.txt` and `RESUME.txt` show the format: an execution
  contract, a progress file with a "Next step", models and reasoning per role.
- **CX1 can use the existing RESUME prompts as they are**, plus the Q4 correction list.
- **CX2–CX5 need new prompts.** Each is about 1 page, in the same format.
