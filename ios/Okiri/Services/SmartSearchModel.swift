//
//  SmartSearchModel.swift
//  Okiri
//
//  The smart search screen's state and order of work (docs/smart-search.md). It
//  decides; the views only draw and report taps.
//
//  Each request captures the current account, target, resource and level. Explicit
//  personal searches have local history and may create qualified taste feedback.
//  Committed drafts can preview local matches. Exact tags and class searches use
//  only the typed catalogue, which also rechecks every catalogue destination.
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

    enum CatalogueState: Equatable {
        case idle, loading, ready, empty, unsupported, unavailable, forbidden, limited

        var canRetry: Bool { self == .unavailable || self == .forbidden || self == .limited }
    }

    struct CatalogueTopic: Identifiable, Equatable {
        let hit: SmartSearchCatalogueHit
        let items: [SmartSearchCatalogueHit]
        var id: SmartSearchCatalogueTarget { hit.target }
    }

    /// A presentation ticket for a source that was revalidated after the learner tapped it.
    struct CatalogueSource: Identifiable, Equatable, Sendable {
        let id = UUID()
        let ref: SourceRef
        let context: Context
        let parentTopic: SmartSearchCatalogueTarget?
        let countryCode: String?
        let installId: String
    }

    enum Account: Equatable, Sendable {
        case guest
        case signedIn(String)
        case unavailable
    }

    /// Supplied by the host from effective scope. A typed query cannot select a resource.
    enum Resource: Equatable, Sendable {
        case personal
        case classCatalogue(id: String)
        case unavailable
    }

    struct Context: Equatable, Sendable {
        let language: TargetLanguageConfig
        let nativeCode: String
        let level: CEFRLevel
        let account: Account
        let recordOwner: String?
        let resource: Resource

        var historyScope: SearchHistoryScope? {
            guard resource == .personal else { return nil }
            return SearchHistoryScope(accountID: recordOwner, languageCode: language.code)
        }

        var catalogueScope: SmartSearchCatalogueScope {
            if case .classCatalogue(let id) = resource { return .class(id: id) }
            return .personal
        }
    }

    private struct Request: Equatable {
        let id = UUID()
        let generation: Int
        let context: Context
        let query: String
        let installId: String
    }

    /// What the field holds.
    var text: String = ""
    private(set) var phase: Phase = .history
    private(set) var page: SmartSearchPage? = nil
    private(set) var topAnswer: SmartSearchTopAnswer? = nil
    private(set) var webState: WebState = .idle
    /// An explicit choice scoped to this open Search screen and account, never persisted.
    private(set) var webSearchEnabled = false
    private(set) var videosDone = false
    private(set) var generation = 0
    private(set) var catalogueOnly = false
    private(set) var catalogueState: CatalogueState = .idle
    private(set) var catalogueHits: [SmartSearchCatalogueHit] = []
    private(set) var catalogueTopic: CatalogueTopic?
    private(set) var catalogueSource: CatalogueSource?
    private(set) var catalogueActionUnavailable = false
    /// Recent searches for the current target language, newest first.
    private(set) var recent: [SearchHistoryEntry] = []

    @ObservationIgnored private let store: AppStore
    @ObservationIgnored private let sources: SmartSearchSources
    @ObservationIgnored private let catalogueSources: (any SmartSearchTypedSources)?
    @ObservationIgnored private let historyStore: SearchHistoryStore
    @ObservationIgnored private let tree: FeedTopicTree
    @ObservationIgnored private let clock: () -> Date
    @ObservationIgnored private let account: () -> Account
    @ObservationIgnored private let resource: () -> Resource
    @ObservationIgnored private let receiveFeedback: ((SearchTaste.Feedback) -> Bool)?
    @ObservationIgnored private var observedContext: Context?
    @ObservationIgnored private var request: Request?
    @ObservationIgnored private var isClosed = false
    @ObservationIgnored private var tasks: [Task<Void, Never>] = []
    @ObservationIgnored private var opened: [SmartSearchResult] = []
    @ObservationIgnored private var attemptedOpen = false
    @ObservationIgnored private var presentedTopicID: Int?
    /// The submitted search not yet turned into a taste signal.
    @ObservationIgnored private var pendingSignal = false
    @ObservationIgnored private var startedAt = Date.distantPast
    @ObservationIgnored private var shimmerElapsed = false
    @ObservationIgnored private var catalogueAction = 0
    @ObservationIgnored private var webTask: Task<Void, Never>?
    @ObservationIgnored private var draftTask: Task<Void, Never>?
    @ObservationIgnored private var isComposing = false
    @ObservationIgnored private var explicitlySubmitted = false

    init(store: AppStore,
         sources: SmartSearchSources = LiveSmartSearchSources(),
         catalogueSources: (any SmartSearchTypedSources)? = nil,
         historyStore: SearchHistoryStore = SearchHistoryStore(),
         tree: FeedTopicTree = .bundled,
         account: @escaping () -> Account = { .guest },
         resource: @escaping () -> Resource = { .personal },
         receiveFeedback: ((SearchTaste.Feedback) -> Bool)? = nil,
         clock: @escaping () -> Date = { Date() }) {
        self.store = store
        self.sources = sources
        self.catalogueSources = catalogueSources ?? (sources as? any SmartSearchTypedSources)
        self.historyStore = historyStore
        self.tree = tree
        self.account = account
        self.resource = resource
        self.receiveFeedback = receiveFeedback
        self.clock = clock
        observedContext = currentContext
        reloadHistory()
    }

    var currentContext: Context? {
        let actor = account()
        let owner = store.lastSignedInUserId
        let resource = resource()
        switch resource {
        case .personal: break
        case .unavailable: return nil
        case .classCatalogue(let id):
            guard !id.isEmpty, case .signedIn = actor else { return nil }
        }
        switch actor {
        case .unavailable: return nil
        case .guest where owner != nil: return nil
        case .signedIn(let id) where id != owner: return nil
        default: break
        }
        return Context(language: store.currentTargetLanguage, nativeCode: store.currentLanguagePair.native.code,
                       level: store.learnerLevel,
                       account: actor, recordOwner: owner, resource: resource)
    }

    /// Forget the page and its unfinished feedback when its account, target or level changes.
    func synchronizeContext() {
        let current = currentContext
        guard current != observedContext else { return }
        observedContext = current
        webSearchEnabled = false
        resetSearch()
        text = ""
        isComposing = false
        reloadHistory()
    }

    /// The intent of the current page (nil before a search).
    var intent: SmartSearchIntent? { page?.intent }

    /// Whether the query is long enough to search.
    var canSubmit: Bool {
        currentContext != nil && SmartSearchText.clean(text).count >= Tuning.smartSearchMinQueryChars
    }

    var scopedSearchUnavailable: Bool {
        resource() != .personal && currentContext == nil
    }

    // MARK: Searching

    /// Search what the field holds (or `query`, a tapped recent search).
    /// Returns whether the submitted query was accepted, including reuse of a current search.
    @discardableResult
    func submit(_ query: String? = nil, now: Date? = nil) -> Bool {
        synchronizeContext()
        guard !isClosed, query != nil || !isComposing, let context = currentContext else { return false }
        draftTask?.cancel()
        draftTask = nil
        if let query {
            text = query
            isComposing = false
        }
        let clean = cleanedQuery
        guard clean.count >= Tuning.smartSearchMinQueryChars else { return false }
        if explicitlySubmitted, let request, request.context == context, page?.query == clean {
            // Retain valid results and avoid billing the other providers a second time.
            if catalogueState.canRetry {
                catalogueActionUnavailable = false
                startCatalogue(.discovery(clean), request: request)
            }
            return true
        }
        beginSearch(clean, context: context, explicitly: true, now: now ?? clock())
        return true
    }

    /// Only a committed draft can request suggestions. Ordinary drafts stay on the device.
    func edit(_ value: String, isComposing: Bool) {
        synchronizeContext()
        guard !isClosed else { return }
        text = value
        self.isComposing = isComposing
        draftTask?.cancel()
        draftTask = nil
        guard !isComposing, let context = currentContext, page?.query != cleanedQuery else { return }
        let clean = cleanedQuery
        if request != nil || clean.count < Tuning.smartSearchMinQueryChars {
            showHistory()
        }
        guard clean.count >= Tuning.smartSearchMinQueryChars else { return }
        let generation = generation
        draftTask = Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(300))
            guard !Task.isCancelled, let self, self.generation == generation, self.currentContext == context,
                  self.cleanedQuery == clean else { return }
            self.beginSearch(clean, context: context, explicitly: false, now: self.clock())
        }
    }

    private var cleanedQuery: String {
        String(SmartSearchText.clean(text).prefix(Tuning.smartSearchMaxQueryChars))
    }

    private func beginSearch(_ clean: String, context: Context, explicitly: Bool, now started: Date) {
        finishSearch(now: started)
        resetSearch()
        let request = Request(generation: generation, context: context, query: clean, installId: store.telemetry.installId)
        self.request = request
        explicitlySubmitted = explicitly

        if explicitly, let scope = context.historyScope {
            historyStore.scoped(to: scope).update { $0.record(query: clean, languageCode: scope.languageCode, now: started) }
        }
        reloadHistory()

        let typedQuery = SmartSearchTypedQuery.discovery(clean)
        catalogueOnly = context.resource != .personal || typedQuery.kind == .hashtag
        startedAt = started
        phase = .loading
        if catalogueOnly {
            page = SmartSearchPage(query: clean, intent: .topic)
            pendingSignal = explicitly && context.historyScope != nil
            startCatalogue(typedQuery, request: request)
            scheduleShimmerEnd(for: request)
            return
        }

        let intent = SmartSearchIntentClassifier.classify(clean, context: intentContext(language: context.language))
        var page = SmartSearchPage(query: clean, intent: intent)
        let library = SmartSearchLocal.library(query: clean, cards: store.gaps, clips: store.savedFeedItems)
        let lessons = SmartSearchLocal.lessons(query: clean, concepts: store.libraryConcepts, intent: intent)
        page.receive(library + lessons, from: Source.device)
        self.page = page
        guard explicitly else {
            phase = .results
            return
        }
        topAnswer = Self.instantTopAnswer(intent: intent, library: library)
        opened = []
        pendingSignal = true
        videosDone = false
        startVideos(clean, request: request)
        startNews(clean, request: request)
        if webSearchEnabled { startWeb(clean, intent: intent, request: request) }
        if intent == .topic, catalogueSources != nil {
            startCatalogue(typedQuery, request: request)
        }
        scheduleShimmerEnd(for: request)
    }

    private func scheduleShimmerEnd(for request: Request) {
        tasks.append(Task { [weak self] in
            try? await Task.sleep(nanoseconds: UInt64(Tuning.smartSearchShimmerMinSeconds * 1_000_000_000))
            guard !Task.isCancelled, let self, self.accepts(request) else { return }
            self.shimmerElapsed = true
            self.revealIfReady()
        })
    }

    private func startCatalogue(_ query: SmartSearchTypedQuery, request: Request) {
        catalogueState = .loading
        let sources = catalogueSources
        let context = request.context
        tasks.append(Task { [weak self] in
            guard !Task.isCancelled, self?.accepts(request) == true else { return }
            let response = await sources?.catalogue(query: query, languageCode: context.language.code,
                                                     scope: context.catalogueScope, installId: request.installId)
            guard !Task.isCancelled, let self, self.accepts(request) else { return }
            if let response, Self.matches(response, context: context, queryKind: query.kind) {
                switch response.status {
                case .matched:
                    self.catalogueState = .ready
                    self.catalogueHits = SmartSearchRanking.catalogue(response.hits, query: query.value)
                case .empty: self.catalogueState = .empty
                case .unsupported: self.catalogueState = .unsupported
                case .unavailable: self.catalogueState = .unavailable
                case .forbidden: self.catalogueState = .forbidden
                case .limited: self.catalogueState = .limited
                }
            } else {
                self.catalogueState = .unavailable
            }
            self.revealIfReady()
        })
    }

    private static func matches(_ response: SmartSearchCatalogueResponse, context: Context,
                                queryKind: SmartSearchTypedQuery.Kind?) -> Bool {
        response.v == 1 && response.language == context.language.code
            && response.scope == context.catalogueScope && response.queryKind == queryKind
            && (response.status == .matched) == !response.hits.isEmpty
            && response.hits.allSatisfy { $0.isValid(in: context.catalogueScope) }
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

    /// Only the affirmative action in the disclosure may enable web searches.
    func allowWebSearch(in context: Context) {
        synchronizeContext()
        guard !isClosed, context == currentContext, context.resource == .personal, !webSearchEnabled else { return }
        webSearchEnabled = true
        guard explicitlySubmitted, !catalogueOnly, !isComposing, let request, request.query == cleanedQuery,
              let intent else { return }
        startWeb(request.query, intent: intent, request: request)
    }

    func disableWebSearch() {
        webSearchEnabled = false
        webTask?.cancel()
        webTask = nil
        webState = .idle
        if case .ai = topAnswer { topAnswer = nil }
        if page?.filter == .web { page?.filter = nil }
        page?.receive([], from: Source.web)
    }

    private func startWeb(_ query: String, intent: SmartSearchIntent, request: Request) {
        let sources = self.sources
        webState = .loading
        webTask = Task { [weak self] in
            guard !Task.isCancelled, self?.accepts(request) == true, let consent = self?.webSearchEnabled, consent else { return }
            let outcome = await sources.web(query: query, languageCode: request.context.language.code,
                                             level: request.context.level, answer: intent.wantsAIAnswer,
                                             webConsent: consent, installId: request.installId)
            guard !Task.isCancelled, let self, self.accepts(request), self.webSearchEnabled else { return }
            switch outcome {
            case .results(let rows, let answer):
                self.page?.receive(rows, from: Source.web)
                if self.topAnswer == nil, let answer { self.topAnswer = .ai(answer) }
                self.webState = .done
            case .unavailable(let reason):
                self.webState = .unavailable(reason)
            }
            self.revealIfReady()
        }
    }

    /// Leave the shimmer once it has shown long enough AND there is something to show
    /// (a top answer, any row) or the videos have answered (an honest empty page).
    private func revealIfReady() {
        guard phase == .loading else { return }
        let longEnough = shimmerElapsed || clock().timeIntervalSince(startedAt) >= Tuning.smartSearchShimmerMinSeconds
        let hasSomething = topAnswer != nil || !(page?.ranked.isEmpty ?? true) || !catalogueHits.isEmpty
        let sourcesDone = catalogueOnly ? catalogueState != .loading : videosDone
        guard longEnough, hasSomething || sourcesDone else { return }
        phase = .results
    }

    private func accepts(_ request: Request) -> Bool {
        synchronizeContext()
        return !isClosed && self.request == request && (isComposing || request.query == cleanedQuery)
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
            && !isComposing && request?.query == cleanedQuery && page?.ranked.contains(row) == true
    }

    func canOpen(_ source: SmartSearchSource, generation: Int) -> Bool {
        synchronizeContext()
        guard !isClosed, self.generation == generation, phase == .results,
              !isComposing, request?.query == cleanedQuery,
              case .ai(let answer) = topAnswer else { return false }
        return answer.sources.contains(source)
    }

    /// Count a row only after the opener successfully presents its destination.
    func didOpen(_ row: SmartSearchResult, generation: Int) {
        guard canOpen(row, generation: generation) else { return }
        if !opened.contains(where: { $0.id == row.id }) { opened.append(row) }
    }

    func beginOpen(_ row: SmartSearchResult, generation: Int) -> Bool {
        guard canOpen(row, generation: generation) else { return false }
        attemptedOpen = true
        return true
    }

    func didPresentCatalogueTopic(_ topic: CatalogueTopic, generation: Int) {
        synchronizeContext()
        guard !isClosed, self.generation == generation, catalogueTopic == topic,
              request?.context.historyScope != nil, case .topic(let id) = topic.id else { return }
        presentedTopicID = id
    }

    /// Recheck the selected ID and scope before a topic, preview, or item can be presented.
    func resolveCatalogue(_ hit: SmartSearchCatalogueHit, generation: Int,
                          purpose: SmartSearchCataloguePurpose = .open,
                          in topic: SmartSearchCatalogueTarget? = nil) async -> SmartSearchCatalogueHit? {
        synchronizeContext()
        guard !isClosed, self.generation == generation, phase == .results, !isComposing,
              let request, request.query == cleanedQuery,
              hit.kind != .source || request.context.resource == .personal else { return nil }
        let offered: [SmartSearchCatalogueHit]
        if let topic {
            guard catalogueTopic?.id == topic else { return nil }
            offered = catalogueTopic?.items ?? []
        } else {
            offered = catalogueHits + (catalogueTopic.map { [$0.hit] } ?? [])
        }
        guard offered.contains(hit) else { return nil }
        if purpose == .open { attemptedOpen = true }
        catalogueAction += 1
        let action = catalogueAction
        catalogueActionUnavailable = false
        let context = request.context
        let response = await catalogueSources?.catalogueTarget(hit.target, purpose: purpose,
                                                               languageCode: context.language.code,
                                                               scope: context.catalogueScope, installId: request.installId)
        guard !Task.isCancelled, accepts(request), !isComposing, catalogueAction == action else { return nil }
        guard let response, Self.matches(response, context: context, queryKind: nil),
              response.status == .matched, let validated = response.hits.first(where: { $0.target == hit.target }) else {
            catalogueActionUnavailable = true
            if context.resource != .personal {
                catalogueHits = []
                catalogueTopic = nil
                catalogueState = response?.status == .forbidden ? .forbidden : .unavailable
            }
            return nil
        }
        if validated.kind == .tag, purpose == .open {
            catalogueTopic = CatalogueTopic(hit: validated, items: SmartSearchRanking.catalogue(response.hits.filter { $0.kind != .tag }))
        }
        return validated
    }

    func dismissCatalogueTopic() {
        catalogueAction += 1
        catalogueActionUnavailable = false
        if catalogueSource?.parentTopic != nil { catalogueSource = nil }
        catalogueTopic = nil
    }

    func canOpenCatalogueSource(_ hit: SmartSearchCatalogueHit) -> Bool {
        currentContext?.resource == .personal && Self.sourceRef(for: hit) != nil
    }

    func openCatalogueSource(_ hit: SmartSearchCatalogueHit, generation: Int,
                             in topic: SmartSearchCatalogueTarget? = nil) async {
        guard canOpenCatalogueSource(hit) else { return }
        guard let validated = await resolveCatalogue(hit, generation: generation, in: topic),
              let request, self.generation == generation, request.context.resource == .personal,
              accepts(request), !isComposing, let ref = Self.sourceRef(for: validated) else { return }
        catalogueSource = CatalogueSource(ref: ref, context: request.context, parentTopic: topic,
                                          countryCode: Locale.current.region?.identifier, installId: request.installId)
    }

    func isCurrentCatalogueSource(_ source: CatalogueSource) -> Bool {
        !isClosed && !isComposing && phase == .results && catalogueSource?.id == source.id
            && request?.query == cleanedQuery && source.context == currentContext
    }

    /// Source-page eligibility checks its own entry and rendition. The typed catalogue also
    /// rechecks publisher approval and the original's quality and expiry before reading.
    func revalidatePublisherEntry(_ item: FeedItem, for source: CatalogueSource) async -> Bool {
        guard !Task.isCancelled, isCurrentCatalogueSource(source), source.ref.kind == .news,
              let credit = item.newsCredit, credit.outletId == source.ref.id,
              UUID(uuidString: credit.storyId) != nil else { return false }
        let target = SmartSearchCatalogueTarget.publisherItem(id: credit.storyId)
        let context = source.context
        let response = await catalogueSources?.catalogueTarget(target, purpose: .open,
                                                               languageCode: context.language.code,
                                                               scope: context.catalogueScope, installId: source.installId)
        guard !Task.isCancelled, isCurrentCatalogueSource(source), let response,
              Self.matches(response, context: context, queryKind: nil), response.status == .matched else { return false }
        return response.hits.contains { $0.target == target }
    }

    func dismissCatalogueSource(id: UUID) {
        if catalogueSource?.id == id { catalogueSource = nil }
    }

    private static func sourceRef(for hit: SmartSearchCatalogueHit) -> SourceRef? {
        guard hit.kind == .source, case let .source(rawKind, id) = hit.target,
              let kind = SourceRef.Kind(rawValue: rawKind) else { return nil }
        let name = SmartSearchText.clean(hit.title)
        guard !name.isEmpty else { return nil }
        switch kind {
        case .video:
            guard FollowList.isValid(kind: .channel, ref: id) else { return nil }
            return SourceRef(kind: kind, id: id, platform: .youtube, name: name)
        case .news:
            guard FollowList.isValid(kind: .outlet, ref: id) else { return nil }
            return SourceRef(kind: kind, id: id, platform: .news, name: name)
        case .story:
            guard id == SourceRef.okiriStoriesRef || id == SourceRef.okiriRef else { return nil }
            return SourceRef(kind: kind, id: id, platform: .okiri, name: name)
        case .official:
            guard FollowList.isValid(kind: .outlet, ref: id),
                  id == SourceRef.okiriRef || id.hasSuffix(".\(SourceRef.okiriRef)") else { return nil }
            return SourceRef(kind: kind, id: id, platform: .okiri, name: name)
        }
    }

    func reportCatalogueActionUnavailable(generation: Int) {
        synchronizeContext()
        guard !isClosed, self.generation == generation else { return }
        catalogueActionUnavailable = true
    }

    func canFollow(_ hit: SmartSearchCatalogueHit, generation: Int) -> Bool {
        guard self.generation == generation, !isClosed, !isComposing, let request, request.query == cleanedQuery,
              request.context == currentContext,
              request.context.resource == .personal, catalogueHits.contains(hit) || catalogueTopic?.hit == hit,
              let handle = hit.follow, hit.isValid(in: .personal) else { return false }
        return FollowList.isValid(kind: handle.kind, ref: handle.ref)
    }

    func isFollowing(_ hit: SmartSearchCatalogueHit, generation: Int) -> Bool {
        guard canFollow(hit, generation: generation), let handle = hit.follow, let request else { return false }
        return store.follows.isFollowing(handle, language: request.context.language.code)
    }

    func setFollowing(_ following: Bool, hit: SmartSearchCatalogueHit, generation: Int) async {
        guard canFollow(hit, generation: generation),
              let expected = hit.follow, let request,
              let validated = await resolveCatalogue(hit, generation: generation, purpose: .preview),
              let handle = validated.follow, handle.kind == expected.kind, handle.ref == expected.ref,
              canFollow(hit, generation: generation), self.request == request else { return }
        let language = request.context.language.code
        let now = clock()
        if following {
            let result = store.follows.follow(handle, language: language, now: now)
            if result == .alreadyFollowing { return }
            guard result == .followed else {
                catalogueActionUnavailable = true
                return
            }
        } else {
            guard store.follows.unfollow(handle, language: language, now: now) else { return }
        }
        store.telemetry.record(TelemetryEvents.follow(following, kind: handle.kind.rawValue, ref: handle.ref,
                                                      surface: FollowSurface.search.rawValue),
                               language: language, now: now)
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
        webSearchEnabled = false
        resetSearch()
    }

    // MARK: History

    func pickHistory(_ entry: SearchHistoryEntry, generation: Int) -> Bool {
        synchronizeContext()
        guard self.generation == generation, recent.contains(entry) else { return false }
        return submit(entry.query)
    }

    func removeHistory(_ entry: SearchHistoryEntry) {
        synchronizeContext()
        guard let scope = currentContext?.historyScope, recent.contains(entry) else { return }
        historyStore.scoped(to: scope).update { $0.remove(id: entry.id) }
        reloadHistory()
    }

    /// Clear the active personal target's searches and the topics they raised.
    func clearHistory(generation: Int? = nil) {
        synchronizeContext()
        guard generation == nil || generation == self.generation, let scope = currentContext?.historyScope else { return }
        historyStore.scoped(to: scope).update { $0.clear() }
        reloadHistory()
    }

    private func reloadHistory() {
        guard let scope = currentContext?.historyScope else {
            recent = []
            return
        }
        recent = historyStore.scoped(to: scope).load().recent(languageCode: scope.languageCode)
    }

    // MARK: Taste signal (FE-16)

    /// Turn the current search into a taste signal, once.
    private func finishSearch(now: Date) {
        guard pendingSignal, phase == .results, let request, request.context == currentContext,
              let scope = request.context.historyScope,
              let page else { return }
        pendingSignal = false
        let topics: [FeedTopicWeight]
        if let id = presentedTopicID, tree.isTaste(id), !tree.isSensitive(id) {
            topics = [FeedTopicWeight(id: id, w: 1)]
        } else {
            guard !page.shown.isEmpty, !attemptedOpen || !opened.isEmpty else { return }
            topics = SearchTaste.topics(opened: opened, shown: page.shown, tree: tree)
        }
        let feedback = SearchTaste.Feedback(id: request.id, scope: scope, intentName: page.intent.telemetryName,
                                            resultCount: page.shown.count + catalogueHits.count, topics: topics, at: now)
        let accepted = receiveFeedback?(feedback) ?? recordLegacyTaste(feedback)
        guard accepted else { return }
        store.telemetry.record(TelemetryEvents.searchSubmit(intent: feedback.intentName, resultCount: feedback.resultCount,
                                                            topicIds: topics.map(\.id)),
                               language: scope.languageCode, now: now)
    }

    /// Until the scoped intake is supplied, retain the existing personal feed signal in this partition.
    private func recordLegacyTaste(_ feedback: SearchTaste.Feedback) -> Bool {
        guard feedback.scope == currentContext?.historyScope else { return false }
        guard !feedback.topics.isEmpty else { return true }
        var taste = store.feedTaste
        SearchTaste.apply(feedback.topics, to: &taste, tree: tree, now: feedback.at)
        store.feedTaste = taste
        store.save(pushToCloud: false)
        historyStore.scoped(to: feedback.scope).update { $0.addTopics(feedback.topics.map(\.id), now: feedback.at) }
        return true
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
        draftTask?.cancel()
        draftTask = nil
        webTask?.cancel()
        webTask = nil
        tasks.forEach { $0.cancel() }
        tasks = []
        opened = []
        attemptedOpen = false
        presentedTopicID = nil
        pendingSignal = false
        shimmerElapsed = false
        explicitlySubmitted = false
        page = nil
        topAnswer = nil
        webState = .idle
        catalogueState = .idle
        catalogueHits = []
        catalogueTopic = nil
        catalogueSource = nil
        catalogueOnly = false
        catalogueActionUnavailable = false
        videosDone = false
        phase = .history
    }
}
