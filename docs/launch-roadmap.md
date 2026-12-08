# Okiri launch roadmap: from today to "week 1 live"

Written 8 December 2026 (late night). Owner's planning rules: no separate beta (launch = real
customers), AI-only content, each build ready in about one week of heavy AI work, ElevenLabs
everywhere (permission being asked), two apps (Okiri 18+, Okiri Kids under 18). The real
bottleneck is AI usage per day, so the plan is ordered by what must exist on launch day.

## 0. Owner direction (8 December, late night): full launch before 2027

**Everything we've specified launches together, on the App Store before 1 January 2027:** Okiri
(18+) with all 44 languages, Okiri Kids (under 18, high school included), the teacher dashboard with
full permissions, the parent dashboard, the college class layer, our own voice pipeline as soon as
possible, the social accounts posting in every language, education outreach from week 1, both
newsletters, and the YouTube quota application submitted now. That leaves about 23 days. The rest of
this file (§1–§7 below) is the earlier, phased version, kept for reference; this section replaces its
sequence.

### 0.1 Hard dates we don't control (start today)

| Item | Lead time | Consequence |
|---|---|---|
| **App Store review** for two apps, first submissions; Kids Category review is stricter | 1–3 days per attempt, often one or two rejections; slower over the holidays | **Submit both apps by about 18 December** to leave room for rejections before 31 December |
| Apple Developer account as an **organisation** (needed for school contracts and the "Okiri" seller name) | D-U-N-S number days to 2 weeks, then Apple review | Enrol as an individual today if the company isn't ready; switch later |
| **YouTube quota application** | Google review typically takes weeks | Submit this week. **Truth rule:** it must describe the app as released, so the released app runs **store mode for YouTube videos** (YouTube's own captions, no overlay on the player, Okiri's learning panel beside it). Tap-to-learn captions stay full on everything Okiri has rights to (originals, books, storybooks, rhymes, news rewrites, licensed and public-domain media). This is the one real trade-off of launching now. |
| ElevenLabs permission for under-18 use | Depends on your contact | Kids only ever sends our own text to ElevenLabs; children's speech stays on the device or our server |
| Domain, legal pages, company details | 1 day once you send the details | Required by Apple, Google and schools |
| School paperwork (data privacy agreement template, accessibility statement, security overview, insurance) | Days to weeks | Needed for district contracts, not for free pilots or college professors |

### 0.2 What is half-baked or not working today (honest list)

- **Captions:** the stored captions table was empty; the backfill fills about 60 videos tonight;
  Supadata allows about 100 fetches a day. Under store mode, YouTube videos use YouTube's own captions.
- **Lessons:** the French word list (lexicon) is not loaded, so there are no word packs yet;
  `TranscriptService` and parts of the engine still assume French; **only French is "ready"** in
  the language configuration; placement checks exist for French only; the Kiri chat screen itself
  isn't built (talk and scenes are).
- **Languages:** 40 of 44 have concept maps; none besides French has its feed sources, captions,
  word lists, voices and checks wired; the non-Latin script foundation (ja, ko, zh, ar, hi, ru, el,
  am) isn't built.
- **Money:** no paywall yet (everyone gets the beta all-open grant); no web checkout.
- **Content:** news has no images and is partly grim (wave 5 fixes); the content library is a
  catalogue only (nothing ingested); official Okiri items are empty until the publisher runs.
- **Marketing:** the pipeline runs in dry-run; no social accounts connected; nothing rendered
  since the pilots; no outreach pipeline; newsletters not connected to a sending service.
- **Not built at all:** Okiri Kids, teacher and parent dashboards, the class layer, hashtag
  follows, Read, the own voice pipeline, the reliability layer (fallback providers, standby keys,
  alerts), the paywall.
- **Unverified on a device:** every view is only parse-checked on Linux; the player pool, priming,
  speech capture and notifications need real-device runs through Rork every few days.

### 0.3 The 23-day plan

Every day is one usage window. Each build wave runs up to eight packages in parallel plus a
verifier, then a deploy; the owner rebuilds in Rork and tests on a phone. Web dashboards
(okiri.app/teacher, /parent) don't need Apple review, and new languages and content are server-side
data, so both can keep improving after the apps are approved, as long as the app code that shows
them is in the reviewed build.

| Days | Waves | Contents |
|---|---|---|
| 9 Dec | 5 (finish) | Verify, deploy, rebuild. Submit the YouTube quota application (store mode described). Start Apple enrolment and the domain. |
| 10–11 Dec | 6 | Reliability layer (standby keys, fallback providers, alerts, kill switches, hourly live smoke test); vet content not lists + seed import; hashtag/topic follows; lexicon + packs; store mode set as the release default; paywall (StoreKit 2, the chosen plans, family seats, web checkout switch). |
| 12–13 Dec | 7 | All-languages plumbing: language config, readiness gates and per-language checks for all 44; feed sources, captions, word lists, voices, speech routing per language; non-Latin script packs (ja, ko, zh, ar, hi, ru, el, am); placement for every language. |
| 12–14 Dec | 8 (parallel) | Okiri Kids app on the shared engine (age bands, bounded sessions, games, the fox, parent linking with consent, kid-safe speech); parent dashboard. |
| 13–15 Dec | 9 (parallel) | Teacher dashboard (web + in-app) with full permissions, the class feed, live class mode, messages, the teacher AI assistant, curriculum upload, portfolios, the college class layer, school billing. |
| 14–15 Dec | 10 (parallel) | Content library ingest + transformation formats + Read; Rhymes & tales and series renders; the social publisher live; outreach pipeline; both newsletters. |
| 16–17 Dec | 11 | Full audit (security, privacy, crashes, offline, accessibility, App Store and Kids Category guidelines, every language's acceptance suite) and the fix round. |
| 18 Dec | — | **Submit Okiri and Okiri Kids** (screenshots, metadata, review notes, demo accounts). |
| 18–24 Dec | 12–13 | Own voice pipeline (TALK packages) rolled out language by language when comparable; fixes from review; remaining language content. |
| 26–31 Dec | — | Resubmit if rejected; launch; outreach and posting start the day the apps go live. |

### 0.4 Tests that gate the launch

1. **Existing:** Linux harness, lints, backend tests, pg-checks, view parse, closure-ternary grep.
2. **Hourly live smoke test:** feed, captions, search, news, lessons, sign-in, entitlements, every
   function's health, per language.
3. **Per-language acceptance suite (all 44):** the first feed fills with level-appropriate items;
   captions present and tappable where rights allow; lessons and packs exist; voice plays; speech
   recognition answers; script renders (non-Latin); placement runs; nothing in the wrong language.
4. **Failure drills:** revoke each primary key and confirm failover; cut the network mid-session;
   exhaust a budget; turn each kill switch on and off.
5. **Load test** on the busiest functions (feed, captions, events) at launch-day traffic.
6. **Payments:** StoreKit sandbox purchases, renewals, cancellations, family seats, restore.
7. **Kids and schools:** Kids Category checklist, parent consent flow, teacher permissions, class
   isolation (no data leaks between classes or between the personal and class layers), moderation.
8. **Device runs by the owner** on each Rork build: a written checklist per release.
9. **App Store pre-review checklist** for both apps; accessibility pass (VoiceOver, Dynamic Type).

### 0.5 Risks to be honest about

- Usage limits, not code, are the bottleneck: if a day's window is lost, that wave slips a day.
- 44 languages of AI-only content means quality varies; the acceptance suite and kill switches
  decide what each language shows on day 1.
- A rejection close to the holidays can push the live date into early January; submitting on
  18 December is what protects the goal.

## 1. What "week 1 live" means (the launch bar)

On launch day:
1. **Every language account posts automatically** (TikTok, Reels, Shorts) and links to the app with
   tracked links; the same videos appear in the app as Okiri items.
2. **The app works end to end:** a full, easy first feed with no account; captions on every video;
   tap-to-learn; lessons tailored to the learner (level, mastery, weak concepts); follow creators,
   sources AND hashtags/topics; search; news; stories; reverse videos; source pages; Read excerpts.
3. **Accounts and money:** sign-in, local-to-account migration, the paywall with the chosen plans,
   account deletion, privacy/terms live on okiri.app.
4. **It doesn't fall over:** every paid API has a standby key and a fallback provider; failures
   degrade gracefully; the owner is alerted; kill switches work remotely.
5. **Education funnel running:** personalised outreach emails to universities and schools daily
   (with owner approval of the templates), a teacher newsletter weekly, a consumer newsletter daily.
6. **Approved by Apple** and live on the App Store.

Not required on day 1 (follow within weeks): Okiri Kids app, the full teacher dashboard (an MVP for
pilots can come first), the own talk pipeline (ElevenLabs Agents runs at launch), all 44 languages
(launch with the languages that pass readiness; the rest show "coming soon" and join weekly).

## 2. Where things stand

**Done and live:** waves 1–4 and today's fixes (`main` = 7da6a0a; migrations to 0028; 29 functions):
feed v2 pool, taste, scorer, follows (creators), packs, composer and first session, multi-language
learner, account deletion, AI consent, entitlements (beta all-open), notifications, smart search,
captions for everyone (backfill running tonight), unavailable-video skip, instant scroll, magazine
reader, discover, news (hourly), marketing pipeline (dry-run), legal pages and site (not yet
deployed: domain pending).

**In motion:** wave 5 (7 of 8 packages done, then the verifier): first open + sign-up after 60 s,
card overhaul + headline sandwich, reverse videos + cognates, source pages, store mode + remote
config, TTS routing, news quality + images + content seeding, privacy follow-ups.

**Specified, not built:** live-talk pipeline (`live-talk-pipeline-spec.md`), content library and
ingest (`content-library-spec.md`, 71k-row catalogue ready), Read and library
(`read-and-library-spec.md`), Okiri Kids (`okiri-kids-spec.md`, `kid-safe-voice-stack.md`),
schools and age bands, teacher/parent dashboards, pricing v2 (`pricing-family-classroom.md`),
Rhymes & tales (skill built; pilots scripted, not rendered), vet-content-not-lists (task #43).

**Not begun:** reliability layer (fallback providers, standby keys, alerts), hashtag follows,
education outreach pipeline, teacher newsletter, StoreKit paywall and web checkout, non-Latin
foundation (wave 6 in the beta plan), language plumbing for all 44 languages (wave 7), end-to-end
audit and App Store submission, ElevenLabs permission, YouTube quota application (after store mode).

## 3. The build sequence (each wave ≈ one usage window of heavy AI work)

| Wave | Contents | Why now |
|---|---|---|
| **5 (finishing)** | Verify, deploy migrations 0029–0035 + functions, post-deploy runs, owner rebuilds | In motion |
| **6: Reliable and honest** | Reliability layer (§4); vet content not lists (#43) + import the channel/news seeds; hashtag/topic follows; French lexicon load + pack pre-generation (if wave 5 didn't finish it); remote alerts to the owner; an end-to-end smoke suite that runs every hour against live | Nothing launches on a fragile base |
| **7: Content machine** | Content library LB-0..3 + ingest runs 1–3 (storybooks, starter shelves, Hindawi/Kalliope/LibriVox); transformation layer for the feed formats (quote, page, image + caption, read-along snippet, rhyme card); Read RD core (excerpt cards → book page → library in Profile → levelled chapters) | Variety in the feed is the product |
| **8: Money and languages** | Paywall with the chosen plans (StoreKit 2 + US web checkout behind a switch), family plan seats, entitlements sync; language plumbing for the ready languages (TargetLanguageConfig, readiness gates, per-language feeds and captions); non-Latin foundation for ja/ko/zh/ar/hi/ru/el/am as far as it fits | Revenue and reach |
| **9: Growth engines** | Social pipeline live (Upload-Post accounts per language, schedule, auto-publish to the app, analytics); renders of the first series/rhymes; education outreach pipeline (prospect lists from public directories, personalised emails with CAN-SPAM footer, separate sending domain and warm-up, follow-ups, demo booking); teacher newsletter + consumer newsletter automated | Traffic |
| **10: Launch hardening** | Full audit round (security, privacy, crashes, offline, accessibility, App Store guidelines), fix round, App Store screenshots/metadata/review notes, submission | Approval |
| 11+: After launch | Teacher dashboard MVP (TD-1..10) and the college class layer; Okiri Kids app (K waves); own talk pipeline (TALK-0..10, owner starts it); remaining languages weekly; YouTube quota application once store mode is real | Grow |

Waves 6–9 can overlap where they touch different files; the usage window, not engineering time, is
the limit.

## 4. Reliability layer (wave 6) — what happens when an API fails

**Backup keys: yes, but the right kind.** Three keys at the same provider only help when a key
expires or is revoked; they don't help when the provider is down, rate-limits the account, or
suspends it. So for every paid service:
- **Primary key + one standby key on the same account** (zero-downtime rotation and expiry cover),
  both stored as Supabase secrets; the function tries the standby on 401/403.
- **A second provider as fallback** for the same job, and a third, free last resort where one exists.
- **Never several accounts or projects to multiply quota** (YouTube forbids it, and it risks a ban).
  YouTube gets a standby key in the same project only.

| Job | Primary | Fallback | Last resort |
|---|---|---|---|
| LLM (Kiri, rewrites, checks) | OpenRouter (model A) | OpenRouter (model B) → direct provider key | cached/pre-made content; feature pauses gracefully |
| Web search (news, smart search) | Perplexity via OpenRouter | a second search model/provider | pool-only results |
| Text-to-speech | ElevenLabs | Azure neural | Apple on-device voice |
| Speech-to-text | ElevenLabs Scribe | Deepgram or Azure | Apple on-device recogniser |
| Live talk | ElevenLabs Agents | own pipeline (when built) | text chat with Kiri |
| Captions | stored `video_captions` | Supadata (live fetch) | YouTube's own captions (store-mode style) |
| YouTube data | key A | key B (same project) | pool cache; ingestion pauses |
| Payments | StoreKit | — | entitlement cache honours paid status for 72 h |

Around every call: timeouts, retries with backoff for transient errors only, circuit breakers (the
app already has one for the feed), budget caps (wave 4), and a health table that records failures.
**Alerts:** when a provider fails over, a key is rejected, a budget is near its cap, or the hourly
smoke test fails, the owner gets an email/push within minutes. **Key expiry:** a daily job checks
each key and warns 14 days before known expiries. **Remote kill switches** (wave 5's remote config)
turn any feature off without an app update. **Backups:** Supabase point-in-time recovery on.

## 5. The content transformation pipeline (wave 7)

Sourced content flows: catalogue (done) → rights gate per item → fetch into Supabase → split into
atoms (chapters, pages, paragraphs, lines, quotes, images + captions, audio spans, panels) →
enrich (language, level, topics, maturity, appeal) → derive surface formats on demand and cache
them for everyone (quote card, full-page card, image + caption card, read-along snippet, comic
strip, rhyme card, levelled chapter, Kids picture page, marketing short) → the composer mixes them
into the feed by level, taste and variety → anything withdrawn is pulled everywhere within 48 h.
Details: `docs/content-library-spec.md` §5–§9.

## 6. Owner-only checklist (in order)

1. Buy okiri.app, set up email forwarding, deploy the site (`docs/launch-kit/owner-setup.md`);
   send the company details so the legal pages build.
2. Apple Developer: individual or company (company is needed for school contracts).
3. ElevenLabs: ask your contact for minors/Kids permission and an Enterprise quote.
4. Decide pricing (§0b/§6 in `pricing-family-classroom.md`): three plans or single plan, or test both.
5. Standby keys: create a second key at each provider (OpenRouter, ElevenLabs, YouTube in the same
   project, Supadata) and a fallback provider account (Azure Speech, Deepgram) and save them as
   Supabase secrets; never paste keys in chat.
6. Social accounts per language and Upload-Post connection; a sending domain for outreach email.
7. Approve: the outreach email templates, the first rendered videos (rhymes, series), and the
   test pin update in `marketing/checks/tests/test_rhyme.py`.
8. Supadata plan (captions volume), and whether to apply the made-for-kids purge (0024).
9. Lawyer skim (privacy, terms, Kids, schools), insurance before district contracts.

## 7. Open decisions that block waves

- Wave 8: pricing plan lineup; family seat prices.
- Wave 9: which languages launch on day 1 (readiness), outreach volume per day, newsletter tools.
- Wave 11: Okiri Kids name for the fox; Kids launch languages.
