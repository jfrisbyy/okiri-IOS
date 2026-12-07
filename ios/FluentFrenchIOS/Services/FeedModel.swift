//
//  FeedModel.swift
//  FluentFrenchIOS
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
//  them. Quick checks stay casual: no review is written.
//
//  The view reports events (a card appeared or disappeared, playback started or
//  stopped, a button was tapped); every decision about them is made here.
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
    /// Transcript and clip-window state per card id.
    private(set) var preparation: [String: FeedPreparation] = [:]
    /// Transcript lines in the feed language per card id (subtitles).
    private(set) var subtitles: [String: [TranscriptSegment]] = [:]
    /// The option the learner picked per quick-check card id.
    private(set) var quickCheckChoices: [String: Int] = [:]
    /// The option picked per micro-lesson card id, per item index.
    private(set) var microLessonChoices: [String: [Int: Int]] = [:]
    /// True when the cards on screen came from the device cache and a fresh page
    /// is still loading behind them.
    private(set) var isShowingCachedPage = false
    /// Index of the card on screen, as last reported.
    private(set) var currentIndex: Int = 0

    @ObservationIgnored private let store: AppStore
    @ObservationIgnored private let sources: FeedSources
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
    /// Foreground video time since the last credit.
    @ObservationIgnored private var watchSession: ActivitySession? = nil
    /// Today's card, built once per load from the store.
    @ObservationIgnored private var todayCard: FeedItem? = nil
    /// Micro lessons prepared for this load (the selector's top concepts).
    @ObservationIgnored private var microPool: [FeedItem] = []
    /// The micro lessons' seeded shuffles (distractor order).
    @ObservationIgnored private var microRandom: LessonRandom

    init(store: AppStore, language: FeedLanguage = .french, sources: FeedSources = .live, seed: UInt64? = nil) {
        self.store = store
        self.language = language
        self.sources = sources
        self.ranker = FeedRanker(seed: seed)
        self.insertRandom = LessonRandom(seed: seed.map { $0 &+ 1 })
        self.microRandom = LessonRandom(seed: seed.map { $0 &+ 2 })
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
        await loadFirstPage(now: now, useCache: true)
    }

    private func loadFirstPage(now: Date, useCache: Bool) async {
        guard !hasLoaded, !isLoading else { return }
        preparePracticeCards(now: now)
        if useCache {
            let cached = store.feedCache.load(language: language, now: now)
            if !cached.isEmpty {
                pool = cached
                composePage(now: now)
                if items.contains(where: { $0.kind.isContent }) {
                    hasLoaded = true
                    isShowingCachedPage = true
                    // The fresh page joins the pool behind the cached cards.
                    await fetchPage()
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
        await fetchPage()
        composePage(now: now)
        hasLoaded = true
        isExhausted = !items.contains { $0.kind.isContent }
        saveCache(now: now)
    }

    /// Start over: a fresh first page (pull to refresh). Session quota spent stays spent.
    func refresh(now: Date = Date()) async {
        guard !isLoading else { return }
        items = []
        pool = []
        cadence = FeedCadence()
        chartTokens = [:]
        page = 0
        preparation = [:]
        subtitles = [:]
        quickCheckChoices = [:]
        microLessonChoices = [:]
        currentIndex = 0
        isExhausted = false
        hasLoaded = false
        await loadFirstPage(now: now, useCache: false)
    }

    /// Compose (and fetch, when the pool runs low) the next page once the card
    /// on screen is within `Tuning.feedLoadMoreThreshold` of the end.
    func loadMoreIfNeeded(currentIndex index: Int, now: Date = Date()) async {
        currentIndex = max(0, index)
        guard hasLoaded, !isLoading, !isExhausted else { return }
        guard index >= items.count - Tuning.feedLoadMoreThreshold else { return }
        let before = items.count
        let taste = store.feedTaste
        let usable = pool.filter { taste.allows($0) && !taste.hasSeen($0.id) }.count
        if usable < Tuning.feedPageSize { await fetchPage() }
        composePage(now: now)
        if items.count == before { isExhausted = true }
        saveCache(now: now)
    }

    private func fetchPage() async {
        isLoading = true
        defer { isLoading = false }
        let allowance = max(0, min(Tuning.feedShortsSearchesPerLoad, Tuning.feedShortsSearchSessionCap - shortsSearchesUsed))
        let request = FeedSourceRequest(
            language: language,
            page: page,
            chartTokens: chartTokens,
            shortsSearches: store.feedTaste.isHidden(.short) ? 0 : allowance,
            shortsQueryOffset: shortsQueryOffset
        )
        let batch = await sources.fetch(request)
        page += 1
        chartTokens = batch.chartTokens
        shortsSearchesUsed += batch.shortsSearchesUsed
        shortsQueryOffset += batch.shortsSearchesUsed
        if request.page == 0 || batch.videoFailure != nil { videoFailure = batch.videoFailure }
        if request.page == 0 || batch.newsFailure != nil { newsFailure = batch.newsFailure }
        var known = Set(items.map { $0.id })
        known.formUnion(pool.map { $0.id })
        pool += batch.items.filter { known.insert($0.id).inserted }
    }

    private func composePage(now: Date) {
        let context = FeedRankContext(level: store.learnerLevel, taste: store.feedTaste, now: now,
                                      watchingUnlocked: isWatchingUnlocked, language: language)
        let quick = FeedInserts.quickChecks(from: store.gaps, language: language,
                                            limit: Tuning.feedQuickCheckPoolSize, rng: &insertRandom)
        let speak = FeedInserts.speakPrompts(level: store.learnerLevel, stretch: store.feedTaste.stretch,
                                             language: language, rng: &insertRandom)
        let progress = progressCards(now: now)
        let composition = ranker.compose(candidates: pool, quickChecks: quick, speakPrompts: speak,
                                         context: context, cadence: cadence, maxContent: Tuning.feedPageSize,
                                         excluding: Set(items.map { $0.id }),
                                         today: todayCard, microLessons: microPool, progress: progress)
        items += composition.items
        cadence = composition.cadence
        let used = Set(composition.items.map { $0.id })
        pool.removeAll { used.contains($0.id) }
        microPool.removeAll { used.contains($0.id) }
    }

    // MARK: - Practice cards (Today, micro lessons, progress)

    /// Build the Today card and the micro lessons once per load, and set the
    /// level baseline the first time the feed sees the learner.
    private func preparePracticeCards(now: Date) {
        let snapshot = store.feedPracticeSnapshot(now: now)
        todayCard = FeedPractice.todayItem(snapshot, language: language)
        if store.feedTaste.levelBaseline == nil {
            var taste = store.feedTaste
            taste.levelBaseline = snapshot.level
            store.feedTaste = taste
            persist()
        }
        let lessons = store.feedMicroLessons(limit: Tuning.feedMicroLessonPoolSize, now: now, rng: &microRandom)
        microPool = lessons.map { lesson in
            FeedPractice.microItem(lesson, level: store.concept(lesson.conceptId)?.cefrLevel,
                                   dayKey: snapshot.dayKey, language: language)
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
        store.feedCache.save(items, from: currentIndex, language: language, now: now)
    }

    /// Save the cache now (the view calls this when the app leaves the foreground).
    func persistCache(now: Date = Date()) {
        guard hasLoaded else { return }
        saveCache(now: now)
    }

    // MARK: - Clips and subtitles

    /// Prepare the video cards from the one on screen to `Tuning.feedPrepareAhead` ahead.
    func prepareAhead(currentIndex index: Int) async {
        guard !items.isEmpty else { return }
        let lower = min(max(0, index), items.count - 1)
        let upper = min(items.count - 1, lower + max(0, Tuning.feedPrepareAhead))
        let targets = items[lower...upper].filter { $0.kind.isVideo && preparation[$0.id] == nil }
        await withTaskGroup(of: Void.self) { group in
            for item in targets {
                group.addTask { await self.prepareClip(for: item) }
            }
        }
    }

    /// Fetch the transcript of a video card (once), keep its feed-language lines
    /// as subtitles, and choose a clip's window with `ClipFinder`. A video that
    /// may only play with target-language captions is dropped when they are not
    /// there; any other clip falls back to `ClipFinder.fallbackWindow`.
    func prepareClip(for item: FeedItem) async {
        guard let video = item.video, preparation[item.id] == nil else { return }
        let id = item.id
        preparation[id] = .loading
        let result = await sources.transcript(video.videoId)
        switch result {
        case .segments(let segments, let lineLanguage, _):
            let inTarget = language.accepts(lineLanguage)
            if video.requiresTargetTranscript && !inTarget {
                drop(id)
                return
            }
            if inTarget { subtitles[id] = segments }
            if !video.isShort {
                setWindow(ClipFinder.bestWindow(segments: segments, durationSeconds: video.durationSeconds), for: id)
            }
        case .noCaptions, .unavailable:
            if video.requiresTargetTranscript {
                drop(id)
                return
            }
            if !video.isShort { setWindow(ClipFinder.fallbackWindow(durationSeconds: video.durationSeconds), for: id) }
        }
        preparation[id] = .ready
    }

    private func setWindow(_ window: ClipWindow, for id: String) {
        guard let index = items.firstIndex(where: { $0.id == id }), var video = items[index].video else { return }
        video.clipStart = window.start
        video.clipEnd = window.end
        items[index].video = video
    }

    /// A card that cannot play: removed when it is still ahead of the learner.
    private func drop(_ id: String) {
        preparation[id] = .unavailable
        pool.removeAll { $0.id == id }
        if let index = items.firstIndex(where: { $0.id == id }), index > currentIndex {
            items.remove(at: index)
        }
    }

    // MARK: - Card lifecycle

    /// A card came on screen: it counts as seen. A level-up card moves the level
    /// baseline, so the same level is never celebrated twice.
    func cardDidAppear(_ item: FeedItem, now: Date = Date()) {
        appearedAt[item.id] = now
        if let index = items.firstIndex(where: { $0.id == item.id }) { currentIndex = index }
        var taste = store.feedTaste
        taste.markSeen(item.id)
        if case .levelUp(let level)? = item.progress?.moment { taste.levelBaseline = level }
        store.feedTaste = taste
        persist()
    }

    /// A card left the screen after `watchedSeconds` of playback (videos): a fast
    /// skip or the watched fraction becomes a signal (`FeedSignal.onExit`).
    func cardDidDisappear(_ item: FeedItem, watchedSeconds: Double? = nil, now: Date = Date()) {
        guard let appeared = appearedAt.removeValue(forKey: item.id) else { return }
        let current = self.item(id: item.id) ?? item
        let dwell = max(0, now.timeIntervalSince(appeared))
        if let signal = FeedSignal.onExit(item: current, dwellSeconds: dwell, watchedSeconds: watchedSeconds) {
            record(signal, for: current)
        }
    }

    // MARK: - Watching credit

    /// The active card's video started (or resumed) playing in the foreground.
    func playbackDidStart(now: Date = Date()) {
        if watchSession == nil {
            watchSession = ActivitySession(modality: .watching, startedAt: now)
        } else {
            watchSession?.resume(at: now)
        }
    }

    /// The video paused, scrolled away or the app left the foreground.
    func playbackDidStop(now: Date = Date()) {
        watchSession?.pause(at: now)
    }

    /// Credit the foreground video time gathered so far to Watching through the
    /// store's activity credit (feed closed, tab changed, app backgrounded).
    /// Returns the minutes credited.
    @discardableResult
    func flushWatchCredit(now: Date = Date()) -> Int {
        guard var session = watchSession else { return 0 }
        session.pause(at: now)
        watchSession = nil
        return store.creditActivity(.watching, activeSeconds: session.activeSeconds(at: now), now: now)
    }

    // MARK: - Signals

    /// Apply one signal to the learner's taste and persist it.
    func record(_ signal: FeedSignal, for item: FeedItem) {
        var taste = store.feedTaste
        taste.record(signal, item: item)
        store.feedTaste = taste
        persist()
    }

    func isLiked(_ item: FeedItem) -> Bool { store.feedTaste.isLiked(item.id) }

    /// Like or unlike: a private signal, never a count.
    func toggleLike(_ item: FeedItem) {
        record(isLiked(item) ? .unliked : .liked, for: item)
    }

    func isSaved(_ item: FeedItem) -> Bool { store.savedFeedItems.contains { $0.id == item.id } }

    /// Save to (or remove from) the Profile grid, newest first, capped at `Tuning.feedSavedCap`.
    func toggleSave(_ item: FeedItem, now: Date = Date()) {
        let current = self.item(id: item.id) ?? item
        if isSaved(current) {
            store.savedFeedItems.removeAll { $0.id == current.id }
            record(.unsaved, for: current)
        } else {
            var saved = store.savedFeedItems
            saved.insert(SavedFeedItem(item: current, savedAt: now), at: 0)
            if saved.count > Tuning.feedSavedCap { saved.removeLast(saved.count - Tuning.feedSavedCap) }
            store.savedFeedItems = saved
            record(.saved, for: current)
        }
    }

    /// Remove a saved card (Profile grid), without a taste signal.
    func removeSaved(id: String) {
        store.savedFeedItems.removeAll { $0.id == id }
        persist()
    }

    /// "Not interested": the creator is turned down, the topic drops, and
    /// upcoming cards the taste no longer allows leave the feed.
    func notInterested(_ item: FeedItem) {
        record(.notInterested, for: item)
        pruneUpcoming()
    }

    /// The learner opened the full video or article.
    func openedFull(_ item: FeedItem) { record(.openedFull, for: item) }

    /// The learner looked up a subtitle word.
    func lookedUpWord(on item: FeedItem) { record(.lookedUpWord, for: item) }

    // MARK: - Quick checks

    /// Record the learner's pick (once per card). Returns whether it was right,
    /// nil when the card is not a quick check, already answered, or the index is
    /// out of range. Quick checks stay casual: the answer is not written to the
    /// review schedule (an out-of-schedule FSRS write would stretch intervals on
    /// words that are not due); it only counts the day toward the streak (pass 2).
    @discardableResult
    func answerQuickCheck(_ item: FeedItem, optionIndex: Int, now: Date = Date()) -> Bool? {
        guard let check = item.quickCheck, quickCheckChoices[item.id] == nil,
              check.options.indices.contains(optionIndex) else { return nil }
        quickCheckChoices[item.id] = optionIndex
        store.recordLearningActivity(now: now)
        return check.isCorrect(optionIndex)
    }

    func quickCheckChoice(for item: FeedItem) -> Int? { quickCheckChoices[item.id] }

    // MARK: - Micro lessons

    /// Record the learner's pick on one micro-lesson item (once per item) through
    /// the store's lesson evidence API (`recordAnswer`, first try, not a check-in),
    /// count the day toward the streak, and log a miss in the mistakes list as a
    /// lesson does. Returns whether it was
    /// right; nil when the card is not a micro lesson, the item was answered, or
    /// an index is out of range.
    @discardableResult
    func answerMicroLesson(_ item: FeedItem, itemIndex: Int, optionIndex: Int, now: Date = Date()) -> Bool? {
        guard let lesson = (self.item(id: item.id) ?? item).microLesson,
              lesson.items.indices.contains(itemIndex) else { return nil }
        let question = lesson.items[itemIndex]
        guard question.options.indices.contains(optionIndex),
              microLessonChoices[item.id]?[itemIndex] == nil else { return nil }
        microLessonChoices[item.id, default: [:]][itemIndex] = optionIndex
        let correct = question.isCorrect(optionIndex)
        store.recordAnswer(gapId: question.gapId, correct: correct, format: question.kind.answerFormat,
                           firstTry: true, isCheckIn: false, now: now)
        store.recordLearningActivity(now: now)
        if !correct, let gap = store.gaps.first(where: { $0.id == question.gapId }) {
            let logged = FeedPractice.loggedPair(for: question, gap: gap, optionIndex: optionIndex)
            store.recordError(gap: gap, userAnswer: logged.given, correctAnswer: logged.correct, now: now)
        }
        return correct
    }

    /// The option picked on one micro-lesson item, nil until answered.
    func microLessonChoice(for item: FeedItem, itemIndex: Int) -> Int? {
        microLessonChoices[item.id]?[itemIndex]
    }

    /// How the learner is doing on a micro-lesson card.
    func microLessonScore(for item: FeedItem) -> FeedMicroScore {
        let lesson = (self.item(id: item.id) ?? item).microLesson
        let choices = microLessonChoices[item.id] ?? [:]
        let correct = choices.filter { index, choice in
            lesson?.items.indices.contains(index) == true && lesson?.items[index].isCorrect(choice) == true
        }.count
        return FeedMicroScore(correct: correct, answered: choices.count, total: lesson?.items.count ?? 0)
    }

    // MARK: - Settings

    func isHidden(_ kind: FeedKind) -> Bool { store.feedTaste.isHidden(kind) }

    /// Turn a card kind off or on. Upcoming cards of a hidden kind leave the feed.
    /// The Today card cannot be hidden.
    func setHidden(_ kind: FeedKind, _ hidden: Bool) {
        guard kind.isHideable else { return }
        var taste = store.feedTaste
        if hidden { taste.hiddenKinds.insert(kind) } else { taste.hiddenKinds.remove(kind) }
        store.feedTaste = taste
        persist()
        if hidden { pruneUpcoming() } else if isExhausted { isExhausted = false }
    }

    /// "Stretch me" (true) or "At my level" (false); applies from the next page.
    var stretch: Bool { store.feedTaste.stretch }

    func setStretch(_ on: Bool) {
        var taste = store.feedTaste
        taste.stretch = on
        store.feedTaste = taste
        persist()
    }

    /// "What it learned about you", strongest first.
    var learnedTopics: [FeedTopicAffinity] { store.feedTaste.learnedTopics }

    /// Forget what the feed learned (settings stay).
    func resetTaste() {
        var taste = store.feedTaste
        taste.reset()
        store.feedTaste = taste
        persist()
    }

    /// Saved cards for the Profile grid, newest first.
    var savedItems: [SavedFeedItem] { store.savedFeedItems }

    // MARK: - Helpers

    private func pruneUpcoming() {
        let taste = store.feedTaste
        items = items.enumerated()
            .filter { $0.offset <= currentIndex || taste.allows($0.element) }
            .map { $0.element }
        pool.removeAll { !taste.allows($0) }
    }

    /// Feed state is local only (not in the cloud snapshot yet): no sync clock bump.
    private func persist() {
        store.save(pushToCloud: false)
    }
}
