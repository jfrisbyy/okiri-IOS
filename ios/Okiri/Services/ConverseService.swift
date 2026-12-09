//
//  ConverseService.swift
//  Okiri
//
//  Drives a real, in-character French conversation with an AI tutor (public
//  client key from Config). The tutor stays in role for the chosen scenario,
//  replies naturally in French at the learner's level, and returns an English
//  translation plus — when the learner's last message had a mistake — the
//  corrected line, a kind note and the taxonomy concept it belongs to.
//
//  Every call resolves to a `TalkServiceFailure` on the way out (no key, offline,
//  service, bad reply) so the surfaces can show a learner-facing state instead
//  of a silent nil. The transcript model and the reply parser live in
//  `ConverseRecap.swift` (harness-compiled).
//

import Foundation
import Network
import Observation

// MARK: - Reachability (E11)

/// A tiny network-path observer so the talk surfaces can refuse to open a call
/// they cannot hold. `isReachable` is optimistic until the first path update.
@MainActor
@Observable
final class NetworkReachability {
    static let shared = NetworkReachability()

    private(set) var isReachable = true
    private let monitor = NWPathMonitor()
    private var started = false

    private init() {}

    /// Start observing (idempotent).
    func start() {
        guard !started else { return }
        started = true
        monitor.pathUpdateHandler = { path in
            let reachable = path.status == .satisfied
            Task { @MainActor in NetworkReachability.shared.isReachable = reachable }
        }
        monitor.start(queue: DispatchQueue(label: "ff.reachability"))
    }

    /// Re-read the current path (used by "Try again" buttons).
    func refresh() {
        start()
        isReachable = monitor.currentPath.status == .satisfied
    }
}

// MARK: - Shared chat-completion client

/// One place the talk surfaces call the chat model. Returns the raw assistant
/// text or the learner-facing failure it maps to; never throws, never nil.
nonisolated enum TalkModelClient {
    /// The chat model is reached through the `llm-proxy` function (the key lives on the server).
    static var hasKey: Bool { ProxyClient.isAvailable }

    /// `guard` names the surface (Kiri = `.coach`, a Talk/Text scene = `.inCharacter`):
    /// the proxy then applies the guardrails and answers with a `safety` verdict
    /// (`SafetyGuard.swift`). Nil for every other use of the chat model.
    static func complete(messages: [[String: String]], temperature: Double, timeout: TimeInterval,
                         guard mode: SpeakCallMode? = nil) async -> Result<String, TalkServiceFailure> {
        guard hasKey else { return .failure(.noKey) }
        // Signed out reads as "no key": the learner has no session to call the proxy with.
        let guardValue = mode.flatMap { TalkSafety.guardValue(for: $0) }
        // Every talk surface sends the learner's own words (AS-2): the consent gate applies.
        guard let request = await ProxyClient.chat(messages: messages, temperature: temperature, timeout: timeout,
                                                   guard: guardValue, learnerContent: true) else {
            return .failure(.noKey)
        }

        let data: Data
        let response: URLResponse
        do {
            try Task.checkCancellation()
            (data, response) = try await URLSession.shared.data(for: request)
        } catch {
            return .failure(TalkServiceFailure.classify(error))
        }
        if let http = response as? HTTPURLResponse, let failure = TalkServiceFailure.classify(statusCode: http.statusCode) {
            return .failure(failure)
        }
        return interpret(data)
    }

    /// The reply in a proxy answer: the guardrails' verdict first (a withheld reply
    /// is a `.safetyDeclined` failure, never an empty "bad response"), then the text.
    static func interpret(_ data: Data, resources: @autoclosure () -> CrisisResources = .current,
                          requireModeration: Bool = false) -> Result<String, TalkServiceFailure> {
        guard let decoded = try? JSONDecoder().decode(ChatCompletionResponse.self, from: data) else {
            return .failure(.badResponse)
        }
        if let safety = decoded.safety, let notice = SafetyNotice.from(safety, resources: resources()) {
            return .failure(.safetyDeclined(notice))
        }
        if requireModeration {
            guard let safety = decoded.safety, safety.v == Tuning.safetyWireVersion, safety.checked, safety.action == .allow else {
                return .failure(.serviceUnavailable)
            }
        }
        guard let content = decoded.choices.first?.message.content,
              !content.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return .failure(.badResponse)
        }
        return .success(content)
    }

    private struct ChatCompletionResponse: Decodable {
        struct Choice: Decodable { let message: Message }
        struct Message: Decodable { let content: String? }
        let choices: [Choice]
        /// Present on a guarded request only.
        let safety: SafetyVerdict?
    }
}

// MARK: - Converse

nonisolated enum ConverseService {
    static var hasKey: Bool { TalkModelClient.hasKey }

    /// The tutor's next reply given the conversation so far. `concepts` is the
    /// taxonomy the tutor may name a correction's concept from; any id outside it
    /// is dropped by the parser.
    static func reply(
        scenario: ConverseScenario,
        level: CEFRLevel,
        history: [ChatTurn],
        concepts: [Concept]
    ) async -> Result<ConverseReply, TalkServiceFailure> {
        await reply(dialogueRequest(scenario: scenario, level: level, history: history, concepts: concepts))
    }

    /// Project a frozen call and its committed transcript onto the dialogue fields
    /// the providers need. Call, turn, profile, class and consent identifiers stay with the caller.
    static func dialogueRequest(
        scenario: ConverseScenario,
        level: CEFRLevel,
        history: [ChatTurn],
        concepts: [Concept],
        mode: SpeakCallMode = .inCharacter,
        language: String = "fr",
        nativeLanguage: String = "en"
    ) -> ConverseDialogueRequest {
        let locale = Locale(identifier: "en")
        let target = locale.localizedString(forLanguageCode: language) ?? language
        let native = locale.localizedString(forLanguageCode: nativeLanguage) ?? nativeLanguage
        let roleInstruction = mode == .inCharacter
            ? "Stay fully in character for this scenario."
            : "Coach as Kiri, a supportive conversation partner. Help the learner express themselves and continue the exchange."
        let system = """
        You are a friendly \(target) conversation tutor with a \(native)-speaking learner.
        Scenario: "\(scenario.title)" (\(scenario.titleFrench)). \(scenario.description)
        \(roleInstruction) The learner's level is \(level.rawValue) (CEFR), so keep your \(target) natural but level-appropriate — simpler at A1/A2, richer at B1+.
        Reply ONLY with minified JSON, no markdown, in this exact shape:
        {"french":"your spoken reply in \(target) (1-2 sentences, conversational)","english":"its \(native) translation","correction":"a SHORT, kind \(native) note on the mistake in the learner's last message, else empty string","correctedFrench":"the learner's last message rewritten correctly and naturally, else empty string","correctedEnglish":"\(native) translation of correctedFrench, else empty string","conceptId":"the id from the list below that best names the mistake, else empty string"}
        Only fill correction/correctedFrench when the learner's last message actually had a grammar, vocabulary or usage mistake; if it was fine, leave all three empty.
        Concept ids you may use for conceptId (use the id exactly, or empty string):
        \(ConceptIdFilter.promptList(concepts))
        Keep replies concise so the conversation flows. Always move the scene forward and, when natural, ask the learner a question.
        """

        var messages: [[String: String]] = [["role": "system", "content": system]]
        // Seed with the greeting so the model has the opening context.
        messages.append(["role": "assistant", "content": scenario.greetingFrench])
        for (index, turn) in history.enumerated() where !turn.french.isEmpty {
            // The opening greeting is already seeded above.
            if index == 0, turn.role == .tutor, turn.french == scenario.greetingFrench { continue }
            messages.append(["role": turn.role == .tutor ? "assistant" : "user", "content": turn.french])
        }

        return ConverseDialogueRequest(messages: messages, mode: mode, language: language, concepts: concepts)
    }

    static func dialogueRequest(
        config: SpeakCallConfig, scenario: ConverseScenario, history: [ChatTurn], concepts: [Concept]
    ) -> ConverseDialogueRequest {
        dialogueRequest(scenario: scenario, level: config.level ?? .A1, history: history, concepts: concepts,
                        mode: config.mode, language: config.language, nativeLanguage: config.nativeLanguage)
    }

    /// The deployed proxy returns a complete, moderated reply. It contributes one approved speech
    /// segment to the same consumer as an injected source of approved text chunks.
    static func approvedDialogue(_ input: ConverseDialogueRequest) async throws -> ConverseReplyProviders.DialogueStream {
        let reply = try await reply(input).get()
        try Task.checkCancellation()
        return AsyncThrowingStream { stream in
            stream.yield(.text(reply.french, endsSegment: true))
            stream.yield(.details(reply))
            stream.finish()
        }
    }

    private static func reply(_ input: ConverseDialogueRequest) async -> Result<ConverseReply, TalkServiceFailure> {
        let result = await TalkModelClient.complete(messages: input.messages, temperature: Tuning.converseReplyTemperature,
                                                    timeout: Tuning.converseReplyTimeout, guard: input.mode)
        switch result {
        case .failure(let failure):
            return .failure(failure)
        case .success(let content):
            guard let reply = ConverseReplyParser.parse(content, concepts: input.concepts) else { return .failure(.badResponse) }
            return .success(reply)
        }
    }

    /// A natural French phrase the learner could say next.
    static func hint(scenario: ConverseScenario, level: CEFRLevel, history: [ChatTurn]) async -> Result<ConverseReply, TalkServiceFailure> {
        let last = history.last(where: { $0.role == .tutor })?.french ?? scenario.greetingFrench
        let system = """
        You are helping an English speaker (level \(level.rawValue)) reply during a French conversation about "\(scenario.title)".
        The other person just said: "\(last)".
        Suggest ONE natural thing the learner could say back, at their level.
        Reply ONLY with minified JSON: {"french":"the suggested reply","english":"its translation","correction":""}
        """
        let result = await TalkModelClient.complete(messages: [["role": "system", "content": system]],
                                                    temperature: Tuning.converseHintTemperature, timeout: Tuning.converseHintTimeout,
                                                    guard: .inCharacter)
        switch result {
        case .failure(let failure):
            return .failure(failure)
        case .success(let content):
            guard let reply = ConverseReplyParser.parse(content) else { return .failure(.badResponse) }
            return .success(reply)
        }
    }
}

// MARK: - Cancellable Talk reply consumer

nonisolated struct ConverseDialogueRequest {
    let messages: [[String: String]]
    let mode: SpeakCallMode
    let language: String
    let concepts: [Concept]
}

/// Only text cleared by the dialogue provider's safety gate can enter this stream.
/// Chunks preserve whitespace so completed speech reconstructs the exact reply prefix.
nonisolated enum ConverseDialogueFrame {
    case text(String, endsSegment: Bool)
    case details(ConverseReply)
}

@MainActor
struct ConverseReplyProviders {
    typealias DialogueStream = AsyncThrowingStream<ConverseDialogueFrame, Error>
    /// Each frame is a self-contained playable clip for the requested speech segment.
    typealias AudioStream = AsyncThrowingStream<Data, Error>

    let dialogue: (ConverseDialogueRequest) async throws -> DialogueStream
    let synthesize: (_ text: String, _ language: String) async throws -> AudioStream
}

nonisolated struct TalkReplyAudioFrame<ID: Hashable> {
    let id: ID
    let sequence: Int
    let data: Data
}

nonisolated enum TalkReplyPlaybackResult {
    case played
    case interrupted
    case failed
}

@MainActor
struct TalkReplyPlayback<ID: Hashable> {
    /// Acknowledge audible start with the callback. Return .played only after the entire clip plays.
    let play: (TalkReplyAudioFrame<ID>, @escaping @MainActor () -> Void) async -> TalkReplyPlaybackResult
    /// Stop only this generation and discard its queued audio before returning.
    let stop: (ID) -> Void
}

nonisolated enum TalkReplyFailure: Equatable {
    case dialogue(TalkServiceFailure)
    case synthesis(MediaServiceFailure)
    case playback
}

nonisolated enum TalkReplyEvent {
    case firstToken
    case firstAudio
    case playbackStarted
    /// The cumulative exact prefix confirmed by completed, aligned speech segments.
    case playedPrefix(String)
    case completed(ConverseReply?)
    case interrupted
    case failed(TalkReplyFailure)
}

nonisolated struct TalkReplySignal<ID: Hashable> {
    let id: ID
    let event: TalkReplyEvent
    let uptimeNanoseconds: UInt64
}

/// One worker per call. The caller allocates reply generations and holds the frozen
/// admission context; providers receive only the projected dialogue and synthesis inputs.
@MainActor
final class ConverseReplyWorker<ID: Hashable> {
    private struct ActiveReply {
        let id: ID
        let canContinue: @MainActor () -> Bool
        var task: Task<Void, Never>?
        var playingFrame: Int?
        var hasStartedPlayback = false
    }

    private let providers: ConverseReplyProviders
    private let playback: TalkReplyPlayback<ID>
    private let observe: @MainActor (TalkReplySignal<ID>) -> Void
    private var active: ActiveReply?
    private var admitted: Set<ID> = []
    private var finished = false

    init(providers: ConverseReplyProviders, playback: TalkReplyPlayback<ID>,
         observe: @escaping @MainActor (TalkReplySignal<ID>) -> Void) {
        self.providers = providers
        self.playback = playback
        self.observe = observe
    }

    /// Reuse the original request on retry, with the newly admitted generation.
    /// The gate checks the original scope and the current consent and entitlement.
    @discardableResult
    func start(id: ID, request: ConverseDialogueRequest, canContinue: @escaping @MainActor () -> Bool) -> Task<Void, Never>? {
        guard !finished, !admitted.contains(id), canContinue() else { return nil }
        if let previous = active?.id {
            cancel(previous)
            // Stopping the adapter can synchronously close or replace this reply.
            guard !finished, active == nil, !admitted.contains(id), canContinue() else { return nil }
        }
        admitted.insert(id)
        active = ActiveReply(id: id, canContinue: canContinue)
        let task = Task { await consume(id, request: request) }
        active?.task = task
        return task
    }

    func cancel(_ id: ID) {
        guard let reply = active, reply.id == id else { return }
        active = nil
        reply.task?.cancel()
        playback.stop(id)
    }

    func finish() {
        guard !finished else { return }
        finished = true
        if let id = active?.id { cancel(id) }
    }

    private func owns(_ id: ID) -> Bool {
        guard let reply = active, reply.id == id else { return false }
        guard reply.task?.isCancelled != true, reply.canContinue() else {
            cancel(id)
            return false
        }
        return true
    }

    private func emit(_ event: TalkReplyEvent, id: ID) {
        observe(TalkReplySignal(id: id, event: event, uptimeNanoseconds: DispatchTime.now().uptimeNanoseconds))
    }

    private func end(_ event: TalkReplyEvent, id: ID) {
        guard owns(id) else { return }
        active = nil
        emit(event, id: id)
    }

    private func consume(_ id: ID, request: ConverseDialogueRequest) async {
        defer { cancel(id) }
        guard owns(id) else { return }
        var firstToken = true
        var sequence = 0
        var segment = ""
        var playedPrefix = ""
        var details: ConverseReply?

        do {
            let dialogue = try await providers.dialogue(request)
            guard owns(id) else { return }
            for try await frame in dialogue {
                guard owns(id) else { return }
                guard details == nil else { throw TalkServiceFailure.badResponse }
                switch frame {
                case .details(let reply):
                    guard segment.isEmpty, !playedPrefix.isEmpty, reply.french == playedPrefix else {
                        throw TalkServiceFailure.badResponse
                    }
                    details = reply
                case .text(let text, let endsSegment):
                    if firstToken, !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        firstToken = false
                        emit(.firstToken, id: id)
                    }
                    segment += text
                    guard endsSegment else { continue }
                    let spoken = segment.trimmingCharacters(in: .whitespacesAndNewlines)
                    guard !spoken.isEmpty else { throw TalkServiceFailure.badResponse }
                    guard owns(id),
                          let nextSequence = await playSegment(spoken, language: request.language, id: id, sequence: sequence),
                          owns(id) else { return }
                    sequence = nextSequence
                    playedPrefix += segment
                    segment = ""
                    emit(.playedPrefix(playedPrefix), id: id)
                }
            }
            guard !playedPrefix.isEmpty, segment.isEmpty else { throw TalkServiceFailure.badResponse }
            end(.completed(details), id: id)
        } catch {
            end(.failed(.dialogue(error as? TalkServiceFailure ?? TalkServiceFailure.classify(error))), id: id)
        }
    }

    private func playSegment(_ text: String, language: String, id: ID, sequence: Int) async -> Int? {
        var nextSequence = sequence
        do {
            let audio = try await providers.synthesize(text, language)
            guard owns(id) else { return nil }
            for try await data in audio {
                guard owns(id) else { return nil }
                guard !data.isEmpty else { throw MediaServiceFailure.serviceError }
                let frame = TalkReplyAudioFrame(id: id, sequence: nextSequence, data: data)
                if frame.sequence == 0 { emit(.firstAudio, id: id) }
                guard owns(id) else { return nil }
                active?.playingFrame = frame.sequence
                let result = await playback.play(frame) { [weak self] in
                    self?.acknowledgePlaybackStart(frame)
                }
                guard owns(id) else { return nil }
                active?.playingFrame = nil
                switch result {
                case .played:
                    nextSequence += 1
                case .interrupted:
                    end(.interrupted, id: id)
                    return nil
                case .failed:
                    end(.failed(.playback), id: id)
                    return nil
                }
            }
            guard nextSequence > sequence else { throw MediaServiceFailure.serviceError }
            return nextSequence
        } catch {
            end(.failed(.synthesis(error as? MediaServiceFailure ?? MediaServiceFailure.classify(error))), id: id)
            return nil
        }
    }

    private func acknowledgePlaybackStart(_ frame: TalkReplyAudioFrame<ID>) {
        guard owns(frame.id), active?.playingFrame == frame.sequence, active?.hasStartedPlayback == false else { return }
        active?.hasStartedPlayback = true
        emit(.playbackStarted, id: frame.id)
    }
}
