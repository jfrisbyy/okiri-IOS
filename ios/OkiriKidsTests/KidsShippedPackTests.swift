//
//  KidsShippedPackTests.swift
//  OkiriKidsTests
//
//  The packs the app actually ships (ios/OkiriKids/Resources/KidsContent-*.json) pass the real
//  loader, and the engine builds a full, band-fitting adventure and playable rounds from them for
//  every band, with and without the microphone. Found next to the sources on the Mac and at
//  <cwd>/Resources in the Linux harness (ios/tools/kidsbuild/run.sh copies them there).
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsShippedPackTests {
    nonisolated static func packURLs(filePath: String = #filePath) -> [URL] {
        let fm = FileManager.default
        let candidates = [
            URL(fileURLWithPath: filePath).deletingLastPathComponent().deletingLastPathComponent()
                .appendingPathComponent("OkiriKids/Resources"),
            URL(fileURLWithPath: fm.currentDirectoryPath).appendingPathComponent("Resources"),
        ]
        for dir in candidates {
            let files = (try? fm.contentsOfDirectory(atPath: dir.path)) ?? []
            let packs = files.filter { $0.hasPrefix("KidsContent-") && $0.hasSuffix(".json") }.sorted()
            if !packs.isEmpty { return packs.map { dir.appendingPathComponent($0) } }
        }
        return []
    }

    @Test(.enabled(if: !packURLs().isEmpty, "no shipped pack found next to the sources"))
    func shippedPacksLoadAndPlay() throws {
        let cal = KidsFixtures.calendar
        for url in Self.packURLs() {
            let pack = try KidsContentLoader.load(contentsOf: url)
            #expect(url.lastPathComponent == "KidsContent-\(pack.language).json")
            for band in KidsAgeBand.allCases {
                for mic in [false, true] {
                    let profile = KidsFixtures.profile(band)
                    let a = AdventureComposer.compose(pack: pack, profile: profile, evidence: [],
                                                      controls: KidsFixtures.controls(band, mic: mic), day: KidsFixtures.today)
                    #expect(a.steps.count == KidsTuning.adventureLength(band), "\(pack.language) \(band)")
                    #expect(a.steps.contains { $0.kind == .singAlong }, "a rhyme in every adventure")
                    #expect(mic || !a.steps.contains { $0.kind == .listenAndRepeat })
                    var session = KidsSession(adventure: a, controls: KidsFixtures.controls(band, mic: mic))
                    session.start(at: KidsFixtures.now, calendar: cal)
                    for step in a.steps {
                        #expect(KidsTuning.allowedActivities(band).contains(step.kind))
                        for id in step.wordIds { #expect((pack.word(id: id)?.minBand ?? .older) <= band) }
                        let seed = KidsSeed.step(step, profileId: profile.id, day: a.day)
                        switch step.kind {
                        case .listenAndTap, .listenAndRepeat:
                            let rounds = KidsGames.listenAndTapRounds(step: step, pack: pack, band: band, seed: seed)
                            #expect(!rounds.isEmpty && rounds.allSatisfy { $0.options.count >= 2 })
                        case .memoryMatch:
                            #expect(KidsGames.memoryMatchDeck(words: KidsGames.words(of: step, in: pack), band: band, seed: seed).cards.count >= 4)
                        case .teachTheFox:
                            let w = try #require(KidsGames.words(of: step, in: pack).first)
                            #expect(KidsGames.teachTheFox(word: w, pool: pack.fitting(band).words, band: band, seed: seed).options.count >= 2)
                        case .singAlong, .story:
                            let rhyme = try #require(pack.rhyme(id: step.rhymeId ?? ""))
                            if step.kind == .singAlong { _ = KidsGames.singAlong(rhyme: rhyme, pack: pack, seed: seed) }
                        case .sentenceBlocks:
                            let s = try #require(pack.sentence(id: step.sentenceId ?? ""))
                            var game = KidsGames.sentenceBlocks(s, seed: seed)
                            for text in s.blocks { game.place(blockId: game.tray.first { $0.text == text }!.id) }
                            #expect(game.check() == .correct)
                        case .homeHunt:
                            let w = try #require(KidsGames.words(of: step, in: pack).first)
                            #expect(KidsGames.homeHunt(word: w) != nil)
                        case .colouring:
                            let game = try #require(KidsColouring.game(step: step, pack: pack, band: band))
                            #expect(game.palette.count >= KidsTuning.colouringMinPalette)
                        case .guidedTalk:
                            let plan = KidsGuidedTalk.plan(step: step, pack: pack, band: band, seed: seed)
                            #expect(!plan.turns.isEmpty && plan.turns.allSatisfy { $0.options.count >= 2 })
                        case .simonSays:
                            #expect(!KidsGames.simonSaysRounds(step: step, pack: pack, band: band, seed: seed).isEmpty)
                        }
                        session.completeCurrentStep(at: KidsFixtures.now, calendar: cal)
                    }
                    #expect(session.phase == .asleep(.adventureDone))
                }
            }
        }
    }
}
