//
//  SimCandidateSource.swift
//  OkiriTests
//
//  FE-1: a `FeedSources` stub that serves the synthetic catalogue to the REAL
//  `FeedModel`. Two modes:
//
//   • `.v1Compatibility` — what the device's direct path does today
//     (`FeedSourceService.fetch`, build plan §1.1): every page asks the language's
//     trending charts (20 per chart per page, the same popularity order for every
//     learner, churning daily), spends the allowed Shorts searches on the
//     language's fixed queries, and takes 20 news stories of one category per
//     page, hours old and level-estimated. Videos carry no level, and 20% of them
//     carry the uploader's coarse category instead of their real domain. A
//     language with no chart categories (the synthetic "xx") is served the general
//     popularity list. This is the BASELINE's source.
//   • `.v2Quotas` — a test double of the v2 candidate service (FE-7, build plan
//     §2.2): about 150 candidates per request from the follows, interest,
//     adjacent, trending, fresh, explore, search, vocab and news sources, each on
//     its quota (an unfilled quota flows to interest), inside the band window
//     [level − 2, level + 1], minus seen items, with news rewritten at the
//     learner's level. It sees what the device would send (domain affinities from
//     `FeedTaste`, level, follows). The quotas mirror §2.2 until FE-7 lands its
//     config; FE-7/FE-8 keep this double in step through the FE-0 fixtures.
//
//  Each served item's source (`FeedCandidateSource`) is kept for the metrics.
//

import Foundation
@testable import Okiri

/// What the "server" knows when a request arrives (set by the runner before
/// each call that may fetch).
struct SimRequestContext: Sendable {
    /// The simulated day (fractional), for publication, churn and freshness.
    var day: Double = 0
    var level: CEFRLevel = .A1
    var stretch = false
    /// The device's taste per domain (today: `FeedTaste` per `FeedTopic`).
    var domainAffinity: [Int: Double] = [:]
    /// Ids the device has seen (sent as `exclude`).
    var seen: Set<String> = []
    /// Followed creators (FE-22: the store's follow list, by sim creator index).
    var followedCreators: [Int] = []
}

nonisolated final class SimCandidateSource: @unchecked Sendable {
    enum Mode: String, Sendable { case v1Compatibility, v2Quotas }

    /// Responses as the model received them, in fetch order. Retain the simulator's
    /// side data as well, since existing cards can outlive the fetch that supplied them.
    struct Supply: Sendable {
        struct Page: Sendable {
            let sessionIndex: Int
            let request: FeedSourceRequest
            let batch: FeedSourceBatch
            fileprivate let origins: [String: FeedCandidateSource]
            fileprivate let rewrites: [String: SimItem]
        }

        fileprivate(set) var pages: [Page] = []
    }

    let catalogue: SyntheticCatalogue
    let mode: Mode
    /// The wall-clock date of sim day 0.
    let dayZero: Date

    private let lock = NSLock()
    private var context = SimRequestContext()
    private var fetches = 0
    private var originById: [String: FeedCandidateSource] = [:]
    private var rewritten: [String: SimItem] = [:]
    private var chartCache: [String: [Int]] = [:]
    private var sessionIndex = 0
    private var observedSupply: Supply?
    private var replayPlan: Supply?
    private var replayPosition = 0
    private var replayMismatch = false

    // MARK: v1 compatibility parameters (mirroring `FeedSourceService` and `Tuning`)

    /// Domains each YouTube chart category draws from (nil = the general chart).
    static let chartDomains: [String: [Int]] = [
        "all": Array(0..<SimTopicTree.domainCount),
        "27": [7, 8], "10": [1], "24": [3, 4], "17": [0], "22": [6, 5, 11], "23": [2], "26": [6, 5], "28": [7, 8],
    ]
    /// A chart lists at most this many videos (YouTube's mostPopular cap).
    static let chartDepth = 200
    /// The domain each fixed Shorts query lands in, in query order.
    static let shortsQueryDomains: [Int] = [1, 2, 0, 6, 5, 4]
    /// News stories per page (one NewsAPI category per page).
    static let newsPerPage = 20
    /// News categories → the domains their stories come from.
    static let newsCategoryDomains: [NewsCategory: [Int]] = [
        .all: SimTopicTree.newsDomains, .politics: [9], .culture: [11], .sports: [0], .science: [7],
        .economy: [10], .society: [11], .environment: [7, 11], .technology: [8],
    ]
    /// News is hours old when fetched.
    static let newsAgeHours: ClosedRange<Double> = 1...30
    /// Share of videos whose uploader category hides their domain (v1 only).
    static let uploaderCategoryNoise = 0.2
    static let uploaderCategories: [FeedTopic] = [.lifestyle, .entertainment]
    /// Chart score: recency boost over this many days, and daily churn.
    static let chartRecencyDays = 14.0
    static let chartRecencyBoost = 1.5
    static let chartDailyNoise = 0.3

    // MARK: v2 double parameters (build plan §2.2; FE-7 owns the real config)

    static let v2Limit = 150
    /// Source quotas when the learner follows nothing.
    static let v2Quotas: [(FeedCandidateSource, Double)] = [
        (.interest, 0.35), (.adjacent, 0.10), (.trending, 0.10), (.fresh, 0.10), (.explore, 0.10),
        (.search, 0.05), (.vocab, 0.05), (.news, 0.15),
    ]
    /// The follows share when the learner follows anything (`feedFollowShare`); interest shrinks pro rata.
    static let v2FollowShare = 0.30
    /// Band window around the learner's level.
    static let v2BandBelow = 2
    static let v2BandAbove = 1
    static let v2FreshDays = 3.0
    /// A domain with |affinity| below this has "low evidence" (explore source).
    static let v2LowEvidence = 0.05

    init(catalogue: SyntheticCatalogue, mode: Mode, dayZero: Date) {
        self.catalogue = catalogue
        self.mode = mode
        self.dayZero = dayZero
    }

    // MARK: Plumbing

    var feedSources: FeedSources {
        FeedSources(fetch: { [self] request in self.fetch(request) },
                    transcript: { _ in .noCaptions })
    }

    func setContext(_ new: SimRequestContext) {
        lock.lock(); defer { lock.unlock() }
        context = new
    }

    func beginSession(_ index: Int) {
        lock.lock(); defer { lock.unlock() }
        sessionIndex = index
    }

    func recordSupply() {
        lock.lock(); defer { lock.unlock() }
        observedSupply = Supply()
        replayPlan = nil
    }

    func replaySupply(_ supply: Supply) {
        lock.lock(); defer { lock.unlock() }
        observedSupply = Supply()
        replayPlan = supply
        replayPosition = 0
        replayMismatch = false
        originById = [:]
        rewritten = [:]
    }

    /// Actual requests and responses from the most recent opt-in capture or replay.
    var recordedSupply: Supply {
        lock.lock(); defer { lock.unlock() }
        return observedSupply ?? Supply()
    }

    var replayedExactly: Bool {
        lock.lock(); defer { lock.unlock() }
        guard let replayPlan else { return false }
        return !replayMismatch && replayPosition == replayPlan.pages.count
    }

    var fetchCount: Int {
        lock.lock(); defer { lock.unlock() }
        return fetches
    }

    /// The source that nominated an item (v2), or the v1 path's own label.
    func origin(of id: String) -> FeedCandidateSource? {
        lock.lock(); defer { lock.unlock() }
        return originById[id]
    }

    /// The ground-truth item behind a feed id: the rewritten summary when the v2
    /// news source rewrote it at the learner's level, else the catalogue item.
    func truthItem(for id: String) -> SimItem? {
        lock.lock(); defer { lock.unlock() }
        return rewritten[id] ?? catalogue.item(feedId: id)
    }

    func date(ofDay day: Double) -> Date { dayZero.addingTimeInterval(day * 86_400) }

    // MARK: Fetch

    func fetch(_ request: FeedSourceRequest) -> FeedSourceBatch {
        lock.lock(); defer { lock.unlock() }
        fetches += 1
        let batch: FeedSourceBatch
        if let replayPlan {
            if !replayMismatch, replayPosition < replayPlan.pages.count,
               replayPlan.pages[replayPosition].sessionIndex == sessionIndex,
               replayPlan.pages[replayPosition].request.page == request.page,
               replayPlan.pages[replayPosition].request.language.code == request.language.code {
                let page = replayPlan.pages[replayPosition]
                replayPosition += 1
                originById = page.origins
                rewritten = page.rewrites
                batch = page.batch
            } else {
                replayMismatch = true
                batch = FeedSourceBatch()
            }
        } else {
            batch = generatedBatch(request)
        }
        observedSupply?.pages.append(Supply.Page(sessionIndex: sessionIndex, request: request, batch: batch,
                                                 origins: originById, rewrites: rewritten))
        return batch
    }

    private func generatedBatch(_ request: FeedSourceRequest) -> FeedSourceBatch {
        switch mode {
        case .v1Compatibility: return v1Batch(request)
        case .v2Quotas:
            // FE-8: the page goes through the wire and the app's own decoder (SimWireBridge).
            // FE-11 (wave 3 follow-up): the double reads the request's taste hints (node ids of
            // the synthetic tree, the bandit's samples, what is blocked), as the real server does.
            let batch = v2Batch(hints: request.pool)
            let origins = originById
            var wired = SimWireBridge.throughWire(batch, language: request.language, level: context.level,
                                                  origin: { origins[$0] })
            // SimWireBridge writes `priors: null`; a proxy server's priors are put back on the decoded items.
            if case .proxy = Self.qualityKnowledge {
                wired.items = wired.items.map { card in
                    var card = card
                    // Not `truthItem(for:)`: this runs inside `fetch`, which already holds the lock.
                    if let item = rewritten[card.id] ?? catalogue.item(feedId: card.id) { card.priors = Self.serverPriors(item) }
                    return card
                }
            }
            return wired
        }
    }

    /// A deterministic uniform in [0, 1) from two integers.
    static func hashUniform(_ a: Int, _ b: Int) -> Double {
        var g = SeededGenerator(seed: UInt64(truncatingIfNeeded: a) &* 0x9E37_79B9 &+ UInt64(truncatingIfNeeded: b) &* 0x85EB_CA6B &+ 17)
        return g.uniform()
    }

    // MARK: what the server knows about quality

    /// What the double's server knows about an item's hidden quality. `.truth` is the original
    /// simulation (a server with population statistics); `.none` is launch day (zero users: no
    /// information); `.proxy` is a content-derived guess correlated `correlation` with the truth,
    /// which also travels on the wire as a prior (`serverPriors`).
    enum QualityKnowledge: Sendable { case truth, none, proxy(correlation: Double) }

    /// LIMITATION: a process-wide switch, not per instance. Tests that set it must run alone in
    /// the process: the suite that sets it is `.serialized`, and it is always run with
    /// `--filter 'EvalLaunchFeedTests'`; any other suite running in parallel in the same process
    /// would see the mode too. Reset it to `.truth` when done. The simulations run on the main actor.
    nonisolated(unsafe) static var qualityKnowledge: QualityKnowledge = .truth

    /// The quality the v2 server orders and filters by (never used for ground truth or metrics).
    static func serverQuality(_ item: SimItem) -> Double {
        switch qualityKnowledge {
        case .truth: return item.quality
        case .none: return hashUniform(item.index, 7) - 0.5
        case .proxy(let rho):
            let u1 = max(1e-12, hashUniform(item.index, 8)), u2 = hashUniform(item.index, 9)
            let z = (-2 * log(u1)).squareRoot() * cos(2 * Double.pi * u2)
            return rho * item.quality + max(0, 1 - rho * rho).squareRoot() * z
        }
    }

    /// In `.proxy` mode, the content-derived prior a server would attach to an item: the kind's
    /// default completion rate shifted by half the proxy quality (logit scale); other rates at the
    /// device defaults; n = 12. Otherwise nil, as before.
    static func serverPriors(_ item: SimItem) -> FeedItemPriors? {
        guard case .proxy = qualityKnowledge else { return nil }
        let i = item.kind == .news ? 2 : (item.kind == .clip ? 1 : 0)
        let base = Tuning.feedPriorComplete[i]
        let logit = log(base / (1 - base)) + 0.5 * serverQuality(item)
        return FeedItemPriors(complete: 1 / (1 + exp(-logit)), like: Tuning.feedPriorLike[i], save: Tuning.feedPriorSave[i],
                              share: Tuning.feedPriorShare[i], fastSkip: Tuning.feedPriorSkip[i],
                              notInterested: Tuning.feedPriorNotInterested[i], n: 12)
    }

    // MARK: v1 compatibility

    private func v1Batch(_ request: FeedSourceRequest) -> FeedSourceBatch {
        let language = request.language
        let day = context.day
        var keys = language.chartCategoryIds.map { $0 ?? "all" }.filter { Self.chartDomains[$0] != nil }
        if keys.isEmpty { keys = ["all"] }
        var out: [FeedItem] = []
        var batch = FeedSourceBatch()
        for key in keys {
            let ranked = chart(key, day: day)
            let start = request.page * Tuning.feedChartPageSize
            guard start < ranked.count else { continue }
            let end = min(ranked.count, start + Tuning.feedChartPageSize)
            if end < ranked.count { batch.chartTokens[key] = "p\(request.page + 1)" }
            for index in ranked[start..<end] { out.append(v1Item(catalogue.items[index], request: request)) }
        }
        // Shorts searches on the language's fixed queries (each lands in one domain).
        let queries = FeedSourceService.shortsQueries(language: language, offset: request.shortsQueryOffset,
                                                      count: request.shortsSearches)
        for (offset, _) in queries.enumerated() {
            let q = (request.shortsQueryOffset + offset) % max(1, language.shortsQueries.count)
            let domain = Self.shortsQueryDomains[q % Self.shortsQueryDomains.count]
            let hits = catalogue.items.filter { $0.kind == .short && $0.domain == domain && $0.publishDay <= day }
                .sorted { $0.quality != $1.quality ? $0.quality > $1.quality : $0.index < $1.index }
                .prefix(Tuning.feedShortsSearchPageSize)
            out += hits.map { v1Item($0, request: request) }
        }
        batch.shortsSearchesUsed = queries.count
        // One news category per page.
        if let category = FeedSourceService.newsCategory(language: language, page: request.page) {
            let domains = Set(Self.newsCategoryDomains[category] ?? SimTopicTree.newsDomains)
            let dayIndex = Int(day.rounded(.down))
            let pool: [SimItem] = catalogue.items.filter { item in
                item.kind == .news && domains.contains(item.domain) && item.publishDay <= day
            }
            var rolled: [(SimItem, Double)] = pool.map { item in
                (item, Self.hashUniform(item.index, dayIndex * 31 + request.page))
            }
            rolled.sort { a, b in a.1 != b.1 ? a.1 > b.1 : a.0.index < b.0.index }
            let stories = rolled.prefix(Self.newsPerPage)
            for (item, roll) in stories {
                var feedItem = v1Item(item, request: request)
                let age = Self.newsAgeHours.lowerBound + roll * (Self.newsAgeHours.upperBound - Self.newsAgeHours.lowerBound)
                feedItem.publishedAt = date(ofDay: day).addingTimeInterval(-age * 3_600)
                out.append(feedItem)
            }
        }
        batch.items = FeedSourceService.deduplicated(out)
        return batch
    }

    /// The chart for a category on a day: popularity + recency + daily churn, top 200.
    private func chart(_ key: String, day: Double) -> [Int] {
        let dayIndex = Int(day.rounded(.down))
        let cacheKey = "\(key)@\(dayIndex)"
        if let cached = chartCache[cacheKey] { return cached }
        let domains = Set(Self.chartDomains[key] ?? [])
        let today = Double(dayIndex)
        let eligible = catalogue.items.enumerated().filter { _, item in
            item.kind.isVideo && domains.contains(item.domain) && item.publishDay <= today
        }
        var scored: [(offset: Int, itemIndex: Int, score: Double)] = eligible.map { offset, item in
            let creator = catalogue.creators[item.creator]
            let age: Double = today - item.publishDay
            let recency: Double = max(0, 1 - age / Self.chartRecencyDays) * Self.chartRecencyBoost
            let churn: Double = Self.chartDailyNoise * (Self.hashUniform(item.index, dayIndex) * 2 - 1)
            let score: Double = item.quality + 0.5 * creator.popularity + recency + churn
            return (offset, item.index, score)
        }
        scored.sort { a, b in a.score != b.score ? a.score > b.score : a.itemIndex < b.itemIndex }
        let ranked = scored.prefix(Self.chartDepth).map(\.offset)
        chartCache[cacheKey] = Array(ranked)
        return Array(ranked)
    }

    /// The card the direct path makes: no level on videos, a level estimate on
    /// news, and the uploader's category for some videos.
    private func v1Item(_ item: SimItem, request: FeedSourceRequest) -> FeedItem {
        var topic = item.topic
        if item.kind.isVideo, Self.hashUniform(item.index, 7_777) < Self.uploaderCategoryNoise {
            topic = Self.uploaderCategories[item.index % Self.uploaderCategories.count]
        }
        return feedItem(item, topic: topic, level: item.kind == .news ? item.band : nil)
    }

    private func feedItem(_ item: SimItem, topic: FeedTopic, level: CEFRLevel?) -> FeedItem {
        let creator = catalogue.creators[item.creator]
        var feedItem = FeedItem(id: item.feedId, kind: item.kind, topic: topic, level: level,
                                title: "sim-title-\(item.index)",
                                source: FeedSource(creator: creator.name, platform: item.kind == .news ? .news : .youtube, url: nil),
                                publishedAt: date(ofDay: item.publishDay))
        if item.kind.isVideo {
            feedItem.video = FeedVideo(videoId: item.videoId, durationSeconds: item.durationSeconds,
                                       isShort: item.kind == .short, thumbnailUrl: "",
                                       isTargetLanguageAudio: true, requiresTargetTranscript: false)
        }
        return feedItem
    }

    // MARK: v2 double

    private func starterBatch(level: CEFRLevel) -> FeedSourceBatch {
        var out: [FeedItem] = []
        for item in starterSet(level: level) where !context.seen.contains(item.feedId) {
            originById[item.feedId] = .starter
            var card = feedItem(item, topic: item.topic, level: item.band)
            card.topics = [FeedTopicWeight(id: SimTasteTree.nodeId(item.node), w: 1)]
            card.lex = catalogue.lexProfile(item)
            card.starterBand = item.band
            card.priors = Self.serverPriors(item)
            out.append(card)
        }
        var batch = FeedSourceBatch()
        batch.items = out
        return batch
    }

    private func v2Batch(hints request: FeedV2Request? = nil) -> FeedSourceBatch {
        var ctx = context
        // FE-15 / wave 5 (first open): a starter request gets the first-open mix — the starter set
        // plus the ordinary sources (the server's `FIRST_OPEN_CONFIG`); the device composes from both.
        if var rest = request, rest.starter {
            rest.starter = false
            rest.starterStage = nil
            let others = v2Batch(hints: rest)
            var batch = starterBatch(level: rest.level)
            let starterIds = Set(batch.items.map(\.id))
            batch.items += others.items.filter { !starterIds.contains($0.id) }
            return batch
        }
        // FE-11: with a tree-path request, the server sees nodes, not the level-1 view.
        let hints = request.map(SimRequestHints.init) ?? SimRequestHints()
        if hints.hasTopics { ctx.domainAffinity = hints.domainAffinity }
        let levelOrder = ctx.level.order
        let low = max(0, levelOrder - Self.v2BandBelow)
        let high = levelOrder + Self.v2BandAbove + (ctx.stretch ? 1 : 0)
        var taken = Set<String>()
        func eligible(_ item: SimItem) -> Bool {
            item.publishDay <= ctx.day && !ctx.seen.contains(item.feedId) && !taken.contains(item.feedId)
                && !hints.blocks(item)
                && (item.kind == .news || (item.band.order >= low && item.band.order <= high))
        }
        let positive = ctx.domainAffinity.filter { $0.value > 0 }.sorted { $0.value != $1.value ? $0.value > $1.value : $0.key < $1.key }
        let positiveDomains = Set(positive.map { $0.key })
        func fresh(_ item: SimItem) -> Double { max(0, 1 - (ctx.day - item.publishDay) / 14) }

        // Quotas: follows first when the learner follows anything; interest shrinks pro rata.
        var quotas = Self.v2Quotas
        if !ctx.followedCreators.isEmpty {
            quotas = quotas.map { ($0.0, $0.0 == .interest ? $0.1 * (1 - Self.v2FollowShare) : $0.1) }
            quotas.insert((.follows, Self.v2FollowShare), at: 0)
        }
        var out: [FeedItem] = []
        var carry = 0
        func add(_ items: [SimItem], source: FeedCandidateSource, rewriteNews: Bool = false) {
            for item in items {
                var truth = item
                var level: CEFRLevel? = item.band
                if rewriteNews && item.kind == .news {
                    truth = catalogue.rewritten(item, at: ctx.level)
                    rewritten[item.feedId] = truth
                    level = ctx.level
                }
                taken.insert(item.feedId)
                originById[item.feedId] = source
                var feedItem = feedItem(truth, topic: truth.topic, level: level)
                // FE-11: the item's node of the synthetic tree, as a pool item carries its topics.
                feedItem.topics = [FeedTopicWeight(id: SimTasteTree.nodeId(truth.node), w: 1)]
                feedItem.lex = catalogue.lexProfile(truth)   // FE-10: the pool's lexical profile (ids and bands only)
                if item.kind == .news { feedItem.publishedAt = date(ofDay: ctx.day).addingTimeInterval(-Self.hashUniform(item.index, 3) * 24 * 3_600) }
                feedItem.priors = Self.serverPriors(truth)
                out.append(feedItem)
            }
        }
        let videos = catalogue.items.filter { $0.kind.isVideo }
        for (source, share) in quotas where source != .interest {
            let want = Int((Double(Self.v2Limit) * share).rounded(.down))
            var picked: [SimItem] = []
            switch source {
            case .follows:
                let followed = Set(ctx.followedCreators)
                picked = catalogue.items.filter { followed.contains($0.creator) && eligible($0) }
                    .sorted { $0.publishDay != $1.publishDay ? $0.publishDay > $1.publishDay : $0.index < $1.index }
            case .adjacent where hints.hasTopics:
                // §2.2: siblings of the top level-2 nodes the learner has not engaged with.
                let near = hints.adjacentNodes()
                picked = videos.filter { near.contains($0.node) && eligible($0) }.sorted { Self.serverQuality($0) > Self.serverQuality($1) }
            case .explore where !hints.domainSamples.isEmpty:
                // §2.2: domains whose bandit sample is high and whose evidence is low (not in the
                // learner's top nodes), above the domain's median quality.
                let domains = hints.exploreDomains()
                picked = videos.filter { domains.contains($0.domain) && Self.serverQuality($0) > 0 && eligible($0) }
                    .sorted { a, b in
                        let ra = domains.firstIndex(of: a.domain) ?? 99, rb = domains.firstIndex(of: b.domain) ?? 99
                        if ra != rb { return ra < rb }
                        return Self.hashUniform(a.index, Int(ctx.day)) > Self.hashUniform(b.index, Int(ctx.day))
                    }
                picked = Self.roundRobin(picked, by: { $0.domain })
            case .adjacent:
                let count = SimTopicTree.domainCount
                var near = Set<Int>()
                for (domain, _) in positive.prefix(2) {
                    near.insert((domain + 1) % count)
                    near.insert((domain + count - 1) % count)
                }
                near.subtract(positiveDomains)
                picked = videos.filter { near.contains($0.domain) && eligible($0) }.sorted { Self.serverQuality($0) > Self.serverQuality($1) }
            case .trending:
                picked = videos.filter(eligible).sorted { Self.serverQuality($0) + fresh($0) > Self.serverQuality($1) + fresh($1) }
            case .fresh:
                picked = videos.filter { ctx.day - $0.publishDay <= Self.v2FreshDays && eligible($0) }.sorted { Self.serverQuality($0) > Self.serverQuality($1) }
            case .explore:
                let low = Set((0..<SimTopicTree.domainCount).filter { abs(ctx.domainAffinity[$0] ?? 0) < Self.v2LowEvidence })
                picked = videos.filter { low.contains($0.domain) && Self.serverQuality($0) > 0 && eligible($0) }
                    .sorted { Self.hashUniform($0.index, Int(ctx.day)) > Self.hashUniform($1.index, Int(ctx.day)) }
            case .news:
                let stories: [SimItem] = catalogue.items.filter { $0.kind == .news && eligible($0) }
                picked = stories.sorted { a, b in
                    let pa = positiveDomains.contains(a.domain), pb = positiveDomains.contains(b.domain)
                    if pa != pb { return pa }
                    return a.publishDay != b.publishDay ? a.publishDay > b.publishDay : a.index < b.index
                }
            default:
                picked = []  // search and vocab: no search topics or learning lemmas yet
            }
            let chosen = Array(picked.prefix(want))
            carry += want - chosen.count
            add(chosen, source: source, rewriteNews: source == .news)
        }
        // Interest takes its own quota plus everything unfilled.
        let othersWant = quotas.filter { $0.0 != .interest }.map { Int((Double(Self.v2Limit) * $0.1).rounded(.down)) }.reduce(0, +)
        let interestWant = max(0, Self.v2Limit - othersWant) + carry
        var chosen: [SimItem]
        if hints.hasTopics {
            // §2.2: items tagged with the request's top nodes (or their children), sampled in
            // proportion to affinity; within a node, smoothed quality × freshness.
            chosen = hints.interest(videos.filter(eligible), want: interestWant, fresh: fresh, quality: Self.serverQuality)
        } else {
            let interest = videos.filter { positiveDomains.contains($0.domain) && eligible($0) }
                .sorted { a, b in
                    let sa = (ctx.domainAffinity[a.domain] ?? 0) + 0.5 * Self.serverQuality(a) + 0.5 * fresh(a)
                    let sb = (ctx.domainAffinity[b.domain] ?? 0) + 0.5 * Self.serverQuality(b) + 0.5 * fresh(b)
                    return sa != sb ? sa > sb : a.index < b.index
                }
            chosen = Array(interest.prefix(interestWant))
        }
        if chosen.count < interestWant {
            // Nothing learned yet: the remainder is trending.
            let picked = Set(chosen.map { $0.index })
            chosen += videos.filter { eligible($0) && !picked.contains($0.index) }
                .sorted { Self.serverQuality($0) + fresh($0) > Self.serverQuality($1) + fresh($1) }.prefix(interestWant - chosen.count)
        }
        add(chosen, source: .interest)
        var batch = FeedSourceBatch()
        batch.items = out
        return batch
    }
}

extension SyntheticCatalogue {
    /// A news story rewritten at a level (FE-14): the same story, domain and
    /// creator, with a lexical profile drawn at that band. Deterministic.
    func rewritten(_ item: SimItem, at level: CEFRLevel) -> SimItem {
        let band = SyntheticCatalogue.bands.contains(level) ? level : (level.order > CEFRLevel.C1.order ? .C1 : .A1)
        var rng = SeededGenerator(seed: UInt64(item.index) &* 1_000_003 &+ UInt64(band.order) &+ 99)
        let lex = sampler.profile(band: band, tokens: item.tokenCount, rareShare: 0, rng: &rng)
        return SimItem(index: item.index, kind: item.kind, node: item.node, creator: item.creator, band: band,
                       durationSeconds: item.durationSeconds, quality: item.quality, publishDay: item.publishDay,
                       ranks: lex.ranks, counts: lex.counts, learnerFriendly: item.learnerFriendly)
    }
}

extension SimCandidateSource {
    /// FE-15: the starter set the owner curates per starter band (§2.8 item 2): per domain,
    /// `starterItemsPerDomain` Shorts of at most 45 s at the band, learner-friendly first, then the
    /// best quality (a proven completion record). Tagged `starterBand` on the wire.
    static let starterMaxSeconds = 45

    func starterSet(level: CEFRLevel) -> [SimItem] {
        let band: CEFRLevel = level.order <= CEFRLevel.A1.order ? .A1 : (level == .A2 ? .A2 : .B1)
        var out: [SimItem] = []
        for domain in 0..<SimTopicTree.domainCount {
            let items = catalogue.items.filter {
                $0.kind == .short && $0.domain == domain && $0.band == band && $0.durationSeconds <= Self.starterMaxSeconds
                    && $0.publishDay <= 0
            }.sorted { a, b in
                if a.learnerFriendly != b.learnerFriendly { return a.learnerFriendly }
                return Self.serverQuality(a) != Self.serverQuality(b) ? Self.serverQuality(a) > Self.serverQuality(b) : a.index < b.index
            }
            out += items.prefix(Tuning.starterItemsPerDomain)
        }
        return out
    }

    /// Interleave items by a key, keeping each key's own order (one domain after another).
    static func roundRobin(_ items: [SimItem], by key: (SimItem) -> Int) -> [SimItem] {
        var groups: [Int: [SimItem]] = [:]
        var order: [Int] = []
        for item in items {
            let k = key(item)
            if groups[k] == nil { order.append(k) }
            groups[k, default: []].append(item)
        }
        var out: [SimItem] = []
        var depth = 0
        while out.count < items.count {
            for k in order where depth < groups[k]!.count { out.append(groups[k]![depth]) }
            depth += 1
        }
        return out
    }
}
