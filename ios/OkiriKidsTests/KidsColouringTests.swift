//
//  KidsColouringTests.swift
//  OkiriKidsTests
//
//  Colouring pages: a page is playable only when every part's word is in the pack and fits the
//  child's band, and there are enough colour words; the palette is colour words from the pack (the
//  colours the page suits first); a fill names the object, then the colour, as two separate pack
//  words; evidence is "seen" only. The extra French here (le soleil, le nuage, des fleurs, jaune,
//  vert, blanc, rose, violet, noir) is all in the checked Foundation content.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsColouringTests {
    private typealias F = KidsFixtures

    nonisolated static let soleil = F.word("fr.weather.soleil", "le soleil", "sun", "☀️", "weather")
    nonisolated static let nuage = F.word("fr.weather.nuage", "le nuage", "cloud", "☁️", "weather")
    nonisolated static let fleurs = F.word("fr.things.fleurs", "des fleurs", "some flowers", "🌸", "things")
    nonisolated static let jaune = F.word("fr.colors.jaune", "jaune", "yellow", "🟡", "colors")
    nonisolated static let vert = F.word("fr.colors.vert", "vert", "green", "🟢", "colors")
    nonisolated static let blanc = F.word("fr.colors.blanc", "blanc", "white", "⚪", "colors")
    nonisolated static let rose = F.word("fr.colors.rose", "rose", "pink", "🩷", "colors")
    nonisolated static let violet = F.word("fr.colors.violet", "violet", "purple", "🟣", "colors")
    nonisolated static let noir = F.word("fr.colors.noir", "noir", "black", "⚫", "colors")
    /// A colour word with no swatch (synthetic placeholder): never in a palette.
    nonisolated static let oddColour = F.word("x.colors.odd", "c1", "placeholder colour", "🟪", "colors")

    /// The fixture pack plus the garden's words and more colours.
    nonisolated static var gardenPack: KidsContentPack {
        var p = F.pack
        p.words += [soleil, nuage, fleurs, jaune, vert, blanc, rose, violet, noir, oddColour]
        return p
    }

    private var garden: ColouringPage { KidsColouring.page(id: "garden")! }

    @Test func pagesAreWellFormed() {
        #expect(Set(KidsColouring.pages.map(\.id)).count == KidsColouring.pages.count)
        for page in KidsColouring.pages {
            #expect(Set(page.regions.map(\.id)).count == page.regions.count, "\(page.id) region ids are unique")
            #expect(page.regions.contains { $0.word != nil }, "\(page.id) names at least one thing")
            #expect(page.minBand <= .middle)
            for hint in page.regions.compactMap(\.hint) {
                #expect(KidsTuning.colouringSwatches[hint] != nil, "\(page.id) hint \(hint) is a known colour")
            }
        }
    }

    @Test func aPageIsPlayableOnlyWithAllItsWordsAndForYoungerBands() {
        let p = Self.gardenPack
        #expect(KidsColouring.playablePages(pack: p, band: .early).map(\.id) == ["garden"], "house, sea and bowl words are missing")
        #expect(KidsColouring.isPlayable(garden, pack: p, band: .middle))
        #expect(!KidsColouring.isPlayable(garden, pack: p, band: .older), "colouring is for 4–6 and 7–9 only")
        #expect(KidsColouring.playablePages(pack: F.pack, band: .early).isEmpty)

        var missing = p
        missing.words.removeAll { $0.id == Self.nuage.id }
        #expect(!KidsColouring.isPlayable(garden, pack: missing, band: .early), "a missing word skips the page")

        var tooOld = p
        tooOld.words = tooOld.words.map { w in
            var w = w
            if w.id == Self.soleil.id { w.minBand = .middle }
            return w
        }
        #expect(!KidsColouring.isPlayable(garden, pack: tooOld, band: .early), "a word above the band skips the page")
        #expect(KidsColouring.isPlayable(garden, pack: tooOld, band: .middle))

        var fewColours = p
        fewColours.words.removeAll { $0.category == "colors" && ![Self.jaune.id, Self.vert.id].contains($0.id) }
        #expect(!KidsColouring.isPlayable(garden, pack: fewColours, band: .early), "two colours are not enough")
    }

    @Test func objectWordsAreDistinctAndInRegionOrder() throws {
        let words = try #require(KidsColouring.objectWords(garden, pack: Self.gardenPack, band: .early))
        #expect(words.map(\.id) == [Self.soleil.id, Self.nuage.id, Self.fleurs.id], "two flowers share one word")
        #expect(KidsColouring.wordId(garden.regions[0], language: "fr") == nil, "the sky is colour only")
    }

    @Test func paletteIsPackColourWordsWithTheHintedOnesFirst() {
        let p = Self.gardenPack
        #expect(KidsColouring.meaningKey("orange (colour)") == "orange")
        #expect(KidsColouring.swatch(for: Self.oddColour) == nil)
        #expect(KidsColouring.swatch(for: Self.soleil) == nil, "only colour words paint")

        // 4–6: five colours; the garden suits exactly five that the pack has (green, yellow, white, pink, purple).
        let early = KidsColouring.palette(for: garden, pack: p, band: .early, seed: 1)
        #expect(early.map(\.id) == [Self.jaune.id, Self.vert.id, Self.blanc.id, Self.rose.id, Self.violet.id], "pack order")
        #expect(KidsColouring.palette(for: garden, pack: p, band: .early, seed: 99) == early)

        // 7–9: six; the sixth is a seeded pick from the rest.
        let middle = KidsColouring.palette(for: garden, pack: p, band: .middle, seed: 7)
        #expect(middle.count == KidsTuning.colouringPaletteSize(.middle))
        #expect(Set(early.map(\.id)).isSubset(of: Set(middle.map(\.id))))
        #expect(middle == KidsColouring.palette(for: garden, pack: p, band: .middle, seed: 7), "deterministic")
        #expect(middle.allSatisfy { $0.category == "colors" && KidsColouring.swatch(for: $0) != nil })
        #expect(!middle.contains(Self.oddColour))
    }

    @Test func fillingNamesTheObjectThenTheColourAndOnlyRecordsSeen() throws {
        let palette = KidsColouring.palette(for: garden, pack: Self.gardenPack, band: .early, seed: 1)
        let step = AdventureStep(id: "c", kind: .colouring, wordIds: palette.map(\.id), rhymeId: nil, sentenceId: nil,
                                 pageId: "garden")
        var game = try #require(KidsColouring.game(step: step, pack: Self.gardenPack, band: .early))
        #expect(game.palette == palette)
        #expect(game.selectedColour == palette.first, "a colour is ready so the first tap paints")

        let unknown = game.select(colourId: "nope")
        #expect(unknown == nil)
        let yellow = game.select(colourId: Self.jaune.id)
        #expect(yellow == Self.jaune)
        let sunFill = game.fill(regionId: "sun")
        let sun = try #require(sunFill)
        #expect(sun.object == Self.soleil && sun.colour == Self.jaune, "two separate pack words: le soleil, jaune")
        let skyFill = game.fill(regionId: "sky")
        let sky = try #require(skyFill)
        #expect(sky.object == nil && sky.colour == Self.jaune, "the sky only names its colour")
        let moon = game.fill(regionId: "moon")
        #expect(moon == nil)

        game.select(colourId: Self.rose.id)
        _ = game.fill(regionId: "sun")                    // painting again just changes it
        #expect(game.colour(of: "sun") == Self.rose)
        #expect(!game.isComplete && game.filledCount == 2)
        for region in garden.regions { _ = game.fill(regionId: region.id) }
        #expect(game.isComplete)

        let ev = game.evidence(day: F.today)
        #expect(ev.map(\.wordId) == [Self.soleil.id, Self.nuage.id, Self.fleurs.id, Self.rose.id],
                "objects once each, then the colours still on the page")
        #expect(ev.allSatisfy { $0.correct && $0.activity == .colouring && !$0.activity.isProof })
        #expect(KidsMastery.state(for: Self.soleil.id, evidence: ev) == .seen, "colouring is practice, not proof")
    }

    @Test func aStepWithAnUnknownOrUnplayablePageHasNoGame() {
        let unknown = AdventureStep(id: "c", kind: .colouring, wordIds: [], rhymeId: nil, sentenceId: nil, pageId: "moon")
        #expect(KidsColouring.game(step: unknown, pack: Self.gardenPack, band: .early) == nil)
        let house = AdventureStep(id: "c", kind: .colouring, wordIds: [], rhymeId: nil, sentenceId: nil, pageId: "house")
        #expect(KidsColouring.game(step: house, pack: Self.gardenPack, band: .early) == nil)
        // A step without a stored palette still gets one from the pack.
        let bare = AdventureStep(id: "c", kind: .colouring, wordIds: [], rhymeId: nil, sentenceId: nil, pageId: "garden")
        #expect((KidsColouring.game(step: bare, pack: Self.gardenPack, band: .early)?.palette.count ?? 0) >= 3)
    }

    @Test(.enabled(if: !KidsShippedPackTests.packURLs().isEmpty, "no shipped pack found next to the sources"))
    func everyPageIsPlayableWithTheShippedFrenchPack() throws {
        let url = try #require(KidsShippedPackTests.packURLs().first { $0.lastPathComponent == "KidsContent-fr.json" })
        let pack = try KidsContentLoader.load(contentsOf: url)
        for band in [KidsAgeBand.early, .middle] {
            #expect(KidsColouring.playablePages(pack: pack, band: band).map(\.id) == KidsColouring.pages.map(\.id),
                    "\(band): every page's words are in the pack")
        }
        #expect(KidsColouring.playablePages(pack: pack, band: .older).isEmpty)
    }
}
