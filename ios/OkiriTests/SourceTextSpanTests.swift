import Foundation
import Testing
@testable import Okiri

@MainActor
struct SourceTextSpanTests {
    private struct SourceSpanFixture: Decodable {
        let cue: SourceTextCue
        let span: SourceTextSpan
        let expectedText: String
        let nonBoundaryOffsets: [Int]
    }

    @Test func sourceSpanPreservesTheExactTextAndRoundTrips() throws {
        let fixture = try FeedContractFixtures.decode(SourceSpanFixture.self, "source-text-span-v1.json")
        let range = try #require(fixture.span.range(in: fixture.cue))
        #expect(fixture.span.reference.textRevision == "synthetic-r1")
        #expect(fixture.cue.text[range].utf16.elementsEqual(fixture.expectedText.utf16))
        #expect(SourceTextSpan(range: range, in: fixture.cue) == fixture.span)
        #expect(fixture.span.characterRange(in: fixture.cue) == 3..<5)
        #expect(SourceTextSpan(characterRange: 3..<5, in: fixture.cue) == fixture.span)
        for bounds in [-1..<1, 3..<3, 3..<Int.max] {
            #expect(SourceTextSpan(characterRange: bounds, in: fixture.cue) == nil)
        }
        let wire = try JSONEncoder().encode(fixture.span)
        #expect(try JSONDecoder().decode(SourceTextSpan.self, from: wire) == fixture.span)

        for offset in fixture.nonBoundaryOffsets {
            let invalidStart = SourceTextSpan(reference: fixture.span.reference, start: offset, end: fixture.span.end)
            let invalidEnd = SourceTextSpan(reference: fixture.span.reference, start: 0, end: offset)
            #expect(invalidStart.range(in: fixture.cue) == nil)
            #expect(invalidEnd.range(in: fixture.cue) == nil)
        }
        for bounds in [-1..<1, 5..<5, 5..<Int.max] {
            let invalid = SourceTextSpan(reference: fixture.span.reference, start: bounds.lowerBound, end: bounds.upperBound)
            #expect(invalid.range(in: fixture.cue) == nil)
        }
    }

    @Test func sourceSpanRejectsAnotherTargetItemCueRevisionOrSource() throws {
        let fixture = try FeedContractFixtures.decode(SourceSpanFixture.self, "source-text-span-v1.json")
        let otherReferences = [
            SourceTextReference(targetLanguage: "fr", itemId: "synthetic-item", cueId: "cue-1",
                                textRevision: "synthetic-r1", sourceLanguage: "ko"),
            SourceTextReference(targetLanguage: "ko", itemId: "other-item", cueId: "cue-1",
                                textRevision: "synthetic-r1", sourceLanguage: "ko"),
            SourceTextReference(targetLanguage: "ko", itemId: "synthetic-item", cueId: "cue-2",
                                textRevision: "synthetic-r1", sourceLanguage: "ko"),
            SourceTextReference(targetLanguage: "ko", itemId: "synthetic-item", cueId: "cue-1",
                                textRevision: "synthetic-r2", sourceLanguage: "ko"),
            SourceTextReference(targetLanguage: "ko", itemId: "synthetic-item", cueId: "cue-1",
                                textRevision: "synthetic-r1", sourceLanguage: "fr")
        ]
        for reference in otherReferences {
            let otherCue = SourceTextCue(reference: reference, text: fixture.cue.text)
            #expect(fixture.span.range(in: otherCue) == nil)
            #expect(fixture.span.characterRange(in: otherCue) == nil)
            let otherSpan = SourceTextSpan(reference: reference, start: fixture.span.start, end: fixture.span.end)
            let selected = try #require(otherSpan.text(in: otherCue))
            #expect(selected.utf16.elementsEqual(fixture.expectedText.utf16))
            #expect(Set([fixture.span, otherSpan]).count == 2)
        }
    }

    @Test func mixedDirectionCueKeepsExactBytesAndRejectsOpaqueLookalikes() throws {
        let reference = SourceTextReference(targetLanguage: "ar", itemId: "synthetic-e\u{301}",
                                            cueId: "synthetic-cue-rtl", textRevision: "synthetic-r1",
                                            sourceLanguage: "ar")
        let text = "e\u{301}😀 مرحبا 123 ABC عالم"
        let cue = SourceTextCue(reference: reference, text: text)
        let whole = SourceTextSpan(reference: reference, start: 0, end: 23)
        let word = SourceTextSpan(reference: reference, start: 19, end: 23)
        #expect(whole.text(in: cue)?.utf8.elementsEqual(text.utf8) == true)
        #expect(word.text(in: cue)?.utf8.elementsEqual("عالم".utf8) == true)
        #expect(SourceTextSpan(reference: reference, start: 23, end: 19).text(in: cue) == nil)
        #expect(SourceTextSpan(reference: reference, start: 1, end: 23).text(in: cue) == nil)
        #expect(SourceTextSpan(reference: reference, start: 3, end: 23).text(in: cue) == nil)

        let lookalike = SourceTextReference(targetLanguage: "ar", itemId: "synthetic-é",
                                            cueId: reference.cueId, textRevision: reference.textRevision,
                                            sourceLanguage: "ar")
        #expect(reference.itemId == lookalike.itemId)
        #expect(reference != lookalike)
        #expect(word.text(in: SourceTextCue(reference: lookalike, text: text)) == nil)
        let data = try JSONEncoder().encode(word)
        #expect(try JSONDecoder().decode(SourceTextSpan.self, from: data) == word)
    }

    @Test func sourceSpansPreserveNoSpaceTextAndTheOriginalElision() {
        for (language, text, start, end, expected) in [
            ("ja", "私は食べました", 2, 7, "食べました"),
            ("zh", "我喜欢中文", 3, 5, "中文"),
            ("fr", "L’école", 0, 2, "L’")
        ] {
            let reference = SourceTextReference(targetLanguage: language, itemId: "synthetic-item", cueId: "cue-1",
                                                textRevision: "synthetic-r1", sourceLanguage: language)
            let cue = SourceTextCue(reference: reference, text: text)
            let selection = SourceTextSpan(reference: reference, start: start, end: end)
            #expect(selection.text(in: cue).map(String.init) == expected)
        }
    }
}
