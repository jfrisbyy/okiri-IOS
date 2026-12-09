//
//  KidsRewards.swift
//  OkiriKids
//
//  Rewards without guilt (docs/okiri-kids-spec.md §5.6):
//  - A sticker for finishing Today's adventure (one per day), for a song learned and for a story
//    finished (one per song / story, ever). Rewards are for trying and finishing, never for time.
//  - "Days we played this week": a row of 7 that only fills up — played days fill slots from the
//    left, so a missed day is never a gap — and quietly starts empty on the week boundary.
//  - No streak counter, nothing ever taken away, no random rewards.
//

import Foundation

nonisolated enum KidsStickerReason: String, Codable, Hashable, Sendable {
    case adventure
    case song
    case story
}

nonisolated struct KidsSticker: Codable, Hashable, Identifiable, Sendable {
    var id: String                  // "adventure.2026-12-09", "song.<rhymeId>", "story.<rhymeId>"
    var reason: KidsStickerReason
    var art: String                 // from KidsTuning.stickerArt
    var day: String                 // when it was earned
    var itemId: String?             // the rhyme id for a song / story
}

nonisolated struct KidsRewardsState: Codable, Hashable, Sendable {
    var stickers: [KidsSticker] = []
    var songsLearned: [String] = []         // rhyme ids, in the order learned
    var storiesFinished: [String] = []      // rhyme ids
    var adventuresFinished: [String] = []   // day keys
    var playedDays: [String] = []           // recent day keys (KidsTuning.playedDaysKept)

    init() {}
}

nonisolated enum KidsRewards {
    /// Finishing Today's adventure. One sticker per day.
    @discardableResult
    static func finishAdventure(_ state: inout KidsRewardsState, day: String) -> KidsSticker? {
        markPlayed(&state, day: day)
        guard !state.adventuresFinished.contains(day) else { return nil }
        state.adventuresFinished.append(day)
        return award(&state, id: "adventure.\(day)", reason: .adventure, day: day, itemId: nil)
    }

    /// A song is learned the first time its sing-along is finished. One sticker per song.
    @discardableResult
    static func learnSong(_ state: inout KidsRewardsState, rhymeId: String, day: String) -> KidsSticker? {
        markPlayed(&state, day: day)
        guard !state.songsLearned.contains(rhymeId) else { return nil }
        state.songsLearned.append(rhymeId)
        return award(&state, id: "song.\(rhymeId)", reason: .song, day: day, itemId: rhymeId)
    }

    /// A story read to the end. One sticker per story.
    @discardableResult
    static func finishStory(_ state: inout KidsRewardsState, rhymeId: String, day: String) -> KidsSticker? {
        markPlayed(&state, day: day)
        guard !state.storiesFinished.contains(rhymeId) else { return nil }
        state.storiesFinished.append(rhymeId)
        return award(&state, id: "story.\(rhymeId)", reason: .story, day: day, itemId: rhymeId)
    }

    /// Any play today fills today's slot in the week row.
    static func markPlayed(_ state: inout KidsRewardsState, day: String) {
        if !state.playedDays.contains(day) {
            state.playedDays.append(day)
            state.playedDays.sort()
        }
        if state.playedDays.count > KidsTuning.playedDaysKept {
            state.playedDays.removeFirst(state.playedDays.count - KidsTuning.playedDaysKept)
        }
    }

    /// How many days of the current week (the calendar's week) had play.
    static func daysPlayedThisWeek(_ state: KidsRewardsState, today: Date, calendar: Calendar) -> Int {
        let week = Set(KidsDay.weekKeys(containing: today, calendar: calendar))
        return Set(state.playedDays).intersection(week).count
    }

    /// The week row: 7 slots, the first `daysPlayedThisWeek` filled. Never a gap, never a loss.
    static func weekRow(_ state: KidsRewardsState, today: Date, calendar: Calendar) -> [Bool] {
        let n = daysPlayedThisWeek(state, today: today, calendar: calendar)
        return (0..<KidsTuning.daysInWeekRow).map { $0 < n }
    }

    private static func award(_ state: inout KidsRewardsState, id: String, reason: KidsStickerReason,
                              day: String, itemId: String?) -> KidsSticker {
        let art = KidsTuning.stickerArt[state.stickers.count % KidsTuning.stickerArt.count]
        let sticker = KidsSticker(id: id, reason: reason, art: art, day: day, itemId: itemId)
        state.stickers.append(sticker)
        return sticker
    }
}
