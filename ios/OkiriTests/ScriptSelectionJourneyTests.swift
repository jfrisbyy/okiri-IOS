import Foundation
import Testing
@testable import Okiri

/// A portable selection/capture replay. The endpoints are logical tokens supplied
/// by synthetic reviewed cues, so this does not measure UIKit hit testing.
@MainActor
struct ScriptSelectionJourneyTests {
    nonisolated private struct Fixture: Sendable {
        let language: String
        let source: String
        let tokenBounds: [Range<Int>]
        let expectedSelection: String
        let expectedUTF16: Range<Int>
    }

    nonisolated private static let fixtures = [
        Fixture(language: "ja", source: "私は食べました", tokenBounds: [0..<1, 1..<2, 2..<4, 4..<7],
                expectedSelection: "食べました", expectedUTF16: 2..<7),
        Fixture(language: "zh", source: "我喜欢中文", tokenBounds: [0..<1, 1..<3, 3..<4, 4..<5],
                expectedSelection: "中文", expectedUTF16: 3..<5),
        Fixture(language: "ar", source: "e\u{301}😀 مرحبا\u{00A0}123 ABC عالم", tokenBounds: [5..<10, 15..<18, 19..<23],
                expectedSelection: "مرحبا\u{00A0}123 ABC عالم", expectedUTF16: 5..<23)
    ]

    @Test(arguments: fixtures)
    private func bothLogicalDirectionsPreserveTheSameSavedCue(_ fixture: Fixture) throws {
        let target = TargetLanguageConfig.synthetic(fixture.language)
        let suite = "okiri.script-selection.\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let store = AppStore(persistence: defaults, languageRegistry: [.french, target], allowsSyntheticLanguages: true)
        store.conceptTagger = { _, _, _ in nil }
        #expect(store.chooseLanguages(native: .english, targetCode: fixture.language))

        let cueID = "synthetic-cue"
        let itemID = "synthetic-script-cue"
        let pack = try #require(target.profile?.packVersion)
        let access = store.personalLibraryAccess
        let route = ReviewedScriptRoute.reader(itemID: itemID)
        func host(revision: String, text: String = fixture.source,
                  includeAuthority: Bool = true) throws -> ReviewedScriptSurface {
            let reference = ReviewedSourceAnalysis.Reference(
                targetLanguage: fixture.language, sourceLanguage: fixture.language, itemId: itemID, cueId: cueID,
                textRevision: revision, variety: "synthetic-variety", packVersion: pack, sourceEdition: "synthetic-edition"
            )
            let approvedCue = SourceTextCue(reference: reference.cueReference, text: fixture.source)
            let words = try fixture.tokenBounds.map { bounds in
                let span = SourceTextSpan(reference: reference.cueReference, start: bounds.lowerBound, end: bounds.upperBound)
                let word = try #require(span.text(in: approvedCue))
                return ReviewedSourceAnalysis.Word(start: bounds.lowerBound, end: bounds.upperBound, surface: String(word))
            }
            let review = ReviewedSourceAnalysis(reference: reference, analyzerId: "synthetic-segmentation-v1",
                                                offsetUnit: "utf16", sourceText: fixture.source, words: words)
            return ReviewedScriptSurface(
                route: route, access: access,
                cues: [.init(original: .init(reference: reference.cueReference, text: text),
                             authority: includeAuthority ? review.authority : nil, analysis: review)]
            )
        }

        func selectionSource(_ surface: ReviewedScriptSurface) throws -> ContextualCaptureSource {
            try #require(surface.selectionSource(activeTarget: fixture.language, activePack: pack))
        }

        let originalHost = try host(revision: "synthetic-r1")
        let replacementHost = try host(revision: "synthetic-r2")
        let original = try selectionSource(originalHost)
        let replacement = try selectionSource(replacementHost)
        let first = ContextualCaptureSource.Token(cueID: cueID, index: fixture.language == "ar" ? 0 : 2)
        let last = ContextualCaptureSource.Token(cueID: cueID, index: fixture.tokenBounds.count - 1)
        let gesture = ContextualCaptureGesture(source: original, anchor: first)
        let forward = try #require(gesture.select(through: last, current: original))
        let backward = try #require(ContextualCaptureGesture(source: original, anchor: last)
            .select(through: first, current: original))
        #expect(forward.exactlyMatches(backward))
        #expect(gesture.select(through: last, current: replacement) == nil)
        let displayOnly = try host(revision: "synthetic-r1", includeAuthority: false)
        #expect(displayOnly.cues.first?.original.text.utf8.elementsEqual(fixture.source.utf8) == true)
        #expect(displayOnly.selectionSource(activeTarget: fixture.language, activePack: pack) == nil)

        let span = try #require(forward.spans.first)
        let logicalCue = SourceTextCue(
            reference: .init(targetLanguage: fixture.language, itemId: itemID, cueId: cueID,
                             textRevision: span.revision, sourceLanguage: fixture.language),
            text: span.sourceText
        )
        let wire = try #require(SourceTextSpan(characterRange: span.range, in: logicalCue))
        #expect(wire.start..<wire.end == fixture.expectedUTF16)
        #expect(wire.text(in: logicalCue)?.utf8.elementsEqual(fixture.expectedSelection.utf8) == true)

        let gloss = WordGloss(term: fixture.expectedSelection, translation: "synthetic translation",
                              explanation: "", example: "", exampleTranslation: "")
        let sense = ReviewedSense(inventoryID: "synthetic-inventory", senseID: "synthetic-phrase", examples: [])
        let approvedPhrase = ReviewedCaptureGloss(selection: forward, gloss: gloss, sense: sense)
        func draft(_ selection: ContextualCaptureSelection) throws -> CaptureDraft {
            try #require(CaptureBuilder.contextualDraft(
                selection: selection, access: access, sourceType: .reading, sourceTab: "read",
                lookup: .gloss(gloss), reviewed: approvedPhrase
            ))
        }

        let forwardDraft = try draft(forward)
        let backwardDraft = try draft(backward)
        store.setReviewedScriptSurface(originalHost, for: route)
        #expect(store.capture(forwardDraft, now: EngineFixtures.now) == .rejected,
                "A reviewed cue can expose logical selection without an approved phrase meaning")
        store.setReviewedScriptSurface(replacementHost, for: route)
        #expect(store.capture(forwardDraft, now: EngineFixtures.now) == .rejected)
        if fixture.language == "ar" {
            let normalizedHost = try host(revision: "synthetic-r1",
                                          text: fixture.source.precomposedStringWithCanonicalMapping)
            #expect(normalizedHost.selectionSource(activeTarget: fixture.language, activePack: pack) == nil)
            store.setReviewedScriptSurface(normalizedHost, for: route)
            #expect(store.capture(forwardDraft, now: EngineFixtures.now) == .rejected)
        }
        var approvedHost = originalHost
        approvedHost.reviewedMeanings = [approvedPhrase]
        store.setReviewedScriptSurface(approvedHost, for: route)
        guard case .saved(let saved) = store.capture(forwardDraft, now: EngineFixtures.now) else {
            Issue.record("The current synthetic cue should save")
            return
        }
        #expect(store.capture(backwardDraft, now: EngineFixtures.now) == .duplicate(saved))
        store.save(pushToCloud: false)
        store.flush()

        let reopened = AppStore(persistence: defaults, languageRegistry: [.french, target], allowsSyntheticLanguages: true)
        let reopenedAccess = reopened.personalLibraryAccess
        let card = try #require(reopened.openLibraryCard(.init(cardID: saved.id, access: reopenedAccess), access: reopenedAccess))
        let exactSelection = try #require(card.contextualSelection)
        let savedSpan = try #require(exactSelection.spans.first)
        #expect(exactSelection.exactlyMatches(backward))
        #expect(savedSpan.range == span.range)
        #expect(savedSpan.revision == "synthetic-r1")
        #expect(savedSpan.reviewedReference?.sourceEdition == "synthetic-edition")
        #expect(savedSpan.reviewedReference?.packVersion == pack)
        #expect(savedSpan.sourceText.utf8.elementsEqual(fixture.source.utf8))
        #expect(savedSpan.selectedText?.utf8.elementsEqual(fixture.expectedSelection.utf8) == true)
        #expect(card.frenchWord.utf8.elementsEqual(fixture.expectedSelection.utf8))
    }
}
