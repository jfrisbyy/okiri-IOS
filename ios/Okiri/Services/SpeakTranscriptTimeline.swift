import Foundation

/// One hypothesis for a provider segment. Word times are session-relative and
/// sentence ranges start at zero in this segment. A partial may explicitly
/// settle a sentence by including its range and marking all its words final.
nonisolated struct SpeakTimelineEvent: Hashable, Sendable {
    let sequence: Int
    let revision: Int
    let words: [SpokenWord]
    let sentences: [SpeakWordRange]
    let isFinal: Bool
    var gap = false
    /// A streaming provider may finalize words before the sentence ends.
    var preservesFinalPrefix = false
}

/// Identity and timing of a sentence at the revision that completed it.
nonisolated struct SpeakTimelineCompletedSpan: Hashable, Sendable {
    let sequence: Int
    let revision: Int
    let range: SpeakWordRange
    let end: Double
}

nonisolated struct SpeakTimelineSnapshot: Hashable, Sendable {
    var words: [SpokenWord] = []
    var sentences: [SpeakWordRange] { completedSpans.map(\.range) }
    var completedSpans: [SpeakTimelineCompletedSpan] = []
    var gaps: [Int] = []
}

/// One journal's transcript. The caller owns scope validation and gives each
/// journal a fresh timeline. Only the open tail can change; completed words
/// keep their session indices and times across later hypotheses.
nonisolated struct SpeakTranscriptTimeline: Sendable {
    private struct Segment: Sendable {
        let event: SpeakTimelineEvent
        let settledCount: Int
        let completions: [SpeakTimelineCompletedSpan]
    }

    private var pending: [Int: Segment] = [:]
    private var settled = SpeakTimelineSnapshot()
    private var nextSequence = 0
    private var usedChunkResult = false
    private var finished = false
    private(set) var snapshot = SpeakTimelineSnapshot()

    @discardableResult
    mutating func apply(_ event: SpeakTimelineEvent) -> SpeakTimelineSnapshot? {
        guard !finished, !usedChunkResult, event.sequence >= nextSequence, event.sequence - nextSequence <= Tuning.speakTranscribeMaxChunksPerSession,
              event.revision >= 0, !event.gap || (event.words.isEmpty && event.isFinal) else { return nil }
        let previous = pending[event.sequence]
        guard previous?.event.isFinal != true, event.revision > (previous?.event.revision ?? -1) else { return nil }
        guard let segment = Self.segment(event, previous: previous) else { return nil }
        pending[event.sequence] = segment
        while let segment = pending[nextSequence], segment.event.isFinal {
            Self.append(segment, to: &settled)
            pending.removeValue(forKey: nextSequence)
            nextSequence += 1
        }
        var visible = settled
        if let open = pending[nextSequence] { Self.append(open, to: &visible) }
        return publish(visible)
    }

    /// Adapts the cumulative resolved prefix of the chunk uploader, or a single
    /// legacy post-session result. A stale delivery cannot roll back that prefix.
    @discardableResult
    mutating func apply(_ result: SpeakTranscriptResult) -> SpeakTimelineSnapshot? {
        guard !finished, nextSequence == 0, pending.isEmpty,
              result.words.starts(with: snapshot.words) else { return nil }
        let completed = result.completedSpans ?? result.sentences.compactMap { range in
            guard range.first >= 0, result.words.indices.contains(range.last) else { return nil }
            return SpeakTimelineCompletedSpan(sequence: 0, revision: 0, range: range, end: result.words[range.last].end)
        }
        guard completed.starts(with: snapshot.completedSpans),
              Set(snapshot.gaps).isSubset(of: result.gaps) else { return nil }
        usedChunkResult = true
        return publish(SpeakTimelineSnapshot(words: result.words, completedSpans: completed, gaps: result.gaps))
    }

    /// Keeps any volatile tail for review with its provisional state intact.
    /// Buffered segments beyond missing sequences enter only the closing snapshot.
    @discardableResult
    mutating func finish() -> SpeakTimelineSnapshot {
        guard !finished else { return snapshot }
        finished = true
        guard !usedChunkResult else { return snapshot }
        var closed = settled
        for sequence in pending.keys.sorted() {
            guard let segment = pending[sequence] else { continue }
            closed.gaps.append(contentsOf: nextSequence..<sequence)
            Self.append(segment, to: &closed, closing: true)
            nextSequence = sequence + 1
        }
        pending.removeAll()
        snapshot = closed
        return closed
    }

    private static func segment(_ event: SpeakTimelineEvent, previous: Segment?) -> Segment? {
        let priorCount = previous?.settledCount ?? 0
        guard event.words.count >= priorCount else { return nil }
        var words = event.words
        var completions = previous?.completions ?? []
        var completedCount = completions.last.map { $0.range.last + 1 } ?? 0
        let candidateRanges = event.sentences.sorted { $0.first < $1.first }
        for range in candidateRanges {
            guard range.first >= completedCount, words.indices.contains(range.last) else { continue }
            guard event.isFinal || (completedCount...range.last).allSatisfy({ words[$0].state == .final }) else { break }
            completions.append(SpeakTimelineCompletedSpan(sequence: event.sequence, revision: event.revision,
                                                         range: range, end: words[range.last].end))
            completedCount = range.last + 1
        }
        if event.isFinal, candidateRanges.isEmpty, completedCount < words.count {
            let range = SpeakWordRange(completedCount, words.count - 1)
            completions.append(SpeakTimelineCompletedSpan(sequence: event.sequence, revision: event.revision,
                                                         range: range, end: words[range.last].end))
        }
        let providerFinalCount = event.preservesFinalPrefix ? words.prefix(while: { $0.state == .final }).count : 0
        let settledCount = event.isFinal ? words.count : max(priorCount, completedCount, providerFinalCount)
        for index in words.indices {
            if index < priorCount, let previous {
                let prior = previous.event.words[index]
                guard words[index].reindexed(to: index, state: prior.state) == prior else { return nil }
                words[index] = prior
            } else {
                words[index] = words[index].reindexed(to: index, state: index < settledCount ? .final : .volatile)
            }
        }
        let normalized = SpeakTimelineEvent(sequence: event.sequence, revision: event.revision, words: words,
                                            sentences: event.sentences, isFinal: event.isFinal, gap: event.gap,
                                            preservesFinalPrefix: event.preservesFinalPrefix)
        return Segment(event: normalized, settledCount: settledCount, completions: completions)
    }

    private static func append(_ segment: Segment, to snapshot: inout SpeakTimelineSnapshot, closing: Bool = false) {
        let base = snapshot.words.count
        for (offset, word) in segment.event.words.enumerated() {
            let state: SpokenWordState = closing && word.state == .volatile ? .unfinalised : word.state
            snapshot.words.append(word.reindexed(to: base + offset, state: state))
        }
        for span in segment.completions {
            let shifted = SpeakWordRange(base + span.range.first, base + span.range.last)
            snapshot.completedSpans.append(SpeakTimelineCompletedSpan(sequence: span.sequence, revision: span.revision,
                                                                      range: shifted, end: span.end))
        }
        if closing, segment.event.preservesFinalPrefix {
            let first = segment.completions.last.map { $0.range.last + 1 } ?? 0
            let last = segment.settledCount - 1
            if first <= last {
                snapshot.completedSpans.append(SpeakTimelineCompletedSpan(
                    sequence: segment.event.sequence, revision: segment.event.revision,
                    range: SpeakWordRange(base + first, base + last), end: segment.event.words[last].end
                ))
            }
        }
        if segment.event.gap { snapshot.gaps.append(segment.event.sequence) }
    }

    private mutating func publish(_ visible: SpeakTimelineSnapshot) -> SpeakTimelineSnapshot? {
        guard visible != snapshot else { return nil }
        snapshot = visible
        return visible
    }
}
