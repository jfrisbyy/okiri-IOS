//
//  MicroPack.swift
//  Okiri
//
//  FE-13 (build plan §2.7 "Packs", FE-13; pass-3 notes, 8 December 2026: "Lessons
//  are generated, not hand-built per language", "Frequency-first is the standard
//  for every language"): the micro pack and the wire of the core-words track.
//
//   • The TRACK is the server lexicon's teaching order, band by band
//     (`lessons` op "track", backend `_shared/core_packs.ts`). A pack is named by
//     its lemma ids (`core:<language>:<id>.<id>…`); the device receives ordinals,
//     lemma ids and frequency bands only — never a rank, never a word — and
//     consumes the order as given.
//   • A pack's CONTENT is a shared `word_pack` from the lesson library (generated
//     once per pack and native language, reused by every learner and tier). Its
//     answer carries the pack's lemma map (lemma id, band, normalised target), so
//     each drill answer books word evidence on the right lemma.
//   • `MicroPack` is what the feed shows: the words, the drill (recognition first,
//     then recall) and the lemma ids, built by `MicroPackFlow` from a library item.
//
//  No target-language text is authored here: every word, meaning and example is
//  the library item's own, generated and checked on the server.
//
//  Pure value types.
//

import Foundation

// MARK: - The track (wire)

/// One pack of the core-words track (`lessons` op "track").
nonisolated struct CorePackRef: Decodable, Hashable, Sendable {
    let packId: String
    /// "word" (the core track); phrase and scenario packs come from the library by concept or theme.
    let kind: String
    /// The frequency band (1…8) the pack's lemmas come from.
    let band: Int
    /// The pack's place in the band's teaching order (0-based).
    let ordinal: Int
    let lemmaIds: [Int]

    /// Well formed: a core pack id, a band in range, lemma ids that are unique and positive.
    var isWellFormed: Bool {
        packId.hasPrefix(CorePackRef.idPrefix) && FeedContract.lexBands.contains(band) && ordinal >= 0
            && !lemmaIds.isEmpty && Set(lemmaIds).count == lemmaIds.count && lemmaIds.allSatisfy { $0 > 0 }
    }

    /// Every core pack id starts with this.
    static let idPrefix = "core:"
}

/// The request for one page of the track.
nonisolated struct CoreTrackRequest: Encodable, Hashable, Sendable {
    var v: Int = LessonLibraryContract.version
    var op: String = "track"
    let language: String
    let band: Int
    let after: Int
    let limit: Int
}

/// One page of the track. Packs that fail to decode or are malformed are dropped one by one.
nonisolated struct CoreTrackResponse: Decodable, Hashable, Sendable {
    let v: Int
    let language: String
    let band: Int
    let packs: [CorePackRef]
    /// The ordinal to ask for next; nil at the band's end.
    let next: Int?

    private enum CodingKeys: String, CodingKey { case v, language, band, packs, next }

    init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        v = try c.decode(Int.self, forKey: .v)
        language = try c.decode(String.self, forKey: .language)
        band = try c.decode(Int.self, forKey: .band)
        packs = ((try? c.decodeIfPresent([Failable<CorePackRef>].self, forKey: .packs)) ?? [])
            .compactMap { $0.value }.filter(\.isWellFormed)
        next = try? c.decodeIfPresent(Int.self, forKey: .next)
    }

    private struct Failable<T: Decodable>: Decodable {
        let value: T?
        init(from decoder: any Decoder) throws { value = try? T(from: decoder) }
    }
}

/// One lemma of a resolved core pack: its id, band and the normalised target the item teaches it as.
nonisolated struct CorePackLemma: Decodable, Hashable, Sendable {
    let lemmaId: Int
    let band: Int
    let target: String
}

/// The lemma map a core-pack answer carries.
nonisolated struct CorePackLemmaMap: Decodable, Hashable, Sendable {
    let packId: String
    let lemmas: [CorePackLemma]
}

/// A `get` answer for a core pack: the library response plus the pack's lemma map.
nonisolated struct CorePackReply: Decodable, Hashable, Sendable {
    let response: LibraryResponse
    let pack: CorePackLemmaMap?

    private enum CodingKeys: String, CodingKey { case pack }

    init(response: LibraryResponse, pack: CorePackLemmaMap?) {
        self.response = response
        self.pack = pack
    }

    init(from decoder: any Decoder) throws {
        response = try LibraryResponse(from: decoder)
        let c = try decoder.container(keyedBy: CodingKeys.self)
        pack = try? c.decodeIfPresent(CorePackLemmaMap.self, forKey: .pack)
    }
}

/// A core-pack need: the library's `word_pack` request naming the pack (the server resolves its words).
nonisolated struct CorePackNeed: Encodable, Hashable, Sendable {
    let type: LibraryItemType = .wordPack
    let language: String
    let nativeLanguage: String
    let level: CEFRLevel
    let packId: String

    private enum CodingKeys: String, CodingKey { case type, language, nativeLanguage, level, packId }
}

/// The `get` request for a core pack.
nonisolated struct CorePackGetRequest: Encodable, Hashable, Sendable {
    var v: Int = LessonLibraryContract.version
    var op: String = "get"
    let requestId: String
    let entitlement: String?
    let need: CorePackNeed
    let learner: LibraryLearnerContext
}

// MARK: - The pack the feed shows

/// Word, phrase or scenario pack (build plan §2.7).
nonisolated enum MicroPackKind: String, Codable, Hashable, Sendable {
    case word, phrase, scenario

    init?(_ type: LibraryItemType) {
        switch type {
        case .wordPack: self = .word
        case .phrasePack: self = .phrase
        case .scenarioPack: self = .scenario
        default: return nil
        }
    }

    /// The planner's card kind.
    var cardKind: LearningCardKind {
        switch self {
        case .word: return .wordPack
        case .phrase: return .phrasePack
        case .scenario: return .scenarioPack
        }
    }
}

/// One word or phrase of a pack: the item's own entry, with its lemma when the pack names one.
nonisolated struct PackItem: Hashable, Sendable {
    let lemmaId: Int?
    let band: Int?
    let form: String
    let meaning: String
    let example: String?
    let exampleMeaning: String?
    /// The review card this word becomes (`lib-<item>-…`): the word joins Learning.
    let gapSeedId: String
}

/// A micro pack as the feed shows it (build plan FE-13 "Files").
nonisolated struct MicroPack: Hashable, Sendable {
    /// The library item's id.
    let id: String
    /// The core-track pack id, when the pack is one.
    let packId: String?
    let kind: MicroPackKind
    let level: CEFRLevel
    let topicIds: [String]
    let conceptIds: [String]
    let title: String
    /// Scenario packs: the situation, in the learner's language.
    let scenario: String?
    let items: [PackItem]
    /// The drill, recognition first, then recall.
    let drill: [FeedMicroItem]
    /// The lemma each drill question books evidence on (parallel to `drill`; nil = none).
    let drillLemmaIds: [Int?]

    /// Every lemma the pack teaches, in pack order.
    var lemmaIds: [Int] { items.compactMap(\.lemmaId) }
}
