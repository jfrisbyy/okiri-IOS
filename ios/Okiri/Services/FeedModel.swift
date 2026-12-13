//
//  FeedModel.swift
//  Okiri
//
//  The For You feed's state, view-free. It loads and pages candidates
//  (`FeedSources`), ranks and composes them (`FeedRanker`), prepares clips as a
//  card nears (transcript → `ClipFinder` window, cached), and records what the
//  learner does into the taste the store persists (`AppStore.feedTaste`, local
//  state only). Watching time is credited through the store's existing activity
//  credit (`AppStore.creditActivity(.watching, …)`), quick checks come from the
//  learner's words and speaking prompts from `SpeakingData`.
//
//  Pass 2: the Today card is pinned first, micro lessons and progress cards are
//  inserted by the ranker (`FeedPractice`), and the last ranked page is cached on
//  the device (`FeedCache`): a launch shows the cached cards at once and fetches
//  a fresh page behind them. Micro lesson answers go through the same store API
//  full lessons use (`AppStore.recordAnswer`), so FSRS and mastery learn from
//  them.
//
//  The feed is a full path (D6): it can PROVE a concept and level a learner up
//  (`MasteryRule`). Its proving cards (`FeedProving`) go to the concepts closest
//  to mastery or missing a kind of proof: micro lessons end on a typed recall
//  item; typed recall checks ask an authored item as a lesson would (recorded
//  through `recordAnswer`, like a lesson); meaning quick checks on a word linked
//  to a concept are concept evidence (`AppStore.recordConceptCheck` — no review
//  is written, so a word that is not due keeps its schedule); and a reply in a
//  Talk or Text scene the judge credits is a productive use (`FeedScenes`,
//  `AppStore.judgeSceneReply`). A Say-it line is practice, not scoring (pass 3):
//  it only counts the day. Watching, liking and saving never write concept
//  evidence.
//
//  The view reports events (a card appeared or disappeared, playback started or
//  stopped, a button was tapped); every decision about them is made here.
//
//  FE-2 telemetry: the same reports become measurement events through the
//  store's recorder (`AppStore.telemetry`, `Telemetry.swift`): the feed request
//  of every fetch, an impression once a card has been visible enough for long
//  enough (`FeedImpressionTracker`), one exit per impressed content card (dwell,
//  watched time, completion of its play window), engagement actions, learning-card
//  views, answers and skips, Say-it attempts and a taste reset. Events carry card
//  facts and counts only: never search text, never the learner's known words.
//
//  FE-12: every page is composed with a slot plan (`FeedFlow`, `LearningSlotPlanner`):
//  the session mix (comfort, stretch, learning cards by level), the concept targets
//  (the engine leads along the concept map; proven gaps add weight), and the flow
//  controller's state. The controller reads every card that leaves (a fast skip of a
//  stretch clip, a hard card, a missed answer ease the next cards off; cruising slips
//  a stretch card in), adjusts the unlocked tail at once, and may follow a watched
//  item with its comprehension check. "Not interested" also drops the learning cards
//  it would strand, so the media share holds.
//

import Foundation
import Observation

/// Where a video card's transcript and clip window stand.
nonisolated enum FeedPreparation: Hashable, Sendable {
    case loading
    /// Ready to play: a clip has its window; subtitles exist when the transcript did.
    case ready
    /// Dropped: a non-target-language video whose transcript is not in the feed language.
    case unavailable
}

@MainActor
@Observable
final class FeedModel {
    let language: FeedLanguage
    let selection: FeedSelection
    private let scope: FeedSelectionScope?
    private let scopeIsCurrent: () -> Bool
    private let activation: LearnerActivation
    @ObservationIgnored private var deactivated = false
    @ObservationIgnored private var examinedIDs: [String] = []
    @ObservationIgnored private var preparationTasks: [String: Task<Void, Never>] = [:]
    @ObservationIgnored private var captionMisses: Set<String> = []
    @ObservationIgnored private var retryCaptionsOnDisplay: Set<String> = []
    @ObservationIgnored private var preparationRequests: [String: UUID] = [:]
    private var sourceHasMore = true
    private var practiceHasMore = false
    @ObservationIgnored private var restoringItemID: String?
    let followScope: FeedTasteScope
    @ObservationIgnored private let cacheOwnerID: String
    private(set) var playbackGeneration = UUID()
    @ObservationIgnored private var pendingReturn: FeedScopedReturn?
    /// Content cards the learner called "Too hard" (or asked for easier) and has not left yet.
    @ObservationIgnored private var saidTooHard: Set<String> = []
    @ObservationIgnored private var consumedReturnIDs: Set<UUID> = []
    @ObservationIgnored private var returnImpression = FeedImpressionTracker()
    @ObservationIgnored private var returnFrame: (itemID: String, playback: FeedReturnPlaybackTarget, presentedAt: Date)?
    @ObservationIgnored var onQualifiedImpression: ((FeedQualifiedImpression) -> Void)?
    @ObservationIgnored var onQualifiedReturn: ((FeedQualifiedReturn) -> Bool)?

    /// The learner activation this model was built for (`AppStore.learnerActivation`): the one
    /// token for "which learner record and target is current" (s01; s02's feed scope reads it).
    var activationID: UUID { activation.epoch }

    /// The store is still on this model's learner record and target activation.
    var isCurrentActivation: Bool { store.isCurrentActivation(activation) }

    /// Each Home activation owns one independent model and its async results.
    var acceptsResults: Bool {
        guard !deactivated, !Task.isCancelled, store.isCurrentActivation(activation), scopeIsCurrent() else { return false }
        guard let scope else { return true }
        return scope.accountID == store.lastSignedInUserId && scope.target == store.activeLanguageCode
    }

    /// Results still belong to this model and to the playback generation that asked for them.
    func acceptsPlayback(_ generation: UUID) -> Bool {
        acceptsResults && generation == playbackGeneration
    }

    func deactivate() {
        deactivated = true
        pauseVideoPreparation()
        watchSession = nil
        impressions.reset()
    }

    private struct ComprehensionScope: Equatable {
        let target: String
        let activation: UUID
    }

    private struct ComprehensionBasis {
        let scope: ComprehensionScope
        let snapshot: VocabularySnapshot
        let context: ComprehensionContext
    }

    /// The composed feed, in display order.
    private(set) var items: [FeedItem] = []
    /// True while a page of candidates is being fetched.
    private(set) var isLoading = false
    /// True once the first page has been composed.
    private(set) var hasLoaded = false
    /// True when a page came back with nothing new ("You're all caught up").
    private(set) var isExhausted = false
    /// Why live videos are missing (curated videos stand in), nil when live.
    private(set) var videoFailure: MediaServiceFailure? = nil
    /// Why live news is missing (curated stories stand in), nil when live.
    private(set) var newsFailure: NewsFailure? = nil
    private var firstPagePoolFailure: PoolFetchFailure?

    var emptyInventoryMessage: String? {
        if selection.isDefault { return forYouEmptyInventoryMessage }
        guard hasLoaded, items.isEmpty else { return nil }
        if selection.stream == .following && followList.isEmpty {
            return "Follow creators or topics to see their posts here."
        }
        switch firstPagePoolFailure {
        case .timedOut, .http, .network, .invalidResponse:
            return "The feed is temporarily unavailable. Try again in a moment."
        default:
            break
        }
        if videoFailure == .offline || newsFailure == .offline {
            return "You’re offline. Reconnect and try again."
        }
        if canContinueFilteredLoad {
            return "No matching posts in the pages checked so far."
        }
        return selection.stream == .following
            ? "There are no eligible posts from your follows right now."
            : "There are no eligible posts in these formats right now."
    }

    /// For You (the default selection): explain an empty shared inventory (s02).
    private var forYouEmptyInventoryMessage: String? {
        guard isExhausted, !items.contains(where: { $0.kind.isContent }),
              videoFailure != .offline, newsFailure != .offline else { return nil }
        switch firstPagePoolFailure {
        case .emptyFirstPage:
            return "There are no videos or stories available for this feed right now."
        case .timedOut, .http, .network, .invalidResponse:
            return "Videos and stories are temporarily unavailable. Try again in a moment."
        case .notConfigured, .skipped, .disabled, nil:
            return nil
        }
    }
    /// Transcript and clip-window state per card id.
    private(set) var preparation: [String: FeedPreparation] = [:]
    /// Transcript lines in the feed language per card id (subtitles).
    private(set) var subtitles: [String: [TranscriptSegment]] = [:]
    /// The option the learner picked per quick-check card id.
    private(set) var quickCheckChoices: [String: Int] = [:]
    /// The option picked per micro-lesson card id, per item index.
    private(set) var microLessonChoices: [String: [Int: Int]] = [:]
    /// The typed answer per micro-lesson card id, per item index (typed recall items).
    private(set) var microLessonTyped: [String: [Int: FeedTypedAnswer]] = [:]
    /// The typed answer per recall quick-check card id.
    private(set) var recallCheckAnswers: [String: FeedTypedAnswer] = [:]
    /// The last Say-it result per card id.
    private(set) var sayItResults: [String: FeedSayItResult] = [:]
    /// Say-it cards whose French the learner revealed or heard.
    private(set) var sayItRevealed: Set<String> = []
    /// True when the cards on screen came from the device cache and a fresh page
    /// is still loading behind them.
    private(set) var isShowingCachedPage = false
    /// Index of the card on screen, as last reported.
    private(set) var currentIndex: Int = 0
    /// The Talk and Text scenes in play (pass 3, `FeedScenes`).
    let scenes: FeedSceneController

    @ObservationIgnored private let store: AppStore
    @ObservationIgnored private let sources: FeedSources
    /// FE-19: the effective remote config (kill switches, store mode); tests pass their own.
    @ObservationIgnored var remoteConfig: () -> RemoteConfig = { RemoteConfigState.current }
    @ObservationIgnored var scriptTeachingCard: () -> FeedItem? = { nil }
    @ObservationIgnored private var ranker: FeedRanker
    @ObservationIgnored private var insertRandom: LessonRandom
    /// Fetched candidates not yet composed into `items`.
    @ObservationIgnored private var pool: [FeedItem] = []
    @ObservationIgnored private var cadence = FeedCadence()
    @ObservationIgnored private var chartTokens: [String: String] = [:]
    @ObservationIgnored private var page = 0
    /// Shorts searches spent this session (capped by `Tuning.feedShortsSearchSessionCap`).
    @ObservationIgnored private(set) var shortsSearchesUsed = 0
    @ObservationIgnored private var shortsQueryOffset = 0
    /// When each card on screen appeared.
    @ObservationIgnored private var appearedAt: [String: Date] = [:]
    /// Cards that have appeared at least once in this feed, including quick swipes.
    @ObservationIgnored private var shownItemIDs: Set<String> = []
    @ObservationIgnored private var awaitingFirstFrame: Set<String> = []
    @ObservationIgnored private var videoExposureNeedsImpression: Set<String> = []
    @ObservationIgnored private var failedVideoIDs: Set<String> = []
    /// Foreground video time since the last credit.
    @ObservationIgnored private var watchSession: ActivitySession? = nil
    @ObservationIgnored private var watchedSecondsFromEarlierCards: TimeInterval = 0
    /// Today's card, built once per load from the store.
    @ObservationIgnored private var todayCard: FeedItem? = nil
    /// Native kit hook (session F3, views): false when the home keeps Today's "next practice" out of the
    /// feed (My learning and the account menu carry it). Set before the first load.
    @ObservationIgnored var pinsTodayCard = true
    /// Micro lessons prepared for this load (the selector's top concepts).
    @ObservationIgnored private var microPool: [FeedItem] = []
    /// The micro lessons' seeded shuffles (distractor order).
    @ObservationIgnored private var microRandom: LessonRandom
    /// FE-2: which cards have made an impression (visible enough, long enough).
    @ObservationIgnored private var impressions = FeedImpressionTracker()
    /// FE-2: content cards whose exit was recorded (one exit per impression).
    @ObservationIgnored private var exitedCards: Set<String> = []
    /// FE-2: the feed request each fetched card came from (its impression's `requestId`).
    @ObservationIgnored private var requestIds: [String: String] = [:]
    /// FE-12: the balance and flow controller's session state (`FeedFlow`).
    @ObservationIgnored private(set) var flowState = FeedFlowState()
    /// FE-12: word taps per card this session (a card with `Tuning.feedFlowHardWordTaps`
    /// or more was a hard card).
    @ObservationIgnored private var tapsOnCard: [String: Int] = [:]
    /// FE-12: the context the mix is tilted by (inputs only; the hour defaults to the
    /// clock's). Set by the app when the learner allows place and motion signals.
    @ObservationIgnored var contextSignals = FeedContextSignals()
    /// FE-12: where comprehension zones come from. Nil = FE-6's estimate
    /// (`FeedComprehensionZoneEstimator`) for items with a lexical profile in
    /// `lexProfiles`, the level stub for the rest. Tests may inject their own.
    @ObservationIgnored var zoneEstimator: (any FeedZoneEstimating)? = nil
    /// Wave-2 integration: item id → lexical profile from the v2 wire (FE-8 fills it
    /// when it switches the feed to the wire). Empty = every zone is the level stub.
    /// Fill it only together with FE-10's ranking by f(c): measured in the FE-1 fast
    /// suite, FE-6 zones on today's v1 ranking put about two thirds of content in
    /// stretch, so the ease-off finds no comfort card (G14 fails, G2 drifts).
    @ObservationIgnored var lexProfiles: [String: FeedLexProfile] = [:]
    /// FE-8: whether fetched and cached pool cards fill `lexProfiles` (FE-6 zones for the
    /// flow controller). `Tuning.feedLexZonesEnabled` (off until FE-10 ranks by f(c),
    /// Appendix G); tests may switch it. The cards' own `lex` is kept either way, so
    /// subtitle taps resolve lemmas whatever this says.
    @ObservationIgnored var fillsLexProfiles: Bool = Tuning.feedLexZonesEnabled
    /// FE-10: the value model's coefficients (`Tuning`, until FE-19 hands over the
    /// server's validated `ranker_config` override).
    @ObservationIgnored var rankerConfig: RankerConfig = .tuning
    /// FE-10: the clock of the last compose (the zone estimate reads the same day's snapshot).
    @ObservationIgnored private var lastComposedAt: Date? = nil
    /// FE-10: the vocabulary snapshot and comprehension context of the last compose: one per
    /// recompose (FE-6's contract), read by the scorer and by every zone estimate until the next.
    @ObservationIgnored private var composeBasis: ComprehensionBasis? = nil
    /// FE-8: the last fetch was answered by the shared pool (refetch below
    /// `Tuning.feedCandidateRefetchBelow` instead of a page).
    @ObservationIgnored private(set) var lastFetchUsedPool = false
    /// FE-12: the comprehension-check service (none yet: the stub returns nothing).
    @ObservationIgnored var comprehensionChecks: FeedComprehensionCheckSource = .none
    @ObservationIgnored private let adaptiveMaterial: AdaptiveMaterialProvider
    @ObservationIgnored private var preparedClips: [String: AdaptiveMaterialChoice] = [:]
    @ObservationIgnored private var pendingPreparedArticle: AdaptiveMaterialChoice?
    @ObservationIgnored private var readPreparedArticles: [String: AdaptiveMaterialChoice] = [:]
    @ObservationIgnored private var preparedChecks: [String: AdaptiveMaterialChoice] = [:]
    /// FE-13: micro packs ready for the feed (the core-words track's word packs); none by default.
    /// The app sets `MicroPackService.source()`; the simulation and tests set their own.
    @ObservationIgnored var microPacks: FeedMicroPackSource = .none
    /// FE-12: the seeded roll for comprehension checks.
    @ObservationIgnored private var flowRandom: LessonRandom
    /// FE-12: the per-swipe adjustments made this session (measurement only).
    @ObservationIgnored private(set) var flowWindows: [FeedFlowWindow] = []
    /// FE-9: the topic tree taste v2 reads (the bundled one; tests inject theirs).
    @ObservationIgnored var tasteTree: FeedTopicTree = .bundled
    /// FE-9: this sitting's session layer (`FeedSession`); never persisted.
    @ObservationIgnored private(set) var tasteSession = FeedSession()
    /// FE-9: follows (FE-22) and profile priors (FE-16, FE-17) taste reads.
    @ObservationIgnored var tasteContext = TasteReadContext()
    /// FE-9: caption lines the learner went back to, per card this session (replays).
    @ObservationIgnored private var lineReplays: [String: Int] = [:]
    /// FE-9: the seeded draw for the domain bandit's request samples.
    @ObservationIgnored private var tasteRandom: LessonRandom
    /// FE-11: the insert pools and concept targets of the last full compose, reused by the
    /// per-swipe recompose (they change with answers, not with a swipe).
    @ObservationIgnored private var composeInputs: FeedComposeInputs? = nil
    /// FE-11: each composed content card's mark for the composer's window rules.
    @ObservationIgnored private var composerMarks: [String: FeedComposerMark] = [:]
    /// Engine v3: what the composer knew when it placed each content card (`FeedSlotDecision`).
    @ObservationIgnored private(set) var slotDecisions: [String: FeedSlotDecision] = [:]
    /// Engine v3 (the decision log): each impressed card's decision id, by the card's wire id,
    /// and how many cards have made an impression this feed session.
    @ObservationIgnored private var decisionIds: [String: String] = [:]
    /// Engine v3: the latest caption line the learner went back to (a word tap right after it
    /// takes it back), and the cards left with a deliberate replay still to report.
    @ObservationIgnored private var lastLineReplay: (itemId: String, at: Date)? = nil
    @ObservationIgnored private var deliberatelyReplayed: Set<String> = []
    @ObservationIgnored private var sessionCardIndex = 0
    /// FE-11: wall time of each per-swipe recompose this session, ms (measurement only).
    @ObservationIgnored private(set) var recomposeMillis: [Double] = []
    /// FE-11: an answer since the inputs were read (they are read again before the next recompose).
    @ObservationIgnored private var composeInputsStale = false
    /// FE-11: content swipes since the inputs were read.
    @ObservationIgnored private var swipesSinceInputs = 0
    /// FE-15: the learner's first session in this language (nil once it is not the first).
    @ObservationIgnored private(set) var firstSession: FirstSessionState? = nil
    /// FE-15: the first request lost its race against `firstCardBudgetMs` (Okiri's cards showed first).
    @ObservationIgnored private(set) var firstSessionRaceLost = false
    /// FE-15: the first request's budget on a fresh install (tests may shorten it; 0 = no race).
    @ObservationIgnored var firstCardBudgetMs: Double = Tuning.firstSessionCardBudgetMs
    /// Context signals (wave 4): what this learner does in each context (device only, per
    /// language), the connection (the app's monitor; tests set it), and when this sitting began.
    @ObservationIgnored private(set) var contextMemory = FeedContextMemory()
    @ObservationIgnored var connectivity: FeedConnectivity? = nil
    private var offline: Bool { (connectivity ?? FeedConnectivityMonitor.shared.connectivity) == .offline }

    /// Invalidate requests from the disconnected path. A late response must not replace a new
    /// request after reconnection, even if the card and playback generation are unchanged.
    func pauseVideoPreparation() {
        for task in preparationTasks.values { task.cancel() }
        preparationTasks.removeAll()
        for id in preparationRequests.keys where preparation[id] == .loading { preparation[id] = nil }
        preparationRequests.removeAll()
    }
    @ObservationIgnored private var sittingStartedAt: Date? = nil
    @ObservationIgnored private(set) var contextTilt = FeedContextTilt.neutral
    /// FE-11: the comprehension cache of the current vocabulary basis (a new basis, a new cache).
    @ObservationIgnored private var comprehensionCache = FeedComprehensionCache()
    /// FE-11: per-swipe recompose on (`Tuning.feedPerSwipeRecompose`); tests may switch it off.
    @ObservationIgnored var recomposesPerSwipe: Bool = Tuning.feedPerSwipeRecompose
    /// FE-11: why the last content swipe did not recompose (nil when it did; diagnostics).
    @ObservationIgnored private(set) var lastRecomposeSkip: String? = nil
    /// FE-23: this sitting's phased asks (FeedProfiling.swift; the history lives in the profile).
    @ObservationIgnored var profiling = FeedProfilingState()

    /// `language` nil = the store's current target language (FE-21); tests pass a config.
    init(store: AppStore, language: FeedLanguage? = nil, sources: FeedSources = .live, seed: UInt64? = nil,
         sceneResponder: FeedSceneResponder = .live, selection: FeedSelection = .init(),
         scope: FeedSelectionScope? = nil, scopeIsCurrent: @escaping () -> Bool = { true },
         adaptiveMaterial: AdaptiveMaterialProvider = .unavailable) {
        self.store = store
        self.selection = selection
        self.scope = scope
        self.scopeIsCurrent = scopeIsCurrent
        activation = store.learnerActivation
        self.scenes = FeedSceneController(store: store, responder: sceneResponder)
        let target = language ?? store.currentTargetLanguage
        self.language = target
        self.followScope = store.feedTasteScope(targetLanguageCode: target.code)
        self.cacheOwnerID = store.lastSignedInUserId.map { "account:\($0)" } ?? "guest:\(store.guestRecordId)"
        self.sources = sources
        self.adaptiveMaterial = adaptiveMaterial
        self.ranker = FeedRanker(seed: seed)
        self.insertRandom = LessonRandom(seed: seed.map { $0 &+ 1 })
        self.microRandom = LessonRandom(seed: seed.map { $0 &+ 2 })
        self.flowRandom = LessonRandom(seed: seed.map { $0 &+ 3 })
        self.tasteRandom = LessonRandom(seed: seed.map { $0 &+ 4 })
    }

    /// Returns the composed card to seek to when this request still belongs to the feed.
    func stageReturn(_ request: FeedScopedReturn?) -> String? {
        guard isCurrentActivation else { return nil }
        guard let request else {
            pendingReturn = nil
            returnImpression.reset()
            return nil
        }
        guard request.scope == followScope, store.canUsePersonalFollows(in: request.scope),
              !consumedReturnIDs.contains(request.id) else { return nil }
        if pendingReturn != request {
            pendingReturn = request
            returnImpression.reset()
        }
        guard let candidate = item(id: request.itemID), request.matches(candidate), taste.allows(candidate),
              preparation[candidate.id] != .unavailable else { return nil }
        return candidate.id
    }

    // MARK: - Reading

    /// The learner's taste as persisted.
    var taste: FeedTaste { store.feedTaste }

    /// True when a curated fallback stands in for a live source.
    var isShowingFallback: Bool { videoFailure != nil || newsFailure != nil }

    /// One English line explaining a fallback, from the existing copy; nil when live.
    var fallbackNotice: String? {
        if let videoFailure { return VideoFeedCopy.title(videoFailure) }
        return newsFailure?.message
    }

    /// Whether the feed is open (owner decision: from day one — `FeedGate`).
    var isOpen: Bool { FeedGate.isOpen(watchingUnlocked: isWatchingUnlocked) }

    private var isWatchingUnlocked: Bool { store.readiness(for: .watching) == .unlocked }

    /// The card with this id as the feed holds it now (clip window included).
    func item(id: String) -> FeedItem? { items.first { $0.id == id } }

    /// A clip's chosen window (nil until `prepareClip` has run); a Short's whole length.
    func clipWindow(for item: FeedItem) -> ClipWindow? {
        (self.item(id: item.id) ?? item).playWindow
    }

    /// Subtitle lines in the feed language, nil when there are none (yet).
    func subtitleSegments(for item: FeedItem) -> [TranscriptSegment]? { subtitles[item.id] }

    func preparationState(for item: FeedItem) -> FeedPreparation? { preparation[item.id] }

    /// The subtitle line on screen at `time` seconds into the video: the last
    /// line that started, while it lasts plus `Tuning.feedSubtitleHoldSeconds`.
    func subtitle(for item: FeedItem, at time: Double) -> TranscriptSegment? {
        guard let lines = subtitles[item.id], !lines.isEmpty else { return nil }
        let index = TranscriptText.activeIndex(in: lines, at: time)
        guard lines.indices.contains(index) else { return nil }
        let line = lines[index]
        return time <= line.start + max(0, line.duration) + Tuning.feedSubtitleHoldSeconds ? line : nil
    }

    // MARK: - Loading

    /// The first page. A no-op once loaded (use `refresh()` to start over).
    /// With a usable device cache the cached cards show at once (behind the
    /// Today card) and a fresh page is fetched behind them.
    func load(now: Date = Date()) async {
        guard acceptsResults, !hasLoaded, !isLoading else { return }
        store.follows.syncIfDue(language: language.code, now: now)   // FE-22: the account's follows, when due
        if selection.includesLocalPractice { microPacks.refresh(language, now) }
        if selection.isDefault { beginFirstSessionIfNeeded() }
        store.feedAppearedForSignUpPrompt(now: now)   // wave 5: the account ask counts active scrolling only
        beginContext(now: now)   // context signals
        await loadFirstPage(now: now, useCache: true)
    }

    private func loadFirstPage(now: Date, useCache: Bool) async {
        guard acceptsResults, !hasLoaded, !isLoading else { return }
        let generation = playbackGeneration
        if selection.includesLocalPractice { preparePracticeCards(now: now) }
        if useCache && selection.isDefault {
            let cached = store.feedCache.load(language: language, ownerID: cacheOwnerID, now: now)
            if !cached.isEmpty {
                pool = cached
                adoptLexProfiles(cached)
                composePage(now: now)
                if items.contains(where: { $0.kind.isContent }) {
                    hasLoaded = true
                    isShowingCachedPage = true
                    // The fresh page joins the pool behind the cached cards.
                    await fetchPage(now: now)
                    guard acceptsPlayback(generation) else { return }
                    if items.filter({ $0.kind.isContent }).count < Tuning.feedPageSize { composePage(now: now) }
                    isShowingCachedPage = false
                    saveCache(now: now)
                    return
                }
                items = []
                cadence = FeedCadence()
                pool = []
            }
        }
        if firstSession != nil && firstCardBudgetMs > 0 {
            await raceFirstPage(now: now)   // FE-15: Okiri's own cards first if the starter set is slow
        } else {
            await fetchEligiblePages(now: now)
        }
        guard acceptsPlayback(generation) else { return }
        composePage(now: now)
        hasLoaded = true
        isExhausted = selection.isDefault
            ? !items.contains { $0.kind.isContent } : !sourceHasMore && !practiceHasMore
        saveCache(now: now)
    }

    /// Start over: a fresh first page (pull to refresh). Session quota spent stays spent.
    func refresh(now: Date = Date()) async {
        guard acceptsResults, !isLoading else { return }
        pauseVideoPreparation()
        captionMisses.removeAll()
        retryCaptionsOnDisplay.removeAll()
        playbackGeneration = UUID()
        appearedAt = [:]
        awaitingFirstFrame = []
        videoExposureNeedsImpression = []
        failedVideoIDs = []
        items = []
        pool = []
        cadence = FeedCadence()
        chartTokens = [:]
        page = 0
        examinedIDs = []
        sourceHasMore = true
        practiceHasMore = false
        videoFailure = nil
        newsFailure = nil
        // Kept: a refresh the open circuit skips still has the first page's reason (s02).
        preparation = [:]
        preparationRequests = [:]
        subtitles = [:]
        preparedClips = [:]
        pendingPreparedArticle = nil
        readPreparedArticles = [:]
        preparedChecks = [:]
        quickCheckChoices = [:]
        microLessonChoices = [:]
        microLessonTyped = [:]
        recallCheckAnswers = [:]
        sayItResults = [:]
        sayItRevealed = []
        impressions.reset()
        shownItemIDs = []
        returnImpression.reset()
        returnFrame = nil
        exitedCards = []
        requestIds = [:]
        flowState = FeedFlowState()
        tapsOnCard = [:]
        flowWindows = []
        composerMarks = [:]   // FE-11
        slotDecisions = [:]
        decisionIds = [:]
        sessionCardIndex = 0
        scenes.reset()
        currentIndex = 0
        isExhausted = false
        hasLoaded = false
        await loadFirstPage(now: now, useCache: false)
    }

    /// Compose (and fetch, when the pool runs low) the next page once the card
    /// on screen is within `Tuning.feedLoadMoreThreshold` of the end.
    func loadMoreIfNeeded(currentIndex index: Int, now: Date = Date()) async {
        guard isCurrentActivation, !Task.isCancelled else { return }
        let generation = playbackGeneration
        currentIndex = max(0, index)
        guard acceptsResults, hasLoaded, !isLoading, !isExhausted else { return }
        let nearEnd = index >= items.count - Tuning.feedLoadMoreThreshold
        // FE-11: with the per-swipe recompose the tail never runs short while the pool has
        // cards, so the pool is refilled as it runs low (§2.6 step 5), not only at the end.
        guard nearEnd || (recomposesPerSwipe && lastFetchUsedPool) else { return }
        let before = items.count
        let taste = store.feedTaste
        let usable = pool.filter { taste.allows($0) && !taste.hasSeen($0.id) }.count
        // FE-8: a pool page holds ~150 candidates; ask again once fewer than
        // `feedCandidateRefetchBelow` usable ones are left (the direct path: a page).
        let refetchBelow = lastFetchUsedPool ? max(Tuning.feedPageSize, Tuning.feedCandidateRefetchBelow) : Tuning.feedPageSize
        if usable < refetchBelow { await fetchEligiblePages(now: now) }
        guard nearEnd, acceptsPlayback(generation) else { return }
        composePage(now: now)
        if selection.isDefault {
            if items.count == before { isExhausted = true }
        } else {
            isExhausted = !sourceHasMore && !practiceHasMore
        }
        saveCache(now: now)
    }

    /// Bound an automatic sparse scan. The footer can continue on demand when
    /// a source still supplies pages but the selected families are infrequent.
    private func fetchEligiblePages(now: Date) async {
        if selection.isDefault {
            await fetchPage(now: now)
            return
        }
        for _ in 0..<3 {
            guard acceptsResults, sourceHasMore else { break }
            let previous = pool.count
            await fetchPage(now: now)
            if pool.count > previous { break }
        }
    }

    func continueFilteredLoad(now: Date = Date()) async {
        guard acceptsResults, !selection.isDefault, !isLoading, sourceHasMore else { return }
        await fetchEligiblePages(now: now)
        guard acceptsResults else { return }
        composePage(now: now)
        isExhausted = !sourceHasMore && !practiceHasMore
    }

    /// Restore only an item accepted by a current candidate source. The recalled
    /// id is a preference, never permission to display an old cached item.
    func restorePosition(itemID: String, now: Date = Date()) async {
        guard acceptsResults, hasLoaded, !isLoading, self.item(id: itemID) == nil else { return }
        restoringItemID = itemID
        defer { restoringItemID = nil }
        for _ in 0..<3 {
            guard acceptsResults, self.item(id: itemID) == nil else { break }
            guard selection.isDefault || sourceHasMore else { break }
            let before = pool.count
            await fetchPage(now: now)
            guard acceptsResults else { return }
            if pool.count == before { continue }
            composePage(now: now)
        }
    }

    var canContinueFilteredLoad: Bool { !selection.isDefault && sourceHasMore && !isLoading }

    private func fetchPage(now: Date) async {
        guard acceptsResults else { return }
        let generation = playbackGeneration
        let kinds = selection.sourceKinds(allowed: FeedKind.allCases.filter { $0.isContent && !store.feedTaste.isHidden($0) })
        if !selection.isDefault,
           kinds.isEmpty || (selection.stream == .following && followList.isEmpty) {
            sourceHasMore = false
            return
        }
        isLoading = true
        defer { isLoading = false }
        let allowance = max(0, min(Tuning.feedShortsSearchesPerLoad, Tuning.feedShortsSearchSessionCap - shortsSearchesUsed))
        var request = FeedSourceRequest(
            language: language,
            page: page,
            chartTokens: chartTokens,
            shortsSearches: store.feedTaste.isHidden(.short) ? 0 : allowance,
            shortsQueryOffset: shortsQueryOffset,
            kinds: selection.isDefault ? nil : Set(kinds)
        )
        let requestId = store.telemetry.makeId()
        // A filtered feed also holds back what it already examined (and filtered out) recently.
        let recentlyExamined = Array(examinedIDs.suffix(Tuning.feedPoolExcludeMax).reversed())
        let held = recentlyExamined + items.filter { $0.kind.isContent }.map(\.id) + pool.map(\.id)
        request.poolScope = PoolFeedScope(languageCode: language.code, activationID: store.feedActivationID)
        request.poolEligibility = PoolFeedEligibility(taste: store.allFeedTastes[language.code] ?? FeedTaste(), excludedIds: Set(held))
        // FE-8: the shared pool's request (the source asks it first, then falls back).
        if Tuning.feedPoolEnabled {
            var inputs = store.poolFeedInputs(language: language, requestId: requestId, held: held, now: now)
            inputs.follows = followList.wireFollows   // FE-22: the server's follows source and followed outlets
            applyProfile(to: &inputs, now: now)   // FE-17: profile nodes; a stated band for a learner not yet placed
            if let first = firstSession {   // FE-15: the starter set first, at the band the session reads
                inputs.starter = request.page == 0
                if first.band.level.order > inputs.level.order { inputs.level = first.band.level }
            }
            FirstOpen.apply(to: &inputs, seenContent: store.feedTaste.recentlySeen.count)   // wave 5: the first-open mix
            inputs.reverseShare = reverseShare(for: inputs)   // wave 5: this learner's reverse-video share
            applyFollows()
            // FE-9: taste v2's hints (merged nodes with the liked music genres, the bandit's
            // samples, what is blocked), once the topic tree is loaded.
            if tasteTree.count > 0 {
                let hints = tasteRequestHints(now: now, using: &tasteRandom)
                inputs.tasteHints = PoolTasteHints(topics: hints.topics, domainSamples: hints.domainSamples,
                                                   blockedTopics: hints.blockedTopics, blockedCreators: hints.blockedCreators)
            }
            request.pool = PoolFeedRequests.request(inputs)
            // The live Discover RPC is only included in mixed-inventory
            // requests. Keep its source enabled, then admit only selected rows.
            let readsDiscovery = selection.formats.contains(.discovery) || selection.formats.contains(.stories)
            request.pool?.kinds = readsDiscovery
                ? FeedKind.allCases.filter { $0.isContent && !store.feedTaste.isHidden($0) }
                : kinds
            if let restoringItemID { request.pool?.exclude.removeAll { $0 == restoringItemID } }
        }
        let requestedAt = Date()
        let batch = await sources.fetch(request)
        guard acceptsPlayback(generation) else { return }
        let latency = Date().timeIntervalSince(requestedAt)
        page += 1
        chartTokens = batch.chartTokens
        shortsSearchesUsed += batch.shortsSearchesUsed
        shortsQueryOffset += batch.shortsSearchesUsed
        if request.page == 0 || batch.videoFailure != nil { videoFailure = batch.videoFailure }
        if request.page == 0 || batch.newsFailure != nil { newsFailure = batch.newsFailure }
        if request.page == 0, batch.poolFailure != .skipped { firstPagePoolFailure = batch.poolFailure }
        var known = Set(items.map { $0.id })
        known.formUnion(pool.map { $0.id })
        var fresh = batch.items.filter { item in
            item.video.map { !failedVideoIDs.contains($0.videoId) } != false && known.insert(item.id).inserted
        }
        if !selection.isDefault {
            let examined = Set(examinedIDs)
            let novel = fresh.filter { !examined.contains($0.id) }
            examinedIDs.append(contentsOf: novel.map(\.id))
            sourceHasMore = !novel.isEmpty || !batch.chartTokens.isEmpty
            let follows = followList
            fresh = novel.filter { selection.allows($0, follows: follows, tree: tasteTree) }
        }
        pool += fresh
        for item in fresh { requestIds[item.id] = requestId }
        lastFetchUsedPool = batch.pool != nil
        adoptLexProfiles(fresh)
        // FE-15: the domain bandit's population prior from the candidates' band priors.
        let priors = FirstSession.banditPriors(pool, tree: tasteTree)
        if !priors.isEmpty { tasteContext.domainPriors.merge(priors) { _, new in new } }
        recordFeedRequest(requestId: batch.pool?.requestId ?? requestId, batch: batch, latency: latency, now: now)
    }

    /// FE-8: pool cards' lexical profiles into `lexProfiles` when zones are switched on.
    private func adoptLexProfiles(_ cards: [FeedItem]) {
        guard fillsLexProfiles else { return }
        for card in cards { if let lex = card.lex { lexProfiles[card.id] = lex } }
    }

    /// FE-2: `feed_request` for one fetch of the direct path: candidates per source
    /// (live videos are `direct`, curated stand-ins `curated`, live news `news`).
    private func recordFeedRequest(requestId: String, batch: FeedSourceBatch, latency: TimeInterval, now: Date) {
        // FE-8: the pool's own counts and ranker config version.
        if let info = batch.pool {
            emit(TelemetryEvents.feedRequest(
                requestId: requestId, countsBySource: info.countsBySource,
                rankerConfigVersion: info.rankerConfigVersion, latencySeconds: latency, fallback: "pool"), now: now)
            return
        }
        var counts: [String: Int] = [:]
        for item in batch.items {
            let source: String
            switch item.kind {
            case .news: source = batch.newsFailure == nil ? "news" : "curated"
            default: source = batch.videoFailure == nil ? "direct" : "curated"
            }
            counts[source, default: 0] += 1
        }
        emit(TelemetryEvents.feedRequest(
            requestId: requestId, countsBySource: counts,
            rankerConfigVersion: Tuning.telemetryDirectRankerConfigVersion, latencySeconds: latency,
            fallback: batch.videoFailure == nil ? "direct" : "curated"), now: now)
    }

    private func composePage(now: Date) {
        guard isCurrentActivation else { return }
        if readsActiveLearningTarget { applyFollows() }
        mergeMicroPacks(now: now)   // FE-13: pack cards ready on the shelf join the learning pool
        var context = compositionContext(now: now)
        context.declaredInterests = store.declaredFeedInterestSeed(in: followScope)
        lastComposedAt = now
        if readsActiveLearningTarget { context.scoring = scoringInputs(now: now) }
        let inputs = buildComposeInputs(now: now)
        composeInputs = inputs
        compose(context: context, inputs: inputs, maxContent: Tuning.feedPageSize, now: now)
    }

    /// The insert pools and concept targets one compose reads from the store (FE-11: kept
    /// for the per-swipe recomposes until an answer or `feedRecomposeInputsEveryCards` swipes).
    private func buildComposeInputs(now: Date) -> FeedComposeInputs {
        composeInputsStale = false
        swipesSinceInputs = 0
        guard readsActiveLearningTarget else {
            return FeedComposeInputs(quick: [], speak: [], progress: [], scenes: [], conceptTargets: [:])
        }
        // Proving cards first (D6): typed recall checks and Say-it lines for the
        // concepts closest to mastery, then the casual cards the feed always had.
        // FE-21: a language without a concept map gets no concept cards, and one
        // without bundled prompts no speak prompts (packs and media only, §2.15).
        let readiness = language.readiness
        let targets = readiness.offersConceptCards ? store.feedProvingTargets(now: now) : []
        let recall = store.feedRecallChecks(targets: targets, now: now, language: language, rng: &insertRandom)
        // A guest is shown every card kind (owner, 11 December 2026): Say-it and scene cards are composed with or
        // without an account, and the card asks to sign in when its action needs a session (`GuestCardGate`).
        let sayIts = readiness.offersProduction
            ? store.feedSayItCards(targets: targets, now: now, language: language) : []
        // FE-13: graded checks on pack words; FE-15: grouped into graded review cards (a remainder stays single).
        let day = store.vocabularyDay(now)
        var due = store.feedPackWordChecks(now: now, language: language, limit: Tuning.packReviewPoolWords)
        let taste = store.feedTaste   // FE-15: today's pack words, recognised the same day
        due += PackReview.sameDayChecks(gaps: store.gaps, model: store.vocabularyModel, day: day, calendar: store.calendar,
                                        seenPack: { taste.hasSeen($0) }, language: language,
                                        limit: max(0, Tuning.packReviewPoolWords - due.count))
        let packWords = PackReview.split(due, day: day, language: language)
        let quick = recall + packWords.singles
            + (readiness.offersConceptCards
            ? FeedInserts.quickChecks(from: store.gaps, language: language,
                                      limit: Tuning.feedQuickCheckPoolSize, rng: &insertRandom,
                                      lookAlikesFirst: store.lookAlikesFirst)   // wave 5: look-alike words first
            : [])
        let speak = sayIts + (language.has(.speakingPrompts)
            ? FeedInserts.speakPrompts(level: store.learnerLevel, stretch: store.feedTaste.stretch,
                                       language: language, rng: &insertRandom)
            : [])
        let progress = progressCards(now: now)
        // Talk and Text scenes on the same proving targets (pass 3).
        let sceneCards = store.feedSceneCards(targets: targets, now: now, language: language)
        let conceptTargets = readiness.offersConceptCards ? store.feedConceptTargets(now: now) : [:]
        return FeedComposeInputs(quick: quick, speak: speak, progress: progress, scenes: sceneCards,
                                 conceptTargets: conceptTargets, reviews: packWords.cards, dayKey: store.dayKey(now))
    }

    /// FE-11: one composition from the pool with the given insert pools, appended to `items`.
    private func compose(context: FeedRankContext, inputs: FeedComposeInputs, maxContent: Int, now: Date,
                         afterContent: Bool = false) {
        var context = context
        let remote = remoteConfig()   // FE-19: the kill switches and store mode
        let inputs = RemoteKillSwitches.inputs(inputs, config: remote)
        let follows = followList
        let eligible: (FeedItem) -> Bool = { self.selection.allows($0, follows: follows, tree: self.tasteTree) }
        var plan = slotPlan(now: now, targets: inputs.conceptTargets)
        // Context signals: this learner's habits here, the connection, the sitting's length.
        contextTilt = readsActiveLearningTarget ? currentContextTilt(now: now) : .neutral
        plan.mix = contextTilt.apply(to: plan.mix)
        context.kindBias = contextTilt.kindBias
        plan.zonesFromScorer = zoneEstimator == nil && !lexProfiles.isEmpty   // FE-11: one coverage pass
        if readsActiveLearningTarget, let first = firstSession {   // FE-15: the scripted first session
            if first.isScripted { context.scriptRank = FirstSession.scriptOrder(pool, tree: tasteTree) }
            plan.firstLearningAfter = Tuning.firstSessionPackAfterCard
        }
        // Task #35: official Okiri cards only within their share of the recent feed.
        let available = pool.filter { preparation[$0.id] != .unavailable && eligible($0) }
        let candidates = RemoteKillSwitches.candidates(OfficialShare.candidates(available, shown: items, follows: follows), config: remote)
        let microLessons = (firstOpenLearningCards() + inputs.reviews).filter(eligible)
        if !selection.isDefault && selection.includesLocalPractice && candidates.isEmpty && !sourceHasMore {
            composePracticeOnly(inputs: inputs, lessons: microLessons, plan: plan, eligible: eligible)
            return
        }
        // Store phase B, the bundled starter set: the pool failed and nothing stood in (a guest has no direct
        // path), so Today and Okiri's own practice cards are the page instead of Today alone.
        if selection.isDefault && firstPagePoolFailure != nil && candidates.isEmpty
            && !items.contains(where: { $0.kind.isContent }) {
            if !cadence.todayPlaced, let todayCard {
                items.append(todayCard)
                cadence.todayPlaced = true
            }
            composePracticeOnly(inputs: inputs, lessons: microLessons, plan: plan, eligible: eligible)
            return
        }
        // Wave 5: reverse videos within this learner's share (none outside the active target).
        let reverseShare = readsActiveLearningTarget ? RemoteKillSwitches.reverseShare(composeReverseShare, config: remote) : 0
        let offered = ReverseMix.candidates(candidates, shown: items, share: reverseShare)
        let today = selection.isDefault ? todayCard : nil
        let scriptCard = selection.isDefault ? scriptTeachingCard() : nil   // s05: the script lesson rides the ordinary composer
        let tree = tasteTree
        let quick = inputs.quick.filter(eligible), speak = inputs.speak.filter(eligible)
        let progress = inputs.progress.filter(eligible), scenes = inputs.scenes.filter(eligible)
        func rankedPage(using ranker: inout FeedRanker, candidates: [FeedItem], shown: [FeedItem],
                        cadence: FeedCadence, limit: Int, afterContent: Bool) -> FeedComposition {
            ranker.compose(candidates: candidates, quickChecks: quick, speakPrompts: speak,
                           context: context, cadence: cadence, maxContent: limit, excluding: Set(shown.map(\.id)),
                           today: today, microLessons: microLessons, progress: progress, scenes: scenes,
                           plan: plan, follows: FollowShare(list: follows, tree: tree, feed: shown),
                           scriptTeaching: scriptCard, afterContent: afterContent)
        }
        // A queued return may lead this tail if the ordinary composer can place it.
        // Merely planning it leaves the queue intact for the impression owner.
        var returned: FeedComposition?
        if maxContent > 0, readsActiveLearningTarget, let request = pendingReturn,
           request.scope == followScope,
           let candidate = offered.first(where: request.matches) {
            var attempt = ranker
            let trial = rankedPage(using: &attempt, candidates: [candidate], shown: items,
                                   cadence: cadence, limit: 1, afterContent: afterContent)
            if trial.items.contains(where: { $0.id == request.itemID }) {
                ranker = attempt
                returned = trial
            }
        }
        // "Show again later" (engine phase B): a post asked for long enough ago leads a tail the
        // same way, once the feed has shown something else first. Its request is answered by the
        // view when the post is seen (`FeedView.acknowledgeShowAgain`).
        if returned == nil, maxContent > 0, readsActiveLearningTarget,
           let candidate = showAgainCandidate(offered: offered, eligible: eligible, now: now) {
            var attempt = ranker
            let trial = rankedPage(using: &attempt, candidates: [candidate], shown: items,
                                   cadence: cadence, limit: 1, afterContent: afterContent)
            if trial.items.contains(where: { $0.id == candidate.id }) {
                ranker = attempt
                returned = trial
            }
        }
        let prefix = returned?.items ?? []
        let composition = rankedPage(using: &ranker, candidates: offered, shown: items + prefix,
                                     cadence: returned?.cadence ?? cadence, limit: maxContent - (returned == nil ? 0 : 1),
                                     afterContent: returned == nil && afterContent)
        let composed = ReverseMix.topUp(prefix + composition.items, pool: available, shown: items, share: reverseShare)   // and the bridge
        items += composed
        cadence = composition.cadence
        composerMarks.merge(returned?.marks ?? [:]) { _, new in new }
        composerMarks.merge(composition.marks) { _, new in new }
        slotDecisions.merge(returned?.decisions ?? [:]) { _, new in new }
        slotDecisions.merge(composition.decisions) { _, new in new }
        let used = Set(composed.map { $0.id })
        pool.removeAll { used.contains($0.id) }
        microPool.removeAll { used.contains($0.id) }
    }

    /// The post of the oldest "Show again later" request that is due and can be shown now:
    /// from the pool when the pool sent it again, else from the request's own copy. Nothing
    /// while the feed has shown no content yet (a session never opens on it), for a post
    /// already in this feed, or for one the learner's selection or taste no longer allows.
    private func showAgainCandidate(offered: [FeedItem], eligible: (FeedItem) -> Bool, now: Date) -> FeedItem? {
        guard let scope, isCurrentActivation, items.contains(where: { $0.kind.isContent }) else { return nil }
        // The requests are where the view wrote them: the store's own defaults domain.
        for request in scope.showAgainRequests(defaults: store.feedCache.defaults ?? .standard) where request.isDue(now: now) {
            guard !items.contains(where: { $0.id == request.itemID }) else { continue }
            let pooled = offered.first { $0.id == request.itemID && (request.window == nil || $0.playWindow == request.window) }
            guard let candidate = pooled ?? request.card?.item, candidate.id == request.itemID,
                  eligible(candidate), taste.allows(candidate), preparation[candidate.id] != .unavailable else { continue }
            return candidate
        }
        return nil
    }

    /// A learner who explicitly chooses practice can scroll practice without
    /// having to watch intervening videos. Keep the usual learning planner.
    private func composePracticeOnly(inputs: FeedComposeInputs, lessons: [FeedItem], plan: FeedSlotPlan,
                                     eligible: (FeedItem) -> Bool) {
        var seen = Set(items.map(\.id))
        let taste = store.feedTaste
        var offered = (inputs.quick + lessons + inputs.speak + inputs.scenes).compactMap { item
            -> (FeedItem, LearningCardCandidate)? in
            guard eligible(item), taste.allows(item), seen.insert(item.id).inserted,
                  let candidate = LearningCardCandidate.from(item) else { return nil }
            return (item, candidate)
        }
        for _ in 0..<Tuning.feedPageSize {
            let fresh = offered.indices.filter { !taste.hasSeen(offered[$0].0.id) }
            let indices = fresh.isEmpty ? Array(offered.indices) : fresh
            guard let next = LearningSlotPlanner.pick(indices.map { offered[$0].1 }, targets: plan.targets,
                                                       session: cadence.planner, profile: plan.profile) else { break }
            let (item, candidate) = offered.remove(at: indices[next])
            items.append(item)
            cadence.planner.shown(candidate)
            cadence.learningCards += 1
            cadence.insertCards += 1
        }
        practiceHasMore = offered.contains { LearningSlotPlanner.isEligible($0.1, targets: plan.targets) }
    }

    private var readsActiveLearningTarget: Bool {
        isCurrentActivation && store.currentTargetLanguage.code == language.code
    }

    private func compositionContext(now: Date) -> FeedRankContext {
        FeedRankContext(level: comprehensionLevel, taste: comprehensionTaste, now: now,
                        watchingUnlocked: readsActiveLearningTarget && isWatchingUnlocked, language: language)
    }

    // MARK: - FE-10: what the scorer reads

    /// FE-10: the value model's inputs for one compose: FE-9's taste snapshot, FE-6's
    /// vocabulary snapshot and comprehension context (the same ones the zone estimate
    /// reads), the pool cards' lexical profiles, and the coefficients.
    func scoringInputs(now: Date) -> FeedScoringInputs {
        let basis = comprehensionBasis(now: now)
        composeBasis = basis
        comprehensionCache = FeedComprehensionCache()   // FE-11: a new basis, a new cache
        return FeedScoringInputs(taste: tasteSnapshot(now: now), tree: tasteTree, vocabulary: basis.snapshot,
                                 comprehension: basis.context, profiles: lexProfiles, config: rankerConfig,
                                 flowSuccess: flowState.successes + flowState.failures >= max(1, Tuning.feedFlowMinOutcomes)
                                    ? flowState.sessionSuccessRate : nil)
    }

    private var comprehensionScope: ComprehensionScope {
        ComprehensionScope(target: language.code, activation: store.feedActivationID)
    }

    private var currentComprehensionBasis: ComprehensionBasis? {
        guard let composeBasis, composeBasis.scope == comprehensionScope else { return nil }
        return composeBasis
    }

    private var isActiveComprehensionTarget: Bool { store.currentTargetLanguage.code == language.code }

    private var parkedComprehensionLevel: CEFRLevel? {
        guard let record = store.parkedLanguageRecord(language.code), record.hasCompletedAssessment else { return nil }
        return record.latchedLevel.flatMap(CEFRLevel.init(rawValue:)) ?? CEFRLevel(rawValue: record.assessedLevel)
    }

    private var comprehensionLevel: CEFRLevel {
        isActiveComprehensionTarget ? store.learnerLevel : (parkedComprehensionLevel ?? .A1)
    }

    private var comprehensionTaste: FeedTaste {
        isActiveComprehensionTarget ? store.feedTaste : FeedTaste()
    }

    /// Read personal vocabulary and tolerance from the active target. For a parked or
    /// unopened target, start with its level prior and default support.
    private func comprehensionBasis(now: Date) -> ComprehensionBasis {
        let scope = comprehensionScope
        if isActiveComprehensionTarget {
            return ComprehensionBasis(scope: scope, snapshot: store.vocabularySnapshot(now: now),
                                      context: store.comprehensionContext(tolerance: store.feedTaste.difficultyTolerance))
        }
        let level = parkedComprehensionLevel
        return ComprehensionBasis(scope: scope,
                                  snapshot: VocabularySnapshot.prior(config: language, level: level, day: store.vocabularyDay(now)),
                                  context: Comprehensibility.context(config: language, level: level))
    }

    /// FE-10: the comprehension zone the flow controller sees for a card (for measurement).
    func flowZone(for item: FeedItem) -> FeedSlotZone? { zones.zone(for: item) }

    /// The vocabulary and support actually used by the current composition.
    var composedComprehension: (vocabulary: VocabularySnapshot, context: ComprehensionContext)? {
        currentComprehensionBasis.map { ($0.snapshot, $0.context) }
    }

    // MARK: - FE-12: the slot plan, flow and comprehension checks

    /// The zone estimate in use: an injected one, else FE-6's coverage estimate for
    /// items with a lexical profile (one snapshot per call), else the level stub.
    private var zones: any FeedZoneEstimating {
        if let zoneEstimator { return zoneEstimator }
        let fallback = FeedLevelZoneEstimator(level: comprehensionLevel)
        guard !lexProfiles.isEmpty else { return fallback }
        let basis = currentComprehensionBasis ?? comprehensionBasis(now: lastComposedAt ?? Date())
        return FeedValueZoneEstimator(snapshot: basis.snapshot, context: basis.context, language: language,
                                      profiles: lexProfiles, fallback: fallback)
    }

    /// The context for this moment: the app's signals, with the clock's hour when
    /// none was given, and "Stretch me" read as a push.
    private func context(at now: Date) -> FeedContextSignals {
        var signals = contextSignals
        if signals.hour == nil { signals.hour = store.calendar.component(.hour, from: now) }
        if signals.push == 0 && store.feedTaste.stretch { signals.push = 1 }
        return signals
    }

    /// What the composer needs from FE-12 for one page.
    private func slotPlan(now: Date, targets cached: [String: ConceptTarget]? = nil) -> FeedSlotPlan {
        guard readsActiveLearningTarget else {
            return FeedSlotPlan.make(level: .A1, flow: flowState, context: FeedContextSignals(),
                                     zones: FeedLevelZoneEstimator(level: .A1), targets: [:],
                                     profile: LearningPlannerProfile(level: .A1))
        }
        let level = store.learnerLevel
        let targets = cached ?? (language.readiness.offersConceptCards ? store.feedConceptTargets(now: now) : [:])
        // FE-13: the core-word term reads FE-6's snapshot of this compose (unproven share of a pack's lemmas).
        let snapshot = currentComprehensionBasis?.snapshot
        return FeedSlotPlan.make(level: level, flow: flowState, context: context(at: now), zones: zones,
                                 targets: targets,
                                 profile: LearningPlannerProfile(level: level, goalTopics: profileGoalTopics(now: now),   // FE-17
                                                                 unprovenShare: snapshot.map { s in { @Sendable ids in s.unprovenShare(of: ids) } }))
    }

    /// FE-13: pack cards on the shelf that this feed has not shown, placed or seen, and whose
    /// words are not all proven, join the micro-lesson pool the planner picks from.
    private func mergeMicroPacks(now: Date) {
        guard readsActiveLearningTarget, selection.includesLocalPractice else { return }
        let cards = microPacks.cards(language.code)
        guard !cards.isEmpty else { return }
        let snapshot = store.vocabularySnapshot(now: now)
        let taste = store.feedTaste
        for card in cards where !taste.hasSeen(card.id) && !items.contains(where: { $0.id == card.id })
            && !microPool.contains(where: { $0.id == card.id })
            && !MicroPackFlow.isAllProven(card.lex?.lemmaIds ?? [], snapshot: snapshot) {
            microPool.append(card)
        }
    }

    /// Book a flow outcome; an ease-off reorders the unlocked tail at once, and a
    /// cruising learner gets a stretch card slipped into it. `onScreen` is the card
    /// on screen once the event is over; it and the `Tuning.feedFlowLockedAhead`
    /// cards after it never move.
    private func recordFlow(_ outcome: FeedFlowOutcome, onScreen: Int?) {
        guard isCurrentActivation else { return }
        let easing = flowState.record(outcome)
        let start = max(lastShownIndex + 1, max(onScreen ?? currentIndex, currentIndex) + 1 + max(0, Tuning.feedFlowLockedAhead))
        guard start < items.count else { return }
        let before = items.map(\.id)
        let zones = self.zones
        let stretchAvailable = items[start...].contains { $0.kind.isContent && zones.zone(for: $0) == .stretch }
        if easing || flowState.isStruggling {
            easeWindow(from: start, zones: zones)
            flowWindows.append(FeedFlowWindow(bias: .ease, range: start..<min(items.count, start + Tuning.feedFlowEaseCards),
                                              stretchAvailable: stretchAvailable))
        } else if flowState.isCruising {
            items = FeedFlow.slipStretch(items, start: start, count: Tuning.feedFlowCruiseStretchWithin, zones: zones)
            flowWindows.append(FeedFlowWindow(bias: .stretch,
                                              range: start..<min(items.count, start + Tuning.feedFlowCruiseStretchWithin),
                                              stretchAvailable: stretchAvailable))
        }
        if items.map(\.id) != before { resyncCadenceTail() }
    }

    /// Ease the window from `start` off: swap what is above comfort for later comfort
    /// cards; what still cannot be swapped (no comfort card later in the composed
    /// tail) goes back to the pool, so the next page — composed eased — fills in.
    private func easeWindow(from start: Int, zones: any FeedZoneEstimating) {
        func aboveComfort(_ item: FeedItem) -> Bool {
            guard item.kind.isContent else { return false }
            let zone = zones.zone(for: item)
            return zone == .stretch || zone == .hard
        }
        var removed = false
        for _ in 0..<(Tuning.feedFlowEaseCards * 3) {
            items = FeedFlow.easeTail(items, start: start, count: Tuning.feedFlowEaseCards, zones: zones)
            let end = min(items.count, start + Tuning.feedFlowEaseCards)
            guard start < end, let p = (start..<end).first(where: { aboveComfort(items[$0]) }) else { break }
            let card = items.remove(at: p)
            if !pool.contains(where: { $0.id == card.id }) { pool.append(card) }
            removed = true
        }
        if removed { repairTail(from: start) }
    }

    /// After cards left the upcoming feed: creator spacing and the insert rules hold
    /// again from `start` (cards that cannot be placed go back to the pool), and the
    /// composer's counters follow the feed.
    private func repairTail(from start: Int) {
        let start = max(start, lastShownIndex + 1)
        let spaced = FeedFlow.repairSpacing(items, from: start)
        items = spaced.kept
        for card in spaced.removed where !pool.contains(where: { $0.id == card.id }) { pool.append(card) }
        let repaired = FeedFlow.repairInserts(items, lockedThrough: start - 1)
        items = repaired.kept
        for card in repaired.dropped where card.kind == .microLesson && card.scriptTeaching == nil && !FeedFlow.isComprehensionCheck(card)
            && !microPool.contains(where: { $0.id == card.id }) {
            microPool.append(card)
        }
        recountCadence()
    }

    /// The composer's memory of the last content cards follows the feed as it now stands.
    private func resyncCadenceTail() {
        let keep = max(Tuning.feedCreatorSpacing, Tuning.feedMaxKindRun)
        let tail = items.filter { $0.kind.isContent }.suffix(keep)
        cadence.recentCreators = tail.map { $0.source.creatorKey }
        cadence.recentKinds = tail.map { $0.kind }
        // FE-10: the diversity window follows the feed too.
        cadence.recentTopics = items.filter { $0.kind.isContent }.suffix(max(1, Tuning.feedValueDomainWindowCards)).map(\.topic)
        resyncComposerMemory()   // FE-11
    }

    /// Recount the composer's counters from the feed (after cards left it).
    private func recountCadence() {
        cadence.contentCards = items.filter { $0.kind.isContent }.count
        cadence.insertCards = items.filter(FeedFlow.isInsert).count
        cadence.learningCards = items.filter(FeedFlow.isLearning).count
        cadence.videosSinceScriptTeaching = items.reversed().prefix { $0.scriptTeaching == nil }
            .filter { $0.kind.isVideo && $0.video != nil }.count
        let zones = self.zones
        cadence.stretchCards = items.filter { $0.kind.isContent && zones.zone(for: $0) == .stretch }.count
        resyncCadenceTail()
    }

    /// The flow outcome of a content card leaving the screen, and possibly its
    /// comprehension check as the next card.
    private func contentLeft(_ item: FeedItem, signal: FeedSignal?, watchedSeconds: Double?, now: Date) {
        let index = items.firstIndex { $0.id == item.id }
        let zone = zones.zone(for: item)
        let fastSkip = signal == .skippedFast
        let watched: Double? = item.kind.isVideo ? watchedSeconds.map { item.watchedFraction(seconds: $0) } : nil
        let hard = (tapsOnCard[item.id] ?? 0) >= Tuning.feedFlowHardWordTaps || saidTooHard.remove(item.id) != nil
        let outcome = FeedFlowOutcome.content(zone: zone, fastSkip: fastSkip, hard: hard, watchedFraction: watched)
        // The check (if any) goes in first, as the very next card; the flow then
        // adjusts the tail after it.
        var after = flowState
        after.record(outcome)
        let checked = offerComprehensionCheck(after: item, at: index, zone: zone, fastSkip: fastSkip,
                                              watched: watched, state: after, now: now)
        recordFlow(outcome, onScreen: index.map { $0 + 1 })
        if checked { flowState.checkShown() }
    }

    /// The card after a watched clip or a read article is sometimes that item's
    /// comprehension check (rare, never after a fast skip or a hard moment,
    /// favouring stretch items). Returns whether one was placed.
    private func offerComprehensionCheck(after item: FeedItem, at index: Int?, zone: FeedSlotZone?, fastSkip: Bool,
                                         watched: Double?, state: FeedFlowState, now: Date) -> Bool {
        guard readsActiveLearningTarget else { return false }
        let roll = Double.random(in: 0..<1, using: &flowRandom)
        guard FeedFlow.shouldOfferCheck(zone: zone, fastSkip: fastSkip, watchedFraction: watched,
                                        state: state, roll: roll) else { return false }
        let prepared = preparedCheck(after: item, watched: watched, now: now)
        guard let check = prepared?.card ?? comprehensionChecks.check(item, store.learnerLevel),
              selection.allows(check, follows: followList, tree: tasteTree),
              FeedFlow.isLearning(check), !store.feedTaste.isHidden(check.kind),
              !items.contains(where: { $0.id == check.id }) else { return false }
        let position = max((index ?? currentIndex) + 1, currentIndex + 1)
        // Never two learning cards in a row: no check when an insert comes next.
        guard position > lastShownIndex, position <= items.count,
              position == items.count || items[position].kind.isContent else { return false }
        items.insert(check, at: position)
        if let prepared { preparedChecks[check.id] = prepared.choice }
        // The check counts toward the learning share: it takes the place of the next
        // learning card in the unlocked tail (a micro lesson goes back to the pool).
        let unlocked = position + 1 + max(0, Tuning.feedFlowLockedAhead)
        if let next = items.indices.first(where: {
            $0 >= unlocked && FeedFlow.isLearning(items[$0]) && items[$0].scriptTeaching == nil
        }) {
            let replaced = items.remove(at: next)
            if replaced.kind == .microLesson && !FeedFlow.isComprehensionCheck(replaced)
                && !microPool.contains(where: { $0.id == replaced.id }) {
                microPool.append(replaced)
            }
        }
        recountCadence()
        return true
    }

    /// A learning card left the screen: answered or scrolled past (the dose).
    private func learningLeft(_ item: FeedItem, now: Date) {
        guard FeedFlow.isLearning(item), isAnswerable(item) else { return }
        flowState.record(hasAnswer(item) ? .learningAnswered : .learningSkipped)
        // FE-9: how this learner takes to each kind of learning card (format taste).
        record(hasAnswer(item) ? .learningCardAnswered(kind: item.kind) : .learningCardSkipped(kind: item.kind),
               for: item, now: now)
    }

    // MARK: - Practice cards (Today, micro lessons, progress)

    /// Build the Today card and the micro lessons once per load, and set the
    /// level baseline the first time the feed sees the learner.
    private func preparePracticeCards(now: Date) {
        guard readsActiveLearningTarget else { return }
        let snapshot = store.feedPracticeSnapshot(now: now)
        // Native kit (session F3): Home shows "next practice" in My learning and the account menu instead.
        todayCard = pinsTodayCard ? FeedPractice.todayItem(snapshot, language: language) : nil
        if store.feedTaste.levelBaseline == nil {
            var taste = store.feedTaste
            taste.levelBaseline = snapshot.level
            store.feedTaste = taste
            persist()
        }
        // FE-21: no concept map in this language → no micro lessons (§2.15).
        guard language.readiness.offersConceptCards else {
            microPool = []
            return
        }
        let targets = store.feedProvingTargets(now: now)
        let tags = Dictionary(targets.map { ($0.conceptId, $0.tag) }, uniquingKeysWith: { a, _ in a })
        // FE-12: the engine leads along the concept map — after the proving targets,
        // the level-implied unknowns (not met yet, at or below the level) are taught.
        let proving = targets.map { $0.conceptId }
        let frontier = ConceptTargets.frontier(store.feedConceptTargets(now: now), limit: Tuning.feedMicroLessonPoolSize)
            .filter { !proving.contains($0) }
        let lessons = store.feedMicroLessons(limit: Tuning.feedMicroLessonPoolSize, now: now,
                                             proving: proving + frontier, rng: &microRandom)
        microPool = lessons.map { lesson in
            var item = FeedPractice.microItem(lesson, level: store.concept(lesson.conceptId)?.cefrLevel,
                                              dayKey: snapshot.dayKey, language: language)
            if let tag = tags[lesson.conceptId] {
                item.proving = tag
                let refresher = targets.contains { $0.conceptId == lesson.conceptId && $0.isRefresher }
                item.why = (refresher ? FeedReason.refresher : .proving).line(language: language, kind: .microLesson)
            }
            return item
        }
    }

    /// Progress cards worth showing now (seen ones are dropped by the ranker).
    private func progressCards(now: Date) -> [FeedItem] {
        guard !store.feedTaste.isHidden(.progress) else { return [] }
        let snapshot = store.feedPracticeSnapshot(now: now)
        return FeedPractice.progressItems(snapshot, levelBaseline: store.feedTaste.levelBaseline, language: language)
    }

    /// The Today card on screen, as built for this load.
    var today: FeedToday? { todayCard?.today }

    // MARK: - Device cache

    /// Keep the content cards from the one on screen onward for the next launch.
    private func saveCache(now: Date) {
        guard acceptsResults, selection.isDefault else { return }
        if preparedClips.isEmpty {
            store.feedCache.save(items, from: currentIndex, language: language, ownerID: cacheOwnerID, now: now)
            return
        }
        let cacheable = items.map { item in
            guard preparedClips[item.id] != nil else { return item }
            var original = item
            original.video?.clipStart = nil
            original.video?.clipEnd = nil
            original.video?.hasPreparedWindow = false
            return original
        }
        store.feedCache.save(cacheable, from: currentIndex, language: language, ownerID: cacheOwnerID, now: now)
    }

    /// Save the cache now (the view calls this when the app leaves the foreground).
    func persistCache(now: Date = Date()) {
        guard hasLoaded else { return }
        saveCache(now: now)
    }

    // MARK: - Clips and subtitles

    /// A window, a reverse video or an alternate-language clip must not play behind an unavailable notice.
    func canMountPlayer(for item: FeedItem) -> Bool {
        guard let video = item.video, preparation[item.id] != .unavailable else { return false }
        if ReverseVideo.isReverse(item) && !allowsReverseVideos { return false }
        if video.hasPreparedWindow || preparedClips[item.id] != nil {
            guard let choice = preparedClips[item.id], readsActiveLearningTarget, !remoteConfig().storeMode,
                  preparedClipMatches(choice, item: item),
                  adaptiveMaterial.isCurrent(choice, scope: adaptiveScope, now: Date()) else { return false }
        }
        if video.requiresTargetTranscript || ReverseVideo.isReverse(item) {
            return preparation[item.id] == .ready && subtitles[item.id]?.isEmpty == false
        }
        return true
    }

    /// Where the post's timed captions stand. A post without them plays in Okiri's player all the same and says so
    /// (`FeedCaptionState`); it is never handed YouTube's controls or the store layout as a fallback.
    func captionState(for item: FeedItem) -> FeedCaptionState {
        FeedCaptionState.resolve(preparation: preparation[item.id],
                                 hasLines: !captionMisses.contains(item.id) && subtitles[item.id]?.isEmpty == false)
    }

    /// Keep requests alive across a swipe while their video remains near the screen. Loading a new
    /// feed page runs independently. Cancel and invalidate only requests that have left this window.
    func prepareVisibleVideos(currentIndex index: Int) {
        guard !offline, acceptsResults else { return }
        let generation = playbackGeneration
        let targets = FeedPlayerPoolPlan.preparationTargets(in: items, currentIndex: index, missing: captionMisses)
        let wanted = Set(targets.map(\.id))
        for id in preparationTasks.keys where !wanted.contains(id) {
            preparationTasks.removeValue(forKey: id)?.cancel()
            preparationRequests[id] = nil
            if preparation[id] == .loading { preparation[id] = nil }
        }
        for item in targets {
            guard preparationTasks[item.id] == nil else { continue }
            let visible = items.indices.contains(index) && item.id == items[index].id
            if visible, retryCaptionsOnDisplay.remove(item.id) != nil { preparation[item.id] = nil }
            guard preparation[item.id] == nil else { continue }
            preparationTasks[item.id] = Task { [weak self] in
                guard let self, self.acceptsPlayback(generation) else { return }
                await self.prepareClip(for: item, generation: generation, prefetch: !visible)
                if self.acceptsPlayback(generation) { self.preparationTasks[item.id] = nil }
            }
        }
    }

    /// Only replace confirmed misses when a later video already has usable captions. Keep the current
    /// post, history, explicit selections and saved returns stable. This is not a playback failure.
    func preferCaptionedVideos(after id: String) {
        guard acceptsResults, selection.isDefault, !captionMisses.isEmpty, pendingReturn == nil,
              restoringItemID == nil, let index = items.firstIndex(where: { $0.id == id }) else { return }
        let config = remoteConfig()
        guard !config.storeMode, config.isOn(.captionsOverlay) else { return }
        let start = max(index, lastShownIndex) + 1
        guard start < items.count,
              let end = items[start...].lastIndex(where: { captionState(for: $0) == .ready }) else { return }
        let skipped = Set(items[start..<end].map(\.id)).intersection(captionMisses)
        guard !skipped.isEmpty else { return }
        items.removeAll { skipped.contains($0.id) }
        pool.removeAll { skipped.contains($0.id) }
        repairTail(from: start)
    }

    /// Await the same preparation window for callers that need all results before continuing.
    func prepareAhead(currentIndex index: Int) async {
        guard !offline, acceptsResults else { return }
        prepareVisibleVideos(currentIndex: index)
        let tasks = Array(preparationTasks.values)
        for task in tasks { await task.value }
    }

    /// Fetch the transcript of a video card (once), keep its feed-language lines
    /// as subtitles, and choose a clip's window with `ClipFinder`. A video that
    /// may only play with target-language captions is dropped when they are not
    /// there; any other clip falls back to `ClipFinder.fallbackWindow`.
    func prepareClip(for item: FeedItem, generation: UUID? = nil, now: Date? = nil, prefetch: Bool = false) async {
        // Prefetch is pinned to cards still held by this generation. Direct callers
        // may also prepare a standalone item (for example a caption preview).
        let needsMembership = generation != nil || self.item(id: item.id) != nil
        let generation = generation ?? playbackGeneration
        guard !offline, acceptsPlayback(generation), let video = item.video,
              !needsMembership || self.item(id: item.id)?.video?.videoId == video.videoId,
              preparation[item.id] == nil else { return }
        let id = item.id
        let request = UUID()
        preparationRequests[id] = request
        preparation[id] = .loading
        defer {
            if preparationRequests[id] == request {
                preparationRequests[id] = nil
                if preparation[id] == .loading { preparation[id] = nil }
            }
        }
        // FE-19 store mode: a third-party YouTube video plays with YouTube's captions only (no Okiri caption fetch).
        switch StoreModeClipPlan.plan(for: item, config: remoteConfig()) {
        case .fetchCaptions: break
        case .drop: drop(id); return
        case .youTubeCaptionsOnly:
            if !video.isShort && video.clipWindow == nil && self.item(id: id)?.video?.clipWindow == nil {
                setWindow(ClipFinder.fallbackWindow(durationSeconds: video.durationSeconds), for: id)
            }
            preparation[id] = .ready
            return
        }
        // Wave 5: a reverse card plays only with its checked AI subtitles in the feed language (never native lines).
        if ReverseVideo.isReverse(item) {
            guard allowsReverseVideos else { drop(id); return }
            let lines = await sources.reverseSubtitles(video.videoId, language.code, ReverseVideo.variant(for: store.learnerLevel))
            guard !offline, acceptsPlayback(generation), preparationRequests[id] == request,
                  !needsMembership || self.item(id: id)?.video?.videoId == video.videoId else { return }
            guard allowsReverseVideos, !lines.isEmpty,
                  lines.allSatisfy({ ReverseSubtitles.usable($0, lang: language.code, durationSeconds: video.durationSeconds) })
            else { drop(id); return }
            subtitles[id] = lines
            preparation[id] = .ready
            return
        }
        let result = await sources.captions(video.videoId, language)   // wave 5: captions in the feed's target language
        guard !offline, acceptsPlayback(generation), preparationRequests[id] == request,
              !needsMembership || self.item(id: id)?.video?.videoId == video.videoId else { return }
        switch result {
        case .segments(let received, let lineLanguage, _):
            let segments = received.filter {
                $0.start.isFinite && $0.start >= 0 && $0.duration.isFinite && $0.duration >= 0
                    && !$0.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    && language.accepts($0.language)
            }.sorted { $0.start < $1.start }
            let inTarget = language.accepts(lineLanguage) && !segments.isEmpty
            // FE-8 (D4): a pool clip keeps the server's window; subtitles are still fetched.
            if !video.isShort && video.clipWindow == nil && self.item(id: id)?.video?.clipWindow == nil {
                let at = now ?? Date()
                if inTarget, item.source.platform == .youtube, readsActiveLearningTarget, !remoteConfig().storeMode,
                   pendingReturn?.itemID != id, !isSaved(item),
                   self.item(id: id) != nil,
                   let choice = adaptiveMaterial.clip(source: .video(video.videoId), segments: segments,
                                                      duration: video.durationSeconds, scope: adaptiveScope,
                                                      needs: adaptiveNeeds(now: at), now: at),
                   case .clip(let window) = choice.rendition.content {
                    preparedClips[id] = choice
                    setWindow(window, for: id, prepared: true)
                } else {
                    setWindow(ClipFinder.bestWindow(segments: segments, durationSeconds: video.durationSeconds), for: id)
                }
            }
            // A valid full transcript remains useful even if none of its lines are in this excerpt.
            // Check the final window after both server-provided and locally chosen starts are known.
            let window = self.item(id: id)?.playWindow ?? item.playWindow
            let hasVisibleLine = inTarget && segments.contains { line in
                guard let window, window.duration > 0 else { return true }
                // Some providers supply a timestamp only. The subtitle hold still shows that cue.
                return line.start < window.end && (line.start >= window.start || line.start + line.duration > window.start)
            }
            if video.requiresTargetTranscript && !hasVisibleLine {
                drop(id)
                return
            }
            if inTarget { subtitles[id] = segments }
            if !hasVisibleLine { captionMisses.insert(id) }
        case .noCaptions, .unavailable:
            if case .noCaptions = result { captionMisses.insert(id) }
            if case .unavailable(let failure) = result, failure.isRetryable,
               prefetch, !video.requiresTargetTranscript {
                retryCaptionsOnDisplay.insert(id)
            }
            if video.requiresTargetTranscript {
                drop(id)
                return
            }
            if !video.isShort && video.clipWindow == nil && self.item(id: id)?.video?.clipWindow == nil {
                setWindow(ClipFinder.fallbackWindow(durationSeconds: video.durationSeconds), for: id)
            }
        }
        preparation[id] = .ready
    }

    private var adaptiveScope: AdaptiveMaterialScope {
        AdaptiveMaterialScope(target: language.code, native: store.currentLanguagePair.native.code,
                              level: store.learnerLevel, region: Locale.current.region?.identifier.uppercased())
    }

    private func adaptiveNeeds(now: Date) -> Set<String> {
        Set(store.feedConceptTargets(now: now).values.filter { !$0.isLevelImplied && $0.gapWeight >= Tuning.adaptiveMaterialNeedMinGapWeight }.map(\.conceptId))
    }

    /// Opens a prepared rendition of this admitted article, preserving its credit and outer identity.
    func prepareArticle(for item: FeedItem, now: Date = Date()) -> NewsArticle? {
        pendingPreparedArticle = nil
        readPreparedArticles[item.id] = nil
        guard readsActiveLearningTarget, self.item(id: item.id) == item, item.kind == .news,
              let article = item.article, let originalID = item.newsCredit?.storyId,
              let original = UUID(uuidString: originalID),
              let choice = adaptiveMaterial.article(source: .article(original.uuidString.lowercased()), article: article,
                                                   scope: adaptiveScope, needs: adaptiveNeeds(now: now), now: now),
              case .article(let body, _) = choice.rendition.content else { return nil }
        pendingPreparedArticle = choice
        var prepared = article
        prepared.body = body
        prepared.level = choice.scope.level
        return prepared
    }

    func isPreparedArticle(_ article: NewsArticle) -> Bool {
        guard let choice = pendingPreparedArticle, let original = item(id: article.id),
              case .article(let id) = choice.edition.source, original.newsCredit?.storyId.lowercased() == id,
              let base = original.article, AdaptiveMaterialProvider.articleDigest(base) == choice.edition.sourceDigest,
              case .article(let body, _) = choice.rendition.content else { return false }
        var expected = base
        expected.body = body
        expected.level = choice.scope.level
        return AdaptiveMaterialProvider.articleDigest(article) == AdaptiveMaterialProvider.articleDigest(expected)
    }

    func preparedArticleIsCurrent(_ article: NewsArticle, now: Date = Date()) -> Bool {
        guard readsActiveLearningTarget, isPreparedArticle(article), let choice = pendingPreparedArticle else { return false }
        return adaptiveMaterial.isCurrent(choice, scope: adaptiveScope, now: now)
    }

    func notePreparedArticleRead(_ article: NewsArticle, since: Date, now: Date = Date()) {
        guard preparedArticleIsCurrent(article, now: now), let choice = pendingPreparedArticle,
              now.timeIntervalSince(since) >= Tuning.feedImpressionMinMs / 1_000 else { return }
        readPreparedArticles[article.id] = choice
    }

    private func preparedClipMatches(_ choice: AdaptiveMaterialChoice, item: FeedItem) -> Bool {
        guard let video = item.video, choice.edition.source == .video(video.videoId),
              case .clip(let window) = choice.rendition.content else { return false }
        return item.playWindow == window && window.end <= Double(video.durationSeconds)
    }

    private func preparedCheck(after item: FeedItem, watched: Double?, now: Date)
        -> (card: FeedItem, choice: AdaptiveMaterialChoice)? {
        let choice: AdaptiveMaterialChoice
        if let clip = preparedClips[item.id], watched != nil, hasQualifiedImpression(item),
           !remoteConfig().storeMode, preparedClipMatches(clip, item: item) {
            choice = clip
        } else if let article = readPreparedArticles.removeValue(forKey: item.id),
                  let original = item.article, AdaptiveMaterialProvider.articleDigest(original) == article.edition.sourceDigest {
            choice = article
        } else {
            return nil
        }
        guard let libraryItem = adaptiveMaterial.reviewedCheck(for: choice, scope: adaptiveScope, now: now),
              let check = LessonLibraryCards.comprehensionCheck(from: libraryItem) else { return nil }
        // This card id carries the library identity and never aliases the level-only check.
        let id = AdaptiveMaterialProvider.checkKey(itemID: check.itemId, choice: choice)
        let card = LessonLibraryCards.comprehensionCard(check, contentItemId: id, conceptId: nil, language: language)
        return (card, choice)
    }

    private func answerPreparedCheck(_ item: FeedItem, choice: AdaptiveMaterialChoice, itemIndex: Int,
                                     optionIndex: Int, now: Date) -> Bool? {
        guard appearedAt[item.id] != nil, self.item(id: item.id) == item,
              let library = currentPreparedCheck(choice, now: now),
              library.questions.indices.contains(itemIndex), let lesson = item.microLesson,
              lesson.items.indices.contains(itemIndex), microLessonChoices[item.id]?[itemIndex] == nil else { return nil }
        let question = lesson.items[itemIndex]
        guard question.options.indices.contains(optionIndex) else { return nil }
        let correct = question.isCorrect(optionIndex)
        let reviewed = library.questions[itemIndex]
        let concept = reviewed.role == .word ? reviewed.conceptId : nil
        microLessonChoices[item.id, default: [:]][itemIndex] = optionIndex
        recordFlow(.answer(correct: correct), onScreen: items.firstIndex { $0.id == item.id })
        recordLearningAnswer(item, correct: correct, format: question.kind.answerFormat, conceptId: concept, now: now)
        if let concept {
            store.recordConceptCheck(conceptId: concept, format: .multipleChoice, correct: correct, now: now)
        } else {
            store.recordLearningActivity(now: now)
        }
        return correct
    }

    func canShowComprehensionCheck(_ item: FeedItem, now: Date = Date()) -> Bool {
        guard item.id.hasPrefix(AdaptiveMaterialProvider.checkPrefix) else { return true }
        guard let choice = preparedChecks[item.id] else { return false }
        return currentPreparedCheck(choice, now: now) != nil
    }

    private func currentPreparedCheck(_ choice: AdaptiveMaterialChoice, now: Date) -> LibraryItem? {
        guard readsActiveLearningTarget else { return nil }
        if case .video = choice.edition.source, remoteConfig().storeMode { return nil }
        return adaptiveMaterial.reviewedCheck(for: choice, scope: adaptiveScope, now: now)
    }

    private func setWindow(_ window: ClipWindow, for id: String, prepared: Bool = false) {
        guard let index = items.firstIndex(where: { $0.id == id }), var video = items[index].video else { return }
        video.clipStart = window.start
        video.clipEnd = window.end
        video.hasPreparedWindow = prepared
        items[index].video = video
    }

    /// A card that cannot play: removed when it is still ahead of the learner. FE-12:
    /// the cards that close up keep creator spacing and the insert rules.
    private func drop(_ id: String) {
        preparation[id] = .unavailable
        pool.removeAll { $0.id == id }
        if let index = items.firstIndex(where: { $0.id == id }), index > currentIndex {
            items.remove(at: index)
            repairTail(from: index)
        }
    }

    // MARK: - Unavailable videos (docs/unavailable-videos.md)

    /// The player refused a card's video (IFrame API `onError`), on screen or while it was
    /// preloaded ahead. The owner's rule: an unavailable video is never displayed. Every card
    /// of that video leaves the feed wherever it is (the view has already moved past one on
    /// screen), it is remembered as unplayable and reported once (`AppStore.recordUnplayable`).
    /// The card gets no exit signal or dwell: the learner did nothing to it.
    func playbackUnavailable(_ item: FeedItem, code: Int?, preloaded: Bool, now: Date = Date()) {
        guard !offline, acceptsResults, let videoId = item.video?.videoId,
              self.item(id: item.id)?.video?.videoId == videoId else { return }
        failedVideoIDs.insert(videoId)
        if let code {
            store.recordUnplayable(itemId: item.id, videoId: videoId, code: code, surface: .feed, preloaded: preloaded,
                                   language: language.code, now: now)
        }
        for card in items where card.video?.videoId == videoId {
            if appearedAt.removeValue(forKey: card.id) != nil { finishWatchCard(now: now, failed: true) }
            awaitingFirstFrame.remove(card.id)
            videoExposureNeedsImpression.remove(card.id)
            impressions.cancelVisibility(card.id)
            returnImpression.cancelVisibility(card.id)
            if returnFrame?.itemID == card.id { returnFrame = nil }
            scenes.end(card.id)
        }
        removeCards(ofVideo: videoId)
        saveCache(now: now)
    }

    /// `playback_first_frame`: a swipe waited `milliseconds` for video on `item`.
    func playbackFirstFrame(_ item: FeedItem, milliseconds: Int, preloaded: Bool, now: Date = Date()) {
        guard acceptsResults else { return }
        emit(TelemetryEvents.playbackFirstFrame(itemId: item.id, milliseconds: milliseconds, preloaded: preloaded), now: now)
    }

    /// Remove every card (and pooled candidate) of `videoId`. Cards up to the one now on
    /// screen stay where they are; the tail after it is repaired as `drop` does.
    private func removeCards(ofVideo videoId: String) {
        pool.removeAll { $0.video?.videoId == videoId }
        var first: Int?
        while let index = items.firstIndex(where: { $0.video?.videoId == videoId }) {
            preparation[items[index].id] = .unavailable
            items.remove(at: index)
            if index < currentIndex { currentIndex -= 1 }
            first = min(first ?? index, index)
        }
        guard let first else { return }
        repairTail(from: min(items.count, max(first, currentIndex + 1)))
    }

    // MARK: - Card lifecycle

    /// A card came on screen: it counts as seen. A level-up card moves the level
    /// baseline, so the same level is never celebrated twice.
    func cardDidAppear(_ item: FeedItem, awaitingFrame: Bool = false, initiallyVisible: Bool = true,
                       now: Date = Date()) {
        guard acceptsResults else { return }
        appearedAt[item.id] = now
        returnFrame = nil
        if pendingReturn?.itemID == item.id { returnImpression.reset() }
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            currentIndex = index
            shownItemIDs.insert(item.id)
        }
        if awaitingFrame {
            awaitingFirstFrame.insert(item.id)
            videoExposureNeedsImpression.insert(item.id)
        } else {
            markUsefulExposure(item, now: now)
            if initiallyVisible { cardVisibilityChanged(item, visibleShare: 1, now: now) }
        }
    }

    func cardPlaybackBecameUseful(_ item: FeedItem, now: Date = Date()) {
        guard isCurrentActivation, let current = self.item(id: item.id),
              current.video?.videoId == item.video?.videoId,
              FeedReturnPlaybackTarget(item: current) == FeedReturnPlaybackTarget(item: item),
              (preparedClips[item.id] == nil && item.video?.hasPreparedWindow != true) || canMountPlayer(for: item),
              awaitingFirstFrame.remove(item.id) != nil else { return }
        if let playback = FeedReturnPlaybackTarget(item: item) {
            returnFrame = (item.id, playback, now)
        }
        appearedAt[item.id] = now
        cardVisibilityChanged(item, visibleShare: 1, now: now)
    }

    func cardPlaybackNeedsAnotherFrame(_ item: FeedItem, now: Date = Date()) {
        guard isCurrentActivation, appearedAt[item.id] != nil else { return }
        cardVisibilityChanged(item, visibleShare: 0, now: now)
        if returnFrame?.itemID == item.id { returnFrame = nil }
        awaitingFirstFrame.insert(item.id)
    }

    private func markUsefulExposure(_ item: FeedItem, now: Date) {
        guard readsActiveLearningTarget else { return }
        var taste = store.feedTaste
        taste.markSeen(item.id)
        if case .levelUp(let level)? = item.progress?.moment { taste.levelBaseline = level }
        store.feedTaste = taste
        persist()
        profilingCardAppeared(item, now: now)   // FE-23
    }

    /// FE-2: the view reports how much of a card is visible (0…1). A card that stays
    /// at least `Tuning.feedImpressionMinVisibleShare` visible for
    /// `Tuning.feedImpressionMinMs` makes one impression; the decision is made here.
    func cardVisibilityChanged(_ item: FeedItem, visibleShare: Double, now: Date = Date()) {
        guard acceptsResults, !awaitingFirstFrame.contains(item.id) else { return }
        if impressions.visibility(item.id, share: visibleShare, now: now) { recordImpression(item, now: now) }
        if pendingReturn?.itemID == item.id,
           returnImpression.visibility(item.id, share: visibleShare, now: now) {
            offerQualifiedReturn(for: item, presentedAt: appearedAt[item.id])
        }
    }

    private func offerQualifiedReturn(for item: FeedItem, presentedAt: Date?) {
        guard isCurrentActivation, let request = pendingReturn, request.scope == followScope,
              let current = self.item(id: item.id), request.matches(current), let presentedAt else { return }
        let frame = returnFrame.flatMap { $0.itemID == current.id ? $0 : nil }
        if let expected = request.expectedPlayback, frame?.playback != expected { return }
        let showing = FeedQualifiedReturn(request: request, itemID: current.id, playback: frame?.playback,
                                         presentedAt: frame?.presentedAt ?? presentedAt)
        guard onQualifiedReturn?(showing) == true else { return }
        consumedReturnIDs.insert(request.id)
        if pendingReturn == request { pendingReturn = nil }
    }

    func hasQualifiedImpression(_ item: FeedItem) -> Bool {
        isCurrentActivation && impressions.wasImpressed(item.id)
    }

    /// The feed settled on a card: it is the card on screen from here on. Called before the card that left is
    /// accounted for (`cardDidDisappear`), so what that sets off (the tail's recompose, a comprehension check, a
    /// dropped card) starts after the card now in view and never moves or removes it, however many cards a run
    /// of quick swipes passed.
    func pageSettled(on itemID: String) {
        guard acceptsResults, let index = items.firstIndex(where: { $0.id == itemID }) else { return }
        currentIndex = index
    }

    /// A card left the screen after `watchedSeconds` of playback (videos): a fast
    /// skip or the watched fraction becomes a signal (`FeedSignal.onExit`).
    func cardDidDisappear(_ item: FeedItem, watchedSeconds: Double? = nil, visibleSeconds: Double? = nil,
                          now: Date = Date()) {
        guard acceptsResults else { return }
        // Scrolling away ends a Talk or Text scene (pass 3).
        scenes.end(item.id)
        guard let appeared = appearedAt.removeValue(forKey: item.id) else { return }
        defer {
            videoExposureNeedsImpression.remove(item.id)
            saidTooHard.remove(item.id)
            if returnFrame?.itemID == item.id { returnFrame = nil }
        }
        guard awaitingFirstFrame.remove(item.id) == nil else { return }
        if item.kind.isVideo { finishWatchCard(now: now) }
        store.noteFeedActivity(now: now)   // wave 5: "Create an account to save your progress" after active scrolling
        let current = self.item(id: item.id) ?? item
        let dwell = max(0, visibleSeconds ?? now.timeIntervalSince(appeared))
        let signal = FeedSignal.onExit(item: current, dwellSeconds: dwell, watchedSeconds: watchedSeconds,
                                       usefulFrameConfirmed: current.kind.isVideo)
        if let signal {
            record(signal, for: current, now: now)
        } else if let read = FeedSignal.onNewsExit(item: current, dwellSeconds: dwell) {
            record(read, for: current, now: now)   // FE-9: a news card's dwell
        }
        if current.kind.isContent { tasteCardLeft(current, signal: signal, watchedSeconds: watchedSeconds, now: now) }
        calibrateCompletion(current, dwell: dwell, watchedSeconds: watchedSeconds)   // engine v3: P(complete) against what happened
        recordExit(current, dwell: dwell, watchedSeconds: watchedSeconds, now: now)
        if pendingReturn?.itemID == item.id, returnImpression.left(item.id, now: now) {
            offerQualifiedReturn(for: item, presentedAt: appeared)
        }
        guard isCurrentActivation else { return }
        // FE-12: the flow controller reads what just happened.
        if current.kind.isContent {
            contentLeft(current, signal: signal, watchedSeconds: watchedSeconds, now: now)
            firstSessionContentLeft(current, watchedSeconds: watchedSeconds)   // FE-15
            calibrateFromTaps(current, signal: signal, watchedSeconds: watchedSeconds, now: now)   // FE-11
            contextContentLeft(current, signal: signal, watchedSeconds: watchedSeconds, now: now)   // context signals
            profilingContentLeft(current, signal: signal, watchedSeconds: watchedSeconds, dwell: dwell, now: now)   // FE-23
            recomposeTail(after: current, now: now)   // FE-11: re-score and re-compose the unlocked tail
        } else {
            learningLeft(current, now: now)
            firstSessionLearningLeft(current)   // FE-15
            packReviewLeft(current)   // FE-15
            contextLearningLeft(current, now: now)   // context signals
            profilingCardLeft(current, answered: hasAnswer(current), now: now)   // FE-23
        }
    }

    // MARK: - Watching credit

    /// The active card's video started (or resumed) playing in the foreground.
    func playbackDidStart(now: Date = Date()) {
        guard acceptsResults else { return }
        if watchSession == nil {
            watchSession = ActivitySession(modality: .watching, startedAt: now)
        } else {
            watchSession?.resume(at: now)
        }
    }

    /// The video paused, scrolled away or the app left the foreground.
    func playbackDidStop(now: Date = Date()) {
        guard acceptsResults else { return }
        watchSession?.pause(at: now)
    }

    private func finishWatchCard(now: Date, failed: Bool = false) {
        if !failed, let watchSession { watchedSecondsFromEarlierCards += watchSession.activeSeconds(at: now) }
        watchSession = nil
    }

    /// Credit the foreground video time gathered so far to Watching through the
    /// store's activity credit (feed closed, tab changed, app backgrounded).
    /// Returns the minutes credited.
    @discardableResult
    func flushWatchCredit(now: Date = Date()) -> Int {
        guard acceptsResults else { return 0 }
        finishWatchCard(now: now)
        let seconds = watchedSecondsFromEarlierCards
        watchedSecondsFromEarlierCards = 0
        guard seconds > 0 else { return 0 }
        return store.creditActivity(.watching, activeSeconds: seconds, now: now)
    }

    // MARK: - Signals

    /// Apply one signal to the learner's taste (the level-1 view and taste v2, with
    /// the session layer) and persist it. FE-9: where the card sat for the learner
    /// (its comprehension zone) decides how much a skip says about taste.
    func record(_ signal: FeedSignal, for item: FeedItem, now: Date = Date()) {
        guard acceptsResults, readsActiveLearningTarget else { return }
        var taste = store.feedTaste
        let features = tasteFeatures(for: item)
        let fit = item.kind.isContent ? TasteFitClass(zone: zones.zone(for: item)) : .unknown
        let neutral = taste.dwellNeutral(item.kind)
        taste.record(signal, item: item, features: features, fit: fit, tree: tasteTree, now: now)
        tasteSession.learn(signal, features: features, fit: fit, neutral: neutral, tree: tasteTree, now: now)
        store.feedTaste = taste
        persist()
        if let action = FeedCardAction(signal) { recordAction(action, on: item, now: now) }
        store.newsPreferences.record(signal, on: item, language: language.code)   // FE-14: the news mix learns
        reverseSignal(signal, for: item)   // wave 5: the learner's reverse-video share learns
    }

    func isLiked(_ item: FeedItem) -> Bool { store.feedTaste.isLiked(item.id) }

    /// Like or unlike: a private signal, never a count.
    func toggleLike(_ item: FeedItem, now: Date = Date()) {
        record(isLiked(item) ? .unliked : .liked, for: item, now: now)
    }

    func isSaved(_ item: FeedItem) -> Bool { store.savedFeedItems.contains { $0.id == item.id } }

    /// A prepared playback approval does not confer a Library save or exact-return grant.
    func canSaveCurrentMaterial(_ item: FeedItem) -> Bool {
        (item.video?.hasPreparedWindow != true && preparedClips[item.id] == nil) || isSaved(item)
    }

    /// Save to (or remove from) the Profile grid, newest first, capped at `Tuning.feedSavedCap`.
    func toggleSave(_ item: FeedItem, now: Date = Date()) {
        guard acceptsResults else { return }
        let current = self.item(id: item.id) ?? item
        guard canSaveCurrentMaterial(item), canSaveCurrentMaterial(current) else { return }
        if isSaved(current) {
            store.savedFeedItems.removeAll { $0.id == current.id }
            record(.unsaved, for: current, now: now)
        } else {
            var saved = store.savedFeedItems
            saved.insert(SavedFeedItem(item: current, savedAt: now), at: 0)
            if saved.count > Tuning.feedSavedCap { saved.removeLast(saved.count - Tuning.feedSavedCap) }
            store.savedFeedItems = saved
            record(.saved, for: current, now: now)
        }
        store.save()   // wave 5: saved clips are account state (they reach the account, a guest's on sign-up)
    }

    /// Remove a saved card (Profile grid), without a taste signal.
    func removeSaved(id: String) {
        guard acceptsResults else { return }
        store.savedFeedItems.removeAll { $0.id == id }
        persist()
    }

    /// "Not interested": the creator is turned down, the topic drops, and
    /// upcoming cards the taste no longer allows leave the feed.
    func notInterested(_ item: FeedItem, now: Date = Date()) {
        guard acceptsResults else { return }
        // FE-22: never silently over a follow; the view asks "Unfollow?" first.
        if let handle = followList.followedCreatorHandle(of: item) {
            unfollowAsk = FeedUnfollowAsk(item: self.item(id: item.id) ?? item, handle: handle)
            return
        }
        record(.notInterested, for: item, now: now)
        pruneUpcoming()
    }

    /// The learner opened the full video or article.
    func openedFull(_ item: FeedItem, now: Date = Date()) { record(.openedFull, for: item, now: now) }

    /// The learner looked up a subtitle word.
    func lookedUpWord(on item: FeedItem, now: Date = Date()) {
        tapsOnCard[item.id, default: 0] += 1
        // A caption word tap goes back to its line and then looks the word up. That seek
        // belongs to the lookup (a difficulty signal): it is not a replay the learner asked for.
        if let last = lastLineReplay, last.itemId == item.id,
           now.timeIntervalSince(last.at) < Tuning.feedReplayLookupSeconds, let count = lineReplays[item.id] {
            lineReplays[item.id] = count > 1 ? count - 1 : nil
        }
        lastLineReplay = nil
        record(.lookedUpWord, for: item, now: now)
    }

    /// FE-2: a subtitle word looked up, with what the vocabulary model knows of it
    /// (FE-6): its frequency band and whether it counted as known. The word itself
    /// never leaves the device; the lemma id only if owner decision 6 allows it.
    func lookedUpWord(on item: FeedItem, band: Int, knownBefore: Bool, atSeconds: Double,
                      lemmaId: Int? = nil, now: Date = Date()) {
        lookedUpWord(on: item, now: now)
        checkImpression(item, now: now)
        emit(TelemetryEvents.wordTap(itemId: item.id, band: band, knownBefore: knownBefore,
                                                       atSeconds: atSeconds, lemmaId: lemmaId), now: now)
    }

    /// FE-6: a subtitle word tapped on a card that carries a lexical profile. The
    /// form resolves to its lemma ON THE DEVICE from the profile's own form map (no
    /// request); the tap books one "unknown" observation in the vocabulary model
    /// (never proof) and is reported with the lemma's band and whether the model
    /// counted it as known before the tap. Returns the lemma id; nil when the card
    /// has no profile or the form is not in it (then only the taste signal is kept).
    /// FE-8 threads the item's `lex` here once `FeedItem` carries it.
    @discardableResult
    func lookedUpWord(form: String, on item: FeedItem, lex: FeedLexProfile?, atSeconds: Double,
                      now: Date = Date()) -> Int? {
        let key = form.trimmingCharacters(in: .whitespacesAndNewlines.union(.punctuationCharacters)).lowercased()
        guard let lex, lex.isWellFormed, let lemmaId = lex.forms[key],
              let index = lex.lemmaIds.firstIndex(of: lemmaId) else {
            lookedUpWord(on: item, now: now)
            return nil
        }
        let band = lex.bands[index]
        let knownBefore = store.vocabularyKnownProbability(lemmaId: lemmaId, band: band, now: now) >= Tuning.vocabKnownRetrievability
        store.recordWordTap(lemmaId: lemmaId, band: band, now: now)
        lookedUpWord(on: item, band: band, knownBefore: knownBefore, atSeconds: atSeconds,
                     lemmaId: Tuning.telemetrySendsLemmaIds ? lemmaId : nil, now: now)
        return lemmaId
    }

    /// FE-8 (FE-6 note): a word looked up on a card was saved as a gap. The gap is
    /// stamped with the lemma the card's own form map gives the word (`AppStore.stampLemma`),
    /// so its graded answers become word evidence. Returns true when a stamp was written
    /// (or already held); false when the card has no profile or the form is not in it.
    @discardableResult
    func capturedWord(_ outcome: CaptureOutcome, form: String, onItemId itemId: String) -> Bool {
        guard acceptsResults else { return false }
        let gap: GapItem
        switch outcome {
        case .saved(let g), .duplicate(let g): gap = g
        case .rejected: return false
        }
        let key = form.trimmingCharacters(in: .whitespacesAndNewlines.union(.punctuationCharacters)).lowercased()
        guard let lex = item(id: itemId)?.lex ?? lexProfiles[itemId], lex.isWellFormed, let lemmaId = lex.forms[key],
              let index = lex.lemmaIds.firstIndex(of: lemmaId) else { return false }
        return store.stampLemma(gapId: gap.id, lemmaId: lemmaId, band: lex.bands[index])
    }

    /// FE-2: the learner shared a card (the share sheet's completion, reported by the view).
    /// FE-9: a share is also the strongest taste signal after a follow.
    func shared(_ item: FeedItem, now: Date = Date()) { record(.shared, for: self.item(id: item.id) ?? item, now: now) }

    /// FE-2: English subtitles turned on or off on a card.
    func subtitlesToggled(_ item: FeedItem, on: Bool, now: Date = Date()) {
        checkImpression(item, now: now)
        emit(TelemetryEvents.subtitleToggle(on: on, itemId: item.id), now: now)
        record(.translateToggled(on: on), for: item, now: now)   // FE-9: τ, never taste
    }

    /// FE-2: the answer to the "Too hard?" chip or the ⋯ sheet's difficulty row.
    func difficultyAnswered(_ item: FeedItem, _ answer: FeedDifficultyAnswer, now: Date = Date()) {
        checkImpression(item, now: now)
        emit(TelemetryEvents.difficulty(answer: answer.rawValue, itemId: item.id), now: now)
        // FE-9: τ moves; taste does not (a hard card is not a disliked one).
        switch answer {
        case .tooHard, .easier:
            record(.tooHard, for: item, now: now)
            // Engine audit A7: the answer is also a hard moment for the flow controller and
            // the struggle detector, read when the card leaves (as three word taps are).
            if acceptsResults, item.kind.isContent { saidTooHard.insert(item.id) }
        case .tooEasy:
            record(.tooEasy, for: item, now: now)
            saidTooHard.remove(item.id)
        case .fine: saidTooHard.remove(item.id)
        }
    }

    // MARK: - Follows (FE-22)

    /// "Not interested" on a card from a followed channel or outlet waits here for the
    /// learner's answer to "Unfollow?" (`answerUnfollowAsk`); nil when nothing is asked.
    private(set) var unfollowAsk: FeedUnfollowAsk? = nil

    /// This feed language's follow list.
    var followList: FollowList { store.follows.list(language: language.code) }

    /// What a card lets the learner follow (its channel or outlet, then its topics).
    func followHandles(for item: FeedItem) -> [FeedFollowHandle] {
        (self.item(id: item.id) ?? item).followHandles(in: tasteTree.count > 0 ? tasteTree : .bundled)
    }

    func isFollowing(_ handle: FeedFollowHandle) -> Bool { followList.isFollowing(handle) }

    /// Follow from a card (or another surface). The account copy follows within a few
    /// seconds; the next compose gives follows their share and the next request carries them.
    /// Following the card's own channel or outlet is also taste's strongest signal (FE-9).
    @discardableResult
    func follow(_ handle: FeedFollowHandle, on item: FeedItem? = nil, surface: FollowSurface = .card,
                scope: FeedTasteScope? = nil, now: Date = Date()) -> FollowOutcome {
        guard acceptsResults else { return .invalid }
        let actionScope = scope ?? followScope
        guard actionScope == followScope else { return .invalid }
        let outcome = store.follows.follow(handle, scope: actionScope, now: now)
        guard outcome == .followed else { return outcome }
        if let item { checkImpression(item, now: now) }
        emit(TelemetryEvents.follow(true, kind: handle.kind.rawValue, ref: handle.ref, surface: surface.rawValue), now: now)
        recordCreatorFollow(.followed, handle: handle, item: item, now: now)
        applyFollows()
        return outcome
    }

    /// Unfollow (a tombstone the account's other devices learn of). The floor and Cr = 1 go at once.
    @discardableResult
    func unfollow(_ handle: FeedFollowHandle, on item: FeedItem? = nil, surface: FollowSurface = .card,
                  scope: FeedTasteScope? = nil, now: Date = Date()) -> Bool {
        guard acceptsResults else { return false }
        let actionScope = scope ?? followScope
        guard actionScope == followScope, store.follows.unfollow(handle, scope: actionScope, now: now) else { return false }
        emit(TelemetryEvents.follow(false, kind: handle.kind.rawValue, ref: handle.ref, surface: surface.rawValue), now: now)
        recordCreatorFollow(.unfollowed, handle: handle, item: item, now: now)
        applyFollows()
        return true
    }

    private func recordCreatorFollow(_ signal: FeedSignal, handle: FeedFollowHandle, item: FeedItem?, now: Date) {
        guard let item, handle.kind != .topic,
              followHandles(for: item).contains(where: { $0.id == handle.id }) else { return }
        record(signal, for: item, now: now)
    }

    /// The answer to "Unfollow?": unfollow and turn the card down, or keep following (the
    /// follow stands and nothing is learned from the tap).
    func answerUnfollowAsk(unfollow: Bool, now: Date = Date()) {
        guard acceptsResults else { return }
        guard let ask = unfollowAsk else { return }
        unfollowAsk = nil
        guard unfollow else { return }
        self.unfollow(ask.handle, on: ask.item, surface: .card, now: now)
        record(.notInterested, for: ask.item, now: now)
        pruneUpcoming()
    }

    /// Followed cards the composer could still place: unseen, allowed, not too hard for the
    /// learner (the flow controller's hard zone), in the candidate pool or composed but not
    /// yet shown. The follow share is owed while this is above zero (measurement, FE-1).
    func followSupply() -> Int {
        let list = followList
        guard !list.isEmpty else { return 0 }
        let taste = store.feedTaste
        let zones = self.zones
        let upcoming = items.dropFirst(min(items.count, currentIndex + 1))
        return (pool + upcoming).filter {
            $0.kind.isContent && list.follows($0, tree: tasteTree) && taste.allows($0) && !taste.hasSeen($0.id)
                && zones.zone(for: $0) != .hard
        }.count
    }

    /// Ask the account for this language's follows when due (Profile's Following list opening).
    func syncFollows(now: Date = Date()) {
        guard followScope.activationID == store.feedActivationID else { return }
        store.follows.syncIfDue(language: language.code, now: now)
    }

    /// Taste's view of the follows (FE-9's `TasteReadContext`), profile priors kept.
    func applyFollows() {
        let list = followList
        tasteContext.followedCreators = list.followedCreators
        tasteContext.followedTopics = list.followedTopics
        applyProfilePriors(now: profilingNow)   // FE-17: the profile layer P(t)
    }

    // MARK: - Taste v2 (FE-9)

    /// What taste reads of a card (its nodes, creator or outlet, format, music tag).
    func tasteFeatures(for item: FeedItem) -> TasteItemFeatures {
        TasteItemFeatures(item: self.item(id: item.id) ?? item, tree: tasteTree)
    }

    /// The read-only taste for one recompose (FE-10's scorer, FE-11's composer).
    func tasteSnapshot(now: Date = Date()) -> TasteSnapshot {
        TasteSnapshot(taste: store.feedTaste, session: tasteSession, context: tasteContext, tree: tasteTree, now: now)
    }

    /// The taste part of a candidate request (FE-8 copies it into `PoolTasteHints`).
    func tasteRequestHints<G: RandomNumberGenerator>(now: Date = Date(), using rng: inout G) -> TasteRequestHints {
        tasteSnapshot(now: now).requestHints(using: &rng)
    }

    /// The learner went back to a caption line (tap a word or line to replay it; the
    /// same on every video, music included). Counted as a replay when the card leaves.
    func replayedLine(on item: FeedItem) {
        lineReplays[item.id, default: 0] += 1
        lastLineReplay = (item.id, Date())
    }

    /// A content card left: replays (the window looping or caption lines gone back
    /// to), heavy word taps (τ, never taste), and the session's detectors.
    private func tasteCardLeft(_ item: FeedItem, signal: FeedSignal?, watchedSeconds: Double?, now: Date) {
        // Engine audit A2: only replays the learner ASKED for count (a caption line gone
        // back to). The window looping by itself used to count too, each loop worth a
        // like: a 15-second Short left playing while its subtitles were read scored
        // more than a like plus a save, and the length of a video decided taste. A
        // card watched to the end already books its completion on exit.
        let loops = lineReplays.removeValue(forKey: item.id) ?? 0
        if loops > 0 {
            record(.rewatched(loops: loops), for: item, now: now)
            deliberatelyReplayed.insert(item.id)   // engine v3: the exit says so (`deliberateReplay`)
        }
        let fit = TasteFitClass(zone: zones.zone(for: item))
        let taps = tapsOnCard[item.id] ?? 0
        var taste = store.feedTaste
        // FE-11: a card with a lexical profile reads its taps against the estimate instead
        // (`calibrateFromTaps`); the flat rule stays for cards without one.
        if !(Tuning.feedTapCalibrationEnabled && (item.lex ?? lexProfiles[item.id])?.isWellFormed == true) {
            taste.learnWordTaps(taps, fit: fit, now: now)
        }
        if taste != store.feedTaste {
            store.feedTaste = taste
            persist()
        }
        let tooHard = (signal == .skippedFast && fit.isBelowWindow) || taps >= Tuning.feedFlowHardWordTaps
            || saidTooHard.contains(item.id)
        tasteSession.contentCardLeft(FeedSessionOutcome(fastSkip: signal == .skippedFast, tooHard: tooHard), now: now)
    }

    /// Engine v3 (`FeedCalibration`): the P(complete) the scorer gave this card when the
    /// composer chose it, checked against whether the learner finished it. Learned on the
    /// device, in the learner's own taste record; "Reset what it learned" clears it.
    private func calibrateCompletion(_ item: FeedItem, dwell: Double, watchedSeconds: Double?) {
        guard readsActiveLearningTarget, let predicted = slotDecisions[item.id]?.value.predictions.complete,
              let completed = FeedCalibration.completed(item, dwellSeconds: dwell, watchedSeconds: watchedSeconds) else { return }
        var taste = store.feedTaste
        taste.learnCompletion(kind: item.kind, predicted: predicted, completed: completed)
        guard taste != store.feedTaste else { return }
        store.feedTaste = taste
        persist()
    }

    // MARK: - Quick checks

    /// Record the learner's pick (once per card). Returns whether it was right,
    /// nil when the card is not a meaning quick check, already answered, or the
    /// index is out of range. The answer is not written to the review schedule
    /// (an out-of-schedule FSRS write would stretch intervals on words that are not
    /// due). When the word is linked to a concept (`FeedQuickCheck.conceptId`) the
    /// pick is concept evidence — recognition, at the multiple-choice weight — as a
    /// lesson answer would be (D6); otherwise it only counts the day (pass 2).
    @discardableResult
    func answerQuickCheck(_ item: FeedItem, optionIndex: Int, now: Date = Date()) -> Bool? {
        guard acceptsResults, readsActiveLearningTarget else { return nil }
        guard let check = item.quickCheck, !check.isRecall, quickCheckChoices[item.id] == nil,
              check.options.indices.contains(optionIndex) else { return nil }
        quickCheckChoices[item.id] = optionIndex
        let correct = check.isCorrect(optionIndex)
        recordFlow(.answer(correct: correct), onScreen: items.firstIndex { $0.id == item.id })
        recordLearningAnswer(item, correct: correct, format: .multipleChoice, conceptId: check.conceptId, now: now)
        if let conceptId = check.conceptId {
            store.recordConceptCheck(conceptId: conceptId, format: .multipleChoice, correct: correct, now: now)
        } else {
            store.recordPackWordCheck(gapId: check.gapId, correct: correct, now: now)   // FE-13: a pack word is graded
            store.recordLearningActivity(now: now)
        }
        return correct
    }

    func quickCheckChoice(for item: FeedItem) -> Int? { quickCheckChoices[item.id] }

    /// Grade a typed recall check (once per card) exactly as a lesson grades it and
    /// record it as a lesson does (`recordAnswer` / `recordGradedAnswer` for an accent
    /// slip): the authored item's schedule and its concept's evidence and proof —
    /// recall and, typed, a productive use (D6). A miss is logged in the mistakes
    /// list. Nil when the card is not a recall check, was answered, the text is
    /// empty, or its item is gone.
    @discardableResult
    func answerRecallCheck(_ item: FeedItem, typed text: String, now: Date = Date()) -> AnswerVerdict? {
        guard acceptsResults, readsActiveLearningTarget else { return nil }
        guard let prompt = (self.item(id: item.id) ?? item).quickCheck?.recall,
              recallCheckAnswers[item.id] == nil,
              !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              let gap = store.gaps.first(where: { $0.id == prompt.gapId }) else { return nil }
        if let origin = prompt.practiceOrigin {
            guard gap.nextReviewAt <= now, store.pendingSpeakPractice(at: now).contains(where: {
                $0.origin == origin && $0.gap?.id == gap.id
            }) else { return nil }
        }
        let verdict = FeedProving.grade(text, prompt: prompt, gap: gap)
        recallCheckAnswers[item.id] = FeedTypedAnswer(text: text, verdict: verdict)
        recordFlow(.answer(correct: verdict.countsAsCorrect), onScreen: items.firstIndex { $0.id == item.id })
        recordLearningAnswer(item, correct: verdict.countsAsCorrect, format: prompt.kind.answerFormat,
                             conceptId: prompt.conceptId, now: now)
        recordTyped(verdict, prompt: prompt, gap: gap, text: text, now: now)
        return verdict
    }

    /// The typed answer on a recall check, nil until answered.
    func recallCheckAnswer(for item: FeedItem) -> FeedTypedAnswer? { recallCheckAnswers[item.id] }

    /// A typed answer through the lesson's evidence API: an accent slip or a
    /// close-enough answer is a `.hard`
    /// success (`recordGradedAnswer`), anything else `recordAnswer` (first try, never
    /// a check-in). A miss goes to the mistakes list.
    private func recordTyped(_ verdict: AnswerVerdict, prompt: FeedTypedPrompt, gap: GapItem, text: String, now: Date) {
        let format = prompt.kind.answerFormat
        if verdict.isNearMiss {
            // Engine audit B4: an accent-only slip on a grammar item ("parle" for
            // "parlé") is not independent proof of the form; it books as assisted.
            var accentOnGrammar = false
            if case .closeAccents = verdict { accentOnGrammar = gap.category == .grammar }
            store.recordGradedAnswer(gapId: gap.id, grade: .hard, format: format, isCheckIn: false, now: now,
                                     firstTry: !accentOnGrammar)
        } else {
            store.recordAnswer(gapId: gap.id, correct: verdict.countsAsCorrect, format: format,
                               firstTry: true, isCheckIn: false, now: now)
        }
        store.recordLearningActivity(now: now)
        if !verdict.countsAsCorrect {
            let logged = FeedPractice.loggedPair(for: prompt, gap: gap, typed: text)
            store.recordError(gap: gap, userAnswer: logged.given, correctAnswer: logged.correct, now: now)
        }
    }

    // MARK: - Say it (a concept line from the English)

    /// The learner asked to see the French before saying it.
    func revealSayIt(_ item: FeedItem) {
        guard acceptsResults else { return }
        guard item.sayIt != nil else { return }
        sayItRevealed.insert(item.id)
    }

    func isSayItRevealed(_ item: FeedItem) -> Bool { sayItRevealed.contains(item.id) }

    /// A recognised attempt at a Say-it card, compared with the authored line
    /// (`SayItGrader`) for light feedback. Say it is practice, not scoring (pass 3,
    /// "Say it is practice, not scoring"): nothing is booked toward mastery or the
    /// level; a heard attempt only counts the day toward the streak. Productive
    /// proof comes from typed answers and from Talk and Text scenes. Nil when the
    /// card is not a Say-it card or nothing was heard.
    @discardableResult
    func recordSayItAttempt(_ item: FeedItem, transcript: String, now: Date = Date()) -> FeedSayItResult? {
        guard acceptsResults, readsActiveLearningTarget else { return nil }
        guard let sayIt = (self.item(id: item.id) ?? item).sayIt,
              !transcript.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return nil }
        let result = SayItGrader.grade(attempt: transcript, sayIt: sayIt)
        sayItResults[item.id] = result
        checkImpression(item, now: now)
        // FE-2 telemetry still records how the attempt went; it books no evidence.
        let scoreBand = result.isMatch ? "match" : (result.comparison.band == .tryAgain ? "miss" : "close")
        emit(TelemetryEvents.sayItAttempt(itemId: item.id, scoreBand: scoreBand,
                                                            conceptId: sayIt.conceptId), now: now)
        store.recordLearningActivity(now: now)
        // Hearing the line once means the French has been seen.
        sayItRevealed.insert(item.id)
        return result
    }

    /// The last Say-it result on a card, nil before an attempt.
    func sayItResult(for item: FeedItem) -> FeedSayItResult? { sayItResults[item.id] }

    // MARK: - Micro lessons

    /// Record the learner's pick on one micro-lesson item (once per item) through
    /// the store's lesson evidence API (`recordAnswer`, first try, not a check-in),
    /// count the day toward the streak, and log a miss in the mistakes list as a
    /// lesson does. Returns whether it was
    /// right; nil when the card is not a micro lesson, the item was answered, or
    /// an index is out of range.
    @discardableResult
    func answerMicroLesson(_ item: FeedItem, itemIndex: Int, optionIndex: Int, now: Date = Date()) -> Bool? {
        guard acceptsResults, readsActiveLearningTarget else { return nil }
        if item.id.hasPrefix(AdaptiveMaterialProvider.checkPrefix) {
            guard let choice = preparedChecks[item.id] else { return nil }
            return answerPreparedCheck(item, choice: choice, itemIndex: itemIndex, optionIndex: optionIndex, now: now)
        }
        guard let lesson = (self.item(id: item.id) ?? item).microLesson,
              lesson.items.indices.contains(itemIndex) else { return nil }
        let question = lesson.items[itemIndex]
        guard !question.isTyped, question.options.indices.contains(optionIndex),
              microLessonChoices[item.id]?[itemIndex] == nil else { return nil }
        microLessonChoices[item.id, default: [:]][itemIndex] = optionIndex
        let correct = question.isCorrect(optionIndex)
        if !PackReview.isReviewCard(item) { recordFlow(.answer(correct: correct), onScreen: items.firstIndex { $0.id == item.id }) }   // FE-15: a review card is one flow outcome
        recordLearningAnswer(item, correct: correct, format: question.kind.answerFormat, conceptId: lesson.conceptId, now: now)
        store.recordAnswer(gapId: question.gapId, correct: correct, format: question.kind.answerFormat,
                           firstTry: true, isCheckIn: false, now: now)
        store.recordLearningActivity(now: now)
        if !correct, let gap = store.gaps.first(where: { $0.id == question.gapId }) {
            let logged = FeedPractice.loggedPair(for: question, gap: gap, optionIndex: optionIndex)
            store.recordError(gap: gap, userAnswer: logged.given, correctAnswer: logged.correct, now: now)
        }
        return correct
    }

    /// Grade a typed recall item of a micro lesson (once per item) as a lesson
    /// grades it, and record it through the lesson evidence API: recall and, typed,
    /// a productive use (D6). Nil when the item is not typed, was answered, the
    /// text is empty, or its gap is gone.
    @discardableResult
    func answerMicroLessonTyped(_ item: FeedItem, itemIndex: Int, typed text: String,
                                now: Date = Date()) -> AnswerVerdict? {
        guard acceptsResults, readsActiveLearningTarget, !item.id.hasPrefix(AdaptiveMaterialProvider.checkPrefix), let lesson = (self.item(id: item.id) ?? item).microLesson,
              lesson.items.indices.contains(itemIndex),
              let prompt = lesson.items[itemIndex].typed,
              microLessonTyped[item.id]?[itemIndex] == nil,
              !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              let gap = store.gaps.first(where: { $0.id == prompt.gapId }) else { return nil }
        let verdict = FeedProving.grade(text, prompt: prompt, gap: gap)
        microLessonTyped[item.id, default: [:]][itemIndex] = FeedTypedAnswer(text: text, verdict: verdict)
        if !PackReview.isReviewCard(item) { recordFlow(.answer(correct: verdict.countsAsCorrect), onScreen: items.firstIndex { $0.id == item.id }) }   // FE-15
        recordLearningAnswer(item, correct: verdict.countsAsCorrect, format: prompt.kind.answerFormat,
                             conceptId: lesson.conceptId, now: now)
        recordTyped(verdict, prompt: prompt, gap: gap, text: text, now: now)
        return verdict
    }

    /// The option picked on one micro-lesson item, nil until answered.
    func microLessonChoice(for item: FeedItem, itemIndex: Int) -> Int? {
        microLessonChoices[item.id]?[itemIndex]
    }

    /// The typed answer on one micro-lesson item, nil until answered (typed items only).
    func microLessonTypedAnswer(for item: FeedItem, itemIndex: Int) -> FeedTypedAnswer? {
        microLessonTyped[item.id]?[itemIndex]
    }

    /// Whether one micro-lesson item has an answer, tapped or typed.
    func isMicroLessonItemAnswered(_ item: FeedItem, itemIndex: Int) -> Bool {
        microLessonChoices[item.id]?[itemIndex] != nil || microLessonTyped[item.id]?[itemIndex] != nil
    }

    /// How the learner is doing on a micro-lesson card (tapped and typed items).
    func microLessonScore(for item: FeedItem) -> FeedMicroScore {
        let lesson = (self.item(id: item.id) ?? item).microLesson
        let choices = microLessonChoices[item.id] ?? [:]
        let typed = microLessonTyped[item.id] ?? [:]
        let tapCorrect = choices.filter { index, choice in
            lesson?.items.indices.contains(index) == true && lesson?.items[index].isCorrect(choice) == true
        }.count
        let typedCorrect = typed.filter { index, answer in
            lesson?.items.indices.contains(index) == true && answer.verdict.countsAsCorrect
        }.count
        return FeedMicroScore(correct: tapCorrect + typedCorrect, answered: choices.count + typed.count,
                              total: lesson?.items.count ?? 0)
    }

    // MARK: - Settings

    func isHidden(_ kind: FeedKind) -> Bool { store.feedTaste.isHidden(kind) }

    /// Turn a card kind off or on. Upcoming cards of a hidden kind leave the feed.
    /// The Today card cannot be hidden.
    func setHidden(_ kind: FeedKind, _ hidden: Bool) {
        guard readsActiveLearningTarget, kind.isHideable else { return }
        var taste = store.feedTaste
        taste.markExplicitFeedPreference()
        if hidden { taste.hiddenKinds.insert(kind) } else { taste.hiddenKinds.remove(kind) }
        store.feedTaste = taste
        persist()
        if hidden { pruneUpcoming() } else if isExhausted { isExhausted = false }
    }

    /// "Stretch me" (true) or "At my level" (false); applies from the next page.
    var stretch: Bool { store.feedTaste.stretch }

    func setStretch(_ on: Bool) {
        guard readsActiveLearningTarget else { return }
        var taste = store.feedTaste
        taste.markExplicitFeedPreference()
        taste.stretch = on
        store.feedTaste = taste
        persist()
    }

    /// "What it learned about you", strongest first.
    var learnedTopics: [FeedTopicAffinity] { store.feedTaste.learnedTopics }

    var futureTargetInterestOptions: [FeedTopic] {
        guard store.isCurrentPersonalTasteScope(followScope) else { return [] }
        return DeclaredFeedInterests.availableTopics(in: tasteTree)
    }

    var futureTargetInterests: Set<FeedTopic> {
        store.declaredFeedInterests(in: followScope)
    }

    func setFutureTargetInterests(_ topics: Set<FeedTopic>) {
        store.setDeclaredFeedInterests(topics, in: followScope, tree: tasteTree)
    }

    /// Forget what the feed learned (settings stay).
    func resetTaste(now: Date = Date()) {
        guard readsActiveLearningTarget else { return }
        var taste = store.feedTaste
        taste.reset()
        store.feedTaste = taste
        tasteSession = FeedSession()
        resetContextMemory()   // context signals: the habits per context go too
        resetReverseMemory()   // wave 5: and the reverse-video adjustment
        persist()
        emit(TelemetryEvents.feedReset(), now: now)
    }

    /// Saved cards for the Profile grid, newest first.
    var savedItems: [SavedFeedItem] { store.savedFeedItems }

    // MARK: - Helpers

    /// Upcoming cards the taste no longer allows leave the feed. FE-12 fixes FE-1's
    /// defect: the learning cards already placed between them used to stay, so the
    /// media share fell below 70%. Upcoming inserts that no longer follow a content
    /// card, or that would exceed the insert share, leave too (a micro lesson goes
    /// back to the pool); content cards that close up within the creator spacing are
    /// swapped or go back to the pool; the composer's counters follow the feed.
    private func pruneUpcoming() {
        guard readsActiveLearningTarget else { return }
        let taste = store.feedTaste
        let lockedThrough = max(currentIndex, lastShownIndex)
        items = items.enumerated()
            .filter { $0.offset <= lockedThrough || taste.allows($0.element) }
            .map { $0.element }
        pool.removeAll { !taste.allows($0) }
        repairTail(from: lockedThrough + 1)
    }

    /// Feed state is local only (not in the cloud snapshot yet): no sync clock bump.
    private func persist() {
        store.save(pushToCloud: false)
    }

    // MARK: - Telemetry (FE-2)

    /// Record one event in the feed's language (the store stamps the rest).
    private func emit(_ record: TelemetryRecord, now: Date = Date()) {
        // Engine v3: an event about a card carries the id of the card's decision, so outcomes join it.
        store.telemetry.record(FeedDecisionLog.stamped(record, decisionIds: decisionIds), language: language.code, now: now)
    }

    /// Engine v3 (`FeedDecisionLog`): the `feed_decision` of a card's impression, built from
    /// what the composer knew when it placed the card. Returns the decision's id (nil when
    /// the log is off for this build). The record is sent right after the impression.
    private func decisionRecord(for item: FeedItem, position: Int, now: Date) -> (id: String, record: TelemetryRecord)? {
        guard Tuning.decisionLogEnabled, readsActiveLearningTarget else { return nil }
        guard item.kind.isContent ? slotDecisions[item.id] != nil : TelemetryEvents.defaultSlot(for: item.kind) == .learning else { return nil }
        let id = store.telemetry.makeId()
        let taste = store.feedTaste
        let policy = FeedDecisionLog.Policy(build: Telemetry.bundleVersion, rankerConfigVersion: rankerConfig.version)
        let outcomes = flowState.successes + flowState.failures
        let learner = FeedDecisionLog.Learner(
            band: store.learnerLevel, tolerance: taste.difficultyTolerance,
            flowSuccess: outcomes >= max(1, Tuning.feedFlowMinOutcomes) ? flowState.sessionSuccessRate : nil,
            tasteImpressions: taste.impressionWeight(now: now))
        guard item.kind.isContent else {
            // A learning card is the planner's pick; a card that fills no slot (Today, progress) has no decision.
            guard TelemetryEvents.defaultSlot(for: item.kind) == .learning else { return nil }
            return (id, FeedDecisionLog.plainRecord(decisionId: id, item: item, position: position,
                                                    sessionCardIndex: sessionCardIndex, requestId: requestIds[item.id],
                                                    policy: policy, learner: learner))
        }
        // A content card the ranker did not place through a slot (a bridge card) was not scored: no decision.
        guard let decision = slotDecisions[item.id] else { return nil }
        let topics = tasteTree.count > 0 ? tasteTree.resolve(item.topics, fallback: nil).map { (node: $0.id, weight: $0.w) } : []
        return (id, FeedDecisionLog.record(decisionId: id, item: item, position: position, sessionCardIndex: sessionCardIndex,
                                           requestId: requestIds[item.id], decision: decision, topics: topics,
                                           lex: item.lex ?? lexProfiles[item.id], policy: policy, learner: learner, now: now))
    }

    /// Count the card's impression if it has qualified by now (before any event about it).
    private func checkImpression(_ item: FeedItem, now: Date) {
        guard isCurrentActivation, !awaitingFirstFrame.contains(item.id) else { return }
        if impressions.check(item.id, now: now) { recordImpression(item, now: now) }
    }

    /// `feed_card_view` (every card), plus `learning_card_view` for a learning card.
    private func recordImpression(_ item: FeedItem, now: Date) {
        guard isCurrentActivation else { return }
        let current = self.item(id: item.id) ?? item
        if videoExposureNeedsImpression.remove(current.id) != nil { markUsefulExposure(current, now: now) }
        let position = (items.firstIndex { $0.id == current.id } ?? currentIndex) + 1
        var context = FeedImpressionContext()
        context.requestId = requestIds[current.id]
        // FE-8: the server source that nominated a pool card (known sources only).
        if let origin = current.origin, origin.candidateSource != nil {
            context.source = origin.source
            context.sourceScore = origin.score
            context.propensity = origin.propensity
        }
        if let mark = composerMarks[current.id] {
            context.explore = mark.exploration
            context.slotPropensity = mark.slotPropensity
            if mark.exploration { context.slot = .explore }
        }
        // Engine v3: one decision record per impression, joined to it and to later events by its id.
        sessionCardIndex += 1
        let decision = decisionRecord(for: current, position: position, now: now)
        if let decision {
            decisionIds[TelemetryCatalog.wireId(current.id)] = decision.id
            context.decisionId = decision.id
            context.sessionCardIndex = sessionCardIndex
        }
        emit(TelemetryEvents.impression(current, position: position, context: context), now: now)
        if let decision { emit(decision.record, now: now) }
        if current.kind.isContent { onQualifiedImpression?(FeedQualifiedImpression(scope: followScope, itemID: current.id)) }
        guard TelemetryEvents.defaultSlot(for: current.kind) == .learning else { return }
        let conceptId = current.proving?.conceptId ?? current.microLesson?.conceptId
            ?? current.quickCheck?.conceptId ?? current.sayIt?.conceptId
        let evidence = current.proving.map { [TelemetryEvents.evidenceName($0.requirement)] }
        emit(TelemetryEvents.learningCardView(kind: current.kind.rawValue, cardId: current.id,
                                                                conceptId: conceptId, evidenceKinds: evidence,
                                                                slotIndex: position), now: now)
    }

    /// The card left the screen: its impression if it qualified on the way out, then one
    /// `feed_card_exit` for a content card, or `learning_card_skip` for a learning card
    /// left unanswered. A card that never made an impression reports nothing.
    private func recordExit(_ item: FeedItem, dwell: Double, watchedSeconds: Double?, now: Date) {
        if impressions.left(item.id, now: now) { recordImpression(item, now: now) }
        guard impressions.wasImpressed(item.id), exitedCards.insert(item.id).inserted else { return }
        if item.kind.isContent {
            emit(TelemetryEvents.exit(item, dwellSeconds: dwell, watchedSeconds: watchedSeconds,
                                      deliberateReplay: deliberatelyReplayed.remove(item.id) != nil), now: now)
        } else if TelemetryEvents.defaultSlot(for: item.kind) == .learning, isAnswerable(item), !hasAnswer(item) {
            emit(TelemetryEvents.learningCardSkip(kind: item.kind.rawValue, cardId: item.id,
                                                                    dwellSeconds: dwell), now: now)
        }
    }

    /// `feed_card_action` (like, save, share, open full, not interested, and their undos).
    private func recordAction(_ action: FeedCardAction, on item: FeedItem, now: Date) {
        checkImpression(item, now: now)
        emit(TelemetryEvents.action(action, itemId: item.id), now: now)
    }

    /// `learning_card_answer` for one graded answer (a micro lesson reports each item).
    private func recordLearningAnswer(_ item: FeedItem, correct: Bool, format: AnswerFormat, conceptId: String?, now: Date) {
        composeInputsStale = true   // FE-11: the next recompose reads the store again
        checkImpression(item, now: now)
        let latency = appearedAt[item.id].map { max(0, now.timeIntervalSince($0)) }
        emit(TelemetryEvents.learningCardAnswer(
            kind: item.kind.rawValue, correct: correct, cardId: item.id, conceptId: conceptId,
            evidenceKind: TelemetryEvents.evidenceKind(for: format), latencySeconds: latency, firstTry: true), now: now)
    }

    /// Whether a learning card asks for an answer the feed can see (a catalogue speak
    /// prompt has none, so leaving it is not a skip). A Talk or Text scene left with
    /// no reply is a skip.
    private func isAnswerable(_ item: FeedItem) -> Bool {
        guard item.scriptTeaching == nil else { return false }
        switch item.kind {
        case .quickCheck, .microLesson, .talkScene, .textScene: return true
        case .speakPrompt: return item.sayIt != nil
        case .short, .clip, .news, .today, .progress: return false
        }
    }

    /// Whether the learner answered anything on this card.
    private func hasAnswer(_ item: FeedItem) -> Bool {
        quickCheckChoices[item.id] != nil || recallCheckAnswers[item.id] != nil
            || !(microLessonChoices[item.id] ?? [:]).isEmpty || !(microLessonTyped[item.id] ?? [:]).isEmpty
            || sayItResults[item.id] != nil
            || (scenes.state(for: item)?.learnerTurns ?? 0) > 0
    }
}

// MARK: - FE-11: the per-swipe recompose (build plan §2.6)

/// The insert pools and concept targets of one full compose (FE-11): the expensive store
/// reads happen once per page, and every per-swipe recompose reuses them.
nonisolated struct FeedComposeInputs: Sendable {
    var quick: [FeedItem]
    var speak: [FeedItem]
    var progress: [FeedItem]
    var scenes: [FeedItem]
    var conceptTargets: [String: ConceptTarget]
    /// FE-15: graded review cards on pack words (micro-lesson cards).
    var reviews: [FeedItem] = []
    var dayKey: String? = nil
}

extension FeedModel {
    private var lastShownIndex: Int {
        items.lastIndex { shownItemIDs.contains($0.id) } ?? -1
    }

    /// After a content card leaves: everything after the next `Tuning.feedLockedAhead` cards
    /// (prepared and playing) goes back to its pool and is re-scored and re-composed with
    /// the taste, session, flow and follows as they stand now. The insert pools and the
    /// vocabulary basis are the last full compose's (they move with answers, not swipes);
    /// the taste snapshot is fresh. Swipe animations are never blocked: the view only reads
    /// `items`, and the locked cards never change.
    fileprivate func recomposeTail(after left: FeedItem, now: Date) {
        guard isCurrentActivation, recomposesPerSwipe, hasLoaded, !isLoading,
              let previousInputs = composeInputs,
              let leftIndex = items.firstIndex(where: { $0.id == left.id }) else {
            lastRecomposeSkip = "not ready (loaded \(hasLoaded), loading \(isLoading), inputs \(composeInputs != nil))"
            return
        }
        swipesSinceInputs += 1
        // Everything after the locked cards is recomposed; a tail the flow controller (or a
        // prune) left short is filled back up to `feedRecomposeMinContent` content cards.
        var start = min(items.count, max(lastShownIndex + 1, max(leftIndex, currentIndex) + 1 + max(0, Tuning.feedLockedAhead)))
        // A profiling ask slotted into the locked cards (FE-23) is an extra card there: the
        // locked card it pushed along stays locked instead of falling into the recomposed
        // tail (it happened to learners with no placement, who get the level-band ask early).
        let lockedFrom = min(start, max(lastShownIndex + 1, max(leftIndex, currentIndex) + 1))
        start = min(items.count, start + items[lockedFrom..<start].filter(ProfilingCards.isAskCard).count)
        let started = ContinuousClock.now
        let tail = Array(items[start...])
        let removedContent = tail.filter { $0.kind.isContent }.count
        lastRecomposeSkip = nil
        items.removeSubrange(start...)
        var pooled = Set(pool.map(\.id))
        var pooledLessons = Set(microPool.map(\.id))
        for card in tail {
            if card.kind.isContent {
                if pooled.insert(card.id).inserted { pool.append(card) }
            } else if card.kind == .microLesson, card.scriptTeaching == nil,
                      !FeedFlow.isComprehensionCheck(card), !PackReview.isReviewCard(card),
                      pooledLessons.insert(card.id).inserted {
                microPool.append(card)
            }
        }
        rebuildCadence()
        var context = compositionContext(now: now)
        context.declaredInterests = store.declaredFeedInterestSeed(in: followScope)
        let inputs: FeedComposeInputs
        if composeInputsStale || swipesSinceInputs >= max(1, Tuning.feedRecomposeInputsEveryCards)
            || (readsActiveLearningTarget && previousInputs.dayKey != store.dayKey(now)) {
            // An answer moved the store (proving targets, pack words due): read the insert pools
            // again. The vocabulary basis stays the page's, so a card's zone does not flip between
            // the compose that chose it and the moment it shows (a page refreshes it).
            if readsActiveLearningTarget { applyFollows() }
            mergeMicroPacks(now: now)
            inputs = buildComposeInputs(now: now)
            composeInputs = inputs
        } else {
            inputs = previousInputs
        }
        if readsActiveLearningTarget { context.scoring = recomposeScoringInputs(now: now) }
        compose(context: context, inputs: inputs,
                maxContent: FeedComposer.tailContentTarget(removedContent: removedContent), now: now,
                afterContent: items.last?.kind.isContent ?? false)
        let d = ContinuousClock.now - started
        recomposeMillis.append(Double(d.components.seconds) * 1_000 + Double(d.components.attoseconds) / 1e15)
    }

    /// §2.6 step 1: the word taps a watched card drew against the taps the estimate expected
    /// (`FeedTapCalibration`) move τ, so a learner who knows more (or less) than the vocabulary
    /// estimate thinks gets items in their real comfort window. Selection only: no word is
    /// marked known, and a missing tap is never proof.
    fileprivate func calibrateFromTaps(_ item: FeedItem, signal: FeedSignal?, watchedSeconds: Double?, now: Date) {
        guard Tuning.feedTapCalibrationEnabled, isActiveComprehensionTarget, signal != .skippedFast,
              let basis = currentComprehensionBasis,
              let lex = item.lex ?? lexProfiles[item.id], lex.isWellFormed else { return }
        let fraction: Double
        if item.kind.isVideo {
            guard let watchedSeconds else { return }
            fraction = item.watchedFraction(seconds: watchedSeconds)
        } else {
            fraction = 1
        }
        let expected = FeedScorer.expectedUnknownTypes(lex: lex, snapshot: basis.snapshot, title: item.title)
        let delta = FeedTapCalibration.toleranceDelta(observedTaps: tapsOnCard[item.id] ?? 0,
                                                      expectedUnknownTypes: expected, watchedFraction: fraction)
        guard delta != 0 else { return }
        var taste = store.feedTaste
        taste.calibrateTolerance(by: delta, now: now)
        if taste != store.feedTaste {
            store.feedTaste = taste
            persist()
        }
    }

    /// The scorer's inputs for a recompose: a fresh taste snapshot (the swipe just taught
    /// it), the last compose's vocabulary basis (answers move it; a page refreshes it).
    private func recomposeScoringInputs(now: Date) -> FeedScoringInputs {
        guard let basis = currentComprehensionBasis else { return scoringInputs(now: now) }
        var inputs = FeedScoringInputs(taste: tasteSnapshot(now: now), tree: tasteTree, vocabulary: basis.snapshot,
                                       comprehension: basis.context, profiles: lexProfiles, config: rankerConfig,
                                       flowSuccess: flowState.successes + flowState.failures >= max(1, Tuning.feedFlowMinOutcomes)
                                          ? flowState.sessionSuccessRate : nil)
        inputs.comprehensionCache = comprehensionCache   // same basis: reuse what the last compose assessed
        return inputs
    }

    /// The composer's counters and memory, rebuilt from the cards that stay in the feed.
    private func rebuildCadence() {
        recountCadence()
        var planner = LearningPlannerSession()
        for item in items where FeedFlow.isLearning(item) {
            if let candidate = LearningCardCandidate.from(item) { planner.shown(candidate) }
        }
        cadence.planner = planner
        cadence.todayPlaced = cadence.todayPlaced || items.contains { $0.kind == .today }
    }

    /// FE-11: the composer's window memory follows the feed as it stands.
    fileprivate func resyncComposerMemory() {
        let content = items.filter { $0.kind.isContent }
        let window = max(Tuning.feedDomainWindowCards, Tuning.feedTopicRunMax, Tuning.feedNodeWindowCards, 1)
        cadence.recentMarks = content.suffix(window).compactMap { composerMarks[$0.id] }
        cadence.newsCards = content.filter { $0.kind == .news }.count
        cadence.explorationCards = content.filter { composerMarks[$0.id]?.exploration == true }.count
    }
}

// MARK: - FE-15: the first session (build plan §2.8)

extension FeedModel {
    /// A feed with nothing ever seen in this language starts the scripted first session at
    /// the learner's starter band (a declared beginner: the beginner band).
    fileprivate func beginFirstSessionIfNeeded() {
        guard firstSession == nil, !hasLoaded, FirstSession.isFirstSession(taste: store.feedTaste) else { return }
        firstSession = FirstSessionState(band: FirstSessionBand(level: store.learnerLevel))
    }

    /// Wave 5 (first open): the micro lessons the composer may place, with the very first learning
    /// card of a new learner made very easy (`FirstOpen.easyFirstPack`).
    fileprivate func firstOpenLearningCards() -> [FeedItem] {
        guard readsActiveLearningTarget else { return [] }
        return FirstOpen.learningCards(microPool, firstPending: FirstOpen.firstLearningCardPending(
            seenContent: store.feedTaste.recentlySeen.count, shown: items))
    }

    /// The starter request races `firstCardBudgetMs`: when it loses, Okiri's own cards (Today
    /// and a word pack from the shelf) show at once and the starter set follows behind them.
    fileprivate func raceFirstPage(now: Date) async {
        let done = FirstSessionRace()
        let fetching = Task {
            await self.fetchPage(now: now)
            done.finished = true
        }
        let clock = ContinuousClock()
        let deadline = clock.now.advanced(by: .milliseconds(Int64(max(0, firstCardBudgetMs))))
        await withTaskCancellationHandler {
            while acceptsResults && !done.finished && clock.now < deadline {
                try? await Task.sleep(nanoseconds: Self.raceTickNanoseconds)
            }
            guard acceptsResults else {
                fetching.cancel()
                return
            }
            if !done.finished {
                firstSessionRaceLost = true
                showOkiriCardsFirst(now: now)
            }
            await fetching.value
        } onCancel: {
            fetching.cancel()
        }
    }

    /// How often the race looks at the starter request (10 ms).
    nonisolated static let raceTickNanoseconds: UInt64 = 10_000_000

    /// Today and the first word pack on the shelf, before any content (a lost race).
    private func showOkiriCardsFirst(now: Date) {
        guard items.isEmpty else { return }
        mergeMicroPacks(now: now)
        var first: [FeedItem] = []
        if let todayCard { first.append(todayCard) }
        if readsActiveLearningTarget, let pack = microPool.first(where: {
            MicroPackFlow.isPackCard($0) && store.feedTaste.allows($0)
        }) {
            first.append(pack)
            microPool.removeAll { $0.id == pack.id }
        }
        guard !first.isEmpty else { return }
        items = first
        cadence.todayPlaced = todayCard != nil
        recountCadence()
    }

    /// A content card of the first session left: a completed clip with no word looked up is a
    /// sign the band is too low; heavy word taps say it is right.
    fileprivate func firstSessionContentLeft(_ item: FeedItem, watchedSeconds: Double?) {
        guard firstSession != nil else { return }
        let taps = tapsOnCard[item.id] ?? 0
        let completed = item.kind.isVideo && (watchedSeconds.map { item.watchedFraction(seconds: $0) } ?? 0) >= Tuning.firstSessionCompletedFraction
        if taps >= Tuning.feedFlowHardWordTaps { firstSession?.struggled() }
        firstSession?.contentLeft(completed: completed, wordTaps: taps)
    }

    /// FE-15: a graded review card counts as ONE flow outcome when it leaves (at least
    /// `packReviewFlowSuccessShare` right is a success), not one per word: a review of words
    /// met yesterday is practice, and must not read as a string of failures.
    fileprivate func packReviewLeft(_ item: FeedItem) {
        guard PackReview.isReviewCard(item) else { return }
        let score = microLessonScore(for: item)
        guard score.answered > 0 else { return }
        let share = Double(score.correct) / Double(score.answered)
        recordFlow(.answer(correct: share >= Tuning.packReviewFlowSuccessShare), onScreen: items.firstIndex { $0.id == item.id })
    }

    /// The first pack card of the first session left: aced, it is a band-up signal.
    fileprivate func firstSessionLearningLeft(_ item: FeedItem) {
        guard firstSession != nil, MicroPackFlow.isPackCard(item) else { return }
        let score = microLessonScore(for: item)
        guard score.answered > 0 else { return }
        if score.correct < score.answered { firstSession?.struggled() }
        firstSession?.packScored(correct: score.correct, total: score.total)
    }
}

// MARK: - Context signals (wave 4; pass 3 notes, 8 December 2026)

extension FeedModel {
    /// The learner's context memory for this language and the sitting's start.
    fileprivate func beginContext(now: Date) {
        if sittingStartedAt == nil { sittingStartedAt = now }
        if let defaults = store.feedCache.defaults { contextMemory = FeedContextMemory.load(language: language.code, defaults: defaults) }
        if connectivity == nil { FeedConnectivityMonitor.shared.start() }
    }

    /// The context bucket of this moment (the place and motion labels only with permission:
    /// `contextSignals`, set by the app).
    func contextKey(now: Date) -> FeedContextKey {
        FeedContextKey(date: now, calendar: store.calendar, place: contextSignals.place, motion: contextSignals.motion)
    }

    /// The tilt for this moment (`FeedContextTilt.make`).
    fileprivate func currentContextTilt(now: Date) -> FeedContextTilt {
        guard contextEnabled else { return .neutral }   // the learner's switch
        let minutes = sittingStartedAt.map { max(0, now.timeIntervalSince($0)) / 60 } ?? 0
        return FeedContextTilt.make(memory: contextMemory, key: contextKey(now: now),
                                    connectivity: connectivity ?? FeedConnectivityMonitor.shared.connectivity,
                                    sessionMinutes: minutes)
    }

    /// The learner's "Fit the feed to the moment" switch (`FeedContextPreference`).
    var contextEnabled: Bool { FeedContextPreference.isEnabled(defaults: store.feedCache.defaults ?? .standard) }

    fileprivate func contextContentLeft(_ item: FeedItem, signal: FeedSignal?, watchedSeconds: Double?, now: Date) {
        guard contextEnabled else { return }
        let completed: Bool
        if item.kind.isVideo {
            completed = (watchedSeconds.map { item.watchedFraction(seconds: $0) } ?? 0) >= Tuning.firstSessionCompletedFraction
        } else {
            completed = signal != .skippedFast
        }
        contextMemory.contentCard(kind: item.kind, completed: completed, in: contextKey(now: now))
        saveContextMemory()
    }

    fileprivate func contextLearningLeft(_ item: FeedItem, now: Date) {
        guard contextEnabled, FeedFlow.isLearning(item), isAnswerable(item) else { return }
        contextMemory.learningCard(answered: hasAnswer(item), in: contextKey(now: now))
        saveContextMemory()
    }

    private func saveContextMemory() {
        if let defaults = store.feedCache.defaults { contextMemory.save(language: language.code, defaults: defaults) }
    }

    /// "Reset what it learned" also forgets the context habits.
    func resetContextMemory() {
        contextMemory = FeedContextMemory()
        if let defaults = store.feedCache.defaults { FeedContextMemory.reset(language: language.code, defaults: defaults) }
    }
}

// MARK: - FE-23 Progressive profiling: the ask card's place (the rest is FeedProfiling.swift)

extension FeedModel {
    /// The store, for the profile and the asks (FeedProfiling.swift).
    var profilingStore: AppStore { store }

    /// Put an ask card right after the card on screen: the learner meets it when the card they
    /// are on ends, so it is never over a playing video and never before playback. Inside the
    /// locked cards, so a recompose keeps it. False when the feed is not ready or already holds it.
    func placeProfilingCard(_ card: FeedItem, after left: FeedItem) -> Bool {
        guard acceptsResults, selection.isDefault, hasLoaded, !items.contains(where: { $0.id == card.id }) else { return false }
        let anchor = max(currentIndex, items.firstIndex(where: { $0.id == left.id }) ?? currentIndex)
        let index = min(items.count, max(lastShownIndex + 1, anchor + 2))
        items.insert(card, at: index)
        return true
    }
}

/// FE-15: whether the starter request has answered (read by the race on the main actor).
@MainActor
final class FirstSessionRace {
    var finished = false
}
