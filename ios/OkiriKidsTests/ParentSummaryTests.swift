//
//  ParentSummaryTests.swift
//  OkiriKidsTests
//
//  What a parent sees: words proven (pack order), songs learned, stories finished, minutes per day
//  for the last 7 days (zeros included, rounded up). Never a percentage or a score.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct ParentSummaryTests {
    private typealias F = KidsFixtures
    private let cal = KidsFixtures.calendar

    private func record() throws -> KidsProfileRecord {
        var family = KidsFamilyState()
        let p = F.profile(.middle)
        try family.addProfile(p)
        try family.record([
            F.ev(F.rouge.id, .recognition, day: "2026-12-05"), F.ev(F.rouge.id, .recall, day: "2026-12-06"),   // proven
            F.ev(F.chat.id, .recognition, day: "2026-12-05"), F.ev(F.chat.id, .recall, day: "2026-12-08"),     // proven
            F.ev("w1", .recognition, day: F.today),                                                              // practising
            F.ev("w2", .recognition, false, day: F.today),                                                       // seen
        ], for: p.id)
        try family.addActiveSeconds(61, day: F.today, for: p.id, calendar: cal)
        try family.addActiveSeconds(1, day: "2026-12-04", for: p.id, calendar: cal)
        try family.addActiveSeconds(600, day: "2026-12-02", for: p.id, calendar: cal)   // 8 days ago: outside the 7
        try family.update(p.id) { r in
            KidsRewards.learnSong(&r.rewards, rhymeId: "r.song", day: F.today)
            KidsRewards.finishStory(&r.rewards, rhymeId: "r.tale", day: F.today)
            KidsRewards.finishAdventure(&r.rewards, day: F.today)
        }
        return family.record(for: p.id)!
    }

    @Test func showsWhatTheChildDidAndProved() throws {
        let s = ParentSummary.make(record: try record(), pack: F.pack, today: F.now, calendar: cal)
        #expect(s.nickname == "Kid")
        #expect(s.wordsProven.map(\.id) == [F.chat.id, F.rouge.id], "pack order")
        #expect(s.wordsProven.first?.english == "cat")
        #expect(s.wordsProvenCount == 2 && s.wordsPractising == 1)
        #expect(s.songsLearned == ["Song one"] && s.storiesFinished == ["Tale one"])
        #expect(s.stickers == 3 && s.daysPlayedThisWeek == 1)
    }

    @Test func minutesForTheLastSevenDays() throws {
        let s = ParentSummary.make(record: try record(), pack: F.pack, today: F.now, calendar: cal)
        #expect(s.minutesPerDay.map(\.day) == ["2026-12-03", "2026-12-04", "2026-12-05", "2026-12-06",
                                               "2026-12-07", "2026-12-08", "2026-12-09"])
        #expect(s.minutesPerDay.map(\.minutes) == [0, 1, 0, 0, 0, 0, 2], "rounded up; any play shows")
        #expect(s.minutesThisWeek == 3)
    }

    @Test func worksWithoutAPack() throws {
        let s = ParentSummary.make(record: try record(), pack: nil, today: F.now, calendar: cal)
        #expect(s.wordsProven.map(\.id) == [F.chat.id, F.rouge.id].sorted())
        #expect(s.songsLearned == ["r.song"])
    }

    @Test func neverAPercentageOrScore() throws {
        let s = ParentSummary.make(record: try record(), pack: F.pack, today: F.now, calendar: cal)
        let labels = Mirror(reflecting: s).children.compactMap(\.label).map { $0.lowercased() }
        #expect(!labels.contains { $0.contains("percent") || $0.contains("score") || $0.contains("understood") || $0.contains("rank") })
    }
}
