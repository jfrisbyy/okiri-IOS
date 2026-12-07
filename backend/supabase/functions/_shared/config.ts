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
  // MARK: Key proxies — the Edge Functions that hold third-party keys for the iOS app.
  // Each limit is { windowSeconds, max } per signed-in user per service; a request must fit every window.
  proxy: {
    /** Chat completions (OpenRouter). */
    llm: {
      limits: [{ windowSeconds: 60, max: 20 }, { windowSeconds: 86_400, max: 600 }] as { windowSeconds: number; max: number }[],
      /** The only models a caller may ask for. */
      allowedModels: ["openai/gpt-4o-mini"] as string[],
      /** Messages per request. */
      maxMessages: 60,
      /** Characters over all messages. */
      maxTotalChars: 60_000,
      /** Upper bound a caller may set for max_tokens (also the default). */
      maxOutputTokens: 4_000,
      /** Upstream timeout, ms. */
      timeoutMs: 45_000,
      url: "https://openrouter.ai/api/v1/chat/completions",
    },
    /** Text-to-speech (ElevenLabs). */
    tts: {
      limits: [{ windowSeconds: 60, max: 30 }, { windowSeconds: 86_400, max: 800 }] as { windowSeconds: number; max: number }[],
      /** Voice ids the app uses (NaturalVoiceID). */
      allowedVoices: ["21m00Tcm4TlvDq8ikWAM", "pNInz6obpgDQGcFmaJgB", "EXAVITQu4vr4xnSDxMaL"] as string[],
      allowedModels: ["eleven_multilingual_v2"] as string[],
      /** Characters per clip. */
      maxTextChars: 2_500,
      timeoutMs: 30_000,
      baseUrl: "https://api.elevenlabs.io/v1/text-to-speech",
    },
    /** Speech-to-text (ElevenLabs Scribe; scribe_v1 is deprecated, scribe_v2 is its successor). */
    stt: {
      limits: [{ windowSeconds: 60, max: 12 }, { windowSeconds: 86_400, max: 300 }] as { windowSeconds: number; max: number }[],
      allowedModels: ["scribe_v2"] as string[],
      /** Model the proxy asks for (the client never chooses). */
      model: "scribe_v2",
      /** Largest upload, bytes. */
      maxAudioBytes: 10_000_000,
      timeoutMs: 45_000,
      url: "https://api.elevenlabs.io/v1/speech-to-text",
    },
    /** YouTube Data API: list calls are cheap (1 unit), search.list costs 100 units, so it has a tighter cap. */
    youtube: {
      listLimits: [{ windowSeconds: 60, max: 30 }, { windowSeconds: 86_400, max: 1_000 }] as { windowSeconds: number; max: number }[],
      searchLimits: [{ windowSeconds: 60, max: 6 }, { windowSeconds: 86_400, max: 60 }] as { windowSeconds: number; max: number }[],
      allowedEndpoints: ["videos", "search"] as string[],
      allowedParts: ["snippet", "contentDetails", "statistics", "status", "topicDetails"] as string[],
      allowedSafeSearch: ["strict", "moderate"] as string[],
      allowedDurations: ["short", "medium", "long", "any"] as string[],
      /** Largest maxResults (the API's own cap). */
      maxResults: 50,
      /** Most ids in one videos.list call. */
      maxIds: 50,
      timeoutMs: 15_000,
      baseUrl: "https://www.googleapis.com/youtube/v3",
    },
    /** News search (NewsAPI). */
    news: {
      limits: [{ windowSeconds: 60, max: 10 }, { windowSeconds: 86_400, max: 200 }] as { windowSeconds: number; max: number }[],
      allowedLanguages: ["fr", "en", "es", "de", "it", "pt"] as string[],
      allowedSortBy: ["publishedAt", "relevancy"] as string[],
      maxPageSize: 20,
      maxQueryChars: 300,
      timeoutMs: 15_000,
      url: "https://newsapi.org/v2/everything",
    },
    /** Transcripts (Supadata). */
    transcript: {
      limits: [{ windowSeconds: 60, max: 12 }, { windowSeconds: 86_400, max: 300 }] as { windowSeconds: number; max: number }[],
      allowedEndpoints: ["transcript", "transcript/translate"] as string[],
      timeoutMs: 30_000,
      baseUrl: "https://api.supadata.ai/v1/youtube",
    },
    /** Gemini Live ephemeral tokens. */
    geminiLive: {
      limits: [{ windowSeconds: 60, max: 3 }, { windowSeconds: 3_600, max: 20 }, { windowSeconds: 86_400, max: 60 }] as { windowSeconds: number; max: number }[],
      /** Models a token may be locked to (first is the default). Override list: GEMINI_LIVE_MODELS secret. */
      allowedModels: ["gemini-2.5-flash-native-audio-preview-12-2025"] as string[],
      /** Seconds the token lives once a session has started (Google's default is 30 minutes). */
      expireSeconds: 1_800,
      /** Seconds the client has to open its first session with the token. */
      newSessionSeconds: 60,
      timeoutMs: 15_000,
      url: "https://generativelanguage.googleapis.com/v1beta/auth_tokens",
    },
  },
} as const;

export type Config = typeof CONFIG;

/** Numeric overrides readable from Edge Function secrets (all optional). */
export const CONFIG_OVERRIDES = {
  YOUTUBE_DAILY_QUOTA: "quota.dailyUnits",
  YOUTUBE_USER_SEARCH_RESERVE: "quota.userSearchReserveUnits",
  SUPADATA_DAILY_CAP: "enrich.dailyTranscriptCap",
  USER_SEARCH_DAILY_CAP: "search.perUserDailyCap",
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
