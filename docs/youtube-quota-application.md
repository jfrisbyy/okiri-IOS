# YouTube API quota application for Okiri

> **Status (8 December 2026): written for the app's "store mode", the compliant release
> configuration decided by the owner** (docs/redesign-pass3-notes.md, "YouTube compliance stance").
> In store mode: YouTube videos play unobstructed with YouTube's own captions; Okiri's learning
> panel sits outside the player; no Supadata or stored captions for YouTube videos; YouTube branding
> and a "Watch on YouTube" link on every video card; the player uses a real IFrame API page with an
> honest origin and the bundle-ID Referer. **Submit only when every item in the pre-submission gate
> below is true of the build in the App Store.** Every answer in this document must describe the app
> as it is on the day it is submitted.
>
> **Pre-submission gate:** store mode on in the shipped build (and not switchable off for App Store
> users); player identity fix shipped; nothing drawn over the player; YouTube logo/link on cards;
> `video_captions` holds no YouTube-derived text and Supadata is off for YouTube; privacy policy,
> terms and homepage published; quota code on the two-bucket model; made-for-kids filtered on every
> path; rejected channels' YouTube data deleted within 30 days.


**Prepared:** 8 December 2026. Google's pages were read today (sources at the end).
**Status:** draft for the owner. Nothing has been submitted and Google has not been contacted.
**Supersedes:** the "API Compliance Audit" rows Y1–Y12 in `docs/app-store-submission-kit.md` §7. Those were
right when written, but Google changed the quota system and the form in 2026 (see "What changed at Google").

---

## 1. Summary for the owner

Okiri needs more YouTube Data API quota before launch, and the place it runs short first is **`search.list`**.
Since 1 June 2026, Google gives each project **100 `search.list` calls a day** in their own separate allowance, plus
**10,000 units a day for every other method**. Okiri's general use is small: about 2,600 units a day at 1,000
daily learners. Its searches are not: about 250 calls a day at 1,000 learners and about 1,200 at 10,000.

**The request:** **20,000 units a day** for the general methods and **1,500 `search.list` calls a day**. That is
the 10,000-learner plan with headroom (section 5).

**What you do:** fill in the placeholders, record a 90-second screencast, take the screenshots and submit. The form
asks about every one of Google's policies, and it ends with a truthfulness attestation. Okiri has three problems
an auditor is likely to reject, so **fix them before you submit** (section 6.2):

1. Its subtitles are YouTube caption text fetched by a third-party scraper (Supadata).
2. It draws its subtitles and controls on top of the YouTube player, and blocks taps from reaching it.
3. It identifies itself to the player as `youtube.com` with a fake Safari user agent.

Submitting with these in place is the most likely way to get a rejection.

---

## 2. What changed at Google in 2026 (and why Okiri's numbers change)

- **Two quota buckets (1 June 2026).** `search.list` and `videos.insert` now each have their own allowance.
  Every other method shares the old 10,000-unit pool. The default is "100 `search.list` calls, 100 `videos.insert`
  calls, and 10,000 units per day". The quota-cost page lists `search.list` as "100 quota per day. Each call costs
  1 quota." Sources: getting-started, determine_quota_cost, and API revision history, 1 June 2026.
- **The form is new.** It now has seven sections, required screenshot evidence for each project, a separate
  per-day field for `search.list`, and attestations, including consent to "automated/LLM-based" review.
- **New optional extension for derived metrics.** It lets audited "analytics use cases" keep public statistics for
  36 months (policy added 4 May 2026, in force 1 June 2026). **Okiri should not apply for it:** Okiri ranks with
  its own learners' events, not YouTube statistics.
- **Okiri's code still uses the old model.** `_shared/quota.ts` and `config.ts` (`quota.searchCost: 100`) charge 100
  units of the 10,000 for each search, and never enforce the 100-call search limit. In the new model a search
  costs nothing from the 10,000. It counts against a separate limit of 100 a day. Section 6.2, item 11 covers the
  fix.
- **Live usage, 8 December 2026,** from `quota_ledger` and `ingest_runs` in the live project, converted to the new
  model:
  - The first ingest run made 4 searches, read 9 charts and made 4 detail calls. That is 4 search calls plus 20
    units (420 "units" in the old accounting).
  - The daily channel poll checked 71 channels with 69 detail calls (140 units) and stored 3,156 videos.
  - The region backfill used 20 units for 1,000 videos.
  - Day total: **6 `search.list` calls and 183 units**.
  - The pool holds **3,870 videos** from 71 approved channels (12 pending), with 6 active query-bank queries.

---

## 3. Step-by-step submission

### 3.1 Have these ready (allow about two hours once the fixes are done)

| Item | Where to get it |
|---|---|
| **Google Cloud project number** (digits only, not the project ID) | Google Cloud Console, then pick the project that holds the server key in the `YOUTUBE_API_KEY` secret. The number is on the dashboard's "Project info" / Welcome card. |
| Check that this **one project** is Okiri's only YouTube project | Console, then APIs & Services, then Enabled APIs: YouTube Data API v3 is on in this project only. Do **not** create a second project for the backend (Developer Policies III.D.1.c: "exactly one (1) API Project" per API client). |
| Current usage screenshot (optional, it helps) | Console, then IAM & Admin, then Quotas, filtered to "YouTube Data API v3". |
| **Live privacy policy URL** (https) | Publish `docs/legal/privacy-policy-draft.md` after legal review and fill its [BRACKETS]. Today `Tuning.legalPrivacyPolicyURL` points at `https://okiri.app/privacy`, which is a placeholder. |
| **Live terms URL** | The same, from `docs/legal/terms-draft.md`. |
| **Homepage** (https) | A simple page at your domain that shows the Okiri name, a "Privacy Policy" link, and YouTube branding, such as the "Developed with YouTube" logo from the Branding Guidelines, linking to YouTube. The form requires a screenshot of exactly this. |
| App Store link, or a public TestFlight link | App Store Connect. |
| Company legal name, address, contact name and email | Only you have these. |
| Screencast link | Record it (section 4) and upload it to YouTube as **Unlisted**, or to Drive with "anyone with the link". |
| Screenshots, **at least 1280×720, sharp, descriptive file names** | iPhone screenshots are large enough. List in 3.2. |
| A reviewer account with Okiri Plus unlocked (optional but recommended) | A TestFlight/App Store promo or a server-side entitlement for one email. The form asks for "FULL access … including premium". |

### 3.2 Files to prepare (JPEG/PNG; PDF where noted)

1. `privacy-policy-youtube-section.png`: the live privacy policy, scrolled to "YouTube" (uses YouTube API Services,
   links to Google's Privacy Policy and to `security.google.com/settings/security/permissions`, contact,
   deletion). Take several screenshots if needed. The form allows **one file under 10 MB per upload**, so stitch them
   into one tall PNG or one PDF if the field accepts PDF.
2. `homepage-privacy-link-youtube-branding.png`: your homepage with the privacy link and the YouTube logo visible,
   **with the browser address bar showing**.
3. `terms-of-service.pdf`: the live terms page printed to PDF.
4. `player-embed-feed-short.png`, `player-embed-clip.png` and `player-embed-watch.png`: the YouTube player in the
   app, with nothing on top of it. Combine them into one image if the field takes only one.
5. `architecture-diagram.pdf`: export section 5.4 of this document, or redraw it.
6. `user-flow.pdf`: launch, then agreement line, then feed, then a video, then "Watch on YouTube", then Settings,
   Legal and Delete account.
7. Optional: `compliance-summary.pdf`, an export of section 6.1 of this document.

### 3.3 Submit

1. Sign in to the Google account that owns the Cloud project.
2. Open the form: https://support.google.com/youtube/contact/yt_api_form
3. Fill it in with the answers in section 4. Fields with `*` are required, and Google says incomplete forms cause
   delays.
4. Read and tick the seven attestations in Section 7, then press **Submit**.
5. On the confirmation screen press **Download submission** and keep the file.
6. **Open the confirmation email and click the verification link.** The page says to do this "to avoid delays".
7. Answer Google's follow-up emails quickly, in the same thread, with screenshots of any fix they ask for.

### 3.4 How long it takes

Google gives no timeline. The audit guide says only that someone from the API Services team will contact you "as
soon as possible". Developers' reports, as summarised by third-party blogs (not official), range from a few weeks
to several months, and some grants are smaller than requested. **Plan for 4–8 weeks, with at least one round of
questions.** Approved quota may only be used for the use case you describe (III.D.3), and Google runs periodic
re-audits. The attestations also commit you to tell YouTube in writing before your use case changes. That is why
the answers below already describe the coming languages and source pages.

### 3.5 After approval

- Set the new limits as Supabase secrets, with no redeploy: `YOUTUBE_DAILY_QUOTA` (general units) and the new
  search-calls override from item 11 of section 6.2.
- Raise `YOUTUBE_USER_SEARCH_RESERVE` and the search caps to match.
- Record the grant and its date in `docs/backend-clip-pool.md`.

---

## 4. Every form field, with the answer to paste

`[[...]]` marks a placeholder only you can fill. Text in quotes after "Paste:" goes into the field as is.

### Section 1: Request type
- **Request type:** "Complete a compliance audit to request for additional quota".

### Section 2: Organization and contact information
| Field | Answer |
|---|---|
| Applying as | Organization (if you have a company), otherwise Individual: [[choose]] |
| Your Full Legal Name | [[YOUR FULL LEGAL NAME]] |
| Your Organization's Legal Name | [[COMPANY LEGAL NAME]] (individuals: `self`) |
| Parent Company Name | [[PARENT COMPANY or leave empty / `self`]] |
| Organization's Primary Website | [[https://okiri.app]] (must start with https://) |
| Country / Street / City / State / Postal code | [[LEGAL ADDRESS]] |
| Category | **Education and E-Learning** |
| Organization Size / Type | **Startup (fewer than 10 employees)**, or Independent Developer/Sole Proprietor: [[choose]] |
| Primary Contact name and email | [[NAME]], [[CONTACT EMAIL]] |
| Primary Technical Contact | Tick "Same as Primary Contact", or [[NAME, EMAIL]] |
| Primary Business Contact | Tick "Same as Primary Contact", or [[NAME, EMAIL]] |

### Section 3: Business model and Google contacts

**Describe your organization's work as it relates to YouTube** (100–5,000 characters). Paste:

> Okiri is an iOS app for learning languages through real videos, starting with French. Learners scroll a feed of
> short videos and short moments from longer videos by native-speaker creators. Every video plays in YouTube's
> official embedded player (IFrame Player API in an iOS WKWebView), at its normal size, with YouTube's branding and
> links intact. Okiri adds the learning layer around the player, never on top of it: subtitles shown below the
> player, tap a word for its meaning, save words, short quizzes and speaking practice. A learner can open any video
> on YouTube with one tap from the card.
>
> How we use YouTube API Services: our server (not the app) uses the YouTube Data API v3 with one API key to find
> suitable videos and keep their details current. We use only read methods: search.list, videos.list (including
> the mostPopular chart for the learner's country), playlistItems.list (the uploads of channels we have reviewed)
> and channels.list. Every video must be public, embeddable, not age-restricted and not made for kids before it is
> shown. Searches always use safeSearch=strict. Channels are reviewed by a person before their videos are used
> widely. We store only the metadata needed to show a video (id, title, channel, thumbnail URL, duration, language,
> status). It is re-fetched within 27 days and deleted at 30 days if it cannot be refreshed, or at once if a video
> becomes private, deleted, non-embeddable or age-restricted. We never download, cache or re-host video or audio.
> We do not use OAuth and never access anyone's YouTube account.
>
> Value to YouTube and its creators: Okiri sends learners to creators' real videos, played in YouTube's player
> with YouTube's ads and attribution, and links every video back to YouTube. It does not replace YouTube. It adds a
> learning tool that YouTube does not offer. Watching every video in Okiri is free and never requires anything
> other than pressing play. The optional paid subscription (Okiri Plus) covers only Okiri's own learning tools:
> word meanings beyond a free allowance, lessons, AI conversation practice and reviews. It never gates, interrupts
> or covers a video.

Then add **one** of these two paragraphs, matching what is true on the day you submit (section 6.2, item 1):

- **Option A (recommended: after pausing the third-party transcript source).** Paste:
  > Subtitles: for YouTube videos, Okiri shows YouTube's own captions inside the YouTube player
  > (cc_load_policy / cc_lang_pref). Okiri's own interactive subtitles are shown only for content whose text we are
  > entitled to use: Okiri's own videos, licensed material, and creators who have opted in [[if built: and
  > authorized us through OAuth to download their caption tracks with captions.download]].
- **Option B (if you keep Supadata after legal advice; expect questions or rejection).** Paste:
  > Subtitles: Okiri currently obtains the text of a video's existing caption track from a third-party transcript
  > service (Supadata) and shows it as "Okiri subtitles" below the player. The text is stored for at most 30 days
  > and deleted with the video's record. We will change this source if YouTube asks us to.

**Who is your target audience?** Tick **General Public**, and **Other: "Adult language learners"**. Tick
**Educators and Educational Institutions** only if you sell to schools.

**How does your API Client monetize?** Tick **Freemium** and **Recurring Subscriptions**. Do **not** tick
advertising. Okiri shows no ads, so the conditional advertising questions do not appear.

**Google representative:** "No Google representative". If the form still marks Representative Name or Email as
required, enter `N/A`.

**How did you first learn about the YouTube Data API?** "Google Developer Documentation".

**Content Owner ID(s)** and **Google Ads Customer ID(s)**: leave empty.

### Section 4: API client overview and access
| Field | Answer |
|---|---|
| API Client Name | `Okiri` |
| Does the name contain "YouTube"? | **No** |
| Primary Access URL | [[App Store link, e.g. https://apps.apple.com/app/id…]], or [[https://okiri.app]] before App Store release |
| Privacy Policy URL | [[https://okiri.app/privacy]] (must be live and public) |
| Terms of Service URL | [[https://okiri.app/terms]] |
| Is your API Client publicly accessible? | **Yes** if it is on the App Store; **No** if TestFlight only (then the screencast link is mandatory) |
| Demo Account Username/Email | [[reviewer email with Plus unlocked]], or leave empty (see instructions below) |
| Demo Account Password | [[password]], or leave empty |
| Login URL | leave empty |
| Acknowledgment | tick |

**Special Instructions for Access.** Paste, editing the brackets:

> Okiri needs no login: install it, choose French, and the feed starts. Every video is free to watch. A new install
> has a 7-day trial with every paid feature open, so the whole app can be reviewed without an account.
> [[Optional: To review on a device with the trial used up, sign in with the demo account above (Profile → Sign
> in), which has Okiri Plus.]] TestFlight / App Store: [[LINK]]. End-to-end screencast (90 s):
> [[UNLISTED VIDEO LINK]].

### Section 5: Use cases and quota (Project #1)

| Field | Answer |
|---|---|
| How many project numbers are you adding? | **1** |
| Google Cloud Project Number | [[PROJECT NUMBER, digits only]] |
| Use Case Category | **Websites & Mobile Apps** (only this one) |
| Sign in with Google (OAuth 2.0)? | **No** (if you build creator opt-in for caption downloads later, that is a change of use case: tell YouTube first) |
| Derived metrics and data storage | **Leave this section empty.** Okiri does not apply for it. |
| Expected API Usage Volume | **10,000 to 100,000 requests per day** (the requested level is about 14,500 calls a day; today it is about 200) |
| Privacy Policy Screenshots | `privacy-policy-youtube-section.png` |
| Homepage Screenshot | `homepage-privacy-link-youtube-branding.png` |
| Terms of Service Documentation | `terms-of-service.pdf` |
| c) Player / Embed Screenshots | `player-embed-*.png` |
| Endpoints | tick **youtube.search.list**, **youtube.videos.list**, **youtube.playlistItems.list**, **youtube.channels.list**. Nothing else. |
| Total quota | **Above Default quota** |
| Total Per Day Quota | **20000** |
| `youtube.search.list` Total Per Day Quota | **1500** |
| `youtube.videos.insert` Total Per Day Quota | **0**, with justification "Okiri never uploads videos." If 0 is refused, leave this at the default/no-change option. |

**Detailed Justification (Total Per Day Quota).** Paste:

> We request 20,000 units/day for videos.list, playlistItems.list and channels.list (1 unit per call of up to 50
> items). All calls are made by our server and are booked in a quota ledger before they are made. Every job has
> its own daily cap and stops at the limit, and 500 units are never spent.
> Plan for the next 12 months (10,000 daily learners, 3 learning languages, about 1,500 reviewed channels per
> language):
> - playlistItems.list ~8,000/day: each reviewed channel's uploads checked once a day (1 call per channel);
>   channels learners follow (at most 720 per language per day); and creator pages, built only when a learner opens
>   them and cached for 24 hours.
> - videos.list ~4,900/day: details for new video ids only, never re-fetched while stored (~250); mostPopular
>   charts, 9 categories × 2 pages × 4 times a day per language (~220); the re-check that keeps every stored video
>   within 30 days (~300); details for learners' live searches (~900); creator pages (~2,250); the app's fallback
>   (~1,000).
> - channels.list ~100/day: new channels found in results, proposed for human review, and their monthly refresh.
> Total about 13,000 units/day. We ask for 20,000 so the 30-day re-check and one-off re-checks (for example region
> restrictions, about 20 units per 1,000 videos) can never crowd out normal work, and to cover growth until our
> next request. Today (closed beta, 8 Dec 2026): 3,870 stored videos, 71 reviewed channels, about 200 units/day.

**Detailed Justification (search.list).** Paste:

> We request 1,500 search.list calls/day (safeSearch=strict, type=video, videoEmbeddable=true, relevanceLanguage
> and regionCode set to the learning language).
> - Topic searches by our server, ~220/day: a reviewed bank of about 1,000 queries per language (topic × level),
>   each re-run every 14 days, about 72 calls a day per language, for 3 languages.
> - Learners' own searches, ~900/day: answered from our stored pool and a shared 72-hour cache first. Only when both
>   have too few results, and only for signed-in learners, do we call search.list (max 10 per learner per day).
>   Estimate: 10,000 daily learners × 30% search × 1.5 searches, with about 20% reaching YouTube.
> - The app's fallback path, ~50/day, used only if our server's pool is unavailable.
> Total about 1,170 calls/day; 1,500 leaves room for growth and new languages. Today: about 6 calls/day. At
> 1,000 learners we expect about 250 calls/day, which is already above the default of 100.

### Section 6: Additional evidence
- Architecture Diagram: `architecture-diagram.pdf`
- User Flow Diagrams: `user-flow.pdf`
- Other Supporting Materials: the screencast link (if the field takes only a file, upload `compliance-summary.pdf`
  with the screencast link on its first line). One file per field, under 10 MB.

### Section 7: Attestations
Read and tick all seven: Terms of Service, Google Privacy Policy, Developer Policies (a duty to notify YouTube of
use-case changes), termination, demo-account waiver, truthfulness, data-usage consent and support recording.
**The truthfulness box is why the must-fix list comes first.**

---

## 5. The quota request and its reasoning

### 5.1 What each method costs (8 December 2026)
| Method | Bucket | Cost | Okiri's use |
|---|---|---|---|
| `search.list` | its own; default **100 calls/day** | 1 per call (any `maxResults` up to 50) | query-bank searches (`ingest` step 3), learners' live searches (`search`), the app fallback (`youtube-proxy`, endpoint `search`) |
| `videos.list` | general; default **10,000 units/day** | 1 per call, up to 50 ids | charts (`chart=mostPopular`), details for new ids, refresh, live-search details, proxy |
| `playlistItems.list` | general | 1 per call, up to 50 items | channel uploads (`ingest` step 2); planned source pages |
| `channels.list` | general | 1 per call, up to 50 ids | channel discovery (`ingest` step 6) and channel refresh (`refresh` step 4) |

Code references: `backend/supabase/functions/_shared/youtube.ts` (`chartPage`, `videosByIds`, `channelsByIds`,
`playlistVideoIds`, `searchVideoIds`), `ingest/index.ts`, `refresh/index.ts`, `search/index.ts`,
`_shared/proxy.ts` (`handleYouTube`), `_shared/config.ts` (`quota`, `ingest`, `refresh`, `search`,
`proxy.youtube`, `follows.maxFollowedChannelsPerRun = 30`).

### 5.2 Assumptions (change them and the table follows)
- **Per language, from `config.ts`:**
  - charts: 9 categories × up to 2 pages × every 6 h = **≤72 units**;
  - approved channels: polled every 24 h (**1 unit each**);
  - followed channels outside the pool: **≤30 per hourly run** (≤720 a day);
  - discovery: **≤1 call per run**;
  - query bank: ~1,000 queries every 14 days (**~72 searches**), each returning up to 50 ids, of which about 60%
    are new;
  - details for new ids: 1 unit per 50.
- **Refresh:** pool ÷ 50 ÷ 27 days, plus channels the same way, plus a margin for one-off re-checks.
- **Learners' live search:** 30% of daily learners search, 1.5 searches each. The pool and the 72-hour cache answer
  1/3 at launch, 80% at 10k and 90% at 100k as the pool grows. Capped at 10 per learner a day.
- **Source pages** (wave 5, planned, not built): built on demand, cached 24 h. About 3 units per distinct page per
  day (the latest 50 uploads plus their details, plus one more page on scroll). **Build "Popular" from those
  pages' `videos.list` statistics, not from `search.list?order=viewCount`.** The latter would spend a search call
  per page.
- **App fallback / Watch screen** (`youtube-proxy`): bounded by `proxyKindCapUnits = 2,000` and per-user limits.
- **Languages:** 1 at 1k learners, 3 at 10k, 10 at 100k.
- **Channels per language:** 1,000, 1,500 and 2,000.
- **Pool size:** 20k, 50k and 100k videos per language.

### 5.3 Daily need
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
| Source pages (planned) | 750 | 4,500 | 18,000 |
| **General units / day** | **≈ 2,600** | **≈ 13,000** | **≈ 55,000** |
| Query-bank searches | 72 | 216 | 720 |
| Learners' live searches | 150 | 900 | 4,500 |
| App fallback searches | 20 | 50 | 100 |
| **`search.list` calls / day** | **≈ 250** | **≈ 1,200** | **≈ 5,300** |
| Old-style equivalent (search = 100 units) | ≈ 27,000 | ≈ 130,000 | ≈ 590,000 |

**What this means:**
- **At 1,000 learners** the general bucket fits the free 10,000, but searches (~250) are already **2.5× the
  default 100**.
- **At 10,000 learners** both buckets are over the default.
- **At 100,000 learners** the biggest costs are channel polls and source pages. Both can be halved without harm:
  poll quiet channels every 48 h (`channelPollIntervalHours`) and cache source pages longer.

### 5.4 Recommendation
- **Ask for 20,000 units/day (general) and 1,500 `search.list` calls/day.** That is the 10,000-learner plan plus
  about 50% headroom on units and 25% on searches.
- **Smaller fallback ask,** if the reviewer pushes back: keep 10,000 units and ask for **400 search calls/day**.
  That covers launch, with 1,000–2,000 learners and one language.
- **Next step:** re-apply through the Audited Developer Requests form
  (https://support.google.com/youtube/contact/yt_api_audited_developer_requests_form) when daily learners pass
  about 30,000. For a year after an audit, increases go through that form.

**Architecture (for the diagram upload):**
```
 iPhone app (Okiri)                        Okiri server (Supabase Edge Functions)          YouTube
 ┌─────────────────────────┐   feed/search  ┌──────────────────────────────────────┐  Data API v3 (1 key,
 │ YouTube IFrame player   │ ─────────────► │ feed, search  (reads the stored pool) │  1 Cloud project)
 │ (WKWebView, Referer =   │                │ ingest  hourly: charts, channel       │ ───────────────────►
 │  https://<bundle id>)   │                │         uploads, query-bank searches  │  search.list
 │ Okiri subtitles, word   │                │ refresh daily: re-fetch at 27 days,   │  videos.list
 │ taps, quiz BELOW player │                │         delete at 30 days / if gone   │  playlistItems.list
 │ "Watch on YouTube" link │   fallback     │ youtube-proxy (signed-in, allow-list, │  channels.list
 └───────────┬─────────────┘ ─────────────► │         per-user limits)              │
             │ video stream                 │ quota_ledger: every call booked first │
             └──────────────► YouTube player (youtube.com), never through Okiri     └──────────────────
```

---

## 6. Compliance check

✅ compliant · ⚠️ needs a change · ❓ unknown or a judgement call. Policy references:
- **DP** = Developer Policies (updated 6 Nov 2026);
- **RMF** = Required Minimum Functionality (updated 3 Dec 2026);
- **Guide** = Complying with Developer Policies (updated 14 Sep 2026);
- **BG** = Branding Guidelines.

### 6.1 Checklist

**Stored data**
| # | Policy | Okiri | Status |
|---|---|---|---|
| 1 | DP III.E.4.c/d: delete or refresh stored API data within 30 days | `refresh` re-fetches video metadata older than 27 days, deletes anything not refreshed by day 30, and deletes videos that went private, deleted, non-embeddable, age-restricted or made for kids (`refresh/index.ts` steps 1–3; `config.ts` `refresh.metadataMaxAgeDays: 27`, `metadataHardLimitDays: 30`) | ✅ |
| 2 | DP III.E.4.b: no non-authorized statistics kept over 30 days | `view_count` and `subscriber_count` are rewritten with the metadata (`refreshColumns`, `channelRow`) | ✅ |
| 3 | Same, for channels | Pending and approved channels are refreshed every 27 days. **Owner-rejected channels keep their title, description and counts indefinitely**: step 4 selects only `pending` and `approved` | ⚠️ |
| 4 | Same, for other tables | `rejected_videos` purged at 27 days ✅; `search_cache` 72 h, then deleted a day later ✅ (`0005_clip_pool_schedules.sql`). `user_follows.label` keeps a channel's display name until unfollow (`0018_follows.sql`) ⚠️ (low) | ⚠️ |
| 5 | DP III.E.2: no scores built from YouTube statistics | Feed ranking uses Okiri's own learner events, not `view_count` (no use outside storage) | ✅ |
| 6 | DP III.E.6 (no "scraped YouTube data or content") and III.I (no "technology other than YouTube API Services to access or retrieve API Data, including … any portion of any YouTube audiovisual content") | **Caption text comes from Supadata**, which reads YouTube's caption tracks outside the API (`_shared/proxy.ts` `handleTranscript`, `enrich`, the `captions` function and table `video_captions` from migration 0025, live since 8 Dec; 0 rows today) | ⚠️ **high** |
| 7 | DP III.E.1: no caching of YouTube content | Caption text stored in `video_captions`; a stale row may be served until 30 days after `expires_at` (`prune_video_captions`) | ⚠️ (goes with #6) |
| 8 | DP III.E.1 / III.I.7: no downloading, separating or modifying audio/video | Nothing is downloaded; all playback streams in YouTube's player | ✅ |

**The player**
| # | Policy | Okiri | Status |
|---|---|---|---|
| 9 | RMF "API Client Identity": Referer = `https://<app bundle ID>` (WKWebView: `loadHTMLString(baseURL:)` or a `Referer` header); DP III.D.1: don't misrepresent identity | Embed URL sends `origin=https://www.youtube.com`, no Referer, and a spoofed Safari user agent (`ios/Okiri/Views/YouTubeEmbedView.swift`, `setupWebView`, `embedURL`). Bundle ID is still `app.rork.apgxcsnbqfp5hbx27xamf` (`project.pbxproj`) | ⚠️ **high** |
| 10 | RMF "must not make changes to the YouTube player that are not explicitly described by the API documentation"; DP III.I "modify, build upon … any portion … of a YouTube player" | Loads `youtube.com/embed` as the top-level page and drives YouTube's internal `#movie_player` element by injected JS (`bridgeJS`, `evaluate`), not the IFrame Player API (`YT.Player`) | ⚠️ **high** |
| 11 | RMF "must not display overlays, frames, or other visual elements in front of any part of a YouTube embedded player" | **Shorts:** full-bleed player with scrims, the like/save/more rail, subtitles, source pill, "Say it", heart burst and pause glyph on top (`FeedCards.swift` `FeedCardPage.body`, `scrims`, `chrome`, `FeedShortCard`). **Clips:** a progress bar overlaid on the player's bottom edge and rounded-corner clipping (`FeedClipCard.player`). **Watch fullscreen:** floating subtitle and Okiri's controls over the video (`WatchPlayerView.swift` ~L192–230, ~L707–730). The Guide allows play/pause/mute/fullscreen overlays "so long as they do not conflict with the YouTube player UI elements", but RMF is stricter | ⚠️ **high** |
| 12 | DP III.I: don't "remove, obscure, alter, or disable any links that appear in YouTube players"; don't block ads; RMF: no touch events on the player that act for the user | `.allowsHitTesting(false)` on every feed embed, with Okiri's tap and double-tap gestures over it: learners can't tap YouTube's logo, title links or ads (`FeedShortCard`, `FeedClipCard`, `FeedTapTargets`) | ⚠️ **high** |
| 13 | Guide: don't block standard player features (e.g. the settings wheel); captions are part of the standard experience | `controls=0`, `fs=0`, `disablekb=1`, `cc_load_policy=0`. All are documented parameters, but with #12 the learner has no way to reach YouTube's own controls or captions | ❓ (fine once #11–12 are fixed; use `controls=1` in the full Watch player) |
| 14 | Player parameters: `modestbranding` is "deprecated and has no effect" | Still sent | ✅ (cleanup: remove) |
| 15 | Playing a segment | Policies have no rule against `start`/`end` (documented parameters) or `seekTo`. Okiri opens at `start` and loops a 20–60 s window with `seekTo` (`hold(within:)`, `FeedPlayerPolicy`), and always offers "Full episode" plus the YouTube link. Looping Shorts by seeking just before the end hides YouTube's end screen (Guide: don't block related-video links after a video completes) | ❓: use the documented `end` playerVar for clips and `loop=1&playlist=<id>` for Shorts |
| 16 | RMF: viewport at least 200×200 | Shorts are full-bleed ✅. Clip card at 16:9, full width minus 2×16 pt, is **193 pt tall on 375-pt-wide iPhones** (SE, mini) (`FeedClipCard`, `Space.lg = 16`) | ⚠️ |
| 17 | RMF autoplay: only when more than half the player is visible; one autoplaying player per screen | The next card is preloaded with `autoplay=0`; only the current card plays; players pause when off-card or the app is inactive (`FeedPlayerDriver`, `FeedView.screenActive`) ✅. "More than half visible" when play starts is not tested | ❓ (add a test) |
| 18 | DP III.I: no background play | No background audio mode; the feed pauses on `scenePhase` | ✅ |
| 19 | DP III.E.4.j: Made for Kids | Excluded at ingest, in live search and at refresh (`_shared/youtube.ts` `admit()`, `stillAllowed()`). **The app's own fallback path does not check `madeForKids`** (`ios/Okiri/Services/YouTubeService.swift` `safeVideos`, used by `FeedSourceService.fetch` and `WatchView`) | ⚠️ |
| 20 | Age restriction, embeddable, public, safeSearch | All enforced (`admit()`, `searchParams`) | ✅ |

**Branding, attribution, links**
| # | Policy | Okiri | Status |
|---|---|---|---|
| 21 | DP III.F.2 + BG: make clear YouTube is the source, with YouTube Brand Features; logos link back to YouTube | Each video card shows "Channel · YouTube" as text (`FeedSourcePill`, `FeedChromeRules.sourceLine`). The YouTube link is in the details sheet, one tap further ("Open original", `FeedSheets.swift` ~L135), and opens the YouTube app when installed. No YouTube logo | ⚠️ (add a YouTube logo or "Watch on YouTube" on the card, linking to the video) |
| 22 | DP III.F.2: content not from YouTube must not look like it comes from YouTube | Okiri's subtitles sit on the video, where YouTube's captions would be | ⚠️ (label them "Okiri subtitles" once they are below the player) |
| 23 | BG: no "YouTube" in the app name | "Okiri" | ✅ |

**Privacy, users and business**
| # | Policy | Okiri | Status |
|---|---|---|---|
| 24 | DP III.A.1–2: agree to the privacy policy before use; say the app uses YouTube API Services; link YouTube ToS, Google Privacy Policy and Google security settings | The agreement line on the first screens names YouTube API Services with both links (`LegalLinks.agreementMarkdown`, `LegalAgreementFooter` in `WelcomeView`/`LanguagePickView`); Settings → Privacy and legal (`PrivacyLegalView`); the draft policy's YouTube section has all the links (`docs/legal/privacy-policy-draft.md`) | ✅ (content) |
| 25 | The privacy policy must be public and always reachable | **Not published**: `https://okiri.app/privacy` and `/terms` are placeholders (`Tuning.swift` L2154–2155), and the draft still has [BRACKETS] | ⚠️ **blocker** |
| 26 | DP III.E.4.i: autoplay shares playback data on load | Not mentioned in the draft policy | ⚠️ (one sentence) |
| 27 | DP III.E.4.g: a way to delete user data within 7 days, stating it does not affect data on YouTube | In-app "Delete account" / guests' "Delete my data", server-side within 7 days (`functions/delete-account`, `delete-install-data`, `Services/AccountDeletion.swift`). Okiri holds no YouTube user data (no OAuth), but the copy does not say YouTube is unaffected | ✅ (add one line) |
| 28 | DP III.F.3 / III.G: never charge for or gate watching; nothing YouTube offers free is charged | Feed and videos are free forever; the paywall never covers or pauses a video; captions are free (`docs/monetization-spec.md`, `Models/Entitlement.swift`) | ✅ |
| 29 | DP III.D.1.c: exactly one API project per API client; Guide: "no sharding" | One key today. But `docs/backend-clip-pool.md` (open question 2, secrets table) recommends a **second** Cloud project for the backend key | ⚠️ (don't; edit the doc) |
| 30 | DP III.I: don't "offer an API service" giving others access to YouTube data | `youtube-proxy` serves only Okiri's app: signed-in users, allow-listed endpoints and parts, per-user limits (`_shared/proxy.ts` `handleYouTube`). It puts the key in the URL query, while `youtube.ts` uses a header | ✅ (cleanup: use the header) |
| 31 | DP III.I: not a substitute for YouTube; independent value | A language-learning layer; links back to YouTube | ✅ (argued in the form) |
| 32 | DP III.D.3 and form: quota used as stated; ledger matches limits | The code models search as 100 units of one bucket. It does not enforce the 100-call search bucket. A search-bucket `quotaExceeded` makes `ingest` stop the whole run, including channel polls and details (`ingest/index.ts`, `_shared/quota.ts`) | ⚠️ (engineering) |

### 6.2 Must fix before submitting (priority order)

1. **Captions source (#6, #7).** This is an owner decision with legal advice. The policy text is explicit: no
   scraped YouTube content, and no non-API technology to retrieve any portion of YouTube content.
   **Recommended:**
   - Pause Supadata for YouTube videos (enrich, `transcript-proxy`, `captions`), purge `video_captions`, and show
     YouTube's own captions inside the player (`cc_load_policy=1&cc_lang_pref=<lang>`) for those videos.
   - Keep Okiri's tap-to-learn subtitles for content Okiri has rights to: Okiri originals, licensed material, and
     later creators who opt in. Opted-in creators authorize `captions.download` (200 units per track; needs OAuth,
     so tell YouTube first).
   - A speech recogniser run on YouTube audio is **not** a way out: it needs the audio, which III.E.1 and III.I.7
     forbid.
   - If you keep Supadata anyway, use **Option B** in the form. Do not leave it out.
2. **Rebuild the player host (#9, #10).**
   - Finalise the bundle ID (Owner decision 2).
   - Load a small local HTML page with the IFrame Player API, using `loadHTMLString(html, baseURL:
     "https://<bundle id>")`, so the Referer is the bundle ID. Set `origin` to the same value.
   - Drive it only through documented `YT.Player` calls: `playVideo`, `pauseVideo`, `seekTo`, `setPlaybackRate`,
     `getCurrentTime`, `onStateChange`.
   - Remove `customUserAgent`.
   - Test a Short, a clip and a music video on a device. Watch for errors 152/153; the procedure is in
     `docs/app-store-submission-kit.md`, "Y3".
3. **Nothing in front of the player (#11).**
   - Give every video card a player rectangle that nothing overlaps.
   - Put Okiri's subtitles, rail, pills, "Say it", progress line, heart and pause glyph in bands above and below it.
     For a Short, size the 9:16 player to the space between the top bar and the subtitle band; the side margins
     this leaves can hold the rail.
   - Drop the rounded-corner clip on the player.
   - In the full Watch player, show the transcript below the video in fullscreen too, and use YouTube's controls.
4. **Let touches reach the player (#12, #13).**
   - Remove `.allowsHitTesting(false)`.
   - Move double-tap-to-like and tap-to-pause outside the player rectangle, or use a pause button.
   - Taps on the video then reach YouTube (its links, ads and logo).
5. **Publish the privacy policy and terms (#25, #26)** on a live https site, with the autoplay sentence added.
   Build the homepage with the privacy link and YouTube branding. Update `Tuning.legalPrivacyPolicyURL` and
   `legalTermsURL` if they change.
6. **Clip player at least 200 pt tall (#16):** use smaller side padding, or a `minHeight: 200` on 375-pt-wide
   screens.
7. **Visible YouTube attribution (#21, #22):** a YouTube logo or "Watch on YouTube" on each video card, linking to
   the video, at the Branding Guidelines' minimum size; label Okiri's text "Okiri subtitles".
8. **Stored-data gaps (#3, #4):** in `refresh`, clear the YouTube fields (title, description, counts) of rejected
   channels older than 27 days, keeping the id and the owner's decision. Refresh or blank `user_follows.label` on
   the same cycle.
9. **Made for Kids on the app's fallback path (#19):** check `status.madeForKids` in `YouTubeService.safeVideos`, or
   retire the direct path now that the pool is live.
10. **One Google Cloud project (#29):** confirm it in the Console, and remove the "separate project" advice from
    `docs/backend-clip-pool.md`.
11. **Quota accounting for two buckets (#32):**
    - Add `quota.searchCallsPerDay` (default 100, with a secret override), with its own reservation in
      `try_reserve_youtube_units` and its own ledger kind.
    - Set the 10,000-unit cost of a search to 0.
    - Split the search allowance between ingest, learners and the proxy (e.g. 60/30/10 on the default).
    - Make `ingest` skip only the search step when the search bucket is exhausted.
    - Update the tests in `quota_test`.
12. **Small fixes:**
    - remove `modestbranding`;
    - use documented `end` / `loop` playerVars (#15);
    - add a test that playback starts only when more than half the player is visible (#17);
    - add "This doesn't affect anything on YouTube" to the delete copy (#27);
    - send the key as a header in `youtube-proxy` (#30).

Items 1–5 decide the audit. Items 6–11 are quick and remove easy reasons for follow-up questions.

---

## 7. Screencast script (about 90 seconds)

Record on a real iPhone (Control Centre, then Screen Recording), portrait, with sound off or a voice-over. Use the
**fixed** build. Show the steps in this order and hold each screen for a moment so the reviewer can read it.

| Time | Show | Say or caption |
|---|---|---|
| 0–8 s | Fresh install opens; the first screen's agreement line | "Okiri uses YouTube API Services. Before using it, learners agree to our Terms and Privacy Policy, with links to YouTube's Terms and Google's Privacy Policy." Tap each link briefly. |
| 8–25 s | Choose French; the feed starts; a Short plays | "Every video plays in YouTube's official embedded player. Nothing is drawn over it: YouTube's logo and controls stay visible." Tap the video itself to show YouTube's own controls appear. |
| 25–40 s | Subtitles below the player; tap a word, see the meaning card | "Okiri's learning tools sit outside the player: subtitles below it, tap a word for its meaning." |
| 40–52 s | Tap "Watch on YouTube" on the card; the YouTube app opens on that video; come back | "Every video links back to YouTube with one tap." |
| 52–65 s | Swipe to a clip card: the moment plays; tap "Full episode" | "For long videos we play a short moment using the player's start and end settings, and always offer the whole video." |
| 65–75 s | Search "recette crêpes": YouTube results with attribution | "Learner search: results come from our stored pool first, then YouTube search with SafeSearch strict." |
| 75–85 s | Profile, then Settings, then Privacy and legal: YouTube ToS, Google Privacy Policy, Privacy Policy | "Legal links are always two taps away." |
| 85–95 s | Profile, then Account, then Delete account sheet (don't confirm) | "Learners can delete their data in the app; it is removed from our servers within 7 days." |
| 95–100 s | The paywall shown from a paid tool, never over a video | "Watching is always free. The subscription covers only Okiri's own learning tools." |

Upload it as **Unlisted**, check the link works while signed out, and paste the link in Section 4 (special
instructions) and Section 6.

---

## 8. If Google says no, or grants less

- **Read the email closely.** Reviewers usually name the policy sections. Fix exactly those, then **reply in the
  same thread** with before and after screenshots, or a new screencast link.
- **Partial grant:** accept it and set the secrets to the granted numbers. Put the cheaper settings in place:
  - `channelPollIntervalHours` 48;
  - fewer query-bank searches (`maxSearchesPerRun`, `queryRefreshDays` 21–28);
  - a lower `USER_SEARCH_DAILY_CAP`;
  - a smaller proxy search share.

  Then ask again through the **Audited Developer Requests form**
  (https://support.google.com/youtube/contact/yt_api_audited_developer_requests_form) with real usage
  screenshots.
- **Formal disagreement:** use the **Appeals form** (https://support.google.com/youtube/contact/yt_api_appeals).
  Explain the fix, not why the rule should not apply.
- **Rejected over captions:** move to Option A (section 4, Section 3), which is the compliant route, and re-apply
  with the screencast showing YouTube's captions in the player.
- **Never** create a second Cloud project or a second key to get more quota. III.D.1 allows one project per client,
  and the Guide forbids sharding. That is a reason to cut access altogether.
- **While waiting, or at the default quota:**
  - the general bucket (10,000) is enough for launch;
  - keep searches within 100 a day (after item 11: about 60 for the query bank, 30 for learners and 10 for the
    fallback);
  - let the pool and the 72-hour cache answer most learner searches; the `search` function already reports
    `status: "quota"` honestly.

---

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
- Review times: no official figure. Unofficial summaries: https://www.zeotra.com/blog/youtube-api-quota-extension
  and https://www.outstand.so/blog/youtube-api-pricing-quota

This document is not legal advice. Have a lawyer review the captions question (6.2, item 1) and the privacy policy
before you submit.
