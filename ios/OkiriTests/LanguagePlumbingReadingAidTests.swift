import Foundation
import Testing
@testable import Okiri

@MainActor
struct LanguagePlumbingReadingAidTests {
    private let now = EngineFixtures.now
    private let conceptId = "synthetic-reading-unit"
    // From synthetic-r1 (source-text-span-v1), UTF-16 [5, 9).
    // Both the cue and its supplied reading are engineering fixtures.
    private let koreanSource = "\u{1112}\u{1161}\u{11AB}글"

    @Test func qualifiedReadingFadesCanBeRevealedAndReturnsOnSlip() throws {
        let store = AppStore(persistence: nil, languageRegistry: [.french, .synthetic("ko")], allowsSyntheticLanguages: true)
        #expect(store.switchTargetLanguage(to: "ko", now: now))
        store.concepts.append(EngineFixtures.concept(conceptId, category: .vocabulary))
        let aid = ScriptReadingAid(targetLanguageCode: "ko", conceptId: conceptId, sourceText: koreanSource,
                                   reading: "hangeul")
        #expect(aid.presentation(for: koreanSource, in: store) == .shown("hangeul"))

        for _ in 0..<8 {
            store.recordConceptAnswer(conceptId: conceptId, correct: true, evidence: [.recognition, .recall], now: now)
        }
        #expect(store.concept(conceptId)?.meetsEarnLine == true)
        #expect(aid.presentation(for: koreanSource, in: store) == .shown("hangeul"), "one day does not qualify")

        let nextDay = now.addingTimeInterval(EngineFixtures.day)
        store.recordConceptAnswer(conceptId: conceptId, correct: true, untested: true, evidence: [.recognition], now: nextDay)
        #expect(aid.presentation(for: koreanSource, in: store) == .shown("hangeul"), "untested evidence does not qualify")
        store.recordConceptAnswer(conceptId: conceptId, correct: true, evidence: [.recognition], now: nextDay)
        let evidence = try #require(store.concept(conceptId))
        let faded = aid.presentation(for: koreanSource, in: store)
        #expect(faded == .faded("hangeul"))
        #expect(faded.visibleReading(revealed: false) == nil)
        #expect(faded.visibleReading(revealed: true) == "hangeul")
        #expect(store.concept(conceptId) == evidence, "reveal leaves graded evidence alone")

        let otherId = "synthetic-other-reading-unit"
        store.concepts.append(EngineFixtures.concept(otherId, category: .vocabulary))
        EngineFixtures.prove(store, otherId, from: now)
        let otherAid = ScriptReadingAid(targetLanguageCode: "ko", conceptId: otherId, sourceText: "글", reading: "geul")
        for miss in 1...Tuning.masterySlipMinAnswers {
            store.recordConceptAnswer(conceptId: conceptId, correct: false, isCheckIn: true, now: nextDay)
            if miss < Tuning.masterySlipMinAnswers {
                #expect(aid.presentation(for: koreanSource, in: store) == faded)
            }
        }
        #expect(aid.presentation(for: koreanSource, in: store) == .returned("hangeul"))
        #expect(otherAid.presentation(for: "글", in: store) == .faded("geul"))
    }

    @Test func sameAccountKeepsAidHistoryPerTargetAcrossSwitchAndRelaunch() throws {
        let scratch = ScratchDefaults()
        let registry: [TargetLanguageConfig] = [.french, .synthetic("ko")]
        let store = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        let frenchAid = ScriptReadingAid(targetLanguageCode: "fr", conceptId: conceptId, sourceText: "l’école",
                                         reading: "test reading fr")
        let koreanAid = ScriptReadingAid(targetLanguageCode: "ko", conceptId: conceptId, sourceText: koreanSource,
                                         reading: "hangeul")
        store.concepts.append(EngineFixtures.concept(conceptId, category: .vocabulary))
        EngineFixtures.prove(store, conceptId, from: now)
        let frenchEvidence = try #require(store.concept(conceptId))
        #expect(frenchAid.presentation(for: "l’école", in: store) == .faded("test reading fr"))
        #expect(koreanAid.presentation(for: koreanSource, in: store) == .unavailable)

        #expect(store.switchTargetLanguage(to: "ko", now: now))
        #expect(store.concept(conceptId) == nil, "first Korean entry has no French evidence")
        store.concepts.append(EngineFixtures.concept(conceptId, category: .vocabulary))
        #expect(koreanAid.presentation(for: koreanSource, in: store) == .shown("hangeul"))
        #expect(frenchAid.presentation(for: "l’école", in: store) == .unavailable)
        EngineFixtures.prove(store, conceptId, from: now)
        store.save(pushToCloud: false)
        store.flush()

        let relaunched = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(relaunched.activeLanguageCode == "ko")
        #expect(koreanAid.presentation(for: koreanSource, in: relaunched) == .faded("hangeul"))
        #expect(relaunched.switchTargetLanguage(to: "fr", now: now))
        #expect(relaunched.concept(conceptId) == frenchEvidence)
        #expect(frenchAid.presentation(for: "l’école", in: relaunched) == .faded("test reading fr"))
    }

    @Test func authoredExamplePassesItsExactReadingThroughTheFeedBuilder() throws {
        let store = AppStore(persistence: nil, languageRegistry: [.french, .synthetic("ko")], allowsSyntheticLanguages: true)
        #expect(store.switchTargetLanguage(to: "ko", now: now))
        store.concepts.append(EngineFixtures.concept(conceptId, category: .vocabulary))
        store.gaps = (0..<5).map { EngineFixtures.gap("reading-gap-\($0)", concept: conceptId, category: .vocabulary) }

        var annotation = ["targetLanguageCode": "ko", "conceptId": conceptId,
                          "sourceText": koreanSource, "reading": "hangeul"]
        let valid = try authoredLesson(reading: annotation, in: store)
        let source = try #require(valid.exampleFrench)
        #expect(source.utf16.elementsEqual(koreanSource.utf16))
        #expect(valid.exampleReadingAid?.presentation(for: source, in: store) == .shown("hangeul"))

        annotation["sourceText"] = "한글"
        let stale = try authoredLesson(reading: annotation, in: store)
        #expect(stale.exampleFrench?.utf16.elementsEqual(koreanSource.utf16) == true)
        #expect(stale.exampleReadingAid?.presentation(for: source, in: store) == .unavailable,
                "canonical equivalence cannot rebind an annotation to edited source text")

        for optionalReading in [nil, ["reading": "incomplete annotation"]] {
            let sourceOnly = try authoredLesson(reading: optionalReading, in: store)
            #expect(sourceOnly.exampleReadingAid == nil)
            #expect(sourceOnly.exampleFrench?.utf16.elementsEqual(koreanSource.utf16) == true)
        }
        #expect(ScriptReadingAidPresentation.unavailable.visibleReading(revealed: true) == nil)
    }

    private func authoredLesson(reading: [String: String]?, in store: AppStore) throws -> FeedMicroLesson {
        var example: [String: Any] = ["fr": koreanSource, "en": "Synthetic cue"]
        example["reviewedReading"] = reading
        let teaching: [String: Any] = ["rule": "Synthetic rule", "examples": [example]]
        let skill: [String: Any] = ["id": conceptId, "category": "vocabulary", "teaching": teaching, "items": []]
        let bytes = try JSONSerialization.data(withJSONObject: ["version": 2, "skills": [skill]])
        let content = try FoundationContentLoader.decode(bytes)
        var rng = LessonRandom(seed: 5)
        let lessons = store.feedMicroLessons(limit: 1, now: now, proving: [conceptId],
                                            teaching: { FoundationContentLoader.teaching(for: $0, in: content) },
                                            rng: &rng)
        return try #require(lessons.first)
    }
}
