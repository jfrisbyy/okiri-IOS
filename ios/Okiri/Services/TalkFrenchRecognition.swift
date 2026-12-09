import Foundation

/// Recognition for one explicitly authorized capture. The audio transport updates this
/// value serially and supplies the current caller scope at every asynchronous boundary.
nonisolated struct TalkFrenchRecognition: Sendable {
    nonisolated struct Scope: Hashable, Sendable {
        let identity: SpeechCaptureIdentity
        let activity: SpeakActivity
        /// The caller supplies its effective current approval, including account recording
        /// of consent when required. A missing or changed record retires this recognizer.
        let consent: ConsentRecord?
    }

    private enum State { case capturing, betweenCaptures, terminated }

    private var scope: Scope
    private var adapter: SpeakFrenchRecognitionAdapter
    private var finals: [SpeakRecognitionEvent] = []
    private var state: State = .capturing

    init?(scope: Scope, recogniser: SpeakRecogniser) {
        let capture = scope.identity.scope
        guard capture.isValid, scope.identity.generation > 0,
              let consent = scope.consent, consent.version >= Tuning.aiConsentVersion,
              let adapter = SpeakFrenchRecognitionAdapter(sessionId: capture.sessionID,
                                                          targetLanguage: capture.targetLanguage,
                                                          nativeLanguage: capture.nativeLanguage,
                                                          recogniser: recogniser) else { return nil }
        switch (capture.origin, scope.activity) {
        case (.conversation, .scenario), (.conversation, .kiriCall), (.speak, .journal), (.classroom, _):
            break
        default:
            return nil
        }
        self.scope = scope
        self.adapter = adapter
    }

    /// Reuse the recognition clock and acknowledged segment IDs for the same call.
    /// Only an explicit Finish lets the next capture advance the caller's generation.
    mutating func resume(scope next: Scope) -> Bool {
        guard state == .betweenCaptures else { return false }
        guard next.identity.scope == scope.identity.scope, next.activity == scope.activity,
              next.consent == scope.consent else {
            cancel()
            return false
        }
        guard next.identity.generation > scope.identity.generation else { return false }
        scope = next
        state = .capturing
        return true
    }

    mutating func open(_ stream: SpeakRecognitionStream, offset: Double, currentScope: Scope?) -> Bool {
        guard consumes(currentScope) else { return false }
        return adapter.open(stream, offset: offset)
    }

    mutating func receive(_ data: Data, stream: SpeakRecognitionStream, segmentId: String,
                          packetSequence: Int, currentScope: Scope?) -> SpeakRecognitionEvent? {
        guard consumes(currentScope),
              let event = adapter.receive(data, stream: stream, segmentId: segmentId,
                                          packetSequence: packetSequence) else { return nil }
        if event.status == .final { finals.append(event) }
        return event
    }

    mutating func disconnect(_ stream: SpeakRecognitionStream, currentScope: Scope?) {
        guard consumes(currentScope) else { return }
        adapter.disconnect(stream)
    }

    /// The capture caller decides when the learner has yielded. Provider finals
    /// can arrive midway through a turn and are collected until that explicit finish.
    mutating func finish(currentScope: Scope?) -> TranscriptionOutcome? {
        guard consumes(currentScope) else { return nil }
        let text = finals.sorted { lhs, rhs in
            let leftTime = lhs.words.first?.start ?? 0
            let rightTime = rhs.words.first?.start ?? 0
            return leftTime == rightTime ? lhs.sequence < rhs.sequence : leftTime < rightTime
        }.map(\.text).joined(separator: " ")
        adapter.closeStream()
        finals.removeAll()
        state = .betweenCaptures
        return text.isEmpty ? .nothingHeard : .text(text)
    }

    mutating func cancel() {
        state = .terminated
        adapter.terminate()
        finals.removeAll()
    }

    private mutating func consumes(_ currentScope: Scope?) -> Bool {
        guard state == .capturing else { return false }
        guard currentScope == scope else {
            cancel()
            return false
        }
        return true
    }
}
