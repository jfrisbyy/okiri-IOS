import Foundation
import Testing
@testable import Okiri

@MainActor
struct LearnerJourneyTests {
    private let firstDay = EngineFixtures.now
    private let grammar = "negation"
    private let recognition = "passe-simple"
    private let lemma = 4_242

    private var secondDay: Date { firstDay + EngineFixtures.day }
    private var later: Date { secondDay + 600 }

    private func store(_ scratch: ScratchDefaults) -> AppStore {
        let store = AppStore(persistence: scratch.defaults,
                             languageRegistry: [.french, .synthetic("es")], allowsSyntheticLanguages: true)
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .gmt
        store.calendar = calendar
        return store
    }

    private func seed(_ store: AppStore) throws {
        for id in [grammar, recognition] {
            let index = try #require(store.concepts.firstIndex { $0.id == id })
            store.concepts[index].alpha = 10
            store.concepts[index].observationCount = Tuning.masteryEarnMinObservations
        }
        #expect(store.concept(recognition)?.productive == false)
    }

    private func observe(_ label: String, concept: Concept) {
        let needs = MasteryRule.needs(concept).map(\.rawValue)
        print("Learner fixture \(label) estimate=\(concept.mastery) recognition=\(concept.proof.recognitionDays) recall=\(concept.proof.recallDays) production=\(concept.proof.productiveDays) needs=\(needs)")
    }

    @Test func assistedAndIndependentHistoriesStillDifferAfterRelaunch() throws {
        let assistedDefaults = ScratchDefaults()
        let independentDefaults = ScratchDefaults()
        let assisted = store(assistedDefaults)
        let independent = store(independentDefaults)
        for history in [assisted, independent] {
            try seed(history)
            let before = try #require(history.concept(grammar))
            observe("initial", concept: before)
            #expect(before.meetsEarnLine && !before.isProvisional && before.proof.isEmpty)
            history.recordWordTap(lemmaId: lemma, band: 2, now: firstDay)
            #expect(history.concept(grammar)?.proof.isEmpty == true)
            history.recordConceptCheck(conceptId: grammar, format: .multipleChoice, correct: true, now: firstDay)
            let recognized = try #require(history.concept(grammar))
            observe("after recognition", concept: recognized)
            #expect(recognized.proof.recognitionDays == [history.dayKey(firstDay)])
            #expect(MasteryRule.needs(recognized) == [.recall, .productive, .anotherDay])
        }

        // The learner repeats the exact fragment the journal just displayed.
        let bridge = ShownBridge(range: nil, span: "I do not understand", fragment: "je ne comprends pas",
                                 replaceBefore: 0, lemmaIds: [lemma], shownAt: 1)
        var echo = SpeakFixtures.spoken("w0 w1 w2 w3 je ne comprends pas", bridges: [bridge], id: "fixture-echo")
        echo.startedAt = secondDay
        let match = SpeakMatch(m: "fixture-echo-match", sentence: 0, conceptId: grammar,
                               form: "je ne comprends pas", range: SpeakWordRange(4, 7))
        let analysis = SpeakAnalysis(sessionId: echo.id, uses: [SpeakUse(m: match.m, verdict: .correct)])
        let echoOrigin = try #require(assisted.speakEvidenceOrigin(for: echo))
        let plan = assisted.recordSpeakSession(echo, origin: echoOrigin, analysis: analysis, matches: [match])
        #expect(plan.decisions.isEmpty)
        #expect(assisted.recordSpeakSession(echo, origin: echoOrigin, analysis: analysis, matches: [match]).decisions.isEmpty)

        let fixtureURL = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
            .appendingPathComponent("Resources/FoundationContent.json")
        let content = try FoundationContentLoader.file ?? FoundationContentLoader.load(from: fixtureURL)
        let gap = try #require(FoundationContentLoader.gaps(from: content, now: later).first { $0.contentItemId == "negation.1" })
        independent.gaps.removeAll { $0.id == gap.id }
        independent.gaps.append(gap)
        let verdict = AnswerGrader.grade(typed: "ne parle pas", against: gap, expected: "ne parle pas", kind: .fillBlank)
        #expect(verdict == .correct)
        independent.recordAnswer(gapId: gap.id, correct: verdict == .correct, format: .fillBlank,
                                 firstTry: true, isCheckIn: false, now: later)
        independent.recordConceptCheck(conceptId: recognition, format: .multipleChoice, correct: true, now: firstDay)
        let oneDay = try #require(independent.concept(recognition))
        observe("recognition-only day one", concept: oneDay)
        #expect(MasteryRule.needs(oneDay) == [.anotherDay])
        independent.recordConceptCheck(conceptId: recognition, format: .multipleChoice, correct: true, now: later)

        let assistedBeforeRelaunch = assisted.personalConceptHistory(conceptId: grammar, language: "fr", now: later)
        let independentBeforeRelaunch = independent.personalConceptHistory(conceptId: grammar, language: "fr", now: later)
        #expect(assistedBeforeRelaunch?.owedProof == [.recall, .productive, .anotherDay])
        #expect(independentBeforeRelaunch?.owedProof.isEmpty == true)
        #expect(independentBeforeRelaunch?.dueOpportunityAt != nil)

        assisted.save(pushToCloud: false)
        assisted.flush()
        independent.save(pushToCloud: false)
        independent.flush()

        let restoredA = store(assistedDefaults)
        let a = try #require(restoredA.concept(grammar))
        let restoredB = store(independentDefaults)
        let b = try #require(restoredB.concept(grammar))
        let recognised = try #require(restoredB.concept(recognition))
        observe("assisted after relaunch", concept: a)
        observe("independent after relaunch", concept: b)
        observe("recognition-only day two", concept: recognised)
        #expect(a.meetsEarnLine && a.masteryStatus == .learning)
        #expect(MasteryRule.needs(a) == [.recall, .productive, .anotherDay])
        #expect(b.meetsEarnLine && b.masteryStatus == .mastered && MasteryRule.needs(b).isEmpty)
        #expect(b.proof.recallDays == [restoredB.dayKey(later)])
        #expect(b.proof.productiveDays == [restoredB.dayKey(later)])
        #expect(recognised.isProvenMastered && recognised.proof.recognitionDays.count == 2)
        #expect(recognised.proof.recallDays.isEmpty && recognised.proof.productiveDays.isEmpty)
        let stillPracticing = try #require(restoredA.personalConceptHistory(conceptId: grammar, language: "fr", now: later))
        let readyForReview = try #require(restoredB.personalConceptHistory(conceptId: grammar, language: "fr", now: later))
        #expect(stillPracticing.owedProof == [.recall, .productive, .anotherDay])
        #expect(readyForReview.owedProof.isEmpty && readyForReview.dueOpportunityAt != nil)
        #expect(stillPracticing == assistedBeforeRelaunch)
        #expect(readyForReview.readiness == independentBeforeRelaunch?.readiness)
        let beforeDue = try #require(independentBeforeRelaunch?.dueOpportunityAt)
        let restoredDue = try #require(readyForReview.dueOpportunityAt)
        #expect(abs(restoredDue.timeIntervalSince(beforeDue)) <= 1)
    }

    @Test func replayUsesTheOriginWhileAnOldActivationStaysInvalid() throws {
        let scratch = ScratchDefaults()
        let french = store(scratch)
        try seed(french)
        french.recordWordTap(lemmaId: lemma, band: 2, now: firstDay)
        french.recordConceptCheck(conceptId: grammar, format: .multipleChoice, correct: true, now: firstDay)
        let activation = french.learnerActivation
        var session = SpeakFixtures.spoken("w0 w1 w2 w3 je ne comprends pas", id: "fixture-independent")
        session.startedAt = later
        let match = SpeakMatch(m: "fixture-independent-match", sentence: 0, conceptId: grammar,
                               form: "je ne comprends pas", range: SpeakWordRange(4, 7))
        let analysis = SpeakAnalysis(sessionId: session.id, uses: [SpeakUse(m: match.m, verdict: .correct)])
        let origin = try #require(french.speakEvidenceOrigin(for: session))
        let classOrigin = try #require(french.speakEvidenceOrigin(for: session, scope: .classroom("fixture-class")))
        let before = try #require(french.concept(grammar))
        let classResult = french.recordSpeakSession(session, origin: classOrigin, analysis: analysis, matches: [match])
        #expect(classResult.bookingStatus == .held)
        #expect(french.concept(grammar) == before)

        #expect(french.switchTargetLanguage(to: "es", now: later))
        #expect(!french.isCurrentActivation(activation))
        #expect(french.personalConceptHistory(conceptId: grammar, language: "es", now: later) == nil)
        #expect(french.vocabularyModel.trackedCount == 0 && !french.hasCompletedAssessment)
        french.concepts = [EngineFixtures.concept(grammar)]
        french.recordWordTap(lemmaId: lemma, band: 2, now: later)
        let spanishBefore = try #require(french.concept(grammar))
        let replayed = french.recordSpeakSession(session, origin: origin, analysis: analysis, matches: [match])
        #expect(replayed.bookingStatus == .booked && replayed.decisions.map(\.conceptId) == [grammar])
        #expect(french.concept(grammar) == spanishBefore)
        french.flush()

        let reopened = store(scratch)
        #expect(reopened.activeLanguageCode == "es")
        let afterRelaunch = reopened.recordSpeakSession(session, origin: origin, analysis: analysis, matches: [match])
        #expect(afterRelaunch.bookingStatus == .duplicate && afterRelaunch.decisions.isEmpty)
        #expect(reopened.concept(grammar)?.proof.isEmpty == true)
        let spanishSession = SpeakSession(id: session.id, language: "es", nativeLanguage: "en", level: session.level,
                                          mode: session.mode, activity: session.activity, route: session.route,
                                          startedAt: session.startedAt, words: session.words, sentences: session.sentences,
                                          audioSeconds: session.audioSeconds)
        let spanishOrigin = try #require(reopened.speakEvidenceOrigin(for: spanishSession))
        let bookedInSpanish = reopened.recordSpeakSession(spanishSession, origin: spanishOrigin, analysis: analysis, matches: [match])
        #expect(bookedInSpanish.bookingStatus == .booked)
        #expect(reopened.switchTargetLanguage(to: "fr", now: later))
        #expect(!reopened.isCurrentActivation(activation))
        let restored = try #require(reopened.concept(grammar))
        #expect(restored.proof.recognitionDays == [reopened.dayKey(firstDay)])
        #expect(restored.proof.productiveDays == [reopened.dayKey(later)])
        #expect(restored.observationCount == before.observationCount + Tuning.speakEvidenceWeight)
        let persisted = try #require(reopened.personalConceptHistory(conceptId: grammar, language: "fr", now: later))
        #expect(persisted.lastQualifyingSignalAt == later && persisted.owedProof == [.recall])
    }
}
