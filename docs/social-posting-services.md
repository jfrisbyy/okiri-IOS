# Social posting services for Okiri's per-language accounts

Research date: 8 December 2026. Scope: one TikTok account and one Instagram account per target language (6 accounts now, 20 later, then about 70), 1–3 posts a day per account, posted by the automated pipeline over an API. YouTube Shorts may come later.

**Markers.** [V] = read on a primary page today (vendor pricing page, vendor API docs or platform developer docs); the URL is given. [V*] = seen in a search-engine excerpt of the primary page, not read in full. [I] = inferred or calculated by me.

---

## 1. Summary

- **Going direct does not work for TikTok.** TikTok's Content Sharing Guidelines list "A utility tool to help upload contents to the account(s) you or your team manages" as **not acceptable** for the Direct Post API. Apps that have not passed the audit post **private only**, and only **5 users per 24 h** can post through them. [V] https://developers.tiktok.com/doc/content-sharing-guidelines. An in-house Okiri app is the exact case TikTok rejects, so Okiri needs a third-party service whose TikTok app has already passed the audit. [I]
- **Recommendation now (6–10 accounts): Upload-Post.** It costs $24/mo ($16/mo billed yearly) for 5 profiles, and one profile holds one language's TikTok and Instagram. It also has:
  - its own approved TikTok app;
  - the TikTok `is_aigc` and branded-content flags, and the Instagram `is_ai_generated` flag;
  - TikTok photo carousels;
  - signed webhooks and idempotency keys;
  - per-post analytics, including TikTok;
  - white-label connect links.
- **Fallback: Zernio (formerly Late).** It bills per account: $24/mo for 6 accounts, $78 for 20 and $228 for 70. Its docs show no TikTok AI-content flag.
- **At 70 accounts: still Upload-Post**, at about **$85/mo**: Professional ($50) plus a 15-profile add-on ($35), giving 40 profiles. Advanced costs $147/mo and gives 75 profiles and 5 seats.
  - Keep Zernio wired as a standby adapter; switching to it would cost about $228/mo.
  - Ayrshare is the most established option but costs about $644/mo at this size.
- **Hard limits that apply whichever service is used:**
  - TikTok: about **15 posts per day per creator account**, counted across all API clients [V]; 6 API requests per minute per user token [V].
  - Instagram: **100 API-published posts per rolling 24 h**. Meta's own page also says 50 in its carousel section, so plan for 50 [V].
  - At 1–3 posts per day, neither limit binds. [I]

---

## 2. Comparison table

Monthly prices are in USD at monthly billing unless noted. "Profile" means each vendor's own billing unit.

| Service | Billing unit | (a) 6 accts | (b) 20 accts | (c) 70 accts | TikTok video / photo carousel | IG Reels / carousel | TikTok AI + branded flags | Webhooks / status | Analytics API | TikTok app audited |
|---|---|---|---|---|---|---|---|---|---|---|
| **Upload-Post** | Profile: one "user" holding one connection per platform [V/I] | **$24** (Basic, 5 profiles = 10 accts) [I calc] | **$49** (Basic + 10 profiles) or **$50** (Professional, 25 profiles) [I calc] | **$85** (Professional + 15 profiles = 40) or $147 (Advanced, 75) [I calc] | Yes / Yes, up to 35 photos [V] | Yes / Yes (mixed photo and video) [V] | `is_aigc`, `brand_content_toggle`, `brand_organic_toggle` [V] | Signed webhooks (`upload_completed`, reauth or disconnect) + status polling [V] | Profile and per-post metrics, TikTok included [V] | Claims its own approved app; posts public [V*] |
| **Zernio (ex-Late)** | Per connected account; profiles free [V] | **$24** [I calc] | **$78** [V] | **$228** [I calc] | Yes / Yes, 35 [V] | Yes / Yes, 20 [V] | Commercial content yes; **no AI flag documented** [V] | Webhooks `post.published` / `post.failed` etc. [V] | Included; TikTok listed as "Limited" [V] | New links go through the "TikTok for Business app"; video is public only [V] |
| **Ayrshare** | Profile = one brand with any number of networks [V] | **$299** (Launch, 10 profiles; Premium allows only 1) [V/I] | **$299** [I] | **$644** (Business $599 + 5 × $8.99) [I calc] | Yes / Yes, 35 [V] | Yes / Yes (docs say up to 10) [V] | `isAIGenerated` (video), branded, organic [V] | Webhooks (Launch and Business) [V] | Post and account analytics, TikTok and IG [V] | Yes, "audited TikTok app" [V] |
| **Blotato** | Per connected account [V] | **$34** (Solo + 1 extra; Solo allows max 3 TikTok accts per 24 h) [V/I] | **$97** (Team, 50) [V] | **$157** (Team + 20 × $3) or $197 (Agency) [I calc] | Yes / Yes [V] | Reel, story [V]; carousel not confirmed | `isAiGenerated` (required), branded [V*] | Status polling; webhook target exists [V] | `/v2/analytics` incl. TikTok [V] | Yes, "passed the audit" [V] |
| **Buffer** | Per channel [V] | **$30** (Essentials, $5/ch) [V/I] | **≤ $100** (discount above 10 channels, not published) [V/I] | **≤ $350** [I] | Video yes; carousel not documented [I] | Reel / story / post [V]; carousel not documented | `isAiGenerated` field exists [V] | Post `status` Sent/Error; no webhooks documented [V] | Post metrics (reactions, reach, impressions …) [V] | Not stated |
| **Metricool** | Brand = 1 profile per network [V] | **$67** (Advanced needed for the API, up to 15 brands) [V] | **$67** [V] | **$210** (Advanced, up to 50 brands; $159 billed yearly) [V] | Video with privacy option [V]; carousel not confirmed | REEL type [V]; carousel not confirmed | Not documented | Not documented | Yes, but endpoints are found by browser inspection [V] | Not stated |
| **Publer** | Social account [V] | **$42** [I, pricing-page calculator code] | **$126** [I] | **$441** (every 10th account free; 20% off yearly) [I] | Yes / Yes, 35 [V] | Yes / Yes [V] | `ai_generated`, branded [V] | Async job polling; no webhooks found [I] | Post insights, charts [V] | Not stated |
| **Postiz Cloud** | Channel [V] | **$39** (Team, 10 ch) [V] | **$49** (Pro, 30 ch) [V] | **$99** (Ultimate, 100 ch) [V] | Video yes; photo posts exist [V] | `post_type` "post"; reel or carousel not documented [V] | Branded yes; AI flag not in the API docs [V] | Webhooks on all plans [V] | Product analytics; no public API endpoint documented [V] | Not stated for cloud; self-hosting needs **your own** audit [V] |
| **Postiz self-host** | Free (AGPL-3.0) [V] | $0 + server | $0 | $0 | Needs your own TikTok app → private-only until audited [V] | Needs your own Meta app | — | Webhooks [V] | — | No |
| **Direct (TikTok + Meta APIs)** | Free | $0 | $0 | $0 | **Not auditable for Okiri's use case** [V] | Yes, Standard Access, no App Review [V] | `is_aigc`, brand toggles [V]; IG `is_ai_generated` [V] | TikTok status fetch; IG container status | TikTok `user.info.stats`; IG Insights [V] | n/a |

Upload-Post **annual** prices per month: Basic $16, Professional $33, Advanced $118, Business $350 [V]. Note that the cards on its pricing page show the yearly rate as the headline figure. [V]

---

## 3. Service-by-service detail

### 3.1 Upload-Post (recommended)

Pricing [V] https://www.upload-post.com/pricing

| Plan | Monthly | Billed yearly (per month) | Profiles | Seats | Profile add-ons |
|---|---|---|---|---|---|
| Free | $0 | — | 2 | 1 | Free plan **excludes TikTok**; 10 uploads/month |
| Basic | $24 | $16 | 5 | 1 | +5 for $15/mo; +10 for $25/mo |
| Professional | $50 | $33 | 25 | 2 | +15 for $35/mo; +25 for $55/mo |
| Advanced | $147 | $118 | 75 | 5 | +25 for $65/mo; +50 for $115/mo |
| Business | $438 | $350 | 225 | 10 | $1/mo per extra profile |

- Paid plans have unlimited uploads; fair use applies to X only. There is no per-post or API surcharge. [V]
- **What a profile is.** A profile maps to one end user and holds a `social_accounts` object keyed by platform. [V] https://docs.upload-post.com/api/user-profiles.md
  - So one profile carries one TikTok and one Instagram account, i.e. one Okiri language. [I]
- **API.** The main call is `POST https://api.upload-post.com/api/upload`. [V] https://docs.upload-post.com/
  - **Targeting.** The `user` parameter picks the profile, which gives per-account targeting; `platform[]` lists the platforms. [V] https://docs.upload-post.com/api/upload-video.md
  - **TikTok video.** `privacy_level`, `post_mode` (`DIRECT_POST` or `MEDIA_UPLOAD` to drafts), `is_aigc`, `brand_content_toggle`, `brand_organic_toggle`, `disable_comment`, cover options. [V]
  - **TikTok photo carousels.** Up to 35 images, JPG or WebP, ≤ 20 MB each, `auto_add_music`. If `privacy_level` is omitted, Upload-Post sends `PUBLIC_TO_EVERYONE`. [V] https://docs.upload-post.com/api/upload-photo.md
  - **Instagram.** `media_type` `REELS` or `STORIES`, `share_to_feed`, Trial Reels, collaborators, `is_ai_generated`; carousels can mix photos and videos. [V]
  - **Scheduling.** `scheduled_date` (ISO-8601, up to 365 days ahead) plus `timezone`; a queue is also available. [V]
  - **Reliability.** `async_upload`, `GET /api/uploadposts/status?request_id=…`, and an `Idempotency-Key` header against duplicate posts. [V]
- **Webhooks.** Events `upload_completed` (success or failure), `social_account_disconnected`, `social_account_connected` and `social_account_reauth_required`. Deliveries are signed with `X-Upload-Post-Signature`. [V] https://docs.upload-post.com/api/webhooks.md
- **Analytics.**
  - Profile metrics: followers, reach, views, impressions, likes, comments, shares, saves.
  - Per-post metrics, by request ID or by native post ID.
  - TikTok extras: retention by second and new followers from the post.
  - Limits: the live per-post endpoint allows 100 requests per 5 min; a cached bulk endpoint returns up to 200 posts per page.
  - [V] https://docs.upload-post.com/api/get-analytics.md
- **Limits.**
  - Upload size: direct upload up to 4 GB, URL upload up to 20 GB; each platform's own cap still applies.
  - TikTok: MP4, MOV or WebM, 3–600 s, 6 posts per minute and 15 per day per account.
  - [V] https://docs.upload-post.com/api/upload-video.md
- **Onboarding.** `POST /api/uploadposts/users/generate-jwt` returns an `access_url`. [V] https://docs.upload-post.com/api/user-profiles.md
  - The link is valid for 48 h and described as single-use.
  - It is white-label: `logo_image`, `redirect_url`, titles, theme, language.
- **TikTok audit.** Upload-Post says it runs its own approved TikTok app, so users need no app review or audit of their own and posts are public. [V*] https://docs.upload-post.com/guides/post-to-tiktok-api. TikTok publishes no list of audited apps, so this cannot be checked on a TikTok page. [I]
- **Also available:** YouTube Shorts and 10+ other networks, an MCP server and a CLI. [V]

### 3.2 Zernio (Late renamed)

- getlate.dev now returns a 301 to zernio.com, and docs.getlate.dev redirects to docs.zernio.com. [V]
  - The rebrand page says existing `sk_` keys and endpoints keep working and the base URL changes to zernio.com/api/v1. [V*] https://zernio.com/rebrand
  - Its SDKs live in the zernio-dev GitHub organization. [V*]
- **Pricing** [V] https://zernio.com/pricing — billed per connected account per month, in tiers:
  - accounts 1–2: free;
  - accounts 3–10: $6 each;
  - accounts 11–100: $3 each;
  - accounts 101 and up: $1 each.
  - Example totals on the page: 10 accounts = $48, 20 = $78, 100 = $318. By the same tiers, 6 accounts = **$24** and 70 = **$228**. [I calc]
  - Posts and analytics are unlimited and included; profiles are free and unlimited [V] https://docs.zernio.com/multi-tenant
- **Rate limits.** 600 requests/min for 3–2,000 accounts; 25 posts per hour per account. Daily caps: Instagram 100, and TikTok 15 videos plus 15 photo posts on Business-app connections. Over-cap posts are **held, not rejected**. [V] https://docs.zernio.com/guides/rate-limits
- **TikTok.** [V] https://docs.zernio.com/platforms/tiktok and https://docs.zernio.com/platforms/tiktok/posts.md
  - Formats: video (3 s – 10 min, ≤ 4 GB) and photo carousels (≤ 35).
  - Settings: `commercialContentType` (`brand_organic` / `brand_content`), `draft`, cover options.
  - `content_preview_confirmed` and `express_consent_given` are required on every post.
  - **No AI-generated field is documented.**
  - New connections use the "TikTok for Business app": video posts are public only, and drafts are the only non-public route. Drafts are capped at 5 pending per 24 h.
  - Analytics are listed as "Limited".
- **Instagram.** [V] https://docs.zernio.com/platforms/instagram
  - Reels: 300 MB and 15 min.
  - Carousels: 20 items.
  - Account type: Business or Creator; with Instagram Login no Facebook Page is needed.
  - Limit: 100 posts per 24 h.
- **Webhooks.** `post.published`, `post.failed`, `post.partial` and others, plus `account.*` events. [V] https://docs.zernio.com/webhooks
- **Onboarding.** `GET /v1/connect/{platform}?profileId=…` returns an `authUrl`, which expires after 30 min. [V] https://docs.zernio.com/multi-tenant
  - Branding: headless mode, or a branded welcome screen.
  - The platform's own OAuth screen still names Zernio.

### 3.3 Ayrshare

- **Pricing** [V] https://www.ayrshare.com/pricing/
  - Premium: $149/mo for **1 profile**.
  - Launch: $299/mo for up to 10 profiles.
  - Business: $599/mo for 30 profiles; profiles 31–100 then cost $8.99 each/mo ($7.99 billed yearly).
  - Enterprise: from 300 profiles, "roughly $1/profile" at volume.
  - Max Pack add-on: $300/mo.
  - A profile is one brand with any number of networks. Billing follows the peak number of active profiles in the cycle.
  - Per language, that is one profile. [I]
- **Price for Okiri.** 6 or 20 accounts need Launch at **$299**. 70 accounts (35 profiles) cost $599 + 5 × $8.99 = **$644/mo**, or $499 + 5 × $7.99 = $539 billed yearly. [I calc]
- **TikTok.** [V] https://www.ayrshare.com/docs/apis/post/social-networks/tiktok
  - Formats: video, or up to 35 images (JPG or WebP, not PNG).
  - Flags: `isAIGenerated` (video only), `isBrandedContent`, `isBrandOrganic`.
  - Visibility: public, private, followers or friends; TikTok Business accounts are always public.
  - Other: drafts, `autoAddMusic`.
  - Limits: 6 videos per minute and 15 per day.
- **Instagram.** [V] https://www.ayrshare.com/docs/apis/post/social-networks/instagram
  - Account: Business or Creator, **and connected to a Facebook Page** (Ayrshare requires this).
  - Limit: 50 posts per 24 h, with `usedQuota` returned.
  - Carousels: up to 10 items, per Ayrshare's docs.
  - Other: `isAIGenerated`, Trial Reels.
- **Audit and rate limit.** "Ayrshare's audited TikTok app … posts go out public from day one"; API limit 300 calls per 5 min per profile. [V] https://www.ayrshare.com/tiktok-api.md
- **Plans, webhooks and analytics.** User Profiles and Profile Keys need Business or Enterprise, though the pricing page also gives Launch up to 10 profiles. Webhooks are listed for Launch and Business. [V] https://www.ayrshare.com/docs/apis/overview
  - Post and account analytics (followers) exist for TikTok and Instagram. [V] https://www.ayrshare.com/docs/apis/analytics/overview
- **Verdict.** It is mature and well documented, but costs 3–10 times what Upload-Post or Zernio cost at Okiri's sizes. [I]

### 3.4 Blotato

- **Pricing** [V] https://www.blotato.com/pricing
  - Solo: $29, 5 accounts.
  - Team: $97, 50 accounts.
  - Agency: $197, 100 accounts.
  - Extra accounts: $5, $3 or $2 per month on Solo, Team or Agency.
  - API: included on all paid plans; **the free trial has no API**.
  - Billing: monthly only.
- **TikTok.** [V] https://www.blotato.com/api/tiktok
  - Audit: the app "passed the audit, so your posts are public from the first call".
  - Formats: photo posts are supported.
  - `isAiGenerated` is a **required** field.
  - Solo can post to at most **3 distinct TikTok accounts per rolling 24 h**.
  - Blotato claims "up to 25 posts per TikTok account per 24 hours", above TikTok's own figure of about 15. [V]
  - Blotato advises a human warm-up of the account for 4 weeks before connecting it. [V]
- **API.** [V] https://help.blotato.com/api/llm
  - Calls: `POST /v2/posts`, async; status via `GET /v2/posts/:id`.
  - Analytics: `/v2/analytics` accepts TikTok.
  - Instagram: reel or story, Trial Reels, `isAiGenerated`.
  - Rate limits: 30 requests/min for post creation and 60/min for status. [V*]
- **Onboarding.** Accounts are connected in Blotato's dashboard. No white-label connect link was found. [I]

### 3.5 Buffer

- **Pricing** [V] https://buffer.com/pricing
  - Free: up to 3 channels.
  - Essentials: $5 per channel/mo.
  - Team: $10 per channel/mo.
  - The page says channels above 10 cost less but does not publish those prices.
  - The API is on all plans.
- **API.** A new GraphQL API. [V] https://developers.buffer.com
  - Posting: `createPost` with `channelId`; modes `addToQueue` or `customScheduled`. [V] https://developers.buffer.com/guides/posts-and-scheduling.html
  - Publishing mode: `automatic` or `notification` (a phone reminder).
  - Status: Scheduled, Sent or Error.
  - Instagram: type post, story or reel; `isAiGenerated`; trial reel strategy.
  - TikTok: `isAiGenerated` and `title`. [V] https://developers.buffer.com/reference.md
  - Not documented: carousels and webhooks. [V]
- **Rate limits (Essentials).** 450 requests per 15 min and 1,800 per 24 h; uploads 30/min and 300/h. A `dailyPostingLimits` query exists. [V] https://developers.buffer.com/guides/api-limits.html
- **Verdict.** Cheap at 6 accounts, but its API is young; Buffer's own roadmap lists API bugs (dropped first comment, reel type mismatch) [V*]. Carousel support is unclear. [I]

### 3.6 Metricool

- **Pricing** [V] https://metricool.com/pricing/
  - The API needs the **Advanced** plan:
    - up to 15 brands: $67/mo ($53 billed yearly);
    - up to 25 brands: $107/mo ($85 yearly);
    - up to 50 brands: $210/mo ($159 yearly).
  - Starter has no API.
  - A brand has "1 profile for each social network".
- **API.** Calls go to `POST /api/v2/scheduler/posts` with a `X-Mc-Auth` token, `blogId` and `userId`. [V] https://help.metricool.com/basic-guide-for-api-integration-r97af.md
  - Post options: Instagram `REEL`, TikTok privacy.
  - Many endpoints are discovered by "browser inspection" of the web app.
  - Webhooks and rate limits are not documented.
- **Verdict.** It is an analytics tool with an API added on, and not built for pipeline posting. [I]

### 3.7 Publer

- **Pricing.**
  - Business starts at $10/mo for 1 account. API access is "exclusively to Business and Enterprise customers … in good standing". Every 10th account is free; billing yearly saves 20%. [V] https://publer.com/help/en/article/what-are-publers-plans-and-pricing-15h4yqh.md and https://publer.com/docs
  - The per-account price is not stated as text. The plans page's calculator code uses $7 per account for Business ($10 for 1 account, $8.50 each for 2). That gives 6 accounts = $42, 20 = $126 and 70 = $441 per month. [I, from https://publer.com/plans JS bundle]
- **API.** [V] https://publer.com/docs/llms-full.txt
  - Rate limit: 100 requests per 2 min.
  - TikTok: video and carousel (35 photos), privacy, branded content.
  - AI label: `ai_generated` per account entry.
- **Daily caps.** Business allows TikTok 25/day and Instagram posts plus Reels 25/day per profile. [V]
- No webhooks were found. [I]

### 3.8 Postiz

- **Cloud pricing** [V] https://postiz.com/pricing
  - Standard: $29/mo for 5 channels.
  - Team: $39/mo for 10.
  - Pro: $49/mo for 30.
  - Ultimate: $99/mo for 100.
  - Billed yearly: $23, $31, $39 or $79 per month.
  - API and webhooks are on every plan.
  - Above 100 channels: not stated.
- **Public API.** [V] https://docs.postiz.com/public-api
  - Rate limit: **100 create-post requests per hour** on cloud.
  - TikTok settings: privacy, duet, stitch, comment, `autoAddMusic`, brand toggles, `content_posting_method`.
  - Instagram: `post_type`.
  - No analytics endpoint is documented.
- **Self-host.** The code is AGPL-3.0. [V] https://github.com/gitroomhq/postiz-app
  - You must create your own TikTok and Meta apps.
  - Until your TikTok app is audited, posts are forced to `SELF_ONLY`, with the 5-user limit. [V] https://docs.postiz.com/providers/tiktok
  - So self-hosting hits the same TikTok audit wall as going direct. [I]

---

## 4. TikTok specifics

- **Audit.** "All content posted by unaudited clients will be restricted to private viewing mode." [V] https://developers.tiktok.com/doc/content-posting-api-get-started
  - Error `unaudited_client_can_only_post_to_private_accounts`. [V] https://developers.tiktok.com/doc/content-posting-api-reference-direct-post
  - An unaudited app allows up to 5 users to post in 24 h. [V] https://developers.tiktok.com/doc/content-sharing-guidelines
- **Intended use.** The Direct Post API is for apps "intended for a wide audience, not limited to internal groups/private use". It explicitly rejects "A utility tool to help upload contents to the account(s) you or your team manages". [V] same URL
  - **This rules out an Okiri-only TikTok app.** [I]
- **Daily cap.**
  - There is a per-creator cap "typically around 15 posts per day/creator account", shared across all Direct Post clients. [V] content-sharing-guidelines
  - When it is hit the error is `spam_risk_too_many_posts`. [V]
  - There is also an app-wide daily cap on active posting users, error `reached_active_user_cap`. [V]
- **Rate limit.** 6 requests per minute per user access token. [V]
- **Disclosure flags in TikTok's own API.** [V] direct-post reference
  - `is_aigc`: adds the "Creator labeled as AI-generated" tag.
  - `brand_content_toggle`: paid partnership.
  - `brand_organic_toggle`: promotes the creator's own business. Okiri promoting its own app is "brand organic". [I]
  - `disable_comment`, `disable_duet`, `disable_stitch`, `video_cover_timestamp_ms`.
- **Which services expose the AI flag.**
  - Exposed: Upload-Post (`is_aigc`), Ayrshare (`isAIGenerated`), Blotato (`isAiGenerated`), Publer (`ai_generated`), Buffer (`isAiGenerated`). [V]
  - Not documented: Zernio and Postiz. [V]
- **Media limits.** [V] https://developers.tiktok.com/doc/content-posting-api-media-transfer-guide
  - Video: MP4, WebM or MOV; H.264 or H.265; 23–60 fps; ≤ 4 GB; up to 10 min.
  - Photos: JPEG or WebP, ≤ 20 MB, max 1080p.
  - Carousels: up to 35 photos, `PULL_FROM_URL` only from a verified domain. [V] https://developers.tiktok.com/doc/content-posting-api-reference-photo-post
- **AIGC rule.** Creators must "label AI-generated or significantly edited content that shows realistic-looking scenes or people". [V] https://www.tiktok.com/community-guidelines/en/integrity-authenticity
  - Okiri formats that use Higgsfield imagery should therefore set the AI flag. For a narrated real clip with an AI voice the case is less clear-cut; setting the flag is the safe default. [I]

## 5. Instagram specifics

- **Publishing limit.** "Instagram accounts are limited to 100 API-published posts within a 24-hour moving period. Carousels count as a single post." [V] https://developers.facebook.com/docs/instagram-platform/content-publishing
  - The same page's carousel section still says 50, and Ayrshare's docs say 50. **Plan on 50.**
  - Current usage: `GET /<IG_ID>/content_publishing_limit`.
- **Account type.** A professional account (Business or Creator). [V] https://developers.facebook.com/docs/instagram-platform/overview
  - With **Instagram Login**, no Facebook Page is needed.
  - With **Facebook Login**, a linked Page is required.
  - Ayrshare requires a Page link either way. [V]
- **Formats.** [V] https://developers.facebook.com/docs/instagram-platform/instagram-graph-api/reference/ig-user/media
  - Reels: MP4 or MOV, H.264 or HEVC, 3 s – 15 min, ≤ 300 MB, 23–60 fps, 9:16 recommended.
  - Feed images: JPEG only, ≤ 8 MB, 4:5 to 1.91:1.
  - Carousels: up to 20 items; Reels are not allowed inside a carousel.
  - Captions: ≤ 2,200 characters, ≤ 30 hashtags, ≤ 20 @mentions.
  - Flags: `is_ai_generated` (not on carousel children) and Trial Reels (`trial_params`).
- **App review.** Standard Access covers "apps that only serve accounts you own or manage". "If your app will only be used by app users who have a role on the app itself, App Review is not required." [V] https://developers.facebook.com/docs/instagram-platform/overview and https://developers.facebook.com/docs/resp-plat-initiatives/individual-processes/app-review
  - Advanced Access needs App Review plus Business Verification. A service you connect to already holds Advanced Access, so Okiri needs no review of its own. [I]
- **Insights.** Need `instagram_business_manage_insights`, or `instagram_manage_insights`. Some account metrics are missing below 100 followers. [V] https://developers.facebook.com/docs/instagram-platform/insights

## 6. Going direct: what it takes, and whether it's worth it

**TikTok: not feasible.**
- Okiri's use case is the guideline's own "not acceptable" example, so the audit would very likely be refused. [V/I]
- Without the audit, every post is private and only 5 accounts can post per 24 h. [V]
- If Okiri still tried, it would need:
  - a TikTok app;
  - App Review: a real external website with ToS and Privacy pages and a demo video; review "may take several days to two weeks" [V] https://developers.tiktok.com/doc/getting-started-faq and https://developers.tiktok.com/doc/app-review-guidelines;
  - then a separate Content Posting audit, with **no published timeline** [V];
  - a posting UI that meets the UX rules: creator nickname shown, privacy chosen manually with no default, consent text, preview [V].
- An automated pipeline cannot honestly meet the "express consent / manual selection" UX rules. [I]

**Instagram: feasible and free.**
- Setup: a Meta app with Instagram Login (or Facebook Login for Business through one Business Portfolio that owns all accounts), at Standard Access. No App Review is needed while all accounts are Okiri's own or have roles on the app. [V]
- Engineering is about 3–5 developer-days [I]:
  - container create, status poll, publish;
  - carousel children;
  - long-lived token refresh;
  - insights pull;
  - handling the 50/100-per-day limit.
- Media must sit on a publicly reachable HTTPS URL. [V]

**YouTube Shorts later.** `videos.insert` costs 1 quota point, with a default of 100 calls per day. [V] https://developers.google.com/youtube/v3/determine_quota_cost. Going direct is easy there, but all the main services also support YouTube. [V]

**Worth it at 70 accounts? No.**
- TikTok must go through a service anyway.
- Taking Instagram direct would save about $40/mo on Upload-Post (or about $105/mo on Zernio). In return Okiri would own token refresh, Meta API churn and a second code path.
- Revisit only if the services become unreliable for Instagram. [I]

## 7. Multi-account onboarding

- One-time OAuth per account by the owner, with every service listed. [V/I]
- Connect links that can be generated per language:
  - Upload-Post: JWT `access_url`, valid 48 h, white-label. [V]
  - Zernio: `authUrl`, valid 30 min, headless or branded. [V]
  - Ayrshare: profile linking on Launch and Business. [V]
- Blotato, Buffer, Metricool, Publer and Postiz: connect in their dashboard. [I]
- Practical tip: open each connect link in a browser profile logged in to that language's TikTok or Instagram account, so the wrong account isn't authorised. [I]
- TikTok and Meta tokens expire or get revoked. Subscribe to the reauth and disconnect webhooks (Upload-Post `social_account_reauth_required`, Zernio `account.*`). [V]

## 8. Reliability, terms, ban risk, handle reservation

- **Multiple accounts.**
  - TikTok allows several accounts "but not to deceive others", and bans creating accounts to evade a restriction. [V] https://www.tiktok.com/community-guidelines/en/integrity-authenticity
  - TikTok bans "automation tools, scripts, or other tricks designed to bypass our systems". Posting through the official Content Posting API via an audited app is the sanctioned route, not a bypass. [V/I]
  - Neither TikTok nor Instagram forbids one company running per-language brand accounts. No rule against it was found; the brand name in every bio keeps the accounts transparent. [I]
- **TikTok ToS.** It forbids "automated scripts to collect information from or otherwise interact with the Services" and creating a "false identity". [V] https://www.tiktok.com/legal/page/row/terms-of-service/en
  - Never use browser-automation or unofficial posting tools. [I]
- **Logins.**
  - TikTok: one email or phone number can be linked to only one TikTok account. [V*] support.tiktok.com email-and-phone-number. TikTok gives no published cap on accounts per device. [V*]
  - Instagram: 5 accounts per app switcher, or up to 10 in a newer help article. [V*] help.instagram.com/1696686240613595
  - This matters only for manual app use; API posting does not log into devices. [I]
- **Ban-risk drivers** [I]:
  - many brand-new accounts posting near-identical templated videos at the same minute;
  - unlabeled realistic AI content;
  - **copyrighted music or clips** (social-song and social-viral formats). TikTok Business accounts are limited to the Commercial Music Library, which is relevant if a service's "Business app" lane needs Business accounts [I];
  - Blotato's advice to hand-warm accounts for about 4 weeks before API posting [V].
- **Mitigations** [I]:
  - stagger post times per language;
  - start at one post a day and ramp up;
  - set `is_aigc` / `is_ai_generated` where applicable;
  - set brand-organic disclosure;
  - keep music under licence or rely on platform-native audio.
- **Vendor risk.** Upload-Post and Zernio are small companies [V*]; Zernio is a seven-person team per its launch materials. Keep a thin `Publisher` adapter in the pipeline so switching vendors is a config change. [I]

**Practical login setup** [I]:
1. One domain mailbox with distinct aliases, such as `tt-es@`, `ig-es@` …. Use real aliases rather than `+tags`, which some platforms reject.
2. One shared password-manager vault (1Password or Bitwarden) with an entry per account and its **TOTP 2FA** stored there. Avoid SMS 2FA on a single phone.
3. A sheet mapping language → handle → alias → service profile.
4. Reserve handles early (`okiri.<lang>` / `okiri_<lang>`) even before content exists. An idle new account carries little risk, but warm it up by hand before automation starts.

## 9. Recommendation and cost

| Stage | Service | Plan | Monthly cost |
|---|---|---|---|
| Now (3 langs, 6 accts) | **Upload-Post** | Basic (5 profiles) | **$24** ($16 billed yearly) |
| Up to 10 langs (20 accts) | Upload-Post | Professional (25 profiles) | **$50** ($33 billed yearly) |
| 35 langs (70 accts) | Upload-Post | Professional + 15 profiles ($85), or Advanced ($147, 5 seats) | **$85–147** |
| Fallback | Zernio | Usage-based | $24 / $78 / $228 |
| Premium alternative | Ayrshare | Launch / Business | $299 / $299 / $644 |

**Main limits to design for:**
- TikTok: ≤ 15 posts/day/account and 6 requests/min/token; drafts capped at 5 pending per 24 h.
- Instagram: plan on ≤ 50 posts per 24 h; JPEG only for images; media at public HTTPS URLs.
- At 1–3 posts per day, none of these bind. [I]

## 10. Owner setup steps (Upload-Post path)

1. **Email and vault.** Create the aliases `tt-<lang>@` and `ig-<lang>@` on the Okiri domain. Create a password-manager vault "Social" with TOTP.
2. **TikTok accounts.** For each language, create the TikTok account in the app with its alias. Set the handle, bio ("Okiri – learn <Language>"), avatar and 2FA. Post or engage by hand for 2–4 weeks if time allows.
3. **Instagram accounts.** For each language:
   - create the Instagram account and switch it to **Professional** (Creator or Business);
   - set up 2FA;
   - optionally add it to one Meta Business Portfolio and link a Facebook Page, which keeps direct Instagram or Ayrshare open as options later.
4. **Service account.** Sign up at upload-post.com on the Basic plan, monthly first and yearly once proven. Create an API key and store it as a pipeline secret.
   - The cloud container must be allowed to reach `api.upload-post.com`, plus your media host if you use URL upload.
5. **Profiles.** The pipeline (or a one-off script) creates one Upload-Post profile per language, e.g. `okiri-es`.
   - It calls `generate-jwt` for each, with the Okiri logo and the platforms limited to TikTok and Instagram.
   - The owner opens each `access_url` in a browser logged in to that language's accounts and approves TikTok and Instagram.
6. **Webhooks.** Register a webhook URL for `upload_completed`, `social_account_reauth_required` and `social_account_disconnected`, and verify `X-Upload-Post-Signature`.
7. **Smoke test.** For each account, post one TikTok with `privacy_level=SELF_ONLY` and one Instagram Trial Reel. Check the captions, the AI label and the cover, then switch to public.
8. **Stage 1, approval.**
   1. The pipeline renders the day's batch into the review queue.
   2. The owner approves.
   3. The pipeline calls `/api/upload` per item. Each call sets:
      - `user=<profile>`;
      - `scheduled_date` + `timezone`;
      - `is_aigc` / `is_ai_generated` as needed;
      - `brand_organic_toggle=true`;
      - an `Idempotency-Key` equal to the post ID.
9. **Stage 2, auto-post.** Low-risk formats skip the approval step. The pipeline enforces its own caps: ≤ 3 posts/day/account and a ≥ 2 h gap between posts.
10. **Weekly report.** A job calls `GET /api/analytics/<profile>` and per-post analytics, then writes views, likes, follows and new followers per language.
11. **Scale.** Add profiles as languages launch. At 25 or more profiles move to Professional plus add-ons; Advanced is needed if more than 2 people need seats.
