import Foundation

nonisolated struct SpeechPCMFrame: Sendable {
    let samples: Data
    let sampleRate: Double
}

/// All callbacks are bound to the identity validated by VoiceRecorder.
@MainActor
struct SpeechLiveTransport {
    let permission: () async -> Bool
    let input: SpeechLiveInput
    let open: (SpeechCaptureIdentity, @escaping @MainActor (SpeechCaptureIdentity) -> Void) -> Bool
    let send: (SpeechCaptureIdentity, SpeechPCMFrame) -> Void
    let finish: (SpeechCaptureIdentity) async -> TranscriptionOutcome
    let cancel: (SpeechCaptureIdentity) -> Void
}

@MainActor
struct SpeechLiveInput {
    let start: () throws -> AsyncStream<SpeechPCMFrame>
    let stop: () -> Void

}

/// The Learn → Talk entry reads this adapter from its environment. The shipped
/// environment is empty until there is an approved live route and provider.
@MainActor
struct TalkCallAudio {
    let isReplay: Bool
    let allowsLive: (SpeechCaptureScope) -> Bool
    let join: TalkLiveJoinAdapter
    let voice: (TalkLiveTicket, SpeechCaptureScope, CEFRLevel) -> SpeechLiveTransport
    let reply: (TalkLiveTicket?, [ChatTurn]) async -> Result<ConverseReply, TalkServiceFailure>
    var prepare: ((SpeechCaptureScope, CEFRLevel) -> Void)? = nil
    var interruptReply: ((TalkLiveTicket) -> Void)? = nil
    var acknowledgeCapture: ((SpeechCaptureIdentity) -> Void)? = nil
}

/// Events from the scoped media worker. Result payloads are Deepgram Results JSON;
/// voice and clock events use milliseconds from call start on a monotonic clock.
nonisolated enum TalkProviderInput: Sendable {
    case opened(SpeakRecognitionStream, offset: Double)
    case voice(active: Bool, at: Int)
    case result(Data, stream: SpeakRecognitionStream, segmentID: String, sequence: Int, at: Int)
    case tick(at: Int)
}

/// A capture returns its final acknowledgement only after delivering its final results.
/// Cancellation closes the capture immediately, including while finalization is pending.
@MainActor
struct TalkProviderCapture {
    let send: (SpeechPCMFrame) -> Void
    let finalize: () async -> Bool
    let cancel: () -> Void
}

@MainActor
struct TalkProviderConnection {
    let startCapture: (SpeechCaptureIdentity, @escaping @MainActor (TalkProviderInput) -> Void) -> TalkProviderCapture?
    let providers: ConverseReplyProviders
    let close: () -> Void
}

/// The host binds these capabilities to a verified, scoped service. The adapter
/// must apply server authorization and moderation before opening media or emitting dialogue.
@MainActor
struct TalkProviderAdapter {
    let consent: (SpeechCaptureScope) -> ConsentRecord?
    let issue: (TalkLiveTicket) async -> Result<TalkLiveCredential, TalkServiceFailure>
    let connect: (TalkLiveCredential, @escaping TalkLiveJoinAdapter.OnDisconnect) async
        -> Result<TalkProviderConnection, TalkServiceFailure>
}

extension TalkCallAudio {
    /// No route is installed until the host supplies credentials, verified consent,
    /// provider transport, authorized input, and a cancellable playback sink.
    static func provider(
        _ adapter: TalkProviderAdapter,
        input: SpeechLiveInput,
        permission: @escaping () async -> Bool,
        playback: TalkReplyPlayback<Int>,
        isReplay: Bool = false,
        fallbackReply: (([ChatTurn]) async -> Result<ConverseReply, TalkServiceFailure>)? = nil
    ) -> Self {
        let route = TalkProviderRoute(adapter: adapter, playback: playback)
        return Self(
            isReplay: isReplay,
            allowsLive: { route.currentConsent($0) != nil },
            join: route.join,
            voice: { ticket, _, _ in route.capture(for: ticket, input: input, permission: permission) },
            reply: { ticket, history in
                if let ticket { return await route.reply(ticket, history: history) }
                guard isReplay, let fallbackReply else { return .failure(.noKey) }
                return await fallbackReply(history)
            },
            prepare: { scope, level in route.prepare(scope, level: level) },
            interruptReply: { route.connection(for: $0)?.interrupt() },
            acknowledgeCapture: { route.acknowledge($0) }
        )
    }
}

@MainActor
private final class TalkProviderRoute {
    private let adapter: TalkProviderAdapter
    private let playback: TalkReplyPlayback<Int>
    private var scope: SpeechCaptureScope?
    private var level: CEFRLevel = .A1
    private var consent: ConsentRecord?
    private var active: TalkProviderCall?
    private var acceptedSegments: Set<String> = []
    private var pendingReceipts: [SpeechCaptureIdentity: Set<String>] = [:]
    private var replies: [UUID: ConverseReply] = [:]
    private var requests: [UUID: ConverseDialogueRequest] = [:]

    init(adapter: TalkProviderAdapter, playback: TalkReplyPlayback<Int>) {
        self.adapter = adapter
        self.playback = playback
    }

    func currentConsent(_ scope: SpeechCaptureScope) -> ConsentRecord? {
        guard scope.isValid, SpeakRouting.normalised(scope.targetLanguage) == "fr",
              case .conversation(let scenario) = scope.origin, ConverseScenario.all.contains(where: { $0.id == scenario }),
              let consent = adapter.consent(scope), consent.version >= Tuning.aiConsentVersion else { return nil }
        // A replacement consent belongs to a new call, including after a disconnect.
        if scope == self.scope, consent != self.consent { return nil }
        return consent
    }

    func prepare(_ scope: SpeechCaptureScope, level: CEFRLevel) {
        guard self.scope != scope else { return }
        let nextConsent = currentConsent(scope)
        active?.close()
        active = nil
        self.scope = scope
        self.level = level
        self.consent = nextConsent
        acceptedSegments.removeAll()
        pendingReceipts.removeAll()
        replies.removeAll()
        requests.removeAll()
    }

    func connection(for ticket: TalkLiveTicket) -> TalkProviderCall? {
        guard active?.ticket == ticket else { return nil }
        guard let authority = currentConsent(ticket.scope.capture), authority == consent else {
            active?.close()
            active = nil
            pendingReceipts.removeAll()
            return nil
        }
        return active
    }

    var join: TalkLiveJoinAdapter {
        TalkLiveJoinAdapter(authorize: { [self] ticket in
            ticket.scope.capture == scope && currentConsent(ticket.scope.capture) != nil
        }, issue: { [self] ticket in
            await adapter.issue(ticket)
        }, open: { [self] credential, disconnected in
            let ticket = credential.ticket
            guard scope == ticket.scope.capture, let approved = currentConsent(ticket.scope.capture) else {
                return .failure(.noKey)
            }
            let result = await adapter.connect(credential, disconnected)
            switch result {
            case .failure(let failure): return .failure(failure)
            case .success(let provider):
                guard !Task.isCancelled, scope == ticket.scope.capture, currentConsent(ticket.scope.capture) == approved else {
                    provider.close()
                    return .failure(.noKey)
                }
                active?.close()
                pendingReceipts.removeAll()
                let call = TalkProviderCall(
                    ticket: ticket, consent: approved, level: level, provider: provider, playback: playback,
                    accepts: { [weak self] segment in self?.acceptedSegments.contains(segment) == false },
                    stage: { [weak self] identity, segments in self?.pendingReceipts[identity] = segments },
                    isAuthorized: { [weak self] in self?.currentConsent(ticket.scope.capture) == approved },
                    disconnected: disconnected
                )
                active = call
                return .success(TalkLiveConnection { [weak self, call] in
                    if self?.active === call {
                        self?.active = nil
                        self?.pendingReceipts.removeAll()
                    }
                    call.close()
                })
            }
        })
    }

    func acknowledge(_ identity: SpeechCaptureIdentity) {
        guard let ticket = active?.ticket, ticket.scope.capture == identity.scope,
              connection(for: ticket) != nil, let receipt = pendingReceipts.removeValue(forKey: identity) else { return }
        acceptedSegments.formUnion(receipt)
    }

    func capture(for ticket: TalkLiveTicket, input: SpeechLiveInput, permission: @escaping () async -> Bool) -> SpeechLiveTransport {
        SpeechLiveTransport(permission: permission, input: input, open: { [self] id, onYield in
            connection(for: ticket)?.begin(id, stopInput: input.stop, yield: onYield) == true
        }, send: { [self] id, frame in
            connection(for: ticket)?.send(frame, for: id)
        }, finish: { [self] id in
            guard let call = connection(for: ticket) else { return .failed(.serviceUnavailable) }
            return await call.finish(id)
        }, cancel: { [self] id in
            if active?.ticket == ticket { active?.cancel(id) }
        })
    }

    func reply(_ ticket: TalkLiveTicket, history: [ChatTurn]) async -> Result<ConverseReply, TalkServiceFailure> {
        guard let call = connection(for: ticket), let last = history.last, last.role == .user,
              case .conversation(let scenarioID) = ticket.scope.capture.origin,
              let scenario = ConverseScenario.all.first(where: { $0.id == scenarioID }) else { return .failure(.noKey) }
        if let previous = replies[last.id] { return .success(previous) }
        let request = requests[last.id] ?? ConverseService.dialogueRequest(
            scenario: scenario, level: level, history: history, concepts: [],
            language: "fr", nativeLanguage: ticket.scope.capture.nativeLanguage
        )
        requests[last.id] = request
        let result = await call.reply(request)
        guard !Task.isCancelled, connection(for: ticket) === call else { return .failure(.serviceUnavailable) }
        if case .success(let reply) = result { replies[last.id] = reply }
        return result
    }
}

@MainActor
private final class TalkProviderCall {
    private struct Capture {
        let scope: TalkFrenchRecognition.Scope
        let stopInput: () -> Void
        let yield: @MainActor (SpeechCaptureIdentity) -> Void
        var media: TalkProviderCapture?
        var stream: SpeakRecognitionStream?
        var updates: [String: SpeakRecognitionEvent] = [:]
        var committed = false
        var finishing = false
    }

    let ticket: TalkLiveTicket
    private let consent: ConsentRecord
    private let level: CEFRLevel
    private let provider: TalkProviderConnection
    private let playback: TalkReplyPlayback<Int>
    private let accepts: (String) -> Bool
    private let stage: (SpeechCaptureIdentity, Set<String>) -> Void
    private let isAuthorized: () -> Bool
    private let disconnected: TalkLiveJoinAdapter.OnDisconnect
    private var capture: Capture?
    private var recognition: TalkFrenchRecognition?
    private var policy: TalkTurnPolicy
    private var pendingReply: TalkTurnPolicy.ReplyID?
    private var wake: TalkTurnPolicy.Wake?
    private var timer: Task<Void, Never>?
    private var now = 0
    private var highestCapture = 0
    private var attempt = 0
    private var interruptReply: (() -> Void)?
    private var closed = false

    init(ticket: TalkLiveTicket, consent: ConsentRecord, level: CEFRLevel, provider: TalkProviderConnection,
         playback: TalkReplyPlayback<Int>, accepts: @escaping (String) -> Bool,
         stage: @escaping (SpeechCaptureIdentity, Set<String>) -> Void,
         isAuthorized: @escaping () -> Bool, disconnected: @escaping TalkLiveJoinAdapter.OnDisconnect) {
        self.ticket = ticket
        self.consent = consent
        self.level = level
        self.provider = provider
        self.playback = playback
        self.accepts = accepts
        self.stage = stage
        self.isAuthorized = isAuthorized
        self.disconnected = disconnected
        policy = TalkTurnPolicy(scope: .init(capture: ticket.scope.capture, level: level))
    }

    private func canContinue() -> Bool {
        guard !closed else { return false }
        guard isAuthorized() else {
            close()
            disconnected(.requested)
            return false
        }
        return true
    }

    func begin(_ identity: SpeechCaptureIdentity, stopInput: @escaping () -> Void,
               yield: @escaping @MainActor (SpeechCaptureIdentity) -> Void) -> Bool {
        guard canContinue(), capture == nil, identity.scope == ticket.scope.capture, identity.generation > highestCapture else {
            return false
        }
        let scope = TalkFrenchRecognition.Scope(identity: identity, activity: .scenario, consent: consent)
        if recognition != nil {
            guard recognition?.resume(scope: scope) == true else { return false }
        } else {
            recognition = TalkFrenchRecognition(scope: scope, recogniser: .liveTagged)
            guard recognition != nil else { return false }
        }
        highestCapture = identity.generation
        capture = Capture(scope: scope, stopInput: stopInput, yield: yield)
        let media = provider.startCapture(identity) { [weak self] event in self?.receive(event, for: identity) }
        guard let media, capture?.scope == scope, canContinue() else {
            media?.cancel()
            cancel(identity)
            return false
        }
        capture?.media = media
        return true
    }

    func send(_ frame: SpeechPCMFrame, for identity: SpeechCaptureIdentity) {
        guard canContinue(), capture?.scope.identity == identity, capture?.finishing == false,
              frame.sampleRate.isFinite, frame.sampleRate > 0, !frame.samples.isEmpty,
              frame.samples.count.isMultiple(of: MemoryLayout<Float>.size) else { return }
        capture?.media?.send(frame)
    }

    private func receive(_ input: TalkProviderInput, for identity: SpeechCaptureIdentity) {
        guard canContinue(), let capture, capture.scope.identity == identity else { return }
        switch input {
        case .opened(let stream, let offset):
            if recognition?.open(stream, offset: offset, currentScope: capture.scope) == true {
                self.capture?.stream = stream
            }
        case .voice(let active, let at):
            guard advance(to: at) else { return }
            let turn = policy.inputID(segmentID: "capture-\(identity.generation)")
            apply(policy.receive(.voice(active: active), for: turn, at: at))
        case .result(let payload, let stream, let segment, let sequence, let at):
            guard stream == capture.stream, at >= now, at <= 86_400_000, accepts(segment),
                  let event = recognition?.receive(payload, stream: stream, segmentId: segment,
                                                   packetSequence: sequence, currentScope: capture.scope) else { return }
            guard advance(to: at) else { return }
            self.capture?.updates[segment] = event
            let snapshots = self.capture?.updates.values.sorted {
                ($0.words.first?.start ?? 0, $0.sequence) < ($1.words.first?.start ?? 0, $1.sequence)
            } ?? []
            let transcript = TalkTurnPolicy.Transcript(
                text: snapshots.map(\.text).joined(separator: " "),
                isFinal: snapshots.allSatisfy { $0.status == .final },
                containsOwnLanguage: snapshots.contains { $0.words.contains { $0.language == .native } },
                revision: event.sequence
            )
            let turn = policy.inputID(segmentID: "capture-\(identity.generation)")
            apply(policy.receive(.transcript(transcript), for: turn, at: at))
        case .tick(let at):
            guard advance(to: at), let wake = policy.wake, wake.deadlineMs <= now else { return }
            apply(policy.timer(wake, at: now))
        }
        scheduleWake()
    }

    private func advance(to at: Int) -> Bool {
        guard at >= now, at <= 86_400_000 else { return false }
        now = at
        return true
    }

    private func scheduleWake() {
        let next = policy.wake
        guard wake != next else { return }
        timer?.cancel()
        wake = next
        guard let next, let identity = capture?.scope.identity else { return }
        let delay = max(0, next.deadlineMs - now)
        timer = Task { [weak self] in
            do { try await Task.sleep(for: .milliseconds(delay)) } catch { return }
            guard let self else { return }
            self.wake = nil
            self.receive(.tick(at: max(self.now, next.deadlineMs)), for: identity)
        }
    }

    private func apply(_ decision: TalkTurnPolicy.Decision?) {
        switch decision?.action {
        case .commit(let commit):
            guard let capture, !capture.committed else { return }
            self.capture?.committed = true
            pendingReply = commit.reply
            if !capture.finishing { capture.yield(capture.scope.identity) }
        case .interrupt:
            interrupt()
        default:
            break
        }
    }

    func finish(_ identity: SpeechCaptureIdentity) async -> TranscriptionOutcome {
        guard canContinue(), let capture, capture.scope.identity == identity, !capture.finishing,
              let media = capture.media else { return .failed(.serviceUnavailable) }
        self.capture?.finishing = true
        let acknowledged = await media.finalize()
        guard canContinue(), !Task.isCancelled, let final = self.capture, final.scope == capture.scope else {
            cancel(identity)
            return .failed(.serviceUnavailable)
        }
        timer?.cancel()
        wake = nil
        guard acknowledged, let outcome = recognition?.finish(currentScope: final.scope) else {
            cancel(identity)
            return .failed(.serviceUnavailable)
        }
        self.capture = nil
        if outcome.text != nil {
            stage(identity, Set(final.updates.values.filter { $0.status == .final }.map(\.segmentId)))
        }
        if !final.committed {
            _ = policy.close(.cancel, at: now)
            policy = TalkTurnPolicy(scope: .init(capture: ticket.scope.capture, level: level))
            pendingReply = nil
        }
        return outcome
    }

    func cancel(_ identity: SpeechCaptureIdentity) {
        guard let capture, capture.scope.identity == identity else { return }
        self.capture = nil
        timer?.cancel()
        wake = nil
        capture.stopInput()
        capture.media?.cancel()
        recognition?.cancel()
        recognition = nil
        _ = policy.close(.cancel, at: now)
        policy = TalkTurnPolicy(scope: .init(capture: ticket.scope.capture, level: level))
        pendingReply = nil
    }

    func reply(_ request: ConverseDialogueRequest) async -> Result<ConverseReply, TalkServiceFailure> {
        guard canContinue(), interruptReply == nil else { return .failure(.serviceUnavailable) }
        let reply = pendingReply
        pendingReply = nil
        attempt += 1
        let id = attempt
        var prefix = ""
        var result: Result<ConverseReply, TalkServiceFailure>?
        let worker = ConverseReplyWorker(providers: provider.providers, playback: playback) { [weak self] signal in
            guard let self else { return }
            switch signal.event {
            case .playbackStarted:
                if let reply { self.apply(self.policy.playback(.started, for: reply, at: self.now)) }
            case .playedPrefix(let text):
                prefix = text
                if let reply { self.apply(self.policy.playback(.progressed(playedPrefix: text), for: reply, at: self.now)) }
            case .completed(let details):
                result = .success(details ?? ConverseReply(french: prefix, english: "", correction: nil))
                if let reply { self.apply(self.policy.playback(.ended, for: reply, at: self.now)) }
            case .failed(let failure):
                if case .dialogue(let reason) = failure { result = .failure(reason) }
                if let reply { self.apply(self.policy.playback(.failed, for: reply, at: self.now)) }
            case .interrupted, .firstToken, .firstAudio:
                break
            }
        }
        interruptReply = {
            worker.cancel(id)
            if !prefix.isEmpty { result = .success(ConverseReply(french: prefix, english: "", correction: nil)) }
        }
        let task = worker.start(id: id, request: request, canContinue: { [weak self] in self?.canContinue() == true })
        await withTaskCancellationHandler {
            await task?.value
        } onCancel: {
            task?.cancel()
        }
        interruptReply = nil
        guard canContinue(), !Task.isCancelled else { return .failure(.serviceUnavailable) }
        return result ?? .failure(.serviceUnavailable)
    }

    func interrupt() { interruptReply?() }

    func close() {
        guard !closed else { return }
        closed = true
        if let capture { cancel(capture.scope.identity) }
        interrupt()
        provider.close()
    }
}
