//
//  KidsGames.swift
//  OkiriKids
//
//  Pure round builders and small state machines for the v1 mini games (docs/okiri-kids-spec.md
//  §5.5). Views render these and send taps back; nothing here draws, plays audio or listens.
//
//  - Listen and tap: one target + 1–3 distractors, from OTHER categories where possible (a red
//    picture next to a cat, not next to blue), 2 pictures for 4–6 in the first rounds, up to 4 for
//    10–12; shuffled with a seed.
//  - Memory match: pairs of cards; picture ↔ word for readers, picture ↔ sound for pre-readers;
//    flip / match / turn back.
//  - Sentence blocks (7+): shuffled blocks, place / remove, check, "hint: first block".
//  - Teach the fox: the fox "forgets" a word; the child taps it among a few, or says it.
//  - Sing-along: one key word drops out of one line; the child sings or taps it.
//  - Home hunt: "Find something red!" from a colour word; "Found it!" is the only answer.
//
//  Games never use timers, lives or coins, and a wrong tap is only ever "try again". Every round
//  can make the `KidsEvidence` its answer proves (KidsTuning.evidenceKind).
//

import Foundation

// MARK: - Evidence

nonisolated enum KidsGames {
    /// The evidence row for answering `wordId` in `activity`.
    static func evidence(wordId: String, activity: KidsActivityKind, correct: Bool, day: String) -> KidsEvidence {
        KidsEvidence(wordId: wordId, kind: KidsTuning.evidenceKind(for: activity), correct: correct, day: day,
                     activity: activity)
    }

    /// Words of `step`, looked up in the pack (unknown ids skipped).
    static func words(of step: AdventureStep, in pack: KidsContentPack) -> [KidsWord] {
        step.wordIds.compactMap { pack.word(id: $0) }
    }

    /// Distractors for `target`: other categories first, then the same category; never the same
    /// picture or meaning as the target. Seeded.
    static func distractors(for target: KidsWord, pool: [KidsWord], count: Int, rng: inout SplitMix64) -> [KidsWord] {
        guard count > 0 else { return [] }
        let others = pool.filter { $0.id != target.id && $0.picture != target.picture && $0.english != target.english }
        var seenIds = Set<String>()
        let unique = others.filter { seenIds.insert($0.id).inserted }
        let otherCategory = unique.filter { $0.category != target.category }.seededShuffle(&rng)
        let sameCategory = unique.filter { $0.category == target.category }.seededShuffle(&rng)
        return Array((otherCategory + sameCategory).prefix(count))
    }
}

// MARK: - Listen and tap

nonisolated struct ListenAndTapRound: Hashable, Sendable {
    var target: KidsWord
    var options: [KidsWord]        // shuffled; contains the target exactly once

    func isCorrect(_ wordId: String) -> Bool { wordId == target.id }

    func evidence(tapped wordId: String, day: String) -> KidsEvidence {
        KidsGames.evidence(wordId: target.id, activity: .listenAndTap, correct: isCorrect(wordId), day: day)
    }
}

nonisolated extension KidsGames {
    static func listenAndTapRound(target: KidsWord, pool: [KidsWord], band: KidsAgeBand, roundIndex: Int,
                                  seed: UInt64) -> ListenAndTapRound {
        var rng = SplitMix64(seed: seed)
        let n = KidsTuning.listenAndTapOptions(band, roundIndex: roundIndex)
        let options = ([target] + distractors(for: target, pool: pool, count: n - 1, rng: &rng)).seededShuffle(&rng)
        return ListenAndTapRound(target: target, options: options)
    }

    /// All rounds of a listen-and-tap step: one per word, distractors from the band-fitting pack.
    static func listenAndTapRounds(step: AdventureStep, pack: KidsContentPack, band: KidsAgeBand,
                                   seed: UInt64) -> [ListenAndTapRound] {
        let pool = pack.fitting(band).words
        return words(of: step, in: pack).enumerated().map { i, w in
            listenAndTapRound(target: w, pool: pool, band: band, roundIndex: i, seed: seed &+ UInt64(i))
        }
    }
}

// MARK: - Memory match

nonisolated enum MemoryCardFace: String, Hashable, Sendable {
    case picture
    case word       // the written word (readers)
    case sound      // a speaker card that plays the word (pre-readers)
}

nonisolated struct MemoryCard: Hashable, Identifiable, Sendable {
    var id: Int
    var wordId: String
    var face: MemoryCardFace
    var isFaceUp = false
    var isMatched = false
}

nonisolated enum MemoryFlipResult: Hashable, Sendable {
    case flipped                     // first card of a pair is up
    case matched(wordId: String)     // both cards stay up, matched
    case mismatch                    // both up; call `turnBackMismatched()` after the view's pause
    case ignored                     // tapped a matched / already-up card
}

nonisolated struct MemoryMatchGame: Hashable, Sendable {
    private(set) var cards: [MemoryCard]
    private(set) var firstPick: Int?
    private(set) var mismatched: [Int] = []
    /// Words matched at the first attempt for that word (these give recognition evidence).
    private(set) var cleanMatches: [String] = []
    private var missedWords: Set<String> = []

    init(cards: [MemoryCard]) { self.cards = cards }

    var isComplete: Bool { !cards.isEmpty && cards.allSatisfy(\.isMatched) }

    mutating func flip(cardId: Int) -> MemoryFlipResult {
        if !mismatched.isEmpty { turnBackMismatched() }
        guard let i = cards.firstIndex(where: { $0.id == cardId }), !cards[i].isMatched, !cards[i].isFaceUp else {
            return .ignored
        }
        cards[i].isFaceUp = true
        guard let first = firstPick, let j = cards.firstIndex(where: { $0.id == first }) else {
            firstPick = cardId
            return .flipped
        }
        firstPick = nil
        if cards[j].wordId == cards[i].wordId {
            cards[i].isMatched = true
            cards[j].isMatched = true
            if !missedWords.contains(cards[i].wordId) { cleanMatches.append(cards[i].wordId) }
            return .matched(wordId: cards[i].wordId)
        }
        missedWords.insert(cards[i].wordId)
        missedWords.insert(cards[j].wordId)
        mismatched = [cards[j].id, cards[i].id]
        return .mismatch
    }

    /// Turn the two mismatched cards face down again (also done automatically on the next flip).
    mutating func turnBackMismatched() {
        for id in mismatched {
            if let i = cards.firstIndex(where: { $0.id == id }) { cards[i].isFaceUp = false }
        }
        mismatched = []
    }

    /// Recognition evidence for each matched word (correct only when matched without a miss).
    func evidence(day: String) -> [KidsEvidence] {
        var out: [KidsEvidence] = []
        var done = Set<String>()
        for card in cards where card.isMatched && done.insert(card.wordId).inserted {
            out.append(KidsGames.evidence(wordId: card.wordId, activity: .memoryMatch,
                                          correct: cleanMatches.contains(card.wordId), day: day))
        }
        return out
    }
}

nonisolated extension KidsGames {
    /// A shuffled deck of pairs. Pre-readers match picture ↔ sound, readers picture ↔ word.
    /// At most `KidsTuning.memoryMatchPairs(band)` pairs, one per distinct word.
    static func memoryMatchDeck(words: [KidsWord], band: KidsAgeBand, seed: UInt64) -> MemoryMatchGame {
        var rng = SplitMix64(seed: seed)
        var ids = Set<String>()
        let chosen = words.filter { ids.insert($0.id).inserted }.prefix(KidsTuning.memoryMatchPairs(band))
        let other: MemoryCardFace = band.isPreReader ? .sound : .word
        var cards: [MemoryCard] = []
        for w in chosen {
            cards.append(MemoryCard(id: 0, wordId: w.id, face: .picture))
            cards.append(MemoryCard(id: 0, wordId: w.id, face: other))
        }
        cards = cards.seededShuffle(&rng)
        for i in cards.indices { cards[i].id = i }
        return MemoryMatchGame(cards: cards)
    }
}

// MARK: - Sentence blocks (7+)

nonisolated struct SentenceBlock: Hashable, Identifiable, Sendable {
    var id: Int          // the block's index in the solution
    var text: String
}

nonisolated enum SentenceCheck: Hashable, Sendable {
    case incomplete
    case correct
    case tryAgain(firstWrongIndex: Int)
}

nonisolated struct SentenceBlocksGame: Hashable, Sendable {
    var sentenceId: String
    var solution: [String]
    private(set) var tray: [SentenceBlock]
    private(set) var placed: [SentenceBlock] = []
    private(set) var usedHint = false

    init(sentenceId: String, solution: [String], tray: [SentenceBlock]) {
        self.sentenceId = sentenceId
        self.solution = solution
        self.tray = tray
    }

    mutating func place(blockId: Int) {
        guard let i = tray.firstIndex(where: { $0.id == blockId }) else { return }
        placed.append(tray.remove(at: i))
    }

    /// Take a placed block back to the tray.
    mutating func remove(blockId: Int) {
        guard let i = placed.firstIndex(where: { $0.id == blockId }) else { return }
        tray.append(placed.remove(at: i))
    }

    /// Texts compared, not ids, so two identical blocks are interchangeable.
    func check() -> SentenceCheck {
        for (i, block) in placed.enumerated() where i >= solution.count || block.text != solution[i] {
            return .tryAgain(firstWrongIndex: i)
        }
        return placed.count == solution.count ? .correct : .incomplete
    }

    /// "Hint: first block": clears the placed row and puts the right first block in place.
    mutating func hintFirstBlock() {
        usedHint = true
        while let last = placed.last { remove(blockId: last.id) }
        if let first = solution.first, let block = tray.first(where: { $0.text == first }) {
            place(blockId: block.id)
        }
    }

    /// The text the placed row reads, for the "hear it said" step.
    var placedText: String { placed.map(\.text).joined(separator: " ") }
}

nonisolated extension KidsGames {
    /// The sentence's blocks shuffled (never left in the solved order when it has 2+ different blocks).
    static func sentenceBlocks(_ sentence: KidsSentence, seed: UInt64) -> SentenceBlocksGame {
        var rng = SplitMix64(seed: seed)
        let blocks = sentence.blocks.enumerated().map { SentenceBlock(id: $0.offset, text: $0.element) }
        var tray = blocks.seededShuffle(&rng)
        if tray.map(\.text) == sentence.blocks, Set(sentence.blocks).count > 1 {
            tray.append(tray.removeFirst())
        }
        return SentenceBlocksGame(sentenceId: sentence.id, solution: sentence.blocks, tray: tray)
    }
}

// MARK: - Teach the fox

nonisolated struct TeachTheFoxRound: Hashable, Sendable {
    var word: KidsWord              // the word the fox "forgot" (its picture is shown)
    var options: [KidsWord]         // word / sound cards to teach from; contains `word` once

    func isCorrect(tapped wordId: String) -> Bool { wordId == word.id }

    func evidence(tapped wordId: String, day: String) -> KidsEvidence {
        KidsGames.evidence(wordId: word.id, activity: .teachTheFox, correct: isCorrect(tapped: wordId), day: day)
    }

    /// The child said it: lenient match; only `.match` counts as correct proof.
    func answer(transcripts: [String]) -> KidsSpeechMatch {
        KidsSpeechMatcher.match(transcripts: transcripts, word: word)
    }

    func evidence(spoken result: KidsSpeechMatch, day: String) -> KidsEvidence {
        KidsGames.evidence(wordId: word.id, activity: .teachTheFox, correct: result == .match, day: day)
    }
}

nonisolated extension KidsGames {
    static func teachTheFox(word: KidsWord, pool: [KidsWord], band: KidsAgeBand, seed: UInt64) -> TeachTheFoxRound {
        var rng = SplitMix64(seed: seed)
        let n = KidsTuning.teachTheFoxOptions(band)
        let options = ([word] + distractors(for: word, pool: pool, count: n - 1, rng: &rng)).seededShuffle(&rng)
        return TeachTheFoxRound(word: word, options: options)
    }
}

// MARK: - Listen and repeat (on-device speech; tap fallback is a listen-and-tap round)

nonisolated extension KidsGames {
    static func listenAndRepeatEvidence(word: KidsWord, result: KidsSpeechMatch, day: String) -> KidsEvidence {
        evidence(wordId: word.id, activity: .listenAndRepeat, correct: result == .match, day: day)
    }
}

// MARK: - Sing-along drop-out

nonisolated struct SingAlongRound: Hashable, Sendable {
    var rhymeId: String
    var lineIndex: Int
    var before: String              // the line up to the dropped word
    var missing: String             // the dropped text, exactly as written in the line
    var after: String
    var keyWordId: String
    var options: [String]           // tap fallback: `missing` plus other key words; shuffled

    func isCorrect(tapped text: String) -> Bool { text == missing }

    func answer(transcripts: [String], word: KidsWord?) -> KidsSpeechMatch {
        let expected = [missing] + (word.map { [$0.target] + $0.accepted } ?? [])
        return KidsSpeechMatcher.match(transcripts: transcripts, expected: expected)
    }

    /// Practice only: sing-along never proves a word, but it marks it as seen.
    func evidence(correct: Bool, day: String) -> KidsEvidence {
        KidsGames.evidence(wordId: keyWordId, activity: .singAlong, correct: correct, day: day)
    }
}

nonisolated extension KidsGames {
    /// Drop one key word from one line. Nil when no line contains a key word (the song then plays
    /// without a drop-out).
    static func singAlong(rhyme: KidsRhyme, pack: KidsContentPack, seed: UInt64) -> SingAlongRound? {
        var rng = SplitMix64(seed: seed)
        var candidates: [(line: Int, word: KidsWord, range: Range<String.Index>)] = []
        for (li, line) in rhyme.lines.enumerated() {
            for id in rhyme.keyWords {
                guard let w = pack.word(id: id) else { continue }
                let forms = ([w.target] + w.accepted).sorted { $0.count > $1.count }
                for form in forms where !form.isEmpty {
                    if let r = wholeWordRange(of: form, in: line.text) {
                        candidates.append((li, w, r))
                        break
                    }
                }
            }
        }
        guard !candidates.isEmpty else { return nil }
        let pick = candidates[Int(rng.next() % UInt64(candidates.count))]
        let text = rhyme.lines[pick.line].text
        let missing = String(text[pick.range])
        let others = rhyme.keyWords.filter { $0 != pick.word.id }.compactMap { pack.word(id: $0)?.target }
            .filter { $0.caseInsensitiveCompare(missing) != .orderedSame }
        var seenTexts = Set<String>()
        let distinctOthers = others.filter { seenTexts.insert($0).inserted }.seededShuffle(&rng)
        let options = ([missing] + distinctOthers.prefix(KidsTuning.singAlongOptions - 1)).seededShuffle(&rng)
        return SingAlongRound(rhymeId: rhyme.id, lineIndex: pick.line,
                              before: String(text[text.startIndex..<pick.range.lowerBound]),
                              missing: missing,
                              after: String(text[pick.range.upperBound...]),
                              keyWordId: pick.word.id, options: options)
    }

    /// Case-insensitive range of `form` in `text`, on word boundaries.
    static func wholeWordRange(of form: String, in text: String) -> Range<String.Index>? {
        var searchStart = text.startIndex
        while let r = text.range(of: form, options: [.caseInsensitive], range: searchStart..<text.endIndex) {
            let beforeOK = r.lowerBound == text.startIndex || !isWordCharacter(text[text.index(before: r.lowerBound)])
            let afterOK = r.upperBound == text.endIndex || !isWordCharacter(text[r.upperBound])
            if beforeOK && afterOK { return r }
            searchStart = text.index(after: r.lowerBound)
        }
        return nil
    }

    private static func isWordCharacter(_ c: Character) -> Bool { c.isLetter || c.isNumber }
}

// MARK: - Home hunt

nonisolated struct HomeHuntPrompt: Hashable, Sendable {
    var wordId: String
    var target: String              // spoken with the word's audio after the fox's "Find something…"
    var english: String
    var picture: String
    /// The scripted fox line that introduces it ("Find something…"); the colour word itself comes
    /// from the pack, with its own audio.
    static let foxLineId = "intro.homeHunt"

    /// "Found it!" — practice only, nothing is photographed or checked.
    func foundEvidence(day: String) -> KidsEvidence {
        KidsGames.evidence(wordId: wordId, activity: .homeHunt, correct: true, day: day)
    }
}

nonisolated extension KidsGames {
    /// A home hunt prompt for a colour word, or nil for any other category.
    static func homeHunt(word: KidsWord) -> HomeHuntPrompt? {
        guard word.category == KidsTuning.homeHuntCategory else { return nil }
        return HomeHuntPrompt(wordId: word.id, target: word.target, english: word.english, picture: word.picture)
    }
}
