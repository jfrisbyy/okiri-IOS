//
//  LessonLibraryClient.swift
//  Okiri
//
//  The device client of the shared lesson library (wave 2): asks the `lessons`
//  Edge Function for one need, adopts the answer's gaps into the record (so every
//  answer goes through the lesson evidence path), keeps a small per-session cache,
//  reports outcomes, and keeps comprehension checks ready for the feed's
//  synchronous check source (FE-12's `FeedComprehensionCheckSource`).
//
//  The network call is the only thing here that is not pure; tests inject their
//  own transport and never touch the network. The request carries the coverage
//  profile, never a word list (`LessonLibraryRequests`).
//

import Foundation
import Supabase

// MARK: - Transport

/// What one get call came back with.
nonisolated enum LibraryFetchResult: Hashable, Sendable {
    case response(LibraryResponse)
    /// A non-2xx answer (no shared item, a cap, the budget, a failed generation) or a network failure (nil).
    case failed(status: Int?)
    /// No Supabase client (no key configured).
    case notConfigured
}

nonisolated protocol LessonLibraryTransport: Sendable {
    func get(_ request: LibraryGetRequest) async -> LibraryFetchResult
    func outcome(_ request: LibraryOutcomeRequest) async -> Bool
}

/// The live transport: one `functions.invoke("lessons")`, with the signed-in
/// learner's session token (the server reads the tier it can verify from it).
nonisolated struct SupabaseLessonLibraryTransport: LessonLibraryTransport {
    func get(_ request: LibraryGetRequest) async -> LibraryFetchResult {
        guard let client = await MainActor.run(body: { SupabaseManager.client }) else { return .notConfigured }
        do {
            let reply: LibraryResponse = try await client.functions.invoke(
                LessonLibraryContract.functionName, options: FunctionInvokeOptions(body: request))
            return .response(reply)
        } catch FunctionsError.httpError(let code, _) {
            return .failed(status: code)
        } catch {
            return .failed(status: nil)
        }
    }

    func outcome(_ request: LibraryOutcomeRequest) async -> Bool {
        guard let client = await MainActor.run(body: { SupabaseManager.client }) else { return false }
        do {
            let _: LibraryOutcomeResponse = try await client.functions.invoke(
                LessonLibraryContract.functionName, options: FunctionInvokeOptions(body: request))
            return true
        } catch {
            return false
        }
    }
}

// MARK: - Ready comprehension checks

/// Comprehension-check cards ready for the feed, keyed by target, native language, card and level.
/// Read synchronously from any context (the feed's check source is a plain
/// `@Sendable` closure), written by the client on the main actor.
nonisolated final class LibraryCheckShelf: @unchecked Sendable {
    private struct Key: Hashable {
        let targetLanguage: String
        let nativeLanguage: String
        let contentId: String
        let level: CEFRLevel
    }

    private let lock = NSLock()
    private var cards: [Key: FeedItem] = [:]
    private var order: [Key] = []
    private let capacity: Int

    init(capacity: Int = Tuning.lessonLibraryCheckCacheSize) {
        self.capacity = max(1, capacity)
    }

    func put(_ card: FeedItem, contentId: String, level: CEFRLevel, targetLanguage: String, nativeLanguage: String) {
        let key = Key(targetLanguage: targetLanguage, nativeLanguage: nativeLanguage, contentId: contentId, level: level)
        lock.lock()
        defer { lock.unlock() }
        if cards[key] == nil { order.append(key) }
        cards[key] = card
        while order.count > capacity {
            cards[order.removeFirst()] = nil
        }
    }

    func card(contentId: String, level: CEFRLevel, targetLanguage: String, nativeLanguage: String) -> FeedItem? {
        let key = Key(targetLanguage: targetLanguage, nativeLanguage: nativeLanguage, contentId: contentId, level: level)
        lock.lock()
        defer { lock.unlock() }
        return cards[key]
    }

    var count: Int {
        lock.lock()
        defer { lock.unlock() }
        return cards.count
    }
}

// MARK: - Client

@MainActor
final class LessonLibraryClient {
    let store: AppStore
    private let transport: any LessonLibraryTransport
    /// The learner's own language (ISO 639), for explanations.
    var nativeLanguageCode: String
    /// "guest" | "free" | "paid" as the app believes it (a hint; the server verifies).
    var entitlement: String?
    private var cache: [LibraryNeed: LibraryItem] = [:]
    private var cacheOrder: [LibraryNeed] = []
    private var seenItemsByLanguage: [String: [String]] = [:]
    /// Library items served for the active language, newest first.
    var seenItemIds: [String] { seenItemsByLanguage[store.activeLanguageCode] ?? [] }
    /// Comprehension checks ready for the feed.
    let checks = LibraryCheckShelf()
    /// The last failure status, for diagnostics (nil after a success).
    private(set) var lastFailure: LibraryFetchResult?

    init(store: AppStore, nativeLanguageCode: String, entitlement: String? = nil,
         transport: any LessonLibraryTransport = SupabaseLessonLibraryTransport()) {
        self.store = store
        self.nativeLanguageCode = nativeLanguageCode
        self.entitlement = entitlement
        self.transport = transport
    }

    /// The library item for a need: from this session's cache, else the server. The
    /// item must be for the need's language and type and decode whole; its gaps are
    /// adopted into the record before it is returned, so its answers are recorded
    /// like any lesson item's. Nil when nothing came back.
    func fetch(_ need: LibraryNeed, learner: LibraryLearnerContext, now: Date = Date(),
               requestId: UUID = UUID()) async -> LibraryItem? {
        guard need.language == store.activeLanguageCode else { return nil }
        if let hit = cache[need] { return hit }
        let request = LibraryGetRequest(requestId: requestId.uuidString.lowercased(), entitlement: entitlement,
                                        need: need, learner: learner)
        let result = await transport.get(request)
        guard need.language == store.activeLanguageCode else { return nil }
        guard case .response(let reply) = result, reply.v == LessonLibraryContract.version,
              let item = reply.item, item.language == need.language, item.type == need.type,
              item.nativeLanguage == nil || item.nativeLanguage == need.nativeLanguage,
              item.status != .retired else {
            lastFailure = result
            return nil
        }
        lastFailure = nil
        store.adoptLibraryGaps(for: item, now: now)
        remember(item, key: need)
        return item
    }

    private func remember(_ item: LibraryItem, key: LibraryNeed) {
        if cache[key] == nil { cacheOrder.append(key) }
        cache[key] = item
        while cacheOrder.count > max(1, Tuning.lessonLibraryCacheSize) {
            cache[cacheOrder.removeFirst()] = nil
        }
        var seen = seenItemsByLanguage[item.language] ?? []
        seen.removeAll { $0 == item.id }
        seen.insert(item.id, at: 0)
        seenItemsByLanguage[item.language] = Array(seen.prefix(Tuning.lessonLibraryMaxSeenIds))
    }

    /// Asks for a content card's comprehension check at `level` and keeps it ready for
    /// the feed. Returns the check card, or nil when the card has no source or the
    /// server has none (a source text it cannot fetch, a cap).
    @discardableResult
    func prepareComprehensionCheck(for content: FeedItem, level: CEFRLevel, language: FeedLanguage,
                                   learner: LibraryLearnerContext, now: Date = Date()) async -> FeedItem? {
        guard language.code == store.activeLanguageCode else { return nil }
        let native = nativeLanguageCode
        if let ready = checks.card(contentId: content.id, level: level, targetLanguage: language.code, nativeLanguage: native) {
            return ready
        }
        guard let source = LessonLibraryRequests.comprehensionSource(for: content) else { return nil }
        let need = LessonLibraryRequests.need(.comprehensionCheck, language: language, nativeLanguageCode: native,
                                              level: level, source: source)
        guard let item = await fetch(need, learner: learner, now: now),
              let check = LessonLibraryCards.comprehensionCheck(from: item) else { return nil }
        let concept = item.questions.first(where: { $0.role == .word })?.conceptId
        let card = LessonLibraryCards.comprehensionCard(check, contentItemId: content.id, conceptId: concept, language: language)
        checks.put(card, contentId: content.id, level: level, targetLanguage: language.code, nativeLanguage: native)
        return card
    }

    /// The feed's synchronous check source over the ready checks.
    func comprehensionCheckSource(targetLanguage: String) -> FeedComprehensionCheckSource {
        let shelf = checks
        let native = nativeLanguageCode
        return FeedComprehensionCheckSource { item, level in
            shelf.card(contentId: item.id, level: level, targetLanguage: targetLanguage, nativeLanguage: native)
        }
    }

    /// Reports how a served item went (completion, accuracy, close-enough answers, a
    /// "this looks wrong" report). Counts only, no user id in the body.
    @discardableResult
    func report(itemId: String, outcome: LibraryItemOutcome) async -> Bool {
        await transport.outcome(LibraryOutcomeRequest(itemId: itemId, outcome: outcome))
    }
}
