# Beta plan: autonomous build to a live beta (from 8 December 2026)

The owner's goal is a real, live beta of the redesigned Okiri this week. Work continues on its
own overnight: each wave is a workflow. When a wave finishes, the lead session verifies it
(harness, lints, validator, fixtures, backend tests, view parse), commits, pushes and starts the
next wave. A check-in that recurs about every 2 hours catches anything that stalls.

## Waves

| Wave | Contents | State |
|---|---|---|
| 3 | FE-8 pool client and FeedItem v2 with v2 items rendered on the existing cards; FE-9 taste v2 including the music type (genres, artists); FE-10 scorer; FE-22 follows; FE-13 packs and FE-18 vocabulary in level-up; AI guardrails and the 8 December night decisions | done (3e282d4; harness 1281/77 green); deployed live (0018, 0019 and six functions; see docs/deploy-2026-12-08.md) |
| 4 | FE-11 composer and per-swipe re-rank; FE-15 first session; FE-17 profile priors and the Kiri memory interface; FE-23 progressive profiling; FE-14 tailored news on the device; context signals; speed scrub sideways; the per-concept `productive` flag; the speaking device client (chunked transcribe transport). Also folded in: the security hotfix (C1, M1, M2, H3/H4, H5, migration 0020), multi-language learner and switcher, App Store blockers (account deletion, AI consent, privacy manifest, legal links, made-for-kids filter), monetization MZ-1/MZ-4 get/MZ-7, local-notification retention, FE-14 news with NewsAPI removed, official Okiri accounts | **done and deployed 8 Dec evening** (d05e8a7 + the five fix branches merged at 7da6a0a; migrations 0020–0023, 0027, 0028; 29 functions; `main` = 7da6a0a) |
| 5 | **First: the first-open experience (owner, 8 Dec afternoon):** a full, easy, live feed from the first swipe (starter set, micro lessons, A1 stories and news), no account until ~60 s of scrolling with local progress migrated on sign-up, and a visual overhaul of every card type; plus merging today's hotfixes (captions for everyone, instant scroll and unavailable videos, magazine article page, smart search, discover cold start, news images). Then beta readiness: placement (PM packages, as far as they fit); account deletion, plus privacy and terms links; the native-language foundations for the six native languages; FE-19 remote config and kill switches; an end-to-end audit round; a single, reviewed backend deploy bundle and checklist | **building** (run wf_096bc3d6-688: first open + sign-up, card overhaul + headline sandwich, reverse videos + cognates, source pages, store mode + remote config, TTS routing, news quality + content seeding, privacy follow-ups; migrations 0029–0035) |
| 6 | Non-Latin foundation: the script track (sound first, mnemonics, finger tracing), fading reading aids (pinyin, furigana, romanisation), segmenter and lemmatiser plug-ins, tile and romanised answers, per-script grading, RTL for Arabic; Korean and Russian end to end first; **Amharic as an Ethiopic (fidel) script pack** (owner, 8 Dec) | after 5 |
| 7 | Language plumbing for every launch language (**44 named**, with Hausa, Amharic and isiZulu added 8 Dec): TargetLanguageConfig, readiness, routing, frequency-list builders, content sources, feature flags; then per-language audits | after 6 |
| 8+ | Audit and fix rounds, including the beta build's findings and audits per language, until green | ongoing |

## What only the owner can do, and why it matters this week

- **Build in Rork and run it on a phone.** SwiftUI views are only parse-checked here, so compile
  errors in views can only surface in a real Xcode build. The earlier this happens, the better.
- **Deploy:** the Supabase migrations (0001 onward, for review) and the edge functions, plus the
  secrets. Nothing has been deployed without the owner's go-ahead.
- **TestFlight and App Store Connect setup,** and the testers.
- **Rotate the remaining API keys** after the new build ships.

## Release flow (owner, 8 December 2026)
- **Rork builds from `main`.** After each wave passes every check, push the verified commit to
  `main` as well as the working branch. Fast-forward only, and never push unverified work.
- **The backend is deployed live** (owner's go-ahead, 8 December). The first deploy is from
  36ac8db; see docs/deploy-2026-12-08.md. Later waves redeploy the changed functions and apply
  new migrations after they pass. A destructive migration always waits for the owner.
- **NewsAPI is retired (owner, 8 December).** News comes only from search, through OpenRouter.
  Wave 4 removes the old `news-proxy` path (`NewsService`, `Tuning.proxyNewsFunction`) once
  FE-8 serves v2 news. `NEWSAPI_KEY` is not set.

## Added 8 December (morning): specs now, then built in waves 4–5
These were not covered before. Specs are being written now; engine waves 4–5 build them:
- **Monetization** (`docs/monetization-spec.md`): StoreKit 2, paywall and trial, App Store
  Server Notifications writing `user_entitlements`, regional pricing.
- **App Store submission and legal** (`docs/app-store-submission-kit.md`, `docs/legal/*-draft.md`):
  TestFlight, age rating, privacy label from a code audit, account deletion, draft privacy
  policy and terms.
- **Retention** (`docs/retention-lifecycle-spec.md`): push via APNs and Supabase, lifecycle
  email, referral, share cards.
- **Beta ops** (`docs/beta-ops-spec.md`): tester recruitment per language, in-app feedback with
  automatic triage into the fix rounds, crash and error monitoring without ad SDKs, cost
  guardrails.
- **Security and cost-abuse audit** of the live backend (`docs/security-audit-2026-12-08.md`).
  Findings marked "before beta" go into wave 4.
- **Official Okiri accounts in the feed** (task #35).
- **Security hotfix first (from docs/security-audit-2026-12-08.md),** before any other wave 4
  work:
  - C1: global caps, tighter per-user caps, a TTS character budget, Supadata translate off, and
    YouTube units counted in the ledger;
  - H3 and H4: the `lessons` patch (guests reuse only; outcomes need a user and count once per
    user), then run `lesson_starter`;
  - H5: before the news cron is scheduled;
  - a repo migration file mirroring `security_hardening_20261208`.
- **Multiple target languages per learner** (owner, 8 December), a wave 4 package:
  - per-language state containers in AppStore and the account sync, migrating the current
    single-language state as the first language;
  - the language switcher drop-down on the top-right avatar (switch, "Learn a new language",
    "Open profile");
  - add-a-language onboarding;
  - every engine store keyed by target language (FE-21 already keys most);
  - the subscription covers all languages;
  - one global streak;
  - tests for switching, isolation (one language never leaks into another's feed or mastery) and
    migration.
