//
//  KidsContentLoaderTests.swift
//  OkiriKidsTests
//
//  The loader refuses any pack that isn't fully checked: unknown schema, duplicate ids, missing
//  sources, rhymes without their source page, empty text, key words that don't fit the rhyme's band,
//  sentences for pre-readers, blocks that don't rebuild the sentence. Band filtering keeps only what
//  suits the child.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsContentLoaderTests {
    private let pack = KidsFixtures.pack

    private func encoded(_ p: KidsContentPack) throws -> Data { try JSONEncoder().encode(p) }

    @Test func theFixturePackIsValidAndRoundTrips() throws {
        #expect(KidsContentLoader.validate(pack).isEmpty)
        let loaded = try KidsContentLoader.load(try encoded(pack))
        #expect(loaded.words.map(\.id) == pack.words.map(\.id))
        #expect(loaded.rhymes.count == 3 && loaded.sentences.count == 2)
    }

    @Test func badJSONIsUnreadable() {
        #expect(throws: KidsContentError.self) { try KidsContentLoader.load(Data("{".utf8)) }
        do {
            _ = try KidsContentLoader.load(Data("{}".utf8))
            Issue.record("an empty object is not a pack")
        } catch let KidsContentError.unreadable(message) {
            #expect(!message.isEmpty)
        } catch { Issue.record("unexpected error \(error)") }
    }

    @Test func loadingFromAFileWorksAndAMissingFileIsUnreadable() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("kids-loader-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }
        let url = dir.appendingPathComponent("KidsContent-fr.json")
        try encoded(pack).write(to: url)
        #expect(try KidsContentLoader.load(contentsOf: url).language == "fr")
        #expect(throws: KidsContentError.self) { try KidsContentLoader.load(contentsOf: dir.appendingPathComponent("nope.json")) }
    }

    @Test func invalidPacksThrowEveryIssue() throws {
        var p = pack
        p.schemaVersion = 99
        p.words.append(KidsFixtures.w1)                                   // duplicate id
        do {
            _ = try KidsContentLoader.load(try encoded(p))
            Issue.record("should have thrown")
        } catch let KidsContentError.invalid(issues) {
            #expect(issues.contains(.unsupportedSchema(99)))
            #expect(issues.contains(.duplicateId("w1")))
        }
    }

    @Test func idsMustBeUniqueAcrossKinds() {
        var p = pack
        p.foxLines.append(KidsFoxLine(id: "r.song", text: "x", audio: nil))
        #expect(KidsContentLoader.validate(p) == [.duplicateId("r.song")])
    }

    @Test func emptyPackHasNoWords() {
        var p = pack
        p.words = []
        p.rhymes = []
        #expect(KidsContentLoader.validate(p).contains(.noWords))
    }

    @Test func everyItemNeedsASource() {
        var p = pack
        p.words[0].source.title = " "
        p.sentences[0].source.licence = ""
        p.rhymes[0].source.licence = ""
        let issues = KidsContentLoader.validate(p)
        #expect(issues.contains(.missingSource(id: KidsFixtures.chat.id)))
        #expect(issues.contains(.missingSource(id: "s1")))
        #expect(issues.contains(.missingSource(id: "r.song")))
    }

    @Test func rhymesNeedTheirSourcePageAndAKnownKind() {
        var p = pack
        p.rhymes[0].source.url = nil
        p.rhymes[1].kind = "poem"
        let issues = KidsContentLoader.validate(p)
        #expect(issues.contains(.rhymeWithoutSourceURL(id: "r.song")))
        #expect(issues.contains(.unknownRhymeKind(id: "r.older", kind: "poem")))
    }

    @Test func emptyTextIsRefused() {
        var p = pack
        p.words[1].target = ""
        p.rhymes[0].lines[1].text = "  "
        p.sentences[0].blocks = []
        p.foxLines[0].text = ""
        let issues = KidsContentLoader.validate(p)
        #expect(issues.contains(.emptyText(id: KidsFixtures.chien.id)))
        #expect(issues.contains(.emptyText(id: "r.song")))
        #expect(issues.contains(.emptyText(id: "s1")))
        #expect(issues.contains(.emptyText(id: "sleep.done")))
    }

    @Test func keyWordsMustExistAndOlderKeyWordsAreAWarning() {
        var p = pack
        p.rhymes[0].keyWords = ["w1", "nope", "w3"]      // w3 is 10–12, the song is 4–6
        let issues = KidsContentLoader.validate(p)
        #expect(issues == [.unknownKeyWord(rhymeId: "r.song", wordId: "nope")])
        #expect(KidsContentLoader.warnings(p) == [.keyWordTooOld(rhymeId: "r.song", wordId: "w3")])
        #expect(KidsContentLoader.warnings(pack).isEmpty)
        // A younger child never meets the older key word.
        #expect(p.fitting(.early).rhymes.first { $0.id == "r.song" }?.keyWords == ["w1"])
    }

    @Test func sentencesAreSevenPlusAndBlocksRebuildThem() {
        var p = pack
        p.sentences[0].minBand = .early
        p.sentences[1].blocks = ["c2", "c1"]
        let issues = KidsContentLoader.validate(p)
        #expect(issues.contains(.sentenceTooYoung(id: "s1")))
        #expect(issues.contains(.blocksDoNotRebuild(id: "s2")))
        #expect(KidsContentLoader.blocksRebuild(KidsFixtures.s1), "whitespace before '?' is ignored")
    }

    @Test func fittingKeepsOnlyWhatSuitsTheBand() {
        let early = pack.fitting(.early)
        #expect(early.words.allSatisfy { $0.minBand == .early })
        #expect(!early.words.contains { $0.id == "w2" || $0.id == "w3" || $0.id == KidsFixtures.main.id })
        #expect(early.rhymes.map(\.id) == ["r.song"])
        #expect(early.sentences.isEmpty)
        let middle = pack.fitting(.middle)
        #expect(middle.words.contains { $0.id == "w2" } && !middle.words.contains { $0.id == "w3" })
        #expect(middle.rhymes.map(\.id) == ["r.song", "r.tale"])
        #expect(middle.sentences.map(\.id) == ["s1"])
        let older = pack.fitting(.older)
        #expect(older.words.count == pack.words.count && older.sentences.count == 2 && older.rhymes.count == 3)
    }

    @Test func lookupsFindItemsById() {
        #expect(pack.word(id: "w1")?.english == "placeholder one")
        #expect(pack.rhyme(id: "r.tale")?.kind == "tale")
        #expect(pack.sentence(id: "s2")?.blocks == ["c1", "c2"])
        #expect(pack.foxLine(id: "sleep.done") != nil)
        #expect(pack.word(id: "missing") == nil)
    }
}
