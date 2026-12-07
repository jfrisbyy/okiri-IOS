//
//  FeedContractFixtures.swift
//  FluentFrenchIOSTests
//
//  Loads the FE-0 contract fixtures for any suite (FE-1 simulation, FE-2
//  telemetry, FE-8 pool client). The files in `Fixtures/` are byte-identical
//  copies of `backend/supabase/functions/tests/fixtures/`, kept in step by
//  `ios/tools/sync_feed_fixtures.py`, with a SHA-256 manifest each side checks.
//  Never edit a fixture here: edit the backend copy and run the sync tool.
//
//  On the Mac the files sit next to this source (`#filePath`); in the Linux
//  harness `run.sh` copies them to `<cwd>/Fixtures`.
//

import Foundation
@testable import FluentFrenchIOS

nonisolated enum FeedContractFixtures {
    /// The contract fixtures (MANIFEST.json lists the same set).
    static let files = [
        "events_v2.json",
        "feed_v2_request.json",
        "feed_v2_request_xx.json",
        "feed_v2_response.json",
        "feed_v2_response_xx.json",
    ]

    /// The fixture directory, nil when neither location exists.
    static var directory: URL? {
        let candidates = [
            URL(fileURLWithPath: #filePath).deletingLastPathComponent().appendingPathComponent("Fixtures"),
            URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent("Fixtures"),
        ]
        return candidates.first { FileManager.default.fileExists(atPath: $0.appendingPathComponent("MANIFEST.json").path) }
    }

    /// The raw bytes of a fixture, nil when it cannot be read.
    static func data(_ name: String) -> Data? {
        guard let directory else { return nil }
        return try? Data(contentsOf: directory.appendingPathComponent(name))
    }

    /// A fixture decoded as `T`.
    static func decode<T: Decodable>(_ type: T.Type, _ name: String) throws -> T {
        guard let data = data(name) else { throw CocoaError(.fileReadNoSuchFile) }
        return try JSONDecoder().decode(T.self, from: data)
    }

    /// A fixture as a Foundation JSON object (dictionaries, arrays, NSNumber, NSNull).
    static func json(_ name: String) -> Any? {
        guard let data = data(name) else { return nil }
        return try? JSONSerialization.jsonObject(with: data)
    }

    /// The manifest: contract version and SHA-256 per fixture file.
    struct Manifest: Decodable {
        let v: Int
        let files: [String: String]
    }

    static func manifest() throws -> Manifest { try decode(Manifest.self, "MANIFEST.json") }

    // MARK: Events

    /// One event's property spec in `events_v2.json`.
    struct EventSpec: Decodable {
        let status: String?
        let open: Bool?
        let required: [String: String]?
        let optional: [String: String]?
        let forbidden: [String]?
    }

    struct EventsContract: Decodable {
        struct Common: Decodable {
            struct Fields: Decodable { let required: [String]; let optional: [String] }
            struct Properties: Decodable { let required: [String: String]; let optional: [String: String] }
            let fields: Fields
            let properties: Properties
        }
        let v: Int
        let common: Common
        let catalog: [String: EventSpec]
    }

    /// The v2 event catalogue (FE-2: the names the app emits must be a subset of its keys).
    static func eventsContract() throws -> EventsContract { try decode(EventsContract.self, "events_v2.json") }
}

// MARK: - SHA-256 (FIPS 180-4), pure Swift: CryptoKit has no Linux build

nonisolated enum FixtureSHA256 {
    private static let k: [UInt32] = [
        0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
        0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
        0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
        0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
        0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
        0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
        0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
        0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
    ]

    private static func rotr(_ x: UInt32, _ n: UInt32) -> UInt32 { (x >> n) | (x << (32 - n)) }

    /// Lower-case hex digest.
    static func hex(_ data: Data) -> String {
        var h: [UInt32] = [0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19]
        var message = [UInt8](data)
        let bitLength = UInt64(message.count) * 8
        message.append(0x80)
        while message.count % 64 != 56 { message.append(0) }
        for shift in stride(from: 56, through: 0, by: -8) { message.append(UInt8((bitLength >> UInt64(shift)) & 0xff)) }
        var w = [UInt32](repeating: 0, count: 64)
        for chunk in stride(from: 0, to: message.count, by: 64) {
            for i in 0..<16 {
                let b = chunk + i * 4
                w[i] = UInt32(message[b]) << 24 | UInt32(message[b + 1]) << 16 | UInt32(message[b + 2]) << 8 | UInt32(message[b + 3])
            }
            for i in 16..<64 {
                let s0 = rotr(w[i - 15], 7) ^ rotr(w[i - 15], 18) ^ (w[i - 15] >> 3)
                let s1 = rotr(w[i - 2], 17) ^ rotr(w[i - 2], 19) ^ (w[i - 2] >> 10)
                w[i] = w[i - 16] &+ s0 &+ w[i - 7] &+ s1
            }
            var a = h[0], b = h[1], c = h[2], d = h[3], e = h[4], f = h[5], g = h[6], hh = h[7]
            for i in 0..<64 {
                let s1 = rotr(e, 6) ^ rotr(e, 11) ^ rotr(e, 25)
                let ch = (e & f) ^ (~e & g)
                let t1 = hh &+ s1 &+ ch &+ k[i] &+ w[i]
                let s0 = rotr(a, 2) ^ rotr(a, 13) ^ rotr(a, 22)
                let maj = (a & b) ^ (a & c) ^ (b & c)
                let t2 = s0 &+ maj
                hh = g; g = f; f = e; e = d &+ t1; d = c; c = b; b = a; a = t1 &+ t2
            }
            h[0] = h[0] &+ a; h[1] = h[1] &+ b; h[2] = h[2] &+ c; h[3] = h[3] &+ d
            h[4] = h[4] &+ e; h[5] = h[5] &+ f; h[6] = h[6] &+ g; h[7] = h[7] &+ hh
        }
        return h.map { word in
            let s = String(word, radix: 16)
            return String(repeating: "0", count: 8 - s.count) + s
        }.joined()
    }
}
