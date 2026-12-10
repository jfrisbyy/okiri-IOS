# How Okiri gets its content today (main b43f31d; live database checked 10 Dec ~00:50 UTC)

## Sources

**1. YouTube videos (the shared "clip pool").** The main content.
- `ingest` (hourly, YouTube Data API, 10,000 units a day) collects new candidates from three places:
  - trending charts;
  - approved and followed channels;
  - saved searches.

  The rules: embeddable, public, not age-restricted, the right length and the right language.
- `enrich` (every 10 min) fetches each candidate's real captions from Supadata (native captions only). It then picks the best clip window, rates the level (speech speed, sentence length, rare words) and marks the video ready.
- `refresh` (daily) re-checks videos and deletes them by day 30, as YouTube's rules require. Videos always play in YouTube's player; only facts and captions are stored.
- **The timer runs French only.** Other languages need a manual run.

**2. News.**
- `news_ingest` (hourly) runs a Perplexity web search through OpenRouter. It keeps only cited stories and writes short notes in its own words; each story expires after 7 days.
- `news_quality` (every 10 min) runs an AI classifier for tone and relevance, and picks the image: the outlet's own photo, or else stock.
- `level_versions` writes the A1/A2 versions and checks them with an AI fact-check.

**3. Discover originals.** `discover_agent` (every 6 h) researches subjects learners like through Perplexity on OpenRouter, with at least 2 sources, then writes Okiri's own pieces. They are fact-checked.

**4. Official Okiri accounts.** Marketing videos written to `official_items`: at most 4% of the feed (8% if followed), with Okiri's own subtitles even in store mode.

**5. Reverse videos.** `reverse` (hourly) takes popular English videos plus Supadata captions, then an AI writes simple target-language subtitles (OpenRouter).

**6. Lessons, word packs and practice cards.**
- The `lesson_library` holds shared lessons. AI generation for signed-in users goes through OpenRouter.
- Quick-check, speak, today and progress cards are built on the phone.
- Talk and text scenes are bundled scripts plus the live conversation service.

**7. Read section.** News plus a library bundled in the app. Books and graded readers are not built yet; the Codex readers are being integrated now.

**8. Search.**
- Video search looks in the pool, then the cache, then YouTube live (100 units, capped per user).
- Smart and web search use Perplexity on OpenRouter.

**9. Voice.** ElevenLabs. Fixed lines are voiced once and shared with everyone.

## How a feed request works
1. The phone sends `feed` (v2) its level, taste, follows and skips.
2. The server splits the page by source: interest 35%, adjacent, trending, fresh and explore 10% each, search and vocab 5% each, follows 30%, news up to 15%, discover 4%, official 4%. A first open draws 50% from the starter set.
3. Database calls fetch the candidates. Seen, blocked and unplayable items are filtered out. At most 3 items per channel.
4. The phone ranks the items and mixes in practice cards. Captions are loaded per card.

**Store mode** (forced on in App Store builds): YouTube's own player and captions, nothing over the video, the learning panel below, and no Okiri captions on YouTube videos.

## Live state (10 Dec ~00:50 UTC)
- **French videos:** 188 ready. **4,119 are waiting for captions**; none has become ready since 8 Dec 16:07. Supadata calls are rate-limited, and the plan or daily caps look spent; check the Supadata dashboard.
- **Other 43 languages:** 0 videos in the pool. There are 69 English "ready" videos, the sources for reverse videos, but **0 AI subtitles exist**, so there are no reverse cards.
- **News:** last story 9 Dec 09:17. **Discover:** last piece 9 Dec 00:37. **Level versions:** last 9 Dec 09:25.
- **Cause:** OpenRouter has returned 402 (out of credit) on every news, discover, web-search and reverse run since about 07:17 on 9 Dec.
