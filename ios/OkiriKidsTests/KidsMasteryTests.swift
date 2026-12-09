//
//  KidsMasteryTests.swift
//  OkiriKidsTests
//
//  Proven needs a correct recognition AND a correct recall from proof games, over ≥ 2 distinct days.
//  Practice-only games never prove. Due order: practising (not seen today), seen, then new (capped).
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsMasteryTests {
    private typealias F = KidsFixtures

    @Test func statesFollowTheEvidence() {
        #expect(KidsMastery.state(for: "w1", evidence: []) == .new)
        #expect(KidsMastery.state(for: "w1", evidence: [F.ev("w1", .recognition, false, day: F.today)]) == .seen)
        #expect(KidsMastery.state(for: "w1", evidence: [F.ev("w1", .recognition, true, day: F.today, .singAlong)]) == .seen,
                "a song only marks a word as seen")
        #expect(KidsMastery.state(for: "w1", evidence: [F.ev("w1", .recognition, day: F.today)]) == .practising)
        #expect(KidsMastery.state(for: "w1", evidence: [F.ev("w2", .recognition, day: F.today)]) == .new,
                "other words' rows are ignored")
    }

    @Test func provenNeedsTwoDistinctDays() {
        let sameDay = [F.ev("w1", .recognition, day: F.today), F.ev("w1", .recall, day: F.today),
                       F.ev("w1", .recognition, day: F.today)]
        #expect(KidsMastery.state(for: "w1", evidence: sameDay) == .practising, "one day is never enough")
        let twoDays = sameDay + [F.ev("w1", .recognition, day: F.yesterday)]
        #expect(KidsMastery.state(for: "w1", evidence: twoDays) == .proven)
    }

    @Test func provenNeedsBothRecognitionAndRecall() {
        let recognitionOnly = [F.ev("w1", .recognition, day: F.yesterday), F.ev("w1", .recognition, day: F.today)]
        #expect(KidsMastery.state(for: "w1", evidence: recognitionOnly) == .practising)
        let recallOnly = [F.ev("w1", .recall, day: F.yesterday), F.ev("w1", .recall, day: F.today)]
        #expect(KidsMastery.state(for: "w1", evidence: recallOnly) == .practising)
        #expect(KidsMastery.isProven([F.ev("w1", .recognition, day: F.yesterday), F.ev("w1", .recall, day: F.today)]))
    }

    @Test func wrongAnswersAndPracticeGamesNeverProve() {
        let wrong = [F.ev("w1", .recognition, day: F.yesterday), F.ev("w1", .recall, false, day: F.today)]
        #expect(!KidsMastery.isProven(wrong))
        let practice = [F.ev("w1", .recognition, day: F.yesterday, .homeHunt), F.ev("w1", .recall, day: F.today, .story),
                        F.ev("w1", .recognition, day: F.today, .singAlong)]
        #expect(!KidsMastery.isProven(practice))
        #expect(KidsMastery.state(for: "w1", evidence: practice) == .seen)
    }

    @Test func latchedWordsStayProven() {
        #expect(KidsMastery.state(for: "w1", evidence: [], latchedProven: ["w1"]) == .proven)
        let states = KidsMastery.states(evidence: [F.ev("w2", .recognition, day: F.today)], latchedProven: ["w1"])
        #expect(states == ["w1": .proven, "w2": .practising])
    }

    @Test func dueOrderIsPractisingThenSeenThenCappedNew() {
        let words = [F.w1, F.w2, F.w3, F.chat, F.chien, F.rouge, F.bleu]
        let evidence = [
            F.ev("w2", .recognition, false, day: "2026-12-07"),                // seen
            F.ev("w3", .recognition, day: "2026-12-08"),                       // practising, newer
            F.ev(F.chat.id, .recognition, day: "2026-12-06"),                  // practising, older
            F.ev(F.chien.id, .recognition, day: F.today),                      // practising but seen today
            F.ev(F.rouge.id, .recognition, day: "2026-12-01"), F.ev(F.rouge.id, .recall, day: "2026-12-02"),   // proven
        ]
        let due = KidsMastery.dueWords(words, evidence: evidence, today: F.today, newCap: 1)
        #expect(due.map(\.id) == [F.chat.id, "w3", "w2", "w1"],
                "practising oldest first, then seen, then one new (bleu is capped out); proven and today's words left out")
        let noNew = KidsMastery.dueWords(words, evidence: evidence, today: F.today, newCap: 0)
        #expect(!noNew.contains { $0.id == "w1" || $0.id == F.bleu.id })
    }

    @Test func newWordsKeepPackOrder() {
        let due = KidsMastery.dueWords([F.w3, F.w1, F.w2], evidence: [], today: F.today, newCap: 2)
        #expect(due.map(\.id) == ["w3", "w1"])
        #expect(KidsMastery.lastSeenDay("w1", evidence: [F.ev("w1", .recall, day: "2026-12-01"),
                                                          F.ev("w1", .recall, day: "2026-12-05")]) == "2026-12-05")
    }
}
