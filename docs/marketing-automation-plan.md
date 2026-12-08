# Marketing automation plan and analytics map

Owner-run for the first two months, then possibly an agency (owner decision, 8 December 2026).
This document describes:
- what runs on its own, and on what schedule;
- what needs the owner;
- how every useful number is tracked.

Related documents: `docs/social-posting-services.md` (Upload-Post), `docs/growth-plan.md`,
`docs/redesign-pass3-notes.md` (the marketing decisions) and `.claude/skills/social-*` (the
video and carousel skills).

## 1. The parts

| Part | What it does | Runs on |
|---|---|---|
| **Scout** | Finds material for each language: viral clips, news (the app's own news pipeline), discover stories, film dubs, famous sports moments, the frequency-list phrase backlog, and questions in comments | Scheduled cloud task |
| **Studio** | Turns material into videos (six types plus dubs, sports and pronunciation traps), carousels, phrase pages and newsletter issues, with 2–3 hook versions | The social pipeline (`marketing/`) |
| **Checker** | Two independent language reviews, a fact check, a sensitive-topic filter, a rights tier, frame-by-frame QA, a duplicate check | Inside Studio; nothing publishes without passing |
| **Review page** | Shows one day's batch per account. Approve or reject each item, or the whole batch, in one tap | A private web page |
| **Publisher** | Schedules approved items to TikTok, Instagram and YouTube Shorts through Upload-Post at each account's best times, sets the AI and branded-content flags, and blocks duplicates with an idempotency key | Scheduled task |
| **Listener** | Watches Reddit, Quora and post comments for questions Okiri answers, and drafts helpful replies | Scheduled task |
| **Engagement digest** | 15–25 posts by other accounts per language account, each with 3 checked brand comments, for the owner to post by hand (§14) | Scheduled task; the owner posts |
| **Site** | `okiri.app` with a folder per language: phrase pages, frequency lists, the vocabulary quiz, tracked links | Static hosting, rebuilt by the pipeline |
| **ASO kit** | Keywords per storefront, custom product pages per language, screenshots, in-app events | Prepared by the pipeline; the owner uploads |
| **Analytics** | Collects every number in §5 into one weekly report and a live dashboard | Supabase plus a scheduled task |
| **Guard** | Pauses an account and alerts the owner on a takedown, copyright claim, login expiry or a spike of "this is wrong" comments | Webhooks from Upload-Post plus checks |

## 2. Daily cycle (times in the owner's time zone; adjustable)

| Time | What happens | Owner input |
|---|---|---|
| 05:00 | **Scout** gathers material per active language. Yesterday's comment questions become comment-reply candidates. | None |
| 06:00 | **Studio** makes each account's posts: about 2 videos and 1 carousel each, with hook versions. **Checker** runs every check. Failures are dropped or redone. | None |
| 07:00 | **The review page is ready.** A notification says "Today: 9 items across 3 accounts". | **Stage 1:** approve the batch (~5–10 min). **Stage 2:** only news and flagged items (~2 min). |
| Through the day | **Publisher** posts each item at its account's best time. Posts are staggered across accounts so they never look like spam. | None |
| 08:00 | **Listener digest:** 5–15 Reddit and Quora threads with a drafted reply each. | Post the replies you like, yourself (~10–15 min). Nothing posts to Reddit automatically. |
| 09:00 | **Site:** 10–20 new phrase pages per language pass the checks and go live. A random sample is flagged for you to spot-check. | None (optional spot-check) |
| Continuous | **Guard** watches post status and comments. | Only when alerted |
| Daily (stage 2) | **Newsletter:** a daily phrase email goes out. | None |

## 3. Weekly cycle (Monday morning)

| What | Output | Owner input |
|---|---|---|
| **Performance report** | Per account, type and hook: views, completion rate, shares, saves, follows, profile visits, link clicks, App Store page views, installs, sign-ups, trials, paying users. What worked, what didn't. | Read (~10 min) |
| **Mix tuning** | Automatically shifts each account's type mix, hooks and posting times towards what worked, within limits. | None |
| **Promotion proposals** | The top 2–3 posts per account to promote, with a suggested budget and the expected cost per install. | **Approve the spend** |
| **ASO check** | Keyword rankings per storefront, and proposed keyword and screenshot changes. | Approve. Keyword-field changes ship with the next app version; promotional text and custom product pages can change any time. |
| **Search report** | Google Search Console impressions and clicks per page. Weak pages get rewritten automatically. | None |
| **Health** | Account status, logins about to expire, credits and spend against budget. | Re-log a login if asked |

## 4. Monthly cycle

- **Strategy review:** a one-page summary of what grew, what didn't, cost per install by channel, and recommendations. Owner: ~30–60 min.
- **New language accounts** go live as languages launch in the app. Owner: create the accounts and log in once.
- **Quality audit:** 20 random published pieces per language re-checked in depth. Any miss tightens the checks.
- **App version:** batch the keyword and screenshot updates into the month's app release, and plan in-app events.
- **Outreach batch:** press and community targets (diaspora media, student associations, newsletters) with drafted pitches. Owner sends them.

## 5. Analytics map: every number we track

### 5.1 The funnel, end to end

```
Post seen ─► profile visit ─► link click ─► App Store page view ─► install ─► first session
   ─► first save (sign-up) ─► trial ─► paid ─► still learning at day 7 / day 30
```

| Stage | Metrics | Source | How it's attributed |
|---|---|---|---|
| Reach | Views, watch time, completion, shares, saves, comments, follows, profile visits | Upload-Post analytics API (TikTok, Instagram, Shorts) | Per post, so per account, type and hook |
| Click | Link clicks | Our redirect `okiri.app/go/<account>` (logged, then sent on to the App Store) | Per account and channel |
| Store | App Store impressions, product page views, conversion rate, downloads by source (search, browse, web referrer, app referrer, campaign) | App Store Connect analytics (campaign links `ct=<account>`, custom product page per language), pulled by its reporting API | Per campaign and page |
| Search ads | Taps, installs, cost per install by keyword | Apple Ads reporting, plus AdServices attribution in the app | Per keyword |
| Install source (in the app) | "Where did you hear about Okiri?", asked once and optional during onboarding, plus the AdServices token for Apple Ads installs | Our events (v2) | Per user, privacy-safe |
| Activation | First video watched, first word tapped, first card answered, first lesson started, minutes in the first session | Events v2 (already built) | Per install source |
| Sign-up | Account created at first save | Supabase auth plus events | Per source |
| Revenue | Trial start, conversion, renewals, cancellations, refunds, revenue | App Store Server Notifications → a Supabase function | Per source and plan |
| Retention | Day 1, 7 and 30 retention, weekly active learners, sessions per week | Events v2 | Per source and language |
| Learning proof | Concepts mastered, words proven, placement progress over time | The engine (proven mastery, FE-6) | Per language and level; feeds "proof Okiri works" claims |
| Product health | Feed mix (comfort / stretch / learning), skip rate, flow success, crashes | Events v2, FE-1 metrics, crash logs | Per release |
| Cost | Per video (voice, AI, images), LLM spend, tools, ad spend | Vendor usage plus our logs | Cost per install, customer acquisition cost and payback per channel |

### 5.2 The few numbers that matter most
- **North star:** weekly active learners: people who did at least 3 learning moments in a week.
- **Growth:** installs per week by channel, and the cost per install where money is spent.
- **Money:** trial-to-paid rate and revenue per install, by channel.
- **Proof:** concepts mastered per active learner per week.

### 5.3 Privacy choices
- **No advertising SDKs and no tracking across apps (IDFA).** So no "Allow tracking?" prompt and a clean privacy label.
- **Attribution is aggregate and privacy-safe:** App Store campaign links, Apple's AdServices token for Apple Ads, our own redirect counts, and the optional "where did you hear about us?" question. If we later advertise heavily on TikTok or Meta, add AdAttributionKit then.
- **Account deletion removes the learner's events,** as the beta plan already requires.

### 5.4 Where you see it
- **A private growth dashboard,** live, built on the data in Supabase: the funnel, channels, retention, revenue, learning proof and costs.
- **The Monday report:** the same numbers with commentary and recommended changes.

## 6. What needs the owner

| How often | Task | Time |
|---|---|---|
| Once | Buy the domain. Create email aliases, a password manager and 2FA. Create the social accounts and use them by hand for a few days. Sign up to Upload-Post and connect each account. Set up App Store Connect campaign links and custom product pages (pipeline-prepared). Verify the site in Google Search Console. Add the API keys through the secure forms. | A few hours, spread out |
| Daily (stage 1) | Approve the batch; post the Reddit and Quora replies you like; post the brand comments you like (§14) | ~25–40 min |
| Daily (stage 2) | Approve news and flagged items; post replies | ~10 min |
| Weekly | Read the report; approve promotion spend and ASO changes | ~20–30 min |
| Monthly | Strategy review; send outreach pitches; ship the ASO changes with the app release | ~1 h |
| When alerted | A paused account, a takedown, an expired login | Minutes |

**Never needs you:** scouting, making, checking, scheduling and posting approved items, new phrase pages, the newsletter (stage 2), mix tuning, reports and monitoring.

## 7. Build order

1. **Analytics foundation** (no domain needed):
   - App Store Server Notifications;
   - the onboarding "where did you hear about us?" question;
   - AdServices attribution;
   - the funnel tables and views in Supabase;
   - the dashboard.
2. **ASO kit:** keywords per storefront, custom product page copy, screenshots from the pipeline.
3. **Publisher and review page,** Upload-Post integration (needs the accounts and the key).
4. **Listener digest.**
5. **The domain, then:** the site skeleton, tracked links `okiri.app/go/...`, the vocabulary quiz, then phrase pages, starting with Lingala and Haitian Creole.
6. Shorts, Pinterest and the newsletter.
7. **Stage 2 automation,** once three weeks of stage 1 show the checks miss almost nothing.

## 8. The content system (owner, 8 December 2026)

**Kept separate from the app.** Marketing content never feeds the app's lessons or feed.

**Social posting per account per day:** make 6–8 videos, rotating the styles; post the best
3–4 plus 1 carousel. The rest go to YouTube Shorts, Pinterest, promotion candidates, comment
replies and the backlog. Raise the volume per account from the data.

**One teaching moment, many uses** (they link to each other):
- the video;
- the carousel;
- the site page (with the video embedded);
- the Pinterest pin;
- the newsletter item.

**Added to the site each day, per language:**
- 15–20 phrase and word pages;
- 1 scenario page (dialogue with audio, the key phrases, a mini quiz);
- 1 daily challenge game with a shareable result grid;
- discover articles (below);
- quizzes on a rotation.

**Web quizzes:** fun and searchable, specific to each language. Personality quizzes ("which
French city are you?"), accent guessing, real-or-made-up words, "you already know N words",
proverb quizzes, name pronunciation, and useful tools. Every result ends in a shareable card.

**Discover articles:** the discover pipeline's stories (e.g. the football legend) become site
articles:
- real images with credits;
- one page with a level switch (A1 → native) and a bilingual toggle;
- tap-a-word translation;
- audio narration;
- the short video embedded;
- a word list and a quiz at the end.

These are graded readers ("easy French stories").

**"How do you say…?":** the site's search box records what people ask. Every answered question
becomes a public page with:
- a direct answer at the top;
- audio and real examples;
- structured data.

That is what Google and AI answer engines (ChatGPT search, Perplexity, AI Overviews) find and
cite. Questions we can't answer yet become the next day's pages.

**Also agreed:**
- data stories for press and backlinks;
- the holiday and event calendar;
- free resources for teachers (heritage-language schools first);
- weekly YouTube compilations;
- automated longer YouTube breakdowns: a viral clip line by line, a news broadcast explained,
  a graded story in slow speech.

## 9. Day-ahead idea board, backlog and posting caps (proposed, 8 December 2026)

**The flow:**
1. **Evening:** the board pitches about 3× tomorrow's slots per language. Each idea card shows:
   - the type and a source preview;
   - the teaching moment and the hook line;
   - a predicted score;
   - risk flags (rights, sensitive, can or can't be promoted).
2. **The owner picks** on a phone-friendly swipe page: post, star (to the backlog) or skip.
3. **Only picked ideas are produced and checked** overnight, with about 30% spares.
4. **Posting happens the next day** across all channels, within the caps.

**The backlog:**
- Starred and unpicked high scorers are kept.
- Evergreen ideas never expire. News expires in 24–48 h; trends in about 3 days.

**Auto-fill** applies if nothing is picked by the cutoff:
- the backlog fills first: starred ideas, then the top evergreen, low-risk ideas;
- news and sensitive items are never auto-filled;
- top languages are curated by the owner; long-tail languages run on autopilot with evergreen,
  low-risk ideas only.

**A fast lane for news and trends:** a midday ping for same-day items.

**The editorial taste model:** the owner's picks and skips, plus how each post performs, train
the idea scorer, so auto-fill converges on the owner's taste.

**Quality:**
- every type is scored against a rubric (hook, clarity, accuracy, pacing) by a judge, against a
  golden set of approved examples;
- the existing checks run;
- a monthly deep audit;
- formats that keep underperforming are retired.

**Daily caps per account** (hard limits come from the research docs and change, so they are
re-checked monthly):
- **TikTok:** 3–5 posts (hard cap about 15).
- **Instagram:** 1–3 Reels plus 1 carousel (API cap 50).
- **YouTube:** 1–2 Shorts, plus 1 long video a week (the API quota limits uploads).
- **Pinterest:** 5–10 pins, spread through the day.
- **Site, per language:**
  - a new domain ramps up from 5–10 pages a day to 15–20;
  - 1 scenario page;
  - 1 daily game;
  - 1 article.
- **Newsletter:** at most 1 a day per language list (or a weekly digest option).
- **Reddit:** human only, 1–3 helpful contributions.

## 10. Volumes decided (owner, 8 December 2026)

**Per account per day.** These are the starting points; strict analytics per format then adjust
them.
- **TikTok:** 6 videos plus 2 photo carousels. Brand-new accounts ramp up from about 3 to 6
  over their first two weeks, so they aren't flagged as spam.
- **Instagram:** 3 Reels plus 1 carousel to followers. On top of that, a high volume of
  **trial Reels**, which are shown only to non-followers. The owner's idea is up to about 50; we
  start lower and scale from the data (see the reply).
  - Trial Reels are the testing ground. Winners are shared to the main grid, then go to Shorts,
    then become promotion candidates.
- **YouTube Shorts:** 1–2 days behind Instagram and TikTok. Only the best performers are posted,
  picked from analytics.
- **Pinterest:** 10 pins, spread out.
- **Site:** about 20 pages per language per day, and every page must be worth something. There
  are no single-phrase pages: substantial page types only (below). Discover articles are the
  centrepiece.
- **Newsletter:** 1 a day.
- **Reddit and Quora:** later; then about 25 suggested threads a day to comment on.

**Discover articles and the app:** the marketing pipeline runs separately, but its articles can
later seed or serve as a foundation for the app's discover pieces.

**Site page types** (a daily mix per language of about 20):
- 2 discover articles (graded, with a level switch);
- 6 "ways to say" pages: one meaning, 5–10 real ways to say it from casual to formal, with audio,
  examples and common mistakes;
- 3 word or slang deep dives (every use of a core word, or an idiom with its origin);
- 2 scenario guides (a dialogue with audio, key phrases, a mini quiz);
- 2 clip breakdowns (an embedded video, line by line);
- 1 grammar-in-real-speech page (e.g. *on* vs *nous*);
- 1 comparison or culture page (e.g. France vs Québec, holidays);
- 1 daily game;
- 1 quiz or tool;
- 1 teacher resource or data page (weekly cadence, rotating).

## 11. Trial Reels as the format lab (owner, 8 December 2026)

Instagram trial Reels (shown to non-followers only) are used to test formats rather than to
post more ideas. Each day about 10–15 picked ideas each get 2–3 variants: a different hook, cut,
format or ending (loop or question). That gives about 30–35 trial Reels. The variants mostly
reuse one narration track, so the extra voice cost is small.

The winners per idea, and the patterns across ideas, feed:
- the main grid;
- TikTok;
- Shorts;
- promotion;
- the idea scorer.

**Build the whole pipeline now,** with checks and audits specific to each content type: videos,
carousels, site page types, quizzes and games, articles, the newsletter, pins and Shorts.

**The Expo app is retired.** Its three legacy Supabase functions (`converse`, `gemini-converse`,
`gemini-live-token`) were replaced on 8 December by stubs that require auth and return 410
Gone. The MCP has no delete call, so the owner can delete them in the dashboard. The Gemini key
the old token function exposed must be rotated.

## 12. Long-form series (proposed, 8 December 2026)

**References from the owner:**
- **Story-time** (Ray William Johnson style): 5–9 minutes. A narrator tells a true story with a
  cut every 2–4 s to illustrated scenes, real footage and screenshots. Suspense, a cliffhanger,
  "Part 1/2".
- **Explainer** (Zevi style): 4–8 minutes. A persistent red series-title banner, real archival
  images, maps and diagrams in the top half, big centred captions, and history told as funny
  dialogue between countries and people ("Japan said: oh boy…").

**Okiri's version:** faceless at first, with no character. The visual panel fills the screen.
Human hosts per language may come later via creators.

**Formats:**
1. **Language-origin explainers:**
   - Why French counts in 4×20;
   - How Jamaican Patois was born;
   - Why Congo speaks Lingala and French;
   - Why Spanish has two words for "you".

   Characters' lines are spoken in their own language, with subtitles.
2. **History told in the language:** e.g. the Haitian Revolution with French and Kreyòl dialogue.
   It works as a series with parts.
3. **Lost in translation:** famous mistranslations and brand fails abroad, fact-checked; myths
   are labelled as myths.
4. **Story mode:** a graded long story told in easy target language: the long version of the
   discover articles.

**A language beat about every 45–60 s:** a tapped line with a card. Every episode ends with a
recap: "5 phrases from this story".

**Rules:**
- real people appear only through real archival or public-domain images, never as AI likeness;
- AI illustrations are for generic scenes only;
- multi-voice ElevenLabs for the characters' lines;
- two-source facts;
- the full language gate.

**Distribution:**
- YouTube: the full 6–10 minutes.
- TikTok: 2–3 parts, with a cliffhanger to drive follows.
- Instagram trial Reels: the best 60–90 s cut.
- The site: the episode becomes an article.

**Cost:** about 6–10k voice credits per episode; start with 1–2 per week on the main accounts.

**Pacing (owner, 8 December 2026):** episodes are as long as their content, never padded: the point by ~10 s, no
dialogue back-and-forth without new information, no AI-sounding punchlines, an editor pass before any voice credit
(§15). The explainer pilot went from 243 s to ≈ 131 s.

**Decided (owner, 8 December 2026):**
- Long-form is faceless.
- The pilots are "Why French counts 4×20" (explainer) and "The Haitian Revolution, Part 1"
  (story).
- The owner asked for one explainer and one story a day per language account. The cost estimate
  is in the reply, and a phased volume is recommended.

## 13. Build first, volume later; per-language content; reuse in the app (owner, 8 December 2026)
- **Now:** build all the plumbing so the full pipeline works end to end. Posting frequency and
  volume per language are decided later from data.
- **Every language gets its own, culturally appropriate content.** A few universal viral clips
  may be adapted into many languages, but most material is native to each language: its own
  artists, news, stories, humour and creators. The scouts and the idea board are per language.
- **Reuse in the app (reverses the earlier "marketing stays separate"):** finished marketing
  content, long-form episodes included, can surface in the app from official Okiri accounts.
  Those accounts are split into sections (Okiri, Okiri News, Okiri Sports, Okiri Stories…) and
  shown in the feed like any creator. This needs an engine ticket: an "official Okiri source" in
  the clip pool and candidates, with its own taste signal.

## 14. Engagement digest: comments by hand (proposed, 8 December 2026)

**What it does.** Each day, for each language account, the pipeline finds 15–25 posts by *other* accounts and
drafts 3 comments for each, in the account's voice: funny and cheeky, brand-in-the-comments (the owner's example,
on a post complaining about Duolingo: "smh can't relate over on this side"). The mix per account is set in config:
complaints about other apps or old-school learning (streak guilt, "3 years of Spanish and froze when the waiter
talked"), language memes and relatable struggles, viral clips in the target language (a funny comment can teach the
slang), and learner wins (we hype them up). Code: `marketing/engage/`; skill: `social-engage`.

- **Where the posts come from:** links the owner pastes (TikTok or Instagram), Instagram's official hashtag search
  (at most 30 unique hashtags per 7 days per account, enforced in code), and what the Scout already found. Nothing
  new is scraped.
- **What is never touched:** people who may be under 18 (when unsure, skip), sensitive or tragic topics, politics,
  and posts where a comment would pile on a person.
- **What every comment must pass:** no links; no "download us" or app-store talk unless the post asks for app
  recommendations; jokes about the shared experience, never factual claims about competitors ("doesn't work",
  "scam", stats); never mocking the poster; never a line the account already used (exact or near); the platform's
  length cap. Lines with target-language words go through the two independent language reviews; English-only lines
  skip them.
- **The voice** is a per-account config (`marketing/config/voice/<lang>.json`): French a bit dramatic, snobbish and
  proud; Haitian Creole warm and playful; others a friendly default. It is a **draft** for the owner to refine.
- **Learning:** picks, edits and skips train the same kind of taste model as the idea board; when analytics can
  credit profile visits or follows to a comment, that trains it too (not connected yet).

**The human-posts rule, and why.** A person posts every comment, from the account's app. Instagram's API cannot
comment on other accounts' posts, and TikTok has no API for commenting on others' videos. Posting through browser
bots or unofficial APIs breaks both platforms' terms, and new accounts doing it get banned. So the code only finds,
drafts and checks; it has no posting code at all.

**The owner's daily part: about 10–15 minutes.** On the morning review page, under "Comments to post by hand", per
account: tap the option you like (edit it if you want), Copy, "Open in TikTok/Instagram", paste and post, then tap
Posted; or Skip. Paste interesting TikToks you see during the day with `node engage/run.mjs paste` (or ask the
session), and they come first the next day.

## 15. Rhymes & tales, and faster, less AI-sounding videos (owner, 8 December 2026)

**Pacing and writing, every format** (feedback on the series pilots: the paper cut-out look works, the pacing and
the punchlines do not). The rules live in `.claude/skills/social-engine/SKILL.md` ("Writing and pacing", "Editor
pass") and are enforced by the pacing gate (`marketing/checks/gates/pacing.py`, thresholds `checks.pacing`):
- the point lands by ~3 s in a short and ~10 s in long-form; never 25–30 s of set-up;
- no dialogue exchange runs past 6–8 s without new information; every line teaches, advances or genuinely lands;
- narrator 165–185 wpm (fail under 145 measured), a visual change every 1.5–3 s in shorts;
- no AI-tell punchlines ("That's not X, that's Y", "Plot twist:", "Imagine…", explained puns, agree-then-add-a-fact,
  over-neat callbacks); fewer jokes that are better: specific, observational, character-true, understated;
- an independent **editor pass** after the language review and before any voice credit cuts 20–30 % of our words,
  rewrites or deletes AI-sounding lines and checks the time to the point; recorded in the script;
- a CC0 music bed is always on for formats with our own audio, plus rate-limited cues (a sting on card opens, a
  riser on reveals; our own synthesised sounds).
- The explainer pilot was re-edited (revision 2): 243 s → ≈ 131 s, the point at ≈ 8 s, 20 of 24 voice takes reused
  from revision 1 (sped up 1.1×), 4 new takes ≈ 282 credits.

**Rhymes & tales** (skill `social-rhyme`): each language's own nursery rhymes, songs, fables, poems, proverbs and folk
tales, 45–90 s, in the paper cut-out style: a hook, the piece performed with target-language captions and a literal
gloss per line, what it really means, where it comes from (two sources, hedged).
- **One asset, two uses:** posted to TikTok / Reels / Shorts and, from its YouTube upload, written into the app as an
  official Okiri item on the Okiri Stories account (`publish/official.mjs` → `rpc/upsert_official_item`, §13 and
  migration 0023). No separate app build.
- **Rights:** public-domain or traditional texts and melodies only, copied verbatim from a cited source (Wikisource,
  Gutenberg, archive.org, a national library), never from memory; our own performance; never a commercial recording;
  source and licence recorded per item. Sung pieces need a public-domain melody and our own arrangement.
- **Language:** the sourced text is never rewritten; the glosses, meaning and narration go through the two language
  reviews; non-standard languages keep the ⚠ native-review block.
- **Sensitive origins** (violence, sexual content, slavery) go to the owner one by one.
- **Backlog:** `marketing/ideas/data/rhymes/<lang>.json` (French 12 verified candidates; Haitian Creole, Spanish and
  German 3–5 each), pitched by the `rhymes` scout. Pilot: *Le Corbeau et le Renard* (≈ 80 s, ≈ 1,025 voice credits and
  ≈ 11 image credits when produced).
- **Open:** Shorts are capped at 60 s in the publisher config (YouTube allows 3 min); how sung pieces are performed;
  how to handle sensitive classics.
