# Store compliance audit (9 Dec 2026)

Area key: **store-compliance**. This audit is read-only and covers `origin/main` = `a3355e0`, with all 38 remote branches searched.

- **Supabase:** read with the Supabase MCP tools, using SELECT queries, advisors and the function list only. Nothing was written.
- **Website:** okiri.app was checked over HTTP.
- **Not run:** Xcode builds and device runs. No Xcode is available in this container.

## 1. Summary

Neither app can be submitted on 18 Dec as things stand, and Okiri Kids cannot be ready by then at all.

**The most urgent problem is security.** The GitHub repo `jfrisbyy/okiri-ios` is **public**. A committed Expo web bundle on `main` and on every branch holds live Perplexity, OpenRouter and ElevenLabs API keys in plain text. All three must be revoked today.

**Okiri Kids does not exist** on any branch: there is no Xcode target, no bundle ID and no Kids build. The shared code also breaks the Kids rules:
- children's speech goes to ElevenLabs Scribe;
- chat and search text goes to OpenRouter and Perplexity;
- YouTube embeds link out;
- there is no parental gate.

**The adult app is structurally close.** It already has:
- a correct privacy manifest;
- only one SDK (`supabase-swift`);
- Sign in with Apple and Google sign-in;
- working in-app account deletion;
- a valid 1024 px icon.

**It is blocked by owner and launch tasks:**
- no Apple team or final bundle ID (the ID is still Rork's `app.rork.apgxcsnbqfp5hbx27xamf`);
- the privacy, terms and support pages return **404** on okiri.app because `web/company.json` is still placeholders;
- there are no screenshots, and the iPad family is enabled, so iPad screenshots are required too;
- the age rating contradicts itself: the kit, terms and policy say 13+, the owner rule says 18+;
- the profile shows "Okiri Beta… Thank you for testing";
- the review notes rely on an email login that does not exist.

**On YouTube compliance:**
- The live `remote_config.store_mode` is **false**. App Review probably runs in the sandbox, so the build may follow the server and show the non-compliant mode.
- The `enrich` function still pulls YouTube captions through Supadata, and 79 rows are stored. The quota application can't truthfully say "metadata only" until that stops.

**The privacy policy is mostly honest, but misses some flows:**
- searches go to Perplexity through OpenRouter, with no consent gate;
- the speech worker keeps transcripts;
- the server trusts the client's `consent=training` flag.

## 2. Items

| Item | Status | Evidence | Conflicts / dependencies |
|---|---|---|---|
| Xcode targets | partial | `project.pbxproj:104-170`: only `Okiri`, `OkiriTests` and `OkiriUITests`. Bundle `app.rork.apgxcsnbqfp5hbx27xamf` (:427). `DEVELOPMENT_TEAM=""` everywhere. iOS 18.0, version 1.0.0 (1). `TARGETED_DEVICE_FAMILY="1,2"` | Bundle ID is also the YouTube origin fallback (`Tuning.swift:2761`) |
| **Kids target** | **missing** | None on any of the 38 remote branches. `codex/okiri-20261208/s09:docs/kids-service-handoff.md:166` says "The pinned iOS project has no native Kids target". `classroom-social` (`69e0528`) only adds the `OKIRI_SCHOOL_WORKSPACES` compile flag | Wave 8 is unbuilt; the s06–s11 Kids work is service-side only |
| Info.plist keys | done | Generated through `INFOPLIST_KEY_*`. Mic string present (:415). `ITSAppUsesNonExemptEncryption=NO`. No ATS exceptions or background modes. No camera, photo, location, ATT or speech-recognizer API without its string | — |
| PrivacyInfo.xcprivacy | done | Tracking is false. UserDefaults CA92.1 and FileTimestamp C617.1 (used by `ElevenLabsTTS.swift:191`) are declared. Bundled through the synchronized group. `ios/tools/privacy_manifest_lint.py` reports 0 problems | `Package.resolved` is gitignored (`ios/.gitignore:24`), so the supabase-swift version is not pinned |
| Third-party SDKs | done (adult) / broken (Kids) | Only supabase-swift. No analytics, ads or crash SDKs | For Kids: ElevenLabs STT, OpenRouter, Perplexity and the YouTube iframe all receive child data |
| Sign in with Apple | done | `WelcomeView.swift:167`, `AuthManager.swift:128`, entitlement in `Okiri.entitlements`. Google is the only other sign-in. Live `auth.identities`: 1 email user (owner/test) | Apple token revocation needs the APPLE_* secrets (unverified) |
| Account deletion | done in code, partly active | `DeleteAccountSheet` → `AccountDeletion.swift:101` → `delete-account` (live v3), which does Apple revoke, `delete_user_data`, storage, speech worker and `auth.admin.deleteUser`. `delete-install-data` handles guests. The live `okiri-prune-account-deletions` cron is active | Speech-worker deletion stays off until `OKIRI_SPEECH_DELETE_ENABLED` is set. Nothing is deleted at ElevenLabs |
| Parental gate / age gate | missing | No gate before any outbound link: `StoreModeViews.swift:35-41`, `ContentScreens.swift:400`, `FeedView.swift:481`, the `SmartSearchOpeners.swift:215` SFSafari view, or the share sheet (`FeedSheets.swift:140`). No age gate or DeclaredAgeRange | Needed for Kids (1.3). An age gate or "18+" statement is needed for adult Okiri if the 18+ rule stands |
| Age rating | broken (conflict) | `app-store-submission-kit.md:50,358`, `privacy-policy.md:375-381` and `terms.md:12-14` say 13+, with parental consent under 18. The handoff §3 says Okiri is 18+ and under-18s use Kids | Owner decision |
| UGC / AI chat | done | No user-to-user content. Kiri chat has "Report this reply" (`AIReportSheet.swift`), and live `ai_reports` has RLS | Answer the 2025 questionnaire's AI-chatbot question "yes" |
| Beta / placeholder text | broken | `PaywallPolicy.swift:43` "Okiri Beta… Thank you for testing", shown at `ProfileView.swift:534`. `Tuning.paywallAllOpen=true` (:2233), no StoreKit products | Guideline 2.2. Paywall Wave 6 |
| Debug UI | done | Diagnostics and launch arguments sit behind `#if DEBUG` | — |
| App icon / launch | done | `AppIcon.appiconset/icon.png` is 1024², RGB with no alpha. The launch screen is generated | — |
| Store mode (client) | partial | `Tuning.storeModeDefault=false` (:2744). It is forced on only when `AppTransaction.environment == .production` (`RemoteConfig.swift:98-104`, `RemoteConfigLaunch.swift:46-66`). Otherwise the server flag decides | **Live `remote_config.store_mode = false`** (queried 9 Dec). Reviewer and TestFlight builds probably see it off |
| Store-mode coverage | partial | Covered: feed `FeedCards.swift:111-136`, `WatchPlayerView.swift:132`, player vars `StoreMode.swift:168-185`, minimum 200 pt (`StoreModeTests.swift:131-147`), honest origin `YouTubeEmbedView.swift:219,231`. Still set: `fs:0` and `disablekb:1` (`StoreMode.swift:181`). The legacy `WatchView` catalogue path was not audited. No `madeForKids` check in the iOS fallback (`YouTubeService.swift`); the server does check it (`_shared/youtube.ts:161,234`) | Not device-tested |
| Supadata caption scraping | broken (ToS) | `enrich/index.ts:6,32,98-106` and `lessons/index.ts:29` fetch YouTube captions through Supadata whatever the store mode. Live `video_captions` = 79 rows (source `native`), `transcript_cache` = 79 rows | Blocks a truthful quota application (§3 L175) |
| YouTube quota application | partial / untruthful | `docs/youtube-quota-application.md` is thorough, but: §1 L40-42 and §6.1 describe the old spoofed player; the §3 L165-168 learning panel is promised for third-party videos, which store mode doesn't give them; L175 says "metadata only", which is false; quota code is still one-bucket (`config.ts:85`, `quota.ts:138,179`); `backend-clip-pool.md:646` still advises a second Cloud project. Owner placeholders `[[...]]` remain | Depends on stopping Supadata and the store-mode default |
| YouTube data refresh / delete | done (live) | Live crons active: `clip-pool-refresh`, `video-captions-prune`, `transcript-cache-purge`. Oldest `videos` row is 2026-12-08 (4,046 videos, 250 channels) | Rejected channels keep their fields indefinitely (policy L214-215 admits this) |
| `docs/legal/privacy-policy.md` | needs-work | Placeholders `{{LEGAL_NAME}}`, `{{EFFECTIVE_DATE}}`, `{{MAILING_ADDRESS}}`, `{{PRIVACY_EMAIL}}`, `{{SITE_URL}}` and others. Missing: Perplexity via OpenRouter for search (`web_search.ts:324`; contradicts L25-26, 92, 121-128, 262), the Rork transcript API (`TranscriptService.swift:43-48`), the Gemini token function, and the newsletter vendor. Wrong: L113-115 "no words kept", while the speech worker keeps the transcript in `jobs.result` (`speech-worker/okiri_speech/store.py:97-107`) with no pruning. Age 13+ (see above). Country stored in `unplayable_reports` against "not your location" (low). GDPR, UK and US rights, transfers and YouTube sections are present | Owner company details |
| `docs/legal/terms.md` | needs-work | Placeholders including `{{GOVERNING_LAW}}` (:172-173). Age 13+. Auto-renew wording describes a paywall that doesn't ship. The `*-draft.md` files are superseded; keep them out of the build | — |
| `docs/launch-kit/app-privacy-labels.md` | partial | Matches `PrivacyInfo.xcprivacy` exactly. Search History should note that it goes to Perplexity through OpenRouter. Audio "Other Purposes" is declared ahead of the training feature; it must match server enforcement | — |
| Server consent enforcement | broken | `speak_transcribe.ts:245-281` accepts `consent=training` from the request body and never checks `user_consents` (live: 0 rows) or age. The app sends `none` (`Tuning.swift:2202`) | Privacy claim "18+, off by default" |
| Kids / COPPA policy | missing | No Kids policy, no verifiable parental consent, `kidSafe` is always false (`AppStore+VoiceRouting.swift:24`) | Kids app |
| Speech model licence | risk | The speech worker runs MMS under CC-BY-NC (`worker.toml:8-10`) in a paid app | Not a privacy issue. Owner or legal |
| web/ site | broken | Cloudflare Pages. Only the `--landing` build is live: `okiri.app/` 200, `/privacy/`, `/terms/`, `/support/` and `/delete-account/` 404. `web/company.json` is all placeholders, so `build.mjs` refuses to build. No `/kids` or `/teacher` pages | App Store requires live Privacy and Support URLs. `origin/codex/okiri-website-redesign` adds product pages and sample lessons with target-language text (needs a check), but no legal pages |
| Screenshots / preview / fastlane | missing | No screenshots or previews anywhere (only 2 pronunciation PNGs in `docs/img`). No fastlane | iPad screenshots required while the device family is `1,2` |
| Metadata | partial | `app-store-submission-kit.md` §2 has names, subtitles and keywords for 9 locales, categories, review notes and age answers | The 13+ conflict. The title "Learn Lingala & Swahili" breaks the kit's own readiness rule. Copy mentions subscriptions that don't exist |
| Reviewer demo account | missing / wrong | The review notes (§10.2) assume email login, but there is no email sign-in in `ios/Okiri`. `backend/tools/seed_review_account.ts` does not exist. Guest mode (signed-out feed) and Sign in with Apple would work for a reviewer | — |
| Content rights (5.2) | partial | Lyrics capped at 2 lines, books limited to PD/CC with rights rows, Discover photos checked on Wikimedia. No `takedown_requests` table, no DMCA agent, no rights evidence in the review notes | Lawyer review pending (kit decision 14) |
| **Secrets in repo** | **broken (critical)** | `expo/dist/_expo/static/js/web/entry-6b732eeca90de9dae7fd40405dc3512c.js` (last touched `de23255`, first added `8fa14e5`) contains a Perplexity key (`pplx-…`, 6 occurrences), an OpenRouter key (`sk-or-v1-…`) and an ElevenLabs key (64 hex, sent as `xi-api-key`). Re-checked by grep in this session. **The repo is public** (`gh api repos/jfrisbyy/okiri-ios` → `visibility: public`). Every JWT in history decodes to `role: anon`. No service-role JWT, no `.env`, `.p8` or `.pem` files | `docs/security-audit-2026-12-08.md` I2 ("no leaks") is wrong. Its H1 rotation list omits Perplexity |
| Build-time key injection | risk | Rork regenerates `ios/Okiri/Config.swift:16-56` from every `EXPO_PUBLIC_*` variable (OpenRouter, Perplexity, ElevenLabs, Supadata, YouTube, Deepgram, Azure, NewsAPI, `RORK_TOOLKIT_SECRET_KEY`), and `allValues` references them all. Any key set in the Rork env ships in the IPA | Rork env not visible from here |
| verify_jwt=false functions | done (with caveats) | Live: 33 of 38 functions have `verify_jwt=false`. Each authorises itself: the scheduler secret (`runtime.ts:79-149`), `auth.getUser` (proxies, `speak-transcribe`, `consent`, `ai-report`, `entitlements`, `follows`, `delete-account`), or anonymous access with caps (`web-search`, `captions`, `source`, `delete-install-data`). No IDOR: user ids always come from the verified JWT | Anonymous caps rely on the first `x-forwarded-for` hop (`anon_limits.ts:39-44`). Anyone can hide any pool video with 2 fake installs (`events/index.ts:55-68`, `availability.ts:106-122`). Anonymous callers can add unapproved-channel videos to the pool (`source_page_handler.ts:212,384-399`) |
| Supabase security advisors | needs-work (minor) | 58 × "RLS enabled, no policy" (INFO; deny-all, which is intended for service-only tables). WARN: `remote_config_touch` has a mutable search_path. WARN: `upsert_user_feed_profile` is SECURITY DEFINER callable by authenticated (keyed on `auth.uid()`, capped at 64 KB; acceptable). WARN: leaked-password protection is off. WARN: `languages.text_search_config` is a regconfig column | — |
| Leftover live functions | done (stubs) | `converse`, `gemini-converse` and `gemini-live-token` are 410 stubs with verify_jwt on (deploy doc §"legacy functions retired"). `tmp_lexicon_load` is a 410 stub (read via `get_edge_function`). The repo's `gemini-live-token` source is still a working minter | Owner can delete them in the dashboard. Rotate the old Gemini key |
| Retention crons (0035) | done (live) | Live and active: `okiri-prune-speak-transcribe`, `-proxy-usage`, `-anon-usage`, `-web-search-cache`, `-source-pages`, `-account-deletions`, `-unplayable-reports`, `feed-measurement-purge` | — |

## 3. Launch blockers (most severe first)

1. **Live API keys are in a public repo.** Perplexity, OpenRouter and ElevenLabs keys sit in `expo/dist/...entry-*.js` on every branch. The owner must revoke and rotate all three now, plus the Gemini key, the Rork toolkit secret and Upload-Post (per H1). Then remove `expo/dist/` from the tree. Agents may not modify `expo/`, so this needs owner approval or the owner does it. Consider making the repo private and purging history. Rotation is what actually matters.
2. **Okiri Kids does not exist.** It has no target, bundle ID, COPPA policy or parental gate, and it routes child data to third parties (ElevenLabs STT, OpenRouter, Perplexity, YouTube). It cannot be submitted by 18 Dec without a cut-down scope (see decisions).
3. **There is no Apple Developer team or final bundle ID.** `DEVELOPMENT_TEAM` is empty and the bundle ID is Rork's. The ID can't change after the first upload.
4. **The Privacy, Terms and Support URLs return 404.** `web/company.json` placeholders block the build.
5. **The age rating contradicts itself.** The kit, terms and policy say 13+, while the handoff says 18+. There is also no age gate. As built, 13–17-year-olds' voice goes to ElevenLabs.
6. **App Review may see the non-compliant YouTube mode.** Live `store_mode=false`, and the sandbox environment follows the server flag.
7. **YouTube caption scraping through Supadata.** It continues in `enrich` and `lessons` (79 caption rows stored). This is a ToS breach and makes the quota application untruthful.
8. **There are no screenshots** (iPhone 6.9", plus iPad while `TARGETED_DEVICE_FAMILY=1,2`), no app preview, and no Kids materials.
9. **"Okiri Beta… Thank you for testing"** shows in Profile, and the metadata mentions subscriptions that aren't built (Guideline 2.2 / 2.3).
10. **The review notes and demo account rely on an email login that doesn't exist.** The seed script is missing too.
11. **The privacy policy is inaccurate in places:** Perplexity, Rork, speech-worker transcripts, and the server trusting the client's training consent.
12. **No iOS release build has been verified on a device** (session-state "Next checks"). There is no Xcode here.
13. **The Rork env may compile third-party keys into the IPA** (`Config.swift`). Unset them and run `strings` on the built binary.

## 4. Owner decisions

1. Rotate all leaked keys today. Delete `expo/dist/` (it sits under `expo/`, which agents may not modify). Make the repo private? Purge history?
2. Choose individual or organisation enrolment (D-U-N-S, legal name). Choose final bundle IDs for Okiri and Okiri Kids.
3. **Age:** Okiri 18+ (as in the handoff) or 13+ (as in the kit, policy and terms)? If 18+, add an age statement or gate. If 13+, the Kids rules for teens' voice data need rethinking.
4. **Kids on 18 Dec:** (a) slip Kids past 1 Jan; (b) ship a minimal Kids v1 (Rhymes & tales, games, on-device speech only, no YouTube, no AI chat, parental gate) as a second target; or (c) launch adult-only first.
5. Turn live `store_mode` on now, accepting that TestFlight/beta users lose the full YouTube experience.
6. Stop Supadata for all YouTube videos and purge `video_captions` and `transcript_cache`, including the data derived from them. This is destructive, so the owner must approve it.
7. iPhone-only or iPad too. iPad-only screenshots are extra work.
8. Paywall in the first build, or launch all-open? If all-open, remove subscription copy from the metadata and terms.
9. Demo account approach: guest mode plus Sign in with Apple notes, or add a hidden email/password review login.
10. The MMS CC-BY-NC licence in a paid app; news photo and rewrite licensing; a DMCA agent.
11. Whether to merge `codex/okiri-website-redesign` (its sample lessons contain target-language text that needs checking).
12. Whether web search should require AI consent, or just be disclosed.

## 5. Recommended work

| # | Title | Detail | Hours | Depends on | Files / dirs |
|---|---|---|---|---|---|
| 1 | Key revocation and repo cleanup | The owner revokes the keys. Then remove `expo/dist/`, add `dist/` to `expo/.gitignore`, and add `.env.*`, `*.p8`, `*.pem` and `*.key` to the root `.gitignore`. Correct I2 and H1 in the 12-08 audit | 0.5 (plus owner, plus 1–2 for a history purge) | Decision 1 | `expo/dist/`, `.gitignore`, `docs/security-audit-2026-12-08.md` |
| 2 | Rork env hygiene and binary check | Remove every `EXPO_PUBLIC_*` except the Supabase URL and anon key from `Config.swift` generation, or stop referencing them in `allValues`. Add a lint that fails if `Config.swift` references paid-provider keys | 1 | — | `ios/Okiri/Config.swift`, `ios/tools/` |
| 3 | Store-mode release default | Make store mode on by default unless the channel is `.debug`, i.e. treat `.testFlight` and `.unknown` as on (or set `Tuning.storeModeDefault=true`). Set live `store_mode=true` once approved. Add a made-for-kids filter to `YouTubeService.swift`. Drop `fs:0` and `disablekb:1` in store mode | 2 | Decision 5 | `Tuning.swift`, `Models/RemoteConfig.swift`, `Services/RemoteConfigLaunch.swift`, `StoreMode.swift`, `YouTubeService.swift`, `StoreModeTests.swift` |
| 4 | Stop Supadata on YouTube | Gate `enrich` and `lessons` clip checks and the caption endpoints so they never fetch third-party YouTube captions. Add a purge migration for `video_captions` and `transcript_cache`, held for the owner | 3 | Decision 6 | `backend/supabase/functions/enrich`, `lessons`, `captions`, `_shared/`, `backend/migrations/` |
| 5 | Quota application, final truthful text | Rewrite §1, §3 and §6.1 to the store-mode player. Apply the two-bucket quota code (`searchCost`, the 100/day search bucket). Remove the second-project advice | 2 (+1 code) | 3, 4 | `docs/youtube-quota-application.md`, `config.ts`, `_shared/quota.ts`, `docs/backend-clip-pool.md` |
| 6 | Legal pages live | Once the owner fills `web/company.json`, build the full site and deploy `/privacy`, `/terms`, `/support` and `/delete-account`. Add a Privacy link to the landing page | 1 | Owner details | `web/` |
| 7 | Privacy policy and terms corrections | Add Perplexity/OpenRouter search, Rork (or remove that path), and the newsletter vendor. Fix the speech-worker retention claim. Align age with decision 3. Remove or condition the subscription wording | 2 | Decisions 3, 8 | `docs/legal/*.md`, `web/` sources, `docs/launch-kit/app-privacy-labels.md` |
| 8 | Speech-worker transcript retention | Null out `jobs.result` after delivery, plus a prune job | 1 | — | `speech-worker/okiri_speech/store.py`, `api.py` |
| 9 | Server-side consent enforcement | `speak-transcribe` checks `user_consents` (and age once there is one) before honouring `consent=training`. Optionally put web search behind AI consent | 1.5 | Decision 12 | `_shared/speak_transcribe.ts`, `web-search/`, iOS `SmartSearchService.swift` |
| 10 | Remove beta copy | Replace "Okiri Beta / Thank you for testing" with neutral copy, or hide it when all-open | 0.5 | Decision 8 | `Services/PaywallPolicy.swift`, `Views/ProfileView.swift` |
| 11 | Age statement or gate (adult) | If 18+: a first-run age statement or DeclaredAgeRange, with the rating questionnaire set to 18+ (or 17+ equivalent) | 2 | Decision 3 | `Views/WelcomeView.swift`, `Tuning.swift`, kit §3.2 |
| 12 | Reviewer access | Write review notes for guest mode and SIWA. Optionally a review-only email/password login, with `seed_review_account.ts`; credentials go in App Store Connect only | 1.5 | Decision 9 | `docs/app-store-submission-kit.md`, `backend/tools/` |
| 13 | Screenshots and metadata | Simulator screenshot script (6.9" iPhone, plus iPad if kept). Fix the age, title and subscription copy in the kit | 3 | 3, 10, decision 7 | `docs/app-store-submission-kit.md`, `ios/tools/` |
| 14 | Pin dependencies | Commit `Package.resolved`. Check that supabase-swift ships its own privacy manifest | 0.3 | — | `ios/.gitignore`, `ios/Okiri.xcodeproj` |
| 15 | Anonymous abuse fixes | Use `cf-connecting-ip`/last-hop IP for limits. Count only served installs for availability reports. Put anonymous pool additions in a pending state | 5 | — | `_shared/anon_limits.ts`, `availability.ts`, `events/`, `source_page_handler.ts`, `search/` |
| 16 | Supabase advisor cleanup | Set search_path on `remote_config_touch`. The owner turns on leaked-password protection | 0.3 | — | new migration |
| 17 | Okiri Kids minimal target (if decision 4b) | See the breakdown below | 30–40 | Decisions 2, 4; the codex-school-kids branches | `ios/Okiri.xcodeproj`, new `ios/OkiriKids/`, `Services/`, `docs/legal/` |
| 18 | Content-rights pack for review | An attribution and rights summary in the review notes. A takedown table and email. A DMCA agent (owner) | 2 | Decision 10 | `docs/app-store-submission-kit.md`, `backend/migrations/` |

What #17 (a minimal Kids target) would involve:
- a second target with the Kids bundle ID;
- a compile flag that removes YouTube, web search, Kiri chat, the share sheet and outbound links;
- on-device `SFSpeechRecognizer` only;
- a parental gate component;
- a Kids privacy policy;
- separate metadata and screenshots.

Not verified:
- App Review's `AppTransaction.environment` (believed to be sandbox);
- the Rork env contents;
- whether the leaked keys are still active (none were called);
- whether `expo/dist` was ever hosted publicly;
- Supabase secrets (APPLE_*, `OKIRI_SPEECH_DELETE_ENABLED`);
- App Store Connect and Apple account state;
- provider retention at ElevenLabs and OpenRouter;
- any Xcode build or device run;
- git history before the shallow-clone graft points.
