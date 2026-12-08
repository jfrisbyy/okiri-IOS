//
//  SimCorePacks.swift
//  OkiriTests
//
//  FE-15 (wave 3 follow-up: "the FE-1 simulation feeds FE-13's packs so G8 is measured
//  inside the main run"): a synthetic core-words track over the CATALOGUE's own lemma
//  space, wired into every FE-1 learner's feed (`FeedModel.microPacks`), so the main
//  simulation measures core words proven per week and the vocabulary estimate gets the
//  graded word evidence packs and pack reviews produce.
//
//  The track is the language's teaching order band by band: band b's lemmas in rank
//  order, five per pack, ids from `SyntheticCatalogue.opaqueId(rank:)` (the ids the
//  catalogue's lexical profiles carry). The engine never sees a rank. Each pack's
//  library item is built from placeholder tokens (`tok-<id>`, `m-<id>`), decoded through
//  the real wire type, adopted through `AppStore.adoptMicroPack` and shelved for the
//  feed, as `MicroPackService` does. The viewer answers from its true vocabulary.
//
//  No target-language text: ids and placeholder tokens only.
//

import Foundation
@testable import Okiri

@MainActor
final class SimCorePacks {
    let store: AppStore
    let language: TargetLanguageConfig
    let catalogue: SyntheticCatalogue
    private var shelf: [FeedItem] = []
    private(set) var packsServed = 0
    private(set) var lemmasServed: Set<Int> = []
    private var nextOrdinal: [Int: Int] = [:]
    /// Lemma id → rank (the inverse of the catalogue's opaque ids, for the viewer's truth).
    private(set) var rankOf: [Int: Int] = [:]
    /// The sim's clock (the runner sets it before each session).
    var clock = EngineFixtures.now

    init(store: AppStore, language: TargetLanguageConfig, catalogue: SyntheticCatalogue) {
        self.store = store
        self.language = language
        self.catalogue = catalogue
    }

    func source() -> FeedMicroPackSource {
        FeedMicroPackSource(cards: { [weak self] code in
            MainActor.assumeIsolated { self?.cards(code) ?? [] }
        })
    }

    /// Band b's lemma ranks in teaching order (the language's own band edges).
    private func ranks(band: Int) -> ClosedRange<Int>? {
        let edges = language.bandEdges
        guard band >= 1, band <= edges.count else { return nil }
        let low = band == 1 ? 1 : edges[band - 2] + 1
        return low...edges[band - 1]
    }

    private func cards(_ code: String) -> [FeedItem] {
        guard code == store.currentTargetLanguage.code, code == language.code else { return [] }
        let snapshot = store.vocabularySnapshot(now: clock)
        shelf.removeAll { store.feedTaste.hasSeen($0.id) || MicroPackFlow.isAllProven($0.lex?.lemmaIds ?? [], snapshot: snapshot) }
        let today = store.vocabularyDay(clock)
        let budget = MicroPackFlow.packsAllowed(newWordsToday: MicroPackFlow.newWords(on: today, gaps: store.gaps, calendar: store.calendar),
                                                packSize: Tuning.packWordsPerPack)
        var wanted = min(max(0, Tuning.packShelfSize - shelf.count), budget)
        let band = snapshot.coreBand
        guard let range = ranks(band: band) else { return shelf }
        let introduced = MicroPackFlow.introducedLemmas(store.gaps)
        var tries = 0
        while wanted > 0 && tries < 50 {
            tries += 1
            let ordinal = nextOrdinal[band] ?? 0
            nextOrdinal[band] = ordinal + 1
            let first = range.lowerBound + ordinal * Tuning.packWordsPerPack
            guard first + Tuning.packWordsPerPack - 1 <= range.upperBound else { break }
            let packRanks = (0..<Tuning.packWordsPerPack).map { first + $0 }
            let ids = packRanks.map { SyntheticCatalogue.opaqueId(rank: $0) }
            for (id, rank) in zip(ids, packRanks) { rankOf[id] = rank }
            let ref = CorePackRef.simTrack(language: code, band: band, ordinal: ordinal, ids: ids)
            guard !MicroPackFlow.next([ref], snapshot: snapshot, introduced: introduced, consumed: [], limit: 1).isEmpty else { continue }
            guard let item = Self.item(ids: ids, language: code, packIndex: packsServed),
                  let pack = MicroPackFlow.make(item: item, lemmaMap: Self.map(ids: ids, band: band, language: code)) else { break }
            store.adoptMicroPack(pack, item: item, now: clock)
            shelf.append(MicroPackFlow.card(pack, language: language))
            packsServed += 1
            lemmasServed.formUnion(ids)
            wanted -= 1
        }
        return shelf
    }

    static func token(_ id: Int) -> String { "tok-\(id)" }
    static func meaning(_ id: Int) -> String { "m-\(id)" }

    static func map(ids: [Int], band: Int, language: String) -> CorePackLemmaMap {
        CorePackLemmaMap(packId: "core:\(language):\(ids.map(String.init).joined(separator: "."))",
                         lemmas: ids.map { CorePackLemma(lemmaId: $0, band: band, target: token($0)) })
    }

    /// A placeholder library word pack (decoded through the real wire type): two meaning picks
    /// and one typed recall, the library's word-pack shape.
    static func item(ids: [Int], language: String, packIndex: Int) -> LibraryItem? {
        func question(_ n: Int, _ kind: String, _ id: Int, options: [String] = [], correctIndex: Int? = nil) -> [String: Any] {
            ["id": "q\(n)", "kind": kind, "promptLanguage": "native", "prompt": "sim-prompt", "statement": kind == "translate" ? meaning(id) : NSNull(),
             "options": options, "correctIndex": correctIndex ?? NSNull(), "answer": kind == "translate" ? token(id) : NSNull(),
             "accepted": [String](), "closeEnough": [String](), "form": token(id), "meaning": meaning(id), "targets": [token(id)]]
        }
        let entries = ids.map { ["form": token($0), "meaning": meaning($0), "example": NSNull(), "exampleMeaning": NSNull()] as [String: Any] }
        let opts = { (id: Int) in [meaning(id)] + ids.filter { $0 != id }.prefix(2).map(meaning) }
        let questions: [[String: Any]] = [
            question(1, "mc", ids[0], options: opts(ids[0]), correctIndex: 0),
            question(2, "mc", ids[1], options: opts(ids[1]), correctIndex: 0),
            question(3, "translate", ids[2]),
        ]
        let json: [String: Any] = [
            "v": 1, "id": String(format: "5b5b5b5b-0000-4000-8000-%012d", packIndex), "type": "word_pack", "language": language,
            "nativeLanguage": "en", "level": "A1", "targets": ids.map(token), "title": "sim-pack-\(packIndex)",
            "entries": entries, "questions": questions, "personal": false, "status": "active",
        ]
        guard let data = try? JSONSerialization.data(withJSONObject: json) else { return nil }
        return try? JSONDecoder().decode(LibraryItem.self, from: data)
    }

    /// Core lemmas the track served that FE-6's model now holds proven.
    var provenServed: Int { store.vocabularyModel.provenLemmaIds.intersection(lemmasServed).count }
}

extension CorePackRef {
    static func simTrack(language: String, band: Int, ordinal: Int, ids: [Int]) -> CorePackRef {
        let json = "{\"packId\": \"core:\(language):\(ids.map(String.init).joined(separator: "."))\", \"kind\": \"word\", \"band\": \(band), \"ordinal\": \(ordinal), \"lemmaIds\": \(ids)}"
        return try! JSONDecoder().decode(CorePackRef.self, from: Data(json.utf8))
    }
}
