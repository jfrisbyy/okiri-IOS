#if os(Linux)
import Foundation
import FoundationNetworking
import Glibc
@testable import Okiri

/// Test-only loopback socket. Swift 6.2's Linux libcurl cannot upgrade
/// URLSessionWebSocketTask. The released client still builds the request,
/// encodes PCM and runs its scope/finalization logic against an actual socket.
final class VoiceQualificationSocket: @unchecked Sendable {
    private let fd: Int32
    private static let key = "dGhlIHNhbXBsZSBub25jZQ=="
    private static let accept = "s3pPLMBiTxaQ9kYGzzhZRbK+xOo="

    enum Failure: Error { case invalidEndpoint, io, upgrade, invalidFrame }

    @MainActor
    static func open(_ request: URLRequest, loopback: URL, scenario: String) throws -> DeepgramSocket {
        guard let url = request.url, url.host == "api.deepgram.com", url.scheme == "wss",
              url.path == "/v1/listen", var provider = URLComponents(url: url, resolvingAgainstBaseURL: false),
              loopback.scheme == "http", loopback.host == "127.0.0.1",
              let port = loopback.port, (1...65_535).contains(port),
              let authorization = request.value(forHTTPHeaderField: "Authorization"),
              authorization == "Bearer qualification-fixture" else { throw Failure.invalidEndpoint }
        provider.queryItems = (provider.queryItems ?? []) + [URLQueryItem(name: "fixture", value: scenario)]
        let path = provider.path + "?" + (provider.percentEncodedQuery ?? "")
        let socket = try Self(port: UInt16(port), path: path, authorization: authorization)
        return DeepgramSocket(send: { message in
            try await Task.detached { try socket.write(message) }.value
        }, receive: {
            try await Task.detached { try socket.read() }.value
        }, close: {
            _ = Glibc.shutdown(socket.fd, Int32(SHUT_RDWR))
        })
    }

    private init(port: UInt16, path: String, authorization: String) throws {
        let descriptor = Glibc.socket(AF_INET, Int32(SOCK_STREAM.rawValue), 0)
        guard descriptor >= 0 else { throw Failure.io }
        fd = descriptor
        do {
            var timeout = timeval(tv_sec: 4, tv_usec: 0)
            let timeoutSize = socklen_t(MemoryLayout<timeval>.size)
            guard Glibc.setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &timeout, timeoutSize) == 0,
                  Glibc.setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &timeout, timeoutSize) == 0 else { throw Failure.io }
            var address = sockaddr_in(sin_family: sa_family_t(AF_INET), sin_port: port.bigEndian,
                                      sin_addr: in_addr(s_addr: inet_addr("127.0.0.1")), sin_zero: (0, 0, 0, 0, 0, 0, 0, 0))
            let connected = withUnsafePointer(to: &address) { pointer in
                pointer.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                    Glibc.connect(fd, $0, socklen_t(MemoryLayout<sockaddr_in>.size))
                }
            }
            guard connected == 0 else { throw Failure.io }
            let handshake = [
                "GET \(path) HTTP/1.1", "Host: 127.0.0.1:\(port)", "Authorization: \(authorization)",
                "Connection: Upgrade", "Upgrade: websocket", "Sec-WebSocket-Version: 13", "Sec-WebSocket-Key: \(Self.key)", "", "",
            ].joined(separator: "\r\n")
            try writeExact(Array(handshake.utf8))
            var header: [UInt8] = []
            while header.count < 4_096, header.suffix(4) != [13, 10, 13, 10] {
                header.append(contentsOf: try readExact(1))
            }
            let lines = String(decoding: header, as: UTF8.self).components(separatedBy: "\r\n")
            guard lines.first?.hasPrefix("HTTP/1.1 101 ") == true,
                  lines.contains(where: { $0.lowercased().hasPrefix("sec-websocket-accept:") && $0.hasSuffix(Self.accept) })
            else { throw Failure.upgrade }
        } catch {
            _ = Glibc.close(fd)
            throw error
        }
    }

    deinit { _ = Glibc.close(fd) }

    private func write(_ message: DeepgramWebSocketMessage) throws {
        let opcode: UInt8
        let payload: [UInt8]
        switch message {
        case .binary(let bytes): opcode = 2; payload = Array(bytes)
        case .text(let text): opcode = 1; payload = Array(text.utf8)
        }
        guard payload.count < 32_768 else { throw Failure.invalidFrame }
        var frame = [UInt8(0x80) | opcode]
        if payload.count < 126 {
            frame.append(0x80 | UInt8(payload.count))
        } else {
            frame += [0xFE, UInt8(payload.count >> 8), UInt8(truncatingIfNeeded: payload.count)]
        }
        let mask = (0..<4).map { _ in UInt8.random(in: .min ... .max) }
        frame += mask
        frame += payload.enumerated().map { $0.element ^ mask[$0.offset % 4] }
        try writeExact(frame)
    }

    private func read() throws -> DeepgramWebSocketMessage {
        let header = try readExact(2)
        guard header[0] == 0x81, header[1] < 127 else { throw Failure.invalidFrame }
        var size = Int(header[1])
        if size == 126 {
            let ext = try readExact(2)
            size = Int(ext[0]) << 8 | Int(ext[1])
        }
        guard size < 32_768, let text = String(bytes: try readExact(size), encoding: .utf8) else { throw Failure.invalidFrame }
        return .text(text)
    }

    private func writeExact(_ data: [UInt8]) throws {
        try data.withUnsafeBytes { bytes in
            guard let start = bytes.baseAddress else { throw Failure.io }
            var offset = 0
            while offset < bytes.count {
                let sent = Glibc.send(fd, start + offset, bytes.count - offset, Int32(MSG_NOSIGNAL))
                guard sent > 0 else { throw Failure.io }
                offset += sent
            }
        }
    }

    private func readExact(_ count: Int) throws -> [UInt8] {
        var buffer = [UInt8](repeating: 0, count: count)
        try buffer.withUnsafeMutableBytes { bytes in
            var offset = 0
            while offset < bytes.count {
                guard let start = bytes.baseAddress else { throw Failure.io }
                let amount = Glibc.recv(fd, start + offset, bytes.count - offset, 0)
                guard amount > 0 else { throw Failure.io }
                offset += amount
            }
        }
        return buffer
    }
}
#endif
