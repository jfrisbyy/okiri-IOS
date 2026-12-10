# 24-hour audit brief (9 Dec 2026)

Eight cloud sessions each audit one area **in parallel**, then a planner turns the eight reports into the plan for the next 24 hours of parallel work. You are one of the eight. Your area key is in your kickoff message.

## Context
Okiri is an iOS language-learning app: SwiftUI in `ios/`, the Supabase backend in `backend/`, marketing in `marketing/`, the website in `web/`.

The owner's goal:
- Okiri (18+) and Okiri Kids (under 18) on the App Store, everything launched together.
- Submission by about 18 Dec 2026; live before 1 Jan 2027.
- The owner has 24 hours of heavy parallel agent capacity and wants to get as close to launch-ready as possible (paywall aside).

Read `docs/launch-handoff.md` first: it covers product scope, rules and wave briefs. Also read `docs/launch-roadmap.md`, `docs/session-state.md`, `docs/deploy-2026-12-08.md` and `docs/wave5-verifier.md`.

Overnight, the owner ran Codex on **26 branches that are NOT merged into `origin/main`** (main = a3355e0):
- 8 Dec: `origin/codex/okiri-20261208/s00` … `s12`
- 9 Dec: `origin/codex/okiri-20261209/{live-class-projector, classroom-social, school-services, native-ui, beginner-feed, learning-loop, adaptive-material, continuous-placement, script-teaching, script-language-runtime, voice-provider, content-intake}`
- `origin/codex/okiri-website-redesign`

Production state:
- Wave 5 is fully deployed to Supabase project `ubclvjqvddglcsvgxlaz`: 35 functions, migrations 0029–0035.
- The French lexicon was loaded on 9 Dec at ~15:30 UTC.

## How to work
- Run `git fetch --all` first.
- Inspect branches with `git log` / `git diff origin/main...<ref>` / `git show`.
- To build or test a branch, use `git worktree add ../wt-<name> <ref>`; never switch the main checkout.
- The iOS harness is `bash ios/tools/linuxbuild/run.sh`, run from a tree root. It may need setup; see `ios/tools/linuxbuild/`.
- Backend tests are in `backend/supabase/functions/deno.json` and the Node shim.
- Use subagents to cover your area in parallel.
- Supabase: use the Supabase MCP tools if this session has them, **read-only**. If it doesn't, say so in the report.

## Hard rules (this pass is read-only)
- No commits to any branch except your own report branch, no merges, and no pushes to `main` or Codex branches.
- No Supabase deploys, migrations or writes: SELECT queries and log reads only.
- No emails, posts or spending. Never modify `expo/`.
- Be concrete: cite file paths, commit hashes and test output. Say plainly what you could not verify.
- Effort sizes are in hours of AI-agent work.

## Deliverable
Write `docs/audit-2026-12-09/<area-key>.md`, commit only that file, and push it to the branch named in your kickoff. Use these sections:
1. **Summary**: 5–10 sentences, plain English.
2. **Items**: a table of name / status (done · partial · stub · broken · missing · merge-ready · needs-work · reject) / evidence (tests run and their results, code read) / conflicts or dependencies.
3. **Launch blockers**, most severe first.
4. **Owner decisions** needed.
5. **Recommended work**: title, detail, hours, depends on, files or dirs touched.

Branch review standard (Codex areas):
- For each branch, read its commits and diff and judge correctness, scope and test evidence.
- Check it against the repo rules: constants live in Tuning.swift / config.ts; the engine is view-free; no closure ternaries in views; no invented target-language text; the privacy and Kids rules.
- Run the tests on the larger branches in a worktree.
- Note shared files with other branches and the real base or lineage (`git merge-base`, `--is-ancestor`).
- Flag anything that is only documentation ("Record … evidence") and not working code.
- Verdict: merge-ready / needs-work (exact fixes) / reject (why).

## Areas
- **codex-learner-0812**: s00, s01, s02, s03, s04, s05, s12.
- **codex-school-kids-0812**: s06, s07, s08, s09, s10, s11. Check them against `docs/okiri-kids-spec.md`, `docs/teacher-parent-dashboards-spec.md`, `docs/schools-and-age-bands-spec.md` and `docs/read-and-library-spec.md`.
- **codex-school-0912**: live-class-projector (70 commits, ~408 files), classroom-social (58, ~407), school-services, native-ui (276 files). These are 0 behind main and may stack on each other or on the s-branches: work out the lineage. Check them against the dashboards and schools specs.
- **codex-learning-0912**: beginner-feed, learning-loop, adaptive-material, continuous-placement, script-teaching, script-language-runtime, voice-provider, content-intake, and okiri-website-redesign. Work out the lineage.
- **main-and-production**:
  1. On origin/main, run the iOS harness, the backend tests, the lints (`ios/tools/*lint*`) and `sync_feed_fixtures.py --check`.
  2. Check live health:
     - function errors in the last 24h;
     - `cron.job_run_details` failures;
     - `ingest_runs` statuses;
     - content volume per language: videos, originals by kind, news, lesson items, lemmas, captions;
     - `remote_config`.
  3. **Root-cause this failure.** `pack_pregen` for fr bands 1–2 just returned `{packs:24, present:0, generated:0, failed:24}`, with no new `lesson_rejections` rows. So it fails before generation: either `getItem` returns an error other than `no_shared_item`, or `resolveCorePack` returns null. See `_shared/pack_pregen.ts`, `lesson_library.ts` (`getCorePackItem`) and `core_packs.ts`. Note that `CONFIG.languages.fr.lexiconVersion` is unset in config.ts. Report the exact cause and fix; do not deploy.
  4. What a real user hits today in the Rork build from main: signed-out first open, feed, Watch, Read, Learn, Talk, Kiri.
- **launch-scope-gaps**: build a matrix of every launch-scope item in launch-handoff and launch-roadmap:
  - the 44 languages (per language: concept map, content seeds, lexicon, TTS voice, STT, script support);
  - the Kids app; the teacher dashboard (feed, projector/Kahoot, worksheets, messaging, curriculum upload); the parent dashboard; the college layer;
  - Okiri HQ; the inbox worker and email addresses;
  - the own voice pipeline; social posting in every language; outreach; the teacher and consumer newsletters;
  - the YouTube quota application; store mode;
  - the web (okiri.app, /kids, /teacher); the content library, Read and comics.

  For each, report one of: done on main / on a Codex branch (name it) / spec only / nothing. Search all remote branches (`git grep <term> $(git branch -r --format='%(refname)')`). Estimate the remaining hours and what can run in parallel.
- **store-compliance**: App Store submission readiness for both apps:
  - the Xcode project and targets (is there a Kids target?);
  - Info.plist strings, PrivacyInfo, the age rating, the Kids Category rules (no third-party analytics or ads, the parental gate);
  - Sign in with Apple and account deletion;
  - `docs/legal/*` against the real data flows (ElevenLabs, OpenRouter, Perplexity, Supadata, YouTube);
  - the accuracy of `docs/launch-kit/app-privacy-labels.md`;
  - the YouTube API ToS and store mode; whether a truthful YouTube quota application draft exists;
  - `web/`; icons, screenshots and metadata; the reviewer demo account;
  - a security pass: secrets in the repo, Supabase advisors (read-only), and verify_jwt-false functions that lack their own auth.

  List every blocker to submitting by 18 Dec.
- **merge-map**: the strategy for merging all 26 Codex branches plus `origin/claude/okiri-ios-handoff-f2gnkx` into main.
  - Lineage and containment; the pairwise file-overlap matrix.
  - Trial merges in a worktree (`git merge --no-commit --no-ff` one at a time from origin/main, record the conflicts, try a sensible order).
  - Migration-number collisions (`backend/migrations/00NN_*`), duplicate Swift types, duplicate edge-function names.
  - Output: the recommended merge order in batches with the expected conflicts; which branches to squash or drop; how many integrators can work in parallel.
