//
//  ParentalGate.swift
//  OkiriKids
//
//  The parental gate in front of the parent area, settings, links, purchases and the microphone
//  permission (docs/okiri-kids-v1-build.md §1 rule 3; Apple Kids category). An adult-level task a
//  pre-reader can't do by tapping: multiply-and-add ("Enter 7 × 8 + 4") or number words to digits
//  ("Type sixty-three in digits"). Every answer has two digits. Three wrong answers lock the gate
//  for a short while (KidsTuning.gateLockoutSeconds), shown calmly ("Ask a grown-up").
//
//  The optional 4-digit parent PIN is never stored in clear: a random salt and an iterated SHA-256
//  of salt + PIN. SHA-256 is implemented here in plain Swift because Engine/ is Foundation-only.
//  A 4-digit PIN is not a secret against a determined adult; it keeps children out, which is its job.
//

import Foundation

// MARK: - Challenge

nonisolated enum ParentalGateChallengeKind: String, Hashable, Sendable {
    case arithmetic      // "Enter 7 × 8 + 4"
    case numberWords     // "Type sixty-three in digits"
}

nonisolated struct ParentalGateChallenge: Hashable, Sendable {
    var kind: ParentalGateChallengeKind
    /// The parent-facing prompt (parent interface language; never target-language text).
    var prompt: String
    /// Read aloud for a pre-reader: always the same "fetch a grown-up" line, never the answer.
    static let spokenPrompt = "This part is for grown-ups. Please ask a grown-up to help!"
    let answer: Int

    func isCorrect(_ input: String) -> Bool {
        let digits = input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !digits.isEmpty, digits.allSatisfy({ $0.isASCII && $0.isNumber }), let n = Int(digits) else { return false }
        return n == answer
    }
}

nonisolated enum ParentalGateResult: Hashable, Sendable {
    case passed
    case wrong(attemptsLeft: Int)           // a fresh challenge is ready
    case locked(until: Date)
}

nonisolated struct ParentalGate: Sendable {
    private var rng: SplitMix64
    private(set) var challenge: ParentalGateChallenge
    private(set) var failures = 0
    private(set) var lockedUntil: Date?

    /// Production passes a random seed; tests pass a fixed one.
    init(seed: UInt64 = UInt64.random(in: .min ... .max)) {
        var r = SplitMix64(seed: seed)
        challenge = ParentalGate.makeChallenge(&r)
        rng = r
    }

    func isLocked(at date: Date) -> Bool {
        guard let until = lockedUntil else { return false }
        return date < until
    }

    func lockoutRemaining(at date: Date) -> TimeInterval {
        guard let until = lockedUntil else { return 0 }
        return max(0, until.timeIntervalSince(date))
    }

    @discardableResult
    mutating func newChallenge() -> ParentalGateChallenge {
        challenge = ParentalGate.makeChallenge(&rng)
        return challenge
    }

    /// Check an answer. A wrong answer brings a new challenge; the third in a row locks the gate.
    mutating func submit(_ input: String, at date: Date) -> ParentalGateResult {
        if let until = lockedUntil {
            if date < until { return .locked(until: until) }
            lockedUntil = nil
            failures = 0
        }
        if challenge.isCorrect(input) {
            failures = 0
            newChallenge()
            return .passed
        }
        failures += 1
        newChallenge()
        if failures >= KidsTuning.gateMaxFailures {
            let until = date.addingTimeInterval(KidsTuning.gateLockoutSeconds)
            lockedUntil = until
            failures = 0
            return .locked(until: until)
        }
        return .wrong(attemptsLeft: KidsTuning.gateMaxFailures - failures)
    }

    // MARK: Generation

    static func makeChallenge(_ rng: inout SplitMix64) -> ParentalGateChallenge {
        if rng.next() % 2 == 0 {
            // a × b + c with a, b in 3...9 and the answer two digits
            while true {
                let a = Int(3 + rng.next() % 7), b = Int(3 + rng.next() % 7), c = Int(1 + rng.next() % 9)
                let answer = a * b + c
                if (KidsTuning.gateMinAnswer...KidsTuning.gateMaxAnswer).contains(answer) {
                    return ParentalGateChallenge(kind: .arithmetic, prompt: "Enter \(a) × \(b) + \(c)", answer: answer)
                }
            }
        }
        let span = UInt64(KidsTuning.gateMaxAnswer - KidsTuning.gateMinAnswer + 1)
        let n = KidsTuning.gateMinAnswer + Int(rng.next() % span)
        return ParentalGateChallenge(kind: .numberWords, prompt: "Type \(numberWords(n)) in digits", answer: n)
    }

    /// English number words for 0...99 ("sixty-three").
    static func numberWords(_ n: Int) -> String {
        let ones = ["zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten",
                    "eleven", "twelve", "thirteen", "fourteen", "fifteen", "sixteen", "seventeen", "eighteen", "nineteen"]
        let tens = ["", "", "twenty", "thirty", "forty", "fifty", "sixty", "seventy", "eighty", "ninety"]
        guard (0...99).contains(n) else { return String(n) }
        if n < 20 { return ones[n] }
        return n % 10 == 0 ? tens[n / 10] : "\(tens[n / 10])-\(ones[n % 10])"
    }
}

// MARK: - PIN

/// A salted, iterated SHA-256 of a 4-digit PIN. Hex strings, so the family file stays readable.
nonisolated struct KidsPinHash: Codable, Hashable, Sendable {
    var salt: String
    var hash: String
    var rounds: Int
}

nonisolated enum KidsPin {
    static func isValid(_ pin: String) -> Bool {
        pin.count == KidsTuning.pinLength && pin.allSatisfy { $0.isASCII && $0.isNumber }
    }

    /// Hash a new PIN with a fresh random salt. Nil when the PIN isn't 4 digits.
    static func make<G: RandomNumberGenerator>(_ pin: String, using rng: inout G) -> KidsPinHash? {
        let salt = (0..<KidsTuning.pinSaltBytes).map { _ in UInt8.random(in: .min ... .max, using: &rng) }
        return make(pin, salt: salt)
    }

    static func make(_ pin: String) -> KidsPinHash? {
        var g = SystemRandomNumberGenerator()
        return make(pin, using: &g)
    }

    static func make(_ pin: String, salt: [UInt8], rounds: Int = KidsTuning.pinHashRounds) -> KidsPinHash? {
        guard isValid(pin), !salt.isEmpty, rounds > 0 else { return nil }
        return KidsPinHash(salt: hex(salt), hash: hex(digest(pin, salt: salt, rounds: rounds)), rounds: rounds)
    }

    static func verify(_ pin: String, against stored: KidsPinHash) -> Bool {
        guard isValid(pin), let salt = unhex(stored.salt), let expected = unhex(stored.hash), stored.rounds > 0 else {
            return false
        }
        let got = digest(pin, salt: salt, rounds: stored.rounds)
        guard got.count == expected.count else { return false }
        var diff: UInt8 = 0
        for (a, b) in zip(got, expected) { diff |= a ^ b }     // constant time
        return diff == 0
    }

    private static func digest(_ pin: String, salt: [UInt8], rounds: Int) -> [UInt8] {
        var h = KidsSHA256.hash(salt + Array(pin.utf8))
        for _ in 1..<max(rounds, 1) { h = KidsSHA256.hash(h + salt) }
        return h
    }

    static func hex(_ bytes: [UInt8]) -> String {
        let digits = Array("0123456789abcdef")
        var s = ""
        for b in bytes {
            s.append(digits[Int(b >> 4)])
            s.append(digits[Int(b & 0x0F)])
        }
        return s
    }

    static func unhex(_ s: String) -> [UInt8]? {
        let chars = Array(s)
        guard chars.count % 2 == 0 else { return nil }
        var out: [UInt8] = []
        var i = 0
        while i < chars.count {
            guard let hi = chars[i].hexDigitValue, let lo = chars[i + 1].hexDigitValue else { return nil }
            out.append(UInt8(hi << 4 | lo))
            i += 2
        }
        return out
    }
}

// MARK: - SHA-256 (FIPS 180-4), plain Swift

nonisolated enum KidsSHA256 {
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

    static func hash(_ message: [UInt8]) -> [UInt8] {
        var h: [UInt32] = [0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19]
        var data = message
        let bitLength = UInt64(message.count) &* 8
        data.append(0x80)
        while data.count % 64 != 56 { data.append(0) }
        for shift in stride(from: 56, through: 0, by: -8) { data.append(UInt8(truncatingIfNeeded: bitLength >> UInt64(shift))) }

        var w = [UInt32](repeating: 0, count: 64)
        for chunk in stride(from: 0, to: data.count, by: 64) {
            for i in 0..<16 {
                let j = chunk + i * 4
                w[i] = UInt32(data[j]) << 24 | UInt32(data[j + 1]) << 16 | UInt32(data[j + 2]) << 8 | UInt32(data[j + 3])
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
                hh = g; g = f; f = e; e = d &+ t1
                d = c; c = b; b = a; a = t1 &+ t2
            }
            h[0] = h[0] &+ a; h[1] = h[1] &+ b; h[2] = h[2] &+ c; h[3] = h[3] &+ d
            h[4] = h[4] &+ e; h[5] = h[5] &+ f; h[6] = h[6] &+ g; h[7] = h[7] &+ hh
        }
        var out: [UInt8] = []
        out.reserveCapacity(32)
        for v in h { for shift in stride(from: 24, through: 0, by: -8) { out.append(UInt8(truncatingIfNeeded: v >> UInt32(shift))) } }
        return out
    }

    private static func rotr(_ x: UInt32, _ n: UInt32) -> UInt32 { (x >> n) | (x << (32 - n)) }
}
