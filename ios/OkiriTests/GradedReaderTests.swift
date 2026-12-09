//
//  GradedReaderTests.swift
//  OkiriTests
//
//  Codex integration (C8): the bundled graded readers reach the Read library only
//  for their own language, carry their source credit, and leave the curated French
//  shelf as it was. Runs on the shipped `GradedReaders.json`.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct GradedReaderTests {
    /// The shipped file, read from the bundle on a device and from `<cwd>/Resources` in the Linux harness.
    private func shipped() throws -> [GradedReader] {
        if !GradedReaderLibrary.bundled.isEmpty { return GradedReaderLibrary.bundled }
        let url = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
            .appendingPathComponent("Resources/\(GradedReaderLibrary.resourceName).json")
        return try GradedReaderLibrary.load(from: url)
    }

    @Test func theBundleHoldsOnlyTheVerifiedSets() throws {
        let readers = try shipped()
        #expect(readers.count == 32)
        #expect(Set(readers.map(\.id)).count == 32)
        #expect(Set(readers.map(\.language)) == ["fr", "id"])
        for language in ["fr", "id"] {
            for level in [CEFRLevel.A1, .A2] {
                #expect(readers.filter { $0.language == language && $0.level == level }.count == 8)
            }
        }
        #expect(readers.allSatisfy { $0.level == .A1 || $0.level == .A2 })
        #expect(readers.allSatisfy { $0.isUsable })
        // The authored length bands: A1 120–200 words, A2 200–350.
        #expect(readers.allSatisfy { $0.level == .A1 ? (120...200).contains($0.words) : (200...350).contains($0.words) })
        #expect(readers.allSatisfy { $0.questions.count == 4 && $0.glossary.count <= 8 && !$0.discussion.isEmpty })
    }

    @Test func everyReaderCarriesItsSourceCredit() throws {
        let readers = try shipped()
        for reader in readers {
            #expect(reader.sourceCredit.contains(reader.source.work))
            #expect(reader.sourceCredit.contains(reader.source.author))
            #expect(reader.sourceCredit.contains(reader.source.edition))
            #expect(reader.source.year <= 1930)
            #expect(reader.sourceHost?.isEmpty == false)
            let piece = try #require(ReadingPiece(reader))
            #expect(piece.isGradedReader)
            #expect(piece.sourceCredit == reader.sourceCredit)
            #expect(piece.sourceURL == reader.source.url)
            #expect(piece.languageCode == reader.language)
            #expect(piece.level == reader.level)
            #expect(piece.body == reader.paragraphs.joined(separator: "\n\n"))
            #expect(piece.minutes >= 1)
        }
        let crow = try #require(readers.first { $0.id == "fr:A1:fromage" })
        #expect(crow.source.author == "Jean de La Fontaine")
        #expect(crow.sourceCredit.hasPrefix("Okiri retelling of “Le Corbeau et le Renard”. Jean de La Fontaine."))
        #expect(crow.sourceHost == "gutenberg.org")
    }

    @Test func aLanguageSeesOnlyItsOwnReaders() throws {
        let graded = try shipped().compactMap { ReadingPiece($0) }
        #expect(graded.count == 32)
        let french = ReadingLibrary.pieces(for: "fr", graded: graded)
        // The curated French shelf is intact and comes first; the 16 French readers follow.
        #expect(Array(french.prefix(ReadingLibrary.pieces.count)) == ReadingLibrary.pieces)
        #expect(french.count == ReadingLibrary.pieces.count + 16)
        #expect(french.allSatisfy { $0.languageCode == "fr" })
        #expect(french.filter(\.isGradedReader).allSatisfy { $0.region == .france })
        #expect(Set(french.map(\.id)).count == french.count)
        // Indonesian: its 16 readers and no French piece.
        let indonesian = ReadingLibrary.pieces(for: "id", graded: graded)
        #expect(indonesian.count == 16)
        #expect(indonesian.allSatisfy { $0.languageCode == "id" && $0.region == .indonesia && $0.region.group == .asia })
        // A language with no readers gets an empty library, never French.
        #expect(ReadingLibrary.pieces(for: "es", graded: graded).isEmpty)
        #expect(ReadingLibrary.pieces(for: "", graded: graded).isEmpty)
    }

    @Test func indonesianReadersStayBehindTheLanguageGate() {
        // The shelf reads the active language, and only an admitted language can be active.
        #expect(TargetLanguageConfig.shipped.map(\.code) == ["fr"])
        let store = AppStore(persistence: nil)
        #expect(store.activeLanguageCode == "fr")
        #expect(!store.targetAdmission(code: "id").available)
        #expect(!store.switchTargetLanguage(to: "id"))
        #expect(store.activeLanguageCode == "fr")
    }

    @Test func theShelfPlacesReadersByLevel() throws {
        let graded = try shipped().compactMap { ReadingPiece($0) }
        let library = ReadingLibrary.pieces(for: "fr", graded: graded)
        // The bridge shelf keeps only short pieces up to its level cap, easiest first.
        let bridge = ReadingShelf.pieces(for: .A1, readiness: .foundation, from: library)
        #expect(bridge.allSatisfy { ReadingShelf.rank($0.level) <= ReadingShelf.rank(Tuning.readingBridgeMaxLevel) })
        #expect(bridge.contains { $0.id == "fr:A1:fromage" })
        #expect(ReadingShelf.pieces(for: .A1, readiness: .locked, from: library).isEmpty)
        let open = ReadingShelf.pieces(for: .A1, readiness: .unlocked, from: library)
        #expect(open.count == library.count)
        #expect(open.first?.level == .A1)
        #expect(ReadingShelf.availableCategories(in: open).contains(.story))
    }

    @Test func aMalformedReaderIsDropped() throws {
        let json = """
        {"version": 1, "readers": [
          {"id": "fr:A1:ok", "language": "fr", "level": "A1", "title": "T", "words": 120,
           "source": {"work": "W", "author": "A", "edition": "E", "year": 1900, "url": "https://example.org/w",
                      "rights": "R", "rightsUrl": "https://example.org/r"},
           "paragraphs": ["Un. Deux."], "glossary": [], "discussion": "D",
           "questions": [{"prompt": "Q", "options": ["a", "b", "c", "d"], "answer": 3}]},
          {"id": "fr:A1:ok", "language": "fr", "level": "A1", "title": "Duplicate", "words": 120,
           "source": {"work": "W", "author": "A", "edition": "E", "year": 1900, "url": "https://example.org/w",
                      "rights": "R", "rightsUrl": "https://example.org/r"},
           "paragraphs": ["Un."], "glossary": [], "discussion": "D", "questions": []},
          {"id": "id:A1:wrong-language", "language": "fr", "level": "A1", "title": "T", "words": 120,
           "source": {"work": "W", "author": "A", "edition": "E", "year": 1900, "url": "https://example.org/w",
                      "rights": "R", "rightsUrl": "https://example.org/r"},
           "paragraphs": ["Un."], "glossary": [], "discussion": "D", "questions": []},
          {"id": "fr:A1:bad-answer", "language": "fr", "level": "A1", "title": "T", "words": 120,
           "source": {"work": "W", "author": "A", "edition": "E", "year": 1900, "url": "https://example.org/w",
                      "rights": "R", "rightsUrl": "https://example.org/r"},
           "paragraphs": ["Un."], "glossary": [], "discussion": "D",
           "questions": [{"prompt": "Q", "options": ["a", "b", "c", "d"], "answer": 4}]}
        ]}
        """
        let readers = try GradedReaderLibrary.decode(Data(json.utf8))
        #expect(readers.map(\.id) == ["fr:A1:ok"])
        #expect(GradedReaderLibrary.readers(for: "fr", in: readers).count == 1)
        #expect(GradedReaderLibrary.readers(for: "id", in: readers).isEmpty)
        // A language the shelf has no region for yields no piece.
        let spanish = GradedReader(id: "es:A1:x", language: "es", level: .A1, title: "T", words: 120,
                                   source: readers[0].source, paragraphs: ["Uno."], glossary: [], questions: [], discussion: "D")
        #expect(ReadingPiece(spanish) == nil)
    }
}
