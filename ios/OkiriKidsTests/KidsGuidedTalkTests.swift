//
//  KidsGuidedTalkTests.swift
//  OkiriKidsTests
//
//  Guided talk (spec §3.1): a fixed, seeded script with no free text; the step word in every turn;
//  2 / 3 pictures by band; the pick steers the next question's distractors; only the check is
//  evidence (recognition by tap, recall by speech; a pick is never recorded); the composer puts it in
//  every band's adventure and takes it out when a parent turns guided talk off.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsGuidedTalkTests {
    private typealias F = KidsFixtures

    private func step(_ ids: [String]) -> AdventureStep {
        AdventureStep(id: "t", kind: .guidedTalk, wordIds: ids, rhymeId: nil, sentenceId: nil)
    }

    @Test func planIsFixedAndHasTheStepWordInEveryTurn() {
        let s = step([F.chat.id, F.rouge.id, F.w1.id, F.chien.id])
        let a = KidsGuidedTalk.plan(step: s, pack: F.pack, band: .middle, seed: 7)
        let b = KidsGuidedTalk.plan(step: s, pack: F.pack, band: .middle, seed: 7)
        #expect(a == b, "the same seed gives the same chat")
        #expect(a.turns.count == KidsTuning.guidedTalkTurns(.middle))
        for (i, t) in a.turns.enumerated() {
            #expect(t.options.count == KidsTuning.guidedTalkOptions(.middle))
            #expect(t.options.filter { $0.id == t.word.id }.count == 1)
            #expect(Set(t.options.map(\.id)).count == t.options.count)
            #expect(t.questionLineId == KidsTuning.guidedTalkQuestionLines[i])
            #expect(t.options.allSatisfy { $0.minBand <= .middle })
        }
        let early = KidsGuidedTalk.plan(step: s, pack: F.pack, band: .early, seed: 7)
        #expect(early.turns.count == 3 && early.turns.allSatisfy { $0.options.count == 2 })
        #expect(KidsGuidedTalk.plan(step: step([]), pack: F.pack, band: .older, seed: 1).turns.isEmpty)
    }

    @Test func thePickSteersTheNextQuestionButNeverTheWord() {
        let s = step([F.chat.id, F.rouge.id])
        let plan = KidsGuidedTalk.plan(step: s, pack: F.pack, band: .older, seed: 3)
        var state = KidsGuidedTalkState(plan: plan)
        let pool = F.pack.fitting(.older).words
        state.pick(F.chat.id)                   // an animal
        #expect(state.phase == .naming && state.picked?.id == F.chat.id)
        state.startCheck()
        state.advance(pool: pool, seed: 3)
        let next = state.turn!
        #expect(next.word.id == F.rouge.id, "the practised word is the plan's")
        #expect(next.options.count == 3)
        #expect(next.options.contains { $0.id == F.chien.id }, "steered towards animals: le chien joins")
        #expect(state.evidence.isEmpty, "a pick with no check records nothing")
    }

    @Test func onlyTheCheckIsEvidenceAndAPickIsNeverRecorded() {
        let plan = KidsGuidedTalk.plan(step: step([F.chat.id, F.rouge.id, F.w1.id]), pack: F.pack, band: .middle, seed: 1)
        var state = KidsGuidedTalkState(plan: plan)
        let pool = F.pack.fitting(.middle).words
        let other = plan.turns[0].options.first { $0.id != F.chat.id }!
        state.pick(other.id)                    // "wrong" picture: a perfectly good answer
        state.startCheck()
        let miss = state.tapInCheck(other.id, day: F.today)
        #expect(!miss, "the fox said le chat; this tap is a miss")
        let hit = state.tapInCheck(F.chat.id, day: F.today)
        #expect(hit)
        #expect(state.evidence == [KidsEvidence(wordId: F.chat.id, kind: .recognition, correct: false, day: F.today, activity: .guidedTalk)],
                "the first tap of the check is the evidence, once")
        state.advance(pool: pool, seed: 1)
        state.pick(F.rouge.id)
        state.startCheck()
        let close = state.heardInCheck(.close, misses: 0, day: F.today)
        #expect(!close)
        #expect(state.evidence.count == 1, "the first miss is forgiven")
        let said = state.heardInCheck(.match, misses: 1, day: F.today)
        #expect(said)
        #expect(state.evidence.last == KidsEvidence(wordId: F.rouge.id, kind: .recall, correct: true, day: F.today, activity: .guidedTalk))
        state.advance(pool: pool, seed: 1)
        state.pick(F.w1.id)
        state.startCheck()
        let first = state.heardInCheck(.noMatch, misses: 0, day: F.today)
        #expect(!first && state.evidence.count == 2)
        let second = state.heardInCheck(.noMatch, misses: 1, day: F.today)
        #expect(!second && state.evidence.count == 3, "the second miss is written down")
        state.advance(pool: pool, seed: 1)
        #expect(state.isDone && state.turn == nil)
        #expect(KidsTuning.evidenceKind(for: .guidedTalk) == .recognition && KidsActivityKind.guidedTalk.isProof)
    }

    @Test(arguments: KidsAgeBand.allCases)
    func composerIncludesGuidedTalkUnlessAParentTurnsItOff(band: KidsAgeBand) {
        let on = AdventureComposer.compose(pack: F.pack, profile: F.profile(band), evidence: [], controls: F.controls(band, mic: false), day: F.today)
        let talks = on.steps.filter { $0.kind == .guidedTalk }
        #expect(talks.count == 1)
        // A fresh child meets only the band's new-word cap today, so the talk has that many questions, at most the band's turns.
        #expect((1...KidsTuning.guidedTalkTurns(band)).contains(talks[0].wordIds.count))
        #expect(talks[0].wordIds.count == min(KidsTuning.guidedTalkTurns(band), KidsTuning.newWordsPerAdventure(band)))
        #expect(talks[0].wordIds.allSatisfy { F.pack.word(id: $0)!.minBand <= band })
        var off = F.controls(band, mic: false)
        off.guidedTalkAllowed = false
        let without = AdventureComposer.compose(pack: F.pack, profile: F.profile(band), evidence: [], controls: off, day: F.today)
        #expect(!without.steps.contains { $0.kind == .guidedTalk })
        #expect(without.steps.count == on.steps.count)
        #expect(without.steps.filter { $0.kind == KidsTuning.guidedTalkReplacement }.count
                == on.steps.filter { $0.kind == KidsTuning.guidedTalkReplacement }.count + 1, "its slot is memory match again")
    }

    @Test func shippedPacksHaveEveryTalkLine() throws {
        for url in KidsShippedPackTests.packURLs() {
            let pack = try KidsContentLoader.load(contentsOf: url)
            for id in KidsTuning.guidedTalkQuestionLines + ["intro.guidedTalk", "talk.chose", "talk.sayIt", "talk.tapIt", "talk.bye"] {
                #expect(pack.foxLine(id: id) != nil, "\(pack.language): \(id)")
            }
        }
    }
}
