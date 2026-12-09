import Foundation

/// Identity of an immutable text revision. The source language may differ from the target.
nonisolated struct SourceTextReference: Codable, Hashable, Sendable {
    let targetLanguage: String
    let itemId: String
    let cueId: String
    let textRevision: String
    let sourceLanguage: String

    private var fields: [String] {
        [targetLanguage, itemId, cueId, textRevision, sourceLanguage]
    }

    fileprivate var isComplete: Bool {
        fields.allSatisfy { !$0.isEmpty }
    }

    // Wire identities are opaque. Swift String equality treats canonically equivalent strings as equal.
    static func == (lhs: Self, rhs: Self) -> Bool {
        zip(lhs.fields, rhs.fields).allSatisfy { $0.utf8.elementsEqual($1.utf8) }
    }

    func hash(into hasher: inout Hasher) {
        for field in fields {
            hasher.combine(field.utf8.count)
            for byte in field.utf8 { hasher.combine(byte) }
        }
    }
}

nonisolated struct SourceTextCue: Codable, Sendable {
    let reference: SourceTextReference
    let text: String
}

/// A nonempty, half-open range of UTF-16 code units in logical order over the exact source text.
nonisolated struct SourceTextSpan: Codable, Hashable, Sendable {
    enum OffsetUnit: String, Codable, Sendable {
        case utf16
    }

    let reference: SourceTextReference
    let offsetUnit: OffsetUnit
    let start: Int
    let end: Int

    init(reference: SourceTextReference, offsetUnit: OffsetUnit = .utf16, start: Int, end: Int) {
        self.reference = reference
        self.offsetUnit = offsetUnit
        self.start = start
        self.end = end
    }

    /// Creates wire bounds from a selection in this cue's own text.
    init?(range: Range<String.Index>, in cue: SourceTextCue) {
        let bounds = NSRange(range, in: cue.text)
        let (end, overflow) = bounds.location.addingReportingOverflow(bounds.length)
        guard !overflow else { return nil }
        self.init(reference: cue.reference, start: bounds.location, end: end)
        guard self.range(in: cue) == range else { return nil }
    }

    /// Bridges a host selection whose half-open bounds count Swift Characters.
    init?(characterRange: Range<Int>, in cue: SourceTextCue) {
        guard characterRange.lowerBound >= 0, !characterRange.isEmpty,
              let lower = cue.text.index(cue.text.startIndex, offsetBy: characterRange.lowerBound,
                                         limitedBy: cue.text.endIndex),
              let upper = cue.text.index(lower, offsetBy: characterRange.count, limitedBy: cue.text.endIndex)
        else { return nil }
        self.init(range: lower..<upper, in: cue)
    }

    /// Resolves only in the same target, item, cue, source language and text revision.
    func range(in cue: SourceTextCue) -> Range<String.Index>? {
        guard reference.isComplete, reference == cue.reference,
              start >= 0, start < end, end <= cue.text.utf16.count else { return nil }
        // Converting to a String range requires character boundaries, including for
        // the bounds supplied in the middle of a scalar or an extended grapheme.
        return Range(NSRange(location: start, length: end - start), in: cue.text)
    }

    func text(in cue: SourceTextCue) -> Substring? {
        guard let range = range(in: cue) else { return nil }
        return cue.text[range]
    }

    /// Converts validated wire bounds to logical, half-open Character offsets for a host UI.
    func characterRange(in cue: SourceTextCue) -> Range<Int>? {
        guard let range = range(in: cue) else { return nil }
        let lower = cue.text.distance(from: cue.text.startIndex, to: range.lowerBound)
        return lower..<(lower + cue.text.distance(from: range.lowerBound, to: range.upperBound))
    }
}
