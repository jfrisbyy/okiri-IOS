//
//  KidsFixtures.swift
//  OkiriKidsTests
//
//  A small in-test content pack and fixed clocks for the Kids engine suites. The only French here is
//  five words that exist in the checked Foundation content (le chat, rouge, bleu, le chien, la main);
//  everything else is an obviously synthetic placeholder ("w1", "line one"), which is all the engine
//  needs — it never reads meaning from the text.
//

import Foundation
@testable import OkiriKids

@MainActor
enum KidsFixtures {
    /// A fixed UTC calendar (weeks start on Monday) so day keys and weeks are exact.
    nonisolated static let calendar: Calendar = {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "UTC")!
        c.firstWeekday = 2
        return c
    }()

    /// Wednesday 9 December 2026, 10:00 UTC.
    nonisolated static let now: Date = {
        calendar.date(from: DateComponents(year: 2026, month: 12, day: 9, hour: 10))!
    }()

    nonisolated static let today = "2026-12-09"
    nonisolated static let yesterday = "2026-12-08"

    nonisolated static func at(_ day: Int, _ hour: Int, _ minute: Int = 0, month: Int = 12) -> Date {
        calendar.date(from: DateComponents(year: 2026, month: month, day: day, hour: hour, minute: minute))!
    }

    nonisolated static let checked = KidsSource(title: "Okiri Foundation content (checked)", url: nil, licence: "Okiri", credit: nil)
    nonisolated static let rhymeSource = KidsSource(title: "Placeholder public-domain page", url: "pd-page/test-rhyme",
                                                    licence: "public domain", credit: "Traditional")

    nonisolated static func word(_ id: String, _ target: String, _ english: String, _ picture: String, _ category: String,
                                 _ band: KidsAgeBand = .early, accepted: [String] = []) -> KidsWord {
        KidsWord(id: id, target: target, english: english, picture: picture, category: category, minBand: band,
                 audio: nil, accepted: accepted, source: checked)
    }

    nonisolated static let chat = word("fr.animals.chat", "le chat", "cat", "🐱", "animals", accepted: ["chat"])
    nonisolated static let chien = word("fr.animals.chien", "le chien", "dog", "🐶", "animals", accepted: ["chien"])
    nonisolated static let rouge = word("fr.colors.rouge", "rouge", "red", "🟥", "colors")
    nonisolated static let bleu = word("fr.colors.bleu", "bleu", "blue", "🟦", "colors")
    nonisolated static let main = word("fr.body.main", "la main", "hand", "✋", "body", .middle, accepted: ["main"])
    nonisolated static let w1 = word("w1", "w1", "placeholder one", "1️⃣", "things", .early)
    nonisolated static let w2 = word("w2", "w2", "placeholder two", "2️⃣", "things", .middle)
    nonisolated static let w3 = word("w3", "w3", "placeholder three", "3️⃣", "things", .older)

    nonisolated static let song = KidsRhyme(
        id: "r.song", title: "Song one", kind: "song",
        lines: [KidsLine(text: "line one w1 la la", english: nil, start: nil, end: nil),
                KidsLine(text: "line two w1 rouge la", english: nil, start: nil, end: nil)],
        audio: nil, minBand: .early, keyWords: ["w1", "fr.colors.rouge"], source: rhymeSource)
    nonisolated static let olderSong = KidsRhyme(
        id: "r.older", title: "Song two", kind: "rhyme",
        lines: [KidsLine(text: "line w3", english: nil, start: nil, end: nil)],
        audio: nil, minBand: .older, keyWords: ["w3"], source: rhymeSource)
    nonisolated static let tale = KidsRhyme(
        id: "r.tale", title: "Tale one", kind: "tale",
        lines: [KidsLine(text: "tale line one", english: "a line", start: nil, end: nil)],
        audio: nil, minBand: .middle, keyWords: ["fr.animals.chat"], source: rhymeSource)

    nonisolated static let s1 = KidsSentence(id: "s1", target: "b1 b2 b3 ?", english: "placeholder sentence",
                                             blocks: ["b1", "b2", "b3 ?"], minBand: .middle, audio: nil, source: checked)
    nonisolated static let s2 = KidsSentence(id: "s2", target: "c1 c2", english: "placeholder sentence two",
                                             blocks: ["c1", "c2"], minBand: .older, audio: nil, source: checked)

    nonisolated static let pack = KidsContentPack(
        schemaVersion: 1, language: "fr", languageName: "French", packVersion: "test.1",
        words: [chat, chien, rouge, bleu, main, w1, w2, w3],
        rhymes: [song, olderSong, tale],
        sentences: [s1, s2],
        foxLines: [KidsFoxLine(id: "sleep.done", text: "All done for today! See you tomorrow.", audio: nil),
                   KidsFoxLine(id: "intro.homeHunt", text: "Find something…", audio: nil)])

    nonisolated static func profile(_ band: KidsAgeBand, id: String = "00000000-0000-0000-0000-000000000001") -> KidProfile {
        KidProfile(id: UUID(uuidString: id)!, nickname: "Kid", avatar: "🦊", band: band, language: "fr",
                   createdAt: Date(timeIntervalSince1970: 1_800_000_000))
    }

    nonisolated static func ev(_ wordId: String, _ kind: KidsEvidenceKind, _ correct: Bool = true, day: String,
                               _ activity: KidsActivityKind? = nil) -> KidsEvidence {
        KidsEvidence(wordId: wordId, kind: kind, correct: correct, day: day,
                     activity: activity ?? (kind == .recognition ? .listenAndTap : .teachTheFox))
    }

    /// Controls with no quiet hours, so time-of-day never interferes unless a test wants it.
    nonisolated static func controls(_ band: KidsAgeBand, mic: Bool = false, extra: Bool = false) -> KidsControls {
        var c = KidsControls.defaults(for: band)
        c.quietHours = nil
        c.microphoneAllowed = mic
        c.extraPlayAllowed = extra
        return c
    }
}
