# 24-hour push: status board — session 10 (Kids, `claude/p24-kids`)

Session 10's copy of the status board. Session 1 keeps the shared board on `claude/p24-integrate`; when
merging, keep both files' lines (this section is Kids-only). Newest line last. Times UTC.

## Status lines

- 2026-12-09 ~17:00 · session 10 started from main a3355e0 + the handoff docs. Contract written:
  `docs/okiri-kids-v1-build.md`. Docker + Swift 6.2 image up locally for the Kids harness.
- ~17:45 · s09 Kids library and s08's family/Kids half salvaged by path, byte-identical to the source
  branches (a4f6ad6), so they merge cleanly with batch 0 (s09) and session 3's salvage (s08 half).
- ~17:50 · Xcode: `OkiriKids` + `OkiriKidsTests` targets added to `ios/Okiri.xcodeproj` (own synchronized
  folders, no package dependencies, bundle ID placeholder `app.rork.apgxcsnbqfp5hbx27xamf.kids`). Fox
  placeholder poses, Kids privacy manifest, `ios/tools/kids_safety_lint.py`.
- ~19:30 · French content pack (52afef1): 148 picture words + 39 sentences from the checked Foundation
  content, Frère Jacques and Sur le pont d'Avignon verbatim from Wikisource (cited), 20 scripted English
  fox lines; `ios/tools/kids/build_kids_content.py --check`. Le Corbeau et le Renard held for the owner
  (a trickster fox next to the fox mascot).
- ~20:00 · Engine + Kids harness (f6ef41a): `bash ios/tools/kidsbuild/run.sh` → safety lint 0 problems,
  102 tests in 11 suites pass, 0 warnings. App model (aa0a51e) type-checked on Linux against the engine.
  Child screens and parent area in progress.
- ~21:30 · Backend (in b000bd7, described in the handover): migration 0044 + `kids` function. Checks:
  `deno test --no-check --allow-all tests/` 717 passed / 0 failed; `run_kids_family_check.sh` passes.
- ~22:15 · Parent area (58e1882) and child screens (84795a5). Lint 0 problems; swiftc -parse clean. The
  real Xcode compile runs in `.github/workflows/kids-build.yml` (macos-26, on pushes to this branch).

- ~22:50 · Xcode build green on macos-26: OkiriKids compiles, 102/102 tests on the simulator, Okiri still
  builds. HANDOVER below.

## HANDOVER claude/p24-kids: Okiri Kids v1 (session 10)

**What it is.** A second iOS app target, `OkiriKids`, in `ios/Okiri.xcodeproj`, plus its test target,
a Linux harness, a safety lint, a French content pack, and a Kids-only backend (migration 0044 + the
`kids` function). Contract and rules: `docs/okiri-kids-v1-build.md`.

**The app (ios/OkiriKids/).**
- Engine/ (view-free, Foundation only): Today's adventure (6/8/10 steps by band, deterministic per child
  and day, mic-aware), mastery (proven = right recognition + right recall on two days), 8 game builders,
  lenient on-device speech matcher (no scores), session state machine (daily limit 15/20/25 min, quiet
  hours, extra play only by a parent), rewards without streaks (sticker book, a week row that only fills),
  parental gate (adult arithmetic / number words, 3 tries → 60 s lockout), salted PIN, family store with
  90-day retention, parent summary (no percentages).
- Platform/: `KidsAppModel` (the one store), `KidsAudio` (bundled audio, else the iPhone's on-device
  voice; nothing fetched), `KidsSpeech` (`requiresOnDeviceRecognition = true`, contextual strings, buffers
  in memory only, permission asked only from the parent area; taps when unavailable).
- Views/: first-run fox, profile picker, adventure with the fox, listen-and-tap, memory match, sing-along
  (word drop-out), teach the fox, sentence blocks, listen-and-repeat, home hunt (no camera), story, sleep
  scene, sticker book, bedtime mode. Views/Parent/: gate on a keypad (no keyboard), optional PIN, children
  (nickname/avatar/band/language; never a birthday), time and play controls, speaking-games switch,
  progress summary, data notice, content credits, links only to okiri.app, delete all data.
- v1 keeps everything on the device. No network code in the app at all; parent sync is the next step.
- Content: `Resources/KidsContent-fr.json` (148 words, 39 sentences, 2 songs, 20 fox lines) built by
  `ios/tools/kids/build_kids_content.py` (`--check`) from the checked Foundation content and verbatim
  Wikisource pages. No invented French.

**Checks run.** `bash ios/tools/kidsbuild/run.sh` → safety lint 0 problems, 102 tests in 11 suites, 0
warnings. `python3 -I ios/tools/kids_safety_lint.py --self-test` ok. `swiftc -parse` on every Kids file.
`KidsAppModel` type-checked on Linux against the engine. Backend: 717/0 Deno tests; pg-check
`run_kids_family_check.sh` (0035 chain + 0044 twice, deletion/privacy checks, RLS on all 10 kids tables,
handler against real Postgres). **Xcode (macos-26, run 48362324929 on 84795a5):** OkiriKids
builds with no Kids warnings, OkiriKidsTests 102/102 pass on the iOS simulator (TEST SUCCEEDED), and the
18+ Okiri scheme still builds (BUILD SUCCEEDED) with the new targets in the shared project file. Not
tested: on a real device, the microphone path with a child's voice, VoiceOver.

**Safety, enforced.** `ios/tools/kids_safety_lint.py` (runs first in the Kids harness and the workflow):
import allowlist, no vendor names (ElevenLabs, OpenRouter, Google, YouTube, analytics, ads…), first-party
hosts only, on-device speech only, no AVAudioRecorder, free text and links only in Views/Parent/, no
closure ternaries, Kids target has no packages and no camera/location/photos keys, privacy manifest has
no tracking. No child data or audio reaches any third party; ElevenLabs is not used by Kids at all yet.

**For session 1 (landing).**
- Shared-file edits: `ios/Okiri.xcodeproj/project.pbxproj` (two targets added, nothing existing changed;
  the workflow also builds the Okiri scheme to prove it), `_shared/config.ts` (one `KIDS_CONFIG` block at
  the end), `config.toml` (`[functions.kids]`), `functions/deno.json` (kids/index.ts in the check line).
  None of the iOS hot files are touched.
- s09 and s08's family half arrived byte-identical (a4f6ad6), then were edited in small hunks: async
  stores, server-side parent toggles, weekly offline lease, `kids_home`, one summary contract.
- **0044 redefines `delete_user_data`** (the 0035 body + a guarded Kids block). Any later migration that
  redefines it (school 0048+) must keep the Kids block; renumber 0044 freely if needed.
- After both this branch and session 3's salvage land, switch `family/index.ts` from 503 to
  `postgresFamilyDeps(adminClient(), (req) => callerUserId(req, adminClient()))` (imports from
  `../_shared/kids_store_pg.ts` and `../_shared/runtime.ts`).
- Rork: the project now has two app targets; Rork should keep building the `Okiri` scheme.

**For session 4 (deploy, only when the owner says so).** Set the `KIDS_PAIRING_KEY` secret first (else
the function falls back to the service-role key for HMAC). 0044 is additive. Nothing in the app calls the
function yet.

**Owner decisions assumed (reversible).**
- K1: Kids-only schema in the main project for v1.
- K2: the fox is unnamed ("the fox") and uses the old pose sheet (sad/grumpy/crying left out) until you
  approve a name and a canonical sheet. App icon is the waving fox.
- K3: v1 needs no verifiable parental consent because nothing leaves the device; the backend records a
  `parent_account` consent receipt when a signed-in parent creates a profile.
- Bundle ID placeholder `app.rork.apgxcsnbqfp5hbx27xamf.kids` until you give the real one.
- French only (the only language with checked content). Le Corbeau et le Renard held back (trickster fox).

**Not done / next.** Parent sign-in and device pairing in the app (backend ready); weekly pack
downloads; recorded audio (voices are the on-device iPhone voice today); the kids suitability judge and
review queue; guided talk; learn-together mode; colouring and Simon says; children's privacy policy page at
okiri.app/kids/privacy (the app links to it); App Store Kids Category metadata and review notes; Kids
content for es/ln/sw.

## Session 10, part 2 (second Kids session on this branch)

- 2026-12-09 17:55 · Picked up from the handover. Docker + Swift 6.2 + Deno 2.9.9 up; `kidsbuild/run.sh` → lint
  0 problems, 102 tests pass. Six parallel workstreams started in isolated worktrees: (1) parent sign-in +
  device pairing + weekly pack downloads, (2) colouring + Simon says, (3) learn-together, (4) kids privacy
  page + App Store Kids kit, (5) kids suitability judge + review queue, (6) es pack + more French (writer;
  two independent reviewers follow). No ElevenLabs, no paid model calls. R6 not landed yet on p24-integrate.
