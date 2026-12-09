//
//  SmartSearchModel.swift
//  Okiri
//
//  The smart search screen's state and order of work (docs/smart-search.md). It
//  decides; the views only draw and report taps.
//
//  A search:
//    1. the query is cleaned and classified on the device (`SmartSearchIntentClassifier`);
//    2. it is remembered in the on-device history (`SearchHistory`);
//    3. the instant sources answer at once: the top answer starts (translation, meaning,
//       concept, Library matches) and the Library and lesson rows are merged;
//    4. the network sources start together: videos (`search`), news and posts
//       (`originals` by the query's topic nodes) and the web (`web-search`, slowest,
//       which also brings a topic search's AI answer). Each merges as it lands; the
//       Best match is decided once the videos have answered, so web rows stream into
//       the list without replacing it;
//    5. the shimmer shows for at least `smartSearchShimmerMinSeconds`, and until there
//       is something to show (or the videos have answered).
//  When the learner searches again or closes the screen, the search becomes a taste
//  signal (`SearchTaste`): the topics of the rows they opened (else the top shown) raise
//  For you, and `search_submit` is recorded with ids only, never the text.
//

import Foundation
import Observation

@MainActor
@Observable
final class SmartSearchModel {
    enum Phase: Equatable {
        /// Nothing submitted: the recent searches.
        case history
        /// The shimmer.
        case loading
        /// The page.
        case results
    }

    enum WebState: Equatable {
        case idle, loading, done
        case unavailable(SmartSearchUnavailable)
    }

    enum Account: Equatable {
        case guest
        case signedIn(String)
        case unavailable
    }

    struct Context: Equatable {
        let language: TargetLanguageConfig
        let level: CEFRLevel
        let account: Account
        let recordOwner: String?
    }

    private struct Request: Equatable {
        let generation: Int
        let context: Context
        let installId: String
    }

    /// What the field holds.
    var text: String = ""
    private(set) var phase: Phase = .history
    private(set) var page: SmartSearchPage? = nil
    private(set) var topAnswer: SmartSearchTopAnswer? = nil
    private(set) var webState: WebState = .idle
    private(set) var videosDone = false
    private(set) var generation = 0
    /// Recent searches for the current target language, newest first.
    private(set) var recent: [SearchHistoryEntry] = []

    @ObservationIgnored private let store: AppStore
    @ObservationIgnored private let sources: SmartSearchSources
    @ObservationIgnored private let historyStore: SearchHistoryStore
    @ObservationIgnored private let tree: FeedTopicTree
    @ObservationIgnored private let clock: () -> Date
    @ObservationIgnored private let account: () -> Account
    @ObservationIgnored private var observedContext: Context?
    @ObservationIgnored private var request: Request?
    @ObservationIgnored private var isClosed = false
    @ObservationIgnored private var tasks: [Task<Void, Never>] = []
    @ObservationIgnored private var opened: [SmartSearchResult] = []
    /// The submitted search not yet turned into a taste signal.
    @ObservationIgnored private var pendingSignal = false
    @ObservationIgnored private var startedAt = Date.distantPast
    @ObservationIgnored private var shimmerElapsed = false

    init(store: AppStore,
         sources: SmartSearchSources = LiveSmartSearchSources(),
         historyStore: SearchHistoryStore = SearchHistoryStore(),
         tree: FeedTopicTree = .bundled,
         account: @escaping () -> Account = { .guest },
         clock: @escaping () -> Date = { Date() }) {
        self.store = store
        self.sources = sources
        self.historyStore = historyStore
        self.tree = tree
        self.account = account
        self.clock = clock
        observedContext = currentContext
        reloadHistory()
    }

    var currentContext: Context? {
        let actor = account()
        let owner = store.lastSignedInUserId
        switch actor {
        case .unavailable: return nil
        case .guest where owner != nil: return nil
        case .signedIn(let id) where id != owner: return nil
        default: break
        }
        return Context(language: store.currentTargetLanguage, level: store.learnerLevel,
                       account: actor, recordOwner: owner)
    }

    /// Forget the page and its unfinished feedback when its account, target or level changes.
    func synchronizeContext() {
        let current = currentContext
        guard current != observedContext else { return }
        observedContext = current
        resetSearch()
        text = ""
        reloadHistory()
    }

    /// The intent of the current page (nil before a search).
    var intent: SmartSearchIntent? { page?.intent }

    /// Whether the query is long enough to search.
    var canSubmit: Bool {
        currentContext != nil && SmartSearchText.clean(text).count >= Tuning.smartSearchMinQueryChars
    }

    // MARK: Searching

    /// Search what the field holds (or `query`, a tapped recent search).
    func submit(_ query: String? = nil, now: Date? = nil) {
        synchronizeContext()
        guard !isClosed, let context = currentContext else { return }
        if let query { text = query }
        let clean = String(SmartSearchText.clean(text).prefix(Tuning.smartSearchMaxQueryChars))
        guard clean.count >= Tuning.smartSearchMinQueryChars else { return }
        let started = now ?? clock()
        finishSearch(now: started)
        resetSearch()
        let request = Request(generation: generation, context: context, installId: store.telemetry.installId)
        self.request = request

        let intent = SmartSearchIntentClassifier.classify(clean, context: intentContext(language: context.language))
        historyStore.update { $0.record(query: clean, languageCode: context.language.code, now: started) }
        reloadHistory()

        var page = SmartSearchPage(query: clean, intent: intent)
        let library = SmartSearchLocal.library(query: clean, cards: store.gaps, clips: store.savedFeedItems)
        let lessons = SmartSearchLocal.lessons(query: clean, concepts: store.libraryConcepts, intent: intent)
        page.receive(library + lessons, from: Source.device)
        self.page = page
        topAnswer = Self.instantTopAnswer(intent: intent, library: library)
        opened = []
        pendingSignal = true
        videosDone = false
        webState = .loading
        phase = .loading
        startedAt = started

        startVideos(clean, request: request)
        startNews(clean, request: request)
        startWeb(clean, intent: intent, request: request)
        tasks.append(Task { [weak self] in
            try? await Task.sleep(nanoseconds: UInt64(Tuning.smartSearchShimmerMinSeconds * 1_000_000_000))
            guard !Task.isCancelled, let self, self.accepts(request) else { return }
            self.shimmerElapsed = true
            self.revealIfReady()
        })
    }

    /// The top answer that needs no network source to start (its card loads its own content).
    static func instantTopAnswer(intent: SmartSearchIntent, library: [SmartSearchResult]) -> SmartSearchTopAnswer? {
        switch intent {
        case .translation(let english): return .translation(english: english)
        case .meaning(let term): return .meaning(term: term)
        case .concept(let id): return .concept(conceptId: id)
        case .library: return library.isEmpty ? nil : .library(library)
        case .topic: return nil
        }
    }

    private enum Source {
        static let device = "0-device"
        static let videos = "1-videos"
        static let news = "2-news"
        static let web = "3-web"
    }

    private func startVideos(_ query: String, request: Request) {
        let sources = self.sources
        tasks.append(Task { [weak self] in
            guard !Task.isCancelled, self?.accepts(request) == true else { return }
            let rows = await sources.videos(query: query, languageCode: request.context.language.code,
                                            installId: request.installId)
            guard !Task.isCancelled, let self, self.accepts(request) else { return }
            self.page?.receive(rows, from: Source.videos)
            self.page?.lockBestMatch()
            self.videosDone = true
            self.revealIfReady()
        })
    }

    private func startNews(_ query: String, request: Request) {
        let ids = SmartSearchTopicMatch.nodes(for: query, in: tree)
        guard !ids.isEmpty else { return }
        let sources = self.sources
        tasks.append(Task { [weak self] in
            guard !Task.isCancelled, self?.accepts(request) == true else { return }
            let rows = await sources.originals(topicIds: ids)
            guard !Task.isCancelled, let self, self.accepts(request) else { return }
            self.page?.receive(rows, from: Source.news)
            self.revealIfReady()
        })
    }

    private func startWeb(_ query: String, intent: SmartSearchIntent, request: Request) {
        let sources = self.sources
        tasks.append(Task { [weak self] in
            guard !Task.isCancelled, self?.accepts(request) == true else { return }
            let outcome = await sources.web(query: query, languageCode: request.context.language.code,
                                             level: request.context.level, answer: intent.wantsAIAnswer,
                                             installId: request.installId)
            guard !Task.isCancelled, let self, self.accepts(request) else { return }
            switch outcome {
            case .results(let rows, let answer):
                self.page?.receive(rows, from: Source.web)
                if self.topAnswer == nil, let answer { self.topAnswer = .ai(answer) }
                self.webState = .done
            case .unavailable(let reason):
                self.webState = .unavailable(reason)
            }
            self.revealIfReady()
        })
    }

    /// Leave the shimmer once it has shown long enough AND there is something to show
    /// (a top answer, any row) or the videos have answered (an honest empty page).
    private func revealIfReady() {
        guard phase == .loading else { return }
        let longEnough = shimmerElapsed || clock().timeIntervalSince(startedAt) >= Tuning.smartSearchShimmerMinSeconds
        let hasSomething = topAnswer != nil || !(page?.ranked.isEmpty ?? true)
        guard longEnough, hasSomething || videosDone else { return }
        phase = .results
    }

    private func accepts(_ request: Request) -> Bool {
        synchronizeContext()
        return !isClosed && self.request == request
    }

    // MARK: Filter and taps

    func setFilter(_ kind: SmartSearchKind?) {
        synchronizeContext()
        page?.filter = kind
    }

    /// Recheck a rendered action against the current page before presenting it.
    func canOpen(_ row: SmartSearchResult, generation: Int) -> Bool {
        synchronizeContext()
        return !isClosed && self.generation == generation && phase == .results
            && page?.ranked.contains(row) == true
    }

    func canOpen(_ source: SmartSearchSource, generation: Int) -> Bool {
        synchronizeContext()
        guard !isClosed, self.generation == generation, phase == .results,
              case .ai(let answer) = topAnswer else { return false }
        return answer.sources.contains(source)
    }

    /// Count a row only after the opener successfully presents its destination.
    func didOpen(_ row: SmartSearchResult, generation: Int) {
        guard canOpen(row, generation: generation) else { return }
        if !opened.contains(where: { $0.id == row.id }) { opened.append(row) }
    }

    /// Back to the recent searches (the field was cleared).
    func showHistory(now: Date? = nil) {
        synchronizeContext()
        finishSearch(now: now ?? clock())
        resetSearch()
        reloadHistory()
    }

    /// The screen is closing.
    func close(now: Date? = nil) {
        synchronizeContext()
        finishSearch(now: now ?? clock())
        isClosed = true
        resetSearch()
    }

    // MARK: History

    func removeHistory(_ entry: SearchHistoryEntry) {
        historyStore.update { $0.remove(id: entry.id) }
        reloadHistory()
    }

    /// Clear every search and the topics searches raised.
    func clearHistory() {
        historyStore.update { $0.clear() }
        reloadHistory()
    }

    private func reloadHistory() {
        recent = currentContext.map { historyStore.load().recent(languageCode: $0.language.code) } ?? []
    }

    // MARK: Taste signal (FE-16)

    /// Turn the current search into a taste signal, once.
    private func finishSearch(now: Date) {
        guard pendingSignal, phase == .results, let request, request.context == currentContext,
              let page else { return }
        pendingSignal = false
        let topics = SearchTaste.topics(opened: opened, shown: page.shown, tree: tree)
        if !topics.isEmpty {
            var taste = store.feedTaste
            SearchTaste.apply(topics, to: &taste, tree: tree, now: now)
            store.feedTaste = taste
            store.save(pushToCloud: false)
            historyStore.update { $0.addTopics(topics.map(\.id), now: now) }
        }
        store.telemetry.record(SearchTaste.event(intent: page.intent, resultCount: page.shown.count, topics: topics),
                               language: request.context.language.code, now: now)
    }

    // MARK: Context

    private func intentContext(language: TargetLanguageConfig) -> SmartSearchIntentContext {
        var saved = Set<String>()
        var known = Set<String>()
        for gap in store.gaps where !gap.isProbe {
            let key = SmartSearchText.fold(gap.frenchWord)
            known.insert(key)
            if gap.sourceType != .foundation { saved.insert(key) }
        }
        return SmartSearchIntentContext(
            targetLanguageName: language.displayName,
            concepts: store.libraryConcepts.map { SmartSearchConceptName(id: $0.id, name: $0.name) },
            savedKeys: saved,
            knownTargetWords: known)
    }

    private func resetSearch() {
        generation += 1
        request = nil
        tasks.forEach { $0.cancel() }
        tasks = []
        opened = []
        pendingSignal = false
        shimmerElapsed = false
        page = nil
        topAnswer = nil
        webState = .idle
        videosDone = false
        phase = .history
    }
}
