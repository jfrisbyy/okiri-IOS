import Foundation
import Observation

/// The authenticated capture scope and its canonical call ID. A replay can
/// exercise the same policy with an isolated guest and synthetic credentials.
nonisolated struct TalkLiveScope: Equatable {
    let capture: SpeechCaptureScope
    let callID: UUID
    let isReplay: Bool

    init?(capture: SpeechCaptureScope, isReplay: Bool = false) {
        guard capture.isValid, let callID = UUID(uuidString: capture.sessionID) else { return nil }
        if case .guest = capture.learner, !isReplay { return nil }
        self.capture = capture
        self.callID = callID
        self.isReplay = isReplay
    }
}

nonisolated struct TalkLiveTicket: Equatable {
    let scope: TalkLiveScope
    let generation: Int
    var callID: UUID { scope.callID }
}

/// A single-use credential issued for a new connection. Keep it in memory only.
nonisolated struct TalkLiveCredential {
    let ticket: TalkLiveTicket
    let token: String
    let expiresAt: Date
}

struct TalkLiveConnection {
    /// Closes this connection's media and callbacks, including after a stale join.
    let close: @MainActor () -> Void
}

/// The issuer checks the exact ticket against authenticated identity and current
/// classroom access. The transport opens media directly with the scoped credential.
struct TalkLiveJoinAdapter {
    typealias OnDisconnect = @MainActor (TalkLiveFallback) -> Void

    let authorize: @MainActor (TalkLiveTicket) async -> Bool
    let issue: @MainActor (TalkLiveTicket) async -> Result<TalkLiveCredential, TalkServiceFailure>
    let open: @MainActor (TalkLiveCredential, @escaping OnDisconnect) async -> Result<TalkLiveConnection, TalkServiceFailure>
}

nonisolated enum TalkLiveSuspension: Hashable {
    case backgrounded
    case interrupted
}

nonisolated enum TalkLiveFallback: Equatable {
    case credentialExpired
    case connectionLost
    case suspended(TalkLiveSuspension)
    case requested
    case service(TalkServiceFailure)

    var message: String {
        switch self {
        case .credentialExpired, .connectionLost:
            return "Live audio disconnected. Reconnect, use push-to-talk, or type your reply."
        case .suspended:
            return "Live audio paused. Reconnect, use push-to-talk, or type your reply when ready."
        case .requested:
            return "Use push-to-talk or type your reply."
        case .service(let failure):
            return "\(failure.message) You can use push-to-talk or type your reply."
        }
    }

    var permitsRetry: Bool {
        if case .service(let failure) = self { return failure.isRetryable }
        return true
    }
}

nonisolated enum TalkLiveEnd: Equatable {
    case scopeChanged
    case finished
    case cancelled
}

nonisolated enum TalkLivePhase: Equatable {
    case idle
    case joining(TalkLiveTicket)
    case connected(TalkLiveTicket)
    case fallback(TalkLiveFallback)
    case ended(TalkLiveEnd)

    var ticket: TalkLiveTicket? {
        switch self {
        case .joining(let ticket), .connected(let ticket): return ticket
        case .idle, .fallback, .ended: return nil
        }
    }
}

/// Owns connection lifetime. The caller retains the draft and completed turns
/// across generations and renders the legacy input only while fallback is permitted.
@MainActor
@Observable
final class TalkLiveSession {
    let scope: TalkLiveScope
    var callID: UUID { scope.callID }
    private(set) var phase: TalkLivePhase = .idle

    @ObservationIgnored private let currentScope: () -> TalkLiveScope?
    @ObservationIgnored private let now: () -> Date
    @ObservationIgnored private var generation = 0
    @ObservationIgnored private var joinTask: Task<Void, Never>?
    @ObservationIgnored private var connection: TalkLiveConnection?
    @ObservationIgnored private var seenEvents: Set<String> = []
    private var suspensions: Set<TalkLiveSuspension> = []

    /// currentScope reads the authenticated learner, active target and authorized
    /// call origin. A signed-out or previously revoked scope returns nil.
    init(
        scope: TalkLiveScope,
        currentScope: @escaping () -> TalkLiveScope?,
        now: @escaping () -> Date = Date.init
    ) {
        self.scope = scope
        self.currentScope = currentScope
        self.now = now
    }

    var permitsFallback: Bool {
        guard suspensions.isEmpty, currentScope() == scope else { return false }
        switch phase {
        case .idle, .fallback: return true
        case .joining, .connected, .ended: return false
        }
    }

    var permitsReconnect: Bool {
        guard suspensions.isEmpty, currentScope() == scope else { return false }
        switch phase {
        case .idle: return true
        case .fallback(let reason): return reason.permitsRetry
        case .joining, .connected, .ended: return false
        }
    }

    /// Call whenever the view observes a scope change, even without an active request.
    @discardableResult
    func checkScope() -> Bool {
        if case .ended = phase { return false }
        guard currentScope() == scope else {
            leaveConnection(for: .ended(.scopeChanged))
            return false
        }
        return true
    }

    /// A retry always asks for a fresh single-use credential in the original scope.
    func connect(using adapter: TalkLiveJoinAdapter) async {
        guard !Task.isCancelled, checkScope(), permitsReconnect else { return }
        generation += 1
        let ticket = TalkLiveTicket(scope: scope, generation: generation)
        phase = .joining(ticket)
        let task = Task { await join(ticket, using: adapter) }
        joinTask = task
        await withTaskCancellationHandler {
            await task.value
        } onCancel: {
            task.cancel()
        }
        if Task.isCancelled, phase == .joining(ticket) {
            leaveConnection(for: .fallback(.requested))
        }
    }

    func didDisconnect(_ ticket: TalkLiveTicket, reason: TalkLiveFallback = .connectionLost) {
        guard phase.ticket == ticket, checkScope() else { return }
        leaveConnection(for: .fallback(reason))
    }

    /// Only a connected generation may publish an event, once per event ID.
    func accept(eventID: String, for ticket: TalkLiveTicket) -> Bool {
        guard phase == .connected(ticket), checkScope(), !eventID.isEmpty else { return false }
        return seenEvents.insert(eventID).inserted
    }

    func suspend(_ reason: TalkLiveSuspension) {
        guard checkScope(), suspensions.insert(reason).inserted else { return }
        if phase.ticket != nil { leaveConnection(for: .fallback(.suspended(reason))) }
    }

    /// Releasing a suspension enables explicit reconnect or fallback. It never opens a mic.
    func resume(_ reason: TalkLiveSuspension) {
        guard checkScope() else { return }
        suspensions.remove(reason)
    }

    func useFallback() {
        guard checkScope(), suspensions.isEmpty, phase.ticket != nil else { return }
        leaveConnection(for: .fallback(.requested))
    }

    func finish() { end(.finished) }
    func cancel() { end(.cancelled) }

    private func end(_ reason: TalkLiveEnd) {
        if case .ended = phase { return }
        leaveConnection(for: .ended(reason))
    }

    private func join(_ ticket: TalkLiveTicket, using adapter: TalkLiveJoinAdapter) async {
        guard canContinue(ticket) else { return }
        let authorized = await adapter.authorize(ticket)
        guard canContinue(ticket) else { return }
        guard authorized else {
            end(.scopeChanged)
            return
        }

        let issued = await adapter.issue(ticket)
        guard canContinue(ticket) else { return }
        let credential: TalkLiveCredential
        switch issued {
        case .success(let value): credential = value
        case .failure(let failure):
            didDisconnect(ticket, reason: .service(failure))
            return
        }
        guard credential.ticket == ticket, !credential.token.isEmpty else {
            didDisconnect(ticket, reason: .service(.badResponse))
            return
        }
        guard credential.expiresAt > now() else {
            didDisconnect(ticket, reason: .credentialExpired)
            return
        }

        switch await adapter.open(credential, { [weak self] reason in
            self?.didDisconnect(ticket, reason: reason)
        }) {
        case .success(let opened):
            guard canContinue(ticket) else {
                opened.close()
                return
            }
            joinTask = nil
            connection = opened
            phase = .connected(ticket)
        case .failure(let failure):
            guard canContinue(ticket) else { return }
            didDisconnect(ticket, reason: .service(failure))
        }
    }

    private func canContinue(_ ticket: TalkLiveTicket) -> Bool {
        !Task.isCancelled && phase == .joining(ticket) && checkScope()
    }

    private func leaveConnection(for next: TalkLivePhase) {
        phase = next
        let previousConnection = connection
        connection = nil
        joinTask?.cancel()
        joinTask = nil
        seenEvents.removeAll()
        previousConnection?.close()
    }
}
