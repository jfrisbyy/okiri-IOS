# YouTube API quota application for Okiri

**13 December 2026 · Internal draft for the free French adult build.** The owner confirmed existing permission for Okiri’s integrated YouTube experience. The public plan keeps the player, Okiri gestures and timed caption overlay. Use the same configuration for TestFlight evidence, Google’s audit, Apple review and release. This draft supersedes the earlier store-mode application and the YouTube answers in the older submission kit.

## 1. Decision and evidence

The product decision is settled. The permission document, grantor, dates, territory, scope and exceptions were not supplied with this review. Record the reference privately and check the actual terms before making a rights or compliance attestation. Keep confidential evidence outside this repository. A quota increase, platform permission and the rights to each source or derivative are separate questions.

| Check against the permission and release build | Evidence still needed |
|---|---|
| Player presentation | Shorts, clip windows, looping, seeking, speed controls, gesture handling, overlay placement, attribution, outbound links, ads, player controls and YouTube branding. Include screenshots and the actual client identity. |
| Caption sources | Supadata, shared native tracks, the signed-in transcript proxy, any Rork fallback, requests from enrichment and clip lessons, third-party processing and the applicable source/content rights. |
| Reuse | Storage periods, translations, word lookup, clip selection, lexical profiles, generated exercises, scoring from public statistics, logging, training and deletion. Verify each enabled use. |
| Distribution | App identity, release channels, countries, duration, any limits, withdrawal procedure, marketing images and the authority to share evidence with a reviewer. |

If a specific use falls outside permission, hold that use and its upstream processing until resolved. Keep the visible experience and the evidence consistent for reviewers and learners. Never switch to another presentation just for an audit.

## 2. What to verify in the candidate

| Setting | French release plan | Local evidence and checks |
|---|---|---|
| `store_mode` | `false` | Both `Tuning.storeModeDefault` and `storeModeForcedOnAppStore` are false. Record the effective settings on each release channel. |
| `captions_overlay` | `true` | `VideoPresentation.make` uses the immersive layout and Okiri gestures. Some videos have no usable captions. Capture that case too. Switching off the overlay alone leaves caption fetching enabled. |
| `player_identity` | `honest` | Verify the final signed bundle ID, origin, widget referrer, request Referer and user agent in the actual web view. Check for player errors 152/153. |
| `reverse_videos` | Hold off for release pending G09 | The checked-in default is **on**. Confirm actual server and app values, old clients, background jobs and fallback behaviour. Test a permitted item through source, translation, judgment, alignment and signed-out display before enabling. |

Record build, commit, configuration version, region, date and reviewer on a clean install, a stale cache, after foreground refresh and with the config endpoint unavailable. Check guest and signed-in playback. A flag value in HQ cannot establish the effective client or job behaviour. Compare [StoreMode.swift](../ios/Okiri/Services/StoreMode.swift), [Tuning.swift](../ios/Okiri/Services/Tuning.swift), [the player host](../ios/Okiri/Views/YouTubeEmbedView.swift) and [remote settings](../backend/migrations/0032_remote_config.sql).

## 3. Prepare the application

### 3.1 Account and project

- Record the legal applicant, organization or individual, parent if applicable, address, website, category, size, technical and business contacts, email and any actual Google contact. Use the applicant’s own answers for ownership and account questions.
- Confirm the numeric Cloud project number that supplies the server’s `YOUTUBE_API_KEY`. Check one API project per client and the actual methods enabled. Never include a key, secret, Apple ID or password in any exhibit.
- Save dated Console usage, limits and error counts by method. Reconcile with the ledger and the planned traffic in §5. Verify the current form, policies and any special terms before filling it in.
- Verify the working HTTPS homepage, privacy, terms, support and deletion pages. Check the [Apple review notes](launch-kit/okiri-18-submission.md), provider disclosures, consent flows and the public iOS or reviewer access link against the same build.

### 3.2 Evidence files

| File | Include |
|---|---|
| `privacy-policy-youtube-section.png` | Live policy, services and processors, YouTube Terms, Google privacy and permissions links, retention, deletion and contact. |
| `homepage-privacy-link-youtube-branding.png` | Address bar, actual attribution, Okiri name and privacy link. Verify branding requirements for this project. |
| `terms-of-service.pdf` | Published terms with working links. |
| `player-embed-feed-short.png`, `player-embed-clip.png`, `player-embed-watch.png` | Unaltered captures of each real presentation, including all overlapping UI, timed captions, source attribution, controls and a missing-caption example. Use material cleared for review. |
| `architecture-diagram.pdf`, `user-flow.pdf` | Actual deployed paths from §5.4 and the guest and account paths in §7. Mark which services receive content or identifiers. |
| Supporting materials | Permitted evidence reference, dated usage and quota calculation, retention and withdrawal checks, screencast and review link. |

Recheck file types, dimensions, combined-file limits and access requirements in the current form. Keep any unredacted records private. Use an authorized reviewer channel for evidence.

### 3.3 Submission and follow-up

The project owner can use the [audit and quota form](https://support.google.com/youtube/contact/yt_api_form) once the checks below are complete. Read every attestation against the actual use, including any automated review or recording terms. Leave unsupported claims unresolved and hold submission. Retain the submitted version, verification email, requests for changes and final grant privately. Check change-notice obligations before expanding use. A grant has no presumed turnaround or size.

## 4. Draft answers for the verified build

Review each paragraph against the signed candidate. Add the verified project number, links, actual grant reference if permitted, active fallback providers, retention periods, controls, usage and request amounts before submitting.

**Client and business model**

> Okiri is a free iOS app for adults learning French. Learners can watch videos in a personalized feed, study short segments, select words in available timed captions and practise with lessons and reviews. Watching is available to guests. This release has no purchase or subscription requirement.

**Playback and caption handling**

> YouTube video streams play in an embedded YouTube IFrame player in a WKWebView. Okiri draws its own controls and timed captions over feed video where available. The app handles gestures on the feed player and requests the player with native controls and default captions off. Okiri’s timed captions are separate from YouTube’s in-player captions. Okiri can obtain existing caption text through Supadata, store timed lines for shared use and use transcripts to select passages, estimate difficulty and generate practice.

Describe the Watch presentation separately from the feed, and record the actual source-link route. Identify any backup caption service, translation or model processor enabled in that build. Include applicable limits and the evidence for these uses. Do not claim every video has captions or every control is directly accessible.

**API access and data**

> Okiri’s backend uses the YouTube Data API for discovery, channel uploads, video and channel details, and metadata checks. It reads public information such as IDs, titles, thumbnail URLs, durations, language, availability and statistics. Okiri does not ask for access to the learner’s YouTube account. Okiri also records its own learning and playback interactions.

List actual enabled methods from §5. Include the statistics used in display, sorting, scoring and derived records from §6.1. Check the form’s current derived-data questions and any applicable extension before answering. Document the real cache schedule and exceptions, including third parties. Record when searches, identifiers or playback data reach Google.

**Access for review**

> Install the provided build. Choose English, then French and skip the optional level check to enter the feed as a guest. Swipe to a video with timed captions and inspect the controls and word taps. Features that require an account show a sign-in prompt. Sign in with Apple under Settings to review those features.

Supply the actual build link and screencast through the form. Confirm the reviewer can exercise all enabled routes without special release flags. Report public availability based on distribution at submission time.

## 5. The quota request and its reasoning

### 5.1 Methods to reconcile

| Data API method | Potential call sites |
|---|---|
| `search.list` | Ingest query bank, live search, signed-in proxy, reverse discovery if enabled |
| `videos.list` | Charts, video details, refresh, source pages, search, proxy and any reverse jobs |
| `playlistItems.list` | Channel uploads and source pages |
| `channels.list` | Discovery, channel metadata and refresh |

Verify whether each path is deployed. Check any publishing automation separately before answering questions about uploads or project ownership.

### 5.2 Historical estimates

The 8 December worksheet assumed 100 search calls per day in a separate allowance, 10,000 general units per day, one unit per listed general call and no uploads from this app. Verify those assumptions in the current project. The old one-day sample reported six searches, 183 general units, 3,870 stored videos and 71 approved channels. It provides no current count or approval.

Its model used 1,000 query-bank entries per language refreshed every 14 days, up to 72 chart calls per language per day, daily approved-channel polls, and pools of 20k, 50k or 100k videos per language. It assumed 30% of learners made 1.5 searches each and that the pool or cache handled one third, 80% or 90% at the respective scales. Recalculate search misses, source-page use, retries and active jobs for the French-only release.

### 5.3 Historical daily planning scenarios

The 1,000-learner scenario has a calculation error. With the stated assumptions the expected search misses are 1,000 × 0.30 × 1.5 × 2/3 = **300**, while the worksheet used 150. That gives 392 search calls including the bank and fallback, before retries, if every miss goes to YouTube. Check sign-in and cap effects first. The table preserves the old inputs for reconciliation.

| | **1,000 daily learners** | **10,000** | **100,000** |
|---|---|---|---|
| Languages / channels per language | 1 / 1,000 | 3 / 1,500 | 10 / 2,000 |
| Charts (videos.list) | 72 | 216 | 720 |
| Channel uploads (playlistItems.list) | 1,000 | 4,500 | 20,000 |
| Followed channels outside the pool | 100 | 1,200 | 7,200 |
| Details for new ids (videos.list) | 70 | 240 | 900 |
| Discovery (channels.list) | 24 | 72 | 240 |
| 30-day refresh incl. margin | 100 | 300 | 1,000 |
| Learners' live-search details | 150 | 900 | 4,500 |
| App fallback (proxy) | 300 | 1,000 | 2,000 |
| Source pages (estimate) | 750 | 4,500 | 18,000 |
| **General units / day** | **≈ 2,600** | **≈ 13,000** | **≈ 55,000** |
| Query-bank searches | 72 | 216 | 720 |
| Learners' live searches | 150 | 900 | 4,500 |
| App fallback searches | 20 | 50 | 100 |
| **`search.list` calls / day** | **≈ 250** | **≈ 1,200** | **≈ 5,300** |
| Old-style equivalent (search = 100 units) | ≈ 27,000 | ≈ 130,000 | ≈ 590,000 |

The previous 20,000 general units and 1,500 daily searches request came from the three-language scenario. It is a planning estimate. Derive a new request from dated per-method demand in the intended territories, allowance for peak usage, refresh work, retries and measured cache misses. Record each method’s current limit, actual peak, forecast, proposed total and justification. Separate scheduled, learner, proxy and fallback calls. Avoid adding search details twice.

### 5.4 Architecture to check

```text
iOS feed and Watch → embedded YouTube player → YouTube playback
iOS feed, search, source pages → Edge Functions → PostgreSQL catalogue and caches
Edge Functions and scheduled jobs → YouTube Data API v3
Enrichment, shared captions, transcript proxy, clip lessons → Supadata
iOS transcript fallback → Rork if configured
Enabled translations, exercises and reverse jobs → configured language services
```

Trace actual network requests. Remove inactive routes from the final diagram after verifying that scheduled work, old clients and fallbacks also stopped.

## 6. Pre-submission checks

### 6.1 Data and platform review

- **Eligibility.** Check SafeSearch per route. The proxy configuration allows both `strict` and `moderate`. Confirm the deployed checks on ingest, refresh, legacy rows, feed, search, source pages, official items, proxy and captions. Test private, non-embeddable, age-restricted, made-for-kids and region-limited items. [0073](../backend/migrations/0073_public_video_eligibility.sql) allows an unknown kids flag, so count and review unknowns separately. Verify direct and cached requests as a guest and member.
- **Retention.** Check refresh at day 27 and expiry at day 30. [0025](../backend/migrations/0025_video_captions.sql) prunes native captions more than 30 days after `expires_at`, which can be null. [0030](../backend/migrations/0030_reverse_videos.sql) links AI tracks to a video. The [transcript cache](../backend/migrations/0020_security_hardening.sql) is independent. A read cutoff cannot prove erasure. Resolve discrepancies with the public privacy and retention statements before publishing. Include rejected channels, follow labels, source caches, logs, client copies and providers.
- **Derived data.** Inspect view counts used for source-page sorting and reverse scoring, [0072](../backend/migrations/0072_item_prior.sql) likes-per-view and completion priors, and [0071](../backend/migrations/0071_feed_serve_log.sql) snapshots and training records where present. Identify which are retained beyond the video’s lifetime. Check these uses explicitly.
- **Withdrawal.** Run the [read-only trace](../backend/tools/video-rights/README.md) before and after a permitted rehearsal. Verify suppression and absence of re-entry separately across caches, providers and distribution surfaces within 48 hours. Preserve timestamps and exceptions.
- **Budget.** [Quota code](../backend/supabase/functions/_shared/quota.ts) and [configuration](../backend/supabase/functions/_shared/config.ts) model one ledger with `searchCost = 100`. Reconcile it with the actual project limits. Do not assume an independent call cap, a new secret or a dashboard change enforces a grant. Test exhaustion, concurrent calls, Pacific reset and continued refresh.

### 6.2 Player and submission evidence

- [ ] Compare §1 with the applicable permission and rights records. Tie the evidence to this app and the build’s exact handling of data.
- [ ] Verify the player’s identity, origin, attribution, viewport, gestures, seeking and controls on small and large signed devices. Inspect links and ads. Check only the visible active item plays and the app suspends playback in the background.
- [ ] Compare the same settings and observed behaviour across install, upgrade, stale configuration, review and release. Verify the overlay, unavailable captions, guest playback and any restricted feature.
- [ ] Confirm provider disclosures and the privacy, terms, support and deletion links. Test withdrawal and account deletion. Resolve each open check with dated evidence.
- [ ] Compare every answer, screenshot and screencast with the release candidate. Re-record changed routes before submission.

## 7. Screencast script

Use a signed iPhone, permitted examples and a disposable adult account. Keep credentials and personal information off screen. Allow about 90 seconds.

| Time | Show |
|---|---|
| 0–10 s | First-run agreement and links, English → French and guest entry. |
| 10–30 s | A Short in the actual feed. Show overlays, source attribution, gestures, pause, resume and the real route back to YouTube. |
| 30–50 s | Clip playback, word selection on a timed line and the guest response. Show a video with no usable captions. |
| 50–65 s | Watch controls, signed-in lookup if enabled and a source page or catalogue search. Keep the network paths accurate in the narration. |
| 65–90 s | Settings, privacy and legal links and the deletion sheet. Show the actual access model. |

## 8. After the decision

Save the decision and permitted scope with the project evidence. Keep traffic within verified limits. For a partial grant, reduce discretionary search and polling and preserve refresh capacity. For follow-up, address the stated concern and supply matching evidence through the authorized channel. If the decision conflicts with a use, hold that use while resolving it. Do not create a second project to increase the allowance.

## Sources (read 8 December 2026)

- Audit and Quota Extension Form: https://support.google.com/youtube/contact/yt_api_form
- Quota and Compliance Audits guide: https://developers.google.com/youtube/v3/guides/quota_and_compliance_audits
- Default quota ("100 search.list calls, 100 videos.insert calls, and 10,000 units per day"):
  https://developers.google.com/youtube/v3/getting-started
- Quota costs ("100 quota per day. Each call costs 1 quota" for search.list):
  https://developers.google.com/youtube/v3/determine_quota_cost
- API revision history (1 June 2026 granular quota buckets; 3 June 2026 batchGetStats):
  https://developers.google.com/youtube/v3/revision_history
- Developer Policies (last updated 2026-11-06): https://developers.google.com/youtube/terms/developer-policies
- Required Minimum Functionality (last updated 2026-12-03):
  https://developers.google.com/youtube/terms/required-minimum-functionality
- Complying with Developer Policies (last updated 2026-09-14):
  https://developers.google.com/youtube/terms/developer-policies-guide
- YouTube API Services Terms of Service (last updated 2026-11-06):
  https://developers.google.com/youtube/terms/api-services-terms-of-service
- Branding Guidelines: https://developers.google.com/youtube/terms/branding-guidelines
- Player parameters (start/end, controls, modestbranding deprecated):
  https://developers.google.com/youtube/player_parameters
- Terms revision history (4 May / 1 June 2026 derived metrics; 7 July 2025 RMF client identity):
  https://developers.google.com/youtube/terms/revision-history
- Appeals: https://support.google.com/youtube/contact/yt_api_appeals
- Audited Developer Requests: https://support.google.com/youtube/contact/yt_api_audited_developer_requests_form
