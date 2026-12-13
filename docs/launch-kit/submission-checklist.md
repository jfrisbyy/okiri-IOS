# Okiri (18+) submission checklist

For the French adult candidate, use the [Phase 1 checklist](phase-1.md) first. The dated agent rows below describe the earlier submission review.

**13 December 2026 · YouTube.** The owner confirmed permission for the existing integrated player and captions. Keep that experience consistent for learners and reviewers. This review has no grant document or details of scope. Before attesting, match permission and per-item rights to the actual use and [quota evidence](../youtube-quota-application.md). Verify the [withdrawal rehearsal](../../backend/tools/video-rights/README.md) and provider retention separately.

The "done when" of plan-24h session 5 (store): every row green except the owner-only ones. Status as of the date
on each row. Sheet with the exact App Store Connect text: `docs/launch-kit/okiri-18-submission.md`.
Legend: ✅ done · 🟡 done on `claude/p24-store`, waiting to land/deploy · ⏳ in progress · 🔒 owner-only · ⛔ blocked.

## Agent rows

| # | Item | Status | Evidence / next step |
|---|---|---|---|
| A1 | Age 18+ in the kit, terms and privacy policy | 🟡 9 Dec | `docs/legal/terms.md` §1, `privacy-policy.md` short version and §13, kit revision note |
| A2 | 18+ statement in the app at every account entry | 🟡 9 Dec | `LegalLinks.ageStatement` in the agreement line on the first screen, sign-in screen and account ask (`AccountPromptSheet`); test in `PrivacyConsentTests` |
| A3 | Privacy policy: Perplexity web search, Rork caption fallback, newsletter vendor, speech transcripts, training consent, no subscriptions | 🟡 9 Dec | `docs/legal/privacy-policy.md` §3.5–3.7, §3.9, §3.12, §5, §6, §8 |
| A4 | Server enforces training consent (not the client's flag) | 🟡 9 Dec | `_shared/speak_transcribe.ts` checks `user_consents`; tests in `speak_transcribe_test.ts`. Deploy: session 4 |
| A5 | Speech worker deletes transcripts after delivery and prunes jobs within 24 h | 🟡 9 Dec | `store.deliver_job`, `prune_jobs`; 83 tests pass. Deploy: worker redeploy + additive `delivered_at` column |
| A6 | App privacy labels match the real flows and the manifest | 🟡 9 Dec | `docs/launch-kit/app-privacy-labels.md`; `privacy_manifest_lint.py` 0 problems |
| A7 | Terms and site make no subscription claims (all-open launch) | 🟡 9 Dec | `terms.md` §5, `web/content/support.md`, `delete-account.md`, `web/build.mjs` |
| A8 | Metadata with no subscription/trial claims, only ready languages | 🟡 9 Dec | Submission sheet §1–2 |
| A9 | Age-rating answers (18+ override) | 🟡 9 Dec | Submission sheet §3 |
| A10 | Review notes and demo path without email login (guest + SIWA) | 🟡 9 Dec | Submission sheet §5 |
| A11 | No "Okiri Beta / thank you for testing" copy | 🟡 9 Dec | `PaywallPolicy.planLine`, `EntitlementPlan.displayName` read "Okiri" |
| A12 | Screenshot pipeline (6.9" iPhone, light + dark) | ✅ 9 Dec | Run 48361722690: 8 screens × 2 at 1320×2868. Fix-ups and review notes in `ios/tools/screenshots/README.md` |
| A13 | Binary secret scan tool | 🟡 9 Dec | `ios/tools/ipa_secret_scan.py` (self-test passes; flags the leaked `expo/dist` keys) |
| A14 | Guests get a sign-in call to action, not "not available in this build" (Talk, Speak, Kiri, guides, glosses, caption translate, video search, natural voice) | 🟡 9 Dec | `FeatureGate.guestAccess` + `GuestAccessCopy` (pure, tested in `FeatureGateTests`), `GuestSignInCard` in `AccountPromptSheet.swift`. A button on cards and screens; one quiet line and no sheet on video surfaces (the YouTube rule). Views are not compiled by the Linux harness: needs a macOS build (A16 run) and a device check |
| A14b | Scene and Say-it cards are not composed for guests | 🟡 9 Dec | `FeedModel.buildComposeInputs` asks `FeatureGate.guestAccess`; test `sceneAndSayItCardsAreNotComposedForAGuest`. Speaking prompts stay (they open Speak, which shows the sign-in card) |
| A15 | Guest feed fallback: retry feed v2, then a bundled starter set | 🟡 9 Dec | `PoolFeedService.poolFirst` (`guestRetries`, `hasSession`, `guestStarter`), `GuestFeedFallback`, on the feed line's scoped circuit. A guest never takes the direct path (it needs a session), gets one more ask after a timeout, network error or 5xx, then the starter set with an honest notice ("You're offline" / "Couldn't load videos"); the pool rests 30 s, not 5 min. The starter set is Today plus Okiri's own practice cards (mini lessons, quick checks, speaking prompts), composed by `FeedModel` when the pool failed and nothing stood in; test `aGuestWithNoPoolStillGetsOkirisOwnCards`. No videos or news are bundled: `WatchCatalog.curatedEntries` is empty, and stored YouTube data or dated news should not ship in the binary (the owner can supply Okiri-owned evergreen items) |
| A16 | Screenshots captured from the integrated tree | 🟡 9 Dec | Run 48409003207 on `49fc97f` (integrated tree with phase B): it compiles in Xcode and captures 8 screens × 2 at 1320×2868; Talk shows "Sign in to talk with Kiri". Before upload: capture `03-word-tap` and `06-kiri` signed in, and pick a search query (07) whose results are not third-party thumbnails with faces, or crop. Re-run on `main` once phase B lands there |
| A17 | Declared Age Range check (age assurance) | later | Not needed for an 18+ statement; recommended for Texas/Utah rules. Touches AppStore.swift |
| A18 | Commit `Package.resolved` (pin supabase-swift) | 🟡 9 Dec | `ios/Okiri.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved` from the macOS runner (run 48409003207): supabase-swift 2.55.8 and its six dependencies; un-ignored in `ios/.gitignore`. `xcodebuild` now resolves to these versions; pass `-onlyUsePackageVersionsFromResolvedFile` in the release build to make a drift an error |

## Owner-only rows

| # | Item | Status |
|---|---|---|
| O1 | Rotate the leaked OpenRouter, Perplexity and ElevenLabs keys; make the repo private; approve removing `expo/dist/` | 🔒 |
| O2 | Apple Developer enrolment and the team ID | 🔒 |
| O3 | Final bundle ID for Okiri (cannot change after the first upload) | 🔒 |
| O4 | Fill `web/company.json` (now also `newsletter_provider`) so `/privacy`, `/terms`, `/support`, `/delete-account` go live (session 4/web deploy) | 🔒 |
| O5 | Unset every paid-provider key in the Rork env (keep only the Supabase URL and anon key), then run A13 on the release IPA | 🔒 |
| O6 | Fund OpenRouter after rotating, so Kiri, scenes and glosses work during review | 🔒 |
| O7 | D6: iPhone only (set `TARGETED_DEVICE_FAMILY = 1`) or keep iPad (needs iPad screenshots) | 🔒 |
| O8 | Verify guest and Sign in with Apple access on the same signed build reviewers and learners receive | 🔒 |
| O9 | Verify `store_mode=false`, `captions_overlay=true`, `player_identity=honest` across clean, cached and stale clients. Use the same configuration for Apple, Google and release. Keep reverse videos off for release pending G09 and verify server jobs and fallbacks | 🔒 |
| O10 | Create the App Store Connect record, paste the sheet, answer the questionnaire, add contact details, upload, submit | 🔒 |
| O11 | Confirm `EXPO_PUBLIC_RORK_API_BASE_URL` is unset in release; if so, delete the Rork caption fallback and its policy lines | 🔒 |
| O12 | Lawyer skim of the policy and terms; the MMS CC-BY-NC licence question for the speech worker | 🔒 |
