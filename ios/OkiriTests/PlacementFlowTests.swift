//
//  PlacementFlowTests.swift
//  OkiriTests
//
//  Package D-flow: the placement bank built from content probes (D6/B9), the
//  per-category staircase bottom-out that keeps a false beginner from reading as
//  a true beginner, D7's counter reset, seeded reproducibility, Foundation
//  seeding (D3: base concepts only, staggered; D4: the A2 bridge on unlock),
//  "Due now" / "Coming up" (D13), the New retention scope (B4), the weekly goal
//  (D11) and the Foundation progress counts (D10).
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct PlacementFlowTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day

    // MARK: Fixtures

    /// The shipped FoundationContent.json: next to the test sources (Xcode) or in the
    /// harness's `Resources/` copy (Linux); nil when neither is present.
    private func shippedContentURL() -> URL? {
        let here = URL(fileURLWithPath: #filePath)
        let candidates = [
            here.deletingLastPathComponent().deletingLastPathComponent()
                .appendingPathComponent("Okiri/Resources/FoundationContent.json"),
            URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent("Resources/FoundationContent.json"),
            URL(fileURLWithPath: "/home/user/okiri-IOS/ios/Okiri/Resources/FoundationContent.json"),
        ]
        return candidates.first { FileManager.default.fileExists(atPath: $0.path) }
    }

    /// Synthetic content-v2 file: `perConcept` token items and three probes for every
    /// taxonomy concept (no French invented — the engine never reads the text).
    private func syntheticContent(perConcept: Int = 12) -> FoundationContentFile {
        let skills = ConceptTaxonomy.seed().map { concept -> FoundationSkillContent in
            let items = (0..<perConcept).map { i in
                FoundationItemContent(fr: "\(concept.id)-w\(i)", en: "\(concept.id)-e\(i)", note: "n",
                                      ex: "x \(concept.id)-w\(i) y", exEn: "t", blank: "\(concept.id)-w\(i)")
            }
            return FoundationSkillContent(id: concept.id, category: concept.category.rawValue,
                                          teaching: FoundationTeachingContent(rule: "r"),
                                          probes: EngineFixtures.syntheticProbes(for: concept.id), items: items)
        }
        return FoundationContentFile(version: 2, skills: skills)
    }

    /// A store whose Foundation curriculum is the synthetic content file.
    private func contentStore(perConcept: Int = 12) -> AppStore {
        let s = EngineFixtures.store()
        let file = syntheticContent(perConcept: perConcept)
        s.foundationContent = { when in FoundationContentLoader.gaps(from: file, now: when) }
        return s
    }

    private func question(_ band: Int, _ category: GapCategory, _ concept: String, _ n: Int) -> AssessmentQuestion {
        AssessmentQuestion(band: band, category: category, prompt: "\(concept)-p\(n)", french: "\(concept)-fr\(n)",
                           english: "\(concept)-en\(n)", options: ["\(concept)-en\(n)", "x", "y"], correctAnswer: "\(concept)-en\(n)",
                           explanation: "", exampleSentence: "", exampleTranslation: "", conceptId: concept)
    }

    /// A band-1/2 bank with three items per concept: two band-1 and one band-2
    /// concept per category — the shape the content bank has for the base set.
    private func smallBank() -> [AssessmentQuestion] {
        var bank: [AssessmentQuestion] = []
        for n in 0..<3 {
            bank.append(question(1, .vocabulary, "everyday-vocab", n))
            bank.append(question(1, .vocabulary, "colors-vocab", n))
            bank.append(question(1, .grammar, "definite-articles", n))
            bank.append(question(1, .grammar, "plurals", n))
            bank.append(question(2, .vocabulary, "family-vocab", n))
            bank.append(question(2, .grammar, "negation", n))
        }
        return bank
    }

    /// Drive an engine with a per-category oracle.
    private func run(_ engine: inout PlacementEngine, knows: (AssessmentQuestion) -> Bool) -> [AssessmentQuestion] {
        var asked: [AssessmentQuestion] = []
        while let q = engine.next() {
            asked.append(q)
            engine.record(q, correct: knows(q))
        }
        return asked
    }

    @Test func activeTargetPlacementStartsAtTheBandSupportedByAnswers() {
        let beginner = contentStore()
        var beginnerTest = beginner.makePlacementTest(seed: 1)
        _ = run(&beginnerTest) { _ in false }
        let beginnerResult = beginnerTest.result()
        beginner.applyPlacementTest(beginnerResult, now: now)
        #expect(beginnerResult.isTrueBeginner && beginner.assessedLevel == .A1)
        #expect(beginner.hasCompletedAssessment && beginner.isInFoundation)
        #expect(beginner.concepts.allSatisfy { !$0.isProvisional })

        let falseBeginner = contentStore()
        var falseBeginnerTest = falseBeginner.makePlacementTest(seed: 1)
        _ = run(&falseBeginnerTest) { $0.category == .vocabulary }
        let falseBeginnerResult = falseBeginnerTest.result()
        falseBeginner.applyPlacementTest(falseBeginnerResult, now: now)
        #expect(!falseBeginnerResult.isTrueBeginner && falseBeginnerResult.vocabBand > 0)
        #expect(falseBeginnerResult.grammarBand == 0)
        #expect(falseBeginner.hasCompletedAssessment)

        let advanced = contentStore()
        var advancedTest = advanced.makePlacementTest(seed: 1)
        _ = run(&advancedTest) { _ in true }
        let advancedResult = advancedTest.result()
        advanced.applyPlacementTest(advancedResult, now: now)
        #expect(advanced.hasCompletedAssessment && advanced.assessedLevel.order > beginner.assessedLevel.order)
        let seeds = advanced.concepts.filter(\.isProvisional)
        #expect(!seeds.isEmpty)
        #expect(seeds.allSatisfy {
            !$0.isVerifiedMastered && $0.provisionalPasses == 0
                && $0.nextCheckInAt == now.addingTimeInterval(Tuning.seedVerificationDays * day)
        })
    }

    @Test func placementAnswersCountOnlyOnceAndOnlyForTheTestBank() throws {
        let store = contentStore()
        var engine = store.makePlacementTest(seed: 1)
        let foreign = question(1, .vocabulary, "everyday-vocab", 0)
        engine.record(foreign, correct: true)
        #expect(engine.asked.isEmpty)
        let next = engine.next()
        let first = try #require(next)
        engine.record(first, correct: true)
        engine.record(first, correct: false)
        #expect(engine.asked.count == 1 && engine.correctCount == 1 && engine.missed.isEmpty)
    }

    @Test func aPlacementStaysWithItsTargetOnSwitchAndRelaunch() throws {
        let scratch = ScratchDefaults()
        let registry: [TargetLanguageConfig] = [.french, .synthetic("es")]
        let store = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        let file = syntheticContent()
        store.probeContent = { FoundationContentLoader.probes(for: $0, in: file) }
        store.foundationContent = { FoundationContentLoader.gaps(from: file, now: $0) }
        #expect(store.chooseLanguages(native: .english, target: .french))
        let entry = AppEntryState(isGuest: store.isGuest, hasChosenLanguages: store.hasChosenLanguages,
                                  needsPlacementChoice: store.needsPlacementChoice)
        #expect(AppEntry.route(for: entry) == .app && !store.hasCompletedAssessment)

        var french = store.makePlacementTest(seed: 1)
        _ = run(&french) { _ in true }
        let result = french.result()
        store.applyPlacementTest(result, now: now)
        let provisionalSeed = store.concepts.first(where: \.isProvisional)
        let seed = try #require(provisionalSeed)
        #expect(seed.nextCheckInAt != nil)

        #expect(store.switchTargetLanguage(to: "es", now: now))
        #expect(!store.canTakePlacementTest)
        var spanish = store.makePlacementTest(seed: 1)
        #expect(spanish.next() == nil)
        store.applyPlacementTest(spanish.result(), now: now)
        store.applyPlacementTest(result, now: now)
        #expect(!store.hasCompletedAssessment && store.gaps.isEmpty)
        #expect(store.concept(seed.id)?.observationCount == 0)

        #expect(store.switchTargetLanguage(to: "fr", now: now))
        let relaunched = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(relaunched.activeLanguageCode == "fr" && relaunched.hasCompletedAssessment)
        #expect(!relaunched.showsFirstRunPlacement(reconciling: false, alreadyShowing: false))
        let restored = try #require(relaunched.concept(seed.id))
        #expect(restored.isProvisional && !restored.isVerifiedMastered)
        #expect(restored.nextCheckInAt == seed.nextCheckInAt)
        #expect(restored.observationCount == seed.observationCount)
        #expect(relaunched.parkedLanguageRecord("es")?.hasCompletedAssessment == false)
    }

    @Test func returningToTheSameLanguageDoesNotReviveAnOldPlacement() {
        let store = AppStore(persistence: nil, languageRegistry: [.french, .synthetic("es")], allowsSyntheticLanguages: true)
        var stale = store.makePlacementTest(seed: 1)
        _ = run(&stale) { _ in true }
        #expect(store.switchTargetLanguage(to: "es", now: now))
        #expect(store.switchTargetLanguage(to: "fr", now: now))
        store.applyPlacementTest(stale.result(), now: now)
        #expect(!store.hasCompletedAssessment)

        var fresh = store.makePlacementTest(seed: 1)
        _ = run(&fresh) { _ in true }
        store.applyPlacementTest(fresh.result(), now: now)
        #expect(store.hasCompletedAssessment)
    }

    // MARK: D6 / B9 — the placement bank is built from content probes

    @Test func qualifiedFoundationFilesKeepDuplicateConceptsAndProbeMissesInTheirTarget() throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }

        func importFixture(_ target: FoundationContentTarget, prerequisite: String) throws -> URL {
            let url = directory.appendingPathComponent("\(target.resourceName).json")
            // Synthetic placeholders. The concept, probe and item IDs collide across files.
            let content = """
            {"version":1,"target":{"code":"\(target.code)","variety":"\(target.variety)"},"synthetic":true,"skills":[
              {"id":"\(prerequisite)","category":"vocabulary","level":"A1","name":"Root","description":"Fixture"},
              {"id":"shared","category":"grammar","level":"A2","name":"Second","description":"Fixture",
               "prerequisites":["\(prerequisite)"],
               "probes":[{"id":"shared-probe","fr":"tgt-\(target.code)","en":"right","options":["wrong"]}],
               "items":[{"id":"shared-item","fr":"tgt-\(target.code)","en":"right","alts":["accepted"]}]}
            ]}
            """
            try Data(content.utf8).write(to: url)
            return url
        }

        let first = FoundationContentTarget(code: "xx", variety: "standard")
        let second = FoundationContentTarget(code: "yy", variety: "standard")
        let firstURL = try importFixture(first, prerequisite: "first-root")
        let firstFile = try #require(try FoundationContentLoader.load(from: firstURL, target: first, allowSynthetic: true))
        let secondURL = try importFixture(second, prerequisite: "second-root")
        let secondFile = try #require(try FoundationContentLoader.load(from: secondURL, target: second, allowSynthetic: true))
        #expect(try FoundationContentLoader.load(from: secondURL, target: first, allowSynthetic: true) == nil)
        #expect(try FoundationContentLoader.load(from: secondURL, target: second) == nil)

        for (file, target, prerequisite) in [(firstFile, first, "first-root"), (secondFile, second, "second-root")] {
            let concepts = FoundationContentLoader.concepts(from: file)
            #expect(concepts.first { $0.id == "shared" }?.prerequisites == [prerequisite])
            #expect(concepts.contains { $0.id == prerequisite })
            let bank = AssessmentService.contentBank(concepts: concepts) { FoundationContentLoader.probes(for: $0, in: file) }
            #expect(bank.count == 1 && bank.first?.french == "tgt-\(target.code)")
            #expect(FoundationContentLoader.probes(for: "shared", in: file).map(\.id) == ["shared-probe"])
            #expect(FoundationContentLoader.probes(for: prerequisite, in: file).isEmpty)
            let gap = try #require(FoundationContentLoader.gaps(from: file, now: now).first)
            #expect(gap.id == "foundation-\(target.code):standard:shared-item")
            #expect(gap.cefrLevel == .A2 && gap.acceptedAnswers == ["accepted"])
        }
    }

    @Test func placementBankComesFromShippedContentProbesWithHandItemsOnlyAsFallback() throws {
        guard let url = shippedContentURL() else {
            print("[PlacementFlowTests] FoundationContent.json not reachable from this host — skipping the shipped-bank check")
            return
        }
        let file = try FoundationContentLoader.load(from: url)
        #expect(file.version == 2)
        let s = EngineFixtures.store()
        let bank = AssessmentService.placementBank(concepts: s.concepts, probes: { FoundationContentLoader.probes(for: $0, in: file) })

        // Three real items for every base grammar / vocabulary concept, each with the
        // answer plus the content's three distractors.
        let base = s.concepts.filter { ConceptTaxonomy.baseConceptIds.contains($0.id) && ($0.category == .grammar || $0.category == .vocabulary) }
        #expect(!base.isEmpty)
        let hand = Set(AssessmentService.bank.map { $0.id })
        for concept in base {
            // The content's own probes. A hand item can sit beside them, at a category
            // band no content reaches (firstrun-10-1: band-2 vocabulary).
            let items = bank.filter { $0.conceptId == concept.id && !hand.contains($0.id) }
            #expect(items.count == Tuning.placementProbesPerConcept, "\(concept.id): \(items.count) items")
            for item in items {
                #expect(item.options.count == 4 && item.options.contains(item.correctAnswer), "\(concept.id): options")
                #expect(Set(item.options).count == 4, "\(concept.id): distinct options")
                #expect(item.band == AssessmentService.bandForLevel(concept.cefrLevel))
                #expect(item.category == concept.category)
                #expect(!item.french.isEmpty && !item.english.isEmpty)
            }
        }
        // Hand-written items survive only where content is missing: a band no content
        // probe reaches (band 4 has no taxonomy concept). None of the hand items for a
        // covered concept at a covered band remain.
        let survivors = bank.filter { hand.contains($0.id) }
        #expect(!survivors.isEmpty, "band-4 items have no content counterpart")
        // Coverage is per CATEGORY band (firstrun-10-1): A2 grammar content does not
        // cover A2 vocabulary. (This check used to measure bands across categories,
        // which is the defect: it required the band-2 vocabulary hand items be dropped.)
        let coveredBands = Set(bank.filter { !hand.contains($0.id) }.map { "\($0.category.rawValue)#\($0.band)" })
        for q in survivors {
            let coveredConcept = q.conceptId.map { cid in bank.contains { $0.conceptId == cid && !hand.contains($0.id) } } ?? false
            #expect(!coveredConcept || !coveredBands.contains("\(q.category.rawValue)#\(q.band)"),
                    "\(q.french): a covered item leaked into the bank")
        }
        for category in [GapCategory.vocabulary, .grammar] {
            for band in 1...3 {
                #expect(bank.contains { $0.category == category && $0.band == band },
                        "the staircase has \(category.rawValue) material at band \(band)")
            }
        }
        // The staircase finds material: a learner who knows everything climbs to the
        // top bands on three-probe reads and every base concept is at least inferred.
        var engine = PlacementEngine(bank: bank, seed: 1)
        _ = run(&engine) { _ in true }
        let result = engine.result()
        #expect(!result.isTrueBeginner)
        #expect(result.estimatedLevel == .B1 || result.estimatedLevel == .B2)
        #expect(!result.fullyProbedConceptIds.isEmpty)
        #expect(result.masteredConceptIds.allSatisfy { result.askedCount(for: $0) >= Tuning.placementProbesPerConcept })
        let baseGV = Set(base.map { $0.id })
        #expect(baseGV.isSubset(of: Set(result.masteredConceptIds).union(result.inferredConceptIds)))

        // And a learner who knows only the band-1 material is read at A1 with base seeds.
        var a1 = PlacementEngine(bank: bank, seed: 2)
        _ = run(&a1) { $0.band <= 1 }
        let a1Result = a1.result()
        #expect(!a1Result.isTrueBeginner && a1Result.estimatedLevel == .A1)
        #expect(!a1Result.masteredConceptIds.isEmpty && !a1Result.inferredConceptIds.isEmpty)
    }

    /// firstrun-10-1: the shipped bank used to hold NO band-2 vocabulary, because the
    /// A2 grammar content counted band 2 as covered for every category. The staircase
    /// starts at band 2, found no vocabulary there and fell back to grammar, so an
    /// A2-level learner read "Vocabulary: Just starting" and — the stronger the
    /// learner, the more often — was seeded as knowing nothing.
    @Test func anA2LearnerOnTheShippedBankReadsTheirVocabularyAndIsSeeded() throws {
        guard let url = shippedContentURL() else {
            print("[PlacementFlowTests] FoundationContent.json not reachable from this host — skipping the A2-learner check")
            return
        }
        let file = try FoundationContentLoader.load(from: url)
        let s = EngineFixtures.store()
        let bank = AssessmentService.placementBank(concepts: s.concepts, probes: { FoundationContentLoader.probes(for: $0, in: file) })

        // Deterministic: knows everything up to A2, nothing above.
        var vocabReads = 0, seeded = 0
        let seeds = Array(UInt64(1)...16)
        for seed in seeds {
            var engine = PlacementEngine(bank: bank, seed: seed)
            _ = run(&engine) { $0.band <= 2 }
            let r = engine.result()
            if r.vocabBand >= 1 { vocabReads += 1 }
            if !r.masteredConceptIds.isEmpty { seeded += 1 }
            #expect(r.vocabBand >= 1 && r.grammarBand >= 1, "seed \(seed): vocab \(r.vocabBand) grammar \(r.grammarBand)")
            #expect(r.leadingCategory != .grammar,
                    "seed \(seed): vocab \(r.vocabBand) grammar \(r.grammarBand) — 'grammar ahead of vocabulary' is false for this learner")
        }
        #expect(vocabReads == seeds.count, "an A2 learner's vocabulary was read in \(vocabReads) of \(seeds.count) runs")
        #expect(seeded >= seeds.count * 3 / 4, "an A2 learner was seeded as a knower in \(seeded) of \(seeds.count) runs")

        // Noisy: right 90% of the time at or below a band, 25% above it. A stronger
        // learner must not be seeded less often than an A1-only one.
        func sweep(knowsUpTo top: Int) -> (vocabZero: Int, seeded: Int) {
            var vocabZero = 0, seededRuns = 0
            for seed in UInt64(1)...48 {
                var rng = PlacementRandom(seed: seed &+ 1_000)
                var engine = PlacementEngine(bank: bank, seed: seed)
                _ = run(&engine) { q in Double.random(in: 0..<1, using: &rng) < (q.band <= top ? 0.9 : 0.25) }
                let r = engine.result()
                if r.vocabBand == 0 { vocabZero += 1 }
                if !r.masteredConceptIds.isEmpty { seededRuns += 1 }
            }
            return (vocabZero, seededRuns)
        }
        let a1 = sweep(knowsUpTo: 1), a2 = sweep(knowsUpTo: 2), b1 = sweep(knowsUpTo: 3)
        // Fixing band 2 must not take the A1 learner's vocabulary read away.
        #expect(a1.vocabZero <= 48 / 6, "A1 learners read 'Vocabulary: Just starting' in \(a1.vocabZero) of 48 runs")
        #expect(a2.vocabZero <= 48 / 6, "A2 learners read 'Vocabulary: Just starting' in \(a2.vocabZero) of 48 runs")
        for (name, sw) in [("A1", a1), ("A2", a2), ("B1", b1)] {
            #expect(sw.seeded >= 48 * 9 / 10, "\(name) learners seeded in \(sw.seeded) of 48 runs")
        }
    }

    /// firstrun-10-1, re-opened by the A2 content merge: with A2 vocabulary and
    /// grammar probes in the bank, an A2 learner's whole budget stays on bands 2-3 and
    /// never fully probes an A1 base concept, so a base-only seed rule seeded them
    /// nothing. The seeds must be what the staircase VERIFIED at their band: concepts
    /// asked the full probe budget clean, at or below the band their category
    /// cleared — never a concept above the placed level, never one with a miss.
    @Test func anA2LearnersSeedsAreTheConceptsVerifiedAtTheirOwnBand() throws {
        guard let url = shippedContentURL() else {
            print("[PlacementFlowTests] FoundationContent.json not reachable from this host — skipping the A2-seed check")
            return
        }
        let file = try FoundationContentLoader.load(from: url)
        let s = EngineFixtures.store()
        let bank = AssessmentService.placementBank(concepts: s.concepts, probes: { FoundationContentLoader.probes(for: $0, in: file) })
        let levels = Dictionary(s.concepts.map { ($0.id, $0.cefrLevel) }, uniquingKeysWith: { a, _ in a })
        let seeds = Array(UInt64(1)...16)
        var seededAtA2 = 0
        for seed in seeds {
            var engine = PlacementEngine(bank: bank, seed: seed)
            _ = run(&engine) { $0.band <= 2 }
            let r = engine.result()
            #expect(r.estimatedLevel == .A2, "seed \(seed): an A2 learner placed at \(r.estimatedLevel.rawValue)")
            #expect(Set(r.masteredConceptIds) == EngineFixtures.expectedPlacementSeeds(r),
                    "seed \(seed): seeds \(r.masteredConceptIds) are not the fully probed concepts inside the placed band")
            for cid in r.masteredConceptIds {
                let level = try #require(levels[cid])
                #expect(level.order <= CEFRLevel.A2.order, "seed \(seed): \(cid) (\(level.rawValue)) is above the placed A2")
                #expect(r.askedCount(for: cid) >= Tuning.placementProbesPerConcept && !r.missedConceptIds.contains(cid),
                        "seed \(seed): \(cid) was not verified")
            }
            if r.masteredConceptIds.contains(where: { levels[$0] == .A2 }) { seededAtA2 += 1 }
        }
        #expect(seededAtA2 >= seeds.count * 3 / 4, "an A2 learner was seeded an A2 concept in \(seededAtA2) of \(seeds.count) runs")
    }

    /// The widened seed rule must not leak upward: a learner who knows only A1 is
    /// placed at A1 and seeded A1 concepts only, however many A2 probes the bank holds.
    @Test func anA1LearnerOnTheShippedBankIsNeverSeededAboveA1() throws {
        guard let url = shippedContentURL() else {
            print("[PlacementFlowTests] FoundationContent.json not reachable from this host — skipping the A1-seed check")
            return
        }
        let file = try FoundationContentLoader.load(from: url)
        let s = EngineFixtures.store()
        let bank = AssessmentService.placementBank(concepts: s.concepts, probes: { FoundationContentLoader.probes(for: $0, in: file) })
        let levels = Dictionary(s.concepts.map { ($0.id, $0.cefrLevel) }, uniquingKeysWith: { a, _ in a })
        let seeds = Array(UInt64(1)...16)
        var seeded = 0
        for seed in seeds {
            var engine = PlacementEngine(bank: bank, seed: seed)
            _ = run(&engine) { $0.band <= 1 }
            let r = engine.result()
            #expect(!r.isTrueBeginner && r.estimatedLevel == .A1, "seed \(seed): placed at \(r.estimatedLevel.rawValue)")
            #expect(r.masteredConceptIds.allSatisfy { levels[$0] == .A1 },
                    "seed \(seed): an A1 learner seeded \(r.masteredConceptIds.filter { levels[$0] != .A1 })")
            if !r.masteredConceptIds.isEmpty { seeded += 1 }
        }
        #expect(seeded >= seeds.count * 3 / 4, "an A1 learner was seeded in \(seeded) of \(seeds.count) runs")
    }

    /// The band cap reads the concept's TAXONOMY level, not the band its items were
    /// filed at: three clean answers on items a band below a concept's level prove
    /// that band only. imparfait-vs-pc is B1; asked at band 2 it is evidence, not a
    /// seed. Asked at its own band it is a seed, and one miss takes it out again.
    /// (This used imparfait until the owner moved it to A2, curriculum-map.md M9.)
    @Test func aConceptVerifiedBelowItsOwnLevelIsEvidenceNotASeed() {
        let low = (0..<3).map { question(2, .grammar, "imparfait-vs-pc", $0) } + (0..<3).map { question(2, .grammar, "negation", $0) }
        var below = PlacementEngine(bank: low, seed: 1)
        for q in low { below.record(q, correct: true) }
        let r = below.result()
        #expect(r.grammarBand == 2)
        #expect(r.fullyProbedConceptIds == ["imparfait-vs-pc", "negation"])
        #expect(r.masteredConceptIds == ["negation"], "imparfait-vs-pc (B1) was verified only at band 2: \(r.masteredConceptIds)")

        let atLevel = (0..<3).map { question(3, .grammar, "imparfait-vs-pc", $0) }
        var own = PlacementEngine(bank: atLevel, seed: 1)
        for q in atLevel { own.record(q, correct: true) }
        #expect(own.result().grammarBand == 3)
        #expect(own.result().masteredConceptIds == ["imparfait-vs-pc"], "a B1 concept verified at B1 is a seed for a B1 placement")

        var slipped = PlacementEngine(bank: atLevel, seed: 1)
        for (i, q) in atLevel.enumerated() { slipped.record(q, correct: i != 1) }
        #expect(slipped.result().masteredConceptIds.isEmpty, "a concept with a miss is never seeded")
        #expect(slipped.result().missedConceptIds == ["imparfait-vs-pc"])
    }

    /// A seed above the base set is still a guess (workplan: "a placement seed is a
    /// guess until it is tested"): it reads as mastered but `isProvisional`, it is not
    /// verified mastery, it has its first check-in scheduled, and its Foundation gaps
    /// are seeded as the vehicles for that check-in. A seed for a concept the content
    /// cannot teach is not taken at all — nothing could ever confirm it.
    @Test func anA2SeedIsProvisionalKeepsItsGapsAndNeedsMaterial() {
        let result = PlacementResult(vocabBand: 2, grammarBand: 2, estimatedLevel: .A2, isTrueBeginner: false,
                                     masteredConceptIds: ["negation", "passe-compose-avoir"], missedGaps: [],
                                     askedCount: 9, correctCount: 9, inferredConceptIds: ["plurals"])
        let s = contentStore()
        s.applyPlacement(result, isFirstRun: true, now: now)
        for cid in result.masteredConceptIds {
            let c = s.concept(cid)!
            #expect(c.state == .mastered && c.isProvisional, "\(cid): a placement seed reads as a provisional mastery")
            #expect(!c.isVerifiedMastered, "\(cid): a seed is not verified mastery until a check-in confirms it")
            #expect(c.nextCheckInAt == now.addingTimeInterval(Tuning.seedVerificationDays * day), "\(cid): its check-in is scheduled")
            #expect(s.gaps.contains { $0.conceptId == cid && $0.sourceType == .foundation && !$0.isProbe },
                    "\(cid): a seed keeps its Foundation gaps — the check-in vehicles (B7)")
        }
        #expect(s.foundationSeededMastered == 0, "provisional seeds never count as Foundation progress")

        // The same result on a store whose content covers only the base set.
        let bare = EngineFixtures.store()
        bare.foundationContent = EngineFixtures.syntheticContent(for: FoundationSeeder.baseConceptIds)
        bare.applyPlacement(result, isFirstRun: true, now: now)
        #expect(bare.concept("negation")?.isProvisional == true)
        #expect(bare.concept("passe-compose-avoir")?.state == .neverObserved,
                "a seed the content cannot teach is not taken: no material, no check-in, no confirmation")
    }

    /// firstrun-10-1: a cleared band is a floor, not a ceiling. Above A1 the bank
    /// holds little vocabulary, so a learner who answers every item correctly can
    /// clear vocabulary band 1 and grammar band 4 — and must not be told their
    /// grammar is ahead of their vocabulary when they never missed a word.
    @Test func aLeadIsClaimedOnlyWhenTheTrailingCategoryWasMissed() throws {
        var perfect = PlacementResult(vocabBand: 1, grammarBand: 4, estimatedLevel: .B2, isTrueBeginner: false,
                                      masteredConceptIds: [], missedGaps: [], askedCount: 12, correctCount: 12)
        #expect(perfect.leadingCategory == nil, "no vocabulary miss — no evidence vocabulary is behind")
        perfect.lowestMissedBand = [.vocabulary: 3]
        #expect(perfect.leadingCategory == .grammar, "missed vocabulary at B1 while grammar cleared B2")
        perfect.lowestMissedBand = [.grammar: 2]
        #expect(perfect.leadingCategory == nil, "a grammar miss is no evidence vocabulary is behind")
        let close = PlacementResult(vocabBand: 1, grammarBand: 2, estimatedLevel: .A2, isTrueBeginner: false,
                                    masteredConceptIds: [], missedGaps: [], askedCount: 8, correctCount: 6,
                                    lowestMissedBand: [.vocabulary: 2])
        #expect(close.leadingCategory == nil, "one band apart is not a lead")

        guard let url = shippedContentURL() else { return }
        let file = try FoundationContentLoader.load(from: url)
        let s = EngineFixtures.store()
        let bank = AssessmentService.placementBank(concepts: s.concepts, probes: { FoundationContentLoader.probes(for: $0, in: file) })
        for seed in UInt64(1)...16 {
            var engine = PlacementEngine(bank: bank, seed: seed)
            _ = run(&engine) { _ in true }
            let r = engine.result()
            #expect(r.lowestMissedBand.isEmpty)
            #expect(r.leadingCategory == nil, "seed \(seed): a perfect run (vocab \(r.vocabBand), grammar \(r.grammarBand)) is told one category leads")
        }
    }

    /// Round 8 (firstrun-8-1): a missed placement item has to teach something. Content
    /// probes carry no authored `explanation` — their teaching value is the example —
    /// so every item the learner can be asked has to reach the reveal panel with at
    /// least one of the two, and a probe's example has to survive `questions(fromProbes:)`.
    @Test func everyPlacementItemCanExplainItselfOnReveal() throws {
        // The example travels from the content probe onto the question (both halves).
        let s = EngineFixtures.store()
        let synthetic = AssessmentService.contentBank(concepts: s.concepts, probes: EngineFixtures.syntheticProbes)
        #expect(!synthetic.isEmpty)
        for q in synthetic {
            let cid = try #require(q.conceptId)
            #expect(q.exampleSentence.hasPrefix("\(cid)-probe-") && q.exampleSentence.hasSuffix("-ex"),
                    "\(cid): the probe's example is dropped")
            #expect(q.exampleTranslation.hasSuffix("-exEn"), "\(cid): the example translation is dropped")
        }

        guard let url = shippedContentURL() else {
            print("[PlacementFlowTests] FoundationContent.json not reachable from this host — skipping the shipped reveal check")
            return
        }
        let file = try FoundationContentLoader.load(from: url)
        let bank = AssessmentService.placementBank(concepts: s.concepts, probes: { FoundationContentLoader.probes(for: $0, in: file) })
        for q in bank {
            #expect(!q.explanation.isEmpty || !q.exampleSentence.isEmpty,
                    "\(q.conceptId ?? q.french): nothing to show under \"Answer: \(q.correctAnswer)\"")
            if !q.exampleSentence.isEmpty {
                #expect(!q.exampleTranslation.isEmpty, "\(q.french): a French example with no translation")
            }
        }
    }

    /// Engine audit C3 (placement accuracy): a text placement tops out at B1 ON PURPOSE.
    /// The three hand items that used to sit in band 4 test B1 concepts, so they are band 3
    /// now and the bank holds no band-4 item at all; B2 is reached through lessons, not by
    /// a short quiz. A perfect run is therefore placed B1 — the top of the bank, not below
    /// it — and never B2. (Round 3's thin-band rule is still covered below by a synthetic
    /// bank that does carry one band-4 item.)
    @Test func aPerfectRunIsPlacedB1TheTopOfTheBank() throws {
        guard let url = shippedContentURL() else {
            print("[PlacementFlowTests] FoundationContent.json not reachable from this host — skipping the top-band check")
            return
        }
        let file = try FoundationContentLoader.load(from: url)
        let s = EngineFixtures.store()
        let bank = AssessmentService.placementBank(concepts: s.concepts, probes: { FoundationContentLoader.probes(for: $0, in: file) })
        #expect(!bank.contains { $0.band >= 4 }, "the shipped bank has no band-4 item")
        #expect(bank.contains { $0.band == 3 }, "band 3 (B1) is the top of the bank")
        for seed in UInt64(1)...8 {
            var engine = PlacementEngine(bank: bank, seed: seed)
            _ = run(&engine) { _ in true }
            let r = engine.result()
            #expect(max(r.vocabBand, r.grammarBand) == 3,
                    "seed \(seed): cleared \(r.vocabBand)/\(r.grammarBand) on a perfect run")
            #expect(r.estimatedLevel == .B1, "seed \(seed) placed at \(r.estimatedLevel.rawValue), not B1")
        }
    }

    /// The thin-band rule is not a free pass: one lucky answer at a band the bank
    /// cannot probe in full still does not clear it.
    @Test func oneLuckyAnswerAtAThinBandStillDoesNotClearIt() {
        var bank = smallBank()
        bank.append(question(4, .grammar, "subjunctive-intro", 0))   // the only item up there
        var engine = PlacementEngine(bank: bank, seed: 11)
        let asked = run(&engine) { _ in true }
        #expect(asked.contains { $0.band == 4 }, "the staircase does reach for it")
        let r = engine.result()
        #expect(r.grammarBand < 4 && r.estimatedLevel != .B2)
    }

    @Test func placementBankFallsBackToHandItemsWhenContentIsMissing() {
        let s = EngineFixtures.store()
        let empty = AssessmentService.placementBank(concepts: s.concepts, probes: { _ in [] })
        #expect(empty.count == AssessmentService.bank.count, "no content → the hand-written bank as it was")
        let partial = AssessmentService.placementBank(concepts: s.concepts, probes: { cid in
            cid == "everyday-vocab" ? EngineFixtures.syntheticProbes(for: cid) : []
        })
        let everyday = partial.filter { $0.conceptId == "everyday-vocab" }
        #expect(everyday.filter { $0.band == 1 }.count == Tuning.placementProbesPerConcept,
                "the three content probes replace the band-1 hand items of a covered concept")
        #expect(!everyday.contains { $0.band == 1 && $0.french == "eau" })
        #expect(everyday.contains { $0.band == 2 }, "a hand item at a band no content probe reaches is kept")
        #expect(partial.contains { $0.conceptId == "definite-articles" }, "uncovered concepts keep their hand items")
    }

    @Test func optionsAreShuffledPerPresentationAndASeedReplaysTheStaircase() {
        let bank = smallBank()
        var a = PlacementEngine(bank: bank, seed: 42)
        var b = PlacementEngine(bank: bank, seed: 42)
        let askedA = run(&a) { $0.category == .vocabulary }
        let askedB = run(&b) { $0.category == .vocabulary }
        #expect(askedA.map { $0.id } == askedB.map { $0.id }, "same seed, same items in the same order")
        #expect(askedA.map { $0.options } == askedB.map { $0.options }, "same seed, same option order")
        for q in askedA {
            #expect(Set(q.options) == Set(bank.first { $0.id == q.id }!.options), "a presentation only reorders options")
        }
        // Presentation order varies across presentations of the SAME item.
        var orders = Set<[String]>()
        var rng = PlacementRandom(seed: 7)
        for _ in 0..<40 { orders.insert(bank[0].presented(using: &rng).options) }
        #expect(orders.count > 1)
    }

    // MARK: B9 / D6 — per-category bottom-out; D7 — a correct answer resets the counter

    @Test func aStrongVocabularyIsNeverHiddenByAWeakGrammar() {
        // A false beginner: every vocabulary item right, every grammar item wrong.
        var engine = PlacementEngine(bank: smallBank(), seed: 3)
        let asked = run(&engine) { $0.category == .vocabulary }
        #expect(engine.bottomedOutCategories == [.grammar], "grammar bottoms out on its own")
        let grammarAsked = asked.filter { $0.category == .grammar }
        #expect(grammarAsked.count <= Tuning.placementBottomOutMisses + 1,
                "grammar stops after \(Tuning.placementBottomOutMisses) lowest-band misses in a row")
        let result = engine.result()
        #expect(!result.isTrueBeginner, "the staircase sees the vocabulary")
        #expect(result.vocabBand >= 1 && result.grammarBand == 0)
        #expect(result.masteredConceptIds.contains("everyday-vocab") || result.masteredConceptIds.contains("family-vocab"))
        #expect(result.masteredConceptIds.allSatisfy { $0.hasSuffix("vocab") })
        #expect(!result.inferredConceptIds.isEmpty, "in-band vocabulary concepts are inferred")
        #expect(Set(result.missedConceptIds).isSubset(of: ["definite-articles", "plurals", "negation"]))
    }

    @Test func aTrueBeginnerBottomsOutInEveryCategory() {
        var engine = PlacementEngine(bank: smallBank(), seed: 5)
        let asked = run(&engine) { _ in false }
        #expect(engine.bottomedOutCategories == [.vocabulary, .grammar])
        #expect(asked.count <= 2 * (Tuning.placementBottomOutMisses + 1), "a beginner is not dragged through the whole bank")
        let result = engine.result()
        #expect(result.isTrueBeginner && result.estimatedLevel == .A1)
        #expect(result.masteredConceptIds.isEmpty && result.inferredConceptIds.isEmpty)
    }

    /// Round 6 (firstrun-6-4): `next()` checks the bottom-out BEFORE the `minItems`
    /// guard, so an all-wrong run ends below the "at least `placementMinItems`" floor.
    /// That is the right engine behaviour — nothing is learned by asking a bottomed-out
    /// category again — so the VIEW must stop promising the floor; `bottomedOutCategories`
    /// is the signal it reads (AssessmentView.minimumStillApplies).
    @Test func aFullBottomOutEndsThePlacementBelowItsAdvertisedMinimum() {
        for seed in UInt64(1)...8 {
            var engine = PlacementEngine(bank: smallBank(), seed: seed)
            let asked = run(&engine) { _ in false }
            #expect(engine.next() == nil, "seed \(seed): the test is over")
            #expect(!engine.bottomedOutCategories.isEmpty, "seed \(seed): a category bottomed out")
            #expect(asked.count < Tuning.placementMinItems,
                    "seed \(seed): stopped at \(asked.count), below the advertised \(Tuning.placementMinItems)")
        }
        // A learner who keeps answering never bottoms out, so the floor holds for them.
        var strong = PlacementEngine(bank: smallBank(), seed: 3)
        let askedStrong = run(&strong) { _ in true }
        #expect(strong.bottomedOutCategories.isEmpty)
        #expect(askedStrong.count >= Tuning.placementMinItems || askedStrong.count == smallBank().count,
                "no bottom-out → at least the minimum, unless the bank ran dry")
    }

    @Test func aCorrectAnswerResetsTheBottomOutCounter() {
        // Three band-1 vocabulary concepts, one item each: miss, hit, miss must NOT
        // read as two lowest-band misses in a row (D7).
        let bank = [question(1, .vocabulary, "everyday-vocab", 0),
                    question(1, .vocabulary, "family-vocab", 0),
                    question(1, .vocabulary, "colors-vocab", 0),
                    question(1, .vocabulary, "food-drink-vocab", 0)]
        var engine = PlacementEngine(bank: bank, seed: 9)
        engine.record(bank[0], correct: false)
        engine.record(bank[1], correct: true)
        engine.record(bank[2], correct: false)
        #expect(engine.bottomedOutCategories.isEmpty)
        #expect(engine.next() != nil, "the counter was reset by the hit")
        engine.record(bank[3], correct: false)
        #expect(engine.bottomedOutCategories == [.vocabulary], "two lowest-band misses in a row bottom the category out")
        #expect(engine.next() == nil)
    }

    /// The design bank (hand items + three content probes per concept) against the
    /// simulated false beginner across many staircase seeds: the archetype is
    /// placed as a knower with seeds and inferences essentially always — the
    /// failure the per-category bottom-out fixes was a 3-in-5 misclassification.
    @Test func simulatedFalseBeginnerIsPlacedAsAKnowerAcrossSeeds() {
        let store = EngineFixtures.store()
        let bank = AssessmentService.bank + AssessmentService.contentBank(concepts: store.concepts, probes: EngineFixtures.syntheticProbes)
        var beginners = 0, seededRuns = 0, vocabReads = 0
        let seeds: [UInt64] = Array(1...24)
        for seed in seeds {
            let learner = SyntheticLearner(archetype: .falseBeginner, concepts: store.concepts, seed: seed)
            var engine = PlacementEngine(bank: bank, seed: seed)
            _ = run(&engine) { q in q.conceptId.map { learner.probe($0) } ?? false }
            let result = engine.result()
            if result.isTrueBeginner {
                beginners += 1
                #expect(result.masteredConceptIds.isEmpty, "seed \(seed): a fully probed concept never reads as a true beginner")
                continue
            }
            #expect(result.vocabBand >= 1 || result.grammarBand >= 1)
            #expect(!result.inferredConceptIds.isEmpty, "seed \(seed): in-band concepts are inferred")
            #expect(result.masteredConceptIds.allSatisfy { result.askedCount(for: $0) >= Tuning.placementProbesPerConcept })
            // firstrun-10-1: seeds are the fully probed concepts inside their placed band, not only A1 base ones.
            #expect(Set(result.masteredConceptIds) == EngineFixtures.expectedPlacementSeeds(result), "seed \(seed)")
            #expect(Set(result.masteredConceptIds).isDisjoint(with: result.missedConceptIds))
            if result.vocabBand >= 1 { vocabReads += 1 }
            if !result.masteredConceptIds.isEmpty { seededRuns += 1 }
        }
        #expect(beginners <= 1, "\(beginners) of \(seeds.count) false-beginner runs read as true beginners")
        #expect(vocabReads >= seeds.count / 2, "the vocabulary band is read in most runs (\(vocabReads))")
        #expect(seededRuns >= seeds.count / 2, "most runs seed provisional mastery on what they fully probed (\(seededRuns))")
    }

    // MARK: D3 — first-run seeding: base concepts only, staggered

    @Test func seederOrdersBaseThenProvisionalAndKeepsTheBridgeForLater() {
        let base = FoundationSeeder.baseConceptIds
        #expect(Set(base) == ConceptTaxonomy.baseConceptIds)
        #expect(base == FoundationSeeder.taxonomyOrder.filter { ConceptTaxonomy.baseConceptIds.contains($0) }, "taxonomy order")
        let bridge = FoundationSeeder.bridgeConceptIds
        #expect(!bridge.isEmpty)
        #expect(Set(bridge).isDisjoint(with: ConceptTaxonomy.baseConceptIds))
        let levels = Dictionary(ConceptTaxonomy.seed().map { ($0.id, $0.cefrLevel) }, uniquingKeysWith: { a, _ in a })
        #expect(bridge.allSatisfy { levels[$0] == .A1 || levels[$0] == .A2 })
        #expect(bridge.contains("adjective-agreement") && bridge.contains("nasal-vowels"))
        #expect(!bridge.contains("imparfait-vs-pc"), "B1 is not bridge material")

        let ids = FoundationSeeder.firstRunConceptIds(seededMastered: ["negation", "not-a-concept"])
        #expect(Set(ids) == ConceptTaxonomy.baseConceptIds.union(["not-a-concept"]))
        #expect(ids.last == "not-a-concept")
        #expect(ids.dropLast() == ArraySlice(base), "base concepts in taxonomy order; a provisional seed is already one of them")
    }

    @Test func staggerReleasesWholeConceptsAboutABatchADay() {
        let s = contentStore(perConcept: 12)
        let content = s.foundationContent(now)
        let slice = FoundationSeeder.slice(from: content, conceptIds: FoundationSeeder.baseConceptIds)
        #expect(slice.count == 12 * ConceptTaxonomy.baseConceptIds.count)
        let staggered = FoundationSeeder.staggered(slice, batch: 20, now: now, calendar: s.calendar)
        // 12 + 12 = 24 items before the third concept starts → day 1; the first two
        // concepts are due at once.
        let dueDay0 = staggered.filter { $0.nextReviewAt <= now }
        #expect(dueDay0.count == 24)
        #expect(Set(dueDay0.compactMap { $0.conceptId }).count == 2, "whole concepts, never half of one")
        #expect(staggered.allSatisfy { $0.fsrs?.dueAt == $0.nextReviewAt }, "FSRS and nextReviewAt agree")
        let lastDay = staggered.map { $0.nextReviewAt }.max()!
        let days = s.calendar.dateComponents([.day], from: now, to: lastDay).day ?? -1
        #expect(days == (slice.count - 12) / 20, "the last concept lands \((slice.count - 12) / 20) days out")
        // Items keep everything else.
        #expect(staggered.map { $0.id } == slice.map { $0.id })
        #expect(FoundationSeeder.staggered(slice, batch: 0, now: now).map { $0.nextReviewAt } == slice.map { $0.nextReviewAt })
    }

    @Test func declaredBeginnerIsSeededBaseConceptsOnlyWithABatchDueOnDayOne() {
        let s = contentStore()
        var engine = PlacementEngine(bank: [])
        engine.declareBeginner()
        s.applyPlacement(engine.result(), isFirstRun: true, now: now)

        let seededConcepts = Set(s.gaps.compactMap { $0.conceptId })
        #expect(seededConcepts == ConceptTaxonomy.baseConceptIds, "base concepts only — no A2 bridge on day one")
        #expect(s.gaps.count == 12 * ConceptTaxonomy.baseConceptIds.count)
        #expect(s.dueNow(at: now).count == 24, "≈ two concepts' worth is due, not the whole curriculum")
        #expect(s.dueNow(at: now).count <= Tuning.foundationSeedBatch + 12)
        #expect(s.upcoming(at: now).count > 0 && s.upcoming(at: now).count < s.gaps.count)
        #expect(!s.hasBridgeContent)
        #expect(s.foundationSeedTotal == ConceptTaxonomy.baseConceptIds.count)
        #expect(s.foundationSeededMastered == 0)
        // Every seeded gap stays practicable for the selector — the stagger shapes
        // urgency, not eligibility.
        #expect(s.gaps.allSatisfy { $0.isPracticable(at: now) })
        #expect(s.selectionRequest(for: .mixed, now: now).mode.isScoped)
    }

    /// Round 6 (firstrun-6-5): Home's "Recommended for You" buckets `store.dueNow`
    /// by category. On day one every one of those cards is a never-seen Foundation
    /// seed, so no bucket may be described as something to "review".
    @Test func everyDayOneDueGapIsNewSoTheHomeRowSaysToLearn() {
        let s = contentStore()
        var engine = PlacementEngine(bank: [])
        engine.declareBeginner()
        s.applyPlacement(engine.result(), isFirstRun: true, now: now)

        let due = s.dueNow(at: now)
        #expect(!due.isEmpty, "placement seeds the first Foundation batch")
        #expect(due.allSatisfy { $0.isNew }, "nothing has been answered on day one")
        for category in GapCategory.allCases {
            let bucket = due.filter { $0.category == category }
            guard !bucket.isEmpty else { continue }
            let line = HomeCopy.gapsToReview(bucket.count, practised: bucket.filter { !$0.isNew }.count)
            #expect(line == "\(bucket.count) to learn", "a day-one bucket must not claim review: \(line)")
        }

        // Once a card has actually been answered the same row switches to review.
        let first = due[0]
        s.recordAnswer(gapId: first.id, correct: true, format: .multipleChoice, firstTry: true, now: now)
        let practised = s.gaps.first { $0.id == first.id }
        #expect(practised?.isNew == false, "an answered gap is no longer new")
        #expect(HomeCopy.gapsToReview(3, practised: 3) == "3 to review")
    }

    @Test func placementSeedsKeepTheirGapsAndMissedHeadwordsAreNotSeededTwice() {
        let s = contentStore()
        // The missed item shares a headword with a Foundation item of a base concept.
        var missed = EngineFixtures.gap("missed", concept: "everyday-vocab", category: .vocabulary)
        missed.frenchWord = "Everyday-Vocab-W3 "
        let result = PlacementResult(vocabBand: 1, grammarBand: 0, estimatedLevel: .A1, isTrueBeginner: false,
                                     masteredConceptIds: ["family-vocab"], missedGaps: [missed],
                                     askedCount: 6, correctCount: 4, missedConceptIds: ["everyday-vocab"],
                                     inferredConceptIds: ["colors-vocab"])
        s.applyPlacement(result, isFirstRun: true, now: now)
        #expect(s.concept("family-vocab")!.isProvisional)
        #expect(s.gaps.first?.id == "missed", "the missed item leads")
        #expect(s.gaps.filter { $0.conceptId == "family-vocab" && $0.sourceType == .foundation }.count == 12,
                "a provisional seed keeps its Foundation gaps — the check-in vehicles (B7)")
        #expect(!s.gaps.contains { $0.frenchWord == "everyday-vocab-w3" }, "the headword the placement captured is not seeded again")
        #expect(s.gaps.filter { $0.conceptId == "everyday-vocab" }.count == 12, "the rest of the concept is still taught")
        #expect(Set(s.gaps.compactMap { $0.conceptId }) == ConceptTaxonomy.baseConceptIds)
    }

    // MARK: D4 — the bridge slice once reading is open

    @Test func bridgeIsSeededOnceWhenReadingOpensAndNeverWhileLocked() {
        let s = contentStore()
        var engine = PlacementEngine(bank: [])
        engine.declareBeginner()
        s.applyPlacement(engine.result(), isFirstRun: true, now: now)
        let baseCount = s.gaps.count
        #expect(s.seedBridgeContentIfNeeded(now: now) == 0, "reading locked → nothing seeded")
        #expect(s.gaps.count == baseCount)

        s.unlockedModalities.insert(LearningModality.reading.rawValue)
        let later = now.addingTimeInterval(20 * day)
        let added = s.seedBridgeContentIfNeeded(now: later)
        #expect(added == 12 * FoundationSeeder.bridgeConceptIds.count)
        #expect(s.hasBridgeContent)
        #expect(Set(s.gaps.compactMap { $0.conceptId }) == ConceptTaxonomy.baseConceptIds.union(FoundationSeeder.bridgeConceptIds))
        let bridgeGaps = s.gaps.filter { FoundationSeeder.bridgeConceptIds.contains($0.conceptId ?? "") }
        #expect(bridgeGaps.filter { $0.nextReviewAt <= later }.count == 24, "the bridge is staggered from the unlock, like the first slice")
        #expect(s.seedBridgeContentIfNeeded(now: later) == 0, "idempotent")
        #expect(s.gaps.count == baseCount + added)
    }

    @Test func straightToReadingRetakeNeverEndsWithZeroGaps() {
        let s = contentStore()
        s.hasCompletedAssessment = true
        s.unlockedModalities.insert(LearningModality.reading.rawValue)
        #expect(s.gaps.isEmpty)
        let result = PlacementResult(vocabBand: 3, grammarBand: 3, estimatedLevel: .B1, isTrueBeginner: false,
                                     masteredConceptIds: [], missedGaps: [], askedCount: 8, correctCount: 8)
        #expect(!s.willEnterFoundation(after: result))
        s.applyPlacement(result, isFirstRun: false, now: now)
        #expect(!s.gaps.isEmpty, "the bridge slice was seeded (D4)")
        #expect(s.hasBridgeContent)
        #expect(!s.gaps.contains { ConceptTaxonomy.baseConceptIds.contains($0.conceptId ?? "") }, "no base slice for an unlocked learner")
        #expect(!s.candidateGapIds(for: .mixed, now: now).isEmpty, "Deck entry points have candidates")
    }

    /// firstrun-4-1 — a retake that bottoms out reports `isTrueBeginner`, but the
    /// retake branch of `applyPlacement` never re-locks reading, resets coverage or
    /// reseeds Foundation. So the results screen must not promise a Foundation
    /// restart: the prediction reads the unlock record first.
    @Test func aBottomedOutRetakeNeverPredictsAFoundationRestart() {
        let s = EngineFixtures.store()
        s.hasCompletedAssessment = true
        s.assessedLevel = .B1
        s.unlockedModalities.insert(LearningModality.reading.rawValue)
        let bottomedOut = PlacementResult(vocabBand: 0, grammarBand: 0, estimatedLevel: .A1, isTrueBeginner: true,
                                          masteredConceptIds: [], missedGaps: [], askedCount: 6, correctCount: 0)
        #expect(!s.willEnterFoundation(after: bottomedOut),
                "an open learner stays open — the retake cannot close reading")
        s.applyPlacement(bottomedOut, isFirstRun: false, now: now)
        #expect(s.assessedLevel == .B1, "and nothing earned was lowered")
        #expect(s.unlockedModalities.contains(LearningModality.reading.rawValue))

        // A learner who has NOT opened reading is still routed to Foundation.
        let fresh = EngineFixtures.store()
        #expect(fresh.willEnterFoundation(after: bottomedOut))
    }

    /// D8 — the assessment screens promise a retake "never lowers what you've
    /// earned": ability and the displayed level are only ever raised by one.
    @Test func retakeOnlyEverRaisesAbilityAndLevel() {
        let s = EngineFixtures.store()
        let strong = PlacementResult(vocabBand: 3, grammarBand: 3, estimatedLevel: .B1, isTrueBeginner: false,
                                     masteredConceptIds: [], missedGaps: [], askedCount: 8, correctCount: 8)
        s.applyPlacement(strong, isFirstRun: true, now: now)
        #expect(s.assessedLevel == .B1)
        #expect(s.abilityTheta > 0)

        // Practice grows ability past the placement estimate…
        s.abilityTheta += 0.5
        let earned = s.abilityTheta
        let shown = s.learnerLevel

        // …and a bad-day retake that places A1 takes none of it away.
        let weak = PlacementResult(vocabBand: 0, grammarBand: 0, estimatedLevel: .A1, isTrueBeginner: false,
                                   masteredConceptIds: [], missedGaps: [], askedCount: 8, correctCount: 2)
        s.applyPlacement(weak, isFirstRun: false, now: now.addingTimeInterval(day))
        #expect(s.abilityTheta == earned, "practice-grown ability survives a weaker retake")
        #expect(s.assessedLevel == .B1, "the displayed level is never demoted by a retake")
        // Profile and the retake intro say a retake "can only raise your level"
        // (UX-27): the level Home and Profile show must not drop either.
        #expect(s.learnerLevel.order >= shown.order, "the shown level never drops after a retake")

        // A stronger retake still raises both.
        let stronger = PlacementResult(vocabBand: 4, grammarBand: 4, estimatedLevel: .B2, isTrueBeginner: false,
                                       masteredConceptIds: [], missedGaps: [], askedCount: 8, correctCount: 8)
        s.applyPlacement(stronger, isFirstRun: false, now: now.addingTimeInterval(2 * day))
        #expect(s.assessedLevel == .B2)
        #expect(s.abilityTheta > earned)
    }

    /// A first run is still authoritative in both directions — it is the only
    /// estimate there is.
    @Test func firstPlacementSetsTheLevelItMeasured() {
        let s = EngineFixtures.store()
        s.abilityTheta = 2.0
        s.placeAsDeclaredBeginner(now: now)
        #expect(s.assessedLevel == .A1 && s.abilityTheta < 0)
    }

    // MARK: firstrun-5-2 — a retake's misses are acted on, not just its wins

    /// The retake promises "anything you miss becomes something to teach". For a
    /// concept the record already holds — which is every base concept after the
    /// first run — the missed gap it builds carries an id the record already has,
    /// so inserting it is a no-op. The miss has to land as EVIDENCE instead: on the
    /// concept, and on the schedule of the material that teaches it.
    @Test func aRetakeMissRecordsEvidenceAndBringsTheConceptsMaterialForward() {
        let s = EngineFixtures.store()
        s.hasCompletedAssessment = true
        let i = s.concepts.firstIndex { $0.id == "definite-articles" }!
        s.concepts[i] = EngineFixtures.mastered("definite-articles")
        s.concepts[i].isProvisional = true
        s.concepts[i].nextCheckInAt = now.addingTimeInterval(20 * day)
        let betaBefore = s.concepts[i].beta
        let alphaBefore = s.concepts[i].alpha
        // Its Foundation items are already in the record, scheduled weeks out by the
        // first run's stagger.
        s.gaps = (0..<4).map {
            EngineFixtures.gap("foundation-definite-articles-\($0)", concept: "definite-articles",
                               due: now.addingTimeInterval(Double(30 + $0) * day))
        }

        // The retake asks it and the learner misses: the gap the assessment builds
        // is the same item, so the additive insert cannot be what saves this.
        let missed = EngineFixtures.gap("foundation-definite-articles-0", concept: "definite-articles", due: now)
        let result = PlacementResult(vocabBand: 2, grammarBand: 2, estimatedLevel: .A2, isTrueBeginner: false,
                                     masteredConceptIds: [], missedGaps: [missed], askedCount: 8, correctCount: 5,
                                     missedConceptIds: ["definite-articles"])
        s.applyPlacement(result, isFirstRun: false, now: now)

        #expect(s.gaps.count == 4, "nothing is duplicated")
        #expect(s.gaps[0].nextReviewAt == now, "the material that teaches it is due now")
        #expect(s.gaps.filter { $0.nextReviewAt <= now }.count == Tuning.placementMissSeedItems,
                "the same dose a first placement seeds for a miss — not the whole concept dumped on one day")
        #expect(s.gaps[0].fsrs?.dueAt == nil || s.gaps[0].fsrs?.dueAt == now, "FSRS and nextReviewAt agree")
        let after = s.concepts.first { $0.id == "definite-articles" }!
        #expect(after.beta > betaBefore, "the miss landed as evidence")
        #expect(after.alpha < alphaBefore, "and the old evidence decayed toward the prior")
        #expect(after.state != .mastered, "a miss on a provisional seed is not still 'mastered'")
        #expect(after.nextCheckInAt == nil, "it is not on the check-in ladder any more — it is teachable")
        #expect(s.dueNow(at: now).map(\.id) == ["foundation-definite-articles-0"])
        // D8 still holds: nothing the learner earned was lowered.
        #expect(s.assessedLevel == .A2 && s.hasCompletedAssessment)
    }

    /// A concept with real, heavy evidence survives one retake miss — but the
    /// verification is pulled forward to now instead of staying weeks out.
    @Test func aRetakeMissOnHeavilyEvidencedMasteryBringsItsCheckInForward() {
        let s = EngineFixtures.store()
        s.hasCompletedAssessment = true
        let i = s.concepts.firstIndex { $0.id == "definite-articles" }!
        s.concepts[i] = EngineFixtures.concept("definite-articles", alpha: 30, beta: 1)
        s.concepts[i].nextCheckInAt = now.addingTimeInterval(30 * day)
        s.concepts[i].checkInIntervalDays = 30
        let result = PlacementResult(vocabBand: 2, grammarBand: 2, estimatedLevel: .A2, isTrueBeginner: false,
                                     masteredConceptIds: [], missedGaps: [], askedCount: 8, correctCount: 7,
                                     missedConceptIds: ["definite-articles"])
        s.applyPlacement(result, isFirstRun: false, now: now)
        let after = s.concepts.first { $0.id == "definite-articles" }!
        #expect(after.state == .mastered, "one miss does not undo a mountain of evidence")
        #expect(after.nextCheckInAt == now, "but it is verified now, not in a month")
    }

    /// firstrun-10-2: mastery earned through ORDINARY practice survives one retake
    /// slip. Thirty correct fill-blank answers settle near the ceiling of an unbroken
    /// weight-1 streak under recency decay (alpha ≈ 13.7 at λ = 0.93); booked at check-in weight, one
    /// retake miss used to drop that to 0.69 — out of mastery — while the retake
    /// screen promised practice outweighs one bad answer.
    @Test func aRetakeMissOnPractisedMasteryKeepsItAndBringsItsCheckInForward() {
        let s = EngineFixtures.store()
        s.hasCompletedAssessment = true
        for k in 0..<30 {
            s.recordConceptAnswer(conceptId: "definite-articles", correct: true, now: now.addingTimeInterval(Double(k) * 3_600))
        }
        let before = s.concepts.first { $0.id == "definite-articles" }!
        #expect(before.state == .mastered && !before.isProvisional, "earned through practice")
        // Below the fixed point of an unbroken weight-1 streak, 1 + 1/(1 − λ) (≈ 15.3 at
        // wave 2's λ = 0.93; it was 7.67 at 0.85, hence the old literal 8).
        #expect(before.alpha < 1 + 1 / (1 - Tuning.evidenceRecency),
                "an ordinary weight-1 history, not an unreachable one (alpha \(before.alpha))")
        let result = PlacementResult(vocabBand: 2, grammarBand: 2, estimatedLevel: .A2, isTrueBeginner: false,
                                     masteredConceptIds: [], missedGaps: [], askedCount: 8, correctCount: 7,
                                     missedConceptIds: ["definite-articles"])
        s.applyPlacement(result, isFirstRun: false, now: now.addingTimeInterval(2 * day))
        let after = s.concepts.first { $0.id == "definite-articles" }!
        #expect(after.beta > before.beta, "the slip is still evidence")
        #expect(after.state == .mastered, "one slip does not undo ordinary practice (mastery \(after.mastery))")
        #expect(after.nextCheckInAt == now.addingTimeInterval(2 * day), "the next graded check-in decides")
    }

    // MARK: firstrun-5-3 — "Due now" never counts what no lesson can offer

    /// A Foundation item of a concept whose prerequisite is not mastered can never
    /// be selected (`ConceptSelector.isPracticable`), so counting it as due promised
    /// a lesson that would open on "Nothing is ready to practice" — for weeks, since
    /// nothing about the item changes until the prerequisite is mastered.
    @Test func dueNowExcludesPrerequisiteBlockedFoundationItems() {
        let s = EngineFixtures.store()
        // `plurals` needs `noun-gender`; neither has been observed.
        let blocked = EngineFixtures.gap("blocked", concept: "plurals", due: now)
        let blockedSoon = EngineFixtures.gap("blocked-soon", concept: "plurals", due: now.addingTimeInterval(day))
        let open = EngineFixtures.gap("open", concept: "noun-gender", due: now)
        let captured = EngineFixtures.gap("captured", concept: "plurals", due: now, sourceType: .reading)
        s.gaps = [blocked, blockedSoon, open, captured]

        let selector = ConceptSelector(store: s)
        #expect(!selector.isPracticable(blocked, at: now), "the selector will not offer it")
        #expect(selector.isPracticable(captured, at: now), "a word the learner met is theirs to practice (E2)")

        #expect(Set(s.dueNow(at: now).map(\.id)) == ["open", "captured"])
        #expect(s.upcoming(at: now).isEmpty, "and it is not 'coming up' either")
        #expect(s.blockedByPrerequisite(at: now).map(\.id) == ["blocked"], "it is surfaced honestly instead")
        #expect(s.isPrerequisiteBlocked(blocked) && !s.isPrerequisiteBlocked(captured))
        #expect(!s.isPrerequisiteBlocked(open))

        // Once the prerequisite is mastered the item is practicable — and counted.
        let i = s.concepts.firstIndex { $0.id == "noun-gender" }!
        s.concepts[i] = EngineFixtures.mastered("noun-gender")
        #expect(selector.isPracticable(blocked, at: now))
        #expect(Set(s.dueNow(at: now).map(\.id)) == ["open", "captured", "blocked"])
        #expect(s.upcoming(at: now).map(\.id) == ["blocked-soon"])
        #expect(s.blockedByPrerequisite(at: now).isEmpty)
    }

    // MARK: D13 — due now / coming up

    /// The concept behind these items is `definite-articles`: it has no
    /// prerequisites, so nothing here is prerequisite-blocked and every item's
    /// schedule is the only thing being tested (firstrun-5-3 covers the blocked case).
    @Test func dueNowAndUpcomingAreDisjointAndExcludeProbes() {
        let s = EngineFixtures.store()
        var probe = EngineFixtures.gap("probe", concept: "definite-articles", due: now.addingTimeInterval(-day))
        probe.isProbe = true
        var masteredDue = EngineFixtures.gap("mastered-due", concept: "definite-articles", due: now.addingTimeInterval(-day),
                                             consecutiveCorrect: 5, reviewCount: 5, mastered: now.addingTimeInterval(-10 * day))
        masteredDue.fsrs = EngineFixtures.freshFsrs(at: now.addingTimeInterval(-day))
        var masteredSoon = EngineFixtures.gap("mastered-soon", concept: "definite-articles", due: now.addingTimeInterval(2 * day),
                                              consecutiveCorrect: 5, reviewCount: 5, mastered: now.addingTimeInterval(-10 * day))
        masteredSoon.fsrs = EngineFixtures.freshFsrs(at: now.addingTimeInterval(2 * day))
        masteredSoon.fsrs?.stability = 365   // recall stays high: not due for a check yet
        s.gaps = [
            // Answered before (so a real review), three days overdue: past the old 24 h window.
            EngineFixtures.gap("overdue", concept: "definite-articles", due: now.addingTimeInterval(-3 * day),
                               consecutiveCorrect: 1, reviewCount: 2),
            // Never answered: listed by `dueNow`, but not a review (engine audit B6/B8).
            EngineFixtures.gap("today", concept: "definite-articles", due: now),
            EngineFixtures.gap("soon", concept: "definite-articles", due: now.addingTimeInterval(2 * day)),
            EngineFixtures.gap("edge", concept: "definite-articles", due: now.addingTimeInterval(Tuning.upcomingWindowDays * day)),
            EngineFixtures.gap("later", concept: "definite-articles", due: now.addingTimeInterval(5 * day)),
            probe, masteredDue, masteredSoon,
        ]
        let due = Set(s.dueNow(at: now).map { $0.id })
        let up = Set(s.upcoming(at: now).map { $0.id })
        #expect(due == ["overdue", "today", "mastered-due"])
        #expect(up == ["soon", "edge", "mastered-soon"])
        #expect(due.isDisjoint(with: up))
        #expect(!due.contains("probe") && !up.contains("probe") && !up.contains("later"))
        // The list agrees with the older schedule views it replaces. `dueGaps` is the reviews:
        // answered and due however long overdue (engine audit B8 dropped the 24 h window, so
        // `criticalGaps` is no longer a separate slice of it); never-answered items are listed
        // by `dueNow` but are not reviews, and the count `dueNowCount` leaves them out too.
        let neverAnswered = s.dueNow(at: now).filter(\.isNew)
        #expect(s.dueGaps(at: now).map(\.id) == ["overdue"], "answered and due, 3 days overdue is still a review")
        #expect(neverAnswered.map(\.id) == ["today"])
        #expect(due.count == s.dueGaps(at: now).count + neverAnswered.count + s.dueMasteredGaps(at: now).count)
        #expect(s.dueNowCount(at: now) == due.count - neverAnswered.count)
        // What a category card counts is what its tap practises: the `.dueInCategory`
        // scope pools exactly the category's "Due now" gaps, mastered checks included.
        #expect(Set(s.candidateGapIds(for: .dueInCategory(.grammar), now: now)) == due)
        #expect(s.candidateGapIds(for: .dueInCategory(.grammar), now: now).contains("mastered-due"))
        #expect(s.candidateGapIds(for: .dueInCategory(.vocabulary), now: now).isEmpty)
    }

    /// Gap Map (round 3): a category whose only due items are mastery checks shows
    /// "N due now" while its `active` count is 0. The tap must start those checks,
    /// not tell the learner the category is empty.
    @Test func aCategoryWhoseOnlyDueItemsAreMasteryChecksIsStillStartable() {
        let s = EngineFixtures.store()
        // The concept behind them is mastered too — a learner only gets here by
        // having answered it, so it is never a never-observed (blocked) concept.
        let idx = s.concepts.firstIndex { $0.id == "negation" }!
        s.concepts[idx] = EngineFixtures.mastered("negation", category: s.concepts[idx].category,
                                                  level: s.concepts[idx].cefrLevel,
                                                  prerequisites: s.concepts[idx].prerequisites)
        var masteredDue = EngineFixtures.gap("mastered-due", concept: "negation", due: now.addingTimeInterval(-day),
                                             consecutiveCorrect: 5, reviewCount: 5, mastered: now.addingTimeInterval(-10 * day))
        masteredDue.fsrs = EngineFixtures.freshFsrs(at: now.addingTimeInterval(-day))
        s.gaps = [masteredDue]
        #expect(s.gaps(in: .grammar).isEmpty, "the card's 'active' count is 0")
        #expect(s.dueNow(at: now).count == 1, "and it still says 1 due now")
        #expect(s.candidateGapIds(for: .category(.grammar), now: now).isEmpty,
                "the plain category scope has nothing — this is why the tap used to dead-end")
        #expect(s.candidateGapIds(for: .dueInCategory(.grammar), now: now) == ["mastered-due"])
        #expect(LessonPipeline(store: s).outcome(for: .dueInCategory(.grammar), now: now).lesson != nil,
                "the badge's own pool starts a lesson")
    }

    // MARK: B4 — the New retention scope

    @Test func newRetentionScopeListsNeverReviewedGapsInDueOrder() {
        let s = EngineFixtures.store()
        s.gaps = [
            EngineFixtures.gap("second", concept: "negation", due: now.addingTimeInterval(day)),
            EngineFixtures.gap("reviewed", concept: "negation", due: now, reviewCount: 2, lastReviewed: now.addingTimeInterval(-day)),
            EngineFixtures.gap("first", concept: "negation", due: now),
        ]
        var probe = EngineFixtures.gap("probe", concept: "negation", due: now)
        probe.isProbe = true
        s.gaps.append(probe)
        #expect(RetentionBucket.allCases.contains(.new) && RetentionBucket.new.label == "New")
        #expect(s.retention(at: now).new.map { $0.id }.sorted() == ["first", "second"])
        #expect(s.candidateGapIds(for: .retention(.new), now: now) == ["first", "second"])
        #expect(s.selectionRequest(for: .retention(.new), now: now).scopeName == "New")
    }

    // MARK: firstrun-2-1 — a missed probe never becomes a cloze-stem card

    @Test func aMissedContentProbeSeedsARealHeadwordNeverTheClozeStem() throws {
        let store = EngineFixtures.store()
        let concept = try #require(store.concepts.first { $0.id == "definite-articles" })
        // The shape the shipped content really has: the prompt is a stem and the
        // answer is the token that fills it.
        let probe = FoundationProbeContent(fr: "___ gare", en: "la", ex: "La gare est fermée.",
                                           exEn: "The station is closed.", options: ["le", "les", "un"])
        let asked = try #require(AssessmentService.questions(fromProbes: [probe], for: concept).first)
        #expect(asked.isProbe, "a content probe is marked as one")
        #expect(asked.french == "___ gare" && asked.english == "la")

        let item = FoundationItemContent(fr: "la gare", en: "the station", note: "feminine noun",
                                         ex: "Je vais à la gare.", exEn: "I am going to the station.",
                                         blank: "la gare")
        let seeded = AssessmentService.gaps(forMissed: [asked], now: now,
                                            items: { $0 == concept.id ? [item] : [] })
        #expect(seeded.count == Tuning.placementMissSeedItems)
        let gap = try #require(seeded.first)
        #expect(gap.frenchWord == "la gare" && gap.englishTranslation == "the station",
                "a card is a headword and its meaning, never the stem and its missing token")
        #expect(!gap.frenchWord.contains("___"))
        #expect(gap.conceptId == concept.id && gap.difficulty == .hard)
        #expect(gap.nextReviewAt == now && gap.fsrs?.dueAt == now, "a missed item is due from day one")
        #expect(gap.blankForm == "la gare" && gap.isTestable)
        #expect(gap.id == "foundation-\(concept.id)-0", "the id the Foundation slice would give the same item")

        // No content for the concept → nothing is seeded; a stem card is never the
        // fallback. The concept is still in `missedConceptIds`, so Foundation teaches it.
        #expect(AssessmentService.gaps(forMissed: [asked], now: now, items: { _ in [] }).isEmpty)
        // Two missed probes on one concept seed it once, not twice.
        #expect(AssessmentService.gaps(forMissed: [asked, asked], now: now,
                                       items: { $0 == concept.id ? [item] : [] }).count == Tuning.placementMissSeedItems)

        // A hand-bank item IS a headword pair and is still seeded as itself.
        let hand = question(1, .vocabulary, "everyday-vocab", 0)
        #expect(!hand.isProbe)
        let handGaps = AssessmentService.gaps(forMissed: [hand], now: now, items: { _ in [] })
        #expect(handGaps.count == 1 && handGaps[0].frenchWord == "everyday-vocab-fr0")
    }

    // MARK: firstrun-11-5 / firstrun-11-8 — a missed hand item seeds its concept's content item

    /// A missed hand item whose concept's content holds the same headword is seeded
    /// as THAT content item: the taxonomy category and level, the blank, the stable
    /// content id and the content difficulty. The hand-built card used to stand in
    /// for it under "Vocabulary", with no blank or content id.
    @Test func aMissedHandItemSeedsItsConceptsContentItem() throws {
        let hand = try #require(AssessmentService.bank.first { $0.french == "bonjour" })
        #expect(!hand.isProbe && hand.category == .vocabulary && hand.conceptId == "greetings-politeness")
        let concept = try #require(ConceptTaxonomy.seed().first { $0.id == "greetings-politeness" })
        let other = FoundationItemContent(id: "greetings-politeness.2", fr: "bonsoir", en: "good evening",
                                          note: "", ex: "Bonsoir !", exEn: "Good evening!", blank: "Bonsoir")
        let item = FoundationItemContent(id: "greetings-politeness.1", fr: "bonjour", en: "hello",
                                         note: "The default daytime greeting.", ex: "Bonjour !", exEn: "Hello!", blank: "Bonjour")
        let seeded = AssessmentService.gaps(forMissed: [hand], now: now,
                                            items: { $0 == concept.id ? [other, item] : [] })
        #expect(seeded.count == 1)
        let gap = try #require(seeded.first)
        #expect(gap.frenchWord == "bonjour" && gap.conceptId == concept.id)
        #expect(gap.category == concept.category && gap.category != .vocabulary, "files under its concept's category")
        #expect(gap.cefrLevel == concept.cefrLevel)
        #expect(gap.contentItemId == "greetings-politeness.1" && gap.id == "foundation-\(concept.id)-1",
                "the content item and the id the Foundation slice would give it")
        #expect(gap.blankForm == "Bonjour", "a fill-blank like any content card")
        #expect(gap.difficulty == .hard && gap.nextReviewAt == now)
        #expect(gap.irtDifficulty == FoundationContentLoader.irtDifficulty(level: concept.cefrLevel, difficulty: .hard))
    }

    /// With no content item for the headword the hand-built card is the fallback, but
    /// it still files under its concept's category and level and takes the content
    /// difficulty formula (firstrun-11-8: `band * 0.6 - 0.8` set an A1 card 0.5
    /// above the identical content card).
    @Test func aHandFallbackCardUsesTheConceptAndTheContentDifficulty() throws {
        let cafard = try #require(AssessmentService.bank.first { $0.french == "avoir le cafard" })
        let idioms = try #require(ConceptTaxonomy.seed().first { $0.id == cafard.conceptId })
        let gap = try #require(AssessmentService.gaps(forMissed: [cafard], now: now, items: { _ in [] }).first)
        #expect(gap.category == idioms.category && gap.cefrLevel == idioms.cefrLevel)
        #expect(gap.irtDifficulty == FoundationContentLoader.irtDifficulty(level: idioms.cefrLevel, difficulty: .hard))
        #expect(gap.contentItemId == nil)

        let hand = question(1, .vocabulary, "everyday-vocab", 0)
        let a1 = try #require(AssessmentService.gaps(forMissed: [hand], now: now, items: { _ in [] }).first)
        #expect(a1.irtDifficulty == Tuning.foundationIrtDifficulty(for: .A1) + Tuning.irtHardBump,
                "an A1 hand card is exactly as hard as an A1 content card marked hard")
    }

    /// Every hand item that survives in the shipped bank and whose headword its
    /// concept's content holds (bonjour, du coup, avoir le cafard among them) is
    /// seeded as that content item; the rest fall back to a hand card that still
    /// files under its concept.
    @Test func theShippedHandItemsSeedTheirContentItems() throws {
        guard let url = shippedContentURL() else {
            print("[PlacementFlowTests] FoundationContent.json not reachable from this host — skipping the shipped hand-item check")
            return
        }
        let file = try FoundationContentLoader.load(from: url)
        let store = EngineFixtures.store()
        let hand = AssessmentService.placementBank(concepts: store.concepts, probes: { FoundationContentLoader.probes(for: $0, in: file) })
            .filter { !$0.isProbe }
        for word in ["bonjour", "du coup", "avoir le cafard"] {
            #expect(hand.contains { $0.french == word }, "\(word) is still a hand item in the shipped bank")
        }
        var fromContent = Set<String>()
        for q in hand {
            let concept = try #require(ConceptTaxonomy.seed().first { $0.id == q.conceptId })
            let key = FoundationSeeder.headwordKey(q.french)
            let hasItem = FoundationContentLoader.items(for: concept.id, in: file).contains { FoundationSeeder.headwordKey($0.fr) == key }
            let gap = try #require(AssessmentService.gaps(forMissed: [q], now: now,
                                                          items: { FoundationContentLoader.items(for: $0, in: file) }).first)
            #expect((gap.contentItemId != nil) == hasItem, "\(q.french): seeded from content exactly when content holds it")
            #expect(gap.category == concept.category && gap.cefrLevel == concept.cefrLevel, "\(q.french)")
            if hasItem { fromContent.insert(q.french) }
        }
        #expect(fromContent.isSuperset(of: ["bonjour", "du coup", "avoir le cafard"]), "\(fromContent)")
    }

    @Test func firstRunFromTheShippedBankSeedsOnlyRealHeadwords() throws {
        guard let url = shippedContentURL() else {
            print("[PlacementFlowTests] FoundationContent.json not reachable from this host — skipping the shipped-seed check")
            return
        }
        let file = try FoundationContentLoader.load(from: url)
        let s = EngineFixtures.store()
        s.foundationContent = { when in FoundationContentLoader.gaps(from: file, now: when) }
        let bank = AssessmentService.placementBank(concepts: s.concepts,
                                                   probes: { FoundationContentLoader.probes(for: $0, in: file) })
        // A beginner who holds only the easiest words: they miss real (grammar) probes.
        // (This learner used to be "every band-1 item"; since firstrun-10-1 the bank
        // has band-2 vocabulary, and that learner's upward misses are now hand items,
        // so they never reach the probe this test needs to see missed.)
        var engine = PlacementEngine(bank: bank, seed: 7)
        _ = run(&engine) { $0.band <= 1 && $0.category == .vocabulary }
        #expect(engine.missed.contains { $0.isProbe }, "the staircase did miss at least one probe")
        let result = engine.result(items: { FoundationContentLoader.items(for: $0, in: file) })
        s.applyPlacement(result, isFirstRun: true, now: now)

        let headwords = Set(file.skills.flatMap { $0.items.map { $0.fr } })
        for gap in s.gaps {
            #expect(!gap.frenchWord.contains("___"), "\(gap.frenchWord): a cloze stem reached the deck")
            #expect(!gap.englishTranslation.contains("___"))
            if gap.id.hasPrefix("foundation-") {
                #expect(headwords.contains(gap.frenchWord), "\(gap.frenchWord) is not a content headword")
            }
        }
        #expect(Set(s.gaps.map { $0.id }).count == s.gaps.count, "no item is seeded twice")
        #expect(Set(s.gaps.map { FoundationSeeder.headwordKey($0.frenchWord) }).count == s.gaps.count)
    }

    // MARK: D11 — weekly goal

    @Test func weeklyGoalCountsDaysWithACompletedLessonThisWeek() {
        let s = EngineFixtures.store()
        #expect(s.weeklyGoalProgress(now: now) == nil, "no goal → nothing to render")
        s.setPreferences(UserPreferences(modalities: [.reading], timeBudget: .standard, daysPerWeekGoal: 5))
        #expect(s.weeklyGoalProgress(now: now)! == (done: 0, goal: 5))
        let week = s.calendar.dateInterval(of: .weekOfYear, for: now)!
        let dayOne = week.start.addingTimeInterval(6 * 3600)
        let dayTwo = s.calendar.date(byAdding: .day, value: 1, to: dayOne)!
        let lastWeek = s.calendar.date(byAdding: .day, value: -1, to: week.start)!
        for when in [dayOne, dayOne, dayTwo, lastWeek] {
            s.completeLesson(targetConceptId: nil, isCapstone: false, now: when)
        }
        let progress = s.weeklyGoalProgress(now: now)!
        #expect(progress.done == 2 && progress.goal == 5, "two days this week; two lessons on one day are one day; last week does not count")
        #expect(Tuning.weeklyGoalChoices.contains(5))

        // firstrun-4-5 — the goal counts days with a LESSON while the streak grid
        // beside it counts days practised, so the row states its own rule.
        #expect(HomeCopy.weeklyGoalTitle(met: false) == "Weekly goal · days with a lesson")
        #expect(HomeCopy.weeklyGoalTitle(met: true) == "Weekly goal met · days with a lesson")
        #expect(HomeCopy.weeklyGoalValue(done: progress.done, goal: progress.goal) == "2 of 5 days this week")
    }

    /// A learner who answers correctly but abandons every lesson practises on days
    /// the goal does not count — the two numbers really can disagree, which is why
    /// the goal row has to name its rule.
    @Test func practisedDaysAndGoalDaysAreDifferentCounts() {
        let s = EngineFixtures.store()
        s.setPreferences(UserPreferences(modalities: [.reading], timeBudget: .standard, daysPerWeekGoal: 5))
        let week = s.calendar.dateInterval(of: .weekOfYear, for: now)!
        let day1 = week.start.addingTimeInterval(6 * 3600)
        s.masteryDays.insert(s.dayKey(day1))
        s.completeLesson(targetConceptId: nil, isCapstone: false, abandoned: true, answered: 3, now: day1)
        #expect(s.practisedOn(day1), "a correct answer marks the day practised")
        #expect(s.weeklyGoalProgress(now: now)!.done == 0, "an abandoned lesson is not a goal day")
    }

    // MARK: D10 — Foundation progress counts seeded concepts

    @Test func foundationProgressCountsSeededBaseConceptsWithVerifiedMastery() {
        let s = EngineFixtures.store()
        #expect(s.foundationSeedTotal == ConceptTaxonomy.baseConceptIds.count, "nothing seeded yet → every base concept")
        s.gaps = EngineFixtures.foundationGaps(for: s.concepts.filter { ["negation", "questions", "imparfait"].contains($0.id) }, perConcept: 2)
        #expect(s.foundationSeedConceptIds == ["negation", "questions"], "only seeded BASE concepts, in taxonomy order")
        #expect(s.foundationSeedTotal == 2 && s.foundationSeededMastered == 0)
        let idx = s.concepts.firstIndex { $0.id == "negation" }!
        s.concepts[idx] = EngineFixtures.mastered("negation", level: .A1)
        #expect(s.foundationSeededMastered == 1)
        s.concepts[idx].isProvisional = true
        #expect(s.foundationSeededMastered == 0, "a provisional seed is not progress")
        #expect(s.foundationSeededMastered <= s.foundationMastered || s.foundationMastered == 0)
    }

    // MARK: firstrun-11-2 — the placement copy promises only what the routing does

    /// Inferred base concepts rank first as targets and a missed concept above them
    /// waits behind its prerequisites, so neither the intro nor the balanced result
    /// may promise to teach "only what you don't already know" or to target "exactly
    /// the spots you slipped on".
    @Test func placementCopyDoesNotPromiseTargetingTheRoutingDoesNotRun() {
        let intro = HomeCopy.placementIntro(isFirstRun: true)
        #expect(!intro.contains("only teach"), "\(intro)")
        #expect(intro == "A few quick questions that adapt to you. We'll set your starting point and focus your lessons from there.")
        let balanced = HomeCopy.placementBlurb(isFirstRun: true, isTrueBeginner: false, leadingCategory: nil)
        #expect(!balanced.contains("exactly"), "\(balanced)")
        #expect(balanced == "A balanced foundation. We'll build the basics first and come back to what you missed.")
        // The other branches keep their wording.
        #expect(HomeCopy.placementIntro(isFirstRun: false) == "A short retake — it can only raise your level.")
        #expect(HomeCopy.placementBlurb(isFirstRun: true, isTrueBeginner: true, leadingCategory: nil).hasPrefix("No worries"))
        #expect(HomeCopy.placementBlurb(isFirstRun: false, isTrueBeginner: false, leadingCategory: .grammar)
                == "Your level was not lowered, and anything you missed has been added to your lessons.")
        #expect(HomeCopy.placementBlurb(isFirstRun: true, isTrueBeginner: false, leadingCategory: .vocabulary).hasPrefix("Your vocabulary is ahead"))
        #expect(HomeCopy.placementBlurb(isFirstRun: true, isTrueBeginner: false, leadingCategory: .grammar).hasPrefix("Your grammar is ahead"))
    }
}
