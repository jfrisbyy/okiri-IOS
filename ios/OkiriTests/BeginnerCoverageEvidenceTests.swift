import Testing
@testable import Okiri

struct BeginnerCoverageEvidenceTests {
    private let snapshot = VocabularySnapshot(languageCode: "fr", day: 12, level: .A1,
        bandKnown: [0.8, 0.4], textBandKnown: [0.9, 0.5], trackedKnown: [17: 0.95],
        proven: [17], learningLemmaIds: [18])

    @Test func onlyTheFirstIndependentPairInOneBandCanMoveItsUntrackedCoverage() {
        var evidence = BeginnerCoverageEvidence()
        evidence.observe(.tap(lemmaId: 1, band: 1, day: 11))
        evidence.observe(.selfReport(lemmaId: 2, band: 1, knewIt: false, day: 11))
        evidence.observe(.graded(lemmaId: 3, band: 1, correct: false, kinds: [], day: 11))
        #expect(evidence.count == 0)
        let miss = LemmaEvidence.graded(lemmaId: 1, band: 1, correct: false, kinds: [.recall], day: 11)
        evidence.observe(miss)
        evidence.observe(miss)
        evidence.observe(.graded(lemmaId: 2, band: 2, correct: false, kinds: [.recognition], day: 11))
        #expect(evidence.support(for: 1, on: 11) == .insufficient(1))
        #expect(evidence.adjusted(snapshot) == snapshot)
        evidence.observe(.graded(lemmaId: 3, band: 1, correct: false, kinds: [.recognition], day: 12))
        #expect(evidence.support(for: 1, on: 11) == .insufficient(1))
        #expect(evidence.support(for: 1, on: 12) == .paired)
        let adjusted = evidence.adjusted(snapshot)
        #expect(abs(adjusted.textBandKnown[0] - 0.82) < 1e-10)
        #expect(adjusted.textBandKnown[1] == snapshot.textBandKnown[1])
        #expect(adjusted.bandKnown == snapshot.bandKnown)
        #expect(adjusted.trackedKnown == snapshot.trackedKnown)
        #expect(adjusted.proven == snapshot.proven)
        #expect(adjusted.learningLemmaIds == snapshot.learningLemmaIds)
        evidence.observe(.graded(lemmaId: 4, band: 1, correct: true, kinds: [.recall], day: 12))
        #expect(evidence.count == 3)
        #expect(evidence.adjusted(snapshot) == adjusted)
    }

    @Test func futureAndAllCorrectSamplesDoNotLowerTodaysEstimate() {
        var evidence = BeginnerCoverageEvidence()
        evidence.observe(.graded(lemmaId: 1, band: 1, correct: true, kinds: [.recall], day: 12))
        evidence.observe(.graded(lemmaId: 2, band: 1, correct: true, kinds: [.recall], day: 12))
        evidence.observe(.graded(lemmaId: 3, band: 2, correct: false, kinds: [.recall], day: 13))
        evidence.observe(.graded(lemmaId: 4, band: 2, correct: false, kinds: [.recall], day: 13))
        #expect(evidence.adjusted(snapshot) == snapshot)
    }
}
