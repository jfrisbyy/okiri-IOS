//
//  KidsSimonSaysTests.swift
//  OkiriKidsTests
//
//  Simon says: rounds from the pack's commands when any fit the child, else from body words already in
//  the pack (never a beard); 4–6 just do it and tap "Done!", 7–9 tap the picture of what they touched;
//  a wrong tap is never a failure, only "seen" evidence. Commands are optional in the JSON and the
//  loader checks them. Command text here is an obviously synthetic placeholder ("c1 placeholder"):
//  no French is written by these tests.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsSimonSaysTests {
    private typealias F = KidsFixtures

    nonisolated static let nez = F.word("fr.body.nez", "le nez", "nose", "👃", "body", accepted: ["nez"])
    nonisolated static let pied = F.word("fr.body.pied", "le pied", "foot", "🦶", "body", accepted: ["pied"])
    nonisolated static let barbe = F.word("fr.body.barbe", "la barbe", "beard", "🧔", "body", .middle)

    nonisolated static func command(_ id: String, words: [String], band: KidsAgeBand = .early,
                                    source: KidsSource = F.checked) -> KidsCommand {
        KidsCommand(id: id, target: "\(id) placeholder", english: "placeholder command", minBand: band, words: words,
                    audio: nil, source: source)
    }

    nonisolated static var bodyPack: KidsContentPack {
        var p = F.pack
        p.words += [nez, pied, barbe]
        return p
    }

    nonisolated static var commandPack: KidsContentPack {
        var p = bodyPack
        p.commands = [command("c1", words: [nez.id]), command("c2", words: []), command("c3", words: [F.main.id], band: .middle)]
        return p
    }

    private func plan(_ pack: KidsContentPack, _ band: KidsAgeBand, seed: UInt64 = 3) -> SimonSaysPlan {
        var rng = SplitMix64(seed: seed)
        return KidsGames.simonSaysPlan(pack: pack, band: band, rng: &rng)
    }

    private func step(_ plan: SimonSaysPlan) -> AdventureStep {
        AdventureStep(id: "s", kind: .simonSays, wordIds: plan.wordIds, rhymeId: nil, sentenceId: nil,
                      commandIds: plan.commandIds.isEmpty ? nil : plan.commandIds)
    }

    // MARK: Without commands: body words

    @Test func withoutCommandsTheFoxUsesBodyWordsThatFitAndCanBeTouched() {
        let early = plan(Self.bodyPack, .early)
        #expect(early.commandIds.isEmpty)
        #expect(Set(early.wordIds) == [Self.nez.id, Self.pied.id], "la main is 7–9; nothing else is a body word")
        let middle = plan(Self.bodyPack, .middle)
        #expect(Set(middle.wordIds) == [Self.nez.id, Self.pied.id, F.main.id], "never the beard")
        #expect(middle.wordIds.count <= KidsTuning.simonSaysRounds(.middle))
        #expect(plan(Self.bodyPack, .older).isEmpty, "Simon says is for 4–6 and 7–9 only")
        #expect(plan(F.pack, .early).isEmpty, "no early body words, no commands: nothing to play")
        #expect(plan(Self.bodyPack, .middle) == plan(Self.bodyPack, .middle), "seeded")
    }

    @Test func preReadersDoItAndTapDone() throws {
        let rounds = KidsGames.simonSaysRounds(step: step(plan(Self.bodyPack, .early)), pack: Self.bodyPack,
                                               band: .early, seed: 5)
        #expect(rounds.count == 2)
        for r in rounds {
            let w = try #require(r.word)
            #expect(r.commandId == nil && r.say == w.target, "the fox says the pack word as it is")
            #expect(r.options == [w] && !r.asksWhich)
            #expect(r.isCorrect(tapped: w.id) && r.isCorrect(tapped: "anything"), "nothing to get wrong")
            let ev = r.evidence(tapped: nil, day: F.today)
            #expect(ev.count == 1 && ev[0].correct && ev[0].activity == .simonSays && !ev[0].activity.isProof)
        }
    }

    @Test func readersTapThePictureAndAWrongTapIsOnlySeen() throws {
        let p = Self.bodyPack
        let rounds = KidsGames.simonSaysRounds(step: step(plan(p, .middle)), pack: p, band: .middle, seed: 5)
        #expect(rounds.count == 3)
        for r in rounds {
            let w = try #require(r.word)
            #expect(r.asksWhich && r.options.count == KidsTuning.simonSaysPictures(.middle))
            #expect(r.options.filter { $0.id == w.id }.count == 1)
            #expect(r.options.allSatisfy { $0.category == "body" && $0.id != Self.barbe.id })
            let wrong = try #require(r.options.first { $0.id != w.id })
            #expect(!r.isCorrect(tapped: wrong.id) && r.isCorrect(tapped: w.id))
            let ev = r.evidence(tapped: wrong.id, day: F.today)
            #expect(ev.count == 1 && !ev[0].correct)
            #expect(KidsMastery.state(for: w.id, evidence: ev) == .seen, "practice: a word is only ever seen")
        }
        #expect(rounds == KidsGames.simonSaysRounds(step: step(plan(p, .middle)), pack: p, band: .middle, seed: 5))
    }

    // MARK: With commands

    @Test func commandsThatFitAreUsedFirst() throws {
        let p = Self.commandPack
        let early = plan(p, .early)
        #expect(Set(early.commandIds) == ["c1", "c2"], "c3 is 7–9")
        #expect(early.wordIds == [Self.nez.id])
        #expect(Set(plan(p, .middle).commandIds) == ["c1", "c2", "c3"])

        let rounds = KidsGames.simonSaysRounds(step: step(early), pack: p, band: .early, seed: 1)
        #expect(rounds.count == 2)
        let c1 = try #require(rounds.first { $0.commandId == "c1" })
        #expect(c1.say == "c1 placeholder" && c1.word == Self.nez && c1.options == [Self.nez])
        let c2 = try #require(rounds.first { $0.commandId == "c2" })
        #expect(c2.word == nil && c2.options.isEmpty, "a command with no picture word is just Done!")
        #expect(c2.evidence(tapped: nil, day: F.today).isEmpty)
    }

    @Test func aCommandStepNeverPlaysCommandsAboveTheBand() {
        let s = AdventureStep(id: "s", kind: .simonSays, wordIds: [], rhymeId: nil, sentenceId: nil, commandIds: ["c3", "nope"])
        #expect(KidsGames.simonSaysRounds(step: s, pack: Self.commandPack, band: .early, seed: 1).isEmpty)
        #expect(KidsGames.simonSaysRounds(step: s, pack: Self.commandPack, band: .middle, seed: 1).map(\.commandId) == ["c3"])
    }

    // MARK: The pack: optional commands, checked by the loader

    @Test func aPackWithoutCommandsDecodesToNone() throws {
        let data = try JSONEncoder().encode(F.pack)
        var json = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        #expect(json["commands"] != nil)
        json.removeValue(forKey: "commands")
        let loaded = try KidsContentLoader.load(try JSONSerialization.data(withJSONObject: json))
        #expect(loaded.commands.isEmpty)

        let withCommands = try KidsContentLoader.load(try JSONEncoder().encode(Self.commandPack))
        #expect(withCommands.commands == Self.commandPack.commands)
        #expect(KidsContentLoader.validate(Self.commandPack).isEmpty)
    }

    @Test func theLoaderChecksCommands() {
        var p = Self.bodyPack
        p.commands = [
            Self.command("c1", words: [Self.nez.id, "fr.body.nope"]),
            Self.command("c1", words: []),                                                // duplicate id
            Self.command("w1", words: []),                                                // clashes with a word id
            Self.command("c2", words: [], source: KidsSource(title: "", url: nil, licence: "", credit: nil)),
            Self.command("c3", words: [], band: .older),                                  // Simon says isn't 10–12
            KidsCommand(id: "c4", target: " ", english: "x", minBand: .early, words: [], audio: nil, source: F.checked),
        ]
        let issues = KidsContentLoader.validate(p)
        #expect(issues.contains(.unknownCommandWord(commandId: "c1", wordId: "fr.body.nope")))
        #expect(issues.contains(.duplicateId("c1")))
        #expect(issues.contains(.duplicateId("w1")))
        #expect(issues.contains(.missingSource(id: "c2")))
        #expect(issues.contains(.commandBandNotPlayable(id: "c3")))
        #expect(issues.contains(.emptyText(id: "c4")))
        #expect(issues.count == 6)
    }

    @Test func aCommandWordOlderThanItsCommandIsAWarningAndIsDroppedForYoungerChildren() {
        var p = Self.bodyPack
        p.commands = [Self.command("c1", words: [F.main.id, Self.nez.id])]
        #expect(KidsContentLoader.validate(p).isEmpty)
        #expect(KidsContentLoader.warnings(p) == [.commandWordTooOld(commandId: "c1", wordId: F.main.id)])
        #expect(p.fitting(.early).commands.first?.words == [Self.nez.id])
        #expect(p.fitting(.middle).commands.first?.words == [F.main.id, Self.nez.id])
        p.commands[0].minBand = .middle
        #expect(p.fitting(.early).commands.isEmpty)
    }
}
