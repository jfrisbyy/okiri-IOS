# Redesign pass 3: decisions and proposals queued

These are the owner's decisions of 7 December 2026, queued for the pass after pass 2
(docs/redesign-pass2-spec.md).

## Decided: smart search

**Status:** built 8 December 2026 (books left as a follow-up). See docs/smart-search.md.

**Top bar.** The level ring (opens Learn) is on the left and the avatar (opens Profile) is on
the right. In the middle is **a single glass search icon** with no label. Tapping it expands
the icon into the search field (a short width animation), and the search screen fades in.

**One combined results page, not tabs.** Results appear together, after a brief shimmer:
1. the top answer (translation, meaning, concept, or a short AI answer with sources);
2. one large "Best match";
3. one list of identically styled rows (thumbnail, coloured type label, title, detail),
   mixing videos, web pages, news, books, lessons and posts by relevance, animating in with
   a slight stagger.

A small "All results ▾" switch narrows the list to one type.

**One box, intent-aware results.** The top answer depends on what was typed:

| What was typed | Top answer |
|---|---|
| "how do you say …" | Translation card: French, a casual alternative, audio, "Say it", Save to Library. Uses the existing translation service. |
| A French word or phrase | Meaning card: meaning, example, register, and clips where it's used. Uses the existing gloss and lookup. |
| A topic ("chicken recipes") | Content: French videos, web pages, news. |
| A grammar concept | The concept, its full lesson, a micro lesson, and the learner's mastery. |
| Something saved | Library matches. |

**Sources**
- **Videos:** YouTube search, French audio first, `safeSearch` on, per-user daily cap and a
  cache (100 quota units per search; about 100 searches a day app-wide on the free tier).
  Apply for a quota increase before launch.
- **Web:** Perplexity's search models through the app's existing OpenRouter key (confirm the
  model is enabled on the account; a direct Perplexity key is the fallback).
  - It returns cited results: title, site and URL.
  - It can also return an optional short French answer at the learner's level, labelled AI,
    always with its sources.
  - French-language pages are requested.
  - Results open in the in-app reader (`ArticleText` extraction, tap-to-translate). Pages
    that block extraction open in an in-app browser.
  - Paid per search, so there's a per-user daily cap and caching.
- **News:** the existing NewsService search.
- **Books:** public-domain French books from Gutenberg and Wikisource search, opening in the
  reader.
- **Lessons and Library:** searched on the device.

**Speed.**
- Instant sources render first: translation, Library, lessons, then videos.
- Web results stream in after.

**Feed signal.** A search is a strong taste signal: it raises that topic in For you.

**Privacy.** Search history stays on the device and can be cleared.

## Decided: Learn is a launchpad, not a dashboard

The order of the Learn page:
1. Level as one line with a ring, and the streak.
2. **Continue** (next full lesson) and **Mix it up**, side by side.
3. **Practice** tiles, always visible: Speak, Talk, Text, Read, Listen, Review.
4. **Tools** row: Translate, Tenses, Accent, Idioms, Scenarios.
5. Library as one row.
6. **"See your path"** behind a single link (units and full lessons in a sheet), not on the
   page.

Drop the data the learner doesn't need in the moment.

## Decided: Talk and Text cards in For you

Both are optional cards: scroll past, or tap in.
- **Talk scene:** a short situation ("You're at a bar. Someone says: « Salut ! Tu viens
  souvent ici ? »") and "Answer out loud". It starts a short voice conversation on that
  scene, using the existing conversation service (`ConverseService`) and the existing
  scenarios library (`ScenariosService`).
- **Text:** an incoming message thread. The learner replies with suggested answers or by
  typing, and the thread continues. It's the same conversation service with typed input.
  Scrolling away ends it.
- Both count as learning activity for the streak. They stay a minority of the feed, like
  every learning card.

Mockup: https://claude.ai/artifact/DJtW9rQ8sDy6va8bQSksqA

## Decided: Profile is your progress, not a settings list

From top to bottom:
1. **Header:** avatar ring with a level badge, name, "Learning French since …".
2. **This week:** a seven-day flame strip with a streak pill, then three stat tiles (time in
   French, new words, conversations).
3. **Road to the next level:** the bar from band to band, "N of M lessons", and "Next: <full
   lesson>".
4. **Your skills:** vocabulary, listening, reading, grammar and speaking as bars, from the
   engine's category mastery, plus one line naming the weakest skill and what the feed will
   do about it.
5. **Recently mastered:** concept chips.
6. **Saved:** a clip grid preview with a Library link.

**Settings move behind a gear button** (a sheet): feed preferences, languages, notifications,
account, sign out.

Mockup (Profile and search): https://claude.ai/artifact/DJtW9rQ8sDy6va8bQSksqA

## Decided: light mode

The app gets a Light appearance as well as Dark. **It follows the phone's setting by default**,
with an override in Settings → Appearance (System / Light / Dark).

**Light palette:**
- warm white ground (#FFF9F7) with soft orange and teal glows;
- white frosted glass;
- near-black text;
- orange and teal labels darkened for contrast (#C2410C, #0F766E).

**What stays dark or coloured in both modes:**
- video cards, which are full-bleed, with dark glass and white captions over them;
- Talk scenes;
- quick checks;
- coloured cover tiles;
- the lesson intro and completion screens.

**Chrome adapts to what's behind it.** The status bar and the top buttons follow the surface
underneath: dark glass over video, light glass over light cards.

In SwiftUI this means:
- Theme tokens become light/dark pairs. Asset catalog colours or a light/dark-aware Color are
  the natural fit.
- The `UIUserInterfaceStyle` lock is removed, or set from the setting.
- Video cards force the dark appearance locally.

## Proposed (awaiting owner go-ahead): beginners

These follow from the rule that For you is always mostly media:
- **Comprehensible media for beginners.** Measure each clip's known-word coverage against the
  learner's known words, from the transcript. Beginners see only high-coverage clips,
  learner-friendly sources, and "shows you like" with English audio and French subtitles.
- **Support that fades with level:**
  - day one: French and English subtitles, slowed to 0.75×, and 2–3 key words taught first;
  - A1: French subtitles, English on tap;
  - A2+: French only.
- **Easy micro lessons scattered in.** The authored A1 concepts become early micro lessons,
  never the majority of the feed.
- **Automatic difficulty with an override.**
  - Implicit signals: word taps per card, English toggles, rewatches, fast skips, and
    quick-check accuracy.
  - An occasional "Too hard? · Easier / Fine" chip after a fast skip.
  - "Too hard" and "Too easy" in the ⋯ sheet.
  - Not left/right swipes, which read as like/dislike.

## Decided by the owner (7 December 2026, later)

- **Video backend:** a shared clip pool is built server-side for everyone. Phones stop calling
  YouTube for the feed. A search the learner types still goes to YouTube live: pool results
  first, then live results, with a per-user cap and caching.
- **Measurement** needs to be built out fully.
- **First session** needs to be designed.
- **Speed control** (0.75× / 1×) on videos.
- **A shareable weekly recap.**
- **Words lighting up in subtitles is dropped.** Every word met would light up, which is noise.
- **Kiri is the companion.** Kiri is the existing fox mascot in `KiriView`, and works for any
  language. Kiri is one persistent character who:
  - remembers;
  - texts the learner as real notifications, in the target language at their level with
    English help;
  - recaps the day and week;
  - suggests what to learn next;
  - appears on the Today card.

  Kiri is separate from the many characters in Talk and Text scenes. The learner controls
  how often Kiri sends notifications.
- **Running costs and paid tiers:** later.
- **App Store requirements:** later.

## Proposed (awaiting owner go-ahead)

- **Levelling up:** a level goes up when every concept in the band is mastered. A full lesson
  is the main way to master a concept, but proven mastery elsewhere counts too (placement,
  reviews, quick checks, micro lessons). There is an optional "level check" to jump ahead.
  B1 lessons must be written before B1 learners can level up.
- **The Library folds into Profile as "Your French":**
  - Learning: met or saved, being reviewed;
  - Known: mastered, "graduated", with a growing count;
  - concepts under Skills and the road to the next level;
  - saved clips as bookmarks.
- **Backend on the app's existing Supabase project.** Every schema change and function is
  shown to the owner before anything is deployed.
- **Measurement stored on the same Supabase** (no new vendor), with a dashboard for:
  - first-session completion;
  - day-1 and day-7 return;
  - cards per session;
  - learning-card engagement.

YouTube quota math for the pool:
- search costs 100 units for up to 50 videos;
- channel uploads, charts and details cost 1 unit per 50.

So the free 10,000 units a day cover about 40 searches plus 1,000+ curated channels. The
binding cost becomes subtitle fetching and processing, done only for shortlisted videos.

## Decided (7 December 2026, latest)

**Clip pool scale.**
- Most volume comes from thousands of curated channels across every level (1 unit per 50
  videos).
- Searches rotate through a large topic × level query bank (1,000+ queries, each refreshed
  every couple of weeks).
- Learners' own searches feed the shared pool.
- The pool keeps what it collects: fresh content gets a boost, evergreen content stays, and
  metadata is refreshed about monthly, as YouTube's terms require.
- Every clip gets a difficulty rating from its transcript: speech rate, word frequency and
  sentence length.
- Apply for a YouTube quota increase early.

**Mastery must be proven.** Watching never counts. Mastery needs:
- correct answers on at least two different days;
- both recognition and recall;
- for grammar concepts, at least one productive use: a typed answer, or correct use in a
  Talk or Text scene. (Say it is practice only; see "Decided (7 December 2026, night)".)

**Levelling up and the two paths.**
- A level goes up automatically when every concept of the band is mastered under that rule.
- Lessons and the feed are both full paths that progress a learner equally. The feed carries
  the proving cards: micro lessons, quick checks, Say it, scenes.
- A level check is available at any time.

**Tap to learn, with no "save" button.**
- Tapping a word pauses the content and opens a card: meaning, pronunciation, Say it,
  example, and Practice (a 3-item drill).
- The word joins "Learning" automatically and comes back in reviews.
- "I knew it" removes it. Items answered right on their first review drop out on their own.
- Save to My words / Library / deck buttons go away. Bookmarking a clip stays.

**Kiri vs scenes.**
- Kiri is the coach: persistent, with memory, and reached in two places only. One is the
  Today card (Kiri's latest message; tap it to open the Kiri thread, text or voice). The
  other is notifications.
- Talk and Text scenes are practice: many characters, short situations, in the feed and in
  Learn.
- Kiri can start a scene for the learner. Kiri does not appear in Search or in the Learn
  layout.

**Curriculum from beginner to fluency, worked backwards.**
- Define A1 → C2 (C2 is in scope and fully mapped; owner decision, 7 December 2026, later):
  - can-do goals for each skill;
  - grammar concepts;
  - vocabulary targets per level;
- drawn from the CEFR scales, the per-level French reference books, and frequency lists, with
  native review.
- Then:
  - check the 181-concept map against it;
  - make sure every concept has proving content on both paths;
  - tag feed content by level;
  - author level by level.
- First deliverable: `docs/curriculum-map.md`.

**Backend approved.** Build the clip pool, user-search caching and measurement on the app's
Supabase project. The owner sees the schema and functions before deployment, and adds the
YouTube key as a Supabase secret.

## Monetization and YouTube (owner direction, 7 December 2026)

- **Model:** a 7-day free trial with everything open. After it, a learner who doesn't pay can
  still watch the whole For you feed, YouTube videos included. Okiri's own learning layer is
  paid: lessons, translations, tap-to-learn, Kiri, Talk and Text scenes, reviews and level
  checks.
- **YouTube's rules this follows (Developer Policies III.F.3 and III.G):**
  - never charge to watch, or gate, a video in the embedded player;
  - never require any action other than pressing play to watch;
  - never charge for something YouTube offers free;
  - selling the app itself is allowed when it adds independent value.
- **Design consequences:**
  - YouTube's own captions stay free, because YouTube offers them free.
  - The paywall appears only when a learner taps a paid feature. It never appears before or
    over a video, and it never blocks playback.
- **Player overlay:** the owner has decided to overlay Okiri's controls and subtitles on the
  player, as the previous version did. To stay as close to the policy guide's allowance as
  possible (overlays for playback controls that don't conflict with the player's own UI):
  - keep the YouTube logo and attribution visible;
  - don't cover YouTube's own controls.
- **Before launch:** apply for YouTube's API Compliance Audit, which is needed for a quota
  increase anyway. Describe the paid tier honestly in the application.

## Decided (7 December 2026, evening)

**Core words track and more kinds of micro lesson.** A micro lesson is no longer only one
grammar concept. It can also be:
- a **word pack**: a few new high-frequency words with quick practice;
- a **phrase pack**: useful set phrases;
- a **scenario pack**: "A day at the beach", "At the doctor's", with words, phrases and a short
  practice.

These packs pop up in For you like any other learning card. They teach useful words before the
learner has met them in a clip. Early levels lean on them most, and they remain a minority of
the feed. The core words track orders the packs by word frequency
(`docs/vocabulary-frequency-plan.md`).

**The word-rank list stays off the app.**
- Learners never see the frequency list.
- The rank data lives on the server, and the app receives only what it needs (for example a
  word's frequency band).
- This keeps the share-alike licence question limited to the server.

**Levelling up includes vocabulary, with no formal lesson required.**
- A level needs its concepts mastered and enough of the level's high-frequency words proven.
- Words count as proven by graded answers from any path: feed cards, word packs, reviews or
  lessons.
- A learner can level up through the feed alone.
- The vocabulary part switches on only once the word-knowledge estimate is reliable.

**Other answers to the curriculum and vocabulary questions:**
- A1 grows to 52 concepts.
- Mediation tasks may use English source texts, which learners pass on in French.
- C2's regional-accents lessons may use regional audio. The feed stays standard French.

**News from any outlet, read in the target language at the learner's level.** Okiri is a
language app, not a French app. The learner picks the news they want:
- outlets from anywhere, such as CNN, ESPN or local papers;
- international news, their own country's news, and their topics.

Okiri rewrites each story into the target language at the learner's level (A1 CNN, B2 ESPN).

The existing honesty rules apply:
- the text is Okiri's own summary of the facts, never a translation of the article;
- it is labelled "Okiri summary · source: CNN" and links to the original;
- generated text is never attributed to the outlet itself.

**Follow what you like.** This replaces the earlier "no following creators". Learners can
follow a YouTube channel, an outlet or a topic ("more MrBeast", "more ESPN") so the feed
stops guessing. Follows are Okiri's own list. Nothing is subscribed on YouTube, and nothing is
needed to watch. Follows are the strongest taste signal and get a guaranteed share of the
feed.

**Curation comes in phases.**
- **First open:** straight into For you, no questions asked.
- **First save:** create an account.
- **Over the first week:** light, optional asks, each at a natural moment. Examples: "More
  like this?" after a long watch; "What news do you want?" on the first news card; "What do
  you want French for?" in a Kiri message.
- By about day 7 the feed is fully tailored. Every answer can be edited later in Settings.

**The recommendation engine is the product.** It has to be complete before beta. It balances:
- taste: topics, creators and formats;
- comprehensibility: known-word coverage and difficulty;
- mastery: concepts close to mastery, concepts being learned, weak concepts and missing kinds
  of evidence;
- vocabulary: core words not yet proven;
- the learner's profile: level, goals, follows, news preferences and Kiri's memory.

Feed, backend and measurement are built and tested together.

## Decided (7 December 2026, night)

**Transcripts are stored on the server.** The owner checked this with a representative and it
is allowed. The clip pool keeps transcripts server-side. That enables clip-finding, lexical
profiles, difficulty, tap-to-learn data and our own caption training, with no per-device
fetching.

**News: full articles that look like articles.**
- **On the feed:** a news card leads with the article's head image, then the headline (in the
  target language, at the learner's level) and a one-line summary.
- **Tap to expand:** the full article opens in a reader that looks like the real article:
  - the lead image first;
  - the images in their places within the text;
  - the text rewritten at the learner's level, with tap-to-learn on every word;
  - source and link shown clearly.
- **No image:** use a licensed generic image for the story's topic (for example from a stock
  library whose licence allows commercial use).
- **Full text is pulled from the article, and Okiri always rewrites it** at the learner's level.
  - It is never shown word for word, so every version is Okiri's own adaptation.
  - At lower levels, a note says some details are simplified for the level.
  - There is no per-outlet full/summary switch (owner decision). The rewrite must never
    reproduce the original's sentences; at C1/C2 a check compares the rewrite with the source
    for overlap.
  - Source and link are always shown.

**Mastery can go backwards; the level can't.**
- A concept that was mastered goes back to "learning" when the learner keeps making errors with
  it: in Talk and Text scenes, typed answers, reviews or check-ins. The engine then brings it
  back as a refresher.
- The learner is never told "you're getting worse", and their displayed level never drops.
- Mastered means proven so far, not finished for ever. Speaking and scene sessions are where
  slipping concepts surface.

**Say it is practice, not scoring.** The learner hears the line and says it. Nothing is scored
and nothing counts toward mastery or level. Productive proof of grammar comes from typed
answers and from correct use in Talk and Text scenes. This replaces "Say it" in the mastery
rule above.

**Fresh start.** There are no real users yet. The overhaul starts with fresh data, pipelines and
engine. There is no obligation to migrate or keep old learner state, old mastery or legacy save
formats. Legacy compatibility code may be removed where it gets in the way.

## Decided (7 December 2026, late night): the speaking engine, feed order, and true personalisation

**The speaking engine is a core feature.** The learner speaks freely in the target language on
a prompt, for example a 5-minute journal: "Tell me about your day".
- **No stop button.** They start talking and swipe up when they are done.
- **Uninterrupted, with quiet help only for English.**
  - The session is free and interruption-free. Nothing pauses, nothing asks for a tap, and no
    error is pointed out while the learner speaks. Corrections all come afterwards.
  - The one live aid: when the learner switches to English for something they can't say,
    Okiri quietly shows how to say that part in French. It appears in a glanceable spot and
    doesn't interrupt.
  - The aid is intelligent, not word for word. It works out which part was missing and
    translates only that part, as it would fit into the learner's French sentence. A learner
    who goes French → English → back to French gets the English span bridged.
  - Nothing is shown for the French they speak. They know what they meant.
- **They can write instead of speaking.** A written entry works the same way and can mix
  English and French.
- **What Okiri notes while they speak:**
  - vocabulary misses (every English fallback is one);
  - grammar errors;
  - wrong word choices;
  - better or more natural ways to say something, including idioms and phrases.
- **The next swipe is a recap card.** It is short and selective:
  - what went well;
  - the main errors, with corrections;
  - phrases they could have used.
- **Audio is saved,** so learners can hear themselves improve over time. It is reached from
  Profile.
- **Everything feeds the engine:**
  - errors count as concept evidence and can unmaster a concept;
  - English fallbacks become core-word and phrase targets;
  - the learner's speaking style is learned (idioms or literal, their topics, their usual
    sentence shapes).

  The engine then teaches phrases and idioms that fit how this person speaks.

**Feed order: media first by default, then an adaptive mix the learner can override.**
- **The first card after Today is media**, because media draws people in.
- **After that, the engine decides the mix of card types**: videos, Shorts, full videos,
  news, discover cards, micro lessons, packs, Talk, Text, journal and so on. It is not random.
  It is a learned sequence that keeps variety.
- **Every card is skippable, and skips are learned.** The engine learns how each person likes to
  learn from what they engage with and what they scroll past:
  - someone who never uses Text sees Text less;
  - someone who always skips news sees less news and more of what they do engage with.

  Full analytics on every interaction feed this.
- **The learner can set their own daily sequence in Settings**, for example journal → news →
  lesson → media. Their order then wins over the learned one.

**One A1 is not every A1. Everything is tailored to the individual.** Two learners at the same
level who like the same content still get different versions of it.
- **Rewritten content** (news, stories) is rewritten per learner, not per level. It targets:
  - this learner's weak concepts and words they are close to knowing;
  - their core-word gaps;
  - their speaking style.
- **Video clips** are chosen per learner. From a long video, the window is:
  1. self-contained and understandable on its own;
  2. entertaining enough to watch;
  3. holding the transcript moments that teach this learner what they need, for example a
     form they keep missing.

  It is not simply the viral moment.
- **Videos can't be rewritten.** So the engine chooses which video, which window and which
  support to give, so that liked content also pushes the learner's own gaps.

It should be almost impossible for two learners to have the same feed.

**Discover cards (not news).** These are interesting web content tailored to the learner,
whether old or new. Examples:
- a recipe;
- a short history of an old football player;
- an interesting story online;
- a place, an invention, a piece of trivia.

They come from web search on the learner's interests (Perplexity through OpenRouter) and from
sources like Wikipedia, with attribution. They are rewritten at the learner's level like news,
lead with an image, and open into the same article reader. They are a separate card type from
news, so a learner who skips news can still get them.

## Decided (8 December 2026): language scope, switches, discover agent

**Language scope.**
- **Languages to learn:** every language written in the Latin alphabet is in scope now: French,
  Spanish, Portuguese, Italian, German, Swahili, Lingala, Yoruba and so on.
- **Languages in other scripts are deferred** (Japanese, Chinese, Korean, Greek, Arabic, Hindi
  and the like). Teaching a new writing system and its sounds is its own product.
- **Learners' own languages: 6 at launch,** with the architecture kept open for more (owner
  decision, 8 December 2026, revised).
  - The 6 are English, Spanish, Mandarin Chinese (Simplified), Hindi, Portuguese (Brazilian) and
    French. French was added the same day; French speakers matter for Lingala, because Kinshasa
    Lingala borrows heavily from French.
  - The app follows the phone's language automatically, falling back to English.
  - Translations are made by AI with no paid human review. There is no human engineering team:
    Claude builds it.
- Within that set, a learner whose language is Hindi, Spanish or Arabic gets the full app:
  - the interface in their language;
  - explanations, glosses, translations, Kiri and recaps in their language;
  - right-to-left layout where needed.

  English is not a pivot. Every pair (Spanish → French, Hindi → Swahili, and so on) is a
  first-class pair. (Hindi → Swahili, for example, is a valid pair: Hindi is a launch native
  language and Swahili is a Latin-script target.)
- **Every capability must work for every in-scope language**, not just the big ones:
  - live help, captions, the speaking engine, rewriting and TTS;
  - each one is routed per language to the best provider, or to our own fine-tuned model where
    none exists (`docs/language-expansion.md`).

  Deepgram is one provider among several, not the design. The code-switch detection must work
  where no provider tags languages per word, for example with two recognisers or LLM span
  detection.

**Language switches in speaking are flexible targets, not just words.** A switch to the
learner's own language can be:
- a word;
- a phrase or chunk;
- a conjugation or tense;
- a whole structure.

The learner may even say what they're missing: "I forget how to say *I didn't want to go to the
store* in the past tense." Okiri classifies each switch:
- **vocabulary** becomes a word target;
- **phrase** becomes a phrase or pack target;
- **grammar** becomes a concept signal, for example the passé composé. It is not counted as an
  error, but tells the engine this concept is needed.

The bridge Okiri shows live fits what was meant.

**Kiri remembers journals only if the learner opts in.** The learner is asked; with a yes, Kiri
may use facts from journals.

**Shared originals on the server, personal versions at delivery.**
- Source material is stored and cached on the server and shared by everyone: article text and
  images, discover research, transcripts.
- The rewritten, per-learner version is made when it reaches the learner. It is not stored on
  the server as shared content.

**The discover agent: a personal discovery engine.** Discover cards don't have to be existing
articles. A server agent:
- researches topics each learner is likely to find interesting;
- finds images;
- writes Okiri's own short pieces from the sources, credited;
- can also write original stories in genres the learner likes (for example sci-fi mini
  stories).

Originals are cached and shared, then tailored per learner.

**Lingala: build on Meta's MMS now (owner decision, 8 December 2026).**
- Okiri uses Meta's MMS speech models (MMS-1b-all with the Lingala adapter for recognition, and
  MMS-TTS for Lingala voice) while it is pre-commercial. Okiri fine-tunes and improves them for
  its own use.
- **Licence:** MMS is CC-BY-NC 4.0. Development, testing and adaptation are allowed. Any
  commercial use, including a paid or public release, needs either a licence from Meta or a
  swap to a model Okiri trained on a commercially usable base (XLS-R or Whisper).
- **To keep that swap cheap,** the lasting asset is the data, not the MMS weights. Every
  Lingala clip's audio, captions and corrections are kept as Okiri's own training set.
- **Recognition runs in a separate speech worker** (a Python service), not in Supabase Edge
  Functions. Captioning runs as a batch job; live use runs in chunks.

## Decided (8 December 2026): under-served languages first, pronunciation for every language

**Mission.** Okiri was started for languages the big apps don't serve well. African languages
are a priority, alongside the easy mainstream ones.
- **Easy mainstream adds:** Dutch, Polish, Czech, Vietnamese, Turkish, Indonesian, Swedish,
  Norwegian and others.
- **African languages:** each is added when it can be supported with measured confidence. Meta's
  MMS (recognition and TTS) is the base; our own data and fine-tuning build on it. Each
  language's readiness is measured, not assumed.

**Pronunciation and cadence are taught in every language.**
- **A distinct pronunciation card,** separate from Say it, which stays unscored practice. It
  teaches:
  - the language's sounds;
  - tones, where the language has them;
  - rhythm and intonation (cadence).
- **It gives feedback:** sound by sound, plus a "your pitch and rhythm against a native" view.
- **It does not count toward level** until its scoring is calibrated (D8).
- **Scoring must work for languages that commercial pronunciation APIs don't cover,** using
  MMS-based alignment, native reference audio cut from captioned native clips, and MMS-TTS
  references.

## Decided (8 December 2026): models that keep improving

The owner wants every language to get measurably more accurate as Okiri is used: day 700 must be
closer to native than day 1.

**Train our own where it is the bottleneck and the model is open:**
- speech recognition for under-served languages (MMS adapters);
- voices for languages without a good one;
- native-text models for small languages;
- pronunciation scoring;
- the recommender, which learns from every interaction.

For major languages, where commercial models are already near-native, measure them and switch
providers instead of training. Closed models are improved through retrieval of native examples,
prompts and provider choice.

**The improvement loop, per language and per model:**
1. **Collect:** audio, captions, corrections, learner signals, native text and video.
2. **Filter:** keep high-confidence data only, so the model never learns from its own mistakes.
3. **Retrain** on a schedule (monthly).
4. **Evaluate** on fixed held-out test sets that are never trained on.
5. **Ship only if better.**
6. **Track:** a per-language quality dashboard over time.

**Requirements:**
- The privacy policy and consent must cover using learner audio and corrections to improve the
  models.
- **Community native signal:** native speakers who use Okiri to learn another language are
  invited to rate snippets in their own language ("sounds natural / sounds off"). This gives
  ongoing native judgment at no cost.

## Decided (8 December 2026): the feed knows the learner's context

Like the big social apps, the recommender uses context, so the feed fits the moment.
- **Signals:**
  - time of day and day of week;
  - place type (home, work, commuting or other), with the learner's permission;
  - motion (still, walking, in a vehicle), with motion permission.
- **What it learns per learner,** for example:
  - speaking prompts get done at home;
  - at work only media gets watched;
  - in the car the learner likes audio.

  The card mix and order then tilt toward what this learner does in that context. They are
  never restricted to it.
- **Privacy:**
  - Permissions are optional, and the feed works without them.
  - Raw location never leaves the phone. The phone works out place types itself (home and
    work as clusters) and sends only coarse context labels, if anything.
  - Everything can be turned off in Settings.
- **Driving safety:** when the phone is moving in a vehicle, the app offers only hands-free,
  audio-only activities, such as listening and voice prompts read aloud and answered by
  voice. It never offers cards that need eyes or taps. The aim is a hands-free "car mode",
  with the safety and App Store rules for in-motion use observed.

## Decided (8 December 2026): ElevenLabs is the voice, used carefully

The owner compared Meta MMS and ElevenLabs samples in Lingala, Haitian Creole, Yoruba and French,
and chose ElevenLabs for quality. Cost is kept low by where and how voice is used:

1. **Generate once, share forever.** These are fixed sets per language, voiced once and cached
   for every learner, so their per-user cost is about zero:
   - word audio;
   - lesson and course lines;
   - pronunciation references;
   - pack phrases;
   - teaching examples.
2. **Per-learner audio only on demand.** Kiri's messages, Text scenes, rewritten articles and
   discover stories are text by default. They are voiced only when the learner taps play.
   Long read-aloud uses ElevenLabs' cheaper, faster model.
3. **Live voice is the only big cost and is metered:**
   - Talk scenes and voice calls with Kiri run on ElevenLabs' low-latency model (Flash), not
     the premium model;
   - each plan includes a monthly allowance of call minutes.
4. **Native voices.** Okiri records a native speaker per under-served language and uses
   ElevenLabs Professional Voice Cloning, so Lingala, Yoruba and Haitian Creole sound native,
   not like a French voice reading them.
5. **Video and the speaking journal need no generated voice:** the video audio is native, and
   in the journal the learner speaks.

Meta's MMS voices stay as an offline fallback and a research baseline, not the product voice.

**Owner clarifications (8 December 2026):**
- **Phrases and sentences are voiced whole, never stitched from single words,** so they keep
  natural intonation.
  - Each exact sentence is voiced the first time anyone taps it, then cached and reused for
    everyone.
  - Lines from native video use the video's own audio, cut using caption timestamps.
  - Tapping a word or phrase has no visible limit. Abuse protection only, invisible to normal
    use.
- **Read-aloud is available to every learner** for any article or story, on demand.
- **A shared, growing lesson library.**
  - Micro lessons, packs, explanations and example sets are generated once and saved
    server-side, keyed by concept, level, native language and theme. Examples: a passé
    composé micro lesson; the same lesson themed around basketball.
  - Personalisation comes from choosing which saved item each learner gets, and when. A new
    variant is generated only when none fits; it is then saved for the next learner with the
    same need.
  - Engagement and outcomes rank the variants, so the best ones rise.
  - Audio for library items is cached the same way.

## Decided (8 December 2026): live Talk and calls behave like a real person, analysed afterwards

The owner tested a live Kiri demo (ElevenLabs Agents with v4 Turbo) and approved the direction.
It applies to Kiri calls and to every Talk-scene character.

- **Target language only.** The character never speaks the learner's own language.
  - Asked "how do I say…", or hearing a phrase in the learner's own language, the character
    helps inside the target language: it gives the words, rephrases simply, or gives a short
    example, then carries on.
- **Reacts like a real person:**
  - "Quoi ? Je ne comprends pas…" when it doesn't understand;
  - "Tu veux dire… ?" when something doesn't fit;
  - pushes back and re-asks when the answer misses the question.
- **No corrections during the call.**
- **After every call, the same analysis as the speaking engine** (docs/speaking-engine-design.md):
  - grammar errors by concept;
  - better phrases and idioms;
  - vocabulary gaps, including every "how do I say" moment;
  - pronunciation notes.

  It produces a recap card and feeds mastery, core words and the speaking-style model.
  Transcripts and audio come from the call. Agent platforms provide post-call transcripts and
  webhooks.
- **Voices.** v4 Turbo for anything live or generated per learner on demand (about 100 ms,
  half price). Full v4 for content generated once and cached (words, sentences, lessons,
  read-aloud of shared originals), where quality matters most and the cost is paid once. The
  owner compares the two by ear and can switch everything to Turbo.
- **Platform choice to evaluate.** ElevenLabs Agents (recognition + LLM + voice in one, with
  turn-taking) versus Okiri's own pipeline from the speaking-engine design (Deepgram and an
  LLM). The agents platform does not accept Lingala as a conversation language today, so
  under-served languages need Okiri's own recogniser (MMS) in the loop.

## Decided (8 December 2026): two speaking modes, and a language ramp for beginners

**Two different speaking modes.**
- **Kiri conversation (coach).**
  - Kiri is a friend who coaches.
  - Small slips pass. When the learner is clearly way off, Kiri nudges lightly in the moment:
    "Tu veux dire… ?", "On dit plutôt…". This is not sensitive to every error.
  - Kiri helps when asked.
- **Scenarios and missions (in character).**
  - A goal to accomplish, for example "order a chicken sandwich at a restaurant".
  - The character behaves like the real person in that situation and does not teach or help.
    The learner must get it done, and the mission is judged on whether they did.
  - Scenarios unlock by level.
- **Both modes get the full analysis afterwards:** grammar, better phrases, vocabulary gaps,
  pronunciation and the recap.
- The speaking journal stays uninterrupted, with the quiet English-span aid only.

**Kiri ramps from the learner's own language to the target language.**
- A learner who starts from zero can't benefit from a target-language-only conversation.
- At the start, Kiri speaks mostly the learner's own language and coaches them into the
  target language one phrase at a time.
- As the learner's level and proven phrases grow, Kiri uses more target language and less of
  theirs.
- Past a threshold, Kiri switches to the target language only and tells the learner so.
- The mix is set from the learner's level and evidence, never a fixed schedule.
- Scenarios are target-language only and unlock at their level.

## Decided (8 December 2026): voice models and live-call routing

- **Voices:** ElevenLabs v4 is the standard for all generated audio. v4 Turbo is used for live
  calls only.
- **Live calls are routed by language:**
  - **Every language the ElevenLabs Agents platform accepts as a conversation language:**
    ElevenLabs Agents, embedded in Okiri through its iOS SDK. Okiri's own LLM endpoint
    supplies Kiri's brain, memory, scenarios and the language ramp.
  - **Languages it does not accept:** Okiri's own pipeline, with MMS-based recognition, the LLM
    and ElevenLabs v4 Turbo voice.
- **Checked 8 December 2026 by creating test agents:**
  - **Accepted:** French, Spanish, Portuguese, Italian, German, Dutch, Polish, Czech,
    Vietnamese, Turkish, Indonesian, Swedish, Norwegian, Danish, Finnish, Romanian, Tagalog,
    Hungarian, Catalan, Hausa, Swahili, Yoruba, Zulu, Somali and Wolof.
  - **Rejected:** Lingala (ln), Haitian Creole (ht) and Igbo (ig).
  - **"Accepted" is not quality.** Recognition accuracy for Yoruba, Wolof, Somali and Zulu
    must be measured before relying on it (see docs/african-languages.md).
- **The speaking journal always uses Okiri's own pipeline,** because it needs code-switch
  detection.

## Decided (8 December 2026): owner answers to the open session decisions

- **Gemini key:** rotated by the owner.
- **News and discover both come from Perplexity search** (Sonar through OpenRouter).
  - There is no hand-built outlet catalogue.
  - Every result keeps its cited sources. Okiri records the outlet (CNN, MSNBC, ESPN…), and
    that is what learners follow.
  - Following an outlet narrows searches to that outlet's domain.
  - Images come from the search result's images where available; otherwise a licensed stock
    image by topic.
  - The discover agent and news ingest from the discover-agent branch are adapted to this
    source in the next wave. The outlet `extraction_allowed` gating becomes unnecessary,
    because Okiri rewrites from Perplexity's sourced material.
- **Lingala voice:** ElevenLabs v4. A native voice clone comes later.
- **Speech-service hosting is deferred.** Until Lingala, Haitian Creole or Igbo have learners,
  speaking in those languages is record-then-recap (batch). The warm GPU for live calls is
  revisited then.
- **Learner consent for training:** approved. It is opt-in per learner, and deletion is
  honoured.
- **Guests (no account yet):** no per-learner rewrites. Guests get the shared level version of
  each article (cached once, shared by all guests). Per-learner rewrites start once the learner
  has an account.
- **The fact-check judge runs on every rewrite at first.**
  - Track its pass rate. Once accuracy holds at about 90%+, switch to sampled audits (for
    example 5%) to cut cost.
  - The judge's verdicts become training data, used to improve the rewriter and to train a
    smaller, cheaper judge over time.
- **Grading is lenient, with a note.** Answers that are close enough (for example "Vas-y" typed
  whole into a "___-y" blank) are accepted, and the learner sees the exact expected form
  alongside.

## Decided (8 December 2026): free means "not committed yet", and launch broad

**Free and guest learners get shared level versions, never per-learner rewrites.**
- Every article and story has one version per level (A1, A2, …), made once and shared by
  all free and guest learners.
- The discover-agent branch's "8 anonymous rewrites per install per day" allowance is
  dropped.
- Per-learner rewrites are a paid feature.
- Free is the pre-commitment stage: no paywall at download, then pick a language, take
  placement or let Okiri figure it out, and start. The goal is that anyone using the app for
  more than about two weeks is on a paid plan. The trial and conversion design follow this.

**Launch with many languages.** Features are switched on per language by readiness, instead of
holding languages back.
- Every language whose core works ships at launch: feed, captions, Kiri text, scenes, packs
  and grading.
- Any feature that isn't ready or is too costly for a language is simply off for it and
  doesn't appear in the feed. Examples: live calls in Lingala before it has learners;
  pronunciation scoring before it's calibrated.
- This uses the per-language capability flags from FE-21 (`LanguageReadiness`).
- Authored lessons arrive per language as they are written. AI-driven features (Kiri,
  scenes, packs, rewrites) carry a language until then.
- **Code-switch detection for any language,** for example Swahili with English mixed in, does
  not need a vendor with per-word language tags. A multilingual recogniser writes English
  words as English, and a language-ID / LLM pass over the transcript marks the spans. This is
  days of work, not weeks.

**Lessons are generated, not hand-built per language (owner direction, 8 December 2026).**
- **The concept map is the only fixed backbone per language.** It lists what to learn per
  level, with descriptions and prerequisites, and is written by agents in days per language,
  in parallel.
- **Full lessons, micro lessons, word packs, phrase packs and scenario packs are generated on
  demand** from:
  - the concept and level;
  - the learner's unknown words;
  - their recurring errors;
  - their interests;
  - their native language, for explanations.

  A word pack built from the words a learner keeps tapping is a lesson in itself.
- **Every generated item passes automatic checks before anyone sees it:**
  - an LLM judge for correct, natural target language;
  - rule checks that every question is gradable, with accepted alternatives, so mastery proof
    stays trustworthy;
  - learner "this looks wrong" reports.
- **Every passing item is saved to the shared lesson library and reused** for the next learner
  with the same need. New items are generated only when nothing fits.
- **A small starter set per concept is generated up front for each language,** so day one is
  not empty and test probes stay consistent.
- **Existing hand-authored French content stays** as starter sets and quality anchors.
- **Quality bar by language tier:** major languages are high from day one. Low-resource
  languages lean harder on the judge, native feedback and the improvement loop.

**Reuse or regenerate: an explicit library-fit decision (owner direction, 8 December 2026).**
- **Item types reuse differently:**
  - concept lessons (for example passé composé) are highly reusable;
  - word and phrase packs are reused when their word or phrase set matches the learner's
    targets closely enough;
  - niche items tied to one learner's specific phrase or error are mostly personal.
- **For each need, the engine scores the best library candidate on:**
  - concept or target match;
  - level;
  - the learner's native language;
  - comprehensibility for this learner (known-word coverage);
  - interest or theme match;
  - not already seen;
  - the item's quality and outcome score.

  Above a threshold set per item type in Tuning, the item is reused. Below it, a new item is
  generated, checked and added to the library.
- **Outcomes promote or retire variants:** completion, accuracy and later retention. Thresholds
  are tuned from measured outcomes in the FE-1 simulation and the beta.

**The engine leads the learner along the map; it doesn't wait for them to fail (owner
direction).**
- Level implies what the learner doesn't know yet. An A1 learner is assumed not to know the
  passé composé, B1 vocabulary and so on, without having to show it first.
- The engine proactively introduces the next concepts, words and phrases on the learner's path,
  through every channel:
  - videos and news, chosen partly because their content contains the next targets;
  - micro lessons and word packs;
  - scenes and Kiri.
- Proven gaps (errors, lapses, "how do I say") are a second, additive signal, not the only
  driver.
- The result is a guide through the fluency map, delivered through content the learner likes.

**Balance: entertainment first, learning woven in (owner direction, 8 December 2026).**
- **Comprehension zones per learner**, from known-word coverage of each item:
  - **comfort** (about 95%+ understood): pure enjoyment and still practice;
  - **stretch** (about 85–95%): the gist plus 1–3 path targets, highlighted;
  - **learning cards**: micro lessons, packs, checks.

  Research basis: readers need about 95–98% word coverage for comfortable comprehension, and
  extensive easy input builds vocabulary.
- **Default session mix,** which is then learned per learner from finishes and skips:
  - about 55–60% comfort and pure taste picks (liked content even with little learning value,
    for example a favourite show's clip);
  - about 25–30% stretch;
  - about 15–20% learning cards (more at A1, fewer later).

  Every number lives in Tuning.
- **Flow control:** a target of about 85% success within a session, the "85% rule" for
  optimal learning (Wilson et al., 2019).
  - After a hard card, a missed check or a fast skip of a hard clip, the next few cards ease
    off.
  - When the learner is cruising, a stretch card is slipped in.
  - It must never feel like an exam.
- **Visible wins:**
  - "You understood 92% of this clip";
  - weekly "words you now recognise in videos";
  - Kiri celebrating milestones;
  - re-watching an early clip to feel the difference.
- **Context and control:** context signals tilt toward comfort (work, late night, just after
  a lesson). An optional Chill ↔ Push me setting is available.

**Comprehension checks on media (owner direction, 8 December 2026).**
- **On demand:** any video, clip, article or story has a "Check my understanding" action. It
  gives 2–3 quick questions generated from that item's transcript or text: gist, one detail,
  and one word or phrase in context.
- **Sometimes automatic:** the next card after a watched clip or a read article is that item's
  comprehension check.
  - It is rare. It counts toward the learning-card share and the flow controller (about 85%
  success).
  - It never follows a fast skip.
  - It favours stretch items over comfort items.
- **Questions are mostly tap answers** (multiple choice, true/false).
  - At low levels, questions and options are in the learner's own language, testing
    understanding of the target-language content.
  - At higher levels they move into the target language.
- **What the results feed:**
  - listening and reading comprehension estimates;
  - recognition evidence for the words and concepts the questions target (only recognition
    evidence, per the mastery rule);
  - the visible wins ("you understood this clip").
- **Checks are generated once per clip window or article version and level,** then saved to the
  shared library and reused, with the same fit-and-quality checks as other generated items.

**Owner decisions (8 December 2026, late):**
- **No volunteer native reviewers for now.** Quality comes from automatic checks, learner
  reports and the improvement loop.
- **Lingala is in the first launch group** (wave A), alongside French, Spanish, English and
  Swahili. Its full A1–C2 concept map is docs/curriculum/ln.md.
- **The default feed mix is approved:** about 55–60% comfort, 25–30% stretch and 15–20%
  learning cards.

**No "you understood N%" claims (owner decision, 8 December 2026).** This supersedes the
"visible wins" bullets above.
- **Not tapping a word does not prove the learner knows it.** People skip words they get from
  context and words they never bother to look up.
- **The known-word model stays internal** and is used only to choose content.
  - It is a probability estimate: priors from the word's frequency band and the learner's
    level, updated by graded evidence (checks, typed recall, packs, scenes).
  - A missing tap is at most weak evidence, never proof.
  - Comprehension zones are estimates used for selection, never shown as scores.
- **Visible wins use only things the learner actually proved or did:**
  - comprehension-check results ("3 of 3 on this clip");
  - words and phrases proven in graded practice;
  - concepts mastered;
  - minutes of target-language video watched and articles finished;
  - speaking sessions completed;
  - Kiri milestones.
- **Wave 2 follow-up:** remove any "you understood N%" display that FE-6 produced, and make sure
  non-taps are not treated as known.

**Real usage defines the target; frequency first (owner decision, 8 December 2026).**
- **The goal is conversational language as natives actually speak it.**
  - For Lingala that means Kinshasa Lingala including its natural French: French numbers,
    common French words and set phrases that Lingala speakers really use.
  - These are taught as correct, not marked as errors.
  - The concept map and the grader accept such code-switches where real native material
    shows them.
- **Recognition-only concepts.** A grammar form that is correct but rarely produced in real
  native speech is taught for recognition only. Examples: Lingala's finer past distinctions
  and formal agreement; French passé simple.
  - It is mastered on recognition and comprehension evidence.
  - The productive-use requirement in the mastery rule applies only to concepts that natives
    actually produce.
  - **Implementation:** a per-concept `productive` flag in each language's concept map,
    honoured by MasteryRule and LevelProgress.
- **Frequency first, for every language and for Lingala especially.** A few hundred of the
  most frequent words cover most everyday speech; for French, the top 500 lemmas cover about
  83% of spoken words. For Lingala:
  - build its frequency list from real speech: WAXAL transcripts, transcribed Radio Okapi
    bulletins and Okiri's own captions;
  - measure its coverage curve;
  - make the top ~500 words and phrases, French loans included, the core-words track from
    day one.

**Frequency-first is the standard for every language (owner decision, 8 December 2026).**
- Each language's high-frequency core of words and phrases is the backbone of what is taught,
  alongside the core concepts and comprehension. Rare vocabulary only comes in where the
  learner's interests or content call for it.
- Proven gaps are still noted and woven in, but lessons, packs and selection make sure the
  core is nailed first.
- Each language gets a spoken-frequency list (French already has one; Lingala is being built),
  and the core-words track and the planner use it.

**Speed controls everywhere (owner direction).**
- **Videos: scrub anywhere to change speed.**
  - A horizontal drag anywhere on a playing video changes its playback speed. Left is slower,
    right is faster, in steps from 0.5× to 1.5× (the player's supported rates).
  - It snaps to 1×, shows a clear speed indicator and gives haptic ticks.
  - Vertical swipes still move between cards.
  - Seeking stays on the progress bar only.
  - Speed is remembered per learner and can be set per language level.
- **Read-aloud and generated audio:** clear speed controls (chips or a slider, for example
  0.75× / 1× / 1.25×) in the article reader and on every audio player.
  - Speed is applied on the device with pitch kept natural, so cached audio is reused rather
    than regenerated.
- **Kiri and scenes:** a "speak slower" control, which uses the voice's speed setting.

## Decided (8 December 2026, night): priorities

- **Who learns what.** Most learners of Lingala, Swahili, Haitian Creole and similar languages
  will be English (and French) speakers learning them: diaspora, heritage and interested
  learners, not native speakers learning English. So **Android and a low-data / offline mode
  are deferred.** Revisit them if Okiri targets learners inside those countries.
- **Safety:** standard AI-app guardrails for Kiri and the scenes. These are:
  - refuse harmful requests;
  - safe handling of self-harm and crisis mentions, pointing to help;
  - no sexual content;
  - no romantic role-play;
  - age-appropriate behaviour;
  - a content filter on generated stories and rewrites.

  Nothing beyond what a normal AI app has.
- **Proving people learn is a priority.** Track each learner's level over time:
  - where they start;
  - how fast they reach each next level;
  - retention of proven items over time.

  Results are reported per cohort and per language. This sits alongside real placement.
- **Real placement without heavy exams:**
  - a short adaptive placement test, optional and quick;
  - continuous level-setting from early interactions, so learners are placed as they use the
    app rather than through a long exam.
- **Rename the project to Okiri:** the code project, targets, folders and the Rork app name,
  after wave 2 lands.
- **Builds and device testing run through Rork,** not GitHub Actions.

## Proposed (8 December 2026): music card

- A feed card plays about 15 seconds of a target-language song. The lyrics are blurred, and the
  learner can wipe the blur away. The card lets the learner explore the language's music.
  Design and licensing: docs/music-card.md.
- **The audio may come from YouTube's player** (the official music video, at a chosen window).
- **Lyrics need a licence.** This applies even when Okiri transcribes them itself, and copying
  from Genius or similar sites is not allowed. Lyrics come from a licensed provider (for
  example Musixmatch) or from partner artists.
- **Partner artists.** Independent artists (Congolese, Haitian, East African, …) give Okiri
  rights to their songs and lyrics in exchange for exposure. **Later (future idea):** once Okiri
  has a large audience in a language, artists can pay for featured placement.
- A music lawyer reviews the card before launch.

**Music: decided (owner, 8 December 2026). This replaces the music-card proposal above.**
- **No licences and no blur mechanic for now.** Music videos from YouTube play like any other
  video, through YouTube's player, never behind the paywall.
- **Lyrics show the same way subtitles show on any video,** with normal tap-to-learn. Where a
  video has YouTube's own captions, those are preferred. The owner accepts the residual lyrics
  risk; docs/music-card.md keeps the analysis for later. Phase 0 there (switching off subtitles
  on music) is not adopted.
- **A distinct "music" content type,** built light:
  - music videos are tagged as music (YouTube category 10 plus the topic tree's music node) and
    shown with a small "Music" label;
  - learners can follow artists (channel follows), and taste learns how much music each learner
    wants;
  - the clip window prefers the chorus (the most repeated lines in the transcript);
  - a "replay line" control is added, and the speed controls apply;
  - occasionally a comprehension check follows ("fill the missing word"), using the existing
    check generator.
- Partner artists and paid artist placement remain future ideas.

**Music and speaking: follow-ups (owner, 8 December 2026).**
- **No music-only controls.** Speed (scrub sideways) and "go back to this line" (tap a word or
  line in the captions) work the same on every video. Music gets no extra replay mechanism.
- **Music is tagged as its own type, and taste remembers it:** the genres and artists a learner
  ends up liking feed music suggestions (artists, genres, more of what they replay).
- **Languages without live code-switching:** the session runs without live bridges, and the
  native-language parts are found after it. Transcription starts during the session (the
  recording goes up in chunks as the learner speaks), so the results appear almost at once.
- **Simplify the journal to one path.** Speech → transcript → an LLM reads the transcript and
  finds the native-language parts and the gaps. The only thing that differs by language is
  which recogniser writes the transcript: live where a live recogniser handles the language,
  chunked during the session where only our own recogniser does (Lingala, Haitian Creole, Igbo
  until hosting). Swahili moves to a live recogniser if one covers it, which is to be checked.
- **"Recap" in the speech code means "transcribe after the session", not a separate feature.**
  Rename it (for example `speak-transcribe`) so it is not confused with the recap card.
- **Per-learner limits on that endpoint are only a safety cap** against a bug or abuse sending
  the same recording in a loop. Make them generous (for example 30 a day), not a product limit.

**Wave 2 decisions (owner, 8 December 2026).**
- **Mastered is earned, and learners can see it slip.** It is earned at roughly 85% recent
  accuracy plus proof on two different days. One or two misses never take it away. When recent
  accuracy falls well below that over a meaningful number of answers, the concept visibly shows
  as slipping ("needs a refresh") in the Library and in the feed's progress cards. The feed
  brings it back, and it returns to mastered once the learner is consistent again. The extra
  speaking-only rule ("a second miss within 14 days") is dropped; speaking misses simply count
  at lower weight. The level never drops.
- **News images:** the outlet's own photo, credited "Image: <outlet>".
- **Fact-check records** are kept for 6 months, not 365 days.
- **Every news item or article shows the date it was published** (the source's own date).
- **Paid personal rewrites:** the 24-hour cache stays.
- **Everything is stored in the learner's account,** not only on the device. The vocabulary
  model syncs with the account like the rest of the learner's state. Feed requests still send
  only the small set of learning words they need.
- **Learning-card share** (A1 20% down to C2 15%) and the **news search budget** (about $1.40 a
  day inside the $5 daily AI budget) are kept.

**Wave 2 decisions: what was built (8 December 2026).**
- **Mastery: earned, held, slips visibly, comes back.** The rule (`MasteryRule`) now reads the
  estimate against its own lines, all in `Tuning`:
  - *Earn:* the estimate at or above `masteryEarnThreshold` (0.85), on at least `minObservations`
    (4) answered observations, plus the existing proof (two days, recognition and recall,
    productive use for grammar).
  - *Hold:* once earned the concept holds mastery (`Concept.holdsMastery`). It slips only when
    the estimate is below `masterySlipThreshold` (0.6) AND at least `masterySlipMinAnswers` (4)
    graded answers have landed since the estimate last stood at the earn line. One or two misses
    never cause a slip, two missed check-ins at double weight included.
  - *Slipping* (`MasteryStatus.slipping`, "Needs a refresh") is a concept the rule counted once
    (`provenAt`) that is no longer mastered. It shows in the Library's skill tiles (status line
    and a "Needs a refresh" chip that appears only when something has slipped) and as one
    "Needs a refresh" progress card per slip in the feed (`FeedProgressMoment.conceptSlipping`,
    shown for `feedProgressSlippingDays` = 7 days after the slip). The copy never says "worse".
  - *Back:* mastered again as soon as the estimate is back at the earn line. The proof is kept,
    so no fresh second day is asked.
  - *The engine's own belief is separate.* `Concept.state` keeps `masteryThreshold` (0.75) and
    keeps driving selection, check-ins and the readiness gates (reading unlock), as the rule's
    header always said. Two quick misses can still drop that belief, which only makes the
    engine re-check the skill quietly; what the learner sees does not move. Raising the
    engine's own line to 0.85 instead was tried: the 60-day simulations then unlocked reading
    on day 48 instead of 20 and under-credited 17 skills the learner held, so it was not kept.
  - *Bringing it back:* a slipping concept reads as lapsed for the feed's proving and refresher
    cards (`ConceptTargets`) and for the selector's lapse bonus (`ConceptSelector`).
  - *Estimator memory:* `evidenceRecency` 0.85 → 0.93. At 0.85 a streak of answers at a weight
    under 0.7 could never reach the 0.85 earn line, so a skill answered only in true/false,
    match or easy items could never be mastered (`masteryReachableWeightFloor`, now derived from
    the earn line; lowest shipped weight 0.40, floor 0.33). At 0.93 earning wants about 90%
    recent accuracy and slipping sets in below about 61%, over roughly the last 14 answers.
  - *Old saves:* a concept saved before the hysteresis that the rule counted mastered is held,
    so nobody's skills show as slipping after the update.
- **Level-up choice: a slipping concept still counts toward the level.** It was proven once
  (`provenAt` is kept), so it counts toward the current level-up as well as the level already
  shown; the displayed level never drops. A learner can therefore level up while one counted
  skill needs a refresh; the feed keeps bringing that skill back.
- **Speaking:** the speaking-only lapse corroboration ("a second miss within 14 days") and its
  settings are gone. A speaking miss books at once at the speaking weight (0.8, the scene
  weight); the hysteresis protects mastery as it does for every other source. Ledgers saved with
  the old fields still decode.
- **News images:** `newsSearch.returnImages` stays true: the outlet's own photo, credited
  "Image: <outlet>", is a card's default lead; licensed stock only when the search has none.
- **Fact-check records:** `judgeLog.retentionDays` 180; migration 0015's housekeeping job
  (not deployed) prunes `judge_verdicts` at 180 days. `lesson_rejections` (0016) keeps 365 days:
  it is the lesson generator's rejection log, not the fact-check record.
- **Published dates:** the source's own date flows from the news search (`publishedAt`, null
  when absent or unreadable) through the original, the rewrite and the shared level version
  (`Rewrite.publishedAt`) into the feed v2 item's `publishedAt`. The app shows it on news and
  article cards in the reader's locale ("Okiri summary · Le Monde · 3 Dec 2026",
  `FeedV2Item.newsCreditLine`, `PublishedDate`). No date, no date shown; never the fetch time.
  Okiri's own discover pieces and stories are dated when Okiri publishes them.
- **Vocabulary model in the account:** `ProgressSnapshot.vocabulary` carries every language's
  model, compacted (at most `vocabSnapshotLemmaCap` = 3,000 lemmas, proven first, then the most
  recently observed, each with its `vocabSnapshotObservationsKept` = 4 newest observations).
  Applying an account row merges per lemma by observation time (the later evidence wins; on the
  same day the record with more observations, then the account's), so neither device loses
  words. Rows without the field decode and leave the device's model alone. Feed requests still
  send only the ≤ 20 learning lemma ids.
- **Unchanged, as decided:** the 24-hour personal-rewrite cache, the per-level learning share
  and the news search budget.

**No mascot (owner, 8 December 2026).** The fox mascot is removed: `KiriView`, the `KiriPoses`
sprite sheet, `KiriMood` and its streak settings. No screen still showed it. The AI tutor
feature stays. Marketing uses a consistent narrator voice per language account, not a character.
Note for later: the app icon is a fleur-de-lis, a French symbol, which a multi-language app will
probably want to replace.

**Social videos (owner, 8 December 2026).** No character or mascot; one narrator voice per
language account. Full-screen portrait, dynamic: something changes every 1.5–3 s, with
hand-drawn doodles drawn on in sync with the words, cards over the footage, and light sound
effects (template v2). Story and news use real images of the real subject, with credits. New
mode: **English source → target language.** A viral clip or news story English speakers
already know is shown in English, then shown as you'd naturally say it in the target
language, explained conversationally.

**Social videos: follow-ups (owner, 8 December 2026).**
- **Hooks.** For viral clips, the clip itself is the hook. Other types open with an on-screen hook
  in the first second. Render 2–3 hook versions per video and learn which works per account.
- **Loops.** Make videos loop. Experiment with ending some on a question for the comments
  against the clean loop.
- **No app UI in videos.** End on the Okiri logo and tagline only. Viewers find the app
  themselves, so the content stays genuinely useful and never feels like an ad.
- **New types:**
  - how the dub said it (famous English film lines in the official target-language dub);
  - photo and carousel posts;
  - sports commentary of famous moments, including English calls adapted into the target
    language (for example a famous English play-by-play line, but in French);
  - pronunciation traps.
- **Automation goal:** post automatically to each language's Instagram and TikTok accounts,
  with automated checks instead of manual approval. How far this goes is to be decided: see
  the plan in the reply.

**Open decisions answered (owner, 8 December 2026, night).**
- **Mastery:** earned at about 90% recent accuracy, as built. Coming back after a slip takes
  about 15–20 good answers in a row. That stays for now.
- **Lesson rejection log** (`lesson_rejections`) is kept 6 months, like fact-check records.
- **Lingala:** French function words used in Lingala (*le*, *du*, *des* …) stay, as their own
  "French in Lingala" group, taught for recognition first.
- **Pronunciation feedback** in every language uses the free MMS-based scoring at the Practice
  level. It does not count toward level-up. The paid Azure option for French is dropped.
- **Typed answers:**
  - accept colloquial spoken forms (e.g. « Qui tu as invité ? »), leniently with a note;
  - treat the homophones a/à, ou/où and la/là as wrong when swapped. They are not
    accent-folded.
- **Speaking:**
  - Haitian Creole stays on our own pipeline;
  - live help for new language pairs comes only after one pair is measured;
  - wave C journals turn on at their launch;
  - live Swahili gets an accuracy check before we rely on it.
- **Yoruba** stays off for now.
- **Goal: a real, live beta of the redesigned Okiri this week.** Engine waves continue
  automatically, overnight included. See docs/beta-plan.md.

**Marketing: owner-run for two months, then an agency (owner, 8 December 2026).** Agreed,
in this order:
1. install-source tracking with per-channel links and a weekly dashboard;
2. an App Store kit: custom product pages per language, keyword fields per storefront,
   screenshots from the pipeline, in-app events, a well-timed ratings prompt;
3. a web "how many words do you know?" quiz with share cards;
4. phrase and frequency pages on one site, in folders per language (`okiri.app/lingala/...`),
   starting with Lingala and Haitian Creole;
5. a Reddit and Quora daily digest with drafted replies that the owner posts. No paid Reddit
   "services", no fake accounts;
6. YouTube Shorts, Pinterest and an auto-generated phrase newsletter on top of the video
   pipeline.

No bought followers or views; paid promotion goes through the platforms' own tools. The domain
is not bought yet. Estimated tool cost is about $100–200 a month, before promotion spend.

**Languages and video follow-ups (owner, 8 December 2026, morning).**
- **Eight more launch languages, fully launch-level with no "beta" label:** Tagalog, Jamaican
  Patois, Somali, Twi, Nigerian Pidgin, Catalan, Cape Verdean Creole and Cebuano. They join
  Waves A–C and Haitian Creole and Lingala. Lingala and Haitian Creole also lose the beta label.
  - Each gets the full treatment: a concept map, a frequency plan, content sources and routing.
  - Where live speaking or pronunciation feedback is less exact, a different route is fine.
  - Every language should be just as immersive, with as much content.
- **Speech:** test Meta's Omnilingual ASR (Apache-2.0) against MMS.
- **Videos:**
  - far fewer whoosh sounds: only on a big moment, at the editor's discretion;
  - royalty-free background music in some types, especially news and discover stories;
  - explore longer-form series in the style of story creators. The owner will send reference
    videos.
- **Nine more launch languages** (owner, 8 December, morning): Danish, Finnish, Romanian,
  Hungarian, Malay, Croatian, Slovak, Afrikaans and Galician, all at full launch level. Each
  gets concept maps and readiness briefs in the next mapping round.
- **Non-Latin scripts** (Japanese, Korean, Chinese, Hindi, Russian, Arabic, Greek): under
  discussion. See the reply on what a shared non-Latin foundation needs.

**Non-Latin languages added (owner, 8 December 2026, morning).** Japanese, Korean, Chinese, Hindi,
Russian, Arabic and Greek join the launch list. This completes the launch list.
- **The shared non-Latin layer:**
  - a script track as feed cards and practice: sound first, mnemonics, **finger tracing**;
  - reading aids that fade (pinyin, furigana, romanisation), with tap-to-read always available;
  - word segmentation and lemmatisation plug-ins per language;
  - tile and romanised answer formats;
  - per-script grading;
  - right-to-left layout for Arabic.
- **Order:** Korean and Russian first, then Hindi and Greek, then Japanese and Chinese, then
  Arabic.
- **Defaults chosen under the owner's delegated discretion** (to verify):
  - Mandarin with simplified characters, traditional accepted;
  - Japanese: standard Tokyo, with politeness levels taught explicitly;
  - Hindi, with Hinglish recognised;
  - Arabic: Egyptian Arabic for listening and speaking (the most widely understood spoken
    variety in media), Modern Standard Arabic for reading and news;
  - Russian, Greek and Korean: the standard varieties.
- **Owner's delegation:** overnight, the lead may make the design calls needed to make these
  languages work fully, without asking first, and records them here and in docs/beta-plan.md.

**The full launch list (49 target languages):**
- **Original waves:** French, Spanish, English, Portuguese (BR), German, Italian, Dutch,
  Turkish, Polish, Indonesian, Vietnamese.
- **Added later:** Czech, Swedish, Norwegian, Danish, Finnish, Romanian, Hungarian, Malay,
  Croatian, Slovak, Afrikaans, Galician, Catalan.
- **Underserved:** Swahili, Lingala, Haitian Creole, Tagalog, Cebuano, Jamaican Patois,
  Nigerian Pidgin, Somali, Twi, Cape Verdean Creole.
- **Non-Latin:** Japanese, Korean, Chinese, Hindi, Russian, Arabic, Greek.

**Learning several languages at once (owner, 8 December 2026).**
- **Learners can learn more than one target language at a time.** Each language is like its own
  account: switching changes the whole app. That covers the feed, Learn path, Library, level,
  mastery, vocabulary, taste and follows, Kiri's memory of the language, and placement.
- **The top-right avatar now opens a quick language switcher,** not the full Profile. It's a
  compact drop-down listing the learner's languages (each with its flag-free label and level
  ring, the active one checked), plus "Learn a new language", plus "Open profile".
- **"Learn a new language"** runs a short onboarding for that language: the "placement or let
  Okiri figure it out" choice. Nothing in the current language is lost.
- **Defaults chosen under delegated discretion** (to verify):
  - one subscription covers every language;
  - one streak across all languages (any language's learning counts);
  - the native language is shared;
  - the feed stays one language at a time;
  - the last-used language opens on launch;
  - the account syncs every language's state.

**Round 1 language decisions, taken under the owner's delegated discretion (8 December, to verify).**
- **Spelling and variety:**
  - Jamaican Patwa: everyday spelling, with JLU as the pronunciation layer;
  - Nigerian Pidgin: BBC Pidgin spelling;
  - Cape Verdean: ALUPEC, Santiago variety;
  - Twi: Asante spellings;
  - Somali: dh/r both accepted;
  - Catalan: Central, with Valencian as a selectable variety;
  - Taglish and Bislish: taught as real registers. The English words natives use are accepted
    and never required.
- **Display names:** "Tagalog (Filipino)", "Jamaican Patwa (Patois)", "Cebuano (Bisaya)",
  "Catalan" (Valencian as a named variety).
- **Quality tiers:** Somali, Twi and Cape Verdean on the tier-3 review queue, with no beta label.
- **Recognition-only exemptions:** granted for the listed grammar concepts, as for Lingala.
- **Speech:**
  - one shared turn-based call loop for languages ElevenLabs Agents rejects (jam, pcm, kea, tw,
    ht, ln);
  - Okiri's own pronunciation scorer on Omnilingual (Apache-2.0);
  - live-recogniser entries set from the bake-off results.
- **Heritage learners** (jam, tl, so, tw, kea): a short heritage level check instead of starting
  at A1.
- **Build order:** tl before ceb; jam with pcm (a shared harness and spelling normaliser).
- **Not adopted:** the briefs' recommendation of paid native reviewers per language conflicts
  with the owner's "no native/volunteer reviewers" decision. It is left for the owner.

**Round 2 language decisions, under delegated discretion (8 December, to verify).**
- **Script concepts** in the seven non-Latin maps are categorised as pronunciation, plus a
  reading-gate concept. There is no new GapCategory and no validator change; ru and el move
  their script concepts out of grammar in wave 7.
- **Configuration:** recogniser entries are set from bake-offs in wave 7, and a `no` → `nb` alias
  is added.
- **LLM tiers:**
  - tier 2 for gl, hu, ko, hi, ja, zh and ar;
  - tier 1, with leak and register checks, for the rest.
- **Editorial never-auto-publish lists** for ru, zh, ar, hi, ko, ja, hu, hr, sk, af and ms are
  adopted.
- **Japanese pronunciation scoring uses Azure ja-JP at launch** (Omnilingual's CER is 19.2).
  This is the one exception to the MMS/Omnilingual-only scorer, pending the owner.
- **Left for the owner:**
  - legal opinions on the stroke-order and NLP data licences (Arphic for Chinese, KanjiVG
    share-alike, CAMeL GPL server-only, OpenCorpora, Aksharantar);
  - paid native reviewers (again recommended);
  - where the lang-nlp service runs.

## Speech recognition base model (decided under delegated discretion, 2026-12-08)

Source: `docs/omnilingual-vs-mms.md` (bake-off on FLEURS, WAXAL and Nigerian Pidgin test sets).

- **Base model:** Omnilingual `omniASR_CTC_1B_v2` (Apache-2.0) becomes the speech worker's base for
  captions, alignment and pronunciation scoring in every language without a vendor route. It
  replaces MMS-1b-all (CC-BY-NC), so nothing non-commercial sits under a paid product.
- **Lingala:** MMS stays for Lingala captions only while Okiri is pre-commercial (11.6 vs 15.9 WER).
  The plan is to fine-tune Omni 1B on Okiri's own Lingala corrections and then drop MMS.
- **Vendors stay first** where they exist (Swahili, Tagalog, Catalan, Somali); Omnilingual is the
  fallback and the pronunciation scorer.
- **Newly reachable:** Nigerian Pidgin, Twi/Akan and Patwa, each gated on a real-learner speech
  test before launch (no proper Patwa test set exists yet).
- **Hosting:** batch captions run on CPU; live chunked recognition needs a GPU. The LLM-ASR
  variant must be measured on a GPU before the production model is final.

## Wave 3 follow-ups (decided under delegated discretion, 2026-12-08 late morning)

The wave 3 verifier raised three questions. Decisions:

- **The simulation must use the real topic-tree path (blocker for FE-11).** On Linux the bundled
  tree was empty, so taste, the scorer and follows ran on a coarse fallback the iPhone never
  uses. Beta numbers have to come from the path the app actually runs. FE-11 switches the FE-1
  simulation to the synthetic tree with real node ids, checks that the test double honours the
  request's taste hints, and fixes G10's measurement on that path, even though feed-level recall
  looks worse at first (7.5% → 4.7%).
- **G3 (comfort ≥ 75% for every A1–B1 learner) belongs to FE-11,** the composer, which decides
  the final order of what each learner sees.
- **G8 (core words proven per week) belongs to FE-15,** plus a graded review path for pack
  words: pack words get recognition and recall checks on two separate days, so they can count
  as proven. The FE-1 simulation feeds FE-13's packs so G8 is measured inside the main run, not
  only in its own test.
- **Deploy order:** migrations 0018 (follows) then 0019 (180-day lesson-rejection retention), both
  additive. Then the follows function (new), feed, ingest, lessons, lesson_starter and llm-proxy.
  The other proxies only gained an unused import, so they are not redeployed.

**Launch list correction and additions (owner, 8 December 2026, afternoon).**
- **Count correction.** The list above was headed "49 target languages" but names 41. The 49 was a
  counting error made when the list was written (it matches the 49-row candidate ranking in
  `language-expansion.md`, not the owner's picks). No language was dropped. The specs that copied
  "49" (monetization, beta ops, App Store kit) are corrected when the list settles.
- **The launch list stays at 41 named languages.**
- **Under measured review (not yet on the list):** Amharic, Yoruba, Tigrinya, Hausa and Oromo
  (Yoruba had been "off for now"). Languages round 4 measures speech recognition, AI text quality
  and voices for all five, surveys what is available online to close each gap, and writes their
  concept maps and briefs. The owner decides on each after `docs/languages/round4-readiness.md`.
- **Mapping round 3** covers Dutch, Turkish, Polish, Indonesian and Vietnamese, the five listed
  languages that had no concept map yet.

**Parked: Okiri Cards (owner, 8 December 2026, afternoon). Come back to this.**
Inspired by a Lingala e-card video (greeting card in the language, hear the greeting, write a
message, seal it, the receiver can switch the card's language and "send one back"). The owner
likes the idea and paused it for later. The proposal to pick up:
- **Your own voice:** the sender practises the greeting with the pronunciation scorer, then
  records it, so the receiver hears them say it.
- **Kiri helps with the words:** options by tone (warm, funny, respectful for elders), each with a
  literal and natural meaning and a short culture note.
- **The receiver learns too:** tap any word to hear it; reply in the language with suggested
  replies (the send-back loop); a soft "learn more with Okiri" at the end.
- **Holidays from each culture,** not only Christmas: Ethiopian Christmas and New Year, Haitian
  Independence Day (1 January), Eid, Lunar New Year, Diwali, birthdays, "I miss you", thank you.
- **Our own art:** the paper cut-out style B with each culture's patterns; never the look of the
  app that inspired it.
- **A video version:** each card exports as a 6-second vertical clip of it opening, with the
  sender's voice, for TikTok and Instagram Stories.
- **In the app later:** when a learner masters a phrase, Okiri suggests sending it as a card.
- **Safeguards:** cards stored server-side behind short links (never the message in the URL),
  messages through the existing moderation with a length cap, voice recordings deleted after
  60 days, no account or email needed, every greeting checked like other language content.
- **First cut when resumed:** web cards on the marketing site for a seasonal moment, in 6–8
  languages with well-established greetings, with tracked "send one back" links and matching
  "How do you say … in ___?" videos from the pipeline.

**First open: a full, live, easy feed (owner, 8 December 2026, afternoon).** Top of wave 5.
- **No account to start.** Learners watch, tap, save and do micro lessons signed out. Everything
  is stored on the device and migrated into the account when they create one (tested end to end,
  including items saved before an account exists).
- **Sign-up prompt after about 60 seconds of scrolling**, not on the first save: "Create an account
  to save your progress". Dismissible; it returns gently later. Saving keeps working without an
  account. (This replaces "the account is asked for on the first save".)
- **The feed feels full from the first swipe, before any interests are known:**
  - a curated starter set of A1/A2 videos: slow, clear speech, short, genuinely entertaining;
  - micro lessons from the start, and the very first learning card is very easy;
  - stories and discover pieces at A1, and easy news;
  - the mix starts gentle and widens; personalisation comes from behaviour, never questions first.
- **Every card visually striking.** A visual overhaul of every card type in the feed: speak card,
  news, story, discover, micro lessons and packs. Every scroll should grab attention.
- **Order:** server-side seeding (starter set, A1 versions ready, packs pre-generated) now; the app
  side (first-open flow, the 60-second prompt, the card overhaul) is wave 5's first package, after
  wave 4's composer and first-session work lands.

**Native-language help: decided (owner, 8 December 2026, afternoon).** Part of wave 5's first package.
- **Yes: reverse videos.** A deliberate share of the feed, larger at the start, is content the
  learner already knows in their native language (famous clips, viral moments, trailers, well-known
  scenes) with **target-language subtitles**, tappable like any caption. The learner sees familiar
  content and how it would be said in French. This leans on the shared captions and translation
  pipeline: French subtitles for native-audio videos are made once per video (from the native
  captions, translated to natural, learner-appropriate French and checked) and cached for everyone.
- **Yes: the headline sandwich** on news and stories: the headline in the native language, a short
  A1 target-language line under it, and "Read it in French". It flips as the learner progresses
  (target headline first, native on long-press), then target only.
- **Yes: look-alike words first**, where the pair of languages has them (cognates such as
  *restaurant*, *important*), for early wins.
- **No** subtle highlighting of words the learner knows.
- **No** dual subtitles: they defeat the point of tapping to find out what you don't know.
- **No** context line on videos: not scalable.
- Interface labels stay in the native language.

**Launch list: Hausa, Amharic and isiZulu added (owner, 8 December 2026, late afternoon).** The list
now names **44** target languages. The three get the same treatment as every other launch language,
as thoroughly as possible and launch-ready, not a separate long project:
- **Hausa** (`ha`) and **isiZulu** (`zu`): Latin script; they join wave 7's language plumbing
  (TargetLanguageConfig, readiness, routing, frequency lists, content sources, flags) and the
  per-language audits, like the others.
- **Amharic** (`am`): joins wave 6's non-Latin foundation as an **Ethiopic (fidel) script pack**
  (script track, reading aid, homophone-letter folding in grading, word-piece re-join for
  recognition, fonts, input), then wave 7 like the rest.
- The effort estimates in the round 4 and 4b briefs assumed a human team; the waves build them.
- Still open for the owner, from the briefs: a one-off paid linguist check per language
  (recommended, not a blocker), and the voice choice per language.
- Yoruba stays next in line behind its two gates (tone check, voice listening test); Oromo,
  Tigrinya, Kikongo and Fula are on hold with the unblock conditions in their briefs.

**Source pages (owner, 8 December 2026, late afternoon).** Part of wave 5's first package.
- Tapping the creator, channel or outlet name on any card (video, news, story; official Okiri
  accounts too) opens that source's page.
- **Header:** name, picture, platform, follower count, what it covers, the usual level of its content
  ("mostly A2–B1"), and Follow (FE-22).
- **Content:** "Easy for you" first (closest to the learner's level), then Latest and Popular; for
  creators Shorts and longer videos; for outlets their latest articles at the learner's level with
  the headline sandwich.
- Works signed out; shows only content already in the checked pool (playable, captioned).
- Opening a page is a taste signal, lighter than a follow.
- Backend: a read-only endpoint returning a source's profile and its pool items, level-ordered.
- **Moments inside episodes (owner, 8 December, evening).** The feed shows moments (our clips cut
  from longer videos); a source page shows the source's full videos, with our moments as chapters
  ("3 moments", level per episode). Opening the page from a clip puts "You were watching … — Keep
  watching from here" on top (the full episode, from where the clip ended). The layout follows
  the kind of source, worked out from its content: Shorts creators → a Shorts grid; long-form shows →
  best moments, then episodes; podcasts and interviews → episodes with topics, a Listen mode and
  highlight moments; news outlets → articles and reports at the learner's level; music artists →
  songs with lyric captions. Everything carries a level and "Easy for you" leads; a hard full episode
  opens on its easiest moments.
- **On demand, not mirrored (owner agreed).** A page is created only when someone opens it. The
  uploads list comes from YouTube's API (1 quota unit per 50 videos), loading the latest ~30 and the
  most popular ~20 first and more on scroll, cached 24 hours, refreshed on open when stale; followed
  channels are already polled daily. The paid work (transcript, level, moments, target-language
  subtitles for reverse videos) runs only the first time a video is actually played, then is stored
  and shared with everyone, so cost grows with distinct videos watched, not with learners or pages.
  A daily quota reserve and a per-user cap bound it. Unprocessed videos show "level appears after
  first watch".
- **Every source gets a page; only checked content shows (owner agreed).** Any YouTube creator or
  channel seen in the feed (even one viral video), news outlets with rewritten articles, the
  official Okiri accounts, and later licensed podcasts and creator-programme members. Every video on
  a page passes the feed's checks (safe, not age-restricted or made-for-kids, embeddable, not
  region-blocked or reported unplayable, in the target language or a reverse video); rejected
  channels get no page; pending channels show only checked videos. Web pages from search link out
  to their site; no catalogue.

**Reverse videos: how they work (owner agreed, 8 December, evening).** Wave 5 first package.
- **Source:** familiar content from the learner's *native* region (trending charts and searches in
  that language: viral moments, famous scenes, trailers, sports moments, well-known creators), with
  native captions. No songs (lyric translation rights).
- **Subtitles, once per video, shared:** native captions (1 Supadata credit) → translated line by
  line, timings kept, in two versions: **simple** (A1–A2: short sentences, frequent words, cognates
  where natural) and **natural** (B1+). A checker confirms each line is faithful and correct;
  labelled "AI subtitles"; stored in `video_captions`. Every word tappable; a small "EN → FR" badge;
  no native subtitle line.
- **Share of video cards** (then adjusted per learner by skips and likes, within bounds): first
  session ~35%, A1 ~25%, A2 ~15%, B1 ~5–10%, B2+ only if liked. A reverse video can be followed by
  a target-audio clip on the same topic (the bridge).
- **Feed:** a `reverse` pool source per native language with its own quota, using the existing
  "native audio, target subtitles" fields. Cost about 1 credit plus 1–3 cents of LLM per video, once.

**YouTube compliance stance (owner, 8 December 2026, evening).**
- **Keep building the full experience** (tappable Supadata captions on YouTube videos, overlays,
  current player) to see the best version of the product while unreleased. Owner's call, owner's risk.
- **A "store mode" remote switch** is built in wave 5 (FE-19 remote config). On: YouTube videos play
  unobstructed with YouTube's own captions, Okiri's learning panel sits beside or below the player,
  Supadata/stored captions are off for YouTube videos, a YouTube logo or "Watch on YouTube" link is
  shown, and tap-to-learn stays on for content Okiri has rights to (originals, opted-in creators,
  licensed and public-domain sources). The player identity fix (real IFrame API page, honest origin,
  bundle-ID Referer) ships in both modes.
- **The quota application** (`docs/youtube-quota-application.md`) describes store mode and is
  submitted only when the app as released matches it, using its pre-submission gate. It never
  describes current behaviour as compliant.
- **Creator programme** starts early: creators who connect their channel let Okiri use their own
  captions through the official API.

## Decided (owner, 8 December 2026, night): vet the content, not a list of sources

- **News: any real outlet, vetted automatically.** No hand-approved outlet list and no "cited 3
  times" rule. When the search agent finds a story, the outlet's domain is checked once by the
  agent: is it a real news organisation with a reputation (not satire presented as news, a content
  farm, an AI spam site, a fake look-alike domain, or a propaganda outlet)? The verdict and reason
  are cached per domain with an expiry and re-checked later. Each article still goes through the
  existing checks (tone, facts, level rewrite). The owner keeps a block list and can override any
  verdict. This replaces the "approved or 3 citations" rule in the H5 guard: it still stops
  learners' searches from steering shared news to junk sites, because every new domain is vetted
  before its articles are used.
- **Videos: any channel, vetted per video.** No channel needs approving, because good Shorts often
  come from random uploaders. Every video passes the per-video checks: safety and tone (title,
  description and transcript), not made for kids, embeddable and playable, target language, level,
  and captions. Channel status becomes automatic: a channel whose videos keep failing is demoted
  and then skipped; a channel whose videos keep passing is polled more often. The owner can still
  block a channel; "rejected" means blocked. The pending/approved review queue stops gating the feed.
- **Order:** built right after wave 5 lands (wave 5's news package is editing news ingest now).

## Decided (owner, 8 December 2026, night): "Rhymes & tales", and faster, less AI-sounding videos

- **New content type: Rhymes & tales.** Each language's own nursery rhymes, songs, fables, poems,
  proverbs and folk tales (French: Frère Jacques, Au clair de la lune, La Fontaine). A 45–90 s video
  in the paper cut-out style: a hook, the piece performed (sung or recited) with captions, its literal
  meaning, what it really means, and where it comes from. **One asset, two uses:** posted to the
  per-language social accounts AND shown in the app as an official Okiri item (Okiri Stories), so
  no separate app build is needed for the first version. Public-domain text from a cited source,
  never written from memory; our own recording; old pieces with violent or offensive origins go to
  the owner.
- **Pacing and writing for every video format:** get to the point within seconds (no 25–30 s of
  back-and-forth before it); faster speech and scene changes; cut any line that doesn't teach,
  advance or genuinely land; no corny, templated punchlines (the "that's not a number, that's a
  pin code" kind) or anything that sounds AI-written; a background music bed and audio cues on
  reveals as standard. An independent editor pass and automatic checks enforce this before any
  voice credit is spent.

## Decided (owner, 8 December 2026, night): Okiri Kids, a Read section, and every language used to the fullest

- **Okiri Kids is planned now and released alongside Okiri.** A separate kids app on the same code
  base: kid-friendly media, stories, news, Rhymes & tales, mini games, and things kids already know
  (official cartoon uploads, embedded only). Build starts once the Okiri beta is proven; because the
  two share the engine, Kids can ship soon after. **Alignment rule:** every new Okiri feature or spec
  gets a "Kids impact" note (reuse, adapt, or exclude), so the two never drift apart. Spec:
  `docs/okiri-kids-spec.md`.
- **Read section and personal library.** Book excerpt cards in the feed (a few striking lines or a
  passage at the learner's level, designed to stop the scroll); tap through to the book; "Add to my
  library" keeps it in the Profile; the whole book is rewritten at the learner's level (public-domain
  and CC books only), with the original always available, tap-to-learn on every word, and audio
  where it exists. Comics and manga too. Spec: `docs/read-and-library-spec.md`.
- **Every language gets its own culture's content, not a French template.** For each launch language
  find what that culture offers and what's legally usable (Japanese: official anime channels,
  Aozora Bunko, kamishibai, rakugo; each language its own equivalents): books, audiobooks, comics,
  folk tales and rhymes, official video channels, news seeds for the auto-vetted news agent, podcasts,
  kids' content. Survey: `docs/content-sources/by-language/`.
- **More media types are the goal:** attention spans are short, so variety (short and long video,
  news, excerpts, books, audio, comics, rhymes, games) is a feature in itself.
- **The fox returns, for Okiri Kids only (owner, 8 December, night).** Okiri itself stays
  mascot-free. The old 12-pose fox (git 88afbb0^, `KiriPoses.imageset/poses.png`) becomes the Kids
  mascot: a canonical character sheet first, then Higgsfield animation for content and marketing
  and a light rigged format for interactive in-app moments, with a storyline (the fox visits each
  language's world and learns alongside the child). Scripted lines only: never an open-ended AI
  chat with children. Name to decide.

## Owner direction (8 December 2026, night): pricing v2, schools, dashboards, classroom social

- **ElevenLabs voices on every plan.** No "premium voice" tier: the voice matters for everyone. Plans
  differ by how much live talk they include, since talk is the cost driver.
- **Three plans proposed by the owner:** about $14.99 (very limited live talk), $19.99 (a set number
  of talk minutes), $34.99 "unlimited" (unlimited talk and live, plus perks). Final numbers, minutes,
  fair use and perks come from `docs/pricing-family-classroom.md` §0b.
- **Live talk moves to Okiri's own pipeline** (speech-to-text, the model, then ElevenLabs text-to-speech)
  instead of ElevenLabs' agents product, if §0b confirms it keeps the same ElevenLabs voices at
  about a third of the cost per minute. (Recommended; the owner's voice rule holds either way.)
- **Schools are a profit opportunity:** price teacher, school and district plans against school
  competitors, not consumer apps.
- **Web dashboards:** `okiri.app/teacher`, `okiri.app/parent` (and the Kids parent view): analytics,
  homework, what students use and say.
- **Social features start in the classroom:** classmates, sharing, sending items, chat, inside
  teacher-controlled class spaces with moderation; under-13s follow Okiri Kids rules.

## Decided (owner, 8 December 2026, night): launch, not another beta; kid-safe voices; teacher and parent dashboards

- **No separate beta stage for the redesign.** Okiri was beta-tested before; once this redesign is
  complete it launches to real customers, and growing pains are handled as we grow slowly. It must
  feel like a complete product at launch.
- **Own talk pipeline switches over when comparable, not after a blind A/B win.** Same ElevenLabs
  voice is the main thing; our own tests show response times and turn-taking in the same ballpark,
  then a language moves to the own pipeline, rolled out gradually. (Supersedes the "beat Agents in a
  blind test with real users" bar in `docs/live-talk-pipeline-spec.md`.)
- **Under-18 speech uses a voice stack whose terms allow minors.** ElevenLabs will not change its
  terms for us, so Okiri Kids (and any under-18 speaking, e.g. school teen mode) uses an open-source or
  other licensed voice and recogniser that permits children, ideally on the device. Research picks
  it per language.
- **Teacher dashboard: adaptive learning the teacher steers.** Every student keeps their own
  personalised feed at their own pace (advanced students keep moving ahead). The teacher sees rich
  analytics per student and per class and steers the feed without the student noticing a change:
  assign micro lessons and content, push themes, and **focus sliders** per student or group (e.g. more
  conjugation work) with a before/after view of the effect. Class challenges, homework, optional
  leaderboards: all the teacher's choice.
- **A class feed with posts.** In the classroom edition, teachers and students can post to a class
  feed (discussion posts and more) that classmates see, comment on and send things to. No private
  messages. Everything is controlled by the teacher.
- **Parent dashboard: the same idea, lighter.** Progress, usage, assigning, focus sliders, and a
  family feed with posts.
- **More for teachers (owner, 8 Dec night):** a live class mode (the teacher starts it and every
  student's app shows the same screen: Kahoot-style quiz games with a projector leaderboard, polls);
  worksheets; direct messages from teacher to student (never student to student); a teacher AI
  assistant in the dashboard that proposes changes from plain requests and applies them only after
  the teacher confirms; uploading the teacher's own curriculum and materials (private to them) so
  Okiri builds aligned lessons and weaves matching content into students' feeds; and a portfolio per
  student (a growth record of their work and milestones).

## Decided (owner, 8 December 2026, late night): ElevenLabs everywhere, AI only, one-week builds, teacher settings

- **Build every surface on ElevenLabs now, Kids and teens included.** The owner asks ElevenLabs for
  permission through a contact; assume yes and re-check later. (Data rule that still applies whatever
  ElevenLabs says: Okiri Kids sends ElevenLabs only our own text to voice, never a child's audio or
  personal data, because Apple guideline 5.1.4 and COPPA bar sharing children's data with third
  parties; children's speech is recognised on the device or on our own server.)
- **AI only for content: no native-speaker recordings, no paid human readers or reviewers.** This
  replaces the recorded-fox and native-recording suggestions in `docs/kid-safe-voice-stack.md` and
  `docs/okiri-kids-spec.md`.
- **Planning assumption from now on: every build is ready for users within about one week of heavy
  AI work.** Engineer-week estimates in the specs are superseded.
- **Teacher settings, not product rules:**
  - feed cards never say a teacher boosted them;
  - the class feed is in the first version;
  - student posting is a teacher setting: off, with approval, or free; and which kinds (discussion
    posts, photos, videos);
  - teacher ↔ student messages are two-way for all ages, also a teacher setting.
  (Safe defaults for under-13 classes stay on until a teacher changes them.)

## Decided (owner, 8 December 2026, late night): colleges use full Okiri with a class layer

- **Pre-college (elementary, middle and high school) runs on Okiri Kids' settings.** Colleges and
  universities use the full adult Okiri.
- **One account, two layers for college students.** The personal feed stays the learner's own full
  Okiri (adult content included, their own settings and subscription). A class membership adds a
  class layer on top: assignments, the class feed, live class mode, and the professor's focus
  boosts. Professor restrictions apply to the class layer only (class feed, assigned content, live
  mode); they never strip the learner's personal feed.
- **Privacy between the layers:** professors see class-related activity and progress only, never the
  learner's personal viewing or listening history.
- **Billing:** a student who already subscribes isn't charged twice (the class access extends or
  credits their subscription); class-only students are offered a student plan when the term ends,
  keeping their progress.
- **Under-18 college students** (dual enrolment, early college) get the teen settings automatically.

## Decided (owner, 8 December 2026, late night): two apps only

- **Okiri is 18+. Okiri Kids is everyone under 18, high school included.** No third app ("Okiri
  Class") and no under-18 mode inside Okiri. High-school students use Okiri Kids with its settings
  for their age band; colleges and adult programmes use Okiri with the class layer. (This also
  matches ElevenLabs' 18+ terms for the adult app.)
- **Next pipeline to plan: school and university outreach** (teachers, professors, departments),
  separate from the social pipeline.
- **Teacher newsletter (owner, 8 Dec late night):** every outreach email also invites teachers to a
  free weekly newsletter (a free worksheet, a classroom activity, a timely topic, an Okiri tip), built
  on the existing newsletter pipeline with double opt-in. It is the education funnel's lead magnet.
- **Proposed school pricing structure (to confirm with the research pass):** an annual platform fee
  (never a one-time lifetime fee) plus a per-student price, a one-off onboarding fee, lower rates for
  elementary, multi-year discounts. Universities choose institution-paid (platform fee + per student)
  or student-paid (smaller platform fee + a per-semester student access price, direct or through the
  campus bookstore / inclusive-access programmes).
