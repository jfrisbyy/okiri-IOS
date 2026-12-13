// events_v2_catalog.ts — the v2 event catalogue the `events` function enforces (FE-3).
//
// The FROZEN contract is DATA in tests/fixtures/events_v2.json (FE-0), which
// the deployed function cannot read (tests are not bundled). This module is the
// runtime copy of that file's `common` and `catalog` sections, without the
// prose notes. tests/events_v2_validation_test.ts ("the runtime catalogue
// equals the fixture") fails the moment the two drift, so a change goes to the
// fixture first (python3 ios/tools/sync_feed_fixtures.py) and then here.
//
// Pure module: no Deno APIs.

import type { EventsContractV2 } from "./events_v2_contract.ts";

/** The catalogue the validator enforces: common fields and properties, and every event's spec. */
export const EVENTS_V2: Pick<EventsContractV2, "common" | "catalog"> = {
  common: {
    fields: {
      required: ["eventId", "name", "installId", "sessionId", "clientTs", "properties"],
      optional: ["appVersion", "platform"],
    },
    properties: {
      required: { targetLanguage: "language" },
      optional: { requestId: "uuid", arms: "map<scalar>", learnerBand: "band" },
    },
  },
  catalog: {
    // v1 names kept open (their properties were never specified).
    app_open: { status: "v1", open: true },
    session_start: { status: "v1", open: true },
    session_end: { status: "v1", open: true },
    onboarding_step: { status: "v1", open: true },
    lesson_start: { status: "v1", open: true },
    lesson_complete: { status: "v1", open: true },
    search_result_open: { status: "v1", open: true },
    video_watch: { status: "v1", open: true },
    feed_card_engage: { status: "deprecated", replacedBy: "feed_card_action", open: true },
    feed_card_skip: { status: "deprecated", replacedBy: "feed_card_exit", open: true },

    // §4.1, closed.
    feed_request: {
      required: {
        countsBySource: "map<number>",
        rankerConfigVersion: "integer",
        latencyMs: "integer",
        fallback: "enum:pool|direct|curated",
      },
      optional: {},
    },
    feed_card_view: {
      required: { kind: "token", itemId: "id", position: "integer" },
      optional: {
        source: "enum:follows|interest|adjacent|trending|fresh|explore|search|vocab|starter|news|packs|official|discover|reverse|direct|curated",
        sourceScore: "number",
        propensity: "number",
        slotPropensity: "number",
        value: "number",
        valueTerms: "map<number>",
        coverage: "number",
        coverageClass: "enum:comfort|easy|stretch|ineligible|unknown",
        explore: "boolean",
        reason: "token",
        topicL1: "token",
        topicL2: "integer",
        slotType: "enum:content|learning|explore|follow|script",
        support: "enum:dual|target|none",
        speed: "number",
        decisionId: "uuid",
        sessionCardIndex: "integer",
      },
    },
    // Engine v3 (design §6.2): the decision record of one impression. `_shared/feed_decision.ts` checks what the
    // type grammar cannot (probabilities, the alternatives' lists, the maps' keys).
    feed_decision: {
      required: {
        decisionId: "uuid",
        itemId: "id",
        kind: "token",
        position: "integer",
        slotType: "enum:content|explore|follow|learning|script",
        propensity: "number",
        candidates: "integer",
        policy: "map<scalar>",
      },
      optional: {
        sessionCardIndex: "integer",
        alternativesSampled: "boolean",
        altItemIds: "string[]",
        altValues: "number[]",
        altPropensities: "number[]",
        item: "map<scalar>",
        topicNodes: "integer[]",
        topicWeights: "number[]",
        bandShares: "number[]",
        value: "number",
        terms: "map<number>",
        pred: "map<number>",
        taste: "map<scalar>",
        comprehension: "map<scalar>",
        learner: "map<scalar>",
        reason: "token",
      },
    },
    feed_card_exit: {
      required: { itemId: "id", dwellMs: "integer", watchedMs: "integer", completion: "number" },
      optional: {
        windowMs: "integer",
        maxProgress: "number",
        loops: "integer",
        fastSkip: "boolean",
        decisionId: "uuid",
        pauses: "integer",
        deliberateReplay: "boolean",
        backgroundMs: "integer",
      },
    },
    feed_card_action: {
      required: { action: "enum:like|unlike|save|unsave|share|open_full|not_interested", itemId: "id" },
      optional: { reason: "enum:content|creator|too_hard|too_easy", decisionId: "uuid" },
    },
    feed_difficulty: {
      required: { answer: "enum:too_hard|too_easy|easier|fine", itemId: "id" },
      optional: { coverage: "number", decisionId: "uuid" },
    },
    subtitle_toggle: { required: { on: "boolean", itemId: "id" }, optional: { decisionId: "uuid" } },
    word_tap: {
      required: { itemId: "id", band: "integer", knownBefore: "boolean", tMs: "integer" },
      optional: { lemmaId: "integer", decisionId: "uuid" },
      gated: { lemmaId: "owner decision 6" },
    },
    lookup_shown: { required: {}, optional: {} },
    say_it_attempt: {
      required: { itemId: "id", scoreBand: "enum:match|close|miss" },
      optional: { conceptId: "id" },
    },
    learning_card_view: {
      required: { kind: "token", cardId: "id" },
      optional: {
        conceptId: "id",
        packId: "id",
        evidenceKinds: "string[]",
        plannerValue: "number",
        plannerTerms: "map<number>",
        slotIndex: "integer",
      },
    },
    learning_card_answer: {
      required: { kind: "token", correct: "boolean" },
      optional: {
        cardId: "id",
        conceptId: "id",
        lemmaBand: "integer",
        evidenceKind: "enum:recognition|recall|production",
        latencyMs: "integer",
        firstTry: "boolean",
        decisionId: "uuid",
        predicted: "number",
        predictorVersion: "integer",
        independence: "enum:cold|spaced|just_taught|same_sitting",
        daysSinceLastPractice: "number",
        itemBand: "band",
        options: "integer",
      },
    },
    learning_card_skip: { required: { kind: "token", cardId: "id", dwellMs: "integer" }, optional: {} },
    pack_answer: {
      required: { packId: "id", itemIndex: "integer", correct: "boolean", band: "band" },
      optional: {},
    },
    news_open: {
      required: { itemId: "id", outlet: "id", bucket: "enum:intl|country|interests", summaryLevel: "band" },
      optional: { readMs: "integer", openedOriginal: "boolean" },
    },
    follow: {
      required: { kind: "enum:channel|outlet|topic", ref: "id", surface: "enum:card|ask|search|settings|source_page" },
      optional: {},
    },
    unfollow: {
      required: { kind: "enum:channel|outlet|topic", ref: "id", surface: "enum:card|ask|search|settings|source_page" },
      optional: {},
    },
    profile_ask_shown: { required: { askId: "token", trigger: "token", dayIndex: "integer" }, optional: {} },
    profile_ask_answered: {
      required: { askId: "token", trigger: "token", dayIndex: "integer", answer: "token" },
      optional: {},
    },
    profile_ask_skipped: { required: { askId: "token", trigger: "token", dayIndex: "integer" }, optional: {} },
    search_submit: {
      required: { intent: "token", resultCount: "integer" },
      optional: { topicIds: "integer[]" },
      forbidden: ["query", "q", "text"],
    },
    vocab_estimate: {
      required: { bandEstimates: "number[]", reliable: "boolean" },
      optional: {},
      gated: { "*": "owner decision 6" },
    },
    feed_reset: { required: {}, optional: {} },
    first_session_start: { required: {}, optional: { starterBand: "band" } },
    first_session_complete: { required: {}, optional: { starterBand: "band", bandAtEnd: "band" } },
    level_up: {
      required: {},
      optional: { level: "band", path: "enum:lessons|feed|mixed", vocabularyGate: "enum:on|off" },
    },
    // 0026 (docs/unavailable-videos.md): the YouTube player refused a video (IFrame API
    // onError code); the `events` function also records it in `unplayable_reports`.
    playback_unavailable: {
      required: { itemId: "id", videoId: "id", code: "integer", surface: "enum:feed|watch" },
      optional: { country: "token", preloaded: "boolean" },
    },
    // Swipe to first frame (ms from the card coming on screen to the player PLAYING).
    playback_first_frame: {
      required: { itemId: "id", ms: "integer", preloaded: "boolean" },
      optional: {},
    },
    // Wave 5 (source pages): a source's page opened (a light taste signal on the device, lighter than a follow).
    source_page_open: {
      required: { kind: "enum:video|news|story|official", ref: "id", from: "enum:card|search|follows|page" },
      optional: { itemId: "id", layout: "enum:shorts|shows|podcast|music|news|articles", resumed: "boolean" },
    },
    // Engine v3 (design §6.2; owner decision D1): the daily belief over levels after the cold answers.
    level_belief: {
      required: { belief: "map<number>", levelRead: "band", probesAsked: "integer" },
      optional: {},
    },
  },
};

/** Property names that are search text: refused on `search_submit` in v1 AND v2 (build plan §2.10). */
export const SEARCH_TEXT_PROPERTIES: readonly string[] = ["query", "q", "text"];
