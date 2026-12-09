import Foundation

nonisolated enum LiveClassRole: String, Codable, Sendable {
    case host, student, display
}

nonisolated enum LiveClassPhase: String, Decodable, Sendable {
    case idle, lobby, open, closed, revealed, ended
}

nonisolated enum LiveClassKind: String, Codable, CaseIterable, Identifiable, Sendable {
    case card, poll, quiz, exit

    var id: String { rawValue }
    var checksAnswer: Bool { self == .quiz || self == .exit }

    var title: String {
        switch self {
        case .card: "Shared card"
        case .poll: "Poll"
        case .quiz: "Quiz"
        case .exit: "Exit ticket"
        }
    }
}

nonisolated struct LiveClassOption: Codable, Identifiable, Equatable, Sendable {
    var id: String = UUID().uuidString
    var text: String
}

nonisolated struct LiveClassDraftStep: Encodable, Identifiable, Sendable {
    var id: String = UUID().uuidString
    var kind: LiveClassKind = .quiz
    var prompt = ""
    var options = [LiveClassOption(text: ""), LiveClassOption(text: "")]
    var correctOptionID: String?
    var seconds: Int? = 20
    var approved = false
    var sourceID: String?
    var sourceRevision: String?

    var ready: Bool {
        if kind == .card {
            return [sourceID, sourceRevision].allSatisfy {
                !($0 ?? "").trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            }
        }
        return (1...1_000).contains(prompt.trimmingCharacters(in: .whitespacesAndNewlines).count)
            && (2...4).contains(options.count)
            && options.allSatisfy { (1...500).contains($0.text.trimmingCharacters(in: .whitespacesAndNewlines).count) }
            && (!kind.checksAnswer || (approved && options.contains { $0.id == correctOptionID }))
    }

    var submission: Self {
        var submitted = self
        if !kind.checksAnswer { submitted.correctOptionID = nil }
        if kind == .card {
            submitted.options = []
            submitted.seconds = nil
        }
        return submitted
    }
}

nonisolated struct LiveClassListing: Decodable, Identifiable, Sendable {
    let id: UUID
    let name: String
    let targetLanguage: String
    let role: String
    let sessionID: UUID?
}

nonisolated struct LiveClassStep: Decodable, Sendable {
    let id: String
    let kind: LiveClassKind
    let prompt: String?
    let options: [LiveClassOption]?
    let openedAt: Date?
    let closesAt: Date?
    let sourceID: String?
    let sourceRevision: String?
    let caption: String?
    let unavailable: Bool?
    let showCountdown: Bool?
}

nonisolated struct LiveClassSnapshot: Decodable, Sendable {
    let classID: UUID
    let sessionID: UUID?
    let sequence: Int
    let phase: LiveClassPhase
    let role: LiveClassRole
    let targetLanguage: String
    let serverTime: Date
    let step: LiveClassStep?
    let submission: Submission?
    let result: Result?
    let board: Board?
    let learner: Learner?

    private enum CodingKeys: String, CodingKey {
        case classID, sessionID, sequence, phase, role, targetLanguage, serverTime, step, submission, result, board
        case learner = "self"
    }

    nonisolated struct Result: Decodable, Sendable {
        let counts: [String: Int]
        let correctOptionID: String?
    }

    nonisolated struct Board: Decodable, Sendable {
        let mode: String
        let leaders: [Leader]
    }

    nonisolated struct Leader: Decodable, Sendable {
        let name: String
        let points: Int
        let rank: Int
    }

    nonisolated struct Learner: Decodable, Sendable {
        let answered: Bool
        let points: Int
        let rank: Int?
    }

    nonisolated struct Submission: Decodable, Sendable {
        let status: String
    }
}

nonisolated struct LiveClassPair: Decodable, Sendable {
    let displayToken: String
    let expiresAt: Date
}

nonisolated struct LiveClassScope: Equatable, Sendable {
    let accountID: UUID
    let classID: UUID
    let target: String
    let role: LiveClassRole

    func permits(_ snapshot: LiveClassSnapshot) -> Bool {
        snapshot.classID == classID && snapshot.targetLanguage == target && snapshot.role == role
    }
}

nonisolated struct LiveClassCursor {
    enum Decision: Equatable {
        case accept, ignore, refresh
    }

    let scope: LiveClassScope
    let sessionID: UUID
    private(set) var sequence: Int?
    private var serverTime: Date?

    init(scope: LiveClassScope, sessionID: UUID) {
        self.scope = scope
        self.sessionID = sessionID
    }

    /// Authoritative reads may bridge a missed event. An event alone may only
    /// advance the current session by one, and can never roll it back.
    mutating func receive(_ snapshot: LiveClassSnapshot, authoritative: Bool) -> Decision {
        guard scope.permits(snapshot), snapshot.sessionID == sessionID,
              snapshot.sequence >= 0 else { return .ignore }
        if let sequence, let serverTime {
            guard snapshot.sequence >= sequence,
                  snapshot.sequence > sequence || snapshot.serverTime >= serverTime else { return .ignore }
            if !authoritative && snapshot.sequence > sequence && snapshot.sequence - sequence > 1 {
                return .refresh
            }
        } else if !authoritative {
            return .refresh
        }
        sequence = snapshot.sequence
        serverTime = snapshot.serverTime
        return .accept
    }
}

nonisolated struct LiveClassRecovery {
    private var failures = 0
    var polling: Bool { failures >= 2 }

    mutating func failed() { failures += 1 }
    mutating func renewed() { failures = 0 }
}

nonisolated struct LiveClassSSE {
    enum Event: Equatable {
        case snapshot(Data)
        case rejected(Data)
    }

    private var name = ""
    private var data = ""

    mutating func receive(_ line: String) -> Event? {
        if line.isEmpty {
            defer { name = ""; data = "" }
            if name == "error" { return .rejected(Data(data.utf8)) }
            if name == "snapshot", !data.isEmpty { return .snapshot(Data(data.utf8)) }
        } else if line.hasPrefix("event:") {
            name = field(line, dropping: 6)
        } else if line.hasPrefix("data:") {
            if !data.isEmpty { data += "\n" }
            data += field(line, dropping: 5)
        }
        return nil
    }

    private func field(_ line: String, dropping prefixLength: Int) -> String {
        let value = line.dropFirst(prefixLength)
        return String(value.first == " " ? value.dropFirst() : value)
    }
}

nonisolated struct LiveClassClient {
    enum Failure: Error {
        case access, conflict, invalid, refresh, transport
    }

    struct Request: Encodable, Sendable {
        let operation: String
        var classID: UUID?
        var sessionID: UUID?
        var expectedSequence: Int?
        var commandID: UUID?
        var action: String?
        var steps: [LiveClassDraftStep]?
        var scoring: String?
        var board: String?
        var stepID: String?
        var optionID: String?
        var elapsedMs: Int?
        var role: LiveClassRole?

        private enum CodingKeys: String, CodingKey {
            case operation, classID, sessionID, expectedSequence, commandID, action, steps, scoring, board, stepID, optionID, elapsedMs, role
        }

        func encode(to encoder: Encoder) throws {
            var out = encoder.container(keyedBy: CodingKeys.self)
            try out.encode(operation, forKey: .operation)
            try out.encodeIfPresent(classID?.uuidString.lowercased(), forKey: .classID)
            try out.encodeIfPresent(sessionID?.uuidString.lowercased(), forKey: .sessionID)
            try out.encodeIfPresent(commandID?.uuidString.lowercased(), forKey: .commandID)
            try out.encodeIfPresent(expectedSequence, forKey: .expectedSequence)
            try out.encodeIfPresent(action, forKey: .action)
            try out.encodeIfPresent(steps, forKey: .steps)
            try out.encodeIfPresent(scoring, forKey: .scoring)
            try out.encodeIfPresent(board, forKey: .board)
            try out.encodeIfPresent(stepID, forKey: .stepID)
            try out.encodeIfPresent(optionID, forKey: .optionID)
            try out.encodeIfPresent(elapsedMs, forKey: .elapsedMs)
            try out.encodeIfPresent(role, forKey: .role)
        }
    }

    var session: URLSession = .shared

    func classes(accountID: UUID) async throws -> [LiveClassListing] {
        let result: Directory = try await send(Request(operation: "classes", role: .host), accountID: accountID)
        return result.classes
    }

    func snapshot(_ scope: LiveClassScope, sessionID: UUID? = nil) async throws -> LiveClassSnapshot {
        try await send(Request(operation: "snapshot", classID: scope.classID, sessionID: sessionID, role: scope.role),
                       accountID: scope.accountID)
    }

    func transition(_ request: Request, scope: LiveClassScope) async throws -> LiveClassSnapshot {
        try await send(request, accountID: scope.accountID)
    }

    func pair(scope: LiveClassScope, sessionID: UUID) async throws -> LiveClassPair {
        try await send(Request(operation: "pair", classID: scope.classID, sessionID: sessionID), accountID: scope.accountID)
    }

    /// One bounded authenticated connection. The monitor owns recovery and the polling fallback.
    func stream(scope: LiveClassScope, sessionID: UUID,
                receive: @Sendable (LiveClassSnapshot) async throws -> Void) async throws {
        #if canImport(Darwin)
        let request = try await makeRequest(Request(operation: "snapshot", classID: scope.classID,
                                                    sessionID: sessionID, role: scope.role), accountID: scope.accountID, streaming: true)
        let (bytes, response) = try await session.bytes(for: request)
        try Self.check(response)
        guard (response as? HTTPURLResponse)?.value(forHTTPHeaderField: "Content-Type")?
            .lowercased().hasPrefix("text/event-stream") == true else { throw Failure.transport }
        var parser = LiveClassSSE()
        var lineBytes = Data()
        let connectedAt = ContinuousClock.now
        for try await byte in bytes {
            try Task.checkCancellation()
            if byte != 10 {
                guard lineBytes.count < 128 * 1024 else { throw Failure.transport }
                lineBytes.append(byte)
                continue
            }
            if lineBytes.last == 13 { lineBytes.removeLast() }
            guard let line = String(data: lineBytes, encoding: .utf8) else { throw Failure.transport }
            lineBytes.removeAll(keepingCapacity: true)
            switch parser.receive(line) {
            case .snapshot(let data):
                let snapshot = try Self.decode(LiveClassSnapshot.self, data: data)
                try await receive(snapshot)
            case .rejected(let data):
                switch (try? Self.decode(StreamError.self, data: data))?.error {
                case "scope_denied", "authentication_required", "session_unavailable": throw Failure.access
                case "refresh_required": throw Failure.refresh
                default: throw Failure.transport
                }
            case nil: break
            }
        }
        // The Edge stream renews after 90 seconds even when healthy.
        if connectedAt.duration(to: ContinuousClock.now) >= .seconds(85) { return }
        #endif
        throw Failure.transport
    }

    private struct Directory: Decodable { let classes: [LiveClassListing] }
    private struct StreamError: Decodable { let error: String }

    private func send<Value: Decodable>(_ input: Request, accountID: UUID) async throws -> Value {
        let request = try await makeRequest(input, accountID: accountID)
        let (data, response) = try await session.data(for: request)
        try Self.check(response)
        return try Self.decode(Value.self, data: data)
    }

    private func makeRequest(_ input: Request, accountID: UUID, streaming: Bool = false) async throws -> URLRequest {
        guard ProxyClient.isAvailable, let url = ProxyClient.functionURL("live-class") else { throw Failure.transport }
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: streaming ? 15 : 8)
        request.httpMethod = "POST"
        request.httpBody = try JSONEncoder().encode(input)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(streaming ? "text/event-stream" : "application/json", forHTTPHeaderField: "Accept")
        guard let signed = await ProxyClient.authorized(request, expectedUserID: accountID.uuidString) else {
            throw Failure.access
        }
        return signed
    }

    private static func check(_ response: URLResponse) throws {
        switch (response as? HTTPURLResponse)?.statusCode {
        case 200: break
        case 401, 403, 404: throw Failure.access
        case 400: throw Failure.invalid
        case 409: throw Failure.conflict
        default: throw Failure.transport
        }
    }

    static func decode<Value: Decodable>(_ type: Value.Type, data: Data) throws -> Value {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .custom { value in
            let container = try value.singleValueContainer()
            let text = try container.decode(String.self)
            let format = ISO8601DateFormatter()
            format.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
            if let date = format.date(from: text) { return date }
            format.formatOptions = [.withInternetDateTime]
            if let date = format.date(from: text) { return date }
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Invalid live timestamp")
        }
        return try decoder.decode(type, from: data)
    }
}
