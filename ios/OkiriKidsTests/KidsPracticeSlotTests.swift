//
//  KidsPracticeSlotTests.swift
//  OkiriKidsTests
//
//  The adventure's practice slot turns, day by day, into home hunt, Simon says and colouring (4–6 and
//  7–9 only), without changing adventure lengths or any other slot; a practice game the pack can't
//  fill falls back to home hunt. Deterministic, and playable with the shipped pack.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsPracticeSlotTests {
    private typealias F = KidsFixtures

    /// Three consecutive days: 2026-12-09 is day 20796 (≡ 0 mod 3).
    private let days = ["2026-12-09", "2026-12-10", "2026-12-11"]

    /// The fixture pack + the garden's words and colours + body words: every practice game can play.
    private var richPack: KidsContentPack {
        var p = KidsColouringTests.gardenPack
        p.words += [KidsSimonSaysTests.nez, KidsSimonSaysTests.pied]
        return p
    }

    private func compose(_ band: KidsAgeBand, day: String, pack: KidsContentPack, mic: Bool = false) -> Adventure {
        AdventureComposer.compose(pack: pack, profile: F.profile(band), evidence: [], controls: F.controls(band, mic: mic), day: day)
    }

    @Test func dayNumbersAndTheRotation() {
        #expect(AdventureComposer.dayNumber("1970-01-01") == 0)
        #expect(AdventureComposer.dayNumber("1969-12-31") == -1)
        #expect(AdventureComposer.dayNumber("2000-03-01") == 11_017)
        #expect(AdventureComposer.dayNumber("2024-02-29") == 19_782)
        #expect(AdventureComposer.dayNumber(F.today) == 20_796)
        #expect(AdventureComposer.dayNumber("not a day") == nil)
        #expect(AdventureComposer.dayNumber("2026-13-01") == nil)
        #expect(days.map(AdventureComposer.practiceGame(day:)) == [.homeHunt, .simonSays, .colouring])
        #expect(AdventureComposer.practiceGame(day: "2026-12-12") == .homeHunt)
        #expect(AdventureComposer.practiceGame(day: "garbage") == KidsTuning.practiceRotation[0])
    }

    @Test(arguments: [KidsAgeBand.early, .middle])
    func youngerBandsMeetAllThreePracticeGamesOverThreeDays(band: KidsAgeBand) throws {
        let pack = richPack
        var seen: [KidsActivityKind] = []
        for day in days {
            let a = compose(band, day: day, pack: pack)
            #expect(a.steps.count == KidsTuning.adventureLength(band), "lengths stay as tuned")
            let practice = a.steps.filter { [.homeHunt, .simonSays, .colouring].contains($0.kind) }
            #expect(practice.count == 1, "\(band) \(day): one practice game")
            seen += practice.map(\.kind)
            // Every other slot is the band's recipe, as before.
            let recipe = KidsTuning.recipe(band).filter { $0 != KidsTuning.practiceSlot }
            let others = a.steps.map(\.kind).filter { ![.homeHunt, .simonSays, .colouring].contains($0) }
            #expect(others.count == recipe.count)
            for step in a.steps {
                for id in step.wordIds { #expect((pack.word(id: id)?.minBand ?? .older) <= band) }
            }
            if let c = a.steps.first(where: { $0.kind == .colouring }) {
                let game = try #require(KidsColouring.game(step: c, pack: pack, band: band))
                #expect(c.pageId == "garden" && game.page.id == "garden")
                #expect(game.palette.map(\.id) == Array(c.wordIds.prefix(game.palette.count)), "the step stores the palette")
            }
            if let s = a.steps.first(where: { $0.kind == .simonSays }) {
                #expect(s.commandIds == nil, "the rich pack has no commands")
                #expect(!KidsGames.simonSaysRounds(step: s, pack: pack, band: band, seed: 1).isEmpty)
            }
            #expect(compose(band, day: day, pack: pack) == a, "deterministic")
        }
        #expect(seen == [.homeHunt, .simonSays, .colouring])
    }

    @Test func olderChildrenNeverGetColouringOrSimonSays() {
        for day in days + ["2026-12-12", "2027-01-01"] {
            for mic in [false, true] {
                let a = compose(.older, day: day, pack: richPack, mic: mic)
                #expect(a.steps.count == KidsTuning.adventureLength(.older))
                #expect(!a.steps.contains { $0.kind == .colouring || $0.kind == .simonSays })
            }
        }
        #expect(!KidsTuning.allowedActivities(.older).contains(.colouring))
        #expect(!KidsTuning.allowedActivities(.older).contains(.simonSays))
        #expect(KidsTuning.allowedActivities(.early).isSuperset(of: [.colouring, .simonSays]))
        #expect(KidsTuning.allowedActivities(.middle).isSuperset(of: [.colouring, .simonSays]))
    }

    @Test func aPracticeGameThePackCantFillFallsBackToHomeHunt() {
        // The plain fixture pack has no garden words and no 4–6 body words.
        for day in ["2026-12-10", "2026-12-11"] {
            let a = compose(.early, day: day, pack: F.pack)
            #expect(a.steps.count == 6)
            #expect(a.steps.contains { $0.kind == .homeHunt })
            #expect(!a.steps.contains { $0.kind == .colouring || $0.kind == .simonSays })
        }
    }

    @Test func commandsGoIntoTheStep() {
        var p = richPack
        p.commands = [KidsSimonSaysTests.command("c1", words: [KidsSimonSaysTests.nez.id])]
        let s = compose(.early, day: "2026-12-10", pack: p).steps.first { $0.kind == .simonSays }
        #expect(s?.commandIds == ["c1"] && s?.wordIds == [KidsSimonSaysTests.nez.id])
    }

    @Test func practiceGamesAreNotProof() {
        #expect(!KidsActivityKind.colouring.isProof && !KidsActivityKind.simonSays.isProof)
        #expect(KidsTuning.fallback(for: .colouring) == .homeHunt && KidsTuning.fallback(for: .simonSays) == .homeHunt)
    }

    @Test(.enabled(if: !KidsShippedPackTests.packURLs().isEmpty, "no shipped pack found next to the sources"))
    func theShippedPackPlaysEveryPracticeGame() throws {
        for url in KidsShippedPackTests.packURLs() {
            let pack = try KidsContentLoader.load(contentsOf: url)
            for band in [KidsAgeBand.early, .middle] {
                let kinds = days.compactMap { day in
                    compose(band, day: day, pack: pack).steps.first { [.homeHunt, .simonSays, .colouring].contains($0.kind) }
                }
                #expect(kinds.map(\.kind) == [.homeHunt, .simonSays, .colouring], "\(pack.language) \(band)")
                for step in kinds {
                    let seed = KidsSeed.step(step, profileId: F.profile(band).id, day: F.today)
                    switch step.kind {
                    case .colouring: #expect(KidsColouring.game(step: step, pack: pack, band: band) != nil)
                    case .simonSays: #expect(!KidsGames.simonSaysRounds(step: step, pack: pack, band: band, seed: seed).isEmpty)
                    default: #expect(KidsGames.words(of: step, in: pack).first.flatMap(KidsGames.homeHunt(word:)) != nil)
                    }
                }
            }
        }
    }
}
