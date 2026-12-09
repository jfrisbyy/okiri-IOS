//
//  KidsLearnTogetherTests.swift
//  OkiriKidsTests
//
//  Learn-together (docs/okiri-kids-spec.md §5.7): the turn-taking state machine, the rule that
//  NOTHING is recorded about the grown-up (their answers never become evidence, in any game), the
//  grown-up's hint line and the heritage "use these at home" words from pack data only, the
//  "played together N times this week" count, and that older saved state still decodes.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsLearnTogetherTests {
    private typealias F = KidsFixtures
    private let cal = KidsFixtures.calendar

    private func ev(_ word: KidsWord, _ activity: KidsActivityKind = .listenAndTap, correct: Bool = true) -> KidsEvidence {
        KidsGames.evidence(wordId: word.id, activity: activity, correct: correct, day: F.today)
    }

    // MARK: Turn taking

    @Test func soloKeepsEveryAnswerAndNeverChangesPlayer() {
        var t = KidsTurns.solo
        #expect(!t.isTwoPlayer && t.player == .child)
        let r1 = t.record(ev(F.chat))
        #expect(r1)
        let r2 = t.passTurn()
        #expect(r2 == .child)
        let r3 = t.record(ev(F.rouge))
        #expect(r3)
        #expect(t.player == .child && t.turnsTaken == 0)
        #expect(t.childEvidence.map(\.wordId) == [F.chat.id, F.rouge.id])
    }

    @Test func onlySomeGamesTakeTurnsAndOnlyWhenTogether() {
        for kind in KidsActivityKind.allCases {
            #expect(!KidsTurns.forStep(kind, together: false).isTwoPlayer, "never two-player when not together")
            let together = KidsTurns.forStep(kind, together: true).isTwoPlayer
            #expect(together == KidsTuning.twoPlayerActivities.contains(kind))
        }
        #expect(KidsTuning.twoPlayerActivities == [.listenAndTap, .memoryMatch, .teachTheFox])
    }

    @Test func turnsAlternateAndTheChildGoesFirst() {
        var t = KidsTurns.forStep(.listenAndTap, together: true)
        #expect(t.player == .child && t.isChildTurn && t.lineId == "turn.child")
        let r4 = t.passTurn()
        #expect(r4 == .grownUp && t.lineId == "turn.grownUp")
        let r5 = t.passTurn()
        #expect(r5 == .child)
        let r6 = t.passTurn()
        #expect(r6 == .grownUp)
        #expect(t.turnsTaken == 3)
        #expect(KidsTurns.lineId(for: .child) == "turn.child" && KidsTurns.lineId(for: .grownUp) == "turn.grownUp")
    }

    @Test func theGrownUpsAnswersAreNeverRecorded() {
        var t = KidsTurns.forStep(.teachTheFox, together: true)
        let r7 = t.record(ev(F.chat, .teachTheFox))
        #expect(r7, "child's turn: kept")
        t.passTurn()
        let r8 = t.record(ev(F.chien, .teachTheFox))
        #expect(!r8, "grown-up's turn: dropped")
        let r9 = t.record(ev(F.chien, .teachTheFox, correct: false))
        #expect(!r9)
        let r10 = t.record([ev(F.rouge), ev(F.bleu)])
        #expect(!r10)
        t.passTurn()
        let r11 = t.record([ev(F.bleu)])
        #expect(r11)
        #expect(t.childEvidence.map(\.wordId) == [F.chat.id, F.bleu.id])
    }

    /// A whole two-player listen-and-tap step: rounds alternate child / grown-up; only the child's
    /// rounds become evidence, and the family state never sees the grown-up's words.
    @Test func listenAndTapInTurnsRecordsOnlyTheChildsRounds() throws {
        let words = [F.chat, F.rouge, F.chien, F.bleu]
        var t = KidsTurns.forStep(.listenAndTap, together: true)
        for (i, w) in words.enumerated() {
            let round = KidsGames.listenAndTapRound(target: w, pool: F.pack.words, band: .early, roundIndex: i, seed: 7)
            t.record(round.evidence(tapped: w.id, day: F.today))
            t.passTurn()
        }
        #expect(t.childEvidence.map(\.wordId) == [F.chat.id, F.chien.id])

        var family = KidsFamilyState()
        try family.addProfile(F.profile(.early))
        let id = F.profile(.early).id
        try family.record(t.childEvidence, for: id)
        let kept = Set(family.record(for: id)!.evidence.map(\.wordId))
        #expect(kept == [F.chat.id, F.chien.id])
        #expect(!kept.contains(F.rouge.id) && !kept.contains(F.bleu.id), "the grown-up's rounds left no trace")
    }

    // MARK: Memory match in turns

    private func deck() -> MemoryMatchGame {
        var cards: [MemoryCard] = []
        for (i, w) in [F.chat, F.rouge, F.chien].enumerated() {
            cards.append(MemoryCard(id: i * 2, wordId: w.id, face: .picture))
            cards.append(MemoryCard(id: i * 2 + 1, wordId: w.id, face: .word))
        }
        return MemoryMatchGame(cards: cards)
    }

    private func attempt(_ a: Int, _ b: Int, game: inout MemoryMatchGame, turns: inout KidsTurns) {
        let first = game.flip(cardId: a)
        turns.memoryAttempt(first, game: game)
        let second = game.flip(cardId: b)
        turns.memoryAttempt(second, game: game)
    }

    @Test func memoryMatchSoloIsTheGamesOwnEvidence() {
        var game = deck()
        var t = KidsTurns.solo
        attempt(0, 2, game: &game, turns: &t)   // miss chat/rouge
        attempt(0, 1, game: &game, turns: &t)
        attempt(2, 3, game: &game, turns: &t)
        attempt(4, 5, game: &game, turns: &t)
        #expect(game.isComplete)
        #expect(t.memoryEvidence(game: game, day: F.today) == game.evidence(day: F.today))
        #expect(t.player == .child && t.turnsTaken == 0)
    }

    @Test func memoryMatchInTurnsCountsOnlyTheChildsPairs() {
        var game = deck()
        var t = KidsTurns.forStep(.memoryMatch, together: true)
        attempt(0, 1, game: &game, turns: &t)       // child matches le chat
        #expect(t.player == .grownUp, "every attempt passes the turn")
        attempt(2, 4, game: &game, turns: &t)       // grown-up misses rouge / le chien
        #expect(game.mismatchedWordIds.sorted() == [F.chien.id, F.rouge.id].sorted())
        #expect(t.player == .child)
        attempt(2, 3, game: &game, turns: &t)       // child matches rouge (the grown-up's miss doesn't count against it)
        attempt(4, 5, game: &game, turns: &t)       // grown-up matches le chien
        #expect(game.isComplete)
        let rows = t.memoryEvidence(game: game, day: F.today)
        #expect(rows.map(\.wordId) == [F.chat.id, F.rouge.id])
        #expect(rows.allSatisfy { $0.correct && $0.kind == .recognition && $0.activity == .memoryMatch })
        #expect(!rows.contains { $0.wordId == F.chien.id }, "the grown-up's pair is not recorded")
    }

    @Test func memoryMatchInTurnsKeepsTheChildsOwnMiss() {
        var game = deck()
        var t = KidsTurns.forStep(.memoryMatch, together: true)
        attempt(0, 2, game: &game, turns: &t)       // child misses le chat / rouge
        attempt(4, 5, game: &game, turns: &t)       // grown-up matches le chien
        attempt(0, 1, game: &game, turns: &t)       // child matches le chat
        let rows = t.memoryEvidence(game: game, day: F.today)
        #expect(rows.count == 1 && rows[0].wordId == F.chat.id && !rows[0].correct)
        let flipOnly = game.flip(cardId: 2)
        t.memoryAttempt(flipOnly, game: game)
        #expect(t.player == .grownUp, "a single flip is not an attempt and keeps the turn")
    }

    // MARK: Hints for the grown-up (pack data only)

    @Test func hintsComeFromThePackInStepOrder() {
        let step = AdventureStep(id: "a", kind: .listenAndTap, wordIds: [F.rouge.id, "nope", F.chat.id, F.rouge.id],
                                 rhymeId: nil, sentenceId: nil)
        let hints = KidsLearnTogether.hints(for: step, pack: F.pack)
        #expect(hints.map(\.id) == [F.rouge.id, F.chat.id], "unknown ids skipped, nothing repeated")
        #expect(hints[1].target == "le chat" && hints[1].english == "cat" && hints[1].picture == "🐱")
        #expect(hints.allSatisfy { h in F.pack.word(id: h.id).map { $0.target == h.target && $0.audio == h.audio } ?? false })
    }

    @Test func hintsCoverSentencesAndRhymeKeyWords() {
        let blocks = AdventureStep(id: "b", kind: .sentenceBlocks, wordIds: [], rhymeId: nil, sentenceId: F.s1.id)
        let sentence = KidsLearnTogether.hints(for: blocks, pack: F.pack)
        #expect(sentence.count == 1 && sentence[0].target == F.s1.target && sentence[0].english == F.s1.english)
        #expect(sentence[0].picture == nil)

        let sing = AdventureStep(id: "c", kind: .singAlong, wordIds: [], rhymeId: F.song.id, sentenceId: nil)
        #expect(KidsLearnTogether.hints(for: sing, pack: F.pack).map(\.id) == F.song.keyWords)
        let none = AdventureStep(id: "d", kind: .story, wordIds: [], rhymeId: "missing", sentenceId: nil)
        #expect(KidsLearnTogether.hints(for: none, pack: F.pack).isEmpty)
    }

    // MARK: Heritage: "use these at home today"

    @Test func homeWordsComeFromTodaysAdventurePreferringWordsTheChildGotRight() {
        let a = Adventure(profileId: F.profile(.early).id, day: F.today, steps: [
            AdventureStep(id: "1", kind: .listenAndTap, wordIds: [F.chat.id, F.rouge.id], rhymeId: nil, sentenceId: nil),
            AdventureStep(id: "2", kind: .singAlong, wordIds: [], rhymeId: F.song.id, sentenceId: nil),
            AdventureStep(id: "3", kind: .memoryMatch, wordIds: [F.chien.id, F.bleu.id, "nope"], rhymeId: nil, sentenceId: nil),
        ])
        let none = KidsLearnTogether.homeWords(adventure: a, pack: F.pack, evidence: [])
        #expect(none.map(\.id) == [F.chat.id, F.rouge.id, F.w1.id], "adventure order, rhyme key words included")
        let evidence = [
            F.ev(F.chien.id, .recognition, day: F.today),
            F.ev(F.bleu.id, .recognition, false, day: F.today),
            F.ev(F.rouge.id, .recognition, day: F.yesterday),
        ]
        let picked = KidsLearnTogether.homeWords(adventure: a, pack: F.pack, evidence: evidence)
        #expect(picked.map(\.id) == [F.chien.id, F.chat.id, F.rouge.id], "right today first; yesterday doesn't count")
        #expect(picked.count == KidsTuning.homeWordsCount)
        #expect(KidsLearnTogether.homeWords(adventure: a, pack: F.pack, evidence: [], count: 0).isEmpty)
        let small = Adventure(profileId: a.profileId, day: F.today, steps: [a.steps[0]])
        #expect(KidsLearnTogether.homeWords(adventure: small, pack: F.pack, evidence: []).count == 2)
    }

    // MARK: "Played together N times this week" (a count only)

    @Test func togetherStartsAreCountedPerWeekAndCapped() {
        var starts: [String]?
        #expect(KidsLearnTogether.timesThisWeek(starts, today: F.now, calendar: cal) == 0)
        KidsLearnTogether.noteStarted(&starts, day: "2026-12-06")  // Sunday: last week (weeks start Monday)
        KidsLearnTogether.noteStarted(&starts, day: "2026-12-07")
        KidsLearnTogether.noteStarted(&starts, day: F.today)
        KidsLearnTogether.noteStarted(&starts, day: F.today)
        #expect(KidsLearnTogether.timesThisWeek(starts, today: F.now, calendar: cal) == 3)
        for _ in 0..<(KidsTuning.togetherStartsKept + 5) { KidsLearnTogether.noteStarted(&starts, day: F.today) }
        #expect(starts?.count == KidsTuning.togetherStartsKept)
    }

    // MARK: Persistence stays backward compatible

    @Test func olderSavedStateDecodesWithLearnTogetherOff() throws {
        var family = KidsFamilyState()
        try family.addProfile(F.profile(.middle))
        let data = try JSONEncoder().encode(family)
        let json = String(decoding: data, as: UTF8.self)
        #expect(!json.contains("heritageAtHome") && !json.contains("togetherStarts"),
                "unset, the new fields are not written: the file looks exactly like before")
        let decoded = try JSONDecoder().decode(KidsFamilyState.self, from: data)
        let r = try #require(decoded.records.first)
        #expect(!r.controls.speaksLanguageAtHome && r.togetherStarts == nil)
        #expect(KidsControls.defaults(for: .early).speaksLanguageAtHome == false, "off by default")

        // A save written before these fields existed (keys stripped by hand) still decodes.
        var obj = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        var recs = try #require(obj["records"] as? [[String: Any]])
        var controls = try #require(recs[0]["controls"] as? [String: Any])
        controls.removeValue(forKey: "heritageAtHome")
        recs[0]["controls"] = controls
        recs[0].removeValue(forKey: "togetherStarts")
        obj["records"] = recs
        let old = try JSONSerialization.data(withJSONObject: obj)
        #expect(try JSONDecoder().decode(KidsFamilyState.self, from: old) == decoded)
    }

    @Test func heritageAndStartsRoundTrip() throws {
        var family = KidsFamilyState()
        let id = F.profile(.early).id
        try family.addProfile(F.profile(.early))
        var c = family.record(for: id)!.controls
        c.heritageAtHome = true
        try family.setControls(c, for: id)
        try family.update(id) { KidsLearnTogether.noteStarted(&$0.togetherStarts, day: F.today) }
        let back = try JSONDecoder().decode(KidsFamilyState.self, from: JSONEncoder().encode(family))
        #expect(back.record(for: id)?.controls.speaksLanguageAtHome == true)
        #expect(back.record(for: id)?.togetherStarts == [F.today])
        #expect(c.clamped.heritageAtHome == true, "clamping keeps the setting")
    }

    // MARK: The shipped pack has the turn lines

    @Test(.enabled(if: !KidsShippedPackTests.packURLs().isEmpty, "no shipped pack found next to the sources"))
    func shippedPacksHaveTheTurnLines() throws {
        for url in KidsShippedPackTests.packURLs() {
            let pack = try KidsContentLoader.load(contentsOf: url)
            for player in [KidsPlayer.child, .grownUp] {
                let line = pack.foxLine(id: KidsTurns.lineId(for: player))
                #expect(line != nil && !(line?.text.isEmpty ?? true), "\(url.lastPathComponent) lacks \(player)")
            }
        }
    }
}
