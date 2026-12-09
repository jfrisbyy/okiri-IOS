import Foundation

/// The capture session keeps its ID across reconnects. Each provider connection has its own
/// stream ID and an advancing generation.
nonisolated struct SpeakRecognitionStream: Codable, Hashable, Sendable {
    let sessionId: String
    let streamId: String
    let generation: Int
}

/// One update to a capture segment. The consumer replaces a partial with the same
/// segment ID and a greater revision. A final is immutable for that segment.
nonisolated struct SpeakRecognitionEvent: Codable, Hashable, Sendable {
    static let contractVersion = 1

    nonisolated enum Status: String, Codable, Hashable, Sendable { case partial, final }

    nonisolated struct Word: Codable, Hashable, Sendable {
        let text: String
        /// Seconds on the capture session clock, even after reconnect.
        let start: Double
        let end: Double
        let confidence: Double?
        let sourceLanguage: String?
        let language: SpokenLanguageTag
    }

    let v: Int
    let sessionId: String
    let streamId: String
    let generation: Int
    /// Strictly increases across emitted updates in this session, including after reconnect.
    let sequence: Int
    /// Assigned by capture. Resending the same audio segment keeps this ID.
    /// A provider final seals this fragment. Turn yield belongs to the capture caller.
    let segmentId: String
    /// Strictly increases within this segment, including after reconnect.
    let revision: Int
    let status: Status
    let words: [Word]

    var text: String { words.map(\.text).joined(separator: " ") }
}

/// Normalizes Nova-3 Results for an explicitly opened French capture session.
/// A serialized caller supplies the stable segment and the connection-scoped packet sequence.
nonisolated struct SpeakFrenchRecognitionAdapter: Sendable {
    private let sessionId: String
    private let nativeLanguage: String
    private let recogniser: SpeakRecogniser
    private var stream: SpeakRecognitionStream?
    private var generation: Int = 0
    private var streamOffset: Double = 0
    private var lastPacketSequence: Int = 0
    private var sequence: Int = 0
    private var revisions: [String: Int] = [:]
    private var finalized: Set<String> = []
    private var terminated = false

    init?(sessionId: String, targetLanguage: String, nativeLanguage: String, recogniser: SpeakRecogniser) {
        guard !sessionId.isEmpty, SpeakRouting.normalised(targetLanguage) == "fr",
              recogniser == .liveTagged || recogniser == .liveTarget else { return nil }
        self.sessionId = sessionId
        self.nativeLanguage = SpeakRouting.normalised(nativeLanguage)
        self.recogniser = recogniser
    }

    /// offset is the session-relative position of the first PCM sample on this connection.
    /// When audio is replayed it is the original position, rather than the reconnect time.
    @discardableResult
    mutating func open(_ next: SpeakRecognitionStream, offset: Double) -> Bool {
        guard !terminated, next.sessionId == sessionId, !next.streamId.isEmpty,
              next.generation > generation,
              offset.isFinite, offset >= 0 else { return false }
        stream = next
        generation = next.generation
        streamOffset = offset
        lastPacketSequence = 0
        return true
    }

    mutating func disconnect(_ from: SpeakRecognitionStream) {
        if stream == from { stream = nil }
    }

    mutating func closeStream() {
        stream = nil
    }

    mutating func terminate() {
        terminated = true
        closeStream()
    }

    mutating func receive(_ data: Data, stream from: SpeakRecognitionStream, segmentId: String,
                          packetSequence: Int) -> SpeakRecognitionEvent? {
        guard stream == from, !segmentId.isEmpty, packetSequence > lastPacketSequence else { return nil }
        lastPacketSequence = packetSequence
        guard !finalized.contains(segmentId),
              let packet = try? JSONDecoder().decode(DeepgramResult.self, from: data),
              packet.type == "Results", let alternative = packet.channel?.alternatives.first,
              let isFinal = packet.isFinal, !alternative.words.isEmpty else { return nil }

        var words: [SpeakRecognitionEvent.Word] = []
        for word in alternative.words {
            let start = word.start + streamOffset
            let end = word.end + streamOffset
            let text = (word.punctuatedWord ?? word.word).trimmingCharacters(in: .whitespacesAndNewlines)
            guard word.start >= 0, start.isFinite, end.isFinite, end >= start,
                  start >= (words.last?.start ?? 0), !text.isEmpty else { return nil }
            let confidence = word.confidence.flatMap { (0...1).contains($0) ? $0 : nil }
            let sourceLanguage = word.language.flatMap {
                $0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? nil : $0
            }
            words.append(.init(text: text, start: start, end: end, confidence: confidence,
                               sourceLanguage: sourceLanguage,
                               language: languageTag(source: sourceLanguage, confidence: confidence)))
        }

        sequence += 1
        let revision = (revisions[segmentId] ?? 0) + 1
        revisions[segmentId] = revision
        if isFinal { finalized.insert(segmentId) }
        return SpeakRecognitionEvent(v: SpeakRecognitionEvent.contractVersion, sessionId: sessionId,
                                     streamId: from.streamId, generation: from.generation,
                                     sequence: sequence, segmentId: segmentId, revision: revision,
                                     status: isFinal ? .final : .partial, words: words)
    }

    private func languageTag(source: String?, confidence: Double?) -> SpokenLanguageTag {
        // Nova-3 confidence measures word recognition. Low-confidence words cannot
        // establish a language switch, and the provider may omit the language entirely.
        guard recogniser == .liveTagged, let source,
              let confidence, confidence >= Tuning.speakMinWordConfidence else { return .unsure }
        let language = SpeakRouting.normalised(source)
        if language == "fr" { return .target }
        if language == nativeLanguage { return .native }
        return .unsure
    }
}

private nonisolated struct DeepgramResult: Decodable {
    let type: String
    let isFinal: Bool?
    let channel: Channel?

    private enum CodingKeys: String, CodingKey {
        case type, channel
        case isFinal = "is_final"
    }

    struct Channel: Decodable {
        let alternatives: [Alternative]
    }

    struct Alternative: Decodable {
        let words: [Word]
    }

    struct Word: Decodable {
        let word: String
        let punctuatedWord: String?
        let start: Double
        let end: Double
        let confidence: Double?
        let language: String?

        private enum CodingKeys: String, CodingKey {
            case word, start, end, confidence, language
            case punctuatedWord = "punctuated_word"
        }
    }
}
