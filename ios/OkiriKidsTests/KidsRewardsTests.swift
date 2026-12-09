//
//  KidsRewardsTests.swift
//  OkiriKidsTests
//
//  Stickers for finishing an adventure (once a day), learning a song and finishing a story (once
//  each); "days we played this week" only fills up, never shows a gap, and starts fresh on the
//  week boundary. No streak anywhere.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsRewardsTests {
    private typealias F = KidsFixtures
    private let cal = KidsFixtures.calendar

    @Test func stickersForAdventuresSongsAndStories() {
        var r = KidsRewardsState()
        let a = KidsRewards.finishAdventure(&r, day: F.today)
        #expect(a?.id == "adventure.\(F.today)" && a?.reason == .adventure)
        #expect(KidsRewards.finishAdventure(&r, day: F.today) == nil, "one adventure sticker per day")
        #expect(KidsRewards.finishAdventure(&r, day: "2026-12-10") != nil)

        let s = KidsRewards.learnSong(&r, rhymeId: "r.song", day: F.today)
        #expect(s?.reason == .song && s?.itemId == "r.song")
        #expect(KidsRewards.learnSong(&r, rhymeId: "r.song", day: "2026-12-10") == nil, "a song is learned once")
        let t = KidsRewards.finishStory(&r, rhymeId: "r.tale", day: F.today)
        #expect(t?.reason == .story)
        #expect(KidsRewards.finishStory(&r, rhymeId: "r.tale", day: F.today) == nil)

        #expect(r.stickers.count == 4)
        #expect(Set(r.stickers.map(\.id)).count == 4)
        #expect(r.stickers.allSatisfy { KidsTuning.stickerArt.contains($0.art) })
        #expect(r.songsLearned == ["r.song"] && r.storiesFinished == ["r.tale"])
        #expect(r.adventuresFinished == [F.today, "2026-12-10"])
    }

    @Test func theWeekRowOnlyFillsUp() {
        var r = KidsRewardsState()
        // Monday and Wednesday of the week of 7 December 2026 (Tuesday missed).
        KidsRewards.markPlayed(&r, day: "2026-12-07")
        KidsRewards.markPlayed(&r, day: F.today)
        KidsRewards.markPlayed(&r, day: F.today)
        #expect(KidsRewards.daysPlayedThisWeek(r, today: F.now, calendar: cal) == 2)
        #expect(KidsRewards.weekRow(r, today: F.now, calendar: cal) == [true, true, false, false, false, false, false],
                "filled from the left: the missed Tuesday is never a gap")
    }

    @Test func theWeekQuietlyStartsFresh() {
        var r = KidsRewardsState()
        for d in ["2026-12-07", "2026-12-08", "2026-12-09", "2026-12-10", "2026-12-13"] { KidsRewards.markPlayed(&r, day: d) }
        #expect(KidsRewards.daysPlayedThisWeek(r, today: F.at(13, 18), calendar: cal) == 5, "Sunday is still this week")
        let nextMonday = F.at(14, 8)
        #expect(KidsRewards.daysPlayedThisWeek(r, today: nextMonday, calendar: cal) == 0)
        #expect(KidsRewards.weekRow(r, today: nextMonday, calendar: cal) == Array(repeating: false, count: 7))
        KidsRewards.markPlayed(&r, day: "2026-12-14")
        #expect(KidsRewards.daysPlayedThisWeek(r, today: nextMonday, calendar: cal) == 1)
    }

    @Test func rewardsMarkTheDayPlayedAndRememberOnlyRecentDays() {
        var r = KidsRewardsState()
        KidsRewards.finishStory(&r, rhymeId: "r.tale", day: F.today)
        #expect(r.playedDays == [F.today])
        for d in 1...30 { KidsRewards.markPlayed(&r, day: String(format: "2026-11-%02d", d)) }
        #expect(r.playedDays.count == KidsTuning.playedDaysKept)
        #expect(r.playedDays.last == F.today, "the newest days are kept")
    }

    @Test func thereIsNoStreak() {
        let labels = Mirror(reflecting: KidsRewardsState()).children.compactMap(\.label).map { $0.lowercased() }
        #expect(!labels.contains { $0.contains("streak") })
        #expect(KidsRewardsState().stickers.isEmpty)
    }

    @Test func rewardsRoundTripThroughJSON() throws {
        var r = KidsRewardsState()
        KidsRewards.finishAdventure(&r, day: F.today)
        let back = try JSONDecoder().decode(KidsRewardsState.self, from: try JSONEncoder().encode(r))
        #expect(back == r)
    }
}
