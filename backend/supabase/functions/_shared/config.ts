// config.ts — every tunable of the clip-pool backend, in one place.
//
// The backend's equivalent of ios/FluentFrenchIOS/Services/Tuning.swift: each
// constant is named and carries a one-line comment, and logic elsewhere holds
// no magic numbers. Values that mirror a Tuning constant name it, so the two
// sides can be kept in step (MARK: Feed in Tuning.swift).
//
// Only the handful of operational knobs the owner may want to change without
// a redeploy can be overridden from Edge Function secrets (see `loadConfig`);
// everything else changes here, in review.
//
// Pure module: no Deno APIs at load time, so the unit tests import it freely.

export type CefrBand = "A1" | "A2" | "B1" | "B2" | "C1" | "C2";

/** CEFR bands in order; the index + 1 is the `band_rank` stored in the database. */
export const CEFR_BANDS: readonly CefrBand[] = ["A1", "A2", "B1", "B2", "C1", "C2"];

export const CONFIG = {
  // MARK: Language — the pool is built for one feed language (French today).
  language: {
    /** ISO 639-1 code of the feed language (FeedLanguage.french.code). */
    code: "fr",
    /** YouTube `regionCode` for charts and searches (FeedLanguage.french.regionCode). */
    regionCode: "FR",
    /** YouTube `relevanceLanguage` for searches (FeedLanguage.french.relevanceLanguage). */
    relevanceLanguage: "fr",
    /** Trending chart categories, null = the general chart (FeedLanguage.french.chartCategoryIds). */
    chartCategoryIds: [null, "27", "10", "24", "17", "22", "23", "26", "28"] as (string | null)[],
    /** Postgres text-search configuration for pool search. */
    textSearchConfig: "french",
  },

  // MARK: YouTube quota — 10,000 units a day per key, reset at midnight Pacific time.
  quota: {
    /** Units the YouTube key may spend per Pacific day (the free default; raise after a quota increase). Override: YOUTUBE_DAILY_QUOTA. */
    dailyUnits: 10_000,
    /** Units never spent by anything, so a miscount never exhausts the key. */
    safetyMarginUnits: 500,
    /** Units kept back each day for learners' live searches (search function). Override: YOUTUBE_USER_SEARCH_RESERVE. */
    userSearchReserveUnits: 2_500,
    /** Units kept back each day for the monthly metadata refresh (refresh function). */
    refreshReserveUnits: 300,
    /** Time zone whose midnight resets the YouTube quota. */
    resetTimeZone: "America/Los_Angeles",
    /** Cost of one search.list call. */
    searchCost: 100,
    /** Cost of one videos.list / playlistItems.list / channels.list call (up to 50 items). */
    listCost: 1,
    /** Most ids one list call accepts. */
    listBatchSize: 50,
  },

  // MARK: Ingest — the scheduled pool builder.
  ingest: {
    /** Wall-clock budget of one run, ms (Edge Functions stop at 150 s on the free plan, 400 s on paid). */
    runTimeBudgetMs: 120_000,
    /** Hours between two polls of one approved channel's uploads. */
    channelPollIntervalHours: 24,
    /** Most approved channels polled in one run (runs are hourly; the daily quota is the real cap). */
    maxChannelsPerRun: 400,
    /** Uploads asked for per channel poll (one playlistItems.list page, 1 unit). */
    channelUploadsPageSize: 50,
    /** Hours between two runs of one trending chart. */
    chartIntervalHours: 6,
    /** Results asked for per chart call (videos.list chart=mostPopular, 1 unit). */
    chartPageSize: 50,
    /** Pages followed per chart per run. */
    chartPagesPerRun: 2,
    /** Most query-bank searches in one run (100 units each). */
    maxSearchesPerRun: 8,
    /** Results asked for per query-bank search. */
    searchPageSize: 50,
    /** Days before a query-bank query is due again (notes: "refreshed every couple of weeks"). */
    queryRefreshDays: 14,
    /** YouTube `safeSearch` for every search (Tuning.feedSafeSearch; owner decision: strict). */
    safeSearch: "strict" as "strict" | "moderate",
    /** Most new channels a run inserts as 'pending' for owner review. */
    maxChannelDiscoveriesPerRun: 50,
    /** Fewest admitted videos seen from a channel before it is proposed for review. */
    channelDiscoveryMinVideos: 1,
    /** Admit a long video whose audio language is unknown or not French, pending a French-caption check by enrich. */
    admitUncertainAudioClips: true,
    /** Longest description stored, in characters. */
    descriptionMaxChars: 5_000,
  },

  // MARK: Duration bands — mirror Tuning.feedShortMaxSeconds / feedClipSourceMinSeconds.
  durations: {
    /** Longest video, in seconds, that counts as a Short (Tuning.feedShortMaxSeconds). */
    shortMaxSeconds: 180,
    /** Shortest video, in seconds, a clip is cut from (Tuning.feedClipSourceMinSeconds). */
    clipSourceMinSeconds: 240,
    /** Longest video, in seconds, kept as a clip source (very long streams/compilations are skipped). */
    clipSourceMaxSeconds: 3 * 60 * 60,
  },

  // MARK: Clip finder — mirror Tuning "Clip finder" exactly.
  clip: {
    /** Shortest clip window, in seconds (Tuning.feedClipMinSeconds). */
    minSeconds: 20,
    /** Longest clip window, in seconds (Tuning.feedClipMaxSeconds). */
    maxSeconds: 60,
    /** Preferred clip length, in seconds (Tuning.feedClipTargetSeconds). */
    targetSeconds: 40,
    /** Seconds at the start a clip never starts in (Tuning.feedClipIntroSkipSeconds). */
    introSkipSeconds: 30,
    /** Fraction of the length a clip never starts in, when larger (Tuning.feedClipIntroSkipFraction). */
    introSkipFraction: 0.05,
    /** Seconds at the end a clip never reaches (Tuning.feedClipOutroSkipSeconds). */
    outroSkipSeconds: 20,
    /** Slowest readable speech, words per second (Tuning.feedClipMinWordsPerSecond). */
    minWordsPerSecond: 1.2,
    /** Fastest readable speech, words per second (Tuning.feedClipMaxWordsPerSecond). */
    maxWordsPerSecond: 3.5,
    /** Score lost per half-band from the middle of the readable band (Tuning.feedClipDensityWeight). */
    densityWeight: 0.5,
    /** Score lost per target-length from the preferred length (Tuning.feedClipLengthWeight). */
    lengthWeight: 0.5,
    /** Score bonus per "?" or "!" (Tuning.feedClipReactionBonus). */
    reactionBonus: 0.1,
    /** Most reaction bonus one window earns (Tuning.feedClipReactionBonusCap). */
    reactionBonusCap: 0.4,
    /** Fraction into the video the fallback window starts at (Tuning.feedClipFallbackStartFraction). */
    fallbackStartFraction: 0.3,
  },

  // MARK: Enrich — transcripts (Supadata), clip windows and difficulty.
  enrich: {
    /** Wall-clock budget of one run, ms. */
    runTimeBudgetMs: 120_000,
    /** Most videos enriched in one run. */
    maxVideosPerRun: 40,
    /** Most Supadata credits spent per UTC day (a native transcript costs 1; ~100/day fits the 3,000-credit Pro plan). Override: SUPADATA_DAILY_CAP. */
    dailyTranscriptCap: 100,
    /** Also fetch transcripts for Shorts (difficulty only; Shorts play whole). */
    enrichShorts: true,
    /** Pause between two Supadata requests, ms (free plan: 1 request/s). */
    requestSpacingMs: 1_100,
    /** Timeout of one Supadata request, ms. */
    requestTimeoutMs: 20_000,
    /** Attempts before a transient transcript failure is given up. */
    maxAttempts: 3,
    /** Hours before a transient failure is retried (doubles per attempt). */
    retryBaseHours: 6,
    /**
     * Hours after which a French-audio candidate still waiting for a transcript
     * (daily cap reached, no Supadata key) is served anyway, with no window or
     * estimate: the app then cuts the clip on the device as it does today.
     */
    readyWithoutTranscriptAfterHours: 48,
  },

  // MARK: Difficulty — v1 heuristic, UNCALIBRATED (see docs/backend-clip-pool.md).
  difficulty: {
    /** Version stored with every estimate; bump when features or weights change. */
    version: 1,
    /** Fewest transcript words before a band is estimated at all. */
    minWords: 40,
    /** Speech rate (words/s) mapped to 0 (slow) … 1 (fast). */
    speechRateRange: [1.5, 3.5] as [number, number],
    /** Mean sentence length (words) mapped to 0 … 1. */
    sentenceWordsRange: [5, 20] as [number, number],
    /** Share of tokens outside the frequency list's top ranks, mapped to 0 … 1. */
    rareShareRange: [0.05, 0.3] as [number, number],
    /** Frequency rank from which a word counts as rare (needs the word_frequency table). */
    rareRankThreshold: 2_000,
    /** Fallback rarity proxy without a frequency list: share of words this long or longer. */
    longWordLetters: 9,
    /** Long-word share mapped to 0 … 1 (fallback proxy). */
    longShareRange: [0.03, 0.15] as [number, number],
    /** Feature weights (renormalised over the features available). */
    weights: { speechRate: 0.45, sentenceWords: 0.2, rarity: 0.35 },
    /** Score cut points between bands A1|A2|B1|B2|C1 (C2 is never estimated in v1). */
    bandCuts: [0.2, 0.4, 0.6, 0.8] as [number, number, number, number],
  },

  // MARK: Refresh — YouTube API terms: refresh or delete stored data about monthly.
  refresh: {
    /** Wall-clock budget of one run, ms. */
    runTimeBudgetMs: 120_000,
    /** Days after which a video's metadata is re-fetched (inside YouTube's 30-day limit). */
    metadataMaxAgeDays: 27,
    /** Days after which a video that could not be refreshed is deleted (YouTube's limit). */
    metadataHardLimitDays: 30,
    /** Most videos re-fetched in one run. */
    maxVideosPerRun: 5_000,
    /** Days a rejected video row is kept (so it is not re-fetched) before deletion. */
    rejectedRetentionDays: 27,
    /** Days a channel's statistics are kept before they are refreshed. */
    channelMaxAgeDays: 27,
    /** Days per-user search counters are kept. */
    searchUsageRetentionDays: 7,
  },

  // MARK: Feed — v1 candidate heuristic; the ranking proper stays on device (FeedRanker).
  feed: {
    /** Default candidates returned per page. */
    defaultLimit: 30,
    /** Most candidates returned per page. */
    maxLimit: 60,
    /** Candidates pulled from the database for each page before scoring. */
    candidatePoolSize: 300,
    /** Most excluded (already seen) ids a request may carry (Tuning.feedSeenCap). */
    maxExcludedIds: 400,
    /** Bands below the learner's level still offered. */
    bandsBelow: 2,
    /** Bands above the learner's level offered (more with stretch). */
    bandsAbove: 1,
    /** Extra bands upward with "Stretch me" (Tuning.feedStretchLevelOffset). */
    stretchOffset: 1,
    /** Level fit lost per band below the target (Tuning.feedLevelFitFalloff). */
    levelFitFalloffDown: 0.5,
    /** Level fit lost per band above the target: harder upward (workplan: level fit). */
    levelFitFalloffUp: 0.75,
    /** Level fit of a video with no estimate (Tuning.feedUnknownLevelFit). */
    unknownLevelFit: 0.5,
    /** Weight of topic affinity (Tuning.feedRankAffinityWeight). */
    affinityWeight: 1.0,
    /** Weight of level fit (Tuning.feedRankLevelWeight). */
    levelWeight: 0.8,
    /** Weight of freshness (Tuning.feedRankFreshnessWeight). */
    freshnessWeight: 0.4,
    /** Days after publication at which pool freshness reaches 0 (evergreen content then competes on fit). */
    freshnessHorizonDays: 14,
    /** Freshness of a video with no publication date (Tuning.feedUnknownFreshness). */
    unknownFreshness: 0.25,
    /** Largest random jitter added to a score (Tuning.feedRankJitter). */
    jitter: 0.05,
    /** Affinity at or below which a topic is muted (Tuning.feedTasteTopicMuteThreshold). */
    topicMuteThreshold: -0.9,
    /** Most candidates from one channel in one page. */
    maxPerChannel: 3,
  },

  // MARK: Search — learners' searches: pool first, then live YouTube.
  search: {
    /** Live YouTube searches one signed-in learner may trigger per UTC day. Override: USER_SEARCH_DAILY_CAP. */
    perUserDailyCap: 10,
    /** Hours a live result list stays in the shared cache. */
    cacheTtlHours: 72,
    /** Results asked for per live search (100 units whatever the count). */
    livePageSize: 25,
    /** Pool results returned before live ones. */
    poolLimit: 20,
    /** Shortest normalised query, in characters. */
    minQueryChars: 2,
    /** Longest normalised query, in characters. */
    maxQueryChars: 100,
    /** Fewest pool results that make a live search unnecessary. */
    poolSufficientCount: 12,
  },

  // MARK: Events — measurement ingestion.
  events: {
    /** Most events in one batch. */
    maxBatchEvents: 100,
    /** Largest request body, bytes. */
    maxBodyBytes: 256 * 1024,
    /** Largest serialised `properties` object per event, bytes. */
    maxPropertiesBytes: 4 * 1024,
    /** Most keys in one `properties` object. */
    maxPropertyKeys: 32,
    /** Longest string property value, characters. */
    maxPropertyStringChars: 512,
    /** Oldest client timestamp accepted, days before now (offline queues). */
    maxClientAgeDays: 30,
    /** Furthest client timestamp accepted ahead of now (clock skew), minutes. */
    maxClientSkewMinutes: 24 * 60,
    /** Event names the dashboards understand. Unknown names are rejected one by one. */
    catalog: [
      "app_open",
      "session_start",
      "session_end",
      "onboarding_step",
      "first_session_start",
      "first_session_complete",
      "feed_card_view",
      "feed_card_engage",
      "feed_card_skip",
      "learning_card_view",
      "learning_card_answer",
      "lesson_start",
      "lesson_complete",
      "search_submit",
      "search_result_open",
      "video_watch",
      "word_tap",
      "level_up",
    ] as string[],
  },

  // MARK: Supadata transport.
  supadata: {
    /** Transcript endpoint (the universal endpoint; iOS still calls /v1/youtube/transcript). */
    transcriptUrl: "https://api.supadata.ai/v1/transcript",
    /** `mode=native` never generates a transcript with AI (generated costs 2 credits a minute). */
    mode: "native",
  },

  // MARK: YouTube transport.
  youtube: {
    /** Data API v3 base URL. */
    baseUrl: "https://www.googleapis.com/youtube/v3",
    /** Timeout of one YouTube request, ms. */
    requestTimeoutMs: 15_000,
    /** Parts read for every video (status: embeddable/privacy; topicDetails: topics). */
    videoParts: "snippet,contentDetails,statistics,status,topicDetails",
    /** Parts read for a discovered channel. */
    channelParts: "snippet,statistics,contentDetails",
    /** YouTube's rating for an age-restricted video (YouTubeService.ageRestrictedRating). */
    ageRestrictedRating: "ytAgeRestricted",
  },

  // MARK: Languages — scope of the originals / rewrite stack (pass-3 notes, "Language scope").
  languages: {
    /** Target languages the rewrite accepts: every Latin-script language in scope (code → English name). Other scripts are deferred; the owner adds codes here. */
    targets: {
      fr: "French", es: "Spanish", pt: "Portuguese", it: "Italian", de: "German", nl: "Dutch", ro: "Romanian", ca: "Catalan",
      pl: "Polish", cs: "Czech", sk: "Slovak", hu: "Hungarian", sv: "Swedish", da: "Danish", no: "Norwegian", fi: "Finnish",
      tr: "Turkish", id: "Indonesian", ms: "Malay", tl: "Tagalog", vi: "Vietnamese", sw: "Swahili", ln: "Lingala", yo: "Yoruba",
      ig: "Igbo", ha: "Hausa", zu: "Zulu", xh: "Xhosa", af: "Afrikaans", so: "Somali", hr: "Croatian", sl: "Slovenian",
      et: "Estonian", lv: "Latvian", lt: "Lithuanian", sq: "Albanian",
    } as Record<string, string>,
    /** The learner's own languages at launch (the 15 most widely spoken): code → English name. Used only to tell the model which language to explain in. */
    natives: {
      en: "English", zh: "Mandarin Chinese", hi: "Hindi", es: "Spanish", fr: "French", ar: "Arabic", bn: "Bengali", pt: "Portuguese",
      ru: "Russian", ur: "Urdu", id: "Indonesian", de: "German", ja: "Japanese", tr: "Turkish", vi: "Vietnamese",
    } as Record<string, string>,
    /** Native languages written right to left (the app lays out accordingly; the server only echoes the flag). */
    rtlNatives: ["ar", "ur"] as string[],
    /** Source languages (of an original's text) accepted by the store: any ISO 639-1/-3 code of 2–3 letters. */
    sourceLanguagePattern: "^[a-z]{2,3}$",
  },

  // MARK: Originals store — shared source items (news, discover, stories). Per-learner rewrites are never stored here.
  originals: {
    /** Kinds of shared original. */
    kinds: ["news", "discover", "story"] as string[],
    /** Longest headline kept, characters. */
    maxHeadlineChars: 300,
    /** Longest stored body text (source text or Okiri's own piece), characters. */
    maxBodyChars: 60_000,
    /** Shortest extracted article body that counts as "full text"; below it the item is excerpt-only. */
    minFullTextChars: 700,
    /** Longest feed excerpt kept, characters. */
    maxExcerptChars: 600,
    /** Most images attached to one original (lead + inline). */
    maxImages: 12,
    /** Most topic tags on one original. */
    maxTopics: 4,
    /** News items expire this many days after publication (pass-3 notes, FE-14: stories expire after 7 days). */
    newsMaxAgeDays: 7,
    /** Discover pieces are evergreen; they are re-checked after this many days. */
    discoverMaxAgeDays: 365,
    /** Original stories are evergreen too. */
    storyMaxAgeDays: 365,
    /** Days an expired original stays before housekeeping deletes it. */
    purgeGraceDays: 1,
    /** Most originals one list call returns. */
    listPageMax: 50,
    /** Freshness half-life, hours: the weight of a news item halves this often (ordering hint for the list call). */
    freshnessHalfLifeHours: 36,
  },

  // MARK: News ingest — outlet feeds for discovery, then the article text.
  newsIngest: {
    /** Scheduled cadence, minutes (the pg_cron expression in migration 0008 matches). */
    pollMinutes: 60,
    /** Outlets fetched per run (least recently polled first). */
    maxOutletsPerRun: 40,
    /** Newest items taken from one feed per run. */
    maxItemsPerFeed: 25,
    /** Article pages fetched per run across all outlets. */
    maxArticleFetchesPerRun: 120,
    /** Timeout of one feed or article request, ms. */
    fetchTimeoutMs: 15_000,
    /** Largest feed body read, bytes. */
    maxFeedBytes: 2_000_000,
    /** Largest article page read, bytes. */
    maxArticleBytes: 3_000_000,
    /** Pause between two requests to the same host, ms (politeness). */
    perHostDelayMs: 400,
    /** Time budget of one run, ms. */
    runBudgetMs: 110_000,
    /** User-Agent sent to outlets; the contact URL comes from the NEWS_BOT_CONTACT_URL secret. */
    userAgentName: "OkiriNewsBot/1.0",
    /** Whether robots.txt Disallow rules are honoured before fetching an article page. */
    respectRobots: true,
    /** Title similarity (token Jaccard) at or above which two items count as the same story. */
    dedupeTitleSimilarity: 0.78,
    /** Days back that title-similarity dedupe looks. */
    dedupeWindowDays: 3,
    /** Consecutive feed failures after which an outlet is skipped for a day. */
    maxConsecutiveFailures: 5,
  },

  // MARK: News tagging — topics (provisional ids until the FE-4 topic tree lands) and countries.
  newsTagging: {
    /** Provisional topic ids; the owner maps these onto the FE-4 topic hierarchy. */
    topics: [
      "world", "politics", "business", "technology", "science", "health", "sports", "entertainment", "culture", "travel", "food",
      "environment", "education", "history", "places", "animals", "music", "lifestyle",
    ] as string[],
    /** Keyword hits needed before a topic is assigned by rules. */
    minKeywordHits: 2,
    /** Feed `category` / URL-section words → topic id (first match wins). */
    sectionMap: {
      world: "world", international: "world", politics: "politics", election: "politics", business: "business", economy: "business",
      markets: "business", tech: "technology", technology: "technology", science: "science", health: "health", medicine: "health",
      sport: "sports", sports: "sports", football: "sports", soccer: "sports", basketball: "sports", tennis: "sports",
      entertainment: "entertainment", movies: "entertainment", film: "entertainment", tv: "entertainment", culture: "culture",
      arts: "culture", travel: "travel", food: "food", cooking: "food", recipes: "food", environment: "environment", climate: "environment",
      education: "education", history: "history", music: "music", lifestyle: "lifestyle", style: "lifestyle", animals: "animals",
    } as Record<string, string>,
    /** Most items per day sent to the LLM topic classifier (rules first). */
    classifierDailyCap: 300,
    /** Country-code top-level domains read as a country hint when the outlet has none. */
    ccTldCountries: {
      uk: "GB", fr: "FR", de: "DE", es: "ES", it: "IT", br: "BR", pt: "PT", mx: "MX", ar: "AR", au: "AU", ca: "CA", in: "IN", ng: "NG",
      ke: "KE", za: "ZA", tz: "TZ", cd: "CD", us: "US", jp: "JP", tr: "TR", id: "ID", vn: "VN", ru: "RU", pl: "PL", nl: "NL",
    } as Record<string, string>,
  },

  // MARK: Images — lead-image choice and the licensed stock fallback (licence notes: docs/backend-news-discover.md).
  images: {
    /** Smallest width, px, for a lead image to be used (smaller ones are skipped). */
    minLeadWidth: 600,
    /** Stock providers tried in order when an item has no usable image. */
    stockProviders: ["unsplash", "pexels"] as string[],
    /** Unsplash API base. */
    unsplashBaseUrl: "https://api.unsplash.com",
    /** Pexels API base. */
    pexelsBaseUrl: "https://api.pexels.com/v1",
    /** Timeout of one stock request, ms. */
    stockTimeoutMs: 10_000,
    /** Requests per hour the stock keys may spend (Unsplash demo 50, Pexels 200 by default; raise after approval). */
    stockHourlyBudget: 40,
    /** Days a stock search result is reused for the same topic. */
    stockCacheDays: 30,
    /** Photos asked for per stock search (one is picked per item, rotating, so cards differ). */
    stockResultsPerQuery: 12,
    /** Hosts whose images are freely licensed and may be hotlinked with credit when research finds them (Wikimedia Commons files). */
    freelyLicensedImageHosts: ["upload.wikimedia.org"] as string[],
    /** Stock search words per story genre. */
    stockQueryByGenre: {
      "sci-fi": "galaxy night sky", mystery: "foggy street night", fantasy: "misty mountains castle", comedy: "colorful balloons",
      "slice-of-life": "morning coffee window", adventure: "mountain trail", fable: "forest path",
    } as Record<string, string>,
    /** Stock search words per topic id (generic, no people names). */
    stockQueryByTopic: {
      world: "city skyline", politics: "parliament building", business: "office city", technology: "circuit board", science: "laboratory",
      health: "stethoscope", sports: "stadium", entertainment: "cinema", culture: "museum", travel: "landscape travel", food: "fresh food",
      environment: "forest", education: "classroom", history: "old map", places: "scenic landscape", animals: "wildlife",
      music: "concert", lifestyle: "cafe",
    } as Record<string, string>,
  },

  // MARK: LLM transport — OpenRouter (server-side key); Perplexity search models for research.
  llm: {
    /** OpenRouter base URL. */
    baseUrl: "https://openrouter.ai/api/v1",
    /** Timeout of one completion, ms. */
    requestTimeoutMs: 60_000,
    /** Model for writing and rewriting (the app's existing OpenRouter model, docs/language-expansion.md). */
    writerModel: "openai/gpt-4o-mini",
    /** Model for the faithfulness judge and the topic classifier. */
    judgeModel: "openai/gpt-4o-mini",
    /** Web-search model for discover research (Perplexity through OpenRouter). */
    researchModel: "perplexity/sonar",
    /** Heavier web-search model, used only when a first pass returns fewer than discover.minSources sources. */
    researchDeepModel: "perplexity/sonar-pro",
    /** Sampling temperature per task kind. */
    temperature: { rewrite: 0.5, piece: 0.6, story: 0.9, research: 0.2, ideate: 0.9, judge: 0, classify: 0 } as Record<string, number>,
    /** Output token ceiling per task kind. */
    maxTokens: { rewrite: 1800, piece: 1400, story: 2200, research: 1600, ideate: 500, judge: 300, classify: 200 } as Record<string, number>,
    /** Estimated cost per call in micro-USD (1e-6 $) used by the daily budget ledger; replaced by measured figures after beta (inferred). */
    estimatedMicroUsd: { rewrite: 700, piece: 900, story: 1400, research: 6000, ideate: 200, judge: 150, classify: 80 } as Record<string, number>,
    /** Attribution headers OpenRouter asks for. */
    appTitle: "Okiri",
  },

  // MARK: Cost caps — per learner, per day and global (every call that spends money is counted).
  costCaps: {
    /** Rewrites one signed-in learner may request per UTC day (cache hits are free and not counted). Override: REWRITE_USER_DAILY_CAP. */
    rewriteUserDaily: 30,
    /** Rewrites an anonymous install may request per UTC day (the first session happens before sign-in). */
    rewriteAnonymousDaily: 8,
    /** Fresh (uncached) rewrites the whole service may generate per UTC day. Override: REWRITE_GLOBAL_DAILY_CAP. */
    rewriteGlobalDaily: 5_000,
    /** Discover pieces + stories the agent may write per UTC day. Override: DISCOVER_DAILY_PIECE_CAP. */
    discoverDailyPieces: 40,
    /** Research (web search) calls per UTC day. */
    researchDailyCalls: 80,
    /** Estimated LLM spend ceiling per UTC day across all tasks, micro-USD ($5). Override: LLM_DAILY_BUDGET_MICRO_USD. */
    llmDailyBudgetMicroUsd: 5_000_000,
  },

  // MARK: Rewrite — the per-learner version made at delivery (never stored as shared content).
  rewrite: {
    /** Hours an identical (original, tailoring-hash) result is reused so retries and re-opens cost nothing; holds no user id. */
    cacheTtlHours: 24,
    /** Largest request body, bytes. */
    maxBodyBytes: 8_192,
    /** Most target words in the tailoring. */
    maxTargetWords: 25,
    /** Most weak concept ids in the tailoring. */
    maxWeakConcepts: 12,
    /** Most speaking-style hints in the tailoring. */
    maxStyleHints: 6,
    /** Longest word, concept id or style hint, characters. */
    maxItemChars: 40,
    /** Longest headline of a rewrite, words. */
    maxHeadlineWords: 16,
    /** Body length range per level, words: [min, max] (the model aims inside it; checks enforce the ceiling). */
    bodyWordsByLevel: { A1: [60, 110], A2: [90, 160], B1: [130, 240], B2: [180, 340], C1: [240, 460], C2: [280, 560] } as Record<string, number[]>,
    /** Longest sentence per level, words (prompt guidance and a check). */
    sentenceMaxWordsByLevel: { A1: 9, A2: 13, B1: 18, B2: 24, C1: 32, C2: 40 } as Record<string, number>,
    /** Levels that carry the "simplified for your level" note (the app localises it from the note code). */
    simplifiedNoteLevels: ["A1", "A2", "B1"] as string[],
    /** Generation attempts before the rewrite is refused as too close to the source. */
    maxAttempts: 2,
    /** Rewrite body may not exceed this share of the source's words (source-length based, from level A1 up). */
    maxShareOfSourceWords: 0.8,
    /** The overlap check runs at every level; this is the largest share of the rewrite's word trigrams that also occur in the source (0–1). */
    maxTrigramShare: 0.1,
    /** Same, at C1 and C2, where text is closest to a paraphrase of the source. */
    maxTrigramShareAdvanced: 0.06,
    /** Longest run of consecutive words copied from the source. */
    maxCopiedRunWords: 8,
    /** Same, at C1 and C2. */
    maxCopiedRunWordsAdvanced: 6,
    /** Outlet quotes copied into a news rewrite are removed (quoted spans of this many words or more that match the source). */
    stripQuotedSpanWords: 4,
    /** Version of the rewrite prompt; part of the cache key, so a prompt change never serves old text. */
    promptVersion: 1,
    /** Whether a cheap judge call checks that every claim in a rewrite is supported by the source (dropped on doubt). */
    judgeFaithfulness: true,
    /** Closed vocabulary of speaking-style hints a request may carry (no free text reaches the prompt). */
    styleHintVocabulary: [
      "idioms", "literal", "short_sentences", "long_sentences", "formal", "casual", "slang", "questions", "storytelling", "technical",
    ] as string[],
  },

  // MARK: Discover agent — a personal discovery engine writing Okiri's own credited pieces.
  discover: {
    /** Scheduled cadence, hours (the pg_cron expression in migration 0008 matches). */
    runEveryHours: 6,
    /** Pieces (articles + stories) written per run at most. */
    maxPiecesPerRun: 6,
    /** Interest buckets with fewer learners than this are ignored (k-anonymity: no individual's taste is visible). */
    minLearnersPerBucket: 5,
    /** Most interest buckets read per run (highest weight first). */
    maxBucketsPerRun: 12,
    /** Content genres for evergreen research pieces. */
    pieceGenres: ["recipe", "history", "place", "invention", "trivia", "biography", "sport_history", "science", "culture"] as string[],
    /** Genres for original short stories. */
    storyGenres: ["sci-fi", "mystery", "fantasy", "comedy", "slice-of-life", "adventure", "fable"] as string[],
    /** Share of a run's pieces that are original stories (when the interest profile asks for them). */
    storyShare: 0.25,
    /** Language the originals are written in (the rewrite then targets the learner's language). */
    defaultSourceLanguage: "en",
    /** Piece length range, words. */
    pieceWords: [220, 380] as number[],
    /** Story length range, words. */
    storyWords: [350, 650] as number[],
    /** Fewest distinct source URLs a research piece needs. */
    minSources: 2,
    /** Most sources credited on a piece. */
    maxSources: 5,
    /** Most images attached to a piece. */
    maxImages: 4,
    /** Same overlap rules as news rewrites, applied between the piece and each source. */
    maxTrigramShare: 0.1,
    /** Longest run of words copied from any single source. */
    maxCopiedRunWords: 8,
    /** Title similarity at or above which a new piece is a duplicate of an existing one. */
    dedupeTitleSimilarity: 0.7,
    /** Source hosts treated as freely-licensed text needing attribution + share-alike notice (CC BY-SA). */
    shareAlikeHosts: ["wikipedia.org", "wikimedia.org", "wikivoyage.org", "wikibooks.org"] as string[],
    /** Whether a judge call must confirm a research piece is supported by its research notes (dropped on doubt). */
    judgeFaithfulness: true,
    /** Genre rotation memory: a genre/topic pair is not repeated within this many days. */
    repeatWindowDays: 30,
  },
} as const;

export type Config = typeof CONFIG;

/** Numeric overrides readable from Edge Function secrets (all optional). */
export const CONFIG_OVERRIDES = {
  YOUTUBE_DAILY_QUOTA: "quota.dailyUnits",
  YOUTUBE_USER_SEARCH_RESERVE: "quota.userSearchReserveUnits",
  SUPADATA_DAILY_CAP: "enrich.dailyTranscriptCap",
  USER_SEARCH_DAILY_CAP: "search.perUserDailyCap",
  REWRITE_USER_DAILY_CAP: "costCaps.rewriteUserDaily",
  REWRITE_GLOBAL_DAILY_CAP: "costCaps.rewriteGlobalDaily",
  DISCOVER_DAILY_PIECE_CAP: "costCaps.discoverDailyPieces",
  LLM_DAILY_BUDGET_MICRO_USD: "costCaps.llmDailyBudgetMicroUsd",
} as const;

/** A copy of CONFIG with the numeric overrides applied. Non-numeric or negative values are ignored. */
export function loadConfig(getEnv: (name: string) => string | undefined): Config {
  // deno-lint-ignore no-explicit-any
  const copy: any = structuredClone(CONFIG);
  for (const [name, path] of Object.entries(CONFIG_OVERRIDES)) {
    const raw = getEnv(name);
    if (raw === undefined || raw.trim() === "") continue;
    const value = Number(raw);
    if (!Number.isFinite(value) || value < 0) continue;
    const [section, key] = path.split(".");
    copy[section][key] = Math.floor(value);
  }
  return copy as Config;
}
