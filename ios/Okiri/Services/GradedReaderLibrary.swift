//
//  GradedReaderLibrary.swift
//  Okiri
//
//  Codex integration (C8): the bundled graded readers. Each is a newly written Okiri
//  retelling of a public-domain story, with its source edition, a short glossary,
//  four comprehension questions and a discussion prompt. `GradedReaders.json` is
//  projected from `content/readers/` by `content/readers/tools/bundle_readers.py`,
//  which admits only the reviewed sets.
//
//  The language gate: a reader is offered only while its language is the learner's
//  active language (`ReadingLibrary.pieces(for:)`). The active language is always one
//  `TargetAdmission` admitted, so a bundled reader of a language behind the readiness
//  gate (Indonesian today) is in the app and shown to nobody.
//

import Foundation

nonisolated struct GradedReader: Codable, Hashable, Identifiable, Sendable {
    struct Source: Codable, Hashable, Sendable {
        let work: String
        let author: String
        let edition: String
        let year: Int
        let url: String
        let rights: String
        let rightsUrl: String
    }
    struct GlossaryEntry: Codable, Hashable, Sendable {
        let term: String
        let meaning: String
    }
    struct Question: Codable, Hashable, Sendable {
        let prompt: String
        let options: [String]
        /// Zero-based index of the one supported option.
        let answer: Int
    }

    /// `<language>:<level>:<slug>`, as authored.
    let id: String
    /// The app's language code.
    let language: String
    let level: CEFRLevel
    let title: String
    /// Story words, counted by the authoring validator.
    let words: Int
    let source: Source
    let paragraphs: [String]
    let glossary: [GlossaryEntry]
    let questions: [Question]
    let discussion: String

    var body: String { paragraphs.joined(separator: "\n\n") }

    /// A learner's reading time at about 90 words a minute, at least one minute.
    var minutes: Int { max(1, Int((Double(words) / 90).rounded())) }

    /// Under the title on the shelf.
    var subtitle: String { "After \(source.author)" }

    /// The source credit the reader prints: whose story this retells and the edition it was checked against.
    var sourceCredit: String {
        "Okiri retelling of “\(source.work)”. \(source.author). Source: \(source.edition) Public-domain source; the retelling is Okiri’s."
    }

    /// The host of the source edition, for the "Read the original at …" link.
    var sourceHost: String? {
        guard let host = URLComponents(string: source.url)?.host?.lowercased() else { return nil }
        return host.hasPrefix("www.") ? String(host.dropFirst(4)) : host
    }

    /// A well-formed reader: its own language and level in the id, a story, and four
    /// questions with four options each and an answer inside them.
    var isUsable: Bool {
        id.hasPrefix("\(language == "pt" ? "pt-BR" : language):\(level.rawValue):") && !title.isEmpty && !paragraphs.isEmpty
            && paragraphs.allSatisfy { !$0.isEmpty } && words > 0
            && !source.work.isEmpty && !source.author.isEmpty && !source.edition.isEmpty
            && URL(string: source.url)?.scheme?.hasPrefix("http") == true
            && questions.allSatisfy { $0.options.count == 4 && $0.options.indices.contains($0.answer) }
    }
}

nonisolated struct GradedReaderFile: Codable, Sendable {
    let version: Int
    let readers: [GradedReader]
}

nonisolated enum GradedReaderLibrary {
    static let resourceName = "GradedReaders"

    /// Every bundled reader; empty when the bundle has no file (the Linux harness reads it by URL).
    static let bundled: [GradedReader] = {
        guard let url = Bundle.main.url(forResource: resourceName, withExtension: "json"),
              let readers = try? load(from: url) else { return [] }
        return readers
    }()

    static func load(from url: URL) throws -> [GradedReader] {
        try decode(Data(contentsOf: url))
    }

    /// Usable readers only, one per id, in file order.
    static func decode(_ data: Data) throws -> [GradedReader] {
        let file = try JSONDecoder().decode(GradedReaderFile.self, from: data)
        var seen = Set<String>()
        return file.readers.filter { $0.isUsable && seen.insert($0.id).inserted }
    }

    /// The readers of one language, nothing for any other.
    static func readers(for languageCode: String, in readers: [GradedReader] = bundled) -> [GradedReader] {
        readers.filter { $0.language == languageCode }
    }

    static func reader(id: String, in readers: [GradedReader] = bundled) -> GradedReader? {
        readers.first { $0.id == id }
    }
}
