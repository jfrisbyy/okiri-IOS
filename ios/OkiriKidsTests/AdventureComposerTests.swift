//
//  AdventureComposerTests.swift
//  OkiriKidsTests
//
//  Today's adventure: band lengths 6 / 8 / 10, 4–6 gets audio-and-picture games only, microphone off
//  means no listen-and-repeat, content is filtered by band, one rhyme whenever the pack has one that
//  fits, new words capped, deterministic per profile + day (and stable through the day).
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct AdventureComposerTests {
    private typealias F = KidsFixtures

    private func compose(_ band: KidsAgeBand, mic: Bool = false, evidence: [KidsEvidence] = [], day: String = F.today,
                         pack: KidsContentPack = F.pack, id: String = "00000000-0000-0000-0000-000000000001") -> Adventure {
        AdventureComposer.compose(pack: pack, profile: F.profile(band, id: id), evidence: evidence,
                                  controls: F.controls(band, mic: mic), day: day)
    }

    @Test(arguments: KidsAgeBand.allCases)
    func lengthFollowsTheBand(band: KidsAgeBand) {
        let a = compose(band)
        #expect(a.steps.count == KidsTuning.adventureLength(band))
        #expect(KidsTuning.adventureLengthRange.contains(a.steps.count))
        #expect(a.day == F.today && a.profileId == F.profile(band).id)
        #expect(Set(a.steps.map(\.id)).count == a.steps.count, "step ids are unique")
    }

    @Test func preReadersGetAudioAndPictureGamesOnly() {
        for mic in [false, true] {
            let a = compose(.early, mic: mic)
            #expect(a.steps.allSatisfy { KidsTuning.allowedActivities(.early).contains($0.kind) })
            #expect(!a.steps.contains { $0.kind == .sentenceBlocks || $0.kind == .story })
        }
        #expect(compose(.early, mic: true).steps.contains { $0.kind == .listenAndRepeat })
    }

    @Test(arguments: KidsAgeBand.allCases)
    func microphoneOffMeansNoListenAndRepeat(band: KidsAgeBand) {
        #expect(!compose(band, mic: false).steps.contains { $0.kind == .listenAndRepeat })
        #expect(compose(band, mic: true).steps.contains { $0.kind == .listenAndRepeat })
    }

    @Test func olderBandsAddSentencesAndStories() {
        let middle = compose(.middle)
        #expect(middle.steps.contains { $0.kind == .sentenceBlocks && $0.sentenceId == "s1" })
        #expect(middle.steps.contains { $0.kind == .story && $0.rhymeId == "r.tale" })
        let older = compose(.older)
        let sentenceIds = older.steps.compactMap(\.sentenceId)
        #expect(Set(sentenceIds) == ["s1", "s2"], "both sentences fit 10–12, each used once")
    }

    @Test(arguments: KidsAgeBand.allCases)
    func everythingFitsTheChildsBand(band: KidsAgeBand) {
        let a = compose(band, mic: true)
        for step in a.steps {
            for id in step.wordIds { #expect(F.pack.word(id: id)!.minBand <= band, "\(id) in \(band)") }
            if let r = step.rhymeId { #expect(F.pack.rhyme(id: r)!.minBand <= band) }
            if let s = step.sentenceId { #expect(F.pack.sentence(id: s)!.minBand <= band) }
        }
    }

    @Test(arguments: KidsAgeBand.allCases)
    func alwaysExactlyOneSingAlongWhenARhymeFits(band: KidsAgeBand) {
        let sing = compose(band).steps.filter { $0.kind == .singAlong }
        #expect(sing.count == 1)
        let rhyme = F.pack.rhyme(id: sing[0].rhymeId ?? "")
        #expect(rhyme != nil && KidsTuning.singAlongKinds.contains(rhyme!.kind))
        #expect(sing[0].wordIds == rhyme!.keyWords.filter { F.pack.word(id: $0)!.minBand <= band })
    }

    @Test func noFittingRhymeMeansNoSingAlongAndNoEmptySteps() {
        var p = F.pack
        p.rhymes = [F.olderSong]
        let a = compose(.early, pack: p)
        #expect(!a.steps.contains { $0.kind == .singAlong })
        #expect(a.steps.count == 6)
        #expect(a.steps.allSatisfy { !$0.wordIds.isEmpty })
    }

    @Test func missingContentFallsBack() {
        var p = F.pack
        p.sentences = []
        p.rhymes = [F.song]
        p.words = p.words.filter { $0.category != "colors" }
        p.rhymes[0].keyWords = ["w1"]
        let a = compose(.middle, pack: p)
        #expect(a.steps.count == 8)
        #expect(!a.steps.contains { [.sentenceBlocks, .story, .homeHunt].contains($0.kind) })
    }

    @Test func homeHuntUsesAColourWord() {
        let hunt = compose(.early).steps.first { $0.kind == .homeHunt }
        #expect(hunt != nil)
        #expect(hunt!.wordIds.count == 1 && F.pack.word(id: hunt!.wordIds[0])!.category == "colors")
    }

    @Test func sameProfileAndDayGiveTheSameAdventure() {
        for band in KidsAgeBand.allCases {
            #expect(compose(band) == compose(band))
        }
        let other = compose(.older, id: "00000000-0000-0000-0000-000000000002")
        #expect(other.profileId != compose(.older).profileId)
    }

    @Test func todaysPlayDoesNotChangeTodaysAdventure() {
        let before = compose(.middle)
        let played = [F.ev(F.chat.id, .recognition, day: F.today), F.ev("w1", .recall, false, day: F.today)]
        #expect(compose(.middle, evidence: played) == before)
    }

    @Test func newWordsAreCappedAndDueWordsComeFirst() {
        let a = compose(.early)
        let gameWords = Set(a.steps.filter { [.listenAndTap, .memoryMatch, .teachTheFox].contains($0.kind) }.flatMap(\.wordIds))
        #expect(gameWords.count <= KidsTuning.newWordsPerAdventure(.early), "a fresh child meets at most the new-word cap")
        // A practising word from yesterday is the first word practised today.
        let practising = [F.ev(F.bleu.id, .recognition, day: F.yesterday)]
        let b = compose(.early, evidence: practising)
        #expect(b.steps.first!.wordIds.first == F.bleu.id)
    }

    @Test func adventureWordsFillFromMetWordsWhenNothingIsDue() {
        // Every early word proven before today: nothing due, the path is still full.
        let early = F.pack.fitting(.early).words
        let evidence = early.flatMap { [F.ev($0.id, .recognition, day: "2026-12-01"), F.ev($0.id, .recall, day: "2026-12-02")] }
        let words = AdventureComposer.adventureWords(content: F.pack.fitting(.early), band: .early, history: evidence, day: F.today)
        #expect(words.count == KidsTuning.adventureWordCount(.early))
        let a = compose(.early, evidence: evidence)
        #expect(a.steps.count == 6 && a.steps.allSatisfy { !$0.wordIds.isEmpty })
    }

    @Test func seedsAreStable() {
        #expect(KidsSeed.make("a", "b") == KidsSeed.make("a", "b"))
        #expect(KidsSeed.make("a", "b") != KidsSeed.make("b", "a"))
        var g1 = SplitMix64(seed: 42), g2 = SplitMix64(seed: 42)
        #expect((0..<5).map { _ in g1.next() } == (0..<5).map { _ in g2.next() })
        var g3 = SplitMix64(seed: 0)
        #expect(g3.next() == 0xE220_A839_7B1D_CDAF, "SplitMix64 reference value for seed 0")
        var r1 = SplitMix64(seed: 7), r2 = SplitMix64(seed: 7)
        #expect(Array(0..<10).seededShuffle(&r1) == Array(0..<10).seededShuffle(&r2))
        var r3 = SplitMix64(seed: 7)
        #expect(Array(0..<10).seededShuffle(&r3).sorted() == Array(0..<10))
    }
}
