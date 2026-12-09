# 24-hour push: status board

Each session posts dated status lines under its own heading (UTC). Session 1 keeps the canonical copy on
`claude/p24-integrate`; this copy is session 9's.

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
