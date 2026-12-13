//
//  MicroPackService.swift
//  Okiri
//
//  FE-13: the device client of the core-words track. It reads one page of the
//  track for the learner's core band (`lessons` op "track"), picks the next packs
//  in the server's order (skipping packs whose words are all proven or already
//  met, within the day's new-word budget), fetches each pack's shared library
//  item (`lessons` get with a `packId`), adopts its gaps stamped with their lemmas,
//  and keeps the pack cards on a shelf the feed reads synchronously
//  (`FeedMicroPackSource`).
//
//  The network calls are the only thing here that is not pure; tests inject their
//  own transport. The requests carry the band's ordinal, a pack id and the
//  rounded coverage profile — never the learner's word list.
//

import Foundation
import Supabase

// MARK: - The feed's view of packs

/// What the feed reads: the pack cards ready now (synchronously, any context), and a
/// nudge to refill the shelf in the background (on load).
nonisolated struct FeedMicroPackSource: Sendable {
    let cards: @Sendable (_ languageCode: String) -> [FeedItem]
    let refresh: @Sendable @MainActor (_ language: TargetLanguageConfig, _ now: Date) -> Void

    init(cards: @escaping @Sendable (String) -> [FeedItem],
         refresh: @escaping @Sendable @MainActor (TargetLanguageConfig, Date) -> Void = { _, _ in }) {
        self.cards = cards
        self.refresh = refresh
    }

    /// No packs (tests, previews, a language without a lexicon).
    static let none = FeedMicroPackSource(cards: { _ in [] })
}

// MARK: - Transport

nonisolated protocol MicroPackTransport: Sendable {
    func track(_ request: CoreTrackRequest) async -> CoreTrackResponse?
    func pack(_ request: CorePackGetRequest) async throws -> CorePackReply?
}

/// Only the library's explicit misses allow deferral. A gateway 404, failed connection,
/// rate limit or undecodable reply keeps the current place in the track.
nonisolated struct MissingCorePack: Error {
    private struct Body: Decodable { let error: String }
    static func confirmed(status: Int, data: Data) -> Bool {
        guard status == 404, let body = try? JSONDecoder().decode(Body.self, from: data) else { return false }
        return body.error == "no_shared_item" || body.error == "pack_not_found"
    }
}

/// The live transport: `functions.invoke("lessons")` with the learner's session (guests need none).
nonisolated struct SupabaseMicroPackTransport: MicroPackTransport {
    func track(_ request: CoreTrackRequest) async -> CoreTrackResponse? {
        guard let client = await MainActor.run(body: { SupabaseManager.client }) else { return nil }
        return try? await client.functions.invoke(Tuning.packFunction, options: FunctionInvokeOptions(body: request))
    }

    func pack(_ request: CorePackGetRequest) async throws -> CorePackReply? {
        guard let client = await MainActor.run(body: { SupabaseManager.client }) else { return nil }
        do {
            let reply: CorePackReply = try await client.functions.invoke(Tuning.packFunction, options: FunctionInvokeOptions(body: request))
            return reply
        } catch FunctionsError.httpError(let code, let data) where MissingCorePack.confirmed(status: code, data: data) {
            throw MissingCorePack()
        }
    }
}

// MARK: - The shelf

/// Pack cards ready for the feed, per target language. Read from any context, written on the main actor.
nonisolated final class MicroPackShelf: @unchecked Sendable {
    private let lock = NSLock()
    private var cards: [String: [FeedItem]] = [:]

    func put(_ card: FeedItem, languageCode: String) {
        lock.lock()
        defer { lock.unlock() }
        var list = cards[languageCode] ?? []
        guard !list.contains(where: { $0.id == card.id }) else { return }
        list.append(card)
        if list.count > max(1, Tuning.packShelfSize) { list.removeFirst(list.count - max(1, Tuning.packShelfSize)) }
        cards[languageCode] = list
    }

    func cards(languageCode: String) -> [FeedItem] {
        lock.lock()
        defer { lock.unlock() }
        return cards[languageCode] ?? []
    }

    /// Drops the cards the predicate names (answered, or every word proven since).
    func remove(languageCode: String, where drop: (FeedItem) -> Bool) {
        lock.lock()
        defer { lock.unlock() }
        cards[languageCode]?.removeAll(where: drop)
    }
}

// MARK: - The track cursor

/// Where the learner is in each band of the track, per language: the next ordinal to
/// read and the packs already consumed. Device-only (a convenience: the server's
/// order and the vocabulary model decide what is shown).
nonisolated struct CoreTrackCursor: Codable, Hashable, Sendable {
    /// Band (as a string key) → the next ordinal to read.
    var nextOrdinal: [String: Int] = [:]
    /// Earliest unavailable ordinal per band. Optional for cursors saved before this field.
    var retryOrdinal: [String: Int]?
    /// Packs already fetched and shown (most recent last, capped).
    var consumed: [String] = []

    static let consumedCap = Tuning.packConsumedCap

    mutating func consume(_ packId: String) {
        consumed.removeAll { $0 == packId }
        consumed.append(packId)
        if consumed.count > Self.consumedCap { consumed.removeFirst(consumed.count - Self.consumedCap) }
    }
}

// MARK: - Service

@MainActor
final class MicroPackService {
    let store: AppStore
    private let transport: any MicroPackTransport
    private let defaults: UserDefaults?
    let shelf = MicroPackShelf()
    private var cursors: LanguageKeyed<CoreTrackCursor>
    private var lastRefresh: [String: Date] = [:]
    private var running: Set<String> = []

    static let cursorKey = "ff.corePackCursor.v1"

    init(store: AppStore, transport: any MicroPackTransport = SupabaseMicroPackTransport(), defaults: UserDefaults? = nil) {
        self.store = store
        self.transport = transport
        self.defaults = defaults
        if let data = defaults?.data(forKey: Self.cursorKey),
           let decoded = try? JSONDecoder().decode(LanguageKeyed<CoreTrackCursor>.self, from: data) {
            cursors = decoded
        } else {
            cursors = LanguageKeyed()
        }
    }

    /// The live service for the app: the standard defaults domain.
    static func live(store: AppStore) -> MicroPackService {
        MicroPackService(store: store, defaults: .standard)
    }

    /// The feed's source over this service's shelf (it keeps the service alive). The feed drops
    /// cards whose words are all proven since they were shelved.
    func source() -> FeedMicroPackSource {
        let shelf = self.shelf
        return FeedMicroPackSource(
            cards: { code in shelf.cards(languageCode: code) },
            refresh: { language, now in self.refreshInBackground(language: language, now: now) })
    }

    func cursor(for languageCode: String) -> CoreTrackCursor { cursors[languageCode] ?? CoreTrackCursor() }

    /// Starts a refill unless one is running or the last was under `packRefreshMinIntervalSeconds` ago.
    func refreshInBackground(language: TargetLanguageConfig, now: Date) {
        let code = language.code
        guard !running.contains(code) else { return }
        if let last = lastRefresh[code], now.timeIntervalSince(last) < Tuning.packRefreshMinIntervalSeconds { return }
        running.insert(code)
        Task { @MainActor [weak self] in
            await self?.refill(language: language, now: now)
            self?.running.remove(code)
        }
    }

    /// Fills the shelf for `language`: the core band's next packs in the server's order,
    /// within today's new-word budget. Returns the cards added.
    @discardableResult
    func refill(language: TargetLanguageConfig, now: Date) async -> [FeedItem] {
        let code = language.code
        lastRefresh[code] = now
        // A feed in another language than the store's never reads this one's words.
        guard store.currentTargetLanguage.code == code else { return [] }
        let snapshot = store.vocabularySnapshot(now: now)
        shelf.remove(languageCode: code) { card in
            MicroPackFlow.isAllProven(card.lex?.lemmaIds ?? [], snapshot: snapshot) || store.feedTaste.hasSeen(card.id)
        }
        let ready = shelf.cards(languageCode: code).count
        let today = store.vocabularyDay(now)
        let budget = MicroPackFlow.packsAllowed(newWordsToday: MicroPackFlow.newWords(on: today, gaps: store.gaps, calendar: store.calendar),
                                                packSize: Tuning.packWordsPerPack)
        let wanted = min(max(0, Tuning.packShelfSize - ready), budget)
        guard wanted > 0 else { return [] }

        let band = snapshot.coreBand
        let activation = store.learnerActivation
        var cursor = cursors[code] ?? CoreTrackCursor()
        let after = cursor.nextOrdinal[String(band)] ?? 0
        guard let page = await transport.track(CoreTrackRequest(language: code, band: band, after: after, limit: Tuning.packPageSize)),
              code == store.activeLanguageCode, activation == store.learnerActivation,
              page.v == LessonLibraryContract.version, page.language == code, page.band == band else { return [] }

        let introduced = MicroPackFlow.introducedLemmas(store.gaps)
        let picks = MicroPackFlow.next(page.packs, snapshot: snapshot, introduced: introduced,
                                       consumed: Set(cursor.consumed), limit: wanted)
        var added: [FeedItem] = []
        var missing = Set<String>()
        let key = String(band)
        for ref in picks {
            guard activation == store.learnerActivation else { return [] }
            do {
                guard let card = try await fetchCard(ref, language: language, snapshot: snapshot, now: now) else { continue }
                guard activation == store.learnerActivation else { return [] }
                shelf.put(card, languageCode: code)
                cursor.consume(ref.packId)
                added.append(card)
            } catch is MissingCorePack {
                missing.insert(ref.packId)
                if cursor.retryOrdinal == nil { cursor.retryOrdinal = [:] }
                let firstMissing = min(ref.ordinal, cursor.retryOrdinal?[key] ?? ref.ordinal)
                cursor.retryOrdinal?[key] = firstMissing
            } catch {
                continue
            }
        }
        guard activation == store.learnerActivation else { return [] }
        let next = Self.advance(after: after, page: page, cursor: cursor) { ref in
            missing.contains(ref.packId) || MicroPackFlow.next([ref], snapshot: snapshot, introduced: introduced, consumed: [], limit: 1).isEmpty
        }
        cursor.nextOrdinal[key] = next
        // Revisit holes only after finishing the band. Never mark them learned or consume the word budget.
        if page.next == nil, page.packs.allSatisfy({ $0.ordinal < next }),
           let retry = cursor.retryOrdinal?.removeValue(forKey: key) {
            cursor.nextOrdinal[key] = retry
        }
        cursors[code] = cursor
        persistCursors()
        return added
    }

    /// The ordinal to read next in a band: past every pack of the page, in order, that is consumed
    /// or of no use (`useless`: all proven, or nothing new), stopping at the first pack still
    /// wanted (over the day's budget, or one that failed to load: asked for again next time).
    /// A page used up continues at the server's `next`.
    nonisolated static func advance(after: Int, page: CoreTrackResponse, cursor: CoreTrackCursor,
                                    useless: (CorePackRef) -> Bool) -> Int {
        var next = after
        for ref in page.packs {
            guard cursor.consumed.contains(ref.packId) || useless(ref) else { return next }
            next = ref.ordinal + 1
        }
        return page.next.map { max(next, $0) } ?? next
    }

    /// One pack's shared library item as a feed card, its gaps adopted and stamped.
    private func fetchCard(_ ref: CorePackRef, language: TargetLanguageConfig, snapshot: VocabularySnapshot,
                           now: Date) async throws -> FeedItem? {
        guard language.code == store.activeLanguageCode else { return nil }
        let activation = store.learnerActivation
        let native = store.languagePair?.native.code ?? LanguagePair.default.native.code
        guard native != language.code else { return nil }
        let learner = LessonLibraryRequests.learner(coverageByBand: snapshot.textBandKnown, recurringErrors: [],
                                                    interests: [], seenItemIds: [])
        let request = CorePackGetRequest(requestId: UUID().uuidString.lowercased(),
                                         entitlement: store.feedEntitlement.rawValue,
                                         need: CorePackNeed(language: language.code, nativeLanguage: native,
                                                            level: store.learnerLevel, packId: ref.packId),
                                         learner: learner)
        guard let reply = try await transport.pack(request), activation == store.learnerActivation,
              language.code == store.activeLanguageCode, reply.response.requestId == request.requestId,
              reply.response.v == LessonLibraryContract.version,
              let item = reply.response.item, item.language == language.code, item.type == .wordPack,
              item.nativeLanguage == nil || item.nativeLanguage == native,
              item.status != .retired, let map = reply.pack, map.packId == ref.packId,
              let pack = MicroPackFlow.make(item: item, lemmaMap: map) else { return nil }
        store.adoptMicroPack(pack, item: item, now: now)
        return MicroPackFlow.card(pack, language: language)
    }

    private func persistCursors() {
        guard let defaults, let data = try? JSONEncoder().encode(cursors) else { return }
        defaults.set(data, forKey: Self.cursorKey)
    }
}

// MARK: - Store

extension AppStore {
    /// FE-13: a pack's words join the record: its drill questions' gaps (adopted once, then
    /// stamped with their lemmas, so every answer is word evidence through `recordReview`), and a
    /// review card for each word no question drills (pass 3: "the word joins Learning
    /// automatically"). Returns how many gaps were added.
    @discardableResult
    func adoptMicroPack(_ pack: MicroPack, item: LibraryItem, now: Date = Date()) -> Int {
        var added = adoptLibraryGaps(for: item, now: now)
        for stamp in MicroPackFlow.stamps(for: pack) {
            stampLemma(gapId: stamp.gapId, lemmaId: stamp.lemmaId, band: stamp.band)
        }
        let category = item.conceptId.flatMap { concept($0)?.category }
        let existing = Set(gaps.map(\.id))
        let words = MicroPackFlow.entryGaps(for: pack, category: category, conceptId: item.conceptId, now: now)
            .filter { !existing.contains($0.id) }
        if !words.isEmpty {
            gaps.append(contentsOf: words)
            added += words.count
            save()
        }
        return added
    }

    /// FE-13: graded checks on pack words met on an earlier day (`MicroPackFlow.wordChecks`: recall
    /// or recognition, whichever the word still misses), for a feed in the store's current language.
    func feedPackWordChecks(now: Date, language: FeedLanguage, limit: Int = Tuning.packWordCheckPoolSize) -> [FeedItem] {
        guard language.code == currentTargetLanguage.code else { return [] }
        return MicroPackFlow.wordChecks(gaps: gaps, model: vocabularyModel, day: vocabularyDay(now), calendar: calendar,
                                        language: language, limit: limit)
    }

    /// FE-13: a meaning quick check on a pack word is graded word evidence (build plan §2.7: "the
    /// current casual word quick checks stay casual unless they come from a pack's words"). Books
    /// nothing for any other gap. Returns whether it booked.
    @discardableResult
    func recordPackWordCheck(gapId: String, correct: Bool, now: Date = Date()) -> Bool {
        guard gapId.hasPrefix("lib-"), let gap = gaps.first(where: { $0.id == gapId }),
              let lemmaId = gap.lemmaId, let band = gap.frequencyBand else { return false }
        recordVocabularyAnswer(lemmaId: lemmaId, band: band, correct: correct, format: .multipleChoice, now: now)
        return true
    }
}
