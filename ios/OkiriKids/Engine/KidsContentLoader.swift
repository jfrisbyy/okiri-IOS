//
//  KidsContentLoader.swift
//  OkiriKids
//
//  Decodes and validates a Kids content pack (KidsContent-<lang>.json). A pack that fails
//  validation is refused whole: the app never shows a half-checked pack to a child.
//
//  What "valid" means (docs/okiri-kids-v1-build.md §1 rule 4, §3):
//  - the schema version is one this engine reads, and the pack has words;
//  - every id is unique across words, rhymes, sentences and fox lines;
//  - every word, rhyme and sentence names a source (title + licence); rhymes are copied verbatim
//    from a cited page, so they also need its URL;
//  - no empty text: words, rhyme lines, sentences, fox lines;
//  - band fit: a rhyme's key words exist; sentences are 7+;
//  - sentence blocks rebuild the sentence exactly (whitespace aside);
//  - Simon says commands (optional): unique ids, text, a source, words that exist in the pack, and a
//    band where Simon says plays (4–6 or 7–9).
//
//  `warnings` lists what is safe but worth fixing in the content build: a key word whose band is
//  older than its rhyme's (or than its command's). It never blocks a pack, because `fitting(_:)` already drops such a word
//  for a younger child (that child's sing-along simply has no drop-out on it).
//

import Foundation

/// One problem found in a pack. `validate` lists them all so the content build can fix them at once.
nonisolated enum KidsContentIssue: Hashable, Sendable {
    case unsupportedSchema(Int)
    case noWords
    case duplicateId(String)
    case emptyText(id: String)
    case missingSource(id: String)
    case rhymeWithoutSourceURL(id: String)
    case unknownRhymeKind(id: String, kind: String)
    case unknownKeyWord(rhymeId: String, wordId: String)
    case keyWordTooOld(rhymeId: String, wordId: String)
    case sentenceTooYoung(id: String)
    case blocksDoNotRebuild(id: String)
    case unknownCommandWord(commandId: String, wordId: String)
    case commandBandNotPlayable(id: String)
    case commandWordTooOld(commandId: String, wordId: String)
}

nonisolated enum KidsContentError: Error, Hashable, Sendable {
    case unreadable(String)
    case invalid([KidsContentIssue])
}

nonisolated enum KidsContentLoader {
    /// Decode and validate. Throws `.unreadable` for bad JSON, `.invalid` with every issue otherwise.
    static func load(_ data: Data) throws -> KidsContentPack {
        let pack: KidsContentPack
        do {
            pack = try JSONDecoder().decode(KidsContentPack.self, from: data)
        } catch {
            throw KidsContentError.unreadable(String(describing: error))
        }
        let issues = validate(pack)
        if !issues.isEmpty { throw KidsContentError.invalid(issues) }
        return pack
    }

    static func load(contentsOf url: URL) throws -> KidsContentPack {
        let data: Data
        do { data = try Data(contentsOf: url) } catch {
            throw KidsContentError.unreadable(String(describing: error))
        }
        return try load(data)
    }

    /// Every problem in the pack, in a stable order. Empty means the pack is safe to show.
    static func validate(_ pack: KidsContentPack) -> [KidsContentIssue] {
        var issues: [KidsContentIssue] = []
        if pack.schemaVersion != KidsTuning.supportedSchemaVersion {
            issues.append(.unsupportedSchema(pack.schemaVersion))
        }
        if pack.words.isEmpty { issues.append(.noWords) }

        // Unique ids across the whole pack.
        var seen = Set<String>()
        let allIds = pack.words.map(\.id) + pack.rhymes.map(\.id) + pack.sentences.map(\.id) + pack.foxLines.map(\.id)
            + pack.commands.map(\.id)
        for id in allIds where !seen.insert(id).inserted {
            issues.append(.duplicateId(id))
        }

        let wordsById = Dictionary(pack.words.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })

        for w in pack.words {
            if isBlank(w.target) || isBlank(w.english) || isBlank(w.picture) { issues.append(.emptyText(id: w.id)) }
            if !hasSource(w.source) { issues.append(.missingSource(id: w.id)) }
        }

        for r in pack.rhymes {
            if isBlank(r.title) || r.lines.isEmpty || r.lines.contains(where: { isBlank($0.text) }) {
                issues.append(.emptyText(id: r.id))
            }
            if !hasSource(r.source) { issues.append(.missingSource(id: r.id)) }
            if isBlank(r.source.url ?? "") { issues.append(.rhymeWithoutSourceURL(id: r.id)) }
            if !KidsTuning.rhymeKinds.contains(r.kind) { issues.append(.unknownRhymeKind(id: r.id, kind: r.kind)) }
            for k in r.keyWords where wordsById[k] == nil {
                issues.append(.unknownKeyWord(rhymeId: r.id, wordId: k))
            }
        }

        for s in pack.sentences {
            if isBlank(s.target) || isBlank(s.english) || s.blocks.isEmpty || s.blocks.contains(where: isBlank) {
                issues.append(.emptyText(id: s.id))
            }
            if !hasSource(s.source) { issues.append(.missingSource(id: s.id)) }
            if s.minBand == .early { issues.append(.sentenceTooYoung(id: s.id)) }
            if !blocksRebuild(s) { issues.append(.blocksDoNotRebuild(id: s.id)) }
        }

        for f in pack.foxLines where isBlank(f.text) {
            issues.append(.emptyText(id: f.id))
        }

        for c in pack.commands {
            if isBlank(c.target) || isBlank(c.english) { issues.append(.emptyText(id: c.id)) }
            if !hasSource(c.source) { issues.append(.missingSource(id: c.id)) }
            if !KidsTuning.allowedActivities(c.minBand).contains(.simonSays) {
                issues.append(.commandBandNotPlayable(id: c.id))
            }
            for w in c.words where wordsById[w] == nil {
                issues.append(.unknownCommandWord(commandId: c.id, wordId: w))
            }
        }
        return issues
    }

    /// Non-blocking notes for the content build (see the header).
    static func warnings(_ pack: KidsContentPack) -> [KidsContentIssue] {
        let wordsById = Dictionary(pack.words.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        let rhymes = pack.rhymes.flatMap { r in
            r.keyWords.compactMap { k -> KidsContentIssue? in
                guard let w = wordsById[k], w.minBand > r.minBand else { return nil }
                return .keyWordTooOld(rhymeId: r.id, wordId: k)
            }
        }
        let commands = pack.commands.flatMap { c in
            c.words.compactMap { k -> KidsContentIssue? in
                guard let w = wordsById[k], w.minBand > c.minBand else { return nil }
                return .commandWordTooOld(commandId: c.id, wordId: k)
            }
        }
        return rhymes + commands
    }

    /// The blocks, joined, are the sentence (whitespace is ignored: French puts spaces before "?").
    static func blocksRebuild(_ sentence: KidsSentence) -> Bool {
        let joined = sentence.blocks.joined().filter { !$0.isWhitespace }
        return !joined.isEmpty && joined == sentence.target.filter { !$0.isWhitespace }
    }

    private static func isBlank(_ s: String) -> Bool {
        s.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private static func hasSource(_ s: KidsSource) -> Bool {
        !isBlank(s.title) && !isBlank(s.licence)
    }
}

// MARK: - Lookups and band filtering

nonisolated extension KidsContentPack {
    func word(id: String) -> KidsWord? { words.first { $0.id == id } }
    func rhyme(id: String) -> KidsRhyme? { rhymes.first { $0.id == id } }
    func sentence(id: String) -> KidsSentence? { sentences.first { $0.id == id } }
    func foxLine(id: String) -> KidsFoxLine? { foxLines.first { $0.id == id } }
    func command(id: String) -> KidsCommand? { commands.first { $0.id == id } }

    /// Only what suits a child in `band` (`minBand <= band`), in pack order. Rhymes and commands keep
    /// only the words that remain.
    func fitting(_ band: KidsAgeBand) -> KidsContentPack {
        var p = self
        p.words = words.filter { $0.minBand <= band }
        let kept = Set(p.words.map(\.id))
        p.rhymes = rhymes.filter { $0.minBand <= band }.map { r in
            var r = r
            r.keyWords = r.keyWords.filter { kept.contains($0) }
            return r
        }
        p.sentences = sentences.filter { $0.minBand <= band }
        p.commands = commands.filter { $0.minBand <= band }.map { c in
            var c = c
            c.words = c.words.filter { kept.contains($0) }
            return c
        }
        return p
    }
}
