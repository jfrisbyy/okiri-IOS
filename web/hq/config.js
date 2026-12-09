// Okiri HQ: public configuration. Everything here is safe to publish: the project URL and the PUBLISHABLE key
// (it only identifies the project; every HQ RPC refuses callers who are not in hq_admins with an MFA-verified
// session, and RLS covers the rest). Never put a secret or service-role key in this file.
//
// web/build.mjs reads SUPABASE_URL from this file to write the CSP's connect-src for /hq/*, so keep it on one line
// in the form  SUPABASE_URL: "https://<ref>.supabase.co",
"use strict";

window.OKIRI_HQ_CONFIG = Object.freeze({
  SUPABASE_URL: "https://ubclvjqvddglcsvgxlaz.supabase.co",
  SUPABASE_PUBLISHABLE_KEY: "sb_publishable_67N2r32_JjV9rUzufnqjqQ_6vqgj9kb",

  /** Label in the header, so a staging copy can never be mistaken for production. */
  ENVIRONMENT: "production",

  /** HQ's path on the site (used for in-page links; there is no email-link sign-in). */
  REDIRECT_PATH: "/hq/",

  /** Sign out after this many minutes without a click, key press, scroll or touch. */
  IDLE_SIGN_OUT_MINUTES: 30,

  /** Health tab: window of ingest/cron stats, and when a run with no finished_at counts as stuck. */
  JOBS_HOURS: 24,
  JOBS_STUCK_MINUTES: 30,

  /** Function errors panel: hours of logs to ask the hq-logs Edge Function for. */
  LOGS_HOURS: 24,

  /** Providers tab: window of provider events, failovers and health-check pass rates (hq_reliability, 1–168). */
  RELIABILITY_HOURS: 24,

  /** Web push: the PUBLIC VAPID key (base64url, uncompressed P-256 point), the same value as the hq-alerts
   *  function's HQ_VAPID_PUBLIC_KEY secret. Public by design. Empty = "Enable push on this device" is not offered.
   *  The owner fills this in (docs/okiri-hq-v11.md §4). */
  VAPID_PUBLIC_KEY: "",

  /** Languages tab: acceptance-suite check labels. Source: docs/languages/STANDARD.md §4.1 and §4.2. */
  CHECK_LABELS: Object.freeze({
    C1: "Map valid",
    C2: "Map complete",
    C3: "Notes complete",
    C4: "Phonology complete",
    C5: "Frequency plan licensed",
    C6: "Reviewed",
    R1: "Device config",
    R2: "Server config",
    R3: "Lexicon",
    R4: "Speech synthesis",
    R5: "Speech recognition",
    R6: "Content seeds",
    R7: "Proving content",
  }),

  // ── Cost assumptions (Spend tab). Budgets mirror the backend caps; prices are ESTIMATES shown as such. ──────────
  COSTS: Object.freeze({
    /** Backend LLM tasks' daily ceiling, USD. Source: backend/supabase/functions/_shared/config.ts,
     *  costCaps.llmDailyBudgetMicroUsd = 5_000_000 micro-USD ($5). Every llm_ledger task except "proxy". */
    LLM_DAILY_BUDGET_USD: 5,
    /** llm-proxy's own daily sub-budget, USD (llm_ledger task "proxy"). Source: _shared/config.ts,
     *  security.llmBudget.proxyDailyMicroUsd = 20_000_000 ($20). */
    PROXY_LLM_DAILY_BUDGET_USD: 20,
    /** The llm_ledger task the proxy books under. Source: _shared/config.ts, security.llmBudget.proxyTask. */
    PROXY_LLM_TASK: "proxy",

    /** ElevenLabs TTS price, USD per 1,000 characters (v2 Multilingual, the model the proxy allows). ESTIMATE.
     *  Source: docs/costs-and-pricing.md ("ElevenLabs API: v4, v3, v2 Multilingual | $0.08 per 1,000 characters"). */
    ELEVENLABS_USD_PER_1K_CHARS: 0.08,
    /** Characters the whole service may synthesise per UTC day (global counter `tts_chars`).
     *  Source: _shared/config.ts, proxy.tts.globalDailyChars = 500_000 (≈ $40 a day). */
    TTS_GLOBAL_DAILY_CHARS: 500000,

    /** Supadata credits the proxy and lesson clip checks may spend per UTC day (counter `supadata_credits`).
     *  Source: _shared/config.ts, proxy.transcript.globalDailyCredits = 60. */
    SUPADATA_DAILY_CREDITS: 60,
    /** Supadata credits per UTC day across every use (enrich, captions, proxy, lessons: quota_ledger provider
     *  "supadata"). Source: _shared/config.ts, enrich.dailyTranscriptCap = 100 (override SUPADATA_DAILY_CAP). */
    SUPADATA_PLAN_DAILY_CREDITS: 100,
    /** Supadata Pro plan: $17 a month for 3,000 credits, so about $0.0057 a credit. ESTIMATE.
     *  Source: docs/costs-and-pricing.md (Supadata row). */
    SUPADATA_USD_PER_CREDIT: 17 / 3000,

    /** YouTube Data API units per Pacific day (free default). Source: _shared/config.ts, quota.dailyUnits = 10_000. */
    YOUTUBE_DAILY_UNITS: 10000,
  }),
});
