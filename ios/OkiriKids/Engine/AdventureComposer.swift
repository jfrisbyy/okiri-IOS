//
//  AdventureComposer.swift
//  OkiriKids
//
//  Today's adventure (docs/okiri-kids-spec.md §5.4): a short, finished path of 6–10 steps from the
//  band's recipe (KidsTuning.recipe), then the fox sleeps. Deterministic: the seed is the profile id
//  + the day + the pack language, and only evidence from BEFORE today is read, so the same child on
//  the same day always gets the same adventure — even after playing half of it and reopening.
//
//  How a path is built:
//  - Content is filtered to the child's band (`minBand <= band`).
//  - Parent controls apply: microphone off → no listen-and-repeat (KidsTuning.micOffReplacement); guided talk
//    off → its slot is memory match again (KidsTuning.guidedTalkReplacement).
//  - Words: KidsMastery due order (practising, seen, then new capped by band), filled from the rest
//    of the fitting words when short. No taste ranking anywhere.
//  - One rhyme: a sing-along step whenever the pack has a song/rhyme fitting the band.
//  - A step the pack can't fill (no tale, sentence, colour word) falls back (KidsTuning.fallback).
//  - The practice slot (KidsTuning.practiceSlot) rotates by day through home hunt, Simon says and
//    colouring (KidsTuning.practiceRotation); colouring and Simon says fall back to home hunt.
//
//  Also home to the engine's seeded randomness (`KidsSeed`, `SplitMix64`), shared by the games and
//  the parental gate. Never `hashValue` (it changes every launch) and never the system generator
//  where a test needs an exact answer.
//

import Foundation

// MARK: - Seeded randomness

/// SplitMix64: tiny, fast, and the same sequence on every platform for the same seed.
nonisolated struct SplitMix64: RandomNumberGenerator, Sendable {
    private var state: UInt64

    init(seed: UInt64) { state = seed }

    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
}

nonisolated enum KidsSeed {
    /// FNV-1a over the UTF-8 of the parts joined with "|": stable across launches and platforms.
    static func make(_ parts: String...) -> UInt64 {
        var h: UInt64 = 0xCBF2_9CE4_8422_2325
        for byte in parts.joined(separator: "|").utf8 {
            h ^= UInt64(byte)
            h = h &* 0x0000_0100_0000_01B3
        }
        return h
    }

    /// The seed for one child's adventure on one day.
    static func adventure(profileId: UUID, day: String, language: String) -> UInt64 {
        make(profileId.uuidString, day, language)
    }

    /// A seed for one step of an adventure (games derive their shuffles from it).
    static func step(_ step: AdventureStep, profileId: UUID, day: String) -> UInt64 {
        make(profileId.uuidString, day, step.id)
    }
}

nonisolated extension Array {
    /// A deterministic Fisher–Yates shuffle.
    func seededShuffle(_ rng: inout SplitMix64) -> [Element] {
        var a = self
        guard a.count > 1 else { return a }
        for i in stride(from: a.count - 1, to: 0, by: -1) {
            let j = Int(rng.next() % UInt64(i + 1))
            a.swapAt(i, j)
        }
        return a
    }
}

// MARK: - The composer

nonisolated enum AdventureComposer {
    /// Today's adventure for `profile`. `evidence` is the child's whole history; rows from `day` or
    /// later are ignored so the result is stable through the day.
    static func compose(pack: KidsContentPack, profile: KidProfile, evidence: [KidsEvidence],
                        controls: KidsControls, day: String, latchedProven: Set<String> = []) -> Adventure {
        let band = profile.band
        let content = pack.fitting(band)
        var rng = SplitMix64(seed: KidsSeed.adventure(profileId: profile.id, day: day, language: pack.language))
        let history = evidence.filter { $0.day < day }

        let words = adventureWords(content: content, band: band, history: history, day: day, latchedProven: latchedProven)
        let songs = content.rhymes.filter { KidsTuning.singAlongKinds.contains($0.kind) }
        let tales = content.rhymes.filter { $0.kind == KidsTuning.storyKind }
        let song = songs.isEmpty ? nil : songs[Int(rng.next() % UInt64(songs.count))]
        let tale = tales.isEmpty ? nil : tales[Int(rng.next() % UInt64(tales.count))]
        let sentences = content.sentences.seededShuffle(&rng)
        let colours = content.words.filter { $0.category == KidsTuning.homeHuntCategory }
        let colourWord = colours.first { w in words.contains(where: { $0.id == w.id }) }
            ?? (colours.isEmpty ? nil : colours[Int(rng.next() % UInt64(colours.count))])
        // Colouring and Simon says (drawn after the draws above, so those never change).
        let pages = KidsColouring.playablePages(pack: content, band: band)
        let page = pages.isEmpty ? nil : pages[Int(rng.next() % UInt64(pages.count))]
        let paletteSeed = rng.next()
        let palette = page.map { KidsColouring.palette(for: $0, pack: content, band: band, seed: paletteSeed) } ?? []
        let simon = KidsGames.simonSaysPlan(pack: content, band: band, rng: &rng)
        let todaysPractice = practiceGame(day: day)

        // 1. The recipe, with parent controls applied.
        var kinds = KidsTuning.recipe(band).map { kind -> KidsActivityKind in
            if kind == KidsTuning.practiceSlot { return todaysPractice }
            if kind == .guidedTalk && !controls.guidedTalkAllowed { return KidsTuning.guidedTalkReplacement }
            return (kind == .listenAndRepeat && !controls.microphoneAllowed) ? KidsTuning.micOffReplacement(band) : kind
        }
        // 2. Fill each slot, falling back where the pack has nothing for it.
        var steps: [AdventureStep] = []
        var sentenceCursor = 0
        var wordCursor = 0
        var usedSong = false
        for index in kinds.indices {
            var kind = kinds[index]
            for _ in 0..<4 {     // fallbacks never chain more than a few times
                if canFill(kind, band: band, controls: controls, words: words, song: usedSong ? nil : song, tale: tale,
                           sentencesLeft: sentences.count - sentenceCursor, colourWord: colourWord,
                           hasPage: page != nil && palette.count >= KidsTuning.colouringMinPalette,
                           hasSimon: !simon.isEmpty) { break }
                kind = KidsTuning.fallback(for: kind)
            }
            kinds[index] = kind
            let id = "\(day).\(index).\(kind.rawValue)"
            var step = AdventureStep(id: id, kind: kind, wordIds: [], rhymeId: nil, sentenceId: nil)
            switch kind {
            case .listenAndTap, .listenAndRepeat:
                step.wordIds = take(words, count: KidsTuning.roundsPerStep(band), cursor: &wordCursor)
            case .memoryMatch:
                step.wordIds = take(words, count: KidsTuning.memoryMatchPairs(band), cursor: &wordCursor)
            case .teachTheFox:
                step.wordIds = take(words, count: 1, cursor: &wordCursor)
            case .singAlong:
                step.rhymeId = song?.id
                step.wordIds = song?.keyWords ?? []
                usedSong = true
            case .story:
                step.rhymeId = tale?.id
                step.wordIds = tale?.keyWords ?? []
            case .sentenceBlocks:
                step.sentenceId = sentences[sentenceCursor].id
                sentenceCursor += 1
            case .homeHunt:
                step.wordIds = colourWord.map { [$0.id] } ?? []
            case .colouring:
                step.pageId = page?.id
                let objects = page.flatMap { KidsColouring.objectWords($0, pack: content, band: band) } ?? []
                step.wordIds = palette.map(\.id) + objects.map(\.id)
            case .simonSays:
                step.commandIds = simon.commandIds.isEmpty ? nil : simon.commandIds
                step.wordIds = simon.wordIds
            case .guidedTalk:
                step.wordIds = take(words, count: KidsTuning.guidedTalkTurns(band), cursor: &wordCursor)
            }
            steps.append(step)
        }
        return Adventure(profileId: profile.id, day: day, steps: steps)
    }

    /// The words this adventure works on: due words first, then the rest of the fitting words
    /// (seen-today, then proven) so even a small or finished pack gives a full path.
    static func adventureWords(content: KidsContentPack, band: KidsAgeBand, history: [KidsEvidence],
                               day: String, latchedProven: Set<String> = []) -> [KidsWord] {
        let want = KidsTuning.adventureWordCount(band)
        var chosen = KidsMastery.dueWords(content.words, evidence: history, today: day,
                                          newCap: KidsTuning.newWordsPerAdventure(band), latchedProven: latchedProven)
        if chosen.count < want {
            let picked = Set(chosen.map(\.id))
            let met = content.words.filter {
                !picked.contains($0.id) && KidsMastery.state(for: $0.id, evidence: history, latchedProven: latchedProven) != .new
            }
            chosen += met
        }
        return Array(chosen.prefix(want))
    }

    private static func canFill(_ kind: KidsActivityKind, band: KidsAgeBand, controls: KidsControls, words: [KidsWord],
                                song: KidsRhyme?, tale: KidsRhyme?, sentencesLeft: Int, colourWord: KidsWord?,
                                hasPage: Bool, hasSimon: Bool) -> Bool {
        guard KidsTuning.allowedActivities(band).contains(kind) else { return false }
        switch kind {
        case .listenAndTap, .teachTheFox: return !words.isEmpty
        case .memoryMatch: return words.count >= 2
        case .listenAndRepeat: return controls.microphoneAllowed && !words.isEmpty
        case .singAlong: return song != nil
        case .story: return tale != nil
        case .sentenceBlocks: return sentencesLeft > 0
        case .homeHunt: return colourWord != nil
        case .colouring: return hasPage
        case .simonSays: return hasSimon
        case .guidedTalk: return controls.guidedTalkAllowed && words.count >= 2
        }
    }

    /// The game the practice slot becomes on `day` ("yyyy-MM-dd"): KidsTuning.practiceRotation in
    /// turn by the day's number, the same for everyone on that day. An unreadable day gets the first.
    static func practiceGame(day: String) -> KidsActivityKind {
        let rotation = KidsTuning.practiceRotation
        guard !rotation.isEmpty else { return KidsTuning.practiceSlot }
        let n = dayNumber(day) ?? 0
        return rotation[((n % rotation.count) + rotation.count) % rotation.count]
    }

    /// Days since 1970-01-01 for a "yyyy-MM-dd" key (proleptic Gregorian, no calendar or time zone).
    static func dayNumber(_ day: String) -> Int? {
        let parts = day.split(separator: "-").map { Int($0) }
        guard parts.count == 3, let year = parts[0], let m = parts[1], let d = parts[2],
              (1...12).contains(m), (1...31).contains(d) else { return nil }
        let y = m <= 2 ? year - 1 : year
        let era = (y >= 0 ? y : y - 399) / 400
        let yoe = y - era * 400
        let doy = (153 * ((m + 9) % 12) + 2) / 5 + d - 1
        let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy
        return era * 146_097 + doe - 719_468
    }

    /// The next `count` words, wrapping round the adventure's word list.
    private static func take(_ words: [KidsWord], count: Int, cursor: inout Int) -> [String] {
        guard !words.isEmpty else { return [] }
        let n = min(count, words.count)
        var out: [String] = []
        for _ in 0..<n {
            out.append(words[cursor % words.count].id)
            cursor += 1
        }
        return out
    }
}
