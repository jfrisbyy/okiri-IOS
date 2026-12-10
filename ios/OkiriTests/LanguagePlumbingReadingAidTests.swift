import Foundation
import Testing
@testable import Okiri

@MainActor
struct LanguagePlumbingReadingAidTests {
    private let now = EngineFixtures.now
    private let conceptId = "synthetic-reading-unit"
    // Synthetic cue with a decomposed accent and Hangul, an emoji, and mixed directionality.
    private let koreanSource = "e\u{0301}😀 \u{1112}\u{1161}\u{11AB}글 العربية 12"

    @Test func qualifiedReadingFadesCanBeRevealedAndReturnsOnSlip() throws {
        let store = AppStore(persistence: nil, languageRegistry: [.french, .synthetic("ko")], allowsSyntheticLanguages: true)
        #expect(store.switchTargetLanguage(to: "ko", now: now))
        store.concepts.append(EngineFixtures.concept(conceptId, category: .vocabulary))
        let cue = SourceTextCue(reference: reference(), text: koreanSource)
        let aid = ScriptReadingAid(reference: cue.reference, targetLanguageCode: "ko", conceptId: conceptId, sourceText: cue.text,
                                   reading: "hangeul")
        #expect(aid.presentation(for: cue, conceptId: conceptId, in: store) == .shown("hangeul"))

        // Enough answers for the earn line's floor (`Tuning.masteryEarnMinObservations`).
        for _ in 0..<Int(Tuning.masteryEarnMinObservations) {
            store.recordConceptAnswer(conceptId: conceptId, correct: true, evidence: [.recognition, .recall], now: now)
        }
        #expect(store.concept(conceptId)?.meetsEarnLine == true)
        #expect(aid.presentation(for: cue, conceptId: conceptId, in: store) == .shown("hangeul"), "one day does not qualify")

        let nextDay = now.addingTimeInterval(EngineFixtures.day)
        store.recordConceptAnswer(conceptId: conceptId, correct: true, untested: true, evidence: [.recognition], now: nextDay)
        #expect(aid.presentation(for: cue, conceptId: conceptId, in: store) == .shown("hangeul"), "untested evidence does not qualify")
        store.recordConceptAnswer(conceptId: conceptId, correct: true, evidence: [.recognition], now: nextDay)
        let evidence = try #require(store.concept(conceptId))
        let faded = aid.presentation(for: cue, conceptId: conceptId, in: store)
        #expect(faded == .faded("hangeul"))
        #expect(faded.visibleReading(revealed: false) == nil)
        #expect(faded.visibleReading(revealed: true) == "hangeul")
        #expect(faded.visibleReading(revealed: false) == nil, "hiding leaves the reading available for another tap")
        #expect(cue.text.utf16.elementsEqual(koreanSource.utf16))
        #expect(store.concept(conceptId) == evidence, "reveal leaves graded evidence alone")

        let otherId = "synthetic-other-reading-unit"
        store.concepts.append(EngineFixtures.concept(otherId, category: .vocabulary))
        EngineFixtures.prove(store, otherId, from: now)
        let otherCue = SourceTextCue(reference: reference(cueId: "cue-2"), text: "글")
        let otherAid = ScriptReadingAid(reference: otherCue.reference, targetLanguageCode: "ko", conceptId: otherId,
                                        sourceText: otherCue.text, reading: "geul")
        for miss in 1...Tuning.masterySlipMinAnswers {
            store.recordConceptAnswer(conceptId: conceptId, correct: false, isCheckIn: true, now: nextDay)
            if miss < Tuning.masterySlipMinAnswers {
                #expect(aid.presentation(for: cue, conceptId: conceptId, in: store) == faded)
            }
        }
        #expect(aid.presentation(for: cue, conceptId: conceptId, in: store) == .returned("hangeul"))
        #expect(otherAid.presentation(for: otherCue, conceptId: otherId, in: store) == .faded("geul"))
    }

    @Test func sameAccountKeepsAidHistoryPerTargetAcrossSwitchAndRelaunch() throws {
        let scratch = ScratchDefaults()
        let registry: [TargetLanguageConfig] = [.french, .synthetic("ko")]
        let store = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        let frenchCue = SourceTextCue(reference: reference(target: "fr", source: "fr"), text: "l’école")
        let koreanCue = SourceTextCue(reference: reference(), text: koreanSource)
        let frenchAid = ScriptReadingAid(reference: frenchCue.reference, targetLanguageCode: "fr",
                                         conceptId: conceptId, sourceText: frenchCue.text,
                                         reading: "test reading fr")
        let koreanAid = ScriptReadingAid(reference: koreanCue.reference, targetLanguageCode: "ko",
                                         conceptId: conceptId, sourceText: koreanCue.text, reading: "hangeul")
        store.concepts.append(EngineFixtures.concept(conceptId, category: .vocabulary))
        EngineFixtures.prove(store, conceptId, from: now)
        let frenchEvidence = try #require(store.concept(conceptId))
        #expect(frenchAid.presentation(for: frenchCue, conceptId: conceptId, in: store) == .faded("test reading fr"))
        #expect(koreanAid.presentation(for: koreanCue, conceptId: conceptId, in: store) == .unavailable)

        #expect(store.switchTargetLanguage(to: "ko", now: now))
        #expect(store.concept(conceptId) == nil, "first Korean entry has no French evidence")
        store.concepts.append(EngineFixtures.concept(conceptId, category: .vocabulary))
        #expect(koreanAid.presentation(for: koreanCue, conceptId: conceptId, in: store) == .shown("hangeul"))
        #expect(frenchAid.presentation(for: frenchCue, conceptId: conceptId, in: store) == .unavailable)
        EngineFixtures.prove(store, conceptId, from: now)
        store.save(pushToCloud: false)
        store.flush()

        let relaunched = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(relaunched.activeLanguageCode == "ko")
        #expect(koreanAid.presentation(for: koreanCue, conceptId: conceptId, in: relaunched) == .faded("hangeul"))
        #expect(relaunched.switchTargetLanguage(to: "fr", now: now))
        #expect(relaunched.concept(conceptId) == frenchEvidence)
        #expect(frenchAid.presentation(for: frenchCue, conceptId: conceptId, in: relaunched) == .faded("test reading fr"))
    }

    @Test func authoredExamplePassesItsExactReadingThroughTheFeedBuilder() throws {
        let store = AppStore(persistence: nil, languageRegistry: [.french, .synthetic("ko")], allowsSyntheticLanguages: true)
        #expect(store.switchTargetLanguage(to: "ko", now: now))
        store.concepts.append(EngineFixtures.concept(conceptId, category: .vocabulary))
        store.gaps = (0..<5).map { EngineFixtures.gap("reading-gap-\($0)", concept: conceptId, category: .vocabulary) }

        let current = reference()
        let identity = try jsonObject(current)
        let aid = ScriptReadingAid(reference: current, targetLanguageCode: "ko", conceptId: conceptId,
                                   sourceText: koreanSource, reading: "hangeul")
        let annotation = try jsonObject(aid)
        let valid = try authoredLesson(sourceReference: identity, reading: annotation, in: store)
        let source = try #require(valid.exampleFrench)
        #expect(source.utf8.elementsEqual(koreanSource.utf8))
        #expect(valid.readingPresentation(in: store) == .shown("hangeul"))

        let otherReferences = [
            reference(revision: "synthetic-r2"),
            reference(itemId: "item-é"),
            reference(cueId: "cue-2"),
            reference(target: "fr"),
            reference(source: "ar"),
            reference(revision: ""),
        ]
        for other in otherReferences {
            let stale = try authoredLesson(sourceReference: jsonObject(other), reading: annotation, in: store)
            #expect(stale.exampleFrench?.utf8.elementsEqual(koreanSource.utf8) == true)
            #expect(stale.exampleReadingAid == nil)
            #expect(stale.readingPresentation(in: store) == .unavailable)
            var queued = valid
            queued.exampleSourceReference = other
            #expect(queued.readingPresentation(in: store) == .unavailable, "a previously built aid cannot rebind at render time")
        }

        let secondIdentity = try jsonObject(reference(revision: "synthetic-r2"))
        var secondReading = annotation
        secondReading["reference"] = secondIdentity
        let refreshed = try authoredLesson(sourceReference: secondIdentity, reading: secondReading, in: store)
        #expect(refreshed.readingPresentation(in: store) == .shown("hangeul"))
        #expect(refreshed.exampleFrench?.utf8.elementsEqual(koreanSource.utf8) == true)

        var normalized = annotation
        normalized["sourceText"] = koreanSource.precomposedStringWithCanonicalMapping
        var differentConcept = annotation
        differentConcept["conceptId"] = "foreign-concept"
        let foreignSource = try jsonObject(reference(source: "ar"))
        var foreignAnnotation = annotation
        foreignAnnotation["reference"] = foreignSource
        var legacy = annotation
        legacy["reference"] = nil
        let invalidInputs: [(Any?, Any?)] = [
            (nil, annotation), ("malformed", annotation), (identity, nil),
            (identity, legacy), (identity, normalized), (identity, differentConcept),
            (foreignSource, foreignAnnotation),
        ]
        for (reference, reading) in invalidInputs {
            let sourceOnly = try authoredLesson(sourceReference: reference, reading: reading, in: store)
            #expect(sourceOnly.exampleReadingAid == nil)
            #expect(sourceOnly.exampleFrench?.utf8.elementsEqual(koreanSource.utf8) == true)
            #expect(sourceOnly.readingPresentation(in: store) == .unavailable)
        }
        #expect(ScriptReadingAidPresentation.unavailable.visibleReading(revealed: true) == nil)
    }

    private func reference(target: String = "ko", itemId: String = "item-e\u{0301}", cueId: String = "cue-1",
                           revision: String = "synthetic-r1", source: String = "ko") -> SourceTextReference {
        SourceTextReference(targetLanguage: target, itemId: itemId, cueId: cueId,
                            textRevision: revision, sourceLanguage: source)
    }

    private func jsonObject<Value: Encodable>(_ value: Value) throws -> [String: Any] {
        let bytes = try JSONEncoder().encode(value)
        let object = try JSONSerialization.jsonObject(with: bytes) as? [String: Any]
        return try #require(object)
    }

    private func authoredLesson(sourceReference: Any?, reading: Any?, in store: AppStore) throws -> FeedMicroLesson {
        var example: [String: Any] = ["fr": koreanSource, "en": "Synthetic cue"]
        example["sourceReference"] = sourceReference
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
