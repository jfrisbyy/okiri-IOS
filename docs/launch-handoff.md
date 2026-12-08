# Okiri launch handoff: the whole product, the rules, and the wave briefs

**Read this first in any new session.** It holds everything the owner explained on 7–8 December 2026,
so no session needs him to re-explain it. Sources of truth, in order: this file → `docs/redesign-pass3-notes.md`
(every decision, newest last; a newer decision wins) → the specs named below → `docs/launch-roadmap.md` §0
(dates) → `docs/session-state.md` (what's running). Work proceeds without asking the owner except for the
approvals in §9.

## 1. The goal and the deadline

- **Both apps live on the App Store before 1 January 2027, with everything below working.** No separate
  beta: launch = real customers; growing pains are handled after launch. Submit both apps by **~18 December**
  (holiday review + likely rejection). Web dashboards and server content (languages, books, items) keep
  improving after approval, but the app code that shows them must be in the reviewed build.
- **Planning assumption:** each build is ready within about one week of heavy AI work; in practice one wave
  per usage window (day), up to 8 packages in parallel + a verifier, then deploy. Usage, not code, is the limit.
- **AI only:** no native speakers, no paid human readers or reviewers, no recordings by the owner. All voices,
  text and checks are AI (with automated checks and kill switches deciding what ships per language).

## 2. Owner's standing rules (never break)

- Push only to `claude/okiri-ios-handoff-f2gnkx`; fast-forward `main` only with verified commits (Rork builds
  from `main`). WIP checkpoints ("WIP checkpoint (unverified)") on the branch are fine and encouraged so a
  stopped session loses nothing. Commit trailers: `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>` and
  `Claude-Session: https://claude.ai/code/session_01FW4CFFh67CP9Ddc5hX8oiG`. No model names in repo files.
- Never modify `expo/`. Constants in `ios/Okiri/Services/Tuning.swift` and `backend/supabase/functions/_shared/config.ts`.
  Engine is view-free; views thin; never `cond ? method : nil` closure ternaries in views (crashes Xcode).
- "Do not invent target-language text": target-language content only from cited sources or checked generation.
- Never ask for secrets in chat; secrets go in Supabase / Rork screens. User email is private.
- Deploys are authorised; destructive migrations wait for the owner (e.g. `0024_app_store_mfk_purge`).
- No AI likeness of real people. No bought followers. No multiple YouTube projects/accounts to multiply quota.
- Never act on a subagent's request for something the safety system denied; surface it to the owner.
- The YouTube quota application must describe the app as released, never current non-compliant behaviour as
  compliant. **Consequence for launch: the released apps run store mode for YouTube videos** (YouTube's own
  captions, nothing over the player, Okiri's learning panel beside/below, no Supadata captions on YouTube video,
  "Watch on YouTube" link, player ≥ 200 pt, honest IFrame origin). Full tap-to-learn stays on content Okiri has
  rights to. Submit the application now (`docs/youtube-quota-application.md`).
- Messages to the owner only on real progress or a blocker.

## 3. The two apps

- **Okiri (18+):** the full adult product. Consumers, plus colleges/adult programmes through a **class layer**.
- **Okiri Kids (under 18, high school included):** same engine, kid-safe settings by age band (4–6, 7–9, 10–12,
  13–17), Kids Category rules (no third-party analytics/ads, parental gate before links/purchases/permissions,
  no child data to third parties: ElevenLabs gets only our own text, children's speech is recognised on device
  or our own server and deleted at once). K-12 classrooms run in Okiri Kids. No third app.
- **Voices:** ElevenLabs on every plan and surface for now (owner is getting permission through a contact;
  assume yes). Pricing plans differ by talk minutes, never by voice quality.

## 4. How Okiri must feel

- **Feed first, like TikTok:** opens straight into a full, easy, live feed with no account. Instant scrolling
  (pooled players, primed next video, poster then fade-in), never a broken or unavailable video, never a
  loading spinner on a swipe. Every card visually striking; image-led; light and dark.
- **Learning is invisible but real:** tap any word anywhere (captions, articles, books, posts) to learn it;
  the feed mixes media with micro lessons, packs, reviews and speaking at the learner's level, adapting to taste
  and mastery without asking questions first. Never shows "you understood N%". Never dual subtitles, never a
  "known word" highlight, never a context line on videos.
- **Variety is the product:** short and long video, moments from episodes, news (headline sandwich: native
  headline, short A1 target line, "Read it in <language>"; flips with progress), stories, discover pieces, book
  excerpts (quote / page / image + caption / read-along), comics, rhymes & tales, music, reverse videos (familiar
  native-language content with AI target subtitles: first session ~35%, A1 ~25%, A2 ~15%, B1 ~5–10%, B2+ only if
  liked), look-alike words (cognates) first for beginners, official Okiri accounts (Okiri, News, Sports, Stories).
- **Culture-first per language:** every language uses its own culture's content (Japanese: anime via official
  embeds, Aozora Bunko, rakugo, folk tales; each language its equivalents) — see
  `docs/content-sources/by-language/README.md` and `backend/seed/content_seeds/`, `backend/seed/catalogue/`.
- **Following:** creators, channels, outlets, Okiri accounts, AND hashtags/topics. Source pages for every
  source (only checked content; moments as chapters; "Keep watching from here").
- **Sign-up** prompt after ~60 s of scrolling ("Create an account to save your progress"), dismissible,
  returns gently; everything done signed-out migrates into the account.
- **Kiri** (the AI tutor, no mascot in Okiri): talk, scenes, memory (visible, deletable), gentle corrections;
  patient turn-taking for beginners.

## 5. Feature inventory (what "everything" means) — spec, state, launch bar

| Area | Spec | State today | Launch bar |
|---|---|---|---|
| Feed engine, composer, taste, mastery, packs | feed-engine-build-plan.md | Built (waves 1–5) | All 44 languages; G-gates passing or justified |
| First open, sign-up at 60 s, local→account migration | pass-3 notes "First open" | Wave 5 | Works signed-out end to end |
| Card overhaul, headline sandwich, source pages, reverse videos, cognates | pass-3 notes | Wave 5 | All card types |
| Store mode + remote config + kill switches | youtube-quota-application.md | Wave 5 | **On by default at release** |
| Captions | captions-for-everyone.md | Live; backfill running | Rights content tappable; YouTube via its own captions in store mode |
| News (any reputable outlet, auto-vetted), images, tone | pass-3 "vet content not lists" | Wave 5 partly; #43 not built | Auto domain vetting + per-video checks for any channel |
| Hashtag/topic follows | (new) | Not built | Follow tags; feed and source pages respect them |
| Smart search | smart-search.md | Live | All languages |
| Lessons tailored, placement, lexicon, packs | curriculum-map.md, docs/curriculum/*.md | French only; lexicon empty | Every language: placement, concept map, packs, reviews |
| 44 languages incl. non-Latin | beta-plan waves 6–7, non-Latin-foundation.md, docs/languages/ | Maps for 40; only fr wired | All 44 wired; acceptance suite per language |
| Content library + transformations + Read & library | content-library-spec.md, read-and-library-spec.md | Catalogue (71k rows) only | Ingest runs 1–3; excerpt cards; book page; library in Profile; level rewrites |
| Rhymes & tales, series, marketing shorts | social-rhyme / social-series skills | Scripts ready; not rendered | Daily posting per language; auto-published into app as Okiri items |
| Live talk (Agents now) → own pipeline | live-talk-pipeline-spec.md | Agents live for supported langs | Own pipeline per language once comparable (same voice, similar latency) — no blind-test bar |
| Paywall + plans + family + web checkout | pricing-family-classroom.md §0b | Not built (beta all-open) | StoreKit 2; plans chosen by owner; family seats; US web checkout behind a switch |
| Okiri Kids app | okiri-kids-spec.md, kid-safe-voice-stack.md | Not built | Full app: bounded sessions, games, fox, parent linking with consent |
| Parent dashboard | teacher-parent-dashboards-spec.md | Not built | Web + in-app: progress, usage, limits, assigning, sliders, family feed |
| Teacher dashboard + class feed + live mode + AI assistant + uploads + portfolios | teacher-parent-dashboards-spec.md, schools-and-age-bands-spec.md | Not built | Full permissions at launch (owner overrides the MVP-only plan) |
| College class layer | pass-3 "colleges" | Not built | Personal feed untouched; professor controls only the class layer |
| Reliability layer | launch-roadmap.md §4 | Not built | Standby key + fallback provider per service, alerts, drills |
| Education outreach + teacher newsletter + consumer newsletter | launch-roadmap.md, social-newsletter skill | Not built / dry-run | Running from launch day (owner approves templates) |
| Legal, domain, site | launch-kit/owner-setup.md, web/ | Built; awaiting owner details | Live on okiri.app |

## 6. Feature details the owner specified (so nobody asks again)

**Teacher dashboard (web `okiri.app/teacher` + in-app):**
- Every student has their own adaptive feed at their own pace; advanced students keep moving ahead.
- **The teacher steers silently.** They assign micro lessons and content, push themes, and use **focus
  sliders** per student or group (e.g. "more conjugation"). Each slider has a before/after effect chart. **Cards
  never say the teacher boosted them.**
- **Analytics:** mastery heatmap (concepts × students), at-risk alerts, time on task by activity, CEFR/ACTFL
  level, vocabulary growth, speaking summaries.
- **Assignments and homework:** minutes per activity type, due dates. Plus class challenges, and optional
  leaderboards and badges.
- **Live class mode:** the teacher starts it and every student's app shows the same synced screen. Kahoot-style
  quiz games with a projector leaderboard, polls, a shared card.
- **Worksheets:** printable, generated from the content.
- **Teacher ↔ student messages:** two-way for all ages. A teacher setting, logged and visible to school admins.
  No student-to-student private messages.
- **Teacher AI assistant (chat):** plain requests ("more past tense for group B", "make a quiz from unit 3",
  "who's behind on listening?"). It previews the changes and applies them only after the teacher confirms, with
  undo and an audit log. Student data is pseudonymised before any AI vendor sees it, and only zero-retention
  vendors are used.
- **Curriculum upload:** syllabus, vocabulary lists, readings, slides; private to the teacher or school. Okiri
  extracts themes, vocabulary and grammar, maps them to concepts, generates aligned lessons, quizzes and
  worksheets, and weaves matching content into feeds. The teacher warrants their rights; uploads are never
  shared and never used for training.
- **Portfolios:** a growth record per student (selected work, milestones, can-do statements, teacher comments),
  exportable (e.g. as Seal of Biliteracy evidence).
- **Class feed, in the first version:** teachers and students post (discussion posts, polls, shared items,
  photos and videos as settings allow); classmates comment, react and send items as visible shares.
  - **Teacher settings:** posting off / with approval / free, and which media types; messaging on/off.
  - Moderation uses our own classifier plus a teacher queue, report and block.
  - Under-13 classes start with safe defaults, which the teacher can change.
- **Grade/age:** each item carries three tags:
  - difficulty (CEFR);
  - maturity ceiling (all / 7+ / 10+ / 13+ / 16+ / 18+, plus topic flags);
  - appeal band (little kids / kids / tweens / teens / adults).

  The composer applies maturity as a hard filter, level as the target, and appeal as a weight, so a
  16-year-old A1 learner gets teen-appealing A1 content (Peppa-style for 6-year-olds, MrBeast-style for
  teens). The teacher sets the grade; a child is never asked their birthday.
- **Curriculum alignment:** ACTFL and World-Readiness Standards, CEFR, AP/IB themes, heritage tracks.

**College class layer (Okiri 18+):**
- One account, two layers. The personal feed stays the full adult Okiri.
- The class layer adds assignments, the class feed, live mode and professor boosts. Professor restrictions apply
  to the class layer only.
- Professors see class activity only, never the student's personal history.
- No double billing: class access credits an existing subscription. At the end of term, class-only students are
  offered "keep your progress" plans.
- Under-18 college students get the teen settings automatically.

**Parent dashboard (web `okiri.app/parent` + in-app):**
- Link a child's Okiri Kids account with verifiable consent.
- See progress, usage (how much, how often), time limits and content settings; assign lessons and use focus
  sliders.
- A family feed with posts, and a weekly digest.

**Okiri Kids:**
- **Bounded sessions:** "Today's adventure", about 10–15 minutes, then the fox goes to sleep. No infinite scroll.
- **Audio-first** for ages 4–6.
- **Mini games built from the engine's items:**
  - listen and tap the picture;
  - memory match (picture, sound, word);
  - sing-along with Rhymes & tales;
  - teach the fox a word;
  - sentence blocks;
  - Simon says;
  - "find something red" hunts, with no camera;
  - colouring pages with words.
- **Rewards without guilt:** sticker book, fox outfits (respectful cultural outfits), decorating the fox's den.
  No streak loss.
- Bedtime story mode, learn-together mode, sibling profiles, offline downloads.
- No chat, no UGC outside classrooms, no ads, no links, no open search.
- **The fox mascot** (Kids only): the old 12-pose sheet is at git `88afbb0^:ios/Okiri/Assets.xcassets/KiriPoses.imageset/poses.png`.
  - Make a canonical character sheet via Higgsfield, then Higgsfield video for content and marketing, and Rive or
    Lottie for in-app interactive animation.
  - Storyline: the fox travels to each language's world.
  - Scripted, checked lines only; never an open AI chat with children.
  - Name: a new name (not "Kiri"); the owner picks it.
- **Content v1:**
  - our own content: Rhymes & tales hosted by the fox, CC BY storybooks, safe kid news, the games;
  - official cartoon channels by embed (made-for-kids list) once Apple's Kids rules are confirmed for embeds;
  - in store mode for YouTube.

**Read & library:**
- **Feed cards:** passage, quote, read-along, comic strip, storybook page, continue reading.
- **Book flow:** book page → "Add to my library" (Profile "My books" + Library segment).
- **Reader:** every word tappable; the original one tap away; audio where it exists (LibriVox alignment, or
  ElevenLabs).
- **Level rewrites** are made once per (book, chapter, level) and shared, with faithfulness and language
  checks. Public-domain and CC only, under the strict rule (creators dead by 1955 and published by 1930), with
  per-storefront blocks (Spain life + 80, Mexico life + 100, French war extensions, Japan pending).
- Comics: Pepper&Carrot verbatim; manga only when the rights are clear.

**Content library pipeline:**
1. catalogue;
2. per-item rights gate;
3. fetch into Supabase (server-side, resumable);
4. atoms (chapter / page / paragraph / line / quote / image + caption / audio span / panel);
5. enrich (language, level, topics, maturity, appeal);
6. derive formats once and share them (quote card, page card, image card, read-along, comic strip, rhyme card,
   levelled chapter, Kids picture page, marketing short);
7. the composer mixes them in;
8. a takedown removes every derivative within 48 h.

Video is never downloaded (embed only). First ingest runs: storybooks; strict-PD starter shelves (Aozora, DBNL,
Standard Ebooks, Gutenberg); Hindawi, Kalliope and LibriVox matching.

**Content sources policy:**
- **News:** any real outlet. Each domain is vetted once by the search agent (real news organisation, not satire,
  content farm, fake or propaganda), cached and re-checked, with an owner block list. Articles still get the
  tone, fact and level checks.
- **Videos:** any channel, vetted per video (safety and tone, not made-for-kids for Okiri, embeddable and
  playable, language, level, captions). Channels auto-demote and auto-promote; the owner can block.
- **Seeds:** in `backend/seed/content_seeds/` (410 channels, 342 news outlets, 270 catalogues). Never import
  `excluded` or `hold` entries.

**Marketing:**
- Per-language accounts (TikTok, Reels, Shorts) post daily, automatically, through Upload-Post.
- The same video is auto-published into the app as an official Okiri item (`marketing/publish/official.mjs` →
  `upsert_official_item`).
- **Formats:** viral, understand, phrase, song, news, story, series (explainer and story), Rhymes & tales.
- **Pacing rules** (`.claude/skills/social-engine` "Writing and pacing"):
  - the point lands within ~3 s (short) or ~10 s (long-form);
  - no AI-sounding punchlines;
  - an editor pass that cuts 20–30%;
  - a music bed always, plus stings and risers.
- **Style B:** paper cut-out mixed with real images and video.
- Sung pieces use a public-domain or openly licensed recording found online first.
- **Content budget:** reusable per-language asset library, cheap image model, video only for hero moments.
- **Engagement digest:** comment drafts for the owner to post by hand.

**Education go-to-market:**
- **Outreach pipeline:** prospect lists from public directories; personalised emails sent from a separate
  warmed-up domain, 30–50 per inbox per day, with a CAN-SPAM footer; follow-ups, demo booking, pilot tracking.
  The owner approves the templates.
- **Teacher newsletter** (weekly: free worksheet, classroom activity, topic, Okiri tip; double opt-in) as the
  lead magnet. Plus a daily consumer phrase newsletter.
- **Conferences:** ACTFL convention (November; booth or session via call for proposals), regional and state
  conferences in spring 2027.
- **School sales readiness:**
  - a business entity and W-9;
  - a student privacy policy;
  - the SDPC National DPA plus state DPAs (NY Ed Law 2-d, CA SOPIPA, IL SOPPA, CT, TX);
  - FERPA school-official terms and COPPA school consent;
  - a VPAT (WCAG 2.1 AA);
  - a security overview;
  - SSO (Google, Clever, ClassLink);
  - US hosting (Supabase us-east-1);
  - an incident plan;
  - insurance;
  - SOC 2 later.

**Pricing (owner direction; final numbers are the owner's call, see `pricing-family-classroom.md` §0b):**
- **Consumer plans:** about $14.99 (limited talk) / $19.99 (more minutes) / $34.99 Unlimited (fair use 600
  min a month, with perks). ElevenLabs voices on all plans.
- **Family:** about $49.99 for 3 seats plus about $9.99 per extra seat; Kids seats included.
- **Schools:** an annual platform fee (never lifetime) plus per student, by level (proposal):
  - elementary ~$3k + $30;
  - middle ~$4k + $35;
  - high ~$5k + $40;
  - one-off onboarding fee and multi-year discounts.
- **Universities:**
  - institution-paid (~$3–5k + $30–50 per student a year), or
  - student-paid ($1.5–2.5k department fee + $79–99 per semester per student, direct or via bookstore /
    inclusive access).
- **Targets:** at least $15 profit per consumer user a month where possible; the consumer engine drives growth;
  universities are the best year-1 B2B; K-12 grows from year 2.
- Own talk pipeline cost ≈ $0.024–0.033/min vs Agents $0.085.

**Reliability (launch-roadmap.md §4):**
- Primary + standby key per provider (same account); a second provider fallback; a free last resort.
- Timeouts, retries, circuit breakers, budget caps, a health table.
- Owner alerts within minutes; key-expiry warnings; remote kill switches; Supabase point-in-time recovery.
- An hourly live smoke test.
- Failure drills before launch.

## 7. Wave briefs to launch (each: packages in parallel + verifier + deploy; use the wave-4/5 workflow script pattern in the session's workflows/scripts as the template; migration numbers reserved per wave)

- **Wave 5 (running, run wf_096bc3d6-688):** finish → verifier → deploy migrations 0029–0035 + functions → post-deploy
  runs → owner rebuild.
- **Wave 6 — reliability & money (migrations 0036–0039):**
  1. Reliability layer, all functions.
  2. Vet content not lists (#43) + seed import.
  3. Hashtag/topic follows (model, API, feed, UI).
  4. Lexicon load + pack pre-generation for every language that has data.
  5. Store mode as release default + quota application final text.
  6. Paywall: StoreKit 2, plans, family seats, entitlements sync, web checkout switch.
  7. Kiri chat screen and memory UI if missing.
  8. Hourly live smoke test + per-language acceptance suite skeleton.
- **Wave 7 — all 44 languages (0040–0043):**
  1. TargetLanguageConfig and readiness for all 44.
  2. Per-language feed sources from the seeds, captions, voices, speech routing (Agents for supported languages,
     the own recogniser for ht/ln/jam/pcm/kea).
  3. Placement for every language.
  4. Non-Latin script packs (ja, ko, zh, ar, hi, ru, el, am): reading aids, segmenters, input, fonts, RTL for Arabic.
  5. Remove every French hard-coding.
  6. The acceptance suite runs per language and gates its visibility.
- **Wave 8 — Okiri Kids + parent (0044–0047):**
  1. A second app target on the shared engine (Kids bundle ID, Kids Category build settings, no third-party SDKs).
  2. Age bands and the maturity/appeal composer rules.
  3. Bounded sessions, games, rewards, bedtime and learn-together modes.
  4. The fox character sheet and animations (owner approves the design).
  5. Kid-safe speech (on-device or own server); ElevenLabs gets our text only.
  6. Parent linking with verifiable consent; the parent dashboard (web + in-app); the family feed.
- **Wave 9 — teachers, schools, colleges (0048–0052):**
  1. Classes, rosters, roles, SSO.
  2. Teacher web dashboard with full permissions.
  3. Focus sliders in the composer.
  4. Assignments, worksheets, the class feed with moderation, live class mode, messages.
  5. The teacher AI assistant.
  6. Curriculum upload, portfolios.
  7. The college class layer, school and university billing (invoice/web).
  8. School sales-readiness documents (DPA template, VPAT, security overview, student privacy policy).
- **Wave 10 — content machine & growth (0053–0056):**
  1. Content library LB-0..3 + ingest runs 1–3.
  2. Transformation formats + Read (RD core).
  3. The social publisher live across all language accounts, plus renders (Rhymes & tales, series; owner
     approves credits).
  4. The education outreach pipeline + teacher newsletter + consumer newsletter on a sending service.
  5. Analytics dashboards.
- **Wave 11 — audit & submission:**
  1. A full audit: security, privacy, crashes, offline, accessibility, App Store + Kids Category, load test,
     failure drills, all 44 acceptance suites.
  2. Fix round.
  3. App Store materials for both apps (screenshots, metadata, review notes, demo accounts).
  4. Submit by 18 December.
- **Wave 12+ — own voice pipeline (TALK-0..10):** roll out language by language once comparable (same
  ElevenLabs voice, similar response times); fixes from review; launch.

## 8. Operating procedure each day

1. Read `docs/session-state.md` and `git log`; check the running workflow's journal.
2. If a wave finished:
   - verify (harness, lints, backend tests, pg-checks, view parse, ternary grep);
   - commit, push, fast-forward `main`;
   - deploy (esbuild bundles → byte-exact 15k-char chunks → one or two functions per deploy agent;
     migrations via apply_migration);
   - run the post-deploy steps;
   - update `docs/deploy-2026-12-08.md` (or a new dated deploy record);
   - tell the owner to rebuild in Rork, with a device checklist.
3. Launch the next wave(s) per §7 immediately; checkpoint WIP regularly; keep `docs/session-state.md` current.
4. Fix blockers without asking unless they need §9 approval. Record new decisions in `redesign-pass3-notes.md`.

## 9. Owner-only items and approvals

- **Owner actions:**
  - buy okiri.app and send the company details (legal pages build);
  - Apple Developer enrolment (individual now if the company isn't ready);
  - ElevenLabs permission and an Enterprise quote;
  - choose the pricing plans;
  - standby keys at each provider plus Azure and Deepgram accounts (Supabase secrets);
  - social accounts + Upload-Post;
  - outreach sending domain;
  - Supadata plan;
  - lawyer skim;
  - insurance before district contracts;
  - the fox's name.
- **Approvals needed before:**
  - sending any outreach email;
  - spending render credits;
  - destructive migrations;
  - rewriting a test the safety system blocked (pending: `marketing/checks/tests/test_rhyme.py` take list →
    t02, t14, t19).

## 10. Live state to remember

- `main` = 7da6a0a (wave 4 + fixes); live migrations to 0028; 29 functions; crons as in the deploy record.
- One-off jobs `captions-backfill-once` and `lesson-starter-fr-tonight` are removed by the reminders at
  02:15/02:20 UTC on 9 December.
- A check-in routine fires every 2 hours (trigger `trig_01GciZrzAWAUMFXKf2Sga2Vy`) with the current plan.

## 11. Owner console ("Okiri HQ") — the owner's home (owner, 8 Dec late night; launch item)

**Where it lives:** a private web app at `okiri.app/hq` (owner-only Supabase login + allowlist + 2FA), backed by an
`admin` Edge Function: read-only SQL views for analytics, writes only to remote config / flags / approvals, every
write audit-logged. (A Claude Artifact can mirror read-only summaries, but switches like store mode must go
through the authenticated admin function, never a page holding a service key.)

**Sections:**
1. **Overview:** revenue (MRR/ARR), profit, active users (DAU/WAU/MAU), new installs, conversion, churn, by app
   (Okiri / Kids), segment (consumer, family, school, college) and language.
2. **Unit economics:** cost per user and per feature from the quota/spend ledgers (ElevenLabs, OpenRouter,
   Supadata, YouTube units, Azure/Deepgram, Supabase, LiveKit); budgets vs caps; profit per plan; heavy users.
3. **Controls:**
   - store mode on/off;
   - every kill switch and feature flag, per language and per app;
   - rollout percentages;
   - budget caps;
   - provider routing (primary/fallback, own talk pipeline per language);
   - maintenance banner;
   - news domain verdicts and channel/outlet block lists.
4. **Health:** function errors and latency, failovers, key status and expiry dates, smoke-test results, the
   per-language acceptance suite, crash reports, cron runs, ingest runs.
5. **Content ops:** pool sizes per language, caption coverage, flagged and reported items, takedowns, library
   ingest progress, starter sets.
6. **Marketing:** per-account followers, views and engagement (Upload-Post and platform APIs); posts scheduled,
   posted or failed; the idea board and approvals; the render queue with credit costs (ElevenLabs, Higgsfield
   balances); trial-Reel winners; engagement digest drafts.
7. **Outreach CRM:** prospects, emails sent, opens and replies, AI reply drafts to approve, demos booked,
   pilots, contracts, renewals.
8. **Newsletters:** subscribers, opens, unsubscribes (teacher and consumer lists).
9. **Support and reviews:** the support@ inbox with AI reply drafts; App Store ratings and reviews with reply
   drafts.
10. **Approvals queue:** everything waiting on the owner in one list.
11. **Alerts feed** (also pushed to the owner's phone).
12. **"Ask"** box for questions about the data.

**Connections needed (owner adds keys as Supabase secrets):** App Store Connect API (sales, ratings), Stripe,
Upload-Post / TikTok / Instagram / YouTube Analytics, the sending service for email and newsletters, the
support inbox. Supabase, ElevenLabs and Higgsfield usage are already reachable.

**Wave:** builds alongside wave 9/10 (migration numbers 0057–0058).

## 12. Email addresses, inboxes and access (owner, 8 Dec late night)

**Main domain `okiri.app` (never used for cold email, to protect its reputation):**

| Address | Purpose |
|---|---|
| `hello@` | general and press |
| `support@` | app users |
| `privacy@` | data requests (legal pages) |
| `legal@` | contracts and DPAs |
| `schools@` | teachers, professors, districts, pilots |
| `billing@` | invoices, school purchase orders |
| `creators@` | creators and licensing partners |
| `noreply@` | app and system mail (sign-in, receipts, parent consent) |
| `alerts@` | provider and monitoring alerts to the console |
| `jordan@` | owner's personal address |

**Outreach domain (separate, e.g. `getokiri.com`):**
- addresses such as `jordan@` and `team@`;
- warmed up and limited to 30–50 sends per inbox per day;
- SPF/DKIM/DMARC set up;
- replies forward into `schools@`.

**Newsletters:** sent from `news@okiri.app` (consumer) and `teachers@okiri.app` (teacher list) through the
newsletter service (Buttondown/Beehiiv), with its own DKIM.

**Setup:**
- Receiving: Cloudflare Email Routing (free) on both domains.
- Sending as these addresses: a mailbox provider (Google Workspace or Fastmail), or Resend/Postmark for system
  and outreach mail.
- SPF, DKIM and DMARC on every sending domain.

**Claude access to read and draft:** every inbound address is also copied by a Cloudflare Email Worker into a
Supabase `inbox_messages` table (sender, subject, body, thread, labels; service-role only; 1-year retention;
covered by deletion and privacy rules). The owner console and every session read the mail there, draft replies
for approval, and send approved replies through the sending service. Alternative: Google Workspace plus a Gmail
connector in Claude. Owner actions: create the domains/mailboxes and save the sending keys as Supabase secrets.
**Build:** the inbox worker + table go in wave 6 (with reliability), the reply drafts in the console (section 11).
