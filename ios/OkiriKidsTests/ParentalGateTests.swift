//
//  ParentalGateTests.swift
//  OkiriKidsTests
//
//  The gate: adult-level challenges with two-digit answers, deterministic for a seed, a fresh
//  challenge after each wrong answer, 3 failures → a 60 s lockout. The PIN: 4 digits, salted and
//  hashed (never stored in clear), verified in constant time. SHA-256 against the FIPS vectors.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct ParentalGateTests {
    private let t0 = KidsFixtures.now

    @Test func challengesAreAdultLevelWithTwoDigitAnswers() {
        var kinds = Set<ParentalGateChallengeKind>()
        for seed in UInt64(0)..<200 {
            let gate = ParentalGate(seed: seed)
            let c = gate.challenge
            kinds.insert(c.kind)
            #expect((10...99).contains(c.answer), "answer \(c.answer) has two digits")
            #expect(c.isCorrect(String(c.answer)))
            if c.kind == .numberWords { #expect(!c.prompt.contains { $0.isNumber }, "number words never show the digits") }
        }
        #expect(kinds == [.arithmetic, .numberWords])
    }

    @Test func arithmeticPromptsComputeTheirAnswer() {
        for seed in UInt64(0)..<100 {
            let c = ParentalGate(seed: seed).challenge
            guard c.kind == .arithmetic else { continue }
            let nums = c.prompt.split(whereSeparator: { !$0.isNumber }).compactMap { Int($0) }
            #expect(nums.count == 3 && nums[0] * nums[1] + nums[2] == c.answer, "\(c.prompt)")
            #expect(c.prompt.hasPrefix("Enter ") && c.prompt.contains("×") && c.prompt.contains("+"))
        }
    }

    @Test func numberWordsAreEnglish() {
        #expect(ParentalGate.numberWords(63) == "sixty-three")
        #expect(ParentalGate.numberWords(40) == "forty")
        #expect(ParentalGate.numberWords(17) == "seventeen")
        #expect(ParentalGate.numberWords(150) == "150")
    }

    @Test func challengesAreDeterministicForASeed() {
        #expect(ParentalGate(seed: 5).challenge == ParentalGate(seed: 5).challenge)
        var a = ParentalGate(seed: 5), b = ParentalGate(seed: 5)
        #expect(a.newChallenge() == b.newChallenge())
    }

    @Test func inputMustBeDigits() {
        let c = ParentalGateChallenge(kind: .arithmetic, prompt: "Enter 7 × 8 + 4", answer: 60)
        #expect(c.isCorrect("60") && c.isCorrect(" 60\n"))
        #expect(!c.isCorrect("6 0") && !c.isCorrect("sixty") && !c.isCorrect("") && !c.isCorrect("-60") && !c.isCorrect("061x"))
        #expect(!c.isCorrect("٦٠"), "ASCII digits only")
    }

    @Test func passingResetsAndGivesANewChallenge() {
        var gate = ParentalGate(seed: 11)
        #expect(gate.submit("0", at: t0) == .wrong(attemptsLeft: 2))
        #expect(gate.failures == 1)
        let answer = String(gate.challenge.answer)
        #expect(gate.submit(answer, at: t0) == .passed)
        #expect(gate.failures == 0)
    }

    @Test func threeFailuresLockForSixtySeconds() {
        var gate = ParentalGate(seed: 3)
        #expect(gate.submit("0", at: t0) == .wrong(attemptsLeft: 2))
        #expect(gate.submit("0", at: t0) == .wrong(attemptsLeft: 1))
        let until = t0.addingTimeInterval(KidsTuning.gateLockoutSeconds)
        #expect(gate.submit("0", at: t0) == .locked(until: until))
        #expect(KidsTuning.gateLockoutSeconds == 60)
        #expect(gate.isLocked(at: t0.addingTimeInterval(59)))
        #expect(gate.lockoutRemaining(at: t0.addingTimeInterval(20)) == 40)
        // Even the right answer is refused while locked.
        #expect(gate.submit(String(gate.challenge.answer), at: t0.addingTimeInterval(30)) == .locked(until: until))
        #expect(!gate.isLocked(at: until))
        #expect(gate.lockoutRemaining(at: until) == 0)
        #expect(gate.submit(String(gate.challenge.answer), at: until) == .passed)
    }

    @Test func afterALockoutTheCountStartsAgain() {
        var gate = ParentalGate(seed: 4)
        for _ in 0..<3 { _ = gate.submit("0", at: t0) }
        let later = t0.addingTimeInterval(61)
        #expect(gate.submit("0", at: later) == .wrong(attemptsLeft: 2))
    }

    // MARK: PIN

    @Test func pinsAreFourDigits() {
        #expect(KidsPin.isValid("0123"))
        for bad in ["123", "12345", "12a4", "", "１２３４", " 1234"] { #expect(!KidsPin.isValid(bad), "\(bad)") }
        #expect(KidsPin.make("12a4") == nil)
    }

    @Test func pinIsSaltedHashedAndVerified() throws {
        var rng = SplitMix64(seed: 1)
        let stored = try #require(KidsPin.make("4821", using: &rng))
        #expect(stored.hash.count == 64 && stored.salt.count == KidsTuning.pinSaltBytes * 2)
        #expect(stored.rounds == KidsTuning.pinHashRounds)
        #expect(KidsPin.verify("4821", against: stored))
        #expect(!KidsPin.verify("4822", against: stored))
        #expect(!KidsPin.verify("482", against: stored))

        // Same PIN, different salt → different hash.
        var rng2 = SplitMix64(seed: 2)
        let other = try #require(KidsPin.make("4821", using: &rng2))
        #expect(other.salt != stored.salt && other.hash != stored.hash)
        #expect(KidsPin.verify("4821", against: other))

        // The encoded family state never holds the PIN in clear.
        var family = KidsFamilyState()
        family.pinHash = stored
        let json = String(decoding: try JSONEncoder().encode(family), as: UTF8.self)
        #expect(!json.contains("\"4821\""))
    }

    @Test func aTamperedHashNeverVerifies() {
        let stored = KidsPin.make("1111", salt: [1, 2, 3])!
        var broken = stored
        broken.hash = "zz"
        #expect(!KidsPin.verify("1111", against: broken))
        broken = stored
        broken.rounds = 0
        #expect(!KidsPin.verify("1111", against: broken))
        #expect(KidsPin.make("1111", salt: []) == nil)
        #expect(KidsPin.make("1111", salt: [1, 2, 3]) == stored, "deterministic for a salt")
        #expect(KidsPin.make("1111") != nil, "the system generator path works")
    }

    @Test func hexRoundTrips() {
        let bytes: [UInt8] = [0, 1, 0xAB, 0xFF]
        #expect(KidsPin.hex(bytes) == "0001abff")
        #expect(KidsPin.unhex("0001abff") == bytes)
        #expect(KidsPin.unhex("abc") == nil && KidsPin.unhex("zz") == nil)
    }

    // MARK: SHA-256

    @Test func sha256MatchesTheStandardVectors() {
        #expect(KidsPin.hex(KidsSHA256.hash([])) == "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855")
        #expect(KidsPin.hex(KidsSHA256.hash(Array("abc".utf8))) == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad")
        let two = "abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq"
        #expect(KidsPin.hex(KidsSHA256.hash(Array(two.utf8))) == "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1")
        let thousand = [UInt8](repeating: UInt8(ascii: "a"), count: 1_000)
        #expect(KidsPin.hex(KidsSHA256.hash(thousand)) == "41edece42d63e8d9bf515a9ba6932e1c20cbc9f5a5d134645adb5db1b9737ea3")
    }
}
