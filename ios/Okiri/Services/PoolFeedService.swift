//
//  PoolFeedService.swift
//  Okiri
//
//  FE-8: the device client of the shared clip pool (`POST /functions/v1/feed`,
//  "v": 2; contract in docs/feed-engine-build-plan.md Appendix A, fixtures in
//  OkiriTests/Fixtures). It builds the v2 request from the learner's state,
//  decodes the answer, maps every v2 item onto the app's `FeedItem` (topics,
//  lexical profile, priors, origin, flags, publish date, the outlet and image
//  credit of a summary, the music type), and keeps the current feed path as the
//  safe fallback:
//
//    pool → (failed, timed out, empty first page, or switched off)
//         → the direct YouTube path when `Tuning.feedDirectYouTubeFallback`
//         → else the curated stand-ins.
//
//  A pool failure opens a short circuit (`Tuning.feedPoolRetryAfterSeconds`) so a
//  backend that is not deployed yet costs one failed request, not one per page.
//  The device cache of the last page (`FeedCache`) shows the first card at once
//  while any of this runs.
//
//  The network call is the only thing here that is not pure; tests inject their
//  own transport. Decoding lives in `PoolFeedDecoding` so the harness tests it
//  against the FE-0 fixtures. The request carries the ≤ 20 learning lemma ids,
//  never the known-word set, and no search text.
//

import Foundation
import Supabase

// MARK: - Transport

/// Why a pool fetch did not give a page.
nonisolated enum PoolFetchFailure: Hashable, Sendable {
    /// No Supabase client (no key configured).
    case notConfigured
    /// No answer within `Tuning.feedPoolRequestTimeoutSeconds`.
    case timedOut
    /// A non-2xx answer.
    case http(Int)
    /// A network failure or an answer that did not decode.
    case network
    /// An answer for another contract version, language or request.
    case invalidResponse
    /// The pool had nothing for the first page (not stocked yet).
    case emptyFirstPage
    /// The circuit is open after a recent failure: the pool was not asked.
    case skipped
    /// The pool is switched off, or the request could not be built (nothing to ask for).
    case disabled
}

/// What one pool request came back with.
nonisolated enum PoolFetchResult: Hashable, Sendable {
    case response(FeedV2Response)
    case failed(PoolFetchFailure)
}

nonisolated protocol PoolFeedTransport: Sendable {
    func fetch(_ request: FeedV2Request) async -> PoolFetchResult
}

/// The live transport: one `functions.invoke("feed")` with the learner's session
/// (the server reads `user_seen` and the tier it can verify from it), raced
/// against a timeout.
nonisolated struct SupabasePoolFeedTransport: PoolFeedTransport {
    /// The Edge Function's name.
    static let functionName = "feed"
    var timeoutSeconds: Double = Tuning.feedPoolRequestTimeoutSeconds

    func fetch(_ request: FeedV2Request) async -> PoolFetchResult {
        guard let client = await MainActor.run(body: { SupabaseManager.client }) else { return .failed(.notConfigured) }
        return await PoolTimeout.race(seconds: timeoutSeconds, timedOut: .failed(.timedOut)) {
            do {
                let reply: FeedV2Response = try await client.functions.invoke(
                    Self.functionName, options: FunctionInvokeOptions(body: request))
                return .response(reply)
            } catch FunctionsError.httpError(let code, _) {
                return .failed(.http(code))
            } catch {
                return .failed(.network)
            }
        }
    }
}

/// Runs `work` against a deadline: the first of the two answers wins and the other is cancelled.
nonisolated enum PoolTimeout {
    static func race<T: Sendable>(seconds: Double, timedOut: T, _ work: @escaping @Sendable () async -> T) async -> T {
        await withTaskGroup(of: T.self) { group in
            group.addTask { await work() }
            group.addTask {
                try? await Task.sleep(nanoseconds: UInt64(max(0, seconds) * 1_000_000_000))
                return timedOut
            }
            let first = await group.next() ?? timedOut
            group.cancelAll()
            return first
        }
    }
}

// MARK: - Circuit

/// Local identity of a feed activation. It is not sent on the v2 wire.
nonisolated struct PoolFeedScope: Hashable, Sendable {
    let languageCode: String
    var activationID: UUID? = nil
}

/// After a failure the pool rests for `retryAfter` seconds and the fallback answers
/// at once; one success closes it again for the same feed activation.
nonisolated final class PoolFeedCircuit: @unchecked Sendable {
    static let shared = PoolFeedCircuit()

    private let lock = NSLock()
    private var openUntil: [PoolFeedScope: Date] = [:]
    let retryAfter: Double

    init(retryAfter: Double = Tuning.feedPoolRetryAfterSeconds) {
        self.retryAfter = max(0, retryAfter)
    }

    /// Whether the pool may be asked now.
    func allows(_ now: Date, scope: PoolFeedScope) -> Bool {
        lock.lock(); defer { lock.unlock() }
        openUntil = openUntil.filter { $0.value > now }
        return openUntil[scope] == nil
    }

    func failed(at now: Date, scope: PoolFeedScope) {
        failed(at: now, scope: scope, restFor: retryAfter)
    }

    /// A failure with its own rest (a guest's shorter one: `Tuning.feedPoolGuestRetryAfterSeconds`).
    func failed(at now: Date, scope: PoolFeedScope, restFor seconds: Double) {
        lock.lock(); defer { lock.unlock() }
        openUntil[scope] = now.addingTimeInterval(max(0, seconds))
    }

    func succeeded(scope: PoolFeedScope) {
        lock.lock(); defer { lock.unlock() }
        openUntil.removeValue(forKey: scope)
    }
}

// MARK: - Decoding and mapping (pure)

/// What a pool page told the device beyond its cards (the `feed_request` event and FE-1).
nonisolated struct PoolPageInfo: Hashable, Sendable {
    let requestId: String
    let countsBySource: [String: Int]
    let rankerConfigVersion: Int
    let lexiconVersion: Int?
    /// Items dropped: undecodable, of a kind this build does not know, malformed, or repeated.
    let droppedItems: Int
}

/// A decoded, mapped pool page.
nonisolated struct PoolPage: Hashable, Sendable {
    let items: [FeedItem]
    let info: PoolPageInfo
}

nonisolated enum PoolFeedDecoding {
    /// The response from raw bytes (items that fail to decode are dropped one by one).
    static func response(from data: Data) throws -> FeedV2Response {
        try JSONDecoder().decode(FeedV2Response.self, from: data)
    }

    /// A page of cards for `language`, or nil when the answer is for another
    /// contract version, language or request. Unknown kinds, malformed items and
    /// repeats are dropped (counted), never the page.
    static func page(_ response: FeedV2Response, request: FeedV2Request?, language: FeedLanguage,
                     tree: FeedTopicTree = .bundled) -> PoolPage? {
        guard response.v == FeedContract.version, response.language == language.code else { return nil }
        if let request, response.requestId.lowercased() != request.requestId.lowercased() { return nil }
        var seen = Set<String>()
        var items: [FeedItem] = []
        var dropped = response.undecodableItemCount
        for wire in response.items {
            if let origin = wire.origin.candidateSource, origin != .packs,
               wire.origin.score.isFinite, (0...1).contains(wire.origin.propensity),
               let item = item(from: wire, language: language, tree: tree), seen.insert(item.id).inserted {
                items.append(item)
            } else {
                dropped += 1
            }
        }
        let info = PoolPageInfo(requestId: response.requestId, countsBySource: response.countsBySource,
                                rankerConfigVersion: response.rankerConfigVersion,
                                lexiconVersion: response.lexiconVersion, droppedItems: dropped)
        return PoolPage(items: items, info: info)
    }

    /// One v2 item as a feed card, or nil when this build cannot show it: a kind it
    /// does not know, another language, a video without a valid id or duration, a
    /// Short/clip flag that contradicts its kind, or a summary without text or an
    /// https link to its original.
    static func item(from wire: FeedV2Item, language: FeedLanguage, tree: FeedTopicTree = .bundled) -> FeedItem? {
        guard wire.v == FeedContract.version, let kind = wire.contentKind, wire.language == language.code else { return nil }
        let id = wire.id.trimmingCharacters(in: .whitespacesAndNewlines)
        let title = wire.title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !id.isEmpty, !title.isEmpty else { return nil }
        let publishedAt = wire.publishedDate
        let topic = wire.feedTopic ?? (kind == .news ? .news : .entertainment)
        var video: FeedVideo? = nil
        var article: NewsArticle? = nil
        var credit: FeedNewsCredit? = nil
        switch kind {
        case .short, .clip:
            guard let wireVideo = wire.video else { return nil }
            video = Self.video(wireVideo, kind: kind)
            guard video != nil else { return nil }
            video?.reviewedScriptLocator = wire.reviewedScriptLocator
        case .news:
            guard let news = wire.news, news.originalUrl.hasPrefix("https://"),
                  !news.summary.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return nil }
            let c = FeedNewsCredit(news)
            credit = c
            article = newsArticle(id: id, title: title, text: news.summary, credit: c, topic: topic, publishedAt: publishedAt)
            article?.reviewedScriptLocator = wire.reviewedScriptLocator
        default:
            return nil
        }
        let platform = wire.source.feedPlatform ?? (kind == .news ? .okiri : .youtube)
        // Task #35: an official Okiri account's card is grouped (spacing, "not interested") by its account.
        let official = kind.isVideo ? wire.official.flatMap { FeedOfficialCredit($0) } : nil
        let source = FeedSource(creator: official?.name ?? wire.source.creator, platform: platform, url: wire.source.url,
                                groupKey: credit.map { "outlet:\($0.outletId)" } ?? official.map { "official:\($0.followRef)" })
        var item = FeedItem(id: id, kind: kind, topic: topic, level: wire.level, title: title, source: source,
                            publishedAt: publishedAt, video: video, article: article)
        item.topics = Array(wire.topics.filter { $0.w.isFinite && $0.w > 0 }.prefix(FeedContract.maxTopicsPerItem))
        item.lex = wire.lex.flatMap { $0.isWellFormed ? $0 : nil }
        item.priors = wire.priors
        item.origin = wire.origin
        item.levelIsEstimate = wire.levelIsEstimate
        item.starterBand = wire.starterBand
        item.sensitive = wire.sensitive
        item.channelId = wire.channelId
        item.learnerFriendly = wire.learnerFriendly
        item.newsCredit = credit
        item.official = official
        item.nativeHeadline = HeadlineSandwichWire.clean(wire.nativeHeadline, max: FeedContract.maxNativeHeadlineChars)   // wave 5
        item.targetLine = HeadlineSandwichWire.clean(wire.targetLine, max: FeedContract.maxTargetLineChars)
        item.isMusicTagged = kind.isVideo && (topic == .music || wire.topics.contains { tree.feedTopic(of: $0.id) == .music })
        return item
    }

    /// A Short or clip's video. A server window is kept only when both ends are set,
    /// in order and inside the video (`prepareClip` then skips `ClipFinder`); a Short
    /// never has one.
    static func video(_ wire: FeedV2Video, kind: FeedKind) -> FeedVideo? {
        guard YouTubeVideoID.isValid(wire.videoId), wire.durationSeconds > 0, wire.isShort == (kind == .short) else { return nil }
        var start: Double? = nil
        var end: Double? = nil
        if kind == .clip, let s = wire.clipStart, let e = wire.clipEnd, s.isFinite, e.isFinite,
           s >= 0, e > s, e <= Double(wire.durationSeconds) + 1 {
            start = s
            end = e
        }
        return FeedVideo(videoId: wire.videoId, durationSeconds: wire.durationSeconds, clipStart: start, clipEnd: end,
                         isShort: kind == .short, thumbnailUrl: wire.thumbnailUrl,
                         isTargetLanguageAudio: wire.isTargetLanguageAudio,
                         requiresTargetTranscript: kind == .clip && wire.requiresTargetTranscript)
    }

    /// The reader's article for an Okiri summary: the shared level version's text,
    /// credited "Okiri summary · <outlet> · <date>", linked to the original, with the
    /// lead image and its credit. Never an excerpt: the text is Okiri's whole version.
    static func newsArticle(id: String, title: String, text: String, credit: FeedNewsCredit, topic: FeedTopic?,
                            publishedAt: Date?) -> NewsArticle {
        let paragraphs = text.components(separatedBy: "\n\n")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        var article = NewsArticle(id: id, title: title, summary: paragraphs.first ?? "", source: credit.outletName,
                                  category: topic.flatMap { NewsCategory(rawValue: $0.rawValue) }.flatMap { $0 == .all ? nil : $0 },
                                  region: nil, imageUrl: credit.imageUrl, publishedAt: publishedAt,
                                  body: paragraphs.joined(separator: "\n\n"), url: credit.originalUrl,
                                  level: credit.summaryLevel, isLevelEstimated: false, isExcerpt: false)
        article.okiriSummaryOutlet = credit.outletName
        article.imageCredit = credit.imageCreditLine
        return article
    }
}

// MARK: - Request (pure)

/// The tier the app believes the learner has; the server verifies it and a claim can
/// only lower what it grants (FE-7). Guests and free learners get shared level versions.
nonisolated enum PoolFeedEntitlement: String, Codable, Hashable, Sendable {
    case guest, free, paid

    /// The tier from the account and the plan (`EntitlementState.tier` is the app's source; this stays for tests).
    static func tier(isGuest: Bool, isPaid: Bool = false) -> PoolFeedEntitlement {
        if isGuest { return .guest }
        return isPaid ? .paid : .free
    }
}

/// Everything a v2 request is built from (the store adapter fills it; tests build it).
nonisolated struct PoolFeedInputs: Sendable {
    var requestId: String
    var language: FeedLanguage
    var nativeLanguageCode: String
    var level: CEFRLevel
    var taste: FeedTaste
    /// ≤ 20 lemma ids being learned (never the known set).
    var learningLemmaIds: [Int] = []
    /// Okiri's follow list for this language (FE-22 fills it; empty until then).
    var follows = FeedV2Follows()
    /// Ids the server must not send: cards held first, then seen, newest first.
    var exclude: [String] = []
    var entitlement: PoolFeedEntitlement = .guest
    /// ISO 3166-1 alpha-2, nil when unknown.
    var countryCode: String? = nil
    var seed: Int = 0
    var limit: Int = Tuning.feedPoolCandidateLimit
    /// Taste v2's request hints (FE-9 `TasteRequestHints`, copied field by field so this
    /// client does not depend on how taste is stored). Nil = the per-topic taste moved
    /// onto the tree's domains, as before taste v2.
    var tasteHints: PoolTasteHints? = nil
    /// FE-15: the first session's first request asks the starter set (§2.8).
    var starter: Bool = false
    /// Wave 5 (first open): the first-open stage of a starter request (`FirstOpen.stage`); 0 = the very first.
    var starterStage: Int = 0
    /// Wave 5 (reverse videos): this learner's reverse share (`FeedModel.reverseShare(for:)`); nil = the server's default.
    var reverseShare: Double? = nil
    /// FE-14: the learner's news preferences for this language (mix, country); nil = the default mix.
    var newsPrefs: NewsPreferences? = nil
    /// FE-17: the profile layer P(t) (goals, declared interests, Kiri facts), node → 0…1, strongest first.
    var profileTopics: [FeedTopicWeight] = []
    /// FE-16: topic nodes recent searches raised (`SearchHistory`, ids only, never the text).
    var searchTopics: [Int] = []
}

/// What taste contributes to a request when taste v2 provides it (FE-9).
nonisolated struct PoolTasteHints: Hashable, Sendable {
    /// ≤ 20 nodes, long-term and session merged.
    var topics: [FeedNodeAffinity] = []
    /// Level-1 domain slug → bandit sample 0…1.
    var domainSamples: [String: Double] = [:]
    var blockedTopics: [Int] = []
    /// Creator ids (channel ids); names are dropped before sending.
    var blockedCreators: [String] = []
}

nonisolated enum PoolFeedRequests {
    /// The v2 request, or nil when there is nothing to ask the pool for: every
    /// content kind turned off, or a native language equal to the target.
    static func request(_ inputs: PoolFeedInputs, tree: FeedTopicTree = .bundled) -> FeedV2Request? {
        let taste = inputs.taste
        let kinds = FeedKind.allCases.filter { $0.isContent && !taste.isHidden($0) }
        let native = inputs.nativeLanguageCode.lowercased()
        guard !kinds.isEmpty, !native.isEmpty, native != inputs.language.code.lowercased() else { return nil }
        // Taste as the tree's nodes: taste v2's hints when given, else each per-topic value
        // on its domain.
        let topics: [FeedNodeAffinity]
        let blockedTopics: [Int]
        var blockedCreators: [String] = []
        var domainSamples: [String: Double] = [:]
        if let hints = inputs.tasteHints {
            topics = Array(hints.topics.prefix(FeedContract.maxRequestTopics))
            blockedTopics = hints.blockedTopics
            // The server blocks creator ids only (`A-Za-z0-9._-`); names stay on the device.
            blockedCreators = hints.blockedCreators.filter(isCreatorId)
            domainSamples = hints.domainSamples.mapValues { min(1, max(0, $0)) }
        } else {
            var legacy: [FeedTopic: Double] = [:]
            for topic in FeedTopic.tasteTopics {
                let a = taste.affinity(for: topic)
                if a != 0 { legacy[topic] = a }
            }
            topics = FeedTopicAffinityMap.migrating(legacy: legacy, in: tree).top(FeedContract.maxRequestTopics)
            blockedTopics = taste.notInterestedTopics.compactMap { tree.level1Node(for: $0) }.sorted()
        }
        let country = inputs.countryCode.map { $0.uppercased() }.flatMap { isCountryCode($0) ? $0 : nil }
        return FeedV2Request(
            requestId: inputs.requestId,
            language: inputs.language.code,
            nativeLanguage: native,
            level: inputs.level,
            stretch: taste.stretch,
            kinds: kinds,
            follows: inputs.follows,
            topics: topics,
            domainSamples: domainSamples,
            // Creators turned down by name are filtered on the device (`FeedTaste.allows`).
            blocked: FeedV2Blocked(topics: blockedTopics, creators: blockedCreators),
            searchTopics: Array(inputs.searchTopics.filter { $0 > 0 }.prefix(max(0, Tuning.feedSearchTopicsMax))),   // FE-16
            profileTopics: Array(inputs.profileTopics.filter { $0.id > 0 && $0.w.isFinite }
                .map { FeedTopicWeight(id: $0.id, w: min(1, max(0, $0.w))) }.prefix(FeedContract.maxRequestTopics)),   // FE-17
            learningLemmaIds: Array(inputs.learningLemmaIds.filter { $0 > 0 }.prefix(FeedContract.maxLearningLemmas)),
            news: inputs.newsPrefs?.wire(deviceRegion: country, outlets: inputs.follows.outlets)   // FE-14
                ?? FeedV2NewsPrefs(intl: Tuning.feedPoolNewsIntl, country: Tuning.feedPoolNewsCountry,
                                  interests: Tuning.feedPoolNewsInterests, countryCode: country, outlets: inputs.follows.outlets),
            starter: inputs.starter,
            exclude: exclusions(inputs.exclude),
            limit: max(1, inputs.limit),
            seed: inputs.seed,
            arms: [:],
            entitlement: inputs.entitlement.rawValue,
            starterStage: inputs.starter && inputs.starterStage > 0 ? inputs.starterStage : nil,   // wave 5: first open
            reverseShare: inputs.reverseShare.map { min(1, max(0, $0.isFinite ? $0 : 0)) }   // wave 5: reverse videos
        )
    }

    /// The ids worth sending: well-formed for the server (`A-Za-z0-9:._-`, ≤ 128),
    /// first occurrence kept, at most `Tuning.feedPoolExcludeMax`.
    static func exclusions(_ ids: [String]) -> [String] {
        var seen = Set<String>()
        var out: [String] = []
        for id in ids where isItemId(id) && seen.insert(id).inserted {
            out.append(id)
            if out.count >= max(0, Tuning.feedPoolExcludeMax) { break }
        }
        return out
    }

    /// Held ids (the feed and its unshown pool) first, then the seen list newest first.
    static func exclusions(held: [String], seen: [String]) -> [String] {
        exclusions(held + seen.reversed())
    }

    /// The videos the player refused on this device, newest first, as pool item ids ("yt:<id>").
    static func unplayableExclusions(_ taste: FeedTaste) -> [String] {
        taste.unplayableVideoIds.reversed().map { "yt:\($0)" }
    }

    static func isItemId(_ id: String) -> Bool {
        guard !id.isEmpty, id.utf8.count <= Tuning.feedMaxIdentifierBytes else { return false }
        return id.unicodeScalars.allSatisfy { s in
            ("A"..."Z").contains(s) || ("a"..."z").contains(s) || ("0"..."9").contains(s)
                || s == ":" || s == "." || s == "_" || s == "-"
        }
    }

    static func isCreatorId(_ id: String) -> Bool {
        guard !id.isEmpty, id.utf8.count <= 100 else { return false }
        return id.unicodeScalars.allSatisfy { s in
            ("A"..."Z").contains(s) || ("a"..."z").contains(s) || ("0"..."9").contains(s) || s == "." || s == "_" || s == "-"
        }
    }

    static func isCountryCode(_ code: String) -> Bool {
        code.count == 2 && code.unicodeScalars.allSatisfy { ("A"..."Z").contains($0) }
    }

    /// A stable non-negative seed from a request id (FNV-1a, 31 bits).
    static func seed(from requestId: String) -> Int {
        var hash: UInt32 = 2_166_136_261
        for byte in requestId.utf8 {
            hash ^= UInt32(byte)
            hash = hash &* 16_777_619
        }
        return Int(hash & 0x7FFF_FFFF)
    }
}

// MARK: - Pool first, then the current path

/// The host's scoped local eligibility, shared by pool items and the fallback.
nonisolated struct PoolFeedEligibility: Hashable, Sendable {
    let taste: FeedTaste
    let excludedIds: Set<String>
}

nonisolated enum PoolFeedService {
    /// The live fetch: the pool, then the direct path or the curated stand-ins.
    static let live: @Sendable (FeedSourceRequest) async -> FeedSourceBatch = poolFirst(
        transport: SupabasePoolFeedTransport(), circuit: .shared,
        guestRetries: Tuning.feedPoolGuestRetries,
        hasSession: { await SupabaseManager.accessToken() != nil },
        direct: { await FeedSourceService.fetch($0) },
        curated: { await FeedSourceService.curatedBatch($0) },
        guestStarter: { GuestFeedFallback.starterBatch($0, failure: $1) })

    /// A fetch that asks the pool first when the request carries a pool request
    /// (`FeedSourceRequest.pool`) and falls back otherwise. A fallback batch carries
    /// `poolFailure`; a pool batch carries `pool` (its page info) and no chart tokens.
    static func poolFirst(transport: any PoolFeedTransport,
                          circuit: PoolFeedCircuit,
                          tree: FeedTopicTree = .bundled,
                          enabled: Bool = Tuning.feedPoolEnabled,
                          directFallback: Bool = Tuning.feedDirectYouTubeFallback,
                          guestRetries: Int = 0,
                          hasSession: @escaping @Sendable () async -> Bool = { true },
                          direct: @escaping @Sendable (FeedSourceRequest) async -> FeedSourceBatch,
                          curated: @escaping @Sendable (FeedSourceRequest) async -> FeedSourceBatch,
                          guestStarter: (@Sendable (FeedSourceRequest, PoolFetchFailure) async -> FeedSourceBatch)? = nil,
                          clock: @escaping @Sendable () -> Date = { Date() }) -> @Sendable (FeedSourceRequest) async -> FeedSourceBatch {
        { request in
            let scope = request.poolScope ?? PoolFeedScope(languageCode: request.language.code)
            let wire = request.pool?.language == scope.languageCode ? request.pool : nil
            guard scope.languageCode == request.language.code else {
                return FeedSourceBatch(poolFailure: .invalidResponse)
            }
            // A guest has no session, and the direct path's key proxies need one: asking them would only
            // answer "no key". A guest gets the pool again, then the bundled starter set (`GuestFeedFallback`).
            let starter = await hasSession() ? nil : guestStarter
            @Sendable func fallback(_ failure: PoolFetchFailure) async -> FeedSourceBatch {
                var batch: FeedSourceBatch
                if let starter {
                    batch = await starter(request, failure)
                } else {
                    batch = directFallback ? await direct(directRequest(request)) : await curated(request)
                }
                guard batch.fallbackLanguageCode == scope.languageCode else { return FeedSourceBatch(poolFailure: failure) }
                batch.items = eligible(batch.items, wire: wire, local: request.poolEligibility, tree: tree, fallback: true)
                batch.poolFailure = failure
                return batch
            }
            /// Rest the pool after a failure: the usual rest, or the short one for a guest (the pool is all they have).
            @Sendable func rest() {
                if starter != nil {
                    circuit.failed(at: clock(), scope: scope, restFor: Tuning.feedPoolGuestRetryAfterSeconds)
                } else {
                    circuit.failed(at: clock(), scope: scope)
                }
            }
            guard enabled, var activeWire = wire else { return await fallback(request.pool == nil || !enabled ? .disabled : .invalidResponse) }
            guard circuit.allows(clock(), scope: scope) else { return await fallback(.skipped) }
            var answer = await transport.fetch(activeWire)
            if starter != nil {
                var retriesLeft = max(0, guestRetries)
                while retriesLeft > 0, case .failed(let failure) = answer, GuestFeedFallback.isTransient(failure) {
                    retriesLeft -= 1
                    answer = await transport.fetch(activeWire)
                }
            }
            // FE-15: a starter set not curated yet answers empty; ask once more as an ordinary
            // request instead of resting the pool on a learner's very first page.
            if activeWire.starter, case .response(let response) = answer,
               PoolFeedDecoding.page(response, request: activeWire, language: request.language, tree: tree)?.items.isEmpty ?? false {
                activeWire.starter = false
                activeWire.starterStage = nil
                answer = await transport.fetch(activeWire)
            }
            switch answer {
            case .failed(let failure):
                rest()
                return await fallback(failure)
            case .response(let response):
                guard let page = PoolFeedDecoding.page(response, request: activeWire, language: request.language, tree: tree) else {
                    rest()
                    return await fallback(.invalidResponse)
                }
                let items = eligible(page.items, wire: activeWire, local: request.poolEligibility, tree: tree)
                guard !items.isEmpty else {
                    // A first page with nothing: the pool is not stocked for this learner yet.
                    // A later empty page only means it ran dry; the current path tops it up.
                    if request.page == 0 { rest() }
                    return await fallback(.emptyFirstPage)
                }
                circuit.succeeded(scope: scope)
                var batch = FeedSourceBatch()
                batch.items = items
                let retainedBySource = Dictionary(grouping: items.compactMap { $0.origin?.source }, by: { $0 }).mapValues(\.count)
                batch.pool = PoolPageInfo(requestId: page.info.requestId, countsBySource: retainedBySource,
                                          rankerConfigVersion: page.info.rankerConfigVersion, lexiconVersion: page.info.lexiconVersion,
                                          droppedItems: page.info.droppedItems + page.items.count - items.count)
                return batch
            }
        }
    }

    private static func eligible(_ items: [FeedItem], wire: FeedV2Request?, local: PoolFeedEligibility?,
                                 tree: FeedTopicTree, fallback: Bool = false) -> [FeedItem] {
        let excluded = Set(wire?.exclude ?? []).union(local?.excludedIds ?? [])
        let creators = Set(wire?.blocked.creators ?? [])
        let hasChannelBlock = creators.contains { $0.hasPrefix("UC") && $0.utf8.count == 24 }
        let topics = Set(wire?.blocked.topics ?? [])
        return items.filter { item in
            guard !excluded.contains(item.id), local?.taste.hasSeen(item.id) != true,
                  local?.taste.allows(item) != false else { return false }
            if let wire, !wire.kinds.contains(item.kind) { return false }
            if fallback && item.kind.isVideo && hasChannelBlock && item.channelId == nil { return false }
            let articleURL = item.article?.url
            let outlet = item.newsCredit?.outletId ?? articleURL.flatMap { URL(string: $0)?.host }
            let refs = [item.channelId, outlet, item.official?.followRef]
            guard !refs.compactMap({ $0 }).contains(where: creators.contains) else { return false }
            let itemTopics = item.topics.map(\.id) + [tree.level1Node(for: item.topic)].compactMap { $0 }
            return !itemTopics.contains { id in topics.contains(id) || tree.ancestors(of: id).contains(where: topics.contains) }
        }
    }

    /// The direct path's request after pool pages: with no chart tokens to follow,
    /// it starts its charts again from the first page (the model drops repeats).
    static func directRequest(_ request: FeedSourceRequest) -> FeedSourceRequest {
        var direct = request
        if direct.chartTokens.isEmpty { direct.page = 0 }
        direct.pool = nil
        return direct
    }
}

// MARK: - Guest fallback (store phase B)

/// What a learner with no account gets when the pool cannot answer. The direct path is closed to a guest (its
/// key proxies need a session), so the order is: the pool, the pool once more on a passing failure, then the
/// bundled starter set.
///
/// The starter set is what ships in the app: the verified curated videos in `WatchCatalog` (none yet) and Okiri's
/// own cards, which the feed model adds. Today that is only the Today card when there is no content at all:
/// mini lessons, quick checks and speaking prompts join between content cards, and composing them alone is a
/// `FeedModel` edit that waits for the feed line. It deliberately bundles no third-party video metadata and no
/// dated news: stored YouTube data goes stale and is not ours to ship, and old news reads as broken.
nonisolated enum GuestFeedFallback {
    /// Whether asking again at once can plausibly succeed (a slow or dropped request, a server error).
    static func isTransient(_ failure: PoolFetchFailure) -> Bool {
        switch failure {
        case .timedOut, .network: return true
        case .http(let code): return code >= 500
        case .notConfigured, .invalidResponse, .emptyFirstPage, .skipped, .disabled: return false
        }
    }

    /// The reason the feed gives for the missing live cards: never "no key", which reads as a broken build.
    static func mediaFailure(for failure: PoolFetchFailure) -> MediaServiceFailure {
        failure == .network ? .offline : .serviceError
    }

    /// The bundled content cards for a page (the first page only), with an honest reason for what is missing.
    static func starterBatch(_ request: FeedSourceRequest, failure: PoolFetchFailure) -> FeedSourceBatch {
        var batch = FeedSourceBatch()
        let allowsVideo = request.includes(.short) || request.includes(.clip)
        if allowsVideo { batch.videoFailure = mediaFailure(for: failure) }
        let videos = allowsVideo && request.page == 0 ? FeedSourceService.curatedVideoItems(language: request.language) : []
        batch.items = FeedSourceService.deduplicated(videos.filter { request.includes($0.kind) })
        batch.fallbackLanguageCode = request.language.code
        return batch
    }
}

// MARK: - Store adapter

extension AppStore {
    /// The tier a feed request claims: MZ-7's resolved entitlement (`AppStore.entitlement`, EntitlementClient.swift).
    /// The server only ever lowers it to what it verifies (FE-7 `effectiveTier`).
    var feedEntitlement: PoolFeedEntitlement { entitlement.tier }

    /// FE-8: what a pool request for `language` is built from. `held` are the ids the
    /// feed already holds (on screen and unshown); the seen list follows them. The
    /// learning lemmas are sent only for the store's own target language (the
    /// vocabulary model is that language's).
    func poolFeedInputs(language: FeedLanguage, requestId: String, held: [String], now: Date = Date()) -> PoolFeedInputs {
        let taste = allFeedTastes[language.code] ?? FeedTaste()
        let lemmas = currentTargetLanguage.code == language.code ? learningLemmaIds(now: now) : []
        return PoolFeedInputs(
            requestId: requestId,
            language: language,
            nativeLanguageCode: currentLanguagePair.native.code,
            level: learnerLevel,
            taste: taste,
            learningLemmaIds: lemmas,
            // Unplayable videos (the player refused them here) go right after the held cards,
            // so the server never sends them back (docs/unavailable-videos.md).
            exclude: PoolFeedRequests.exclusions(held: held + PoolFeedRequests.unplayableExclusions(taste),
                                                 seen: taste.recentlySeen),
            entitlement: feedEntitlement,
            countryCode: Locale.current.region?.identifier,
            seed: PoolFeedRequests.seed(from: requestId),
            newsPrefs: newsPreferences.preferences(language: language.code),   // FE-14
            // Engine audit E1: the search → pool route (FE-16). The scoped history is
            // written by Smart Search for this account and target; nothing read it, so the
            // request always sent `[]` and the server's `search` source stayed off.
            searchTopics: SearchHistoryStore().activeTopicIds(
                for: SearchHistoryScope(accountID: lastSignedInUserId, languageCode: language.code), now: now)
        )
    }
}
