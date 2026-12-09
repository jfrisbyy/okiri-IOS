import Foundation

/// Identity supplied by the activity that opened the microphone.
nonisolated struct SpeechCaptureScope: Hashable, Sendable {
    enum Learner: Hashable, Sendable {
        case account(String)
        case guest(String)
    }

    enum Origin: Hashable, Sendable {
        case conversation(String)
        case speak(String)
        case classroom(id: String, activityID: String)
    }

    let learner: Learner
    let origin: Origin
    let targetLanguage: String
    let nativeLanguage: String
    let sessionID: String
    var activation: LearnerActivation? = nil

    var isValid: Bool {
        let profileID: String
        switch learner {
        case .account(let id), .guest(let id): profileID = id
        }
        let activityIDs: [String]
        switch origin {
        case .conversation(let id), .speak(let id): activityIDs = [id]
        case .classroom(let id, let activityID): activityIDs = [id, activityID]
        }
        return (activityIDs + [profileID, targetLanguage, nativeLanguage, sessionID])
            .allSatisfy { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
    }
}

nonisolated struct SpeechCaptureIdentity: Hashable, Sendable {
    let scope: SpeechCaptureScope
    let generation: Int
}

nonisolated struct SpeechCaptureResult {
    let identity: SpeechCaptureIdentity
    let outcome: TranscriptionOutcome
}

/// One capture may be opening, collecting input, or draining. Invalidating it
/// retires its identity before any asynchronous work can publish a result.
nonisolated struct SpeechCaptureGate {
    private enum Phase { case opening, recording, draining }

    private var generation = 0
    private var phase: Phase?
    private(set) var identity: SpeechCaptureIdentity?

    mutating func begin(_ scope: SpeechCaptureScope) -> SpeechCaptureIdentity? {
        guard identity == nil, scope.isValid else { return nil }
        generation += 1
        let identity = SpeechCaptureIdentity(scope: scope, generation: generation)
        self.identity = identity
        phase = .opening
        return identity
    }

    mutating func didStart(_ identity: SpeechCaptureIdentity) -> Bool {
        guard self.identity == identity, phase == .opening else { return false }
        phase = .recording
        return true
    }

    mutating func beginFinish(_ scope: SpeechCaptureScope) -> SpeechCaptureIdentity? {
        guard let identity, identity.scope == scope, phase == .recording else { return nil }
        phase = .draining
        return identity
    }

    mutating func didFinish(_ identity: SpeechCaptureIdentity) -> Bool {
        guard self.identity == identity, phase == .draining else { return false }
        cancel()
        return true
    }

    mutating func cancel() {
        identity = nil
        phase = nil
    }
}

extension AppStore {
    func speechCaptureScope(origin: SpeechCaptureScope.Origin, sessionID: String) -> SpeechCaptureScope {
        let learner = lastSignedInUserId.map(SpeechCaptureScope.Learner.account) ?? .guest(guestRecordId)
        return SpeechCaptureScope(learner: learner, origin: origin, targetLanguage: activeLanguageCode,
                                  nativeLanguage: currentLanguagePair.native.code, sessionID: sessionID, activation: learnerActivation)
    }
}
