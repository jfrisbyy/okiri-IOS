import Foundation
import Testing
@testable import Okiri

@MainActor
struct ScriptTeachingTests {
    private let dayZero = Date(timeIntervalSince1970: 1_800_000_000)
    private let day: TimeInterval = 86_400

    private func makeScope(_ targetCode: String, accountID: String = "script-teaching-test-account",
                       activationID: UUID = UUID(uuidString: "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa")!) -> ScriptTeachingScope {
        ScriptTeachingScope(accountID: accountID, targetCode: targetCode, activationID: activationID,
                            revision: ScriptTeachingFixture.revision)
    }

    private func makeEngine(_ targetCode: String, scope: ScriptTeachingScope? = nil) throws -> ScriptTeachingEngine {
        let selectedScope = scope ?? self.makeScope(targetCode)
        let pack = try #require(ScriptTeachingFixture.pack(for: targetCode))
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        return try #require(ScriptTeachingEngine(scope: selectedScope, pack: pack, allowsSynthetic: true, calendar: calendar))
    }

    private func koreanGate(in pack: ScriptTeachingPack) throws -> ScriptTeachingItem {
        try #require(pack.items.first { $0.kind == .gate })
    }

    private func gateResponse(_ item: ScriptTeachingItem, correctCount: Int) -> ScriptTeachingResponse {
        .gate(item.gateWords.enumerated().map { index, word in
            index < correctCount ? (word.answers.first ?? "") : "synthetic-miss-\(index)"
        })
    }

    private func submitGate(_ engine: ScriptTeachingEngine, scope: ScriptTeachingScope,
                            item: ScriptTeachingItem, correctCount: Int, startedAt: Date,
                            assisted: Bool = false, progress: inout ScriptTeachingProgress) throws -> ScriptTeachingResult {
        let attempt = try #require(engine.open(item, now: startedAt))
        return engine.submit(attempt, response: gateResponse(item, correctCount: correctCount),
                             currentScope: scope, assisted: assisted,
                             now: startedAt.addingTimeInterval(1), progress: &progress)
    }

    private func koreanProgress(scope: ScriptTeachingScope, gate: ScriptTeachingItem) -> ScriptTeachingProgress {
        var progress = ScriptTeachingProgress(scope: scope)
        progress.recordKnownWords(gate.gateWords.map(\.prompt))
        return progress
    }

    @Test func koreanEightOfTenIsANearMissAndDoesNotCombineWithOneNineDay() throws {
        let scope = makeScope("ko")
        let engine = try makeEngine("ko", scope: scope)
        let gate = try koreanGate(in: engine.pack)
        #expect(gate.gateWords.count == 10)
        var progress = koreanProgress(scope: scope, gate: gate)

        let nearMiss = try submitGate(engine, scope: scope, item: gate, correctCount: 8,
                                      startedAt: dayZero, progress: &progress)
        #expect(nearMiss.correctCount == 8)
        #expect(nearMiss.outcome == .incorrect)
        #expect(!engine.milestone(progress: progress))

        let firstPass = try submitGate(engine, scope: scope, item: gate, correctCount: 9,
                                       startedAt: dayZero.addingTimeInterval(day), progress: &progress)
        #expect(firstPass.correctCount == 9)
        #expect(firstPass.outcome == .produced)
        #expect(!engine.milestone(progress: progress), "the 8/10 day is not a qualifying day")

        _ = try submitGate(engine, scope: scope, item: gate, correctCount: 9,
                           startedAt: dayZero.addingTimeInterval(2 * day), progress: &progress)
        #expect(engine.milestone(progress: progress), "two independent 9/10 days complete the Korean reading gate")
    }

    @Test func koreanNeedsTwoDistinctDaysAndDuplicateAttemptsCannotAddProof() throws {
        let scope = makeScope("ko")
        let engine = try makeEngine("ko", scope: scope)
        let gate = try koreanGate(in: engine.pack)
        var progress = koreanProgress(scope: scope, gate: gate)

        let firstAttempt = try #require(engine.open(gate, now: dayZero))
        let response = gateResponse(gate, correctCount: 9)
        #expect(engine.submit(firstAttempt, response: response, currentScope: scope,
                              now: dayZero.addingTimeInterval(1), progress: &progress).outcome == .produced)
        #expect(engine.submit(firstAttempt, response: response, currentScope: scope,
                              now: dayZero.addingTimeInterval(2), progress: &progress).outcome == .stale)

        _ = try submitGate(engine, scope: scope, item: gate, correctCount: 9,
                           startedAt: dayZero.addingTimeInterval(3_600), progress: &progress)
        #expect(!engine.milestone(progress: progress), "repeating a passing check on the same UTC day is one day")

        _ = try submitGate(engine, scope: scope, item: gate, correctCount: 9,
                           startedAt: dayZero.addingTimeInterval(day), progress: &progress)
        #expect(engine.milestone(progress: progress))
    }

    @Test func aidedKoreanGatePassesDoNotCountAsIndependentProof() throws {
        let scope = makeScope("ko")
        let engine = try makeEngine("ko", scope: scope)
        let gate = try koreanGate(in: engine.pack)
        var progress = koreanProgress(scope: scope, gate: gate)

        for offset in 0..<2 {
            let aided = try submitGate(engine, scope: scope, item: gate, correctCount: 10,
                                       startedAt: dayZero.addingTimeInterval(Double(offset) * day),
                                       assisted: true, progress: &progress)
            #expect(aided.outcome == .aided)
            #expect(aided.masteryEvidence.isEmpty)
            #expect(!engine.milestone(progress: progress))
        }

        _ = try submitGate(engine, scope: scope, item: gate, correctCount: 9,
                           startedAt: dayZero.addingTimeInterval(2 * day), progress: &progress)
        #expect(!engine.milestone(progress: progress), "assisted days do not combine with an independent day")
        _ = try submitGate(engine, scope: scope, item: gate, correctCount: 9,
                           startedAt: dayZero.addingTimeInterval(3 * day), progress: &progress)
        #expect(engine.milestone(progress: progress))
    }

    @Test func elapsedTimeAndTheLearnersLocalDayAreEnforced() throws {
        let scope = makeScope("ko")
        let pack = try #require(ScriptTeachingFixture.pack(for: "ko"))
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = try #require(TimeZone(identifier: "America/New_York"))
        let engine = try #require(ScriptTeachingEngine(scope: scope, pack: pack, allowsSynthetic: true, calendar: calendar))
        let gate = try koreanGate(in: pack)
        let parser = ISO8601DateFormatter()
        let beforeUTC = try #require(parser.date(from: "2026-12-09T23:45:00Z"))
        let afterUTC = try #require(parser.date(from: "2026-12-10T00:15:00Z"))
        let tomorrowLocal = try #require(parser.date(from: "2026-12-10T05:15:00Z"))
        var progress = koreanProgress(scope: scope, gate: gate)

        _ = try submitGate(engine, scope: scope, item: gate, correctCount: 9, startedAt: beforeUTC, progress: &progress)
        _ = try submitGate(engine, scope: scope, item: gate, correctCount: 9, startedAt: afterUTC, progress: &progress)
        #expect(progress.gatePassDays.count == 1)
        let late = try #require(engine.open(gate, now: tomorrowLocal))
        let result = engine.submit(late, response: gateResponse(gate, correctCount: 10), currentScope: scope,
                                   now: tomorrowLocal.addingTimeInterval(41), progress: &progress)
        #expect(result.outcome == .incorrect)
        #expect(!engine.milestone(progress: progress))
        _ = try submitGate(engine, scope: scope, item: gate, correctCount: 9,
                           startedAt: tomorrowLocal.addingTimeInterval(45), progress: &progress)
        #expect(engine.milestone(progress: progress))
    }

    @Test func staleTargetAndActivationScopesCannotBookKoreanProof() throws {
        let scope = makeScope("ko")
        let engine = try makeEngine("ko", scope: scope)
        let gate = try koreanGate(in: engine.pack)
        var progress = koreanProgress(scope: scope, gate: gate)
        let attempt = try #require(engine.open(gate, now: dayZero))
        let wrongTarget = makeScope("ru")
        let stale = engine.submit(attempt, response: gateResponse(gate, correctCount: 10),
                                  currentScope: wrongTarget, now: dayZero.addingTimeInterval(1), progress: &progress)
        #expect(stale.outcome == .stale)
        #expect(!engine.milestone(progress: progress))

        let newActivation = makeScope("ko", activationID: UUID(uuidString: "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb")!)
        let secondStale = engine.submit(attempt, response: gateResponse(gate, correctCount: 10),
                                        currentScope: newActivation, now: dayZero.addingTimeInterval(2), progress: &progress)
        #expect(secondStale.outcome == .stale)
        let russianPack = try #require(ScriptTeachingFixture.pack(for: "ru"))
        let mismatchedEngine = ScriptTeachingEngine(scope: scope, pack: russianPack, allowsSynthetic: true)
        #expect(mismatchedEngine.map { _ in false } ?? true, "a Russian pack cannot open in Korean scope")
    }

    @Test func russianMilestoneUsesA1ScriptConceptMasteryInsteadOfTheKoreanGate() throws {
        let scope = makeScope("ru")
        let engine = try makeEngine("ru", scope: scope)
        let required = Set(engine.pack.concepts.filter {
            $0.isA1 && $0.id.hasPrefix("script-") && !$0.recognitionOnly
        }.map(\.id))
        #expect(!required.isEmpty)
        #expect(!required.contains("script-italic-and-handwritten-forms"), "recognition-only script practice is excluded")
        #expect(!required.contains("alphabet-and-spelling-aloud"), "non-script curriculum is not part of this milestone")
        let progress = ScriptTeachingProgress(scope: scope)

        #expect(!engine.milestone(progress: progress), "Russian requires its mastered A1 script-concept set")
        let oneUnmastered = try #require(required.first)
        #expect(!engine.milestone(progress: progress, masteredConceptIDs: required.subtracting([oneUnmastered])))
        #expect(engine.milestone(progress: progress, masteredConceptIDs: required))
        #expect(!engine.a1Complete(normalA1Complete: false, progress: progress, masteredConceptIDs: required))
        #expect(engine.a1Complete(normalA1Complete: true, progress: progress, masteredConceptIDs: required))
    }

    @Test func russianGradedAnswersProveScriptConceptsThroughTheOrdinaryMasteryRule() throws {
        let scope = makeScope("ru")
        let engine = try makeEngine("ru", scope: scope)
        let required = engine.pack.concepts.filter { $0.isA1 && $0.id.hasPrefix("script-") && !$0.recognitionOnly }
        let store = EngineFixtures.store()
        store.concepts = required.map {
            Concept(id: $0.id, name: $0.id, category: .grammar, cefrLevel: .A1, prerequisites: [], description: "Synthetic")
        }
        var progress = ScriptTeachingProgress(scope: scope)
        progress.recordEncounteredWords(ScriptTeachingFixture.encounteredWords(for: "ru"))
        let items = engine.pack.items.filter { $0.kind.isRecognition || $0.kind == .typed }

        // The rule's earn line asks for `Tuning.masteryEarnMinObservations` of answered weight, and
        // the Russian pack has concepts with a single graded item: one sitting a day for that many days.
        for offset in 0..<Int(Tuning.masteryEarnMinObservations) {
            let time = dayZero.addingTimeInterval(Double(offset) * day)
            for item in items {
                let attempt = try #require(engine.open(item, now: time))
                let answer = try #require(item.answers.first)
                let response: ScriptTeachingResponse = item.kind == .typed ? .typed(answer) : .choice(answer)
                let result = engine.submit(attempt, response: response, currentScope: scope,
                                           now: time.addingTimeInterval(1), progress: &progress)
                #expect(result.outcome == (item.kind == .typed ? .produced : .recognized))
                store.recordConceptAnswer(conceptId: result.conceptID, correct: true, evidence: result.masteryEvidence,
                                          now: time)
            }
            if offset == 0 {
                #expect(!engine.milestone(progress: progress, masteredConceptIDs: store.provenConceptIds))
            }
        }

        #expect(store.provenConceptIds == Set(required.map(\.id)))
        #expect(engine.milestone(progress: progress, masteredConceptIDs: store.provenConceptIds))
    }

    @Test func progressSurvivesRelaunchAndRemainsTargetScoped() throws {
        let defaults = ScratchDefaults()
        let koScope = makeScope("ko", accountID: "dual-role-test-account")
        let koEngine = try makeEngine("ko", scope: koScope)
        let gate = try koreanGate(in: koEngine.pack)
        var progress = koreanProgress(scope: koScope, gate: gate)
        _ = try submitGate(koEngine, scope: koScope, item: gate, correctCount: 9,
                           startedAt: dayZero, progress: &progress)
        _ = try submitGate(koEngine, scope: koScope, item: gate, correctCount: 9,
                           startedAt: dayZero.addingTimeInterval(day), progress: &progress)
        #expect(koEngine.milestone(progress: progress))

        let writer = ScriptTeachingProgressStore(defaults: defaults.defaults)
        #expect(writer.save(progress, scope: koScope))
        let relaunched = ScriptTeachingProgressStore(defaults: defaults.defaults)
        let loadedKorean = relaunched.load(scope: koScope)
        #expect(loadedKorean == progress)
        #expect(koEngine.milestone(progress: loadedKorean), "both qualifying UTC days survive a store relaunch")

        let ruScope = makeScope("ru", accountID: koScope.accountID)
        let ruEngine = try makeEngine("ru", scope: ruScope)
        let switched = relaunched.load(scope: ruScope)
        #expect(switched.scopeKey == ruScope.progressKey)
        #expect(!ruEngine.milestone(progress: switched), "Korean progress does not satisfy Russian script mastery")
        #expect(relaunched.load(scope: koScope) == progress, "switching targets preserves the Korean ledger")

        let otherAccountScope = makeScope("ko", accountID: "another-account")
        let otherAccountEngine = try makeEngine("ko", scope: otherAccountScope)
        #expect(!otherAccountEngine.milestone(progress: relaunched.load(scope: otherAccountScope)),
                "the same target has a separate progress key for another account")
    }

    @Test func readingAidIsBoundToItsExactCueAndConcept() throws {
        let fixture = try #require(ScriptTeachingFixture.cue(for: "ko"))
        #expect(fixture.aid.matches(fixture.cue, conceptId: fixture.conceptID))
        #expect(!fixture.aid.matches(fixture.cue, conceptId: "script-keyboard-input"))
        let changed = SourceTextCue(reference: fixture.cue.reference, text: fixture.cue.text + " ")
        #expect(!fixture.aid.matches(changed, conceptId: fixture.conceptID))
    }
}
