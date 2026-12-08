//
//  VocabularyModelTests.swift
//  OkiriTests
//
//  FE-6: the on-device vocabulary model. The level prior; the word-level proof
//  rule (graded only, two days, recognition and recall, regressing on misses);
//  taps and self-reports as ranking evidence that never proves and never moves a
//  band; the size estimate converging on a simulated learner; the vocabulary gate
//  that never opens on ungraded evidence; the learning lemma ids (the only ids a
//  feed request carries); the store's persistence; and (wave 2) the model's sync
//  with the learner's account: round trip, per-lemma merge, old rows. Every
//  language-keyed test runs under French and the synthetic language "xx".
//
//  Lemma ids here are synthetic numbers (in the simulated learners, the rank
//  itself stands in for the server's opaque id). No target-language text.
//

import Foundation
import Testing
@testable import Okiri

/// A simulated learner's true vocabulary: P(known | rank) logistic in log-rank.
struct SimVocabularyTruth {
    let known: [Bool]   // index = rank (0 unused)

    init(size: Int, midpoint: Double, slope: Double = 2.5, rng: inout SeededGenerator) {
        var k = [Bool](repeating: false, count: size + 1)
        for rank in 1...size {
            let p = 1 / (1 + exp(-slope * (log(midpoint) - log(Double(rank)))))
            k[rank] = rng.uniform() < p
        }
        known = k
    }

    func knownCount(upTo rank: Int) -> Int { known[1...min(rank, known.count - 1)].filter { $0 }.count }
}

@MainActor
struct VocabularyModelTests {
    private let now = EngineFixtures.now

    // MARK: - The prior

    @Test(arguments: TargetLanguageConfig.testRuns)
    func thePriorFallsWithRarityAndRisesWithLevel(_ language: TargetLanguageConfig) {
        let dayOne = VocabularyPrior.make(config: language, level: nil)
        #expect(dayOne.bandCount == language.bandEdges.count + 1, "every closed band plus the open one")
        for prior in [dayOne] + [CEFRLevel.A1, .A2, .B1, .B2].map({ VocabularyPrior.make(config: language, level: $0) }) {
            #expect(zip(prior.bandProbabilities, prior.bandProbabilities.dropFirst()).allSatisfy { $0 >= $1 }, "rarer bands are less known")
            #expect(prior.bandProbabilities.allSatisfy { $0 > 0 && $0 < 1 })
        }
        let a1 = VocabularyPrior.make(config: language, level: .A1)
        let b1 = VocabularyPrior.make(config: language, level: .B1)
        #expect(zip(dayOne.bandProbabilities, a1.bandProbabilities).allSatisfy { $0 < $1 }, "day one knows less than A1")
        #expect(zip(a1.bandProbabilities, b1.bandProbabilities).allSatisfy { $0 < $1 }, "A1 knows less than B1")
        // A level the config has no target for falls back to the nearest lower one.
        #expect(VocabularyPrior.target(config: language, level: .C2) >= VocabularyPrior.target(config: language, level: .B1))
        #expect(VocabularyPrior.bandSizes(language.bandEdges).reduce(0, +) == language.bandEdges.last)
    }

    // MARK: - Proof: graded only

    @Test func aWordIsProvenByGradedRecognitionAndRecallOnTwoDays() {
        var model = VocabularyModel()
        model.record(.graded(lemmaId: 7, band: 1, correct: true, kinds: [.recognition], day: 100))
        model.record(.graded(lemmaId: 7, band: 1, correct: true, kinds: [.recall], day: 100))
        #expect(!model.isProven(7), "one day is not enough")
        model.record(.graded(lemmaId: 7, band: 1, correct: true, kinds: [.recognition], day: 101))
        #expect(model.isProven(7), "recognition and recall, on two distinct days")
        #expect(model.record(for: 7)?.provenDay == 101)

        // Recognition alone, on many days, never proves.
        var picky = VocabularyModel()
        for day in 0..<5 { picky.record(.graded(lemmaId: 9, band: 2, correct: true, kinds: [.recognition], day: day)) }
        #expect(!picky.isProven(9))
        // A typed answer (recall + productive) counts as recall.
        picky.record(.graded(lemmaId: 9, band: 2, correct: true, kinds: [.recall, .productive], day: 6))
        #expect(picky.isProven(9))
    }

    @Test func proofRegressesAfterMissesAndMustBeEarnedAgain() {
        var model = VocabularyModel()
        for day in [1, 2] {
            model.record(.graded(lemmaId: 3, band: 1, correct: true, kinds: [.recognition], day: day))
            model.record(.graded(lemmaId: 3, band: 1, correct: true, kinds: [.recall], day: day))
        }
        #expect(model.isProven(3))
        model.record(.graded(lemmaId: 3, band: 1, correct: false, kinds: [.recall], day: 10))
        #expect(model.isProven(3), "one slip keeps the proof")
        model.record(.graded(lemmaId: 3, band: 1, correct: false, kinds: [.recall], day: 11))
        #expect(!model.isProven(3), "\(Tuning.vocabUnproveMisses) misses in a row take it back")
        model.record(.graded(lemmaId: 3, band: 1, correct: true, kinds: [.recognition, .recall], day: 12))
        #expect(!model.isProven(3), "the old days do not count again: a fresh proof needs two new days")
        model.record(.graded(lemmaId: 3, band: 1, correct: true, kinds: [.recognition, .recall], day: 13))
        #expect(model.isProven(3))
    }

    @Test func tapsSelfReportsAndPracticeNeverProveAndNeverMoveABand() {
        let prior = VocabularyPrior.make(config: .french, level: .A2)
        var model = VocabularyModel()
        for day in 0..<30 {
            model.record(.selfReport(lemmaId: 5, band: 2, knewIt: true, day: day))
            model.record(.tap(lemmaId: 6, band: 2, day: day))
            // Say it / free conversation: a graded source that shows no answer kind is practice.
            model.record(.graded(lemmaId: 8, band: 2, correct: true, kinds: [], day: day))
        }
        #expect(!model.isProven(5) && !model.isProven(6) && !model.isProven(8))
        #expect(model.record(for: 8) == nil, "practice books nothing")
        let bands = model.bands(prior: prior)
        #expect(bands.graded.allSatisfy { $0 == 0 }, "no graded samples")
        #expect(zip(bands.typeKnown, prior.bandProbabilities).allSatisfy { abs($0 - $1) < 1e-12 }, "bands stay at the prior")
        #expect(bands.midpointRank == prior.midpointRank)
        // But they do move the lemma itself, for ranking.
        #expect(model.knownProbability(6, band: 2, bands: bands, day: 30) < bands.text(band: 2) / 2, "taps say unknown")
        #expect(model.knownProbability(5, band: 2, bands: bands, day: 30) > bands.text(band: 2), "a self-report says known")
    }

    @Test func notTappingIsNeverEvidence() {
        // The model has no API for "watched past this word": an item shown without a
        // tap leaves the model untouched, so its words stay at the band prior.
        let model = VocabularyModel()
        let snapshot = model.snapshot(config: .french, level: .A2, day: 10)
        #expect(snapshot.trackedKnown.isEmpty)
        #expect(snapshot.knownProbability(lemmaId: 42, band: 3) == snapshot.textBandKnown[2])
    }

    @Test func aCorrectRecognitionIsGuessCorrected() {
        #expect(VocabularyModel.guessCorrected(0.5) < 1)
        #expect(VocabularyModel.guessCorrected(0.5) > 0.5)
        #expect(abs(VocabularyModel.guessCorrected(1) - 1) < 1e-12)
        #expect(VocabularyModel.guessCorrected(0) == 0)
    }

    @Test func oldEvidenceFadesBackToTheBand() {
        var model = VocabularyModel()
        model.record(.tap(lemmaId: 11, band: 1, day: 0))
        let bands = model.bands(prior: VocabularyPrior.make(config: .french, level: .B1))
        let fresh = model.knownProbability(11, band: 1, bands: bands, day: 0)
        let later = model.knownProbability(11, band: 1, bands: bands, day: 365)
        #expect(fresh < later && later < bands.text(band: 1) && bands.text(band: 1) - later < 0.05)
    }

    // MARK: - Learning lemmas (the only ids that leave the device)

    @Test func learningLemmasAreRecentUnprovenWordsAtMostTwenty() {
        let prior = VocabularyPrior.make(config: .french, level: .A2)
        var model = VocabularyModel()
        for id in 1...30 { model.record(.tap(lemmaId: id, band: 3, day: 100 + id % 5)) }
        model.record(.tap(lemmaId: 99, band: 3, day: 100 - Tuning.vocabLearningWindowDays - 10))
        for day in [100, 101] { model.record(.graded(lemmaId: 1, band: 3, correct: true, kinds: [.recognition, .recall], day: day)) }
        let ids = model.learningLemmaIds(day: 105, prior: prior)
        #expect(ids.count == FeedContract.maxLearningLemmas)
        #expect(!ids.contains(1), "proven is not being learned")
        #expect(!ids.contains(99), "stale evidence is not being learned")
        let days = ids.compactMap { model.record(for: $0)?.lastEvidenceDay }
        #expect(zip(days, days.dropFirst()).allSatisfy { $0 >= $1 }, "newest evidence first")
        #expect(model.learningLemmaIds(day: 105, prior: prior, limit: 500).count <= FeedContract.maxLearningLemmas)
    }

    // MARK: - The estimate

    /// Graded probes over every closed band, answered from a simulated truth.
    static func probe(_ truth: SimVocabularyTruth, language: TargetLanguageConfig, perBand: Int,
                      recognitionShare: Double = 0, rng: inout SeededGenerator) -> VocabularyModel {
        var model = VocabularyModel()
        var low = 0
        for (i, edge) in language.bandEdges.enumerated() {
            var picked = Set<Int>()
            while picked.count < min(perBand, edge - low) {
                picked.insert(low + 1 + Int(rng.next() % UInt64(edge - low)))
            }
            for rank in picked.sorted() {
                let byRecognition = rng.uniform() < recognitionShare
                let knows = truth.known[rank]
                let correct = byRecognition ? (knows || rng.uniform() < Tuning.vocabRecognitionGuessRate) : knows
                model.record(.graded(lemmaId: rank, band: i + 1, correct: correct,
                                     kinds: byRecognition ? [.recognition] : [.recall], day: 1))
            }
            low = edge
        }
        return model
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theEstimateConvergesOnASimulatedLearner(_ language: TargetLanguageConfig) {
        let level = CEFRLevel.A2
        let prior = VocabularyPrior.make(config: language, level: level)
        let target = VocabularyPrior.target(config: language, level: level)
        let size = language.bandEdges.last ?? 12_000
        var within = 0, covered = 0, seeds = 0
        var errorsFew: [Double] = [], errorsMany: [Double] = []
        for seed in UInt64(1)...40 {
            var rng = SeededGenerator(seed: seed &* 977)
            // True midpoints spread around the prior's (a learner the level only roughly describes).
            let midpoint = prior.midpointRank * rng.uniform(in: 0.4...2.0)
            let truth = SimVocabularyTruth(size: size, midpoint: midpoint, rng: &rng)
            let trueKnown = Double(truth.knownCount(upTo: target))
            let many = Self.probe(truth, language: language, perBand: 30, recognitionShare: 0.3, rng: &rng).estimate(prior: prior)
            let few = Self.probe(truth, language: language, perBand: 4, recognitionShare: 0.3, rng: &rng).estimate(prior: prior)
            let interval = many.knownWithin(rankLimit: target)
            seeds += 1
            if abs(interval.estimate - trueKnown) <= Tuning.vocabEstimateMaxIntervalShare * Double(target) { within += 1 }
            if interval.low <= trueKnown && trueKnown <= interval.high { covered += 1 }
            errorsMany.append(abs(interval.estimate - trueKnown))
            errorsFew.append(abs(few.knownWithin(rankLimit: target).estimate - trueKnown))
        }
        let withinShare = Double(within) / Double(seeds)
        let coveredShare = Double(covered) / Double(seeds)
        print("FE-6 estimate (\(language.code)): point within \(Tuning.vocabEstimateMaxIntervalShare) × target in \(within)/\(seeds) seeds; 80% interval covers truth in \(covered)/\(seeds); mean error \(errorsFew.reduce(0, +) / Double(seeds)) → \(errorsMany.reduce(0, +) / Double(seeds)) lemmas")
        #expect(withinShare >= 0.9, "the estimate converges within the defensible width in 90% of seeds")
        #expect(coveredShare >= 0.7, "the nominal 80% interval covers the truth in most seeds")
        #expect(errorsMany.reduce(0, +) < errorsFew.reduce(0, +), "more graded answers, less error")
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theGateNeverOpensOnUngradedEvidence(_ language: TargetLanguageConfig) {
        let prior = VocabularyPrior.make(config: language, level: .A1)
        var model = VocabularyModel()
        // Thousands of taps and "Knew it" swipes across every band: still not measured.
        for id in 1...3_000 {
            let band = 1 + id % language.bandEdges.count
            model.record(.selfReport(lemmaId: id, band: band, knewIt: true, day: id % 30))
            if id % 3 == 0 { model.record(.tap(lemmaId: id + 10_000, band: band, day: id % 30)) }
        }
        #expect(model.levelGate(level: .A1, config: language, prior: prior) == .notMeasured)
        #expect(!model.estimate(prior: prior).isShowable(target: VocabularyPrior.target(config: language, level: .A1)))
        #expect(model.provenLemmaIds.isEmpty)

        // A learner who knows the first bands, shown by graded answers: measured, and passed.
        var rng = SeededGenerator(seed: 5)
        let truth = SimVocabularyTruth(size: language.bandEdges.last ?? 12_000, midpoint: 20_000, slope: 6, rng: &rng)
        let graded = Self.probe(truth, language: language, perBand: 60, rng: &rng)
        let gate = graded.levelGate(level: .A1, config: language, prior: prior)
        #expect(gate.isMeasured && gate.isPassed, "\(gate)")
        // The same graded record at a far lower true vocabulary does not pass.
        let weak = SimVocabularyTruth(size: language.bandEdges.last ?? 12_000, midpoint: 30, rng: &rng)
        let weakGate = Self.probe(weak, language: language, perBand: 60, rng: &rng).levelGate(level: .A1, config: language, prior: prior)
        #expect(weakGate.isMeasured && !weakGate.isPassed, "\(weakGate)")
    }

    // MARK: - Wins (only proven activity)

    @Test func winsCountOnlyWordsProvenInGradedPractice() {
        var model = VocabularyModel()
        for (id, start) in [(1, 10), (2, 20), (3, 21)] {
            for day in [start, start + 1] { model.record(.graded(lemmaId: id, band: 1, correct: true, kinds: [.recognition, .recall], day: day)) }
        }
        for id in 100..<140 { model.record(.selfReport(lemmaId: id, band: 1, knewIt: true, day: 22)) }
        let wins = model.wins(sinceDay: 18)
        #expect(wins.provenWords == 2 && wins.provenWordsTotal == 3, "self-reports and estimates never count as wins")
    }

    // MARK: - Persistence shapes

    @Test func theModelRoundTripsAndToleratesMissingFields() throws {
        var model = VocabularyModel()
        model.record(.graded(lemmaId: 1, band: 2, correct: true, kinds: [.recognition], day: 3))
        model.record(.tap(lemmaId: 2, band: 5, day: 4))
        let keyed = LanguageKeyed(values: ["fr": model, "xx": VocabularyModel()])
        let data = try JSONEncoder().encode(keyed)
        #expect(try JSONDecoder().decode(LanguageKeyed<VocabularyModel>.self, from: data) == keyed)
        let sparse = try JSONDecoder().decode(VocabularyModel.self, from: Data(#"{"l":{"7":{"b":3}}}"#.utf8))
        #expect(sparse.record(for: 7)?.band == 3 && sparse.record(for: 7)?.isProven == false)
        // Bands outside 1…8 are clamped.
        var clamped = VocabularyModel()
        clamped.record(.tap(lemmaId: 1, band: 42, day: 0))
        #expect(clamped.record(for: 1)?.band == FeedContract.lexBands.upperBound)
    }

    @Test func gapItemsCarryALemmaToleratingOldSaves() throws {
        var gap = EngineFixtures.gap("g1", concept: nil)
        #expect(gap.lemmaId == nil && gap.frequencyBand == nil)
        gap.lemmaId = 512
        gap.frequencyBand = 2
        let data = try JSONEncoder().encode(gap)
        let back = try JSONDecoder().decode(GapItem.self, from: data)
        #expect(back.lemmaId == 512 && back.frequencyBand == 2)
        // An old save without the fields, or with a wrong type, still decodes.
        var json = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        json["lemmaId"] = "not a number"
        json["frequencyBand"] = nil
        let old = try JSONDecoder().decode(GapItem.self, from: try JSONSerialization.data(withJSONObject: json))
        #expect(old.lemmaId == nil && old.frequencyBand == nil)
    }

    @Test func foundationLemmaBandsAreToleratedAndLanguageChecked() {
        let json = #"{"version":1,"language":"fr","lexiconVersion":1,"items":{"a.1":{"lemmaId":12,"band":1},"a.2":{"lemmaId":13,"band":99}}}"#
        let bands = FoundationLemmaBands.decode(Data(json.utf8))
        #expect(bands?.entry(contentItemId: "a.1") == .init(lemmaId: 12, band: 1))
        #expect(bands?.entry(contentItemId: "a.2") == nil, "an out-of-range band is dropped")
        #expect(FoundationLemmaBands.decode(Data("[]".utf8)) == nil)
        // No file in the tree yet (no lexicon loaded): every reader gets the empty map.
        #expect(FoundationLemmaBands.bundled(languageCode: "xx").items.isEmpty)
    }

    // MARK: - The store: device-only, keyed by language, fed by graded answers

    private func storeWithWordGaps() -> AppStore {
        var typed = EngineFixtures.gap("w1", concept: nil, category: .vocabulary)
        typed.lemmaId = 21
        typed.frequencyBand = 1
        var swiped = EngineFixtures.gap("w2", concept: nil, category: .vocabulary)
        swiped.lemmaId = 22
        swiped.frequencyBand = 2
        let plain = EngineFixtures.gap("w3", concept: nil, category: .vocabulary)
        return EngineFixtures.store(concepts: [], gaps: [typed, swiped, plain])
    }

    @Test func gradedAnswersOnStampedGapsAreWordEvidence() {
        let store = storeWithWordGaps()
        store.recordAnswer(gapId: "w1", correct: true, format: .multipleChoice, firstTry: true, now: now)
        store.recordAnswer(gapId: "w1", correct: true, format: .fillBlank, firstTry: true, now: now.addingTimeInterval(EngineFixtures.day))
        #expect(store.vocabularyModel.isProven(21), "recognition then recall on two days")
        store.recordSwipeReview(gapId: "w2", verdict: .knewIt, now: now)
        #expect(store.vocabularyModel.record(for: 22) != nil && !store.vocabularyModel.isProven(22), "a swipe is a self-report")
        store.recordAnswer(gapId: "w3", correct: true, format: .fillBlank, firstTry: true, now: now)
        #expect(store.vocabularyModel.trackedCount == 2, "a gap with no lemma is not word evidence")
        store.recordAnswer(gapId: "w2", correct: true, format: .speaking, firstTry: true, now: now)
        #expect(store.vocabularyModel.record(for: 22)?.lastGradedCorrect == nil, "speaking is practice, not graded word evidence")
        #expect(store.vocabularyWins(now: now.addingTimeInterval(EngineFixtures.day)).provenWords == 1)
        #expect(store.stampLemma(gapId: "w3", lemmaId: 23, band: 4))
        #expect(!store.stampLemma(gapId: "w3", lemmaId: 23, band: 0), "bands are 1…8")
        #expect(store.gaps.first { $0.id == "w3" }?.lemmaId == 23)
    }

    // MARK: Account sync (wave 2, owner, 8 December 2026)

    @Test func theModelTravelsInTheAccountSnapshotAndRoundTrips() throws {
        let device = storeWithWordGaps()
        for id in 1...50 { device.recordWordTap(lemmaId: id, band: 3, now: now) }
        device.recordVocabularyAnswer(lemmaId: 700, band: 1, correct: true, format: .multipleChoice, now: now)
        device.recordVocabularyAnswer(lemmaId: 700, band: 1, correct: true, format: .fillBlank,
                                      now: now.addingTimeInterval(EngineFixtures.day))
        #expect(device.vocabularyModel.isProven(700))
        let snapshot = device.makeSnapshot()
        let carried = try #require(snapshot.vocabulary?[device.currentTargetLanguage.code])
        #expect(carried.trackedCount == 51)
        #expect(carried.isProven(700))
        #expect(!snapshot.holdsNoLearnerActivity, "known words are learner activity")

        // Through JSON, as the account row stores it.
        let decoded = try JSONDecoder().decode(ProgressSnapshot.self, from: JSONEncoder().encode(snapshot))
        let restored = EngineFixtures.store()
        restored.apply(snapshot: decoded)
        #expect(restored.vocabularyModel == device.vocabularyModel.compactedForAccount())
        #expect(restored.vocabularyModel.isProven(700))
        #expect(restored.learningLemmaIds(now: now) == device.learningLemmaIds(now: now),
                "the restored model picks the same learning words")
        // Feed requests still carry only the small learning set, never the known words.
        #expect(restored.learningLemmaIds(now: now).count <= FeedContract.maxLearningLemmas)
        #expect(!restored.learningLemmaIds(now: now).contains(700), "a proven word is not a learning word")
    }

    @Test func aVocabularyChangeMovesTheSyncClock() throws {
        let store = storeWithWordGaps()
        store.recordAnswer(gapId: "w3", correct: true, format: .fillBlank, firstTry: true, now: now)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        let before = try encoder.encode(store.makeSnapshot())
        store.recordWordTap(lemmaId: 9, band: 2, now: now)
        let after = try encoder.encode(store.makeSnapshot())
        #expect(before != after, "the account copy follows the model")
        #expect(store.makeSnapshot().vocabulary?[store.currentTargetLanguage.code]?.record(for: 9) != nil)
    }

    @Test func twoDevicesMergePerLemmaByObservationTime() {
        let day = EngineFixtures.day
        let phone = storeWithWordGaps()
        let tablet = storeWithWordGaps()
        // Lemma 1: only the phone. Lemma 2: both, the tablet later. Lemma 3: only the tablet.
        // Lemma 4: both, the phone later.
        phone.recordWordTap(lemmaId: 1, band: 2, now: now)
        phone.recordWordTap(lemmaId: 2, band: 2, now: now)
        tablet.recordVocabularyAnswer(lemmaId: 2, band: 2, correct: true, format: .multipleChoice, now: now.addingTimeInterval(day))
        tablet.recordWordTap(lemmaId: 3, band: 4, now: now)
        tablet.recordWordTap(lemmaId: 4, band: 5, now: now)
        phone.recordVocabularyAnswer(lemmaId: 4, band: 5, correct: true, format: .fillBlank, now: now.addingTimeInterval(2 * day))

        let tabletRow = tablet.makeSnapshot()
        phone.apply(snapshot: tabletRow)
        let merged = phone.vocabularyModel
        #expect(merged.trackedCount == 4, "no device's words are lost")
        #expect(merged.record(for: 1)?.lastGradedCorrect == nil, "the phone's own lemma stays")
        #expect(merged.record(for: 2)?.lastGradedCorrect == true, "the tablet's later answer wins lemma 2")
        #expect(merged.record(for: 3)?.band == 4, "the tablet's lemma arrives")
        #expect(merged.record(for: 4)?.lastGradedCorrect == true, "the phone's later answer keeps lemma 4")

        // And the other way round: the merge is per lemma, whichever device applies.
        let phoneRow = phone.makeSnapshot()
        tablet.apply(snapshot: phoneRow)
        #expect(tablet.vocabularyModel == merged, "both devices now hold the same words")
    }

    @Test func aSnapshotWithoutTheModelStillDecodesAndKeepsTheDevicesWords() throws {
        let store = storeWithWordGaps()
        store.recordWordTap(lemmaId: 5, band: 2, now: now)
        // A row written before the model synced: no "vocabulary" key at all.
        let row = store.makeSnapshot()
        var json = try #require(try JSONSerialization.jsonObject(with: JSONEncoder().encode(row)) as? [String: Any])
        json["vocabulary"] = nil
        let old = try JSONDecoder().decode(ProgressSnapshot.self, from: JSONSerialization.data(withJSONObject: json))
        #expect(old.vocabulary == nil)
        store.apply(snapshot: old)
        #expect(store.vocabularyModel.record(for: 5) != nil, "an old row never wipes the device's model")
        // A row with no tracked words carries no model at all (compact, and as before).
        #expect(EngineFixtures.store().makeSnapshot().vocabulary == nil)
    }

    @Test func theAccountCopyIsCompact() {
        var model = VocabularyModel()
        for id in 1...10 {
            for d in 0..<6 { model.record(.tap(lemmaId: id, band: 3, day: 100 + id + d)) }
        }
        model.record(.graded(lemmaId: 1, band: 3, correct: true, kinds: [.recognition], day: 200))
        model.record(.graded(lemmaId: 1, band: 3, correct: true, kinds: [.recall], day: 201))
        #expect(model.isProven(1))
        let compact = model.compactedForAccount(lemmaCap: 4, observationsKept: 2)
        #expect(compact.trackedCount == 4)
        #expect(compact.isProven(1), "proven words are kept first")
        #expect(compact.record(for: 10) != nil && compact.record(for: 9) != nil && compact.record(for: 8) != nil,
                "then the most recently observed")
        #expect(compact.record(for: 10)?.observations.count == 2)
        #expect(compact.record(for: 10)?.observations.last == model.record(for: 10)?.observations.last, "the newest observations stay")
        #expect(Tuning.vocabSnapshotLemmaCap <= Tuning.vocabTrackedLemmaCap)
        #expect(Tuning.vocabSnapshotObservationsKept <= Tuning.vocabObservationsKept)
    }

    @Test func theModelPersistsLocallyAndAResetClearsIt() {
        let scratch = ScratchDefaults()
        let first = AppStore(persistence: scratch.defaults)
        first.recordWordTap(lemmaId: 77, band: 2, now: now)
        first.recordVocabularyAnswer(lemmaId: 78, band: 1, correct: true, format: .multipleChoice, now: now)
        first.flush()
        let reloaded = AppStore(persistence: scratch.defaults)
        #expect(reloaded.vocabularyModel.record(for: 77) != nil && reloaded.vocabularyModel.record(for: 78) != nil)
        #expect(reloaded.vocabularyModels.languageCodes == [TargetLanguageConfig.french.code], "keyed by target language")
        reloaded.clearForSignOut()
        #expect(reloaded.vocabularyModel.trackedCount == 0)
        #expect(AppStore(persistence: scratch.defaults).vocabularyModel.trackedCount == 0, "the cleared model was written")
    }

    @Test func theStoreSnapshotUsesTheLevelPrior() {
        let store = EngineFixtures.store()
        let dayOne = store.vocabularySnapshot(now: now)
        #expect(dayOne.level == nil, "no placement yet: the beginner prior")
        #expect(dayOne.languageCode == store.currentTargetLanguage.code)
        let context = store.comprehensionContext()
        #expect(context.support == .dual && context.tolerance == 0)
        #expect(store.comprehensionContext(tolerance: 1).tolerance == Tuning.feedDifficultyToleranceMax, "τ is clamped")
        #expect(store.vocabularyGate(for: .A1) == .notMeasured)
        #expect(!store.vocabularyEstimate.isShowable(target: 1_000))
    }
}
