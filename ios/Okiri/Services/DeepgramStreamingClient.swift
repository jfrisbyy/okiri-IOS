import Foundation
#if canImport(AVFoundation)
import AVFoundation
#endif

nonisolated struct DeepgramStreamGrant {
    let identity: SpeechCaptureIdentity
    let bearer: String
    let expiresAt: Date
}

nonisolated enum DeepgramStreamFailure: Error, Equatable, Sendable {
    case notAuthorized
    case invalidConfiguration
    case invalidAudio
    case notConnected
    case connectionLost
    case finalizationTimedOut
}

nonisolated enum DeepgramWebSocketMessage: Sendable {
    case binary(Data)
    case text(String)
}

@MainActor
struct DeepgramSocket {
    let send: (DeepgramWebSocketMessage) async throws -> Void
    let receive: () async throws -> DeepgramWebSocketMessage
    let close: () -> Void
}

/// Deepgram Nova-3 live recognition for an explicitly approved French capture.
/// One client belongs to one personal session. The caller obtains a scoped,
/// short-lived grant for each opened connection and chooses when to reconnect.
/// This transport never retries or resends learner audio.
@MainActor
final class DeepgramStreamingClient {
    private struct MessageHeader: Decodable {
        let type: String
        let start: Double?
        let speechFinal: Bool?

        enum CodingKeys: String, CodingKey {
            case type, start
            case speechFinal = "speech_final"
        }
    }

    private struct Capture {
        let id: UUID
        let stream: SpeakRecognitionStream
        let offset: Double
        let socket: DeepgramSocket
        let isAuthorized: () -> Bool
        let nowMilliseconds: () -> Int
        let receive: (TalkProviderInput) -> Void
        let disconnected: (DeepgramStreamFailure) -> Void
        var packetSequence = 0
        var sending = false
        var finalization: CheckedContinuation<Void, Error>?
    }

    private static let sampleRate = 16_000.0
    private static let maxFrameSeconds = 1.0
    private static let maxFrameBytes = 192_000 * MemoryLayout<Float>.size
    private static let maxMessageBytes = 256 * 1024

    private let openSocket: (URLRequest) throws -> DeepgramSocket
    private let finalTimeout: Duration
    private let clock = ContinuousClock()
    private let started: ContinuousClock.Instant
    private var capture: Capture?
    private var scope: SpeechCaptureScope?
    private var highestCaptureGeneration = 0
    private var highestStreamGeneration = 0
    private var reader: Task<Void, Never>?
    private var closing: Task<Void, Never>?
    private var timeout: Task<Void, Never>?
    #if canImport(AVFoundation)
    private var converter: AVAudioConverter?
    #endif

    convenience init() {
        self.init(openSocket: Self.networkSocket)
    }

    init(openSocket: @escaping (URLRequest) throws -> DeepgramSocket, finalTimeout: Duration = .seconds(2)) {
        self.openSocket = openSocket
        self.finalTimeout = finalTimeout
        started = clock.now
    }

    func start(identity: SpeechCaptureIdentity, stream: SpeakRecognitionStream, offset: Double,
               recogniser: SpeakRecogniser, grant: DeepgramStreamGrant,
               isAuthorized: @escaping () -> Bool,
               nowMilliseconds: (() -> Int)? = nil,
               receive: @escaping (TalkProviderInput) -> Void,
               disconnected: @escaping (DeepgramStreamFailure) -> Void) throws {
        guard capture == nil, identity.scope.isValid, identity.generation > 0,
              scope == nil || scope == identity.scope, identity.generation >= highestCaptureGeneration,
              stream.sessionId == identity.scope.sessionID, !stream.streamId.isEmpty, stream.generation > highestStreamGeneration,
              (0...86_400).contains(offset) else { throw DeepgramStreamFailure.invalidConfiguration }
        if case .classroom = identity.scope.origin { throw DeepgramStreamFailure.invalidConfiguration }
        guard case .account = identity.scope.learner, !Task.isCancelled,
              grant.identity == identity, grant.expiresAt > Date(),
              Self.validBearer(grant.bearer), isAuthorized() else { throw DeepgramStreamFailure.notAuthorized }
        let request = try Self.request(identity: identity, recogniser: recogniser, bearer: grant.bearer)
        let socket: DeepgramSocket
        do { socket = try openSocket(request) }
        catch { throw DeepgramStreamFailure.connectionLost }
        guard isAuthorized() else {
            socket.close()
            throw DeepgramStreamFailure.notAuthorized
        }
        let id = UUID()
        let clock = self.clock
        let started = self.started
        scope = identity.scope
        highestCaptureGeneration = identity.generation
        highestStreamGeneration = stream.generation
        capture = Capture(id: id, stream: stream, offset: offset, socket: socket, isAuthorized: isAuthorized,
                          nowMilliseconds: nowMilliseconds ?? {
            let elapsed = started.duration(to: clock.now).components
            return Int(elapsed.seconds) * 1_000 + Int(elapsed.attoseconds / 1_000_000_000_000_000)
        }, receive: receive, disconnected: disconnected)
        #if canImport(AVFoundation)
        converter = nil
        #endif
        receive(.opened(stream, offset: offset))
        guard capture?.id == id else { return }
        reader = Task { [weak self] in
            do {
                while !Task.isCancelled {
                    let message = try await socket.receive()
                    guard !Task.isCancelled, let self, accept(message, for: id) else { return }
                }
            } catch {
                self?.end(id, failure: .connectionLost)
            }
        }
    }

    func owns(_ stream: SpeakRecognitionStream) -> Bool { capture?.stream == stream }

    func send(_ frame: SpeechPCMFrame, on stream: SpeakRecognitionStream) async throws {
        guard let current = capture, current.finalization == nil, !current.sending,
              current.stream == stream else { throw DeepgramStreamFailure.notConnected }
        try authorize(current)
        let encoded: Data
        do { encoded = try encode(frame) }
        catch {
            end(current.id, failure: .invalidAudio)
            throw DeepgramStreamFailure.invalidAudio
        }
        guard !encoded.isEmpty else { return }
        capture?.sending = true
        defer { if capture?.id == current.id { capture?.sending = false } }
        do { try await current.socket.send(.binary(encoded)) }
        catch {
            end(current.id, failure: .connectionLost)
            throw DeepgramStreamFailure.connectionLost
        }
        try authorize(current)
    }

    /// CloseStream flushes the server's remaining Results and then emits Metadata.
    /// A closed socket without that acknowledgement can still contain a partial turn.
    func finish(on stream: SpeakRecognitionStream) async throws {
        guard let current = capture, !current.sending, current.finalization == nil,
              current.stream == stream else { throw DeepgramStreamFailure.notConnected }
        try authorize(current)
        let id = current.id
        try await withTaskCancellationHandler {
            try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
                capture?.finalization = continuation
                closing = Task { [weak self] in
                    do {
                        try self?.authorize(current)
                        guard self != nil else { return }
                        try await current.socket.send(.text(#"{"type":"CloseStream"}"#))
                    } catch {
                        self?.end(id, failure: .connectionLost)
                    }
                }
                timeout = Task { [weak self, finalTimeout] in
                    do { try await Task.sleep(for: finalTimeout) } catch { return }
                    self?.end(id, failure: .finalizationTimedOut)
                }
            }
        } onCancel: {
            Task { @MainActor [weak self] in self?.end(id, failure: .notConnected, notify: false) }
        }
    }

    func cancel(on stream: SpeakRecognitionStream) {
        if let capture, capture.stream == stream {
            end(capture.id, failure: .notConnected, notify: false)
        }
    }

    private func authorize(_ current: Capture) throws {
        guard capture?.id == current.id else { throw DeepgramStreamFailure.notConnected }
        guard !Task.isCancelled, current.isAuthorized() else {
            end(current.id, failure: .notAuthorized)
            throw DeepgramStreamFailure.notAuthorized
        }
    }

    private func accept(_ message: DeepgramWebSocketMessage, for id: UUID) -> Bool {
        guard let current = capture, current.id == id, (try? authorize(current)) != nil else { return false }
        let data: Data
        switch message {
        case .text(let text): data = Data(text.utf8)
        case .binary(let bytes): data = bytes
        }
        guard data.count <= Self.maxMessageBytes,
              let header = try? JSONDecoder().decode(MessageHeader.self, from: data) else {
            end(id, failure: .connectionLost)
            return false
        }
        let at = current.nowMilliseconds()
        switch header.type {
        case "Results":
            guard let start = header.start, (0...86_400).contains(start + current.offset), start >= 0 else { return true }
            let segment = "audio-\(Int(((start + current.offset) * 1_000).rounded()))"
            capture?.packetSequence += 1
            current.receive(.result(data, stream: current.stream, segmentID: segment,
                                    sequence: current.packetSequence + 1, at: at))
            if header.speechFinal == true, capture?.id == id, (try? authorize(current)) != nil {
                current.receive(.voice(active: false, at: at))
            }
        case "SpeechStarted":
            current.receive(.voice(active: true, at: at))
        case "UtteranceEnd":
            current.receive(.voice(active: false, at: at))
        case "Metadata" where current.finalization != nil:
            end(id, failure: nil)
            return false
        case "Error":
            end(id, failure: .connectionLost)
            return false
        default:
            break
        }
        return capture?.id == id
    }

    private func end(_ id: UUID, failure: DeepgramStreamFailure?, notify: Bool = true) {
        guard let current = capture, current.id == id else { return }
        capture = nil
        reader?.cancel()
        closing?.cancel()
        timeout?.cancel()
        reader = nil
        closing = nil
        timeout = nil
        current.socket.close()
        if let failure {
            current.finalization?.resume(throwing: failure)
            if notify { current.disconnected(failure) }
        } else {
            current.finalization?.resume()
        }
    }

    private static func validBearer(_ token: String) -> Bool {
        !token.isEmpty && token.utf8.count <= 8_192 && token.utf8.allSatisfy { (33...126).contains($0) }
    }

    private static func request(identity: SpeechCaptureIdentity, recogniser: SpeakRecogniser, bearer: String) throws -> URLRequest {
        guard SpeakRouting.normalised(identity.scope.targetLanguage) == "fr",
              recogniser == .liveTagged || recogniser == .liveTarget else { throw DeepgramStreamFailure.invalidConfiguration }
        var endpoint = URLComponents()
        endpoint.scheme = "wss"
        endpoint.host = "api.deepgram.com"
        endpoint.path = "/v1/listen"
        endpoint.queryItems = [
            .init(name: "model", value: "nova-3"), .init(name: "language", value: recogniser == .liveTagged ? "multi" : "fr"),
            .init(name: "encoding", value: "linear16"), .init(name: "sample_rate", value: "16000"),
            .init(name: "channels", value: "1"), .init(name: "interim_results", value: "true"),
            .init(name: "vad_events", value: "true"), .init(name: "endpointing", value: "100"),
            .init(name: "smart_format", value: "true"), .init(name: "punctuate", value: "true"),
            .init(name: "mip_opt_out", value: "true"),
        ]
        guard let url = endpoint.url else { throw DeepgramStreamFailure.invalidConfiguration }
        var request = URLRequest(url: url, timeoutInterval: 8)
        request.setValue("Bearer \(bearer)", forHTTPHeaderField: "Authorization")
        return request
    }

    private func encode(_ frame: SpeechPCMFrame) throws -> Data {
        let sampleBytes = MemoryLayout<Float>.size
        guard (8_000...192_000).contains(frame.sampleRate), !frame.samples.isEmpty,
              frame.samples.count <= Self.maxFrameBytes, frame.samples.count.isMultiple(of: sampleBytes),
              Double(frame.samples.count / sampleBytes) <= frame.sampleRate * Self.maxFrameSeconds else {
            throw DeepgramStreamFailure.invalidAudio
        }
        let count = frame.samples.count / sampleBytes
        let samples = frame.samples.withUnsafeBytes { raw in
            (0..<count).map { raw.loadUnaligned(fromByteOffset: $0 * sampleBytes, as: Float.self) }
        }
        guard samples.allSatisfy(\.isFinite) else { throw DeepgramStreamFailure.invalidAudio }
        let converted: [Float]
        if frame.sampleRate == Self.sampleRate {
            converted = samples
        } else {
            #if canImport(AVFoundation)
            converted = try resample(samples, from: frame.sampleRate)
            #else
            throw DeepgramStreamFailure.invalidAudio
            #endif
        }
        var pcm = Data(capacity: converted.count * MemoryLayout<Int16>.size)
        for sample in converted {
            let clipped = max(-1, min(1, sample))
            var native = Int16((clipped * (clipped < 0 ? 32_768 : 32_767)).rounded()).littleEndian
            withUnsafeBytes(of: &native) { pcm.append(contentsOf: $0) }
        }
        return pcm
    }

    #if canImport(AVFoundation)
    private func resample(_ samples: [Float], from rate: Double) throws -> [Float] {
        guard let from = AVAudioFormat(standardFormatWithSampleRate: rate, channels: 1),
              let to = AVAudioFormat(standardFormatWithSampleRate: Self.sampleRate, channels: 1),
              let input = AVAudioPCMBuffer(pcmFormat: from, frameCapacity: AVAudioFrameCount(samples.count)),
              let output = AVAudioPCMBuffer(pcmFormat: to, frameCapacity: AVAudioFrameCount(ceil(Double(samples.count) * Self.sampleRate / rate)) + 64),
              let inputFloats = input.floatChannelData?.pointee,
              let outputFloats = output.floatChannelData?.pointee else { throw DeepgramStreamFailure.invalidAudio }
        if converter?.inputFormat != from {
            converter = AVAudioConverter(from: from, to: to)
        }
        guard let converter else { throw DeepgramStreamFailure.invalidAudio }
        input.frameLength = AVAudioFrameCount(samples.count)
        samples.withUnsafeBufferPointer { floats in
            if let base = floats.baseAddress { inputFloats.update(from: base, count: samples.count) }
        }
        var conversionError: NSError?
        let source = ConverterInput(buffer: input)
        let status = converter.convert(to: output, error: &conversionError) { _, inputStatus in
            source.next(inputStatus)
        }
        guard status != .error, conversionError == nil else { throw DeepgramStreamFailure.invalidAudio }
        return Array(UnsafeBufferPointer(start: outputFloats, count: Int(output.frameLength)))
    }
    #endif

    private static func networkSocket(_ request: URLRequest) throws -> DeepgramSocket {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.httpShouldSetCookies = false
        configuration.urlCredentialStorage = nil
        let session = URLSession(configuration: configuration, delegate: DeepgramRedirectPolicy(), delegateQueue: nil)
        let task = session.webSocketTask(with: request)
        task.maximumMessageSize = Self.maxMessageBytes
        task.resume()
        return DeepgramSocket(send: { message in
            switch message {
            case .binary(let data): try await task.send(.data(data))
            case .text(let text): try await task.send(.string(text))
            }
        }, receive: {
            switch try await task.receive() {
            case .data(let data): return .binary(data)
            case .string(let text): return .text(text)
            @unknown default: throw DeepgramStreamFailure.connectionLost
            }
        }, close: {
            task.cancel(with: .goingAway, reason: nil)
            session.invalidateAndCancel()
        })
    }
}

private nonisolated final class DeepgramRedirectPolicy: NSObject, URLSessionTaskDelegate, Sendable {
    func urlSession(_ session: URLSession, task: URLSessionTask, willPerformHTTPRedirection response: HTTPURLResponse,
                    newRequest request: URLRequest, completionHandler: @escaping @Sendable (URLRequest?) -> Void) {
        completionHandler(nil)
    }
}

#if canImport(AVFoundation)
/// AVAudioConverter invokes its input block synchronously, and only that block
/// owns the frame until the enclosing conversion returns.
private nonisolated final class ConverterInput: @unchecked Sendable {
    private var buffer: AVAudioPCMBuffer?

    init(buffer: AVAudioPCMBuffer) { self.buffer = buffer }

    func next(_ status: UnsafeMutablePointer<AVAudioConverterInputStatus>) -> AVAudioPCMBuffer? {
        guard let buffer else {
            status.pointee = .noDataNow
            return nil
        }
        self.buffer = nil
        status.pointee = .haveData
        return buffer
    }
}
#endif
