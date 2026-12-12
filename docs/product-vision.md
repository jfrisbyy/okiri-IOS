# Okiri: full product vision (the end state)

Version 1 · 12 December 2026 · consolidated from the repo's product docs and the owner's decisions to date.

## How to use this document (for Codex and any reviewer)

This describes **what Okiri should be when it is finished**, not what exists today. Every feature carries a
status tag so a gap review can start straight away:

- **[built]**: code is on `main` (it may still be undeployed or switched off; see §17).
- **[partly built]**: some of it is on `main`.
- **[designed]**: a spec exists, no code.
- **[idea]**: discussed, not specified.

Sources are named in brackets. Where two documents disagree, the newer owner decision wins. Remaining
conflicts are listed in §16. The current state of `main` and production is in
`docs/consolidation-2026-12-12.md` and `docs/session-state.md`.

**The task for a gap review:** for each section, compare the end state with the repo (code, migrations, tests,
deploy record). List what is missing, wrong or unverified. Size it. Order it by what blocks the release train
(§14).

---

## 1. Vision

**Okiri teaches a language through the real world.** You learn from the videos, news, stories, songs and
conversations people actually consume in that language. Every word is tappable, and an engine quietly turns
what you watch into a proven, structured course.

- **The feeling: TikTok.** It opens straight into a beautiful, instant, endless feed. There is no homework
  screen, no hearts, no guilt.
- **The substance: a real course.** CEFR A1 to C2 with a concept map. Mastery counts only when it is proven.
  Speaking and conversation practise with an AI that sounds human. Measured progress.
- **Everyone, every language.** 44 target languages and six interface languages. A separate Okiri Kids app for
  everyone under 18. Teachers, schools and parents on the web.
- **Built and run by AI.** Content, lessons, checks and operations are generated and verified by AI. No native
  reviewers, no paid human panels, no human voice recordings. The voices are ElevenLabs.

**Competitive frame:** Okiri competes with Duolingo and Babbel, not with social networks. It is not a social
network and never hosts its own social posts.

## 2. Principles and hard rules (binding everywhere)

1. **Feed first.**
   - The app opens into a live feed with no account and no questions.
   - The first card shows within 1 s.
   - Swipes never show a spinner or a broken video.
   - Cards are image-led and striking. [launch-handoff §4]
2. **Learning is invisible but real.**
   - Any word anywhere can be tapped.
   - Lessons and practice are mixed into the feed and adapt without asking.
   - Never show "you understood N%", dual subtitles, known-word highlighting or a context line on videos.
     [redesign-pass3-notes]
3. **Mastery must be proven.**
   - Watching never counts, and a missing tap is not evidence.
   - Mastery needs about 85–90% recent accuracy, at least 4 observations on 2 different days, recognition plus
     recall, and production where a concept is productive.
   - Mastery can slip ("needs a refresh"). The displayed level never drops.
4. **No guilt mechanics.** No daily goals, hearts or time-based unlocks. A streak stays, without guilt.
5. **Do not invent target-language text.**
   - Every target-language line comes from a cited source or from checked generation: an LLM judge, rule checks
     and learner reports. "Do not invent French" applies to every language.
   - If nothing honest can replace a human step, the item or feature is withheld.
6. **Rights first.**
   - Video is embed-only.
   - Books are public domain or CC only.
   - News and Discover text is always Okiri's own rewrite, credited: "Okiri summary · source: X".
   - A takedown removes every derivative within 48 h.
7. **Privacy by placement.**
   - Learner-specific models (taste, level, calibration, known words) run on the device.
   - Third parties see content, never learner data.
   - Children's data never reaches any third party.
8. **No engine code names a language.** Everything is keyed by language code.
9. **Two apps only.**
   - Okiri is 18+.
   - Okiri Kids covers everyone under 18, high school included.
   - Teachers and parents use the web, plus an in-app family area.
10. **Okiri has no mascot.** Kiri is a voice and text tutor. The fox belongs to Kids only.

## 3. The product family

| Product | Who | What | Status |
|---|---|---|---|
| **Okiri** (iOS) | Adults 18+ | Feed-first learning app, 44 languages | partly built (French wired) |
| **Okiri Kids** (iOS) | Under 18, in bands | Bounded daily adventure, games, guided talk, parent controls | partly built (v1 code, undeployed) |
| **Okiri for Schools** | Teachers, schools, districts, colleges | `okiri.app/teacher`, class layer, live class mode, dashboards | partly built (adults-only backend held) |
| **Okiri for Families** | Parents | In-app family area plus `okiri.app/parent` | partly built (Kids parent area) |
| **Okiri HQ** | Owner | `okiri.app/hq` console: metrics, spend, health, switches, approvals | built, not deployed |
| **okiri.app** | Public | Marketing site and SEO pages per language, legal pages | partly built |
| **Marketing engine** | Owner | Per-language social accounts, Studio formats, newsletter, pins | built, dry-run only |

---

## 4. Okiri (18+): the learner experience

### 4.1 First open, guest and account [built]

- The learner picks their native and target language, then lands in the feed as a guest.
- After about 60 s of active use: "Create an account to save your progress". It is dismissible, comes back at
  growing intervals, and stops after 4 asks.
- Everything done as a guest merges into the account. Sign in with Apple. [first-open.md]
- **Starter feed:** a curated A1/A2 starter set (about 36 per band, each ≤45 s), a very easy first learning card,
  stories, discover and gentle news. Over stages 0–2 the starter set gives way to interest-driven items.
- **Guests see every card kind** (owner, 11 Dec). Cards whose action needs an account ask to sign in when tapped.

### 4.2 Placement and level [partly built]

- The learner chooses "Take a placement test" (3–5 min, adaptive, can be skipped, never a gate) or "Let Okiri
  figure it out" (continuous placement). The ring reads "Finding your level" until confident, or for up to 7 days.
- **The level check (D1, approved):**
  - a belief over levels, fed only by cold items;
  - 5 a day in week one, then 2 a day, then 1 every 4 days;
  - the level changes only at 80% belief;
  - it runs inside Foundation too. [built]
- On-demand level checks one band up. A heritage check for heritage learners. [designed]
- Calibrated placement pools of about 1,000 items per language. [designed]

### 4.3 The For you feed [partly built]

- The server nominates about 150 candidates from these sources (shares fixed per source):
  interest, adjacent, trending, fresh, explore, search, vocab, follows, news, discover, reverse, official,
  starter.
- The phone scores them with a value model:
  - completion, like, save, share, skip and not-interested;
  - learning value from known-word coverage;
  - fresh and load terms.
- It re-ranks after every swipe.
- **Mix:**
  - about 55–60% comfort (95%+ known words);
  - 25–30% stretch;
  - 15–20% learning cards (about 20% at A1, 15% at C2);
  - a flow controller targets about 85% success;
  - the first card after Today is media.
- **Chrome:**
  - source pill;
  - a details sheet: why you're seeing this, Not interested, Too hard / Too easy, "How was the level?";
  - a right rail with like, save and more, and no counts anywhere;
  - Show again later;
  - sideways scrub for speed (0.5–1.5×).
- **Navigation (native kit, newest):**
  - avatar top-left opens a popover: My learning, Library, Talk, Speak, languages;
  - a centred selector: Personal or class, For you / Following, formats;
  - one Search top-right;
  - warm paper, deep green and peach. [design/native-kit]
- **Settings:**
  - format filters: videos, news, discovery, stories, micro lessons, music, speaking;
  - Chill ↔ Push me;
  - a learner-set daily order (journal → news → lesson → media). [designed]
- **Context:** time and motion signals, opt-in. A hands-free "car mode". [idea]

### 4.4 Card types

| Card | What it is | Status |
|---|---|---|
| Short | A vertical video played whole | built |
| Clip | A window from a long video chosen per learner ("moments", "Keep watching from here") | built |
| Reverse video | A familiar native-language clip with checked AI target subtitles, labelled "EN → FR". About 35% of video at first, falling with level | built (0 subtitles live: bug) |
| News | A real story rewritten at the learner's level, with the outlet's photo, the headline sandwich and a magazine reader | built |
| Discover / Story | Agent-researched, credited originals (recipes, history, trivia, short stories) | built |
| Micro lesson / packs | 1-minute concept, word, phrase or scenario packs from the shared library | built |
| Quick check | A word met or saved, with 3 options | built |
| Comprehension check | 2–3 questions after a watched or read item, never after a fast skip | partly built |
| Today | Pinned daily card: continue, Mix it up, reviews due, level ring, highlight, Kiri's message | built |
| Progress | Concept mastered, the week's words, level-up, a slipping concept | built |
| Talk scene | Incoming-call scenario (Pick up / Decline), runs inside the post | built |
| Text scene | Message thread answered by typing or suggested replies | built |
| Speak prompt | Opens the speaking journal in the post; at most once a day unprompted | built |
| Say it | Repeat practice, never scored | built |
| Reading cards | Passage, quote, read-along, comic strip, storybook page, continue reading | designed |
| Music | Music videos with normal captions, tagged Music; follow artists; chorus windows; fill-the-gap checks | partly built |
| Official Okiri | Okiri, News, Sports and Stories accounts (marketing shorts, rhymes and tales); ≤4% of the feed | built |
| Audio post | Song or episode, audio only | designed (no producer) |
| Posts from X | Screened real posts per language; report and hide | designed, paused (§13) |

### 4.5 Player and tap-to-learn [built]

- **Our own player with a caption overlay** (owner direction, 11 Dec). Store mode is a server switch in HQ (§12).
- One visible card owns the player.
- Portrait fills the screen. Landscape shows captions below plus an expandable transcript.
- **Tapping:**
  - tap a word, or drag across a phrase;
  - the word sheet shows meaning in context, pronunciation, Say it, an example and Practice (a 3-item drill);
  - playback pauses.
- Captions are shared pool captions, served signed-out, so guests get tappable captions. With no captions yet,
  the card shows "captions loading/unavailable" and never the store layout.
- The English line under captions is off by default. [built]

### 4.6 Library and review [built]

- **Library:** words, phrases, concepts (with mastery state), saved clips, named review sets, and a Books segment
  [designed].
- **Review:** a swipe stack (right "knew it", left "again") on an FSRS scheduler.
  - Lenient grading notes close answers.
  - Diacritic swaps count as wrong.
  - Per-learner FSRS fitting at about 1,000 reviews. [idea]

### 4.7 Learn, curriculum and lessons [partly built]

- **Learn is a launchpad.** In order:
  1. level ring and streak;
  2. Continue and Mix it up;
  3. practice tiles: Speak, Talk, Text, Read, Listen, Review;
  4. tools: Translate, Tenses, Accent, Idioms, Scenarios;
  5. Library;
  6. "See your path".
- **Curriculum:**
  - CEFR A1–C2 concept maps for all 44 languages;
  - frequency-first vocabulary (about 1k / 2k / 3k / 5k / 8k+ lemmas);
  - recognition-only concepts where a language has them.
- **Lessons are generated, not hand-built.** Each lesson is made per need (concept, unknown words, errors,
  interests, native language), checked by an LLM judge plus rules, and reused from the shared library.
  - Lessons and the feed are equal paths to level-up.
- **Level-up:** every concept of the band mastered, plus enough of the band's core words proven.

### 4.8 Speak and pronunciation

- **Speaking journal [built]:**
  - a prompt, then the learner talks or types freely, with no stop button;
  - a soft ring at 5 min, a hard cap at 10;
  - the only live aid is a quiet bridge when the learner falls back to their native language;
  - a 2–4 item recap follows;
  - errors become concept evidence, and native-language fallbacks become targets;
  - a speaking-style model learns how the person talks;
  - "Hear yourself over time" in the profile.
- **Pronunciation card [partly built]:**
  - sound-by-sound, tone and cadence feedback against native pitch and rhythm;
  - Omnilingual/MMS-based scoring;
  - never counts toward level.

### 4.9 Talk, Kiri and scenes [partly built]

- **Kiri** is one persistent tutor with visible, deletable memory. Journals feed the memory only on opt-in.
  - Reached from Today and from notifications.
  - Starts mostly in the learner's language and ramps to target-only.
  - The chat screen and memory UI are designed.
- **Scenarios and missions** are target-language only. The character stays in role, the goal is judged, and
  scenarios unlock by level.
- **Live calls:**
  - no corrections during the call; a full analysis afterwards;
  - "speak slower";
  - routing: ElevenLabs Agents where supported [live], then Okiri's own pipeline (LiveKit, STT, LLM, ElevenLabs)
    for every language [designed];
  - plans differ by talk minutes, never by voice quality.

### 4.10 Read [partly built]

- **Article reader [built]:** a magazine look, every word tappable, read-aloud at 0.75–1.25×, and the original
  link and date.
- **Graded readers [built]:** 32 today (French and Indonesian), 240 planned.
- **Books [designed]:**
  - a book page with the headline sandwich;
  - a reader with a level switch (A1–B2 rewrites made once per book, chapter and level, then shared; C1/C2 read
    the original);
  - an audio bar (LibriVox or TTS);
  - chapter recaps and My books.
  - Catalogue: 71,437 editions, 9,743 strict public domain.
- **Comics:** Pepper&Carrot panel by panel. [designed]

### 4.11 Search [built]

- An intent-aware top answer: translation, meaning, concept, Library match, or an AI answer that always shows
  sources.
- Then one mixed list: videos, web, news, lessons, posts.
- Web pages open in the in-app reader. History stays on the device.
- A books source. [designed]

### 4.12 Progress and profile [built]

- **Profile is progress.** In order:
  1. header;
  2. seven-day strip;
  3. tiles: time, new words, conversations;
  4. road to the next level;
  5. skill bars (with what the feed will do about the weakest skill);
  6. recently mastered;
  7. saved.
- Visible wins use only proven things.
- **Measurement:** time to level and retention probes at 7/30/90 days, per cohort and language. [partly built]

### 4.13 Several languages [built]

- Each target language behaves as its own account: feed, path, Library, level, taste, follows, Kiri memory.
- One subscription and one streak cover all of them. A switcher in the avatar popover.
- **Interface languages:** six (en, es, zh, hi, pt-BR, fr). Every language pair is first-class, never routed
  through English. [designed: about 1,180 hard-coded strings to localise; overlays for about 215 pairs]

### 4.14 Notifications and retention [partly built]

- **Local notifications:** streak saver, reviews due (5 or more), weekly recap.
- **Remote notifications:** new Stories episode, win-back (with consent), Kiri messages.
- **Rules:**
  - at most 1 nudge plus 1 content notification a day, and at most 5 a week;
  - quiet hours and fatigue back-off;
  - a lint bans guilt words;
  - permission is asked on day 2, after a win.
- Shareable weekly recap and referral. [designed]

### 4.15 Voice [built]

- Shared lines are voiced once with ElevenLabs and cached for everyone.
- Per-learner audio is made on demand.
- The device voice is the last resort, and a line stays silent rather than be read in the wrong voice.
- Whole sentences only; never stitched from words.

### 4.16 Offline [designed]

- Feed cache, on-device guest data, device-voice fallback, on-device recognition for Speak.
- A low-data mode and Android are deferred.

---

## 5. The intelligence (engine)

**Principle:** the server nominates and the phone decides. The engine optimises for learning as well as
engagement, across taste, comprehensibility, mastery, vocabulary and profile. [feed-engine-build-plan;
engine-v3-design]

| Part | End state | Status |
|---|---|---|
| Candidate pool | About 150 per request from quota'd sources. Hard filters: language, band window, blocks, seen, region, unplayable | built |
| Similar source | Content embeddings (multilingual-e5-small, pgvector) | designed |
| Trial source | Traffic-pool testing of new originals | designed (dormant until about 500 daily learners) |
| Scoring | Six predicted actions + learning value + fresh + load in one value model; weights in Tuning, overridable by server `ranker_config` | built |
| Composer | Slot by slot with creator, topic, domain, news and level-mix rules; about 15% exploration, 15–20% learning cards; draws from the top 5 with known propensity | built |
| Level and ability | Placement → θ; level belief from cold items (D1) | built |
| Mastery | Beta belief per concept (0.85), proof on separate days and across kinds, guess-corrected | built |
| Knowledge tracing | One calibrated "will this answer be right" predictor, shadow first | designed |
| Review | FSRS per item | built |
| Vocabulary | Per-lemma belief with frequency-band priors; never leaves the device | built |
| Taste | 310-node topic tree, 30-day half-life, session layer, creator and format affinity, follows share, search as a signal, progressive profiling (fully tailored by about day 7) | built |
| Tags | Topic tagger at ingest (D4: today's tags 43/100 wrong, so it was built) | built, unscored |
| Exploration | Thompson sampling per domain | built |
| Flow and difficulty | Targets 85% success; load budget; per-learner calibration of P(complete); too-hard, subtitle and replay signals | built |
| Learning planner | Scores lessons, packs, proving, scenes, speak and review by need, repair, progress, core vocabulary, taste, goal and context | built |
| Cold start | Scripted first session over the starter set; content-derived priors from YouTube statistics within each channel (D3), an LLM appeal judge and the channel tier | built |
| Store-mode engine | Level for third-party video without captions, from priors, metadata and skip signals | designed |
| Logging | `feed_decision` per impression (features, values, propensity, alternatives); serve log; de-identified training rows kept 24 months (D2); never Kids | built |
| At scale | Learned weights (20k impressions) → calibrated priors (300 daily users) → contextual bandit (1k) → co-engagement (2k) → GBDT/multi-task ranker (5k) → two-tower retrieval (10k) → deep knowledge tracing (1M answers per language) | idea, triggered by scale |

**Privacy:**
- Everything learner-specific runs on the device.
- The server gets at most 20 topic affinities, one sample per domain, blocks and 20 lemma ids.
- Population statistics are served only with ≥20 impressions behind them.

---

## 6. The 44 languages

**Target list and order** (W is the wave in which the language should reach L2; roadmap-full §8.5):

| Wave | Languages |
|---|---|
| W1 | fr |
| W4 | es, de, it, pt-BR |
| W8 | nl, sv, ro, id, da, nb |
| W9 | pl, tr, fi, cs, hu, ca |
| W10 | hr, sk, ms, vi, tl, af |
| W11 | gl, ceb, sw, ha, zu |
| W16 (script) | ru, el, ko |
| W18 (script) | hi, ja |
| W21 (script) | zh, ar, am |
| W20 (low-resource) | ln, ht, so |
| W22 (low-resource) | jam, pcm, tw, kea |
| W27 | en as a target (after the interface exists in other languages) |

**Milestones:**

| Milestone | Meaning | Gate |
|---|---|---|
| L0 Mapped | Curriculum files plus two AI reviews | C1–C6 |
| L1 Wired | Config, a licensed lexicon, voice, recogniser, content seeds and proving content; still gated | R1–R7 |
| L2 Learnable | The A1–A2 course passes, a 48 h soak closes, and the owner switches it on. "Text only" is allowed if voice or recognition fails | Q1–Q6 |
| L3 | B1–B2 passes | Q1–Q3, Q6 |
| L4 | C1–C2 passes, or carries a recorded exception | Q1–Q3, Q6 |
| L5 Complete | Placement pool, speaking data, a Talk route, Kids content and a marketing account | per-language lines |

**The quality gate without native reviewers:**

| Check | What must hold |
|---|---|
| Q1 | A licensed lexicon, and ≥80% of ready items profiled |
| Q2 | Every concept has a lesson, 3 probes and proving items |
| Q3 | ≥80% golden pass; a second model family samples 50 items with ≤2% wrong; every word attested |
| Q4 | TTS round-trips at ≤10% WER (20% for grade C) |
| Q5 | The recogniser meets its bar on a public set (FLEURS, Common Voice) |
| Q6 | Supply: 36 starter items × 3 bands, ≥150 ready, ≥30 of Okiri's own tappable items, 48 h green smoke |

Evidence grades A/B/C set how strict each check is. A language that fails its live smoke is hidden.

**Per-language assets in the end state:**
- lexicon;
- A1–C2 curriculum and lessons;
- placement pool;
- graded readers;
- rhymes and tales (≥30);
- script primer and script layer (tracing, fading reading aids, segmenters, RTL);
- ElevenLabs voice;
- a recogniser route (vendor, or Okiri's own MMS/Omnilingual worker for grade-R languages);
- video supply and seeds;
- news and Discover in-language;
- Kids content;
- a marketing account.

**Today:**
- Curriculum gate 44/44. Runtime gate 1/44 (French).
- 42 lexicons built offline, not loaded.
- A1–A2 lessons for 9 languages (930 skills).
- B1 for es (de and it partial).
- Primers for ru and el.
- 684 rhymes and tales dossiers.
- **No video supply outside French.**

**Known cross-language bugs to fix before scaling:**
- diacritics and tone marks graded as correct when wrong;
- Turkish İ/i casing;
- tokenising at combining marks;
- tap targets from spaces in ja and zh. [writing-systems.md]

---

## 7. Content supply

| Source | End state | Status |
|---|---|---|
| YouTube pool | Hourly per-language ingest from charts, approved channels (uploads lists first) and searches. Admission: embeddable, public, not age-restricted, made-for-kids excluded. Re-checked at 27 days, deleted by day 30. Embed-only playback | built for French only |
| Quota | One project: 100 searches + 10k units a day. Split per language (LNG-7). Quota application for 20k units / 1,500 searches | designed; application not submitted |
| Captions | Native captions via Supadata; derived numbers stored; served to guests | built (plan upgraded 11 Dec) |
| News | Cited stories only, Okiri's own level rewrites, faithfulness judge, tone classifier, per-language outlets | built (multi-language partly) |
| Discover | Every 6 h from aggregated interests, cited research, Commons images | built |
| Reverse videos | Native-language clips with checked AI target subtitles | built (live output 0: bug) |
| Official content | Okiri's own marketing videos in-app | built |
| Thin-language content | Cross-language news retold, proverb and verse cards, a music-led feed | designed |
| Public-domain media | VOA archive pilot, LibriVox, self-hosted (R2) | designed (O-CNT4) |
| Licensed media | Broadcaster podcasts (SBS first), a TikTok creator opt-in | idea |
| Social posts | X posts via the official API (§13) | designed, paused |

**The binding constraint is supply, not engine sophistication.** Close to half of a beginner's week at today's
catalogue size is content they cannot follow. [engine-v3-design §4.5]

---

## 8. Okiri Kids

**Shape:**
- A separate iOS app on the same engine, in Apple's Kids Category.
- Age bands 4–6, 7–9 and 10–12 [built]; 13–17 [designed, behind a switch until Apple answers (O-KID0)].
- Grade bands map to age bands. A child is never asked for a birthday.

**What kids do:**
- **"Today's adventure" [built]:** 6–10 steps, 10–15 min, then the fox goes to sleep. No infinite feed, no
  autoplay. Extra play only if a parent allows it.
- **Games [built]:** listen and tap, memory match, sing-along, teach the fox, sentence blocks, listen and repeat,
  Simon says, home hunt, colouring, story order.
- **Guided talk [built]:** scripted questions, answered with a picture tap or a word recognised on the device.
  **Never open chat.**
- **Rhymes and tales [partly built]:** public domain, Okiri's own audio, karaoke captions. The target is 30
  rhymes and 50 storybooks per language.
- **CC BY storybooks** (African Storybook, StoryWeaver) [designed].
- **Kid news, ages 7–12** [designed]: allowlisted topics only.
- **The fox:**
  - a canonical sheet, rigged animation, outfits earned and never bought, a den, one world per language
    [partly built];
  - no streaks, coins or timers; a sticker book and "days we played" that never shows a loss [built].
- **Modes:** bedtime and learn-together [built]; weekly offline packs [partly built].
- **"Show time":** allowlisted made-for-kids YouTube embeds, in a separate project, pending Apple and Google
  rules [idea, gated].

**Safety (hard rules, enforced by a lint):**
- No child data or audio to any third party. Speech is recognised on the device only.
- No open AI chat and no free text from the child.
- No ads, SDKs, analytics, web views, links or search.
- A parental gate in front of links, purchases, the microphone and settings.
- No notifications to the child. Never trained on child data.
- A server content gate with an AI suitability judge, plus an adult's approval before a pack publishes.

**Parents in Kids [built on the device]:**
- up to 5 profiles;
- a daily limit (15/20/25 min by band), quiet hours;
- switches for extra play, the microphone, guided talk and bedtime;
- a proven-only progress summary.

**Sync [partly built]:**
- The app works fully signed out.
- Optional parent email sign-in, pairing by a short code.
- Only counts are uploaded (90-day retention).
- Kids 1.1 adds parent accounts and verifiable consent; withdrawing consent purges the data.

**Kids content in 44 languages:** French and Spanish first (O-KID4). [designed]

---

## 9. Okiri for Schools

**Model:**
- Every student keeps their own adaptive feed.
- The teacher steers it through assignments, theme pushes and focus sliders (Off/Light/Medium/Strong, at most 2×
  a concept's share).
- **Steering is silent:** cards never say the teacher boosted them.
- K-12 classes run in Okiri Kids. College classes are a class layer in Okiri: professors see class activity only,
  and students are never billed twice.

| Feature | Status |
|---|---|
| Org, roster, join codes, enrolment, assignments, gradebook, discussion, class social, media review (migrations 0048–0068 + functions) | built, held (adults-only) |
| Workspace authorisation (role matrix, AAL2, audit on every read and export) | built |
| Staff web app (discussion, moderation queue, exports) | built |
| iOS class workspace behind `OKIRI_SCHOOL_WORKSPACES` | built |
| Live class / projector mode (paired display, polls, quizzes, exit tickets, server timing, pseudonymous boards, tested with 40 learners) | built, locally verified |
| Unified `okiri.app/teacher` with staff MFA | designed |
| Analytics: concept × student heatmap, at-risk alerts, time on task, CEFR/ACTFL level, vocabulary growth, speaking summaries | designed |
| Assignment builder (per-level variants, at most 2 assigned cards per 12) | designed |
| Moderation (word lists, PII detector, own classifier, teacher queue, escalation) | designed |
| Teacher ↔ student messages (logged; never student ↔ student) | designed |
| Teacher AI assistant (dry-run diffs, undo, pseudonymised data) | designed |
| Curriculum uploads (private, never trained on) | designed |
| Standards crosswalk (ACTFL, CEFR, AP, IB), heritage tracks, Seal of Biliteracy portfolios | designed |
| Roster partners: Clever, ClassLink, Google Classroom, Canvas LTI 1.3 | designed |
| Kids classroom (under-18 classes read from the Kids backend) | designed |

**Data protection:**
- FERPA, COPPA school authorisation, state laws (NY 2-d, CA SOPIPA, IL SOPPA and others), SDPC NDPA.
- WCAG 2.1 AA and a VPAT. US hosting.
- Term-end deletion. No ads. No training on student data.

**Sales:**
- Web or invoice only (Apple 3.1.3(c)).
- A free 6-week pilot.
- The pitch that Duolingo for Schools sunsets on 31 July 2027.
- An outreach pipeline. Higher ed is the best year-1 segment. Pilots in spring 2027.

---

## 10. Okiri for Families

- **Kids parent area [built].**
- **The parent dashboard** in Okiri (Profile → Family) plus `okiri.app/parent` [designed]:
  - children, proven-only progress, usage, limits and content settings;
  - assignments with due dates;
  - a weekly digest;
  - a limit set on the web is enforced offline on the child's device.
- **Linking:** add the child, the direct notice and consent (VPC), then a 6-digit code or QR. Revoking consent
  deletes the server data.
- **Family plan** (§11).
- **Later:** parent sliders, a school link, a family feed (needs Apple and counsel). [designed]

---

## 11. Business model

**Access:**
- No paywall at download.
- A 7-day "open week" with everything open, then a StoreKit 7-day trial on annual plans.
- Okiri 1.0 ships all-open; the paywall arrives in 1.1.

**Free forever:**
- the whole feed and YouTube's own captions;
- shared level versions of news and stories;
- capped search;
- placement and the first level check per band;
- saves, follows, progress;
- 2 learning cards and 5 glosses a day.

**Paid:**
- tap-to-learn beyond the free allowance;
- lessons and packs;
- personal rewrites;
- Kiri, Talk and Text scenes;
- reviews, repeat level checks, speaking.

**Paywall rules:**
- Only when a paid feature is tapped. Never over or before a video. Never gates playback.
- Native StoreKit 2 and App Store Server Notifications. No lifetime plan.

**Plans: v2 direction, prices not final (O-PAY1).** The same ElevenLabs voice on every plan; plans differ only by
talk minutes.

| Plan | Price (month / year) | Talk minutes | Status |
|---|---|---|---|
| Essential | $14.99 / $119.99 | 30 a month | proposed |
| Plus | $19.99 / $159.99 | 120 a month | proposed |
| Unlimited | $34.99 / $299.99 | 600 a month fair use; all languages at once and more | proposed |
| Talk pack | $7.99 for 60 min | — | proposed |
| Okiri Family | $49.99 / $399.99 | 3 adults + 5 Kids profiles, 240 min pooled | proposed |
| Family Unlimited | $69.99 / $549.99 | — | proposed |
| Okiri Kids alone | $19.99 / $119.99 | — | proposed |
| Teacher | $699 a year | One class of 35 | proposed |
| School | $20 per student a year (min. 150) | — | proposed |
| District | from $15 per student | — | proposed |
| Higher ed | $179 per learner | — | proposed |

- **Children never get live talk or open AI chat on any plan.**
- **Regional pricing groups:** Lite allowances in low-income storefronts.
- **US web checkout (Stripe):** behind a switch that stays off (O-PAY2).

**Unit economics:**
- TTS dominates cost. With routing it falls from about $19.5 to about $1 per daily user a month.
- Plus costs $0.84–4.84 a month to serve.
- Break-even at about 10k daily users.
- Talk on Okiri's own pipeline costs $0.027 a minute, against $0.085 on Agents, so Unlimited needs the own
  pipeline.

**Providers:**
- Supabase Pro;
- YouTube Data API;
- Supadata;
- OpenRouter (funded with a monthly cap; D4);
- ElevenLabs;
- Upload-Post;
- Buttondown or Beehiiv;
- Cloudflare Pages;
- Anthropic (marketing judges);
- Higgsfield (visuals);
- LiveKit (own talk pipeline).
- Deepgram: the owner said no.

---

## 12. Platform, operations and compliance

**Okiri HQ** (`okiri.app/hq`) [built, held: migrations 0080 and 0081 await the owner]
- **Tabs:**
  - Overview (accounts, DAU/WAU/MAU, revenue);
  - Usage;
  - Spend (today against every cap);
  - Content per language (ready versus waiting, last runs);
  - Health (stuck jobs, cron, function errors);
  - Controls.
- **Controls:**
  - every remote-config switch: kill switches, store mode, player identity, feature flags;
  - rollouts per language and app by percentage;
  - provider primary/standby;
  - an approvals queue;
  - email and push alerts (OpenRouter and Supadata outages included);
  - a language readiness panel.
- **Security:** TOTP pinned per admin, aal2 only, aggregates only, one audited write path with a reason.
  Store mode needs a typed reason plus the word STORE.
- **Later:** App Store revenue and MRR, unit economics per plan, editable caps, a CRM inbox, an "Ask" box. [idea]

**Remote config [built, live]:**
- Kill switches: `kiri_chat`, `speech`, `smart_search`, `news`, `reverse_videos`, `captions_overlay`.
- Also: `store_mode`, `player_identity`, `features`, `rollouts`, paywall.
- Languages switch on remotely, with no app update.

**Store mode:** YouTube's own player and captions, nothing over the video, Okiri's panel below, no Supadata
captions on YouTube video.
- **Owner direction (10–11 Dec):** off; our player with the caption overlay; the HQ switch decides.
- See §16 for the tension with the YouTube compliance plan.

**Reliability [built]:**
- standby keys with a circuit breaker;
- `provider_events` and `ops_alerts`;
- an hourly health smoke;
- global daily spend caps (LLM, TTS, Supadata, YouTube units).

**Beta ops [designed]:**
- crash upload, an in-app feedback sheet, `ops_watch`;
- the exit bar: crash-free ≥99.5%, D1 ≥30%, D7 ≥15%, Sean Ellis ≥30%, TTS ≤1,000 characters per daily learner.

**Security:** the hotfix caps are in. Still open: key rotation (owner), provider-side hard limits, throttling,
a pen test, and SOC 2 later.

**Privacy and retention:**
- voice recordings not kept (except the journal's "hear yourself" opt-in);
- events about 6 months;
- de-identified training rows 24 months;
- YouTube data deleted within 30 days;
- in-app account deletion;
- an AI-provider consent screen and a privacy manifest.

**App Store:**
- **Okiri is 18+:** an age statement at every account entry.
- Guest use plus Sign in with Apple.
- The listing names only languages that passed their gate.
- Legal pages build from `web/company.json`, which still has placeholders.
- A DMCA process.
- Any user-generated content needs the 1.2 measures (filter, report, block, contact) and 5.2.2 permission.

**YouTube compliance:**
- A quota application drafted (20k units / 1,500 searches), not submitted.
- The pre-submission gate lists:
  - store mode in the shipped build;
  - an honest origin;
  - no overlays;
  - YouTube branding and a link;
  - stopping Supadata caption pulls (O-YT2);
  - excluding made-for-kids videos;
  - the 30-day refresh.

---

## 13. Growth and marketing

- **Budget:** $1,000–1,500 a month: Apple Ads on niche keywords, UGC packs, tools.
  - Target: about 1,400 installs in 6 months.
  - Channels: ASO per language, diaspora communities, short video, SEO, referral, Product Hunt.
- **Per-language accounts:** @okiri.<language> on TikTok, Instagram, Shorts and Pinterest (up to 176 accounts),
  posted through Upload-Post.
  - Culturally native content.
  - The best of it appears in-app as official Okiri accounts.
- **The marketing pipeline [built, dry-run only]:**
  - an evening idea board the owner swipes, then auto-fill;
  - Studio formats rendered with ElevenLabs and Remotion: viral moment, "Can you understand this?", song, story,
    news, phrase, rhymes and tales, long-form series;
  - every gate: two language reviews, two-source facts, a sensitive-topic list, rights, QA, duplicates, a rubric
    judge;
  - the owner approves;
  - publishing at the best times; a guard and kill switch; analytics and trial-Reel winners;
  - Monday report, monthly audit.
- **Engagement:** drafted comments that the owner posts by hand. No bots, no fake engagement, AI voices labelled.
- **Site and SEO:** about 20 pages per language per day (graded articles, "ways to say", clip breakdowns, games,
  quizzes, worksheets), pins, structured data and a daily phrase newsletter per language (double opt-in).
- **Main @okiri account [designed]:** sells "learn from the real world" and routes people to the language
  accounts.
  - App moments 30%, one idea in many languages 25%, data stories 15%, method and myths 10%, journey 10%,
    launches 10%.
  - Never names competitors.
- **Education outreach [designed]:** a sending domain, public-directory prospect lists, a teacher newsletter,
  an ACTFL 2027 proposal, demo and pilot tracking. The owner approves templates.

---

## 14. Release train to the end state

The fast calendar, with the earliest dates. [roadmap-full §4]

| Release | Contents | Earliest |
|---|---|---|
| Okiri 1.0 | French, up to 4 more languages, all-open, feed, lessons, speak, talk, search, store-mode switch | 17–22 Dec 2026 (target: submit about 18 Dec) |
| Okiri Kids 1.0 | On-device, French first | When O-KID0 and O-EL1 are answered |
| 28 languages | Batches W8–W11 | Early Jan 2027 |
| Okiri 1.1 | Paywall, Read and books, Kiri chat | Mid-Jan 2027 |
| 1.2 / Kids 1.1 | College classes, own talk pipeline, parent accounts, VPC | Late Jan–Feb 2027 |
| 2.0 | All 44 languages, schools at scale, interface in 6 languages | About Mar 2027 |
| Complete product | L5 for every language, every designed feature above, the at-scale engine steps as triggers are met | 2027 |

**What "complete" honestly will not contain** [roadmap-full §6.5]:
- tap-to-learn on third-party YouTube in store mode;
- native-speaker recordings or reviews;
- above-B2 courses for a few low-resource languages, which ship with recorded exceptions.

---

## 15. Ideas backlog (not committed)

- **Posts from X in the feed:** official X API only (about $660 a month at 100 posts per language per day).
  Screening, deletion sync, report and hide. 18+ only. Paused for the owner's spend decision.
  [docs/briefs/x-posts.md]
- **Language exchange feed:**
  - learners see real posts from the other side of their language pair;
  - sources: Bluesky, Mastodon, linked Threads; YouTube comments are worth investigating;
  - no native Okiri posts and no fake accounts.
  - [docs/ideas/language-exchange-feed.md]
- **Okiri Lab** (internal prototype only): direct TikTok video files and transcripts through vendor APIs, to test
  our own player and tap-to-learn on native short video. Never in the App Store build or Kids.
  [docs/ideas/social-apis-prototype.md]
- **Okiri Cards:** greeting e-cards in your own voice, with a "send one back" loop.
- **Others:** founding-member and win-back offers, guest passes, a referral multiplier, partner artists for music,
  car mode, Android.

---

## 16. Conflicts between documents that a reviewer must flag

1. **Store mode.**
   - The owner's direction (11 Dec): off, our player plus the caption overlay, the HQ switch decides.
   - The YouTube compliance plan and the submission kit: store mode on in the shipped build, and stop Supadata
     caption pulls (O-YT2).
   - These cannot both hold at App Review.
2. **Pricing.** v1 (Plus $11.99, Max $24.99) against v2 (Essential, Plus, Unlimited by talk minutes). Education:
   per-student pricing ($20 / $15) against the handoff's platform fee plus per-student model.
3. **Kids age range.** Okiri Kids is meant to cover everyone under 18. Apple's Kids Category bands stop at 11, and
   the choice is permanent (O-KID0). Older specs (4–12, Okiri 13+) are superseded but still in the repo.
4. **Kids voice.** `kid-safe-voice-stack.md` says no ElevenLabs. The current rule is ElevenLabs everywhere,
   pending its written approval for under-18 use (O-EL1).
5. **Human review.** Some older specs (Kids D6, schools SA-7) call for paid human checks. The current rule is
   AI only.
6. **Teacher steering disclosure.** An older spec said cards would say the teacher boosted them. The current rule:
   never shown.
7. **Messages and photos in under-13 classes.** One-way messages and no student images in older specs, against
   two-way messages and per-teacher media settings now.
8. **Tap-to-learn saving.** pass3 says words are auto-added with no save button. The native kit adds Save and
   named sets. The native kit is current.

## 17. Owner decisions

**In force:**
- 18+ and Kids split; two apps only; AI only; ElevenLabs everywhere; no Deepgram.
- The paywall never touches video; 1.0 is all-open; native StoreKit.
- Store mode off with an HQ switch; caption pulls continue.
- Engine D1–D4 approved (`docs/decisions/engine-v3-2026-12-10.md`).
- Guests see every card kind, with sign-in on tap.
- No native social posting, no fake accounts; marketing is owner-run with comments by hand.

**Open (the ones that block the end state):**
- Pricing (O-PAY1, O-PAY3).
- Kids:
  - data location (K1 / O-KID1);
  - Kids Category band and teens (O-KID0);
  - ElevenLabs under-18 approval (O-EL1);
  - consent method (O-KID3);
  - the fox (O-KID2).
- HQ release (0080/0081).
- YouTube:
  - store-mode policy at review and Supadata pulls (O-YT1/2);
  - quota application (O-YT4).
- Accounts and setup:
  - Apple enrolment and bundle IDs (O-APL1/2);
  - company details for the legal pages (O-WEB1);
  - lawyer (O-LEG1);
  - key rotation (O-SEC1).
- Schools S1–S3 and the under-18 college layer (O-COL1).
- The French lesson import (O-LES1).
- Licence questions for share-alike lexicons (O-LNG3).
- Social accounts (O-MKT1).
- Render and judge budget (O-MKT2).
- Newsletter and outreach domains.
- The X feed spend.
- Okiri Lab yes/no.
- `typed-search` guest limits.

## 18. Where we are, in one line per area (12 Dec)

| Area | Status |
|---|---|
| Okiri app | Feature-rich on `main`; native-kit UI; owner's phone bugs fixed; **never run on a phone** |
| Engine | v3 on `main` and the backend deployed; the tagger has not been scored |
| Languages | French only at runtime; 43 have no video supply; lexicons not loaded |
| Content | French pool 3.9k videos; news and Discover live; reverse subtitles 0 |
| Kids | v1 code done; undeployed pending K1 |
| Schools | Adult backend and live class built; held; K-12 path designed |
| Families | Kids parent area built; web dashboard designed |
| Business | Entitlements built; StoreKit flow not built; prices open |
| HQ | Built; held for the owner |
| Marketing | Pipeline built; never run live; accounts not created |

Details: `docs/consolidation-2026-12-12.md` (state and Codex candidate packages) and `docs/roadmap-full.md` (the
full wave plan and the 67 owner decisions).
