//
//  ParentSummary.swift
//  OkiriKids
//
//  What a parent sees for one child (docs/okiri-kids-spec.md §5.9): words proven, songs learned,
//  stories finished and minutes per day for the last 7 days. Only what the child DID or PROVED —
//  never "understood N%", never a score, never a comparison with other children or siblings.
//

import Foundation

nonisolated struct ParentDayMinutes: Hashable, Sendable {
    var day: String         // "yyyy-MM-dd"
    var minutes: Int        // rounded up: any play shows as at least 1
}

nonisolated struct ParentSummaryWord: Hashable, Sendable {
    var id: String
    var target: String
    var english: String
    var picture: String
}

nonisolated struct ParentSummary: Hashable, Sendable {
    var profileId: UUID
    var nickname: String
    var wordsProven: [ParentSummaryWord]        // pack order
    var wordsPractising: Int                    // words with a correct answer, not yet proven
    var songsLearned: [String]                  // titles
    var storiesFinished: [String]               // titles
    var stickers: Int
    var daysPlayedThisWeek: Int
    var minutesPerDay: [ParentDayMinutes]       // the last 7 days, oldest first, zeros included

    var wordsProvenCount: Int { wordsProven.count }
    var minutesThisWeek: Int { minutesPerDay.reduce(0) { $0 + $1.minutes } }

    static func make(record: KidsProfileRecord, pack: KidsContentPack?, today: Date, calendar: Calendar) -> ParentSummary {
        let states = KidsMastery.states(evidence: record.evidence, latchedProven: record.latchedProven)
        let provenIds = Set(states.filter { $0.value == .proven }.map(\.key))
        let proven: [ParentSummaryWord]
        if let pack {
            proven = pack.words.filter { provenIds.contains($0.id) }
                .map { ParentSummaryWord(id: $0.id, target: $0.target, english: $0.english, picture: $0.picture) }
        } else {
            proven = provenIds.sorted().map { ParentSummaryWord(id: $0, target: $0, english: "", picture: "") }
        }
        let title: (String) -> String = { id in pack?.rhyme(id: id)?.title ?? id }
        let todayKey = KidsDay.key(for: today, calendar: calendar)
        let days = (0..<KidsTuning.summaryDays).reversed().compactMap { KidsDay.adding(-$0, to: todayKey, calendar: calendar) }
        let minutes = days.map { d -> ParentDayMinutes in
            let s = record.secondsPlayed(on: d)
            return ParentDayMinutes(day: d, minutes: (s + 59) / 60)
        }
        return ParentSummary(
            profileId: record.id,
            nickname: record.profile.nickname,
            wordsProven: proven,
            wordsPractising: states.values.filter { $0 == .practising }.count,
            songsLearned: record.rewards.songsLearned.map(title),
            storiesFinished: record.rewards.storiesFinished.map(title),
            stickers: record.rewards.stickers.count,
            daysPlayedThisWeek: KidsRewards.daysPlayedThisWeek(record.rewards, today: today, calendar: calendar),
            minutesPerDay: minutes)
    }
}
