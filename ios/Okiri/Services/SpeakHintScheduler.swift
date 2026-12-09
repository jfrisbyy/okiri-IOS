import Foundation

nonisolated struct SpeakHintScope: Hashable, Sendable {
    let sessionId: String
    let generation: Int
    let language: String
    let nativeLanguage: String
    let level: CEFRLevel
}

nonisolated struct SpeakHintResult: Hashable, Sendable {
    let scope: SpeakHintScope
    let range: SpeakWordRange
    let revision: Int
    let span: String
    let display: BridgeDisplay
    let replaceBefore: Int
    let lemmaIds: [Int]
    let spanEndedAt: Date
}

nonisolated enum SpeakHintDestination: Hashable, Sendable {
    case live
    case recap
}

/// One scheduler belongs to one journal. A render acknowledgement is the only source of shown evidence.
@MainActor final class SpeakHintScheduler {
    private enum Phase { case recording, finished, cancelled }

    private struct Job {
        let request: BridgeRequest
        let context: BridgeContext
        let range: SpeakWordRange
        let revision: Int
        let endedAt: Date
        let learning: Set<Int>
        let knownProbability: (Int, Int) -> Double
        let authorized: () -> Bool
        let receive: (SpeakHintResult, SpeakHintDestination) -> Void

        var normalizedSpan: String {
            let phrase = context.span.split(whereSeparator: \.isWhitespace).map {
                $0.trimmingCharacters(in: .punctuationCharacters).lowercased()
            }.joined(separator: " ")
            return (request.sourceLanguage ?? request.nativeLanguage) + ":" + phrase
        }
    }

    private struct Ready {
        let result: SpeakHintResult
        let authorized: () -> Bool
        let receive: (SpeakHintResult, SpeakHintDestination) -> Void
    }

    static let liveCutoff: TimeInterval = 6
    private static let maxInFlight = 2
    private static let maxPerMinute = 12
    private static let maxSpanWords = 24
    private static let maxContextBytes = 1024

    private let scope: SpeakHintScope
    private let sessionStartedAt: Date
    private let request: (BridgeRequest) async throws -> BridgeResponse
    private let now: () -> Date
    private var phase = Phase.recording
    private var latest: [SpeakWordRange: Int] = [:]
    private var revisionFloor: [Int: Int] = [:]
    private var queue: [Job] = []
    private var running: [SpeakWordRange: Task<Void, Never>] = [:]
    private var ready: [SpeakWordRange: Ready] = [:]
    private var requestedAtRange: [String: SpeakWordRange] = [:]
    private var sends: [Date] = []
    private(set) var displayLatencies: [TimeInterval] = []

    init(scope: SpeakHintScope, sessionStartedAt: Date,
         request: @escaping (BridgeRequest) async throws -> BridgeResponse, now: @escaping () -> Date = Date.init) {
        self.scope = scope
        self.sessionStartedAt = sessionStartedAt
        self.request = request
        self.now = now
    }

    func submit(span: CodeSwitchSpan, revision: Int, words: [SpokenWord], sentences: [SpeakWordRange],
                spanEndedAt: Date, sourceLanguage: String? = nil, learning: Set<Int> = [],
                knownProbability: @escaping (Int, Int) -> Double = { _, _ in 0 },
                authorized: @escaping () -> Bool,
                receive: @escaping (SpeakHintResult, SpeakHintDestination) -> Void) {
        guard phase == .recording, authorized(), span.ended, revision >= 0,
              span.lang == .native || (span.lang == .unsure && sourceLanguage != nil),
              sourceLanguage != scope.language,
              span.range.first >= 0, span.range.last < words.count, span.range.count <= Self.maxSpanWords,
              words[span.range.indices].allSatisfy({ $0.state == .final }),
              let context = BridgeContext.make(words: words, sentences: sentences, span: span.range),
              context.span.utf8.count <= Self.maxContextBytes,
              context.before.joined(separator: " ").utf8.count <= Self.maxContextBytes,
              context.after.joined(separator: " ").utf8.count <= Self.maxContextBytes else { return }

        guard !span.range.indices.contains(where: { (revisionFloor[$0] ?? 0) > revision }),
              !latest.contains(where: { $0.key.overlaps(span.range) && $0.value >= revision }) else { return }
        supersede(overlapping: span.range, withRevision: revision)
        latest[span.range] = revision

        var body = context.request(sessionId: scope.sessionId, language: scope.language, nativeLanguage: scope.nativeLanguage,
                                   level: scope.level, learningLemmaIds: [], register: nil, checkTarget: span.checkTarget)
        body.sourceLanguage = sourceLanguage
        body.beforeInSentence = context.beforeInSentence
        body.generation = scope.generation
        body.revision = revision
        body.range = span.range
        guard queue.count < Self.maxPerMinute else { return }
        queue.append(Job(request: body, context: context, range: span.range, revision: revision, endedAt: spanEndedAt,
                         learning: learning, knownProbability: knownProbability, authorized: authorized, receive: receive))
        drain()
    }

    /// Call when the final transcript changes, including replacements with no eligible switch.
    func supersede(overlapping range: SpeakWordRange, withRevision revision: Int) {
        for index in range.indices {
            revisionFloor[index] = max(revisionFloor[index] ?? 0, revision)
        }
        for (previous, value) in latest where previous.overlaps(range) && value < revision {
            latest.removeValue(forKey: previous)
            queue.removeAll { $0.range == previous }
            ready.removeValue(forKey: previous)
            running[previous]?.cancel()
        }
    }

    /// A candidate can be ready within the budget and become late before the view renders.
    func didDisplay(_ result: SpeakHintResult, at date: Date) -> ShownBridge? {
        guard phase == .recording, result.scope == scope, let pending = ready[result.range],
              result == pending.result, latest[result.range] == result.revision else { return nil }
        ready.removeValue(forKey: result.range)
        guard pending.authorized() else { return nil }
        let latency = date.timeIntervalSince(result.spanEndedAt)
        guard latency >= 0, latency <= Self.liveCutoff else {
            pending.receive(result, .recap)
            return nil
        }
        displayLatencies.append(latency)
        return ShownBridge(range: result.range, span: result.span, fragment: result.display.fragment,
                           replaceBefore: result.replaceBefore, lemmaIds: result.lemmaIds,
                           shownAt: max(0, date.timeIntervalSince(sessionStartedAt)))
    }

    func finish() {
        guard phase == .recording else { return }
        phase = .finished
        queue.removeAll()
        let undisplayed = Array(ready.values)
        ready.removeAll()
        for entry in undisplayed where phase == .finished && entry.authorized() {
            entry.receive(entry.result, .recap)
        }
    }

    func cancel() {
        phase = .cancelled
        queue.removeAll()
        ready.removeAll()
        latest.removeAll()
        revisionFloor.removeAll()
        requestedAtRange.removeAll()
        for task in running.values { task.cancel() }
    }

    private func drain() {
        guard phase == .recording else { return }
        while running.count < Self.maxInFlight,
              let index = queue.firstIndex(where: { running[$0.range] == nil }) {
            let job = queue.remove(at: index)
            let normalized = job.normalizedSpan
            guard job.authorized(), requestedAtRange[normalized, default: job.range] == job.range,
                  reserveSend() else { continue }
            requestedAtRange[normalized] = job.range
            running[job.range] = Task { [weak self] in
                guard let self else { return }
                defer {
                    running.removeValue(forKey: job.range)
                    drain()
                }
                guard isCurrent(job) else { return }
                do {
                    accept(try await request(job.request), for: job)
                } catch let failure as SpeakAssistClient.Failure where failure.retryable {
                    guard phase == .recording, isCurrent(job), reserveSend() else { return }
                    if let response = try? await request(job.request) { accept(response, for: job) }
                } catch {
                    // Capture continues with an empty hint spot.
                }
            }
        }
    }

    private func reserveSend() -> Bool {
        let date = now()
        sends.removeAll { date.timeIntervalSince($0) >= 60 }
        guard sends.count < Self.maxPerMinute else { return false }
        sends.append(date)
        return true
    }

    private func isCurrent(_ job: Job) -> Bool {
        phase != .cancelled && !Task.isCancelled && latest[job.range] == job.revision && job.authorized()
    }

    private func accept(_ response: BridgeResponse, for job: Job) {
        guard isCurrent(job), response.v == SpeakSession.contractVersion,
              let suggestion = BridgePicker.pick(response, before: job.context.before, beforeInSentence: job.context.beforeInSentence,
                                                 after: job.context.after, learning: job.learning, knownProbability: job.knownProbability)
        else { return }

        let result = SpeakHintResult(scope: scope, range: job.range, revision: job.revision, span: job.context.span,
                                     display: suggestion.display, replaceBefore: suggestion.replaceBefore,
                                     lemmaIds: suggestion.candidate.lex?.lemmaIds ?? [], spanEndedAt: job.endedAt)
        let latency = now().timeIntervalSince(job.endedAt)
        guard phase == .recording, latency >= 0, latency <= Self.liveCutoff else {
            job.receive(result, .recap)
            return
        }
        ready[job.range] = Ready(result: result, authorized: job.authorized, receive: job.receive)
        job.receive(result, .live)
    }
}
