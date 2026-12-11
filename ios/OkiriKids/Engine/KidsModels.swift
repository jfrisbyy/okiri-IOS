//
//  KidsModels.swift
//  OkiriKids
//
//  The shared vocabulary of the Okiri Kids engine (docs/okiri-kids-v1-build.md §2). View-free and
//  Foundation-only, so the Kids harness (ios/tools/kidsbuild) compiles and tests it on Linux.
//
//  Hard rules this file encodes (docs/okiri-kids-spec.md §2.3, §3, §5.10):
//  - A child profile is a nickname, an avatar from our set, an age band and a language. No email,
//    no birthdate, no photo, no free text from the child.
//  - Every target-language string in a content pack comes from a cited source (`KidsSource`) or the
//    checked Foundation content; the app never generates target-language text.
//

import Foundation

// MARK: - Age bands

/// The three Kids bands (spec §5.3). The parent picks it; a child is never asked their birthday.
nonisolated enum KidsAgeBand: String, Codable, CaseIterable, Sendable {
    case early = "4-6"     // pre-readers: audio-first, pictures only, no text needed
    case middle = "7-9"    // early readers: words under pictures
    case older = "10-12"   // readers: short texts, sentence blocks

    /// Pre-readers get every instruction spoken and never need to read.
    var isPreReader: Bool { self == .early }
}

// MARK: - Content

/// Where a target-language string came from. Every item carries one (spec §4.3, §4.4).
nonisolated struct KidsSource: Codable, Hashable, Sendable {
    /// e.g. "Okiri Foundation content (checked)", "Wikisource: Rondes populaires enfantines"
    var title: String
    /// The page the text was copied from verbatim, when it is an outside source.
    var url: String?
    /// e.g. "public domain", "CC BY 4.0", "Okiri"
    var licence: String
    /// Who wrote / collected / illustrated it, for the attribution panel in the parent area.
    var credit: String?
}

/// One picture word: the unit every game is built from (spec §5.5).
nonisolated struct KidsWord: Codable, Hashable, Identifiable, Sendable {
    var id: String              // stable, e.g. "fr.colors.rouge"
    var target: String          // the word as said, with its article where natural ("le chat")
    var english: String         // the meaning, shown to parents and in learn-together hints
    var picture: String         // an emoji or an asset name ("asset:den.drum"); never a real child
    var category: String        // "colors", "animals", "body", "family", "food", ...
    var minBand: KidsAgeBand    // the youngest band it suits
    var audio: String?          // bundled or cached audio file name; nil → on-device voice fallback
    var accepted: [String]      // extra spoken forms the speech matcher accepts (e.g. without article)
    var source: KidsSource
}

/// One timed line of a rhyme or song, for karaoke captions (spec §4.3 "Kid cut").
nonisolated struct KidsLine: Codable, Hashable, Sendable {
    var text: String            // verbatim from the source
    var english: String?        // a meaning line for parents / learn-together; nil for pure sounds
    var start: Double?          // seconds into `audio`; nil until a recording exists
    var end: Double?
}

/// A public-domain rhyme, song or short tale (spec §4.3).
nonisolated struct KidsRhyme: Codable, Hashable, Identifiable, Sendable {
    var id: String
    var title: String
    var kind: String            // "song" | "rhyme" | "tale"
    var lines: [KidsLine]
    var audio: String?
    var minBand: KidsAgeBand
    var keyWords: [String]      // KidsWord ids that appear in it, for sing-along drop-outs
    var source: KidsSource
}

/// A short sentence for build-a-sentence blocks and listen-and-repeat (7+).
nonisolated struct KidsSentence: Codable, Hashable, Identifiable, Sendable {
    var id: String
    var target: String          // verbatim from the checked source
    var english: String
    var blocks: [String]        // the target split into tap-able blocks, in order
    var minBand: KidsAgeBand
    var audio: String?
    var source: KidsSource
}

/// A scripted fox line (spec §3.1, §5.2): pre-written, checked, never generated on the device.
/// v1 fox lines are in the parent's interface language (English) except where a pack supplies them.
nonisolated struct KidsFoxLine: Codable, Hashable, Identifiable, Sendable {
    var id: String              // e.g. "intro.listenAndTap", "sleep.done"
    var text: String
    var audio: String?
}

/// Everything one language needs, bundled in the app as KidsContent-<lang>.json and refreshed
/// weekly when a parent account exists (offline packs, spec §5.9).
nonisolated struct KidsContentPack: Codable, Sendable {
    var schemaVersion: Int
    var language: String        // "fr"
    var languageName: String    // "French"
    var packVersion: String     // e.g. "2026-12-09.1"
    var words: [KidsWord]
    var rhymes: [KidsRhyme]
    var sentences: [KidsSentence]
    var foxLines: [KidsFoxLine]
    /// Simon says commands (optional in the JSON; a pack without them decodes to []).
    var commands: [KidsCommand] = []
}

/// A Simon says command ("Touch your nose."), copied from checked content like a sentence. The fox
/// says `target` with its own audio; `words` are pack word ids it acts on (their pictures are shown).
nonisolated struct KidsCommand: Codable, Hashable, Identifiable, Sendable {
    var id: String              // e.g. "fr.command.touche-ton-nez"
    var target: String          // verbatim from the checked source
    var english: String
    var minBand: KidsAgeBand
    var words: [String]         // KidsWord ids (e.g. the body part)
    var audio: String?
    var source: KidsSource
}

nonisolated extension KidsContentPack {
    /// Decodes `commands` with a default of [] so packs built before Simon says still load.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        schemaVersion = try c.decode(Int.self, forKey: .schemaVersion)
        language = try c.decode(String.self, forKey: .language)
        languageName = try c.decode(String.self, forKey: .languageName)
        packVersion = try c.decode(String.self, forKey: .packVersion)
        words = try c.decode([KidsWord].self, forKey: .words)
        rhymes = try c.decode([KidsRhyme].self, forKey: .rhymes)
        sentences = try c.decode([KidsSentence].self, forKey: .sentences)
        foxLines = try c.decode([KidsFoxLine].self, forKey: .foxLines)
        commands = try c.decodeIfPresent([KidsCommand].self, forKey: .commands) ?? []
    }
}

// MARK: - Profiles

/// A child profile (spec §2.3 "Accounts"): only these fields, by design.
nonisolated struct KidProfile: Codable, Hashable, Identifiable, Sendable {
    var id: UUID                // random; internal operations only
    var nickname: String        // typed by the PARENT in the parent area, never by the child
    var avatar: String          // one of `KidsAvatars.all`
    var band: KidsAgeBand
    var language: String        // the language being learned
    var createdAt: Date
}

nonisolated enum KidsAvatars {
    /// Our own picture set, in the parent's order. No photos. Each picture has a plain name the family
    /// backend stores (KIDS_CONFIG.profiles.avatars); the app keeps the picture, sync maps between them.
    static let named: [(picture: String, name: String)] = [
        ("🦊", "fox"), ("🦉", "owl"), ("🐻", "bear"), ("🐰", "rabbit"), ("🐱", "cat"), ("🐶", "dog"),
        ("🐼", "panda"), ("🐸", "frog"), ("🐧", "penguin"), ("🦁", "lion"), ("🐢", "turtle"), ("🦔", "hedgehog"),
    ]
    static let all: [String] = named.map(\.picture)

    /// The backend's name for a picture; an unknown picture (an older save) syncs as the fox.
    static func name(for picture: String) -> String {
        named.first { $0.picture == picture }?.name ?? named[0].name
    }

    /// The picture for a backend name; an unknown name shows as the fox.
    static func picture(for name: String) -> String {
        named.first { $0.name == name }?.picture ?? named[0].picture
    }
}

// MARK: - Activities

/// The mini games and players (spec §5.5) and guided talk (spec §3.1).
nonisolated enum KidsActivityKind: String, Codable, CaseIterable, Sendable {
    case listenAndTap       // hear a word, tap its picture (2–4)
    case memoryMatch        // flip pairs: picture ↔ word / sound
    case singAlong          // a rhyme with bouncing-word captions
    case teachTheFox        // the fox "forgets" a word; the child taps or says it
    case sentenceBlocks     // snap word blocks into a sentence (7+)
    case listenAndRepeat    // hear it, say it (on-device, lenient); tap fallback
    case homeHunt           // "find something red!" → "Found it!" (no camera)
    case story              // a short tale read aloud with highlighted lines
    case colouring          // colour a page; each part and colour is named aloud (4–9, practice)
    case simonSays          // the fox says an action; the child does it and taps "Done!" (4–9, practice)
    case guidedTalk         // the fox asks, the child answers with a picture (or says the word); a fixed script (spec §3.1)

    /// Practice-only games never count as proof (spec §5.5).
    var isProof: Bool {
        switch self {
        case .listenAndTap, .memoryMatch, .teachTheFox, .sentenceBlocks, .listenAndRepeat, .guidedTalk: return true
        case .singAlong, .homeHunt, .story, .colouring, .simonSays: return false
        }
    }
}

/// One step in Today's adventure.
nonisolated struct AdventureStep: Codable, Hashable, Identifiable, Sendable {
    var id: String
    var kind: KidsActivityKind
    var wordIds: [String]       // the words this step practises (may be empty for a story)
    var rhymeId: String?
    var sentenceId: String?
    var pageId: String? = nil           // colouring: the page (KidsColouring.pages)
    var commandIds: [String]? = nil     // Simon says: pack commands (nil/empty → body-word rounds)
}

/// Today's adventure (spec §5.4): a finished path of 6–10 steps, then the fox sleeps.
nonisolated struct Adventure: Codable, Hashable, Sendable {
    var profileId: UUID
    var day: String             // "yyyy-MM-dd" in the device's calendar
    var steps: [AdventureStep]
}

// MARK: - Evidence

/// What the child just did with a word. Recognition = picked it; recall = said or built it.
nonisolated enum KidsEvidenceKind: String, Codable, Sendable {
    case recognition
    case recall
}

nonisolated struct KidsEvidence: Codable, Hashable, Sendable {
    var wordId: String
    var kind: KidsEvidenceKind
    var correct: Bool
    var day: String             // "yyyy-MM-dd"
    var activity: KidsActivityKind
}

// MARK: - Band order (added by the engine)

/// Bands are ordered youngest → oldest, so "fits this child" reads `item.minBand <= child.band`.
nonisolated extension KidsAgeBand: Comparable {
    /// 0 for 4–6, 1 for 7–9, 2 for 10–12.
    var rank: Int {
        switch self {
        case .early: return 0
        case .middle: return 1
        case .older: return 2
        }
    }

    static func < (lhs: KidsAgeBand, rhs: KidsAgeBand) -> Bool { lhs.rank < rhs.rank }
}
