import Foundation

/// The capture caller stamps the envelope before delivering provider data.
/// Segment IDs and their increasing revisions stay stable when audio is replayed.
/// The offset maps the provider connection's clock onto the capture session clock.
nonisolated struct SpeakJournalRecognitionPacket: Sendable {
    let sessionID: String
    let generation: Int
    let streamGeneration: Int
    let segmentID: String
    let revision: Int
    let offset: Double
    let data: Data
}

/// Converts a single-channel stream of Nova-3 Results into consecutive words
/// for one journal. Provider finals settle audio fragments. Sentence ranges
/// close on the punctuation of final words and can cross multiple fragments.
nonisolated struct SpeakJournalRecognitionAdapter: Sendable {
    private struct Segment: Sendable {
        let revision: Int
        let isFinal: Bool
    }

    private static let maxPacketBytes = 128 * 1024
    private static let maxPacketWords = Tuning.speakSpanDetectionMaxWords
    private static let maxSessionWords = 4_096
    private static let maxSegments = 4_096
    private static let closingMarks = CharacterSet(charactersIn: "\"'»”’)]}")

    private let sessionID: String
    private let generation: Int
    private let targetLanguage: String
    private let nativeLanguage: String
    private let sourceLanguages: Set<String>
    private let tagsAreEvidence: Bool

    private var streamGeneration = -1
    private var openSegmentID: String?
    private var segments: [String: Segment] = [:]
    private var finalized: [SpokenWord] = []
    private var provisional: [SpokenWord] = []
    private var sentences: [SpeakWordRange] = []
    private var timelineRevision = 0

    init(sessionID: String, generation: Int, targetLanguage: String, nativeLanguage: String,
         sourceLanguages: Set<String>, tagsAreEvidence: Bool) {
        self.sessionID = sessionID
        self.generation = generation
        self.targetLanguage = SpeakRouting.normalised(targetLanguage)
        self.nativeLanguage = SpeakRouting.normalised(nativeLanguage)
        self.sourceLanguages = Set(sourceLanguages.map(SpeakRouting.normalised))
        self.tagsAreEvidence = tagsAreEvidence
    }

    mutating func receive(_ packet: SpeakJournalRecognitionPacket) -> SpeakTimelineEvent? {
        guard packet.sessionID == sessionID, packet.generation == generation,
              packet.streamGeneration >= 0, packet.streamGeneration >= streamGeneration,
              packet.revision >= 0, !packet.segmentID.isEmpty, packet.segmentID.utf8.count <= 128,
              (0...Tuning.speakTranscribeMaxSessionSeconds).contains(packet.offset),
              packet.data.count <= Self.maxPacketBytes else { return nil }

        let newStream = packet.streamGeneration > streamGeneration
        let previous = segments[packet.segmentID]
        guard newStream || openSegmentID == nil || openSegmentID == packet.segmentID,
              packet.revision > (previous?.revision ?? -1),
              previous != nil || segments.count < Self.maxSegments,
              let result = try? JSONDecoder().decode(NovaResult.self, from: packet.data),
              result.type == "Results", let providerWords = result.channel.alternatives.first?.words,
              providerWords.count <= Self.maxPacketWords,
              let tail = words(from: providerWords, offset: packet.offset, final: result.isFinal),
              finalized.count + tail.count <= Self.maxSessionWords,
              previous?.isFinal != true || result.isFinal else { return nil }

        // A valid replay can establish the new stream even when its finalized
        // words were already received. Malformed or stale revisions cannot.
        if newStream {
            streamGeneration = packet.streamGeneration
            openSegmentID = nil
        }
        guard previous?.isFinal != true else { return nil }

        segments[packet.segmentID] = Segment(revision: packet.revision, isFinal: result.isFinal)
        openSegmentID = result.isFinal ? nil : packet.segmentID
        let previousCount = finalized.count
        let previousTail = provisional
        if result.isFinal {
            finalized.append(contentsOf: tail)
            provisional.removeAll()
            for word in tail where Self.endsSentence(word.text) {
                let first = sentences.last.map { $0.last + 1 } ?? 0
                sentences.append(SpeakWordRange(first, word.index))
            }
        } else {
            provisional = tail
        }

        guard previousCount != finalized.count || previousTail != provisional else { return nil }
        timelineRevision += 1
        return SpeakTimelineEvent(sequence: 0, revision: timelineRevision, words: finalized + provisional,
                                  sentences: sentences, isFinal: false, preservesFinalPrefix: true)
    }

    private func words(from packet: [NovaResult.Word], offset: Double, final: Bool) -> [SpokenWord]? {
        var mapped: [SpokenWord] = []
        var lastStart = 0.0
        let settledEnd = finalized.last?.end ?? 0
        for word in packet {
            let start = word.start + offset
            let end = word.end + offset
            let text = (word.punctuatedWord ?? word.word).trimmingCharacters(in: .whitespacesAndNewlines)
            guard word.start >= 0, start >= lastStart, end >= start, end <= Tuning.speakTranscribeMaxSessionSeconds,
                  !text.isEmpty, text.utf8.count <= 256, !text.contains(where: \.isWhitespace) else { return nil }
            lastStart = start

            // Reconnected results can repeat audio already finalized. Trim a
            // new word's small overlap and ignore words mostly in settled audio.
            guard start >= settledEnd || end - settledEnd > (end - start) / 2 else { continue }
            let clippedStart = max(start, mapped.last?.end ?? settledEnd)
            guard end >= clippedStart else { continue }
            let confidence = word.confidence.flatMap { (0...1).contains($0) ? $0 : nil }
            let (tag, thirdLanguage) = language(for: word.language, confidence: confidence)
            mapped.append(SpokenWord(index: finalized.count + mapped.count, text: text, start: clippedStart,
                                     end: end, confidence: confidence, lang: tag, state: final ? .final : .volatile,
                                     sourceLanguage: thirdLanguage))
        }
        return mapped
    }

    private func language(for raw: String?, confidence: Double?) -> (SpokenLanguageTag, String?) {
        guard tagsAreEvidence, let raw, let confidence, confidence >= Tuning.speakMinWordConfidence else { return (.unsure, nil) }
        let subtags = raw.lowercased().replacingOccurrences(of: "_", with: "-")
            .split(separator: "-", omittingEmptySubsequences: false)
        guard let base = subtags.first, (2...3).contains(base.utf8.count),
              base.utf8.allSatisfy({ (97...122).contains($0) }),
              subtags.dropFirst().allSatisfy({ subtag in
                  (2...8).contains(subtag.utf8.count) && subtag.utf8.allSatisfy { (97...122).contains($0) || (48...57).contains($0) }
              }) else { return (.unsure, nil) }
        let code = String(base)
        if code == targetLanguage { return (.target, nil) }
        if code == nativeLanguage { return (.native, nil) }
        return (.unsure, sourceLanguages.contains(code) ? code : nil)
    }

    private static func endsSentence(_ text: String) -> Bool {
        guard let mark = text.trimmingCharacters(in: closingMarks).last else { return false }
        return ".!?…。！？".contains(mark)
    }
}

private nonisolated struct NovaResult: Decodable {
    struct Word: Decodable {
        let word: String
        let punctuatedWord: String?
        let start: Double
        let end: Double
        let confidence: Double?
        let language: String?

        enum CodingKeys: String, CodingKey {
            case word, start, end, confidence, language
            case punctuatedWord = "punctuated_word"
        }
    }

    struct Channel: Decodable {
        struct Alternative: Decodable {
            let words: [Word]
        }

        let alternatives: [Alternative]
    }

    let type: String
    let isFinal: Bool
    let channel: Channel

    enum CodingKeys: String, CodingKey {
        case type, channel
        case isFinal = "is_final"
    }
}
