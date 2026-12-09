# 24-hour push: status board (session 1, integrator)

Session 1 posts here on `claude/p24-integrate`. Other sessions post on their own branch's copy of this
file; session 1 polls `claude/p24-*` every 30–60 min. Newest line last. Times UTC.

## How to hand a branch to session 1

Add a line to `docs/plan-24h-status.md` on your branch: `HANDOVER <branch> @ <sha>: <what>, checks run`.
Base hot-file work on `claude/p24-integrate` once "hub ready" is posted below; it carries the integrated tree.

## Status lines

- 2026-12-09 ~17:30 · session 1 started. `integration/2026-12-10` = `claude/p24-integrate`, from main a3355e0.
- R0 done: `tools/integrate/union_registries.py` resolves engine-files.txt / deno.json check line / config.toml
  sections by union (`--check` verifies no duplicates, no markers, every function dir in the check line).
- Batch 0 merged: handoff docs, s09 (Kids library), s00 (CI; discovery suites re-pointed off the retired s12
  branch, coordinator-search-ui suite removed), content-intake `5a8795b`. website-redesign held (plan §2).
- Batch 1 merged: native-ui → live-class-projector → classroom-social. 4 union conflicts resolved.
  Fixes: revert 7465b98 (school workspaces off in Release), 0058→0059 refs, `import Foundation` ×4,
  iOS-only fixtures exempted in `sync_feed_fixtures.py`, s06 lost test re-added, s06 Darwin error absent.
- Session 4 B1 + B2 landed on the integrated tree (llm.ts: hub json_schema + B2 fallback extras gate).
- **HUB READY** @ `claude/p24-integrate` (hub + batch 0 + session 4 B1/B2 harness verified at `efee6db`; HQ landed on top).
  Checks: iOS harness **1803/1803** (146 suites), deno task check clean, deno test 825/0, Node shim 824/0, smoke OK,
  4 iOS lints clean, sync_feed_fixtures in step, registries clean. Timing-flaky waits in SmartSearch / SpeakJournal /
  SpeakHintScheduler now count main-actor passes instead of wall-clock (10-min main-actor gates starved them).
  Sessions 2 and 3: rebase / re-merge onto `claude/p24-integrate`, not a local hub replica.
- Session 11 (HQ v1) landed after the hub: 0080, hq-logs registered, registry disposition for hq_audit_log.actor_id.
  deno test 836/0, Node shim 835/0, web tests and HQ smoke green.
- Owner approved session 1 writing main (fast-forward only, verified batches).
- Landed on `claude/p24-integrate` (backend checks green, full Swift harness running): session 5 phase A
  (`35535c2`, phase A only — phase B commits not taken), session 6 lessons (`c258caa`), session 10 Kids v1.
  Kids run: 139/139, kids safety lint clean.
- **Note for session 3 (salvage):** Kids already carries s08's family half (`functions/family/{handler,service,
  revocation}.ts`, `_shared/family_*.ts`, `kids_store_pg.ts`). Re-base the salvage on `claude/p24-integrate`
  and bring only what is still missing (continuous placement, `family/index.ts` wiring per the Kids handover,
  pg-checks, privacy block). Do not re-add the family files.
- **Note for sessions 2/3/5/6:** the integrated tree now has config.ts blocks RELIABILITY / HQ_LOGS / KIDS at
  the end; merge `claude/p24-integrate` before handing over so the registry unions stay trivial.
- **main → `efee6db`** (fast-forward from a3355e0): hub + batch 0 + session 4 B1/B2. Harness 1803/1803, backend green.
  Session 4 may deploy from main.

## Session 9: store (`claude/p24-store`)

Scope: plan-24h Revision 1 row 9 = §4 "Session 5: App Store readiness" for Okiri 18+, minus store mode (owner:
store mode stays off live, caption pulls continue; this session changes neither).

- 2026-12-09 17:00 — Started. Branch cut from `claude/okiri-ios-handoff-f2gnkx` @ 506808a. `claude/p24-integrate`
  does not exist yet; Phase B waits for "R6 landed" there.
- 2026-12-09 17:05 — Phase A running: 18+ everywhere (kit, terms, policy, in-app line), privacy-policy gaps,
  server-side training-consent check, speech-worker transcript retention, review notes and demo path, metadata
  without subscription claims, screenshot pipeline (GitHub Actions), privacy labels, submission checklist.
- 2026-12-09 17:45 — Phase A landed on `claude/p24-store` (5 commits, pushed). Checks: iOS Linux harness 1,623/1,623;
  backend node shim 656/656; speech worker pytest 83 passed; `web/test.mjs` 7/7; privacy manifest lint clean.
  - 18+: in-app line at every account entry (`LegalLinks.ageStatement`, also added to `AccountPromptSheet`), terms §1,
    policy §13, kit revision note. "Okiri Beta / thank you for testing" gone (plan reads "Okiri"); the delete sheet
    no longer mentions subscriptions in an all-open build.
  - Privacy policy: Perplexity web search, Rork caption fallback (conditional), newsletter vendor, transcripts deleted
    within 24 h, training consent enforced on the server; no subscription wording in terms, policy, site.
  - Server: `speak-transcribe` keeps audio for training only with a live `user_consents` row (needs a function
    deploy, session 4). Speech worker clears results after delivery and prunes jobs at 24 h (needs a worker redeploy
    and the additive `delivered_at` column in `speech_data.supabase.sql`).
  - Submission sheet `docs/launch-kit/okiri-18-submission.md` (metadata, 18+ answers, review notes for guest + SIWA),
    checklist `docs/launch-kit/submission-checklist.md`, `ios/tools/ipa_secret_scan.py`.
  - Screenshot workflow `.github/workflows/ios-screenshots.yml`: first run was never picked up by a macOS runner
    (GitHub capacity); re-running. Not yet compiled on a Mac.
  - `web/company.json` gained a `newsletter_provider` key (owner fills it with the rest).
- Landing note for session 1: touched non-hot shared files `OkiriApp.swift` (DEBUG-only seed), `AccountPromptSheet.swift`,
  `ProfileView.swift` (comment only), `AccountDeletion.swift`, `Entitlement.swift`, `PaywallPolicy.swift`,
  `LegalLinks.swift`, `_shared/config.ts` (two keys in `speak.transcribe`). No hot files.
- 2026-12-09 18:20 — Screenshot pipeline verified on a GitHub macOS runner (run 48361722690): it compiles, and all 8
  screens were captured at 1320×2868. Known gaps: the word sheet shows the translation error (no LLM for guests),
  and search shows third-party thumbnails. The lesson capture was fixed and is re-running on push. Phase A is done.
  Waiting for "R6 landed" (hub ready was posted on `claude/p24-integrate`) before Phase B.
- 2026-12-09 19:20 — Merged `claude/p24-integrate` (ad6ffef) into `claude/p24-store`. Conflict notes: the speech
  worker keeps session 4's idempotent uploads, and delivery now clears everything except the retry fingerprint (a hash).
  The speak_transcribe test options were unioned; web REQUIRED_KEYS = integrate's list + `newsletter_provider`.
- HANDOVER claude/p24-store @ a344d1a: store phase A (18+ in app/terms/policy, privacy-policy gaps, no beta or
  subscription copy, server-side training consent, speech-worker transcript retention, submission sheet + checklist,
  screenshot workflow, IPA secret scan). Checks on the merged tree: iOS harness 1820 passed (7 known issues come from
  the engine eval suites), Node shim 879/0, speech worker 86 passed, web 12/12, iOS lints clean (foundation, import,
  kids safety, language, privacy manifest), union_registries --check clean, sync_feed_fixtures --check clean.
  No hot files. Phase B (guest sign-in CTA, guest feed fallback) waits for "R6 landed".
- 2026-12-09 19:15 — Phase B started on roadmap §10.2 item 13 (hub ready). Merged `claude/p24-integrate` (fea8d7e).
- 2026-12-09 20:00 — Phase B, part 1 on `claude/p24-store`:
  - **Guest sign-in call to action.** New pure gate `FeatureGate.guestAccess(isGuest:surface:backendAvailable:)` and
    `GuestAccessCopy` (in `FeatureGate.swift`); the view `GuestSignInCard` and `AppStore.guestAccess(on:)` (in
    `AccountPromptSheet.swift`). A guest sees "Sign in to …" with a button on cards and screens, and one line with
    no button and no sheet on video surfaces (the YouTube rule). Wired into: Talk (`ConverseView`: the scenario
    list, a failed turn, hints, the mic notice, the feed Talk card), feed Text scenes (`FeedSceneCards`), Speak
    (`SpeakView`: feedback and mic), "Say it" (`FeedSheets`), guides (`ScenariosView`, with its translate helper),
    word lookups (`LookupUnavailableView`, `SmartSearchLookupFailure`, `TranslatorView`, the word sheet opened from
    a video), captions (`WatchPlayerView`: the transcript notice and the coverage footnote), video browse and search
    (`WatchView`), the natural-voice notice (`ListenView`). Copy for no-backend builds is unchanged.
  - **Guest feed fallback** in `PoolFeedService.poolFirst` (`guestRetries`, `hasSession`, `guestStarter`) and
    `GuestFeedFallback`: a guest never takes the direct path (its proxies need a session, which gave the "no key"
    notice), asks the pool once more after a timeout, network error or 5xx, then gets the fallback with an honest
    reason; the pool rests 30 s for a guest (`Tuning.feedPoolGuestRetryAfterSeconds`, one block at the end of
    `Tuning.swift`). Checked live: the `feed` function answers a guest starter request (30 items).
  - **Finding:** with no content at all the feed composes only the Today card; mini lessons, quick checks and
    speaking prompts join only between content cards. So the "bundled starter set" is thin until a `FeedModel.swift`
    edit composes Okiri's own cards alone (checklist A15b). Nothing third-party is bundled: `WatchCatalog` is empty,
    and a snapshot of YouTube metadata or dated news should not ship in the binary.
  - **Waiting for "R6 landed"** (both in `FeedModel.swift`): A14b scene and Say-it cards not composed for guests;
    A15b the starter set composing Okiri's own cards alone.
  - Not changed: signed-in learners who declined the AI permission still read "… isn't available in this build".
  - Other: review notes §5.2 and §5.3 updated; `ios-screenshots.yml` uploads `Package.resolved` (A18).
  - Hot files touched: `Tuning.swift` (one appended block). No `FeedModel.swift`, no `project.pbxproj` (no new files).
  - Checks (phase B part 1): Linux harness full run 1881 tests, the only failures were the two new tests (a copy
    slip and the starter-set assumption above), both fixed; re-run of the touched suites (PoolFeed, FeatureGate,
    MediaSurface) 87/87; 7 known issues in the engine eval suites as before. `swiftc -parse` clean on the 12 changed
    view files. Lints clean: import, foundation, language, kids safety, privacy manifest; `sync_feed_fixtures --check`
    and `union_registries --check` clean. **Not yet proven:** the views in an Xcode build (macOS run 48391195329 on
    `3bf5355` is queued) and the "Sign in" button on a device. No handover line until the macOS build is green.
- 2026-12-09 20:30 — **Xcode compile errors in hub code, also on `main` (efee6db). Session 1, please carry these.**
  The Linux harness does not compile views, so only the macOS screenshot workflow on this branch caught them:
  1. `NativeClassroomStaffVerification.swift:67,84` (already fixed on integrate as `afb67e9`; cherry-picked here).
  2. `ContextualCaptureText.swift:56`: "unable to type-check this expression in reasonable time". Fixed in `4c2fed7`
     by splitting the token flow into typed helpers.
  3. `ContextualCaptureText.swift:66`: `.gesture(_:including:)` needs a SwiftUI `Gesture`, but `ReaderPhrasePress` is
     a `UIGestureRecognizerRepresentable`. Fixed in `ca9a426` with a modifier that attaches it only to plain text
     (the old mask). The compile check of this fix is waiting for a macOS runner (two runs not picked up).
  `.github/workflows/ios-screenshots.yml` now runs on any `ios/Okiri/**` change on this branch as a compile check.
