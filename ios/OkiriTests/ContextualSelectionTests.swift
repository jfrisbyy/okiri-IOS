import Foundation
import Testing
@testable import Okiri

struct ContextualSelectionTests {
    private let first = ContextualCaptureSource.Cue(id: "synthetic-a", revision: "r1",
        text: "La grue", timestamp: 1, tokenRanges: [0..<2, 3..<7])
    private let second = ContextualCaptureSource.Cue(id: "synthetic-b", revision: "r1",
        text: "observe la grue.", timestamp: 2, tokenRanges: [0..<7, 8..<10, 11..<15])

    private func source(_ cues: [ContextualCaptureSource.Cue]? = nil, language: String = "fr",
                        crossCue: Bool = true) throws -> ContextualCaptureSource {
        try #require(ContextualCaptureSource(scope: .synthetic, targetLanguageCode: language,
                     itemID: "synthetic-item", attributionID: "synthetic-attribution",
                     cues: cues ?? [first, second], allowsCrossCueSelection: crossCue))
    }

    @Test func sameTapAndBidirectionalDragKeepOrderedCueRanges() throws {
        let track = try source()
        let a = ContextualCaptureSource.Token(cueID: first.id, index: 1)
        let b = ContextualCaptureSource.Token(cueID: second.id, index: 0)
        let tap = try #require(track.select(from: a, through: a))
        #expect(tap.surfaceForm == "grue")
        #expect(tap.spans.first?.range == 3..<7)
        let drag = try #require(track.select(from: a, through: b))
        #expect(drag == track.select(from: b, through: a))
        #expect(drag.surfaceForm == "grue observe")
        #expect(drag.spans.map(\.cueID) == [first.id, second.id])
        #expect(drag.spans.map(\.revision) == ["r1", "r1"])
        #expect(drag.spans.map(\.sourceText) == ["La grue", "observe la grue."])
        #expect(drag.spans.map(\.range) == [3..<7, 0..<7])
        #expect(drag.spans.map(\.timestamp) == [1, 2])
        #expect(drag.attributionID == "synthetic-attribution")
        #expect(track.validates(drag))
        #expect(try source(crossCue: false).select(from: a, through: b) == nil)
    }

    @Test func reviewedWireOffsetsBindToTheActualCueAndLanguage() throws {
        let reference = SourceTextReference(targetLanguage: "ja", itemId: "synthetic-item", cueId: "ja-cue",
                                            textRevision: "r1", sourceLanguage: "ja")
        let cue = SourceTextCue(reference: reference, text: "e\u{301}猫、鳥")
        func source(cue: SourceTextCue, spans: [SourceTextSpan]) -> ContextualCaptureSource? {
            ContextualCaptureSource(scope: .synthetic, targetLanguageCode: "ja", itemID: "synthetic-item",
                                    attributionID: nil, reviewedCues: [.init(source: cue, timestamp: nil, tokenSpans: spans)],
                                    allowsCrossCueSelection: false)
        }
        let cat = SourceTextSpan(reference: reference, start: 2, end: 3)
        let bird = SourceTextSpan(reference: reference, start: 4, end: 5)
        let track = try #require(source(cue: cue, spans: [cat, bird]))
        let a = ContextualCaptureSource.Token(cueID: reference.cueId, index: 0)
        let b = ContextualCaptureSource.Token(cueID: reference.cueId, index: 1)
        #expect(track.select(from: b, through: a)?.surfaceForm == "猫、鳥")
        let splitGrapheme = SourceTextSpan(reference: reference, start: 1, end: 3)
        #expect(source(cue: cue, spans: [splitGrapheme]) == nil)

        let otherReference = SourceTextReference(targetLanguage: "ja", itemId: "synthetic-item", cueId: "ja-cue",
                                                 textRevision: "r2", sourceLanguage: "ja")
        #expect(source(cue: SourceTextCue(reference: otherReference, text: cue.text), spans: [cat, bird]) == nil)
        let translatedReference = SourceTextReference(targetLanguage: "ja", itemId: "synthetic-item", cueId: "ja-cue",
                                                      textRevision: "r1", sourceLanguage: "fr")
        let translated = SourceTextSpan(reference: translatedReference, start: 2, end: 3)
        #expect(source(cue: SourceTextCue(reference: translatedReference, text: cue.text), spans: [translated]) == nil)
    }

    @Test func graphemeRangesPreservePunctuationAndSegmentTextWithoutSpaces() throws {
        let cue = ContextualCaptureSource.Cue(id: "synthetic-ja", revision: "r1",
            text: "👩🏽‍🚀猫、鳥。", timestamp: nil, tokenRanges: [1..<2, 3..<4])
        let track = try source([cue], language: "ja")
        let a = ContextualCaptureSource.Token(cueID: cue.id, index: 0)
        let b = ContextualCaptureSource.Token(cueID: cue.id, index: 1)
        let tap = try #require(track.select(from: b, through: b))
        #expect(tap.surfaceForm == "鳥")
        let drag = try #require(track.select(from: b, through: a))
        #expect(drag.surfaceForm == "猫、鳥")
        #expect(drag.spans.first?.range == 1..<4)
        let data = try JSONEncoder().encode(drag)
        let restored = try JSONDecoder().decode(ContextualCaptureSelection.self, from: data)
        #expect(restored.spans.first?.sourceText == cue.text)
        #expect(track.validates(restored))
    }

    @Test func revisedOrInvalidRangesRequireFreshSelection() throws {
        let track = try source()
        let a = ContextualCaptureSource.Token(cueID: first.id, index: 1)
        let tap = try #require(track.select(from: a, through: a))
        let updated = ContextualCaptureSource.Cue(id: first.id, revision: "r2",
            text: first.text, timestamp: 1, tokenRanges: first.tokenRanges)
        #expect(try !source([updated, second]).validates(tap))
        let malformed = ContextualCaptureSpan(cueID: first.id, revision: "r1",
            sourceText: first.text, range: 2..<100, timestamp: 1)
        #expect(malformed.selectedText == nil)
        let unspecified = ContextualCaptureSource.Token(cueID: second.id, index: 9)
        #expect(track.select(from: a, through: unspecified) == nil)
    }

    @Test func canonicallyEquivalentCueIdentifiersAndRevisionsRequireFreshSelection() throws {
        let revision = "revision-é"
        let alias = revision.decomposedStringWithCanonicalMapping
        #expect(revision == alias)
        #expect(!revision.utf8.elementsEqual(alias.utf8))
        let original = ContextualCaptureSource.Cue(id: "cue-é", revision: revision,
            text: first.text, timestamp: first.timestamp, tokenRanges: first.tokenRanges)
        let current = ContextualCaptureSource.Cue(id: original.id, revision: alias,
            text: original.text, timestamp: original.timestamp, tokenRanges: original.tokenRanges)
        let track = try source([original])
        let token = ContextualCaptureSource.Token(cueID: original.id, index: 1)
        let selection = try #require(track.select(from: token, through: token))
        #expect(track.validates(selection))
        let currentTrack = try source([current])
        #expect(!currentTrack.validates(selection))
        let currentSelection = try #require(currentTrack.select(from: token, through: token))
        #expect(currentSelection == selection)
        #expect(!currentSelection.exactlyMatches(selection))

        let attribution = "source-é"
        let originalAttribution = ContextualCaptureSelection(scope: selection.scope,
            targetLanguageCode: selection.targetLanguageCode, itemID: selection.itemID,
            attributionID: attribution, spans: selection.spans)
        let aliasedAttribution = ContextualCaptureSelection(scope: selection.scope,
            targetLanguageCode: selection.targetLanguageCode, itemID: selection.itemID,
            attributionID: attribution.decomposedStringWithCanonicalMapping, spans: selection.spans)
        #expect(originalAttribution == aliasedAttribution)
        #expect(!originalAttribution.exactlyMatches(aliasedAttribution))

        let aliasToken = ContextualCaptureSource.Token(cueID: original.id.decomposedStringWithCanonicalMapping, index: 1)
        #expect(track.select(from: aliasToken, through: token) == nil)
        let aliasCaption = TranscriptSegment(id: aliasToken.cueID, text: original.text, start: 1, duration: 1)
        #expect(TranscriptCapture.matchingSource(track, itemID: "synthetic-item",
            targetLanguageCode: "fr", segments: [aliasCaption], origin: .nativeFrench) == nil)
    }

    @Test func onlyPersonalSelectionCarriesSourcePageIntent() throws {
        let ref = SourceRef(kind: .news, id: "example.invalid", platform: .news, name: "Synthetic source")
        let token = ContextualCaptureSource.Token(cueID: first.id, index: 1)
        let personal = try #require(ContextualCaptureSource(scope: .personal, targetLanguageCode: "fr",
            itemID: "synthetic-item", attributionID: "synthetic-attribution",
            cues: [first], allowsCrossCueSelection: false, sourcePageRef: ref))
        let tap = try #require(personal.select(from: token, through: token))
        #expect(tap.sourcePageRef == ref)
        let encoded = try JSONEncoder().encode(tap)
        let restored = try JSONDecoder().decode(ContextualCaptureSelection.self, from: encoded)
        #expect(restored.sourcePageRef == ref)

        let classroom = try #require(ContextualCaptureSource(scope: .classroom(id: "synthetic-class"),
            targetLanguageCode: "fr", itemID: "synthetic-item", attributionID: "synthetic-attribution",
            cues: [first], allowsCrossCueSelection: false, sourcePageRef: ref))
        let privateSelection = try #require(classroom.select(from: token, through: token))
        #expect(privateSelection.sourcePageRef == nil)
        #expect(privateSelection.attributionID == "synthetic-attribution")
        var forged = privateSelection
        forged.sourcePageRef = ref
        #expect(!forged.isValid)
    }

    @Test func watchRefreshesWhenTheExactItemOrReviewedRevisionChanges() throws {
        let itemID = "synthetic-item-é"
        let revision = "r-é"
        let revisionAlias = revision.decomposedStringWithCanonicalMapping
        let line = TranscriptSegment(id: first.id, text: first.text, start: 1, duration: 1)

        func captureKey(itemID: String, revision: String) throws -> WatchTranscriptLoadKey {
            let cue = ContextualCaptureSource.Cue(id: first.id, revision: revision,
                text: first.text, timestamp: first.timestamp, tokenRanges: first.tokenRanges)
            let track = try #require(ContextualCaptureSource(scope: .personal, targetLanguageCode: "fr",
                itemID: itemID, attributionID: nil, cues: [cue], allowsCrossCueSelection: false))
            return WatchTranscriptLoadKey(attempt: 0, language: "fr", itemID: itemID, reviewedSource: track,
                reviewedTranscript: [line], reviewedDisplayTrack: nil)
        }

        let loaded = try captureKey(itemID: itemID, revision: revision)
        #expect(try captureKey(itemID: itemID, revision: revision) == loaded)
        #expect(try captureKey(itemID: itemID.decomposedStringWithCanonicalMapping, revision: revision) != loaded)
        #expect(try captureKey(itemID: itemID, revision: revisionAlias) != loaded)

        func displayKey(revision: String) -> WatchTranscriptLoadKey {
            let display = ReviewedWatchDisplayTrack(scope: .personal, itemID: itemID, itemRevision: revision,
                targetLanguageCode: "fr", segments: [line])
            return WatchTranscriptLoadKey(attempt: 0, language: "fr", itemID: itemID, reviewedSource: nil,
                reviewedTranscript: nil, reviewedDisplayTrack: display)
        }
        #expect(displayKey(revision: revision) != displayKey(revision: revisionAlias))
    }

    @Test func captionClearanceCanDisplayUnsegmentedTextWithoutAnAnnotationSource() {
        let language = TranscriptLanguage.target("ja")
        let caption = TranscriptSegment(id: "synthetic-cue", text: "猫と鳥。", start: 1,
                                        duration: 1, language: language)
        let track = ReviewedWatchDisplayTrack(scope: .personal, itemID: "synthetic-item",
            itemRevision: "r1", targetLanguageCode: "ja", segments: [caption])
        #expect(TranscriptCapture.approvedDisplayTranscript(track, itemID: "synthetic-item",
            targetLanguageCode: "ja") == .segments([caption], language: language, origin: .nativeFrench))
        #expect(TranscriptCapture.approvedDisplayTranscript(track, itemID: "different-item",
            targetLanguageCode: "ja") == .noCaptions)
        #expect(TranscriptCapture.approvedDisplayTranscript(track, itemID: "synthetic-item",
            targetLanguageCode: "fr") == .noCaptions)
        #expect(TranscriptCapture.approvedWatchTranscript([caption], source: nil, itemID: "synthetic-item",
            targetLanguageCode: "ja") == .noCaptions)
        let classroom = ReviewedWatchDisplayTrack(scope: .classroom(id: "synthetic-class"),
            itemID: track.itemID, itemRevision: track.itemRevision, targetLanguageCode: track.targetLanguageCode,
            segments: track.segments)
        #expect(TranscriptCapture.approvedDisplayTranscript(classroom, itemID: track.itemID,
            targetLanguageCode: track.targetLanguageCode) == .noCaptions)
    }

    @Test func watchedReviewedTrackKeepsCanonicalCueIDsAndRejectsStaleDisplayData() throws {
        let track = try #require(ContextualCaptureSource(scope: .personal, targetLanguageCode: "fr",
            itemID: "synthetic-item", attributionID: nil, cues: [first, second], allowsCrossCueSelection: true))
        let lines = [
            TranscriptSegment(id: first.id, text: first.text, start: 1, duration: 1),
            TranscriptSegment(id: second.id, text: second.text, start: 2, duration: 1)
        ]
        let accepted = TranscriptCapture.approvedWatchTranscript(lines, source: track, itemID: "synthetic-item",
                                                                 targetLanguageCode: "fr")
        #expect(accepted == .segments(lines, language: .french, origin: .nativeFrench))
        #expect(TranscriptCapture.approvedWatchTranscript(lines, source: track, itemID: "same-asset-other-item",
                                                           targetLanguageCode: "fr") == .noCaptions)
        let withdrawn = TranscriptCapture.approvedWatchTranscript(lines, source: nil, itemID: "synthetic-item",
                                                                  targetLanguageCode: "fr")
        #expect(withdrawn == .noCaptions)
        let unstable = TranscriptSegment(id: "provider-local-index", text: first.text, start: 1, duration: 1)
        #expect(TranscriptCapture.approvedWatchTranscript([unstable, lines[1]], source: track,
            itemID: "synthetic-item", targetLanguageCode: "fr") == .noCaptions)
        let invalidDuration = TranscriptSegment(id: first.id, text: first.text, start: 1, duration: 0)
        #expect(TranscriptCapture.approvedWatchTranscript([invalidDuration, lines[1]], source: track,
            itemID: "synthetic-item", targetLanguageCode: "fr") == .noCaptions)
    }

    @Test func transcriptAdapterRequiresTheExactNativeTargetCue() throws {
        let track = try source()
        let current = [
            TranscriptSegment(id: first.id, text: first.text, start: 1, duration: 1),
            TranscriptSegment(id: second.id, text: second.text, start: 2, duration: 1)
        ]
        #expect(TranscriptCapture.matchingSource(track, itemID: "synthetic-item",
            targetLanguageCode: "fr", segments: current, origin: .nativeFrench) == track)
        #expect(TranscriptCapture.matchingSource(track, itemID: "synthetic-item",
            targetLanguageCode: "fr", segments: current, origin: .providerTranslated) == nil)
        #expect(TranscriptCapture.matchingSource(track, itemID: "other-item",
            targetLanguageCode: "fr", segments: current, origin: .nativeFrench) == nil)
        #expect(TranscriptCapture.matchingSource(track, itemID: "synthetic-item",
            targetLanguageCode: "fr", segments: [current[0], current[1].tagged(.english)], origin: .nativeFrench) == nil)
    }
}
