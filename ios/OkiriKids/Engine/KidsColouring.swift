//
//  KidsColouring.swift
//  OkiriKids
//
//  Colouring pages (docs/okiri-kids-spec.md §5.5, bands 4–6 and 7–9): practice, not proof. A small
//  set of our own simple line-art pages; the drawing itself lives in Views/Games/ColouringView.swift
//  (keyed by page id + region id), this file is the logic:
//
//  - Each fillable region names the pack word it is (the sun → "le soleil"), or none (the sky, the
//    grass: only the colour is named). Region words are pack ids without the language prefix
//    ("weather.soleil" → "fr.weather.soleil"), so a pack that lacks a page's words skips that page.
//  - The palette is colour words from the pack (`KidsTuning.colouringPaletteCategory`) that have a
//    swatch (`KidsTuning.colouringSwatches`, keyed by English meaning). No colour is invented.
//  - Tapping a colour says the colour word; filling a region says the object word, then the colour
//    word, as two separate words. Code never joins them into a phrase (no adjective agreement is
//    ever generated).
//  - A finished page stays on the device, in the view's own state only. Evidence is "seen" only.
//

import Foundation

/// A colour to paint with, 0...1 per channel (the view turns it into a SwiftUI Color).
nonisolated struct KidsRGB: Hashable, Sendable {
    var red: Double
    var green: Double
    var blue: Double

    init(_ red: Double, _ green: Double, _ blue: Double) {
        self.red = red
        self.green = green
        self.blue = blue
    }
}

nonisolated struct ColouringRegion: Hashable, Identifiable, Sendable {
    var id: String
    /// The pack word this part is, without the language prefix ("weather.soleil"); nil → colour only.
    var word: String?
    /// The English colour that suits it ("yellow" for the sun); the palette prefers these.
    var hint: String?
}

nonisolated struct ColouringPage: Hashable, Identifiable, Sendable {
    var id: String
    var title: String              // English, for parents and VoiceOver
    var minBand: KidsAgeBand
    /// Back to front: the view draws them in this order, so a later region sits on top.
    var regions: [ColouringRegion]
}

nonisolated enum KidsColouring {
    /// Our pages. Simple shapes in the app's paper cut-out style; no photos, no people.
    static let pages: [ColouringPage] = [
        ColouringPage(id: "garden", title: "A sunny garden", minBand: .early, regions: [
            ColouringRegion(id: "sky", word: nil, hint: "light blue"),
            ColouringRegion(id: "grass", word: nil, hint: "green"),
            ColouringRegion(id: "sun", word: "weather.soleil", hint: "yellow"),
            ColouringRegion(id: "cloud", word: "weather.nuage", hint: "white"),
            ColouringRegion(id: "flowerLeft", word: "things.fleurs", hint: "pink"),
            ColouringRegion(id: "flowerRight", word: "things.fleurs", hint: "purple"),
        ]),
        ColouringPage(id: "house", title: "A little house", minBand: .early, regions: [
            ColouringRegion(id: "sky", word: nil, hint: "blue"),
            ColouringRegion(id: "grass", word: nil, hint: "green"),
            ColouringRegion(id: "sun", word: "weather.soleil", hint: "yellow"),
            ColouringRegion(id: "walls", word: "home.maison", hint: "orange"),
            ColouringRegion(id: "roof", word: nil, hint: "red"),
            ColouringRegion(id: "door", word: "home.porte", hint: "brown"),
            ColouringRegion(id: "window", word: "home.fenetre", hint: "light blue"),
        ]),
        ColouringPage(id: "seaside", title: "A day at the sea", minBand: .early, regions: [
            ColouringRegion(id: "sky", word: nil, hint: "light blue"),
            ColouringRegion(id: "sun", word: "weather.soleil", hint: "yellow"),
            ColouringRegion(id: "sea", word: "places.mer", hint: "blue"),
            ColouringRegion(id: "sand", word: "places.plage", hint: "yellow"),
            ColouringRegion(id: "hull", word: "transport.bateau", hint: "red"),
            ColouringRegion(id: "sail", word: nil, hint: "white"),
            ColouringRegion(id: "fish", word: "food.poisson", hint: "orange"),
        ]),
        ColouringPage(id: "fishBowl", title: "A fish bowl", minBand: .early, regions: [
            ColouringRegion(id: "wall", word: nil, hint: "pink"),
            ColouringRegion(id: "table", word: nil, hint: "brown"),
            ColouringRegion(id: "water", word: "food.eau", hint: "light blue"),
            ColouringRegion(id: "plant", word: nil, hint: "green"),
            ColouringRegion(id: "fish", word: "food.poisson", hint: "orange"),
        ]),
    ]

    static func page(id: String) -> ColouringPage? { pages.first { $0.id == id } }

    /// The full pack id of a region's word in `language`, or nil for a colour-only region.
    static func wordId(_ region: ColouringRegion, language: String) -> String? {
        region.word.map { "\(language).\($0)" }
    }

    /// The swatch a colour word paints with, or nil when it isn't a colour we can paint.
    static func swatch(for word: KidsWord) -> KidsRGB? {
        guard word.category == KidsTuning.colouringPaletteCategory else { return nil }
        return KidsTuning.colouringSwatches[meaningKey(word.english)]
    }

    /// "orange (colour)" → "orange"; lowercased and trimmed.
    static func meaningKey(_ english: String) -> String {
        var s = english.lowercased()
        if let open = s.firstIndex(of: "(") { s = String(s[..<open]) }
        return s.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Every paintable colour word that fits `band`, in pack order.
    static func paletteWords(pack: KidsContentPack, band: KidsAgeBand) -> [KidsWord] {
        var seen = Set<String>()
        return pack.fitting(band).words.filter { w in
            guard let rgb = swatch(for: w) else { return false }
            return seen.insert("\(rgb.red),\(rgb.green),\(rgb.blue)").inserted
        }
    }

    /// The page's object words that are in the pack and fit `band`, distinct, in region order.
    /// Nil when any of them is missing (the page is then skipped).
    static func objectWords(_ page: ColouringPage, pack: KidsContentPack, band: KidsAgeBand) -> [KidsWord]? {
        let fitting = pack.fitting(band)
        var out: [KidsWord] = []
        for region in page.regions {
            guard let id = wordId(region, language: pack.language) else { continue }
            guard let w = fitting.word(id: id) else { return nil }
            if !out.contains(where: { $0.id == w.id }) { out.append(w) }
        }
        return out
    }

    /// Colouring is for this band, the page fits it, every region word exists, and there are colours.
    static func isPlayable(_ page: ColouringPage, pack: KidsContentPack, band: KidsAgeBand) -> Bool {
        KidsTuning.allowedActivities(band).contains(.colouring)
            && page.minBand <= band
            && objectWords(page, pack: pack, band: band) != nil
            && paletteWords(pack: pack, band: band).count >= KidsTuning.colouringMinPalette
    }

    static func playablePages(pack: KidsContentPack, band: KidsAgeBand) -> [ColouringPage] {
        pages.filter { isPlayable($0, pack: pack, band: band) }
    }

    /// The palette for a page: the colours its regions suit first, then others (seeded), up to
    /// `KidsTuning.colouringPaletteSize(band)`, shown in pack order.
    static func palette(for page: ColouringPage, pack: KidsContentPack, band: KidsAgeBand, seed: UInt64) -> [KidsWord] {
        var rng = SplitMix64(seed: seed)
        let available = paletteWords(pack: pack, band: band)
        var chosen: [KidsWord] = []
        for hint in page.regions.compactMap(\.hint) {
            if let w = available.first(where: { meaningKey($0.english) == hint }),
               !chosen.contains(where: { $0.id == w.id }) {
                chosen.append(w)
            }
        }
        chosen += available.filter { w in !chosen.contains(where: { $0.id == w.id }) }.seededShuffle(&rng)
        let kept = Set(chosen.prefix(KidsTuning.colouringPaletteSize(band)).map(\.id))
        return available.filter { kept.contains($0.id) }
    }

    /// The game for a colouring step (the composer put the page id and the palette in the step), or
    /// nil when the step's page is unknown or no longer playable with this pack.
    static func game(step: AdventureStep, pack: KidsContentPack, band: KidsAgeBand) -> ColouringGame? {
        guard let page = step.pageId.flatMap(page(id:)), isPlayable(page, pack: pack, band: band) else { return nil }
        var palette = step.wordIds.compactMap { pack.fitting(band).word(id: $0) }.filter { swatch(for: $0) != nil }
        if palette.count < KidsTuning.colouringMinPalette {
            palette = self.palette(for: page, pack: pack, band: band, seed: KidsSeed.make(step.id))
        }
        let fitting = pack.fitting(band)
        var objects: [String: KidsWord] = [:]
        for region in page.regions {
            if let id = wordId(region, language: pack.language), let w = fitting.word(id: id) { objects[region.id] = w }
        }
        return ColouringGame(page: page, palette: palette, objects: objects)
    }
}

/// What one fill says: the object word (if the part has one), then the colour word.
nonisolated struct ColouringFill: Hashable, Sendable {
    var regionId: String
    var object: KidsWord?
    var colour: KidsWord
}

nonisolated struct ColouringGame: Hashable, Sendable {
    let page: ColouringPage
    let palette: [KidsWord]
    /// Region id → its pack word (only regions that have one).
    let objects: [String: KidsWord]
    private(set) var selectedColourId: String?
    /// Region id → colour word id. Kept only while the page is on screen.
    private(set) var fills: [String: String] = [:]

    init(page: ColouringPage, palette: [KidsWord], objects: [String: KidsWord]) {
        self.page = page
        self.palette = palette
        self.objects = objects
        selectedColourId = palette.first?.id
    }

    var selectedColour: KidsWord? { palette.first { $0.id == selectedColourId } }

    /// Pick a colour (the view says the colour word). Nil when it isn't in the palette.
    @discardableResult
    mutating func select(colourId: String) -> KidsWord? {
        guard let w = palette.first(where: { $0.id == colourId }) else { return nil }
        selectedColourId = w.id
        return w
    }

    /// Paint a region with the selected colour (painting again just changes it). Nil for an unknown
    /// region or no colour.
    mutating func fill(regionId: String) -> ColouringFill? {
        guard page.regions.contains(where: { $0.id == regionId }), let colour = selectedColour else { return nil }
        fills[regionId] = colour.id
        return ColouringFill(regionId: regionId, object: objects[regionId], colour: colour)
    }

    func colour(of regionId: String) -> KidsWord? {
        fills[regionId].flatMap { id in palette.first { $0.id == id } }
    }

    var filledCount: Int { fills.count }
    var isComplete: Bool { page.regions.allSatisfy { fills[$0.id] != nil } }

    /// Practice only: a "seen" row for each object word painted and each colour used, once each.
    func evidence(day: String) -> [KidsEvidence] {
        var ids: [String] = []
        for region in page.regions where fills[region.id] != nil {
            if let w = objects[region.id], !ids.contains(w.id) { ids.append(w.id) }
        }
        for w in palette where fills.values.contains(w.id) && !ids.contains(w.id) { ids.append(w.id) }
        return ids.map { KidsGames.evidence(wordId: $0, activity: .colouring, correct: true, day: day) }
    }
}
