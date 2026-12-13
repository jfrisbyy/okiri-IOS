//
//  MicroPackTests.swift
//  OkiriTests
//
//  FE-13, micro packs on the device: the core-words track decodes (ordinals, lemma
//  ids, bands — never a rank or a word); a shared library word pack becomes a pack
//  card (intro → drill → sign-off, recognition first, then recall); its answers book
//  word evidence per item with the right format through the lesson evidence path;
//  a pack whose words are all proven is skipped; the server's order is consumed as
//  given, never sorted by rank; the planner gives beginners a word pack first; a
//  quick check on a pack word is graded. Placeholder text only; every language-keyed
//  test runs for French and the synthetic "xx".
//

import Foundation
import Testing
@testable import Okiri

/// The fixture's word pack (entries tgt-a … tgt-d; q1 mc on tgt-a, q2 tf on tgt-b, q3 translate tgt-c), re-keyed to a language.
private func packItem(_ language: String) throws -> LibraryItem {
    let data = try #require(FeedContractFixtures.data("lessons/library_responses.json"))
    let root = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
    let all = try #require(root["responses"] as? [[String: Any]])
    var match = try #require(all.first { (($0["item"] as? [String: Any])?["type"] as? String) == "word_pack" })
    var item = try #require(match["item"] as? [String: Any])
    item["language"] = language
    item["personal"] = false
    match["item"] = item
    let reply = try JSONDecoder().decode(LibraryResponse.self, from: JSONSerialization.data(withJSONObject: match))
    return try #require(reply.item)
}

/// The pack's lemma map: tgt-a … tgt-d as lemmas 101 … 104 (bands 1, 1, 2, 2).
private func lemmaMap(_ language: String, ids: [Int] = [101, 102, 103, 104]) -> CorePackLemmaMap {
    let targets = ["tgt-a", "tgt-b", "tgt-c", "tgt-d"]
    let lemmas = zip(ids, targets).enumerated().map { i, pair in CorePackLemma(lemmaId: pair.0, band: i < 2 ? 1 : 2, target: pair.1) }
    return CorePackLemmaMap(packId: "core:\(language):\(ids.map(String.init).joined(separator: "."))", lemmas: lemmas)
}

private func ref(_ language: String, ordinal: Int, ids: [Int], band: Int = 1) -> CorePackRef {
    let json = """
    {"packId": "core:\(language):\(ids.map(String.init).joined(separator: "."))", "kind": "word", "band": \(band), "ordinal": \(ordinal), "lemmaIds": \(ids)}
    """
    return try! JSONDecoder().decode(CorePackRef.self, from: Data(json.utf8))
}

private func snapshot(_ language: TargetLanguageConfig, proven: Set<Int> = []) -> VocabularySnapshot {
    VocabularySnapshot(languageCode: language.code, day: 0, level: .A1, bandKnown: [0.5, 0.2, 0.1, 0, 0, 0, 0, 0],
                       trackedKnown: [:], proven: proven, learningLemmaIds: [])
}

/// A transport that answers the track from a fixed page and every pack from the fixture item.
private final class StubPackTransport: MicroPackTransport, @unchecked Sendable {
    private let lock = NSLock()
    private var _tracks: [CoreTrackRequest] = []
    private var _packs: [CorePackGetRequest] = []
    let page: @Sendable (CoreTrackRequest) -> CoreTrackResponse?
    let item: LibraryItem
    let maps: [String: CorePackLemmaMap]
    let missing: Set<String>
    let beforePackReply: @Sendable () async -> Void

    init(item: LibraryItem, maps: [CorePackLemmaMap], missing: Set<String> = [], beforePackReply: @escaping @Sendable () async -> Void = {},
         page: @escaping @Sendable (CoreTrackRequest) -> CoreTrackResponse?) {
        self.missing = missing
        self.item = item
        self.maps = Dictionary(uniqueKeysWithValues: maps.map { ($0.packId, $0) })
        self.beforePackReply = beforePackReply
        self.page = page
    }

    var tracks: [CoreTrackRequest] { lock.withLock { _tracks } }
    var packs: [CorePackGetRequest] { lock.withLock { _packs } }

    func track(_ request: CoreTrackRequest) async -> CoreTrackResponse? {
        lock.withLock { _tracks.append(request) }
        return page(request)
    }

    func pack(_ request: CorePackGetRequest) async throws -> CorePackReply? {
        lock.withLock { _packs.append(request) }
        await beforePackReply()
        if missing.contains(request.need.packId) { throw MissingCorePack() }
        guard let map = maps[request.need.packId],
              let response = try? Self.response(item: item, requestId: request.requestId) else { return nil }
        return CorePackReply(response: response, pack: map)
    }

    /// The library response for the item (re-encoded through the fixture's JSON shape).
    static func response(item: LibraryItem, requestId: String) throws -> LibraryResponse {
        let data = try #require(FeedContractFixtures.data("lessons/library_responses.json"))
        let root = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        let all = try #require(root["responses"] as? [[String: Any]])
        var match = try #require(all.first { (($0["item"] as? [String: Any])?["type"] as? String) == "word_pack" })
        var raw = try #require(match["item"] as? [String: Any])
        raw["language"] = item.language
        raw["personal"] = false
        match["item"] = raw
        match["requestId"] = requestId
        return try JSONDecoder().decode(LibraryResponse.self, from: JSONSerialization.data(withJSONObject: match))
    }
}

private func trackPage(_ language: String, band: Int = 1, packs: [CorePackRef], next: Int? = nil) -> CoreTrackResponse {
    let list = packs.map { p in
        "{\"packId\": \"\(p.packId)\", \"kind\": \"word\", \"band\": \(p.band), \"ordinal\": \(p.ordinal), \"lemmaIds\": \(p.lemmaIds)}"
    }.joined(separator: ",")
    let json = "{\"v\": 1, \"language\": \"\(language)\", \"band\": \(band), \"packs\": [\(list)], \"next\": \(next.map(String.init) ?? "null")}"
    return try! JSONDecoder().decode(CoreTrackResponse.self, from: Data(json.utf8))
}

@MainActor
struct MicroPackTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day

    // MARK: - The track

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aTrackPageDecodesOrdinalsIdsAndBandsAndDropsMalformedPacks(_ language: TargetLanguageConfig) throws {
        let code = language.code
        let json = """
        {"v": 1, "language": "\(code)", "band": 2, "next": 8, "packs": [
          {"packId": "core:\(code):5.6.7", "kind": "word", "band": 2, "ordinal": 6, "lemmaIds": [5, 6, 7]},
          {"packId": "core:\(code):8.8.9", "kind": "word", "band": 2, "ordinal": 7, "lemmaIds": [8, 8, 9]},
          {"packId": "elsewhere", "kind": "word", "band": 2, "ordinal": 7, "lemmaIds": [1, 2, 3]},
          {"packId": "core:\(code):1.2.3", "kind": "word", "band": 9, "ordinal": 7, "lemmaIds": [1, 2, 3]},
          {"broken": true}
        ]}
        """
        let page = try JSONDecoder().decode(CoreTrackResponse.self, from: Data(json.utf8))
        #expect(page.packs.map(\.packId) == ["core:\(code):5.6.7"], "duplicate ids, foreign ids, bad bands and broken rows are dropped")
        #expect(page.next == 8 && page.band == 2)
        let request = String(decoding: try JSONEncoder().encode(CoreTrackRequest(language: code, band: 2, after: 6, limit: 6)), as: UTF8.self)
        #expect(request.contains("\"op\":\"track\"") && !request.contains("rank"))
    }

    // MARK: - Building a pack

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aLibraryWordPackBecomesAPackCardWithItsLemmas(_ language: TargetLanguageConfig) throws {
        let item = try packItem(language.code)
        let pack = try #require(MicroPackFlow.make(item: item, lemmaMap: lemmaMap(language.code)))
        #expect(pack.kind == .word && pack.packId == "core:\(language.code):101.102.103.104")
        #expect(pack.lemmaIds == [101, 102, 103, 104])
        #expect(pack.items.count >= Tuning.packMinItems && pack.items.count <= Tuning.packMaxItems)
        // Recognition first, then recall.
        let firstTyped = try #require(pack.drill.firstIndex { $0.isTyped })
        #expect(pack.drill[..<firstTyped].allSatisfy { !$0.isTyped } && pack.drill[firstTyped...].allSatisfy(\.isTyped))
        #expect(pack.drillLemmaIds == [101, 102, 103])
        // Drilled words keep their question's gap; the undrilled word gets its own review card.
        #expect(pack.items[3].gapSeedId == MicroPackFlow.entryGapId(itemId: item.id, index: 3))
        #expect(pack.items[0].gapSeedId == LessonLibraryCards.gapId(itemId: item.id, questionId: "q1"))
        let card = MicroPackFlow.card(pack, language: language)
        #expect(card.kind == .microLesson && MicroPackFlow.isPackCard(card) && MicroPackFlow.kind(ofCardId: card.id) == .word)
        #expect(card.lex?.lemmaIds == [101, 102, 103, 104] && card.lex?.bands == [1, 1, 2, 2] && card.lex?.isWellFormed == true)
        #expect(card.microLesson?.items.count == pack.drill.count)
        #expect(card.microLesson?.rule.contains("tgt-a") == true, "the intro lists the item's own words")
        let candidate = try #require(LearningCardCandidate.from(card))
        #expect(candidate.kind == .wordPack && candidate.lemmaIds == [101, 102, 103, 104])
        #expect(candidate.evidenceKinds.isSuperset(of: [.recognition, .recall]))
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aPackThatDoesNotTeachEveryLemmaOrIsTheWrongSizeIsNotShown(_ language: TargetLanguageConfig) throws {
        let item = try packItem(language.code)
        var map = lemmaMap(language.code)
        map = CorePackLemmaMap(packId: map.packId, lemmas: map.lemmas + [CorePackLemma(lemmaId: 105, band: 1, target: "tgt-z")])
        #expect(MicroPackFlow.make(item: item, lemmaMap: map) == nil, "a lemma the item does not teach")
        // Without a lemma map (a phrase or scenario pack from the library) it still shows, with no lemmas.
        let plain = try #require(MicroPackFlow.make(item: item))
        #expect(plain.lemmaIds.isEmpty && MicroPackFlow.lex(plain) == nil && plain.packId == nil)
    }

    @Test func thePackFlowRunsIntroThenTheDrillThenTheSignOff() {
        #expect(MicroPackFlow.phase(itemCount: 3, answered: [], introDone: false) == .intro)
        #expect(MicroPackFlow.phase(itemCount: 3, answered: [], introDone: true) == .item(0))
        #expect(MicroPackFlow.phase(itemCount: 3, answered: [0], introDone: true) == .item(1))
        #expect(MicroPackFlow.phase(itemCount: 3, answered: [0, 2], introDone: true) == .item(1))
        #expect(MicroPackFlow.phase(itemCount: 3, answered: [0, 1, 2], introDone: true) == .signOff)
        #expect(MicroPackFlow.phase(itemCount: 0, answered: [], introDone: true) == .signOff)
    }

    // MARK: - Evidence

    @Test func everyDrillAnswerBooksWordEvidenceOnItsLemmaWithTheRightFormat() throws {
        let store = EngineFixtures.store()
        let language = store.currentTargetLanguage
        let item = try packItem(language.code)
        let pack = try #require(MicroPackFlow.make(item: item, lemmaMap: lemmaMap(language.code)))
        let added = store.adoptMicroPack(pack, item: item, now: now)
        #expect(added == 4, "three drill gaps and one review card for the undrilled word")
        #expect(store.adoptMicroPack(pack, item: item, now: now) == 0, "adopted once")
        // Every pack word joined Learning, stamped with its lemma.
        #expect(Set(store.gaps.compactMap(\.lemmaId)).isSuperset(of: [101, 102, 103, 104]))
        let card = MicroPackFlow.card(pack, language: language)
        let model = FeedModel(store: store, language: language,
                              sources: FeedSources(fetch: { _ in FeedSourceBatch() }, transcript: { _ in .noCaptions }), seed: 1)
        let lesson = try #require(card.microLesson)
        for (i, question) in lesson.items.enumerated() {
            if let typed = question.typed {
                #expect(model.answerMicroLessonTyped(card, itemIndex: i, typed: typed.answer, now: now)?.countsAsCorrect == true)
            } else {
                #expect(model.answerMicroLesson(card, itemIndex: i, optionIndex: question.correctIndex, now: now) == true)
            }
        }
        let vocab = store.vocabularyModel
        let today = store.vocabularyDay(now)
        #expect(vocab.record(for: 101)?.recognitionDays == [today], "a tap answer is recognition")
        #expect(vocab.record(for: 102)?.recognitionDays == [today])
        #expect(vocab.record(for: 103)?.recallDays == [today], "a typed answer is recall")
        #expect(vocab.record(for: 104) == nil, "an undrilled word books nothing until it is answered")
        #expect(!vocab.isProven(103), "one day is not proof")
        // The next day the word's review card (recognition) completes the proof of a word recalled yesterday.
        let tomorrow = now.addingTimeInterval(day)
        store.recordAnswer(gapId: LessonLibraryCards.gapId(itemId: item.id, questionId: "q3"), correct: true,
                           format: .multipleChoice, firstTry: true, isCheckIn: false, now: tomorrow)
        #expect(store.vocabularyModel.isProven(103), "graded on two days, recognition and recall")
    }

    @Test func aQuickCheckOnAPackWordIsGradedAndOtherQuickChecksStayCasual() throws {
        let store = EngineFixtures.store()
        let language = store.currentTargetLanguage
        let item = try packItem(language.code)
        let pack = try #require(MicroPackFlow.make(item: item, lemmaMap: lemmaMap(language.code)))
        store.adoptMicroPack(pack, item: item, now: now)
        let wordGap = MicroPackFlow.entryGapId(itemId: item.id, index: 3)
        #expect(store.recordPackWordCheck(gapId: wordGap, correct: true, now: now))
        #expect(store.vocabularyModel.record(for: 104)?.recognitionDays.isEmpty == false)
        #expect(!store.recordPackWordCheck(gapId: "a-saved-word", correct: true, now: now), "casual: no lemma, no pack")
        // Through the feed's quick check path as the card view calls it.
        let check = FeedItem(id: "check:\(wordGap)", kind: .quickCheck, topic: .learning, level: .A1, title: "t",
                             source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                             quickCheck: FeedQuickCheck(gapId: wordGap, french: "tgt-d", options: ["meaning-d", "x", "y"], correctIndex: 0))
        let model = FeedModel(store: store, language: language,
                              sources: FeedSources(fetch: { _ in FeedSourceBatch() }, transcript: { _ in .noCaptions }), seed: 2)
        #expect(model.answerQuickCheck(check, optionIndex: 1, now: now.addingTimeInterval(day)) == false)
        #expect(store.vocabularyModel.record(for: 104)?.lastGradedCorrect == false, "the miss is graded word evidence")
    }

    // MARK: - Choosing

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theServerOrderIsConsumedAsGivenAndProvenOrMetPacksAreSkipped(_ language: TargetLanguageConfig) {
        let code = language.code
        // The server's order, deliberately not sorted by ordinal or id: the device must not re-sort it.
        let refs = [ref(code, ordinal: 4, ids: [40, 41, 42]), ref(code, ordinal: 1, ids: [10, 11, 12]),
                    ref(code, ordinal: 2, ids: [20, 21, 22]), ref(code, ordinal: 3, ids: [30, 31, 32])]
        let picks = MicroPackFlow.next(refs, snapshot: snapshot(language, proven: [10, 11, 12]), introduced: [20, 21, 22],
                                       consumed: [], limit: 5)
        #expect(picks.map(\.ordinal) == [4, 3], "all proven and all met are skipped; the rest in the server's order")
        #expect(MicroPackFlow.next(refs, snapshot: snapshot(language), introduced: [], consumed: [refs[0].packId], limit: 2)
            .map(\.ordinal) == [1, 2])
        #expect(MicroPackFlow.isAllProven([10, 11, 12], snapshot: snapshot(language, proven: [10, 11, 12])))
        #expect(!MicroPackFlow.isAllProven([10, 11, 13], snapshot: snapshot(language, proven: [10, 11, 12])))
        #expect(!MicroPackFlow.isAllProven([], snapshot: snapshot(language)))
    }

    @Test func theDailyBudgetCapsNewWords() {
        #expect(MicroPackFlow.packsAllowed(newWordsToday: 0, packSize: 5) == 2, "vocabNewWordsPerDay 10 → two packs of five")
        #expect(MicroPackFlow.packsAllowed(newWordsToday: 7, packSize: 5) == 1)
        #expect(MicroPackFlow.packsAllowed(newWordsToday: Tuning.vocabNewWordsPerDay, packSize: 5) == 0)
    }

    @Test func theCursorMovesPastUselessPacksAndStopsAtTheFirstStillWanted() {
        let code = "fr"
        let page = trackPage(code, packs: [ref(code, ordinal: 0, ids: [1, 2, 3]), ref(code, ordinal: 1, ids: [4, 5, 6]),
                                           ref(code, ordinal: 2, ids: [7, 8, 9])], next: 3)
        var cursor = CoreTrackCursor()
        cursor.consume(page.packs[0].packId)
        #expect(MicroPackService.advance(after: 0, page: page, cursor: cursor, useless: { _ in false }) == 1)
        #expect(MicroPackService.advance(after: 0, page: page, cursor: cursor, useless: { $0.ordinal == 1 }) == 2)
        #expect(MicroPackService.advance(after: 0, page: page, cursor: cursor, useless: { _ in true }) == 3, "a used-up page continues at next")
        #expect(MicroPackService.advance(after: 5, page: trackPage(code, packs: [], next: nil), cursor: cursor, useless: { _ in true }) == 5)
    }

    // MARK: - The service

    @Test func theServiceShelvesTheNextUnprovenPackInServerOrderAndAdoptsItsWords() async throws {
        let store = EngineFixtures.store()
        let language = store.currentTargetLanguage
        let code = language.code
        let item = try packItem(code)
        // Pack A's words are all proven already; pack B is the fixture's.
        for lemma in [1, 2, 3] {
            for (offset, format) in [(0.0, AnswerFormat.multipleChoice), (day, AnswerFormat.translation)] {
                store.recordVocabularyAnswer(lemmaId: lemma, band: 1, correct: true, format: format, now: now.addingTimeInterval(offset - 3 * day))
            }
        }
        let a = ref(code, ordinal: 0, ids: [1, 2, 3])
        let b = ref(code, ordinal: 1, ids: [101, 102, 103, 104])
        let transport = StubPackTransport(item: item, maps: [lemmaMap(code)]) { request in
            trackPage(code, band: request.band, packs: [a, b], next: 2)
        }
        let service = MicroPackService(store: store, transport: transport)
        let added = await service.refill(language: language, now: now)
        #expect(added.count == 1 && transport.packs.map(\.need.packId) == [b.packId], "the proven pack is skipped")
        #expect(transport.tracks.first?.after == 0 && transport.tracks.first?.limit == Tuning.packPageSize)
        let request = String(decoding: try JSONEncoder().encode(try #require(transport.packs.first)), as: UTF8.self)
        #expect(request.contains("\"packId\"") && !request.contains("recurringErrors\":[\"") && !request.contains("tgt-"),
                "the request names the pack, never a word")
        #expect(service.source().cards(code).map(\.id) == added.map(\.id))
        #expect(Set(store.gaps.compactMap(\.lemmaId)).isSuperset(of: [101, 102, 103, 104]), "the words joined Learning")
        #expect(service.cursor(for: code).nextOrdinal["\(transport.tracks[0].band)"] == 2)
        // The next refill asks from the cursor and adds nothing it already has.
        let again = await service.refill(language: language, now: now.addingTimeInterval(1))
        #expect(again.isEmpty && transport.tracks.last?.after == 2)
    }

    @Test func onlyAnExplicitLibraryMissLetsTheTrackMoveOn() throws {
        for name in ["no_shared_item", "pack_not_found"] {
            let data = Data(#"{"error":"\#(name)"}"#.utf8)
            #expect(MissingCorePack.confirmed(status: 404, data: data))
            for code in [200, 401, 403, 429, 503] { #expect(!MissingCorePack.confirmed(status: code, data: data)) }
        }
        #expect(!MissingCorePack.confirmed(status: 404, data: Data("gateway".utf8)))
        #expect(!MissingCorePack.confirmed(status: 404, data: Data(#"{"error":"not_found"}"#.utf8)))
        let old = try JSONDecoder().decode(CoreTrackCursor.self, from: Data(#"{"consumed":[],"nextOrdinal":{"1":3}}"#.utf8))
        #expect(old.nextOrdinal["1"] == 3)
    }

    @Test func missingWordPacksDoNotStrandTheTrackOrCreateEvidence() async throws {
        let store = EngineFixtures.store()
        let language = store.currentTargetLanguage, code = language.code
        let item = try packItem(code)
        let first = ref(code, ordinal: 0, ids: [12, 13, 14])
        let second = ref(code, ordinal: 1, ids: [101, 102, 103, 104])
        let scratch = ScratchDefaults()
        let transport = StubPackTransport(item: item, maps: [lemmaMap(code)], missing: [first.packId]) { req in
            if req.after == 0 { return trackPage(code, band: req.band, packs: [first], next: 1) }
            return trackPage(code, band: req.band, packs: [second], next: nil)
        }
        let service = MicroPackService(store: store, transport: transport, defaults: scratch.defaults)
        let initial = store.gaps.count
        #expect(await service.refill(language: language, now: now).isEmpty)
        #expect(store.gaps.count == initial)
        let band = String(try #require(transport.tracks.first).band)
        #expect(service.cursor(for: code).nextOrdinal[band] == 1)
        #expect(service.cursor(for: code).consumed.isEmpty)
        let reopened = MicroPackService(store: store, transport: transport, defaults: scratch.defaults)
        #expect(await reopened.refill(language: language, now: now).count == 1)
        #expect(transport.tracks.map(\.after) == [0, 1])
        #expect(reopened.cursor(for: code).consumed == [second.packId])
        #expect(reopened.cursor(for: code).nextOrdinal[band] == 0, "revisit an earlier hole after the band ends")
        let offline = StubPackTransport(item: item, maps: []) { req in
            trackPage(code, band: req.band, packs: [first], next: 1)
        }
        let retry = MicroPackService(store: store, transport: offline)
        #expect(await retry.refill(language: language, now: now).isEmpty)
        #expect(retry.cursor(for: code).nextOrdinal[band] == 0, "an outage is retried at the same place")
    }

    @Test func theServiceReadsNothingForAFeedInAnotherLanguage() async throws {
        let store = EngineFixtures.store()
        let other = TargetLanguageConfig.synthetic()
        let transport = StubPackTransport(item: try packItem(other.code), maps: []) { _ in nil }
        let service = MicroPackService(store: store, transport: transport)
        #expect(await service.refill(language: other, now: now).isEmpty)
        #expect(transport.tracks.isEmpty, "another language's words are never read from this one's model")
    }

    @Test func aPackReplyAfterATargetSwitchLeavesTheIncomingRecordEmpty() async throws {
        let store = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        let first = store.currentTargetLanguage
        let other = try #require(TargetLanguageConfig.testRuns.first { $0.code != first.code })
        let pack = ref(first.code, ordinal: 0, ids: [101, 102, 103, 104])
        let transport = StubPackTransport(item: try packItem(first.code), maps: [lemmaMap(first.code)], beforePackReply: {
            await MainActor.run { _ = store.switchTargetLanguage(to: other.code) }
        }) { request in
            trackPage(first.code, band: request.band, packs: [pack])
        }
        let service = MicroPackService(store: store, transport: transport)
        #expect(await service.refill(language: first, now: now).isEmpty)
        #expect(transport.packs.count == 1)
        #expect(store.activeLanguageCode == other.code && store.gaps.isEmpty)
        #expect(service.cursor(for: first.code).consumed.isEmpty)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theFeedPlacesShelvedPackCardsAsLearningCards(_ language: TargetLanguageConfig) async throws {
        let store = EngineFixtures.store()
        let item = try packItem(language.code)
        let pack = try #require(MicroPackFlow.make(item: item, lemmaMap: lemmaMap(language.code)))
        let card = MicroPackFlow.card(pack, language: language)
        let sources = FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                if request.page < 4 {
                    batch.items = (0..<Tuning.feedPageSize).map { i in
                        let n = request.page * Tuning.feedPageSize + i
                        return FeedItem(id: "news:mp-\(n)", kind: .news, topic: .news, level: .A1, title: "t",
                                        source: FeedSource(creator: "outlet-\(n)", platform: .news, url: nil))
                    }
                }
                return batch
            },
            transcript: { _ in .noCaptions })
        let model = FeedModel(store: store, language: language, sources: sources, seed: 3)
        model.microPacks = FeedMicroPackSource(cards: { code in code == language.code ? [card] : [] })
        await model.load(now: now)
        for _ in 0..<3 { await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: now) }
        let placed = model.items.filter(MicroPackFlow.isPackCard)
        if store.currentTargetLanguage.code == language.code {
            #expect(placed.map(\.id) == [card.id], "the pack card is placed once, as a learning card")
            #expect(FeedFlow.isLearning(try #require(placed.first)))
        } else {
            #expect(placed.isEmpty, "a feed in another language than the store's reads no packs")
        }
    }

    // MARK: - The planner

    @Test func beginnersGetAWordPackAsTheFirstLearningCard() throws {
        let store = EngineFixtures.store()
        let language = store.currentTargetLanguage
        let item = try packItem(language.code)
        let pack = try #require(MicroPackFlow.make(item: item, lemmaMap: lemmaMap(language.code)))
        let packCard = try #require(LearningCardCandidate.from(MicroPackFlow.card(pack, language: language)))
        let micro = LearningCardCandidate(id: "micro:x", kind: .microLesson, conceptId: "present-er-verbs",
                                          evidenceKinds: [.recognition], level: .A1, teaches: true)
        let fresh = snapshot(language)
        let profile = LearningPlannerProfile(level: .A1, unprovenShare: { fresh.unprovenShare(of: $0) })
        let pick = LearningSlotPlanner.pick([micro, packCard], targets: [:], session: LearningPlannerSession(), profile: profile)
        #expect(pick == 1, "coreNeed(A1) · unprovenShare puts the word pack first")
        // Once every word is proven the pack has no core-word value left.
        let proven = snapshot(language, proven: [101, 102, 103, 104])
        let done = LearningPlannerProfile(level: .A1, unprovenShare: { proven.unprovenShare(of: $0) })
        #expect(LearningSlotPlanner.value(packCard, targets: [:], session: LearningPlannerSession(), profile: done)
            < LearningSlotPlanner.value(packCard, targets: [:], session: LearningPlannerSession(), profile: profile))
    }
}
