//
//  KidsSimonSays.swift
//  OkiriKids
//
//  Simon says (docs/okiri-kids-spec.md §5.5, bands 4–6 and 7–9): action words with movement. Practice,
//  not proof, and gentle: no elimination, no lives, no timers, no failure state. A wrong tap gets a
//  giggle from the fox and the next round.
//
//  Content: the pack's optional `commands` ("Touche ton nez.", copied from checked content by the
//  content build; never written by code). A pack with no commands that fit the child falls back to
//  body words already in the pack: the fox says "le nez", the child touches their nose.
//
//  The English framing ("Simon says…") is a scripted fox line; the target-language part is always a
//  pack string said as it is.
//

import Foundation

nonisolated struct SimonSaysRound: Hashable, Sendable {
    /// The command, or nil for a body-word round.
    var commandId: String?
    /// What the fox says after "Simon says…": a pack command or a pack word, verbatim.
    var say: String
    var english: String
    var audio: String?
    /// The picture word (a body part), when there is one.
    var word: KidsWord?
    /// Pictures to tap. With fewer than two the child does it and taps "Done!" (or the picture).
    var options: [KidsWord]

    /// The fox's English framing before each round, and the gentle reaction to a wrong tap.
    static let foxLineId = "simon.says"
    static let whichLineId = "simon.which"
    static let giggleLineId = "simon.giggle"

    /// True when the round asks "which one did you touch?".
    var asksWhich: Bool { options.count > 1 }

    func isCorrect(tapped wordId: String) -> Bool { !asksWhich || word?.id == wordId }

    /// Practice only (seen): one row for the round's word, if it has one. `tapped` nil means "Done!".
    func evidence(tapped wordId: String?, day: String) -> [KidsEvidence] {
        guard let word else { return [] }
        let correct = wordId.map { isCorrect(tapped: $0) } ?? true
        return [KidsGames.evidence(wordId: word.id, activity: .simonSays, correct: correct, day: day)]
    }
}

/// What the composer stores in a Simon says step.
nonisolated struct SimonSaysPlan: Hashable, Sendable {
    var commandIds: [String]
    var wordIds: [String]

    var isEmpty: Bool { commandIds.isEmpty && wordIds.isEmpty }
}

nonisolated extension KidsGames {
    /// Body words a child can touch on themselves, fitting `band`, in pack order.
    static func simonSaysBodyWords(pack: KidsContentPack, band: KidsAgeBand) -> [KidsWord] {
        pack.fitting(band).words.filter {
            $0.category == KidsTuning.simonSaysBodyCategory
                && !KidsTuning.simonSaysSkippedMeanings.contains(KidsColouring.meaningKey($0.english))
        }
    }

    /// Which commands (or, with none fitting, which body words) a Simon says step uses. Seeded.
    /// Empty when Simon says isn't for this band or the pack has nothing for it.
    static func simonSaysPlan(pack: KidsContentPack, band: KidsAgeBand, rng: inout SplitMix64) -> SimonSaysPlan {
        guard KidsTuning.allowedActivities(band).contains(.simonSays) else { return SimonSaysPlan(commandIds: [], wordIds: []) }
        let n = KidsTuning.simonSaysRounds(band)
        let commands = pack.fitting(band).commands
        if !commands.isEmpty {
            let picked = Array(commands.seededShuffle(&rng).prefix(n))
            var words: [String] = []
            for w in picked.flatMap(\.words) where !words.contains(w) { words.append(w) }
            return SimonSaysPlan(commandIds: picked.map(\.id), wordIds: words)
        }
        let body = simonSaysBodyWords(pack: pack, band: band).seededShuffle(&rng)
        return SimonSaysPlan(commandIds: [], wordIds: Array(body.prefix(n)).map(\.id))
    }

    /// The rounds of a Simon says step: one per command, or one per body word when the step has none.
    static func simonSaysRounds(step: AdventureStep, pack: KidsContentPack, band: KidsAgeBand,
                                seed: UInt64) -> [SimonSaysRound] {
        var rng = SplitMix64(seed: seed)
        let fitting = pack.fitting(band)
        let pool = simonSaysBodyWords(pack: pack, band: band)
        let pictures = KidsTuning.simonSaysPictures(band)

        func options(for word: KidsWord?) -> [KidsWord] {
            guard let word else { return [] }
            guard pictures > 1 else { return [word] }
            return ([word] + distractors(for: word, pool: pool, count: pictures - 1, rng: &rng)).seededShuffle(&rng)
        }

        if let ids = step.commandIds, !ids.isEmpty {
            return ids.compactMap { fitting.command(id: $0) }.map { c in
                let word = c.words.lazy.compactMap { fitting.word(id: $0) }.first
                return SimonSaysRound(commandId: c.id, say: c.target, english: c.english, audio: c.audio,
                                      word: word, options: options(for: word))
            }
        }
        return step.wordIds.compactMap { fitting.word(id: $0) }.map { w in
            SimonSaysRound(commandId: nil, say: w.target, english: w.english, audio: w.audio,
                           word: w, options: options(for: w))
        }
    }
}
