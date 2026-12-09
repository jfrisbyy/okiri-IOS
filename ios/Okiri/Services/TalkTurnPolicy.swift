import Foundation

/// Call-local endpoint and interruption decisions. The audio adapter supplies VAD and
/// recognition for the same utterance. All times are monotonic milliseconds from call open.
nonisolated struct TalkTurnPolicy {
    struct Scope: Hashable, Sendable {
        let capture: SpeechCaptureScope
        let level: CEFRLevel
    }

    struct TurnID: Hashable, Sendable {
        let scope: Scope
        let segmentID: String
        let generation: Int
    }

    struct ReplyID: Hashable, Sendable {
        let turn: TurnID
        let generation: Int
    }

    struct Transcript: Equatable, Sendable {
        var text: String
        var isFinal: Bool
        var containsOwnLanguage = false
        /// The caller's increasing sequence of cumulative recognition snapshots.
        var revision: Int? = nil
    }

    enum Input: Sendable {
        case voice(active: Bool)
        case level(Double)
        case transcript(Transcript)
    }

    enum Playback: Sendable {
        case started
        /// A cumulative text prefix backed by actual played alignment from the sink.
        case progressed(playedPrefix: String)
        case ended
        case failed
    }

    struct Wake: Equatable, Sendable {
        let turn: TurnID
        let reply: ReplyID?
        let windowStartedAtMs: Int
        let deadlineMs: Int
    }

    struct Commit: Equatable, Sendable {
        let turn: TurnID
        let text: String
        let reply: ReplyID?
    }

    struct Interruption: Equatable, Sendable {
        let reply: ReplyID
        let playedPrefix: String
    }

    enum Action: Equatable, Sendable {
        case hold
        case commit(Commit)
        case retry(Commit)
        case ignore
        case offerBackchannel
        case interrupt(Interruption)
        case stopReply(Interruption)
    }

    enum Reason: String, Equatable, Sendable {
        case speechStarted, speechResumed, learnerPause, hesitation, ownLanguagePause
        case waitingForFinal, awaitingReply, learnerYielded, learnerBackchannel, tutorBackchannel
        case insufficientOverlap, sustainedBargeIn, unconfirmedAudio, retrySameTurn
        case finish, cancel, closedCall, staleTurn, staleReply, staleTimer
    }

    struct Decision: Equatable, Sendable {
        let action: Action
        let reason: Reason
        let atMs: Int
        let turn: TurnID?
        var peakLevel: Double? = nil
    }

    enum Close: Equatable, Sendable { case finish, cancel }

    private struct Candidate {
        let id: TurnID
        var voiceStartMs: Int
        var silenceStartMs: Int?
        var overlapStartMs: Int?
        var overlapBaseline: [Substring] = []
        var offeredBackchannel = false
        var transcript = Transcript(text: "", isFinal: false)
        var peakLevel: Double?
    }

    private struct Reply {
        let commit: Commit
        let id: ReplyID
        var startedAtMs: Int?
        var playedPrefix = ""

        var interruption: Interruption { Interruption(reply: id, playedPrefix: playedPrefix) }
    }

    private static let maxHoldMs = 4_000
    private static let backchannelAfterMs = 1_200
    private static let minBargeInMs = 300
    private static let learnerBackchannelMs = 500
    private static let learnerBackchannels: Set<String> = [
        "mm hm", "mm hmm", "mhm", "hmm", "hum", "uh huh", "oui", "ok", "okay", "ouais", "d accord", "yeah", "sí"
    ]

    let scope: Scope
    private let pauseP90Ms: Int?
    private let offersBackchannels: Bool
    private var nextTurnGeneration = 1
    private var nextReplyGeneration = 1
    private var seenSegments: Set<String>
    private var candidate: Candidate?
    private var reply: Reply?
    private var failedCommit: Commit?
    private(set) var isClosed = false

    init(scope: Scope, pauseP90Ms: Int? = nil, offersBackchannels: Bool = false,
         acceptedSegmentIDs: Set<String> = []) {
        self.scope = scope
        self.pauseP90Ms = pauseP90Ms
        self.offersBackchannels = offersBackchannels
        seenSegments = acceptedSegmentIDs
    }

    var currentTurn: TurnID? { candidate?.id }

    /// The capture adapter takes this identity at ingress and keeps it on delayed STT results.
    /// Reopened speech during patience keeps the current identity and cumulative transcript.
    func inputID(segmentID: String) -> TurnID {
        currentTurn ?? TurnID(scope: scope, segmentID: segmentID, generation: nextTurnGeneration)
    }

    var wake: Wake? {
        guard !isClosed, let turn = candidate else { return nil }
        if let silence = turn.silenceStartMs {
            if reply != nil, eligible(turn) { return nil }
            var delay = Self.maxHoldMs
            if reply == nil {
                if eligible(turn) { delay = patience(turn).delay }
                if canBackchannel(turn) { delay = min(delay, Self.backchannelAfterMs) }
            }
            return Wake(turn: turn.id, reply: reply?.id, windowStartedAtMs: silence, deadlineMs: silence + delay)
        }
        guard let reply, let start = turn.overlapStartMs, !overlapWords(turn).isEmpty else { return nil }
        return Wake(turn: turn.id, reply: reply.id, windowStartedAtMs: start, deadlineMs: start + bargeThreshold(turn))
    }

    mutating func receive(_ input: Input, for id: TurnID, at atMs: Int) -> Decision? {
        guard !isClosed else { return Decision(action: .ignore, reason: .closedCall, atMs: atMs, turn: id) }
        guard id.scope == scope, scope.capture.isValid, id.generation == nextTurnGeneration,
              !id.segmentID.isEmpty, !seenSegments.contains(id.segmentID), candidate == nil || currentTurn == id else {
            return Decision(action: .ignore, reason: .staleTurn, atMs: atMs, turn: id)
        }

        switch input {
        case .voice(active: true):
            if candidate == nil {
                candidate = Candidate(id: id, voiceStartMs: atMs, overlapStartMs: reply?.startedAtMs == nil ? nil : atMs)
                return decision(.hold, .speechStarted, atMs)
            }
            guard candidate?.silenceStartMs != nil else { return nil }
            candidate?.voiceStartMs = atMs
            candidate?.silenceStartMs = nil
            candidate?.overlapStartMs = reply?.startedAtMs == nil ? nil : atMs
            if let turn = candidate { candidate?.overlapBaseline = Self.words(turn.transcript.text) }
            candidate?.transcript.isFinal = false
            return decision(.hold, .speechResumed, atMs)
        case .voice(active: false):
            guard candidate != nil, candidate?.silenceStartMs == nil else { return nil }
            candidate?.silenceStartMs = atMs
            return evaluate(atMs) ?? decision(.hold, holdReason(), atMs)
        case .level(let level):
            if let turn = candidate, level.isFinite {
                candidate?.peakLevel = max(turn.peakLevel ?? level, level)
            }
            return nil
        case .transcript(var transcript):
            guard let turn = candidate else { return nil }
            if let latest = turn.transcript.revision, (transcript.revision ?? Int.min) <= latest { return nil }
            transcript.text = transcript.text.trimmingCharacters(in: .whitespacesAndNewlines)
            // An interim arriving after an unchanged final cannot downgrade it.
            if candidate?.transcript.isFinal == true, candidate?.transcript.text == transcript.text,
               !transcript.isFinal { return nil }
            candidate?.transcript = transcript
            return evaluate(atMs)
        }
    }

    mutating func playback(_ update: Playback, for id: ReplyID, at atMs: Int) -> Decision? {
        guard !isClosed else { return Decision(action: .ignore, reason: .closedCall, atMs: atMs, turn: id.turn) }
        guard let active = reply, id == active.id else {
            return Decision(action: .ignore, reason: .staleReply, atMs: atMs, turn: id.turn)
        }

        switch update {
        case .started:
            guard active.startedAtMs == nil else { return nil }
            reply?.startedAtMs = atMs
            if let turn = candidate, turn.silenceStartMs == nil {
                candidate?.overlapStartMs = max(turn.voiceStartMs, atMs)
                candidate?.overlapBaseline = Self.words(turn.transcript.text)
            }
        case .progressed(let prefix):
            if active.startedAtMs != nil, prefix.hasPrefix(active.playedPrefix) { reply?.playedPrefix = prefix }
        case .ended, .failed:
            if case .failed = update { failedCommit = active.commit }
            reply = nil
            if candidate?.silenceStartMs == nil { candidate?.overlapStartMs = nil }
        }
        return evaluate(atMs)
    }

    mutating func timer(_ scheduled: Wake, at atMs: Int) -> Decision? {
        guard !isClosed, scheduled == wake, atMs >= scheduled.deadlineMs else {
            return Decision(action: .ignore, reason: isClosed ? .closedCall : .staleTimer, atMs: atMs, turn: scheduled.turn)
        }
        return evaluate(atMs)
    }

    /// A retry reuses the admitted utterance and requests a new generation of only its reply.
    mutating func retry(_ id: TurnID, at atMs: Int) -> Decision? {
        guard !isClosed, candidate == nil, reply == nil, let original = failedCommit, original.turn == id else {
            return Decision(action: .ignore, reason: isClosed ? .closedCall : .staleTurn, atMs: atMs, turn: id)
        }
        let commit = startReply(for: original.turn, text: original.text)
        return Decision(action: .retry(commit), reason: .retrySameTurn, atMs: atMs, turn: id)
    }

    /// Context changes use cancel on the old policy and create a fresh scoped policy.
    mutating func close(_ close: Close, at atMs: Int) -> [Decision] {
        guard !isClosed else { return [] }
        let reason: Reason = close == .finish ? .finish : .cancel
        isClosed = true
        var decisions: [Decision] = []
        if let reply {
            decisions.append(Decision(action: .stopReply(reply.interruption), reason: reason, atMs: atMs, turn: reply.id.turn))
        }
        if close == .finish, let turn = candidate, eligible(turn), overlapRejection(turn, at: atMs) == nil {
            decisions.append(Decision(action: .commit(Commit(turn: turn.id, text: turn.transcript.text, reply: nil)),
                                      reason: reason, atMs: atMs, turn: turn.id, peakLevel: turn.peakLevel))
        }
        candidate = nil
        reply = nil
        failedCommit = nil
        return decisions
    }

    private mutating func evaluate(_ atMs: Int) -> Decision? {
        guard let turn = candidate else { return nil }
        if let reply, let overlap = turn.overlapStartMs, !overlapWords(turn).isEmpty,
           (turn.silenceStartMs ?? atMs) - overlap >= bargeThreshold(turn) {
            self.reply = nil
            candidate?.overlapStartMs = nil
            return decision(.interrupt(reply.interruption), .sustainedBargeIn, atMs)
        }
        guard let silence = turn.silenceStartMs else { return nil }
        let elapsed = atMs - silence
        if eligible(turn), let reason = overlapRejection(turn, at: atMs) {
            return discard(reason, atMs)
        }
        guard reply == nil else {
            if !eligible(turn), elapsed >= Self.maxHoldMs { return discard(.unconfirmedAudio, atMs) }
            return nil
        }
        if eligible(turn), elapsed >= patience(turn).delay {
            seal(turn.id)
            let commit = startReply(for: turn.id, text: turn.transcript.text)
            return Decision(action: .commit(commit), reason: .learnerYielded, atMs: atMs, turn: turn.id, peakLevel: turn.peakLevel)
        }
        if elapsed >= Self.maxHoldMs { return discard(.unconfirmedAudio, atMs) }
        if canBackchannel(turn), elapsed >= Self.backchannelAfterMs {
            candidate?.offeredBackchannel = true
            return decision(.offerBackchannel, .tutorBackchannel, atMs)
        }
        return nil
    }

    private func overlapRejection(_ turn: Candidate, at atMs: Int) -> Reason? {
        guard let overlap = turn.overlapStartMs, turn.overlapBaseline.isEmpty else { return nil }
        let duration = (turn.silenceStartMs ?? atMs) - overlap
        guard duration < bargeThreshold(turn) else { return nil }
        return isBackchannel(turn) ? .learnerBackchannel : .insufficientOverlap
    }

    private func eligible(_ turn: Candidate) -> Bool {
        turn.transcript.isFinal && !Self.words(turn.transcript.text).isEmpty
    }

    private func bargeThreshold(_ turn: Candidate) -> Int {
        isBackchannel(turn) ? Self.learnerBackchannelMs : Self.minBargeInMs
    }

    private func isBackchannel(_ turn: Candidate) -> Bool {
        Self.learnerBackchannels.contains(overlapWords(turn).joined(separator: " "))
    }

    private func overlapWords(_ turn: Candidate) -> [Substring] {
        let words = Self.words(turn.transcript.text)
        guard words.starts(with: turn.overlapBaseline) else { return [] }
        return Array(words.dropFirst(turn.overlapBaseline.count))
    }

    private func canBackchannel(_ turn: Candidate) -> Bool {
        offersBackchannels && (scope.level == .A1 || scope.level == .A2)
            && !turn.offeredBackchannel && (hesitating(turn) || turn.transcript.containsOwnLanguage)
    }

    private func patience(_ turn: Candidate) -> (delay: Int, reason: Reason) {
        let base: Int
        switch scope.level {
        case .A1: base = 1_600
        case .A2: base = 1_200
        case .B1: base = 900
        case .B2, .C1, .C2: base = 650
        }
        let personalized = pauseP90Ms.map { min(max($0, 0), 2_100) + 150 } ?? base
        let levelDelay = min(max(personalized, base), base + 650)
        let hesitationDelay = hesitating(turn) ? 800 : 0
        if turn.transcript.containsOwnLanguage { return (max(2_500, levelDelay + hesitationDelay), .ownLanguagePause) }
        return (levelDelay + hesitationDelay, hesitationDelay > 0 ? .hesitation : .learnerPause)
    }

    private func holdReason() -> Reason {
        guard let turn = candidate else { return .waitingForFinal }
        if reply != nil { return .awaitingReply }
        let reason = patience(turn).reason
        return reason == .learnerPause && !eligible(turn) ? .waitingForFinal : reason
    }

    private func hesitating(_ turn: Candidate) -> Bool {
        let words = Self.words(turn.transcript.text)
        guard let last = words.last else { return false }
        if ["euh", "ehm", "um", "uh", "eh", "eeh", "äh"].contains(last) { return true }
        let language = scope.capture.targetLanguage.lowercased()
        switch language.split(separator: "-").first {
        case "fr", "fra":
            return ["à", "au", "aux", "et", "ou", "de", "du", "des", "le", "la", "les", "un", "une", "je", "que", "pour"].contains(last)
                || words.suffix(2).elementsEqual(["je", "voudrais"])
        case "en", "eng":
            return ["a", "an", "the", "to", "of", "and", "or", "for", "with"].contains(last)
        default:
            return false
        }
    }

    private static func words(_ text: String) -> [Substring] {
        text.lowercased().split { !$0.isLetter && !$0.isNumber }
    }

    private func decision(_ action: Action, _ reason: Reason, _ atMs: Int) -> Decision {
        Decision(action: action, reason: reason, atMs: atMs, turn: currentTurn, peakLevel: candidate?.peakLevel)
    }

    private mutating func discard(_ reason: Reason, _ atMs: Int) -> Decision {
        let outcome = decision(.ignore, reason, atMs)
        if let id = currentTurn { seal(id) }
        return outcome
    }

    private mutating func seal(_ turn: TurnID) {
        seenSegments.insert(turn.segmentID)
        nextTurnGeneration += 1
        candidate = nil
    }

    private mutating func startReply(for turn: TurnID, text: String) -> Commit {
        let id = ReplyID(turn: turn, generation: nextReplyGeneration)
        nextReplyGeneration += 1
        let commit = Commit(turn: turn, text: text, reply: id)
        reply = Reply(commit: commit, id: id)
        failedCommit = nil
        return commit
    }
}
