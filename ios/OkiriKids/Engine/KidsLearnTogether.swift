//
//  KidsLearnTogether.swift
//  OkiriKids
//
//  Learn-together mode (docs/okiri-kids-spec.md §5.7): a parent and child play side by side.
//
//  - It is a SESSION flag (`KidsTogetherSession`), started only from the parent area behind the
//    gate and never saved: it ends when the child leaves the adventure or a grown-up ends it behind
//    the gate. The child never sees a toggle for it.
//  - The grown-up sees a small hint line per step (`hints(for:pack:)`): the pack's target text, its
//    English meaning and its own audio. Pack data only; no phonetic respellings are ever made up.
//  - Some games (`KidsTuning.twoPlayerActivities`) take turns: "Your turn!" / "Grown-up's turn!".
//    `KidsTurns` is the small turn-taking state machine. The child always goes first.
//  - NOTHING IS RECORDED ABOUT THE GROWN-UP. Evidence goes through `KidsTurns.record(_:)`, which
//    keeps an answer only on the child's turn; a grown-up's answers are dropped on the spot and
//    never reach the family state. There is no "grown-up" profile, score or count.
//  - Heritage families (a parent control, off by default) get 2–3 "Use these at home today" words
//    from the day's adventure at the end (`homeWords`), from the pack only.
//  - The parent area may show "played together N times this week": a count of starts, per child.
//

import Foundation

// MARK: - Players and the session flag

/// Whose turn it is in a two-player game.
nonisolated enum KidsPlayer: String, Codable, Hashable, Sendable {
    case child
    case grownUp
}

/// Learn-together is on for this child's current visit. Lives in memory only (never persisted).
nonisolated struct KidsTogetherSession: Hashable, Sendable {
    var profileId: UUID
    var day: String             // the day it was started, "yyyy-MM-dd"
}

// MARK: - Turn taking

/// The turn-taking state machine for one game step.
///
///     solo:      child ── record ──▶ kept            (passTurn does nothing)
///     together:  child ──passTurn──▶ grownUp ──passTurn──▶ child …
///                record on child's turn  → kept in `childEvidence`
///                record on grown-up's turn → dropped (returns false)
///
/// A game view books every answer with `record(_:)` and completes the step with `childEvidence`,
/// whether or not learn-together is on, so the solo path and the together path are the same code.
nonisolated struct KidsTurns: Hashable, Sendable {
    /// True when this game alternates turns (learn-together is on and the game supports turns).
    let isTwoPlayer: Bool
    private(set) var player: KidsPlayer = .child
    /// Turns passed so far (0 on the first turn).
    private(set) var turnsTaken = 0
    /// The child's answers only. The only evidence a step may complete with.
    private(set) var childEvidence: [KidsEvidence] = []

    // Memory match bookkeeping (child's attempts only).
    private var childMatchedWords: [String] = []
    private var childMissedWords: Set<String> = []

    init(isTwoPlayer: Bool) { self.isTwoPlayer = isTwoPlayer }

    /// One player, the child (learn-together off).
    static let solo = KidsTurns(isTwoPlayer: false)

    /// Turns for a step: two-player only while learning together and only for games that take turns.
    static func forStep(_ kind: KidsActivityKind, together: Bool) -> KidsTurns {
        KidsTurns(isTwoPlayer: together && KidsTuning.twoPlayerActivities.contains(kind))
    }

    var isChildTurn: Bool { player == .child }

    /// The scripted fox line that announces whose turn it is ("turn.child" / "turn.grownUp").
    static func lineId(for player: KidsPlayer) -> String { "turn.\(player.rawValue)" }
    var lineId: String { Self.lineId(for: player) }

    /// Books an answer for whoever's turn it is. Only the child's answers are kept; on the
    /// grown-up's turn nothing is kept and this returns false.
    @discardableResult
    mutating func record(_ evidence: KidsEvidence) -> Bool {
        guard player == .child else { return false }
        childEvidence.append(evidence)
        return true
    }

    @discardableResult
    mutating func record(_ evidence: [KidsEvidence]) -> Bool {
        guard player == .child else { return false }
        childEvidence.append(contentsOf: evidence)
        return true
    }

    /// Hands the turn over. Solo games stay on the child.
    @discardableResult
    mutating func passTurn() -> KidsPlayer {
        guard isTwoPlayer else { return player }
        turnsTaken += 1
        player = (player == .child) ? .grownUp : .child
        return player
    }
}

// MARK: - Memory match in turns

nonisolated extension MemoryMatchGame {
    /// The words of the two cards that just failed to match (empty otherwise).
    var mismatchedWordIds: [String] {
        mismatched.compactMap { id in cards.first { $0.id == id }?.wordId }
    }
}

nonisolated extension KidsTurns {
    /// One memory-match attempt finished (two cards turned). Books the child's match or miss, then
    /// passes the turn. Every attempt passes the turn, match or not, so nobody waits long.
    /// `.flipped` and `.ignored` are not attempts and change nothing.
    mutating func memoryAttempt(_ result: MemoryFlipResult, game: MemoryMatchGame) {
        switch result {
        case .matched(let wordId):
            if player == .child, !childMatchedWords.contains(wordId) { childMatchedWords.append(wordId) }
        case .mismatch:
            if player == .child { childMissedWords.formUnion(game.mismatchedWordIds) }
        case .flipped, .ignored:
            return
        }
        passTurn()
    }

    /// The step's evidence. Solo: the game's own evidence. Together: recognition for the words the
    /// CHILD matched, correct only when the child matched it without missing it first. Pairs the
    /// grown-up found, and the grown-up's misses, leave no trace.
    func memoryEvidence(game: MemoryMatchGame, day: String) -> [KidsEvidence] {
        guard isTwoPlayer else { return game.evidence(day: day) }
        return childMatchedWords.map {
            KidsGames.evidence(wordId: $0, activity: .memoryMatch, correct: !childMissedWords.contains($0), day: day)
        }
    }
}

// MARK: - Hints for the grown-up, home words, the weekly count

/// One line of the grown-up's hint strip: the pack's own text, meaning and audio.
nonisolated struct KidsGrownUpHint: Hashable, Identifiable, Sendable {
    var id: String              // the word or sentence id
    var target: String          // as written in the pack ("le chat")
    var english: String         // its meaning from the pack
    var picture: String?        // the word's picture, so the grown-up can match it to the screen
    var audio: String?          // the pack's audio file (nil → the on-device voice says `target`)
}

nonisolated enum KidsLearnTogether {
    /// The grown-up's hints for a step, in order: the step's sentence, its words, then the rhyme's
    /// key words. Ids the pack doesn't know are skipped; nothing is repeated.
    static func hints(for step: AdventureStep, pack: KidsContentPack) -> [KidsGrownUpHint] {
        var out: [KidsGrownUpHint] = []
        var seen = Set<String>()
        if let sid = step.sentenceId, let s = pack.sentence(id: sid), seen.insert(s.id).inserted {
            out.append(KidsGrownUpHint(id: s.id, target: s.target, english: s.english, picture: nil, audio: s.audio))
        }
        let rhymeWords = step.rhymeId.flatMap { pack.rhyme(id: $0) }?.keyWords ?? []
        for id in step.wordIds + rhymeWords {
            guard let w = pack.word(id: id), seen.insert(w.id).inserted else { continue }
            out.append(KidsGrownUpHint(id: w.id, target: w.target, english: w.english, picture: w.picture, audio: w.audio))
        }
        return out
    }

    /// "Use these at home today" (heritage families): up to `count` words from the day's adventure.
    /// Words the child answered correctly today come first (in adventure order), then the other
    /// words of the adventure. Pack words only.
    static func homeWords(adventure: Adventure, pack: KidsContentPack, evidence: [KidsEvidence],
                          count: Int = KidsTuning.homeWordsCount) -> [KidsWord] {
        guard count > 0 else { return [] }
        var seen = Set<String>()
        var ordered: [KidsWord] = []
        for step in adventure.steps {
            let rhymeWords = step.rhymeId.flatMap { pack.rhyme(id: $0) }?.keyWords ?? []
            for id in step.wordIds + rhymeWords {
                if let w = pack.word(id: id), seen.insert(w.id).inserted { ordered.append(w) }
            }
        }
        let rightToday = Set(evidence.filter { $0.day == adventure.day && $0.correct }.map(\.wordId))
        let first = ordered.filter { rightToday.contains($0.id) }
        let rest = ordered.filter { !rightToday.contains($0.id) }
        return Array((first + rest).prefix(count))
    }

    /// Notes one learn-together start on `day` (kept: the newest `KidsTuning.togetherStartsKept`).
    static func noteStarted(_ starts: inout [String]?, day: String) {
        var list = starts ?? []
        list.append(day)
        if list.count > KidsTuning.togetherStartsKept {
            list.removeFirst(list.count - KidsTuning.togetherStartsKept)
        }
        starts = list
    }

    /// "Played together N times this week": starts on a day of the week containing `today`.
    static func timesThisWeek(_ starts: [String]?, today: Date, calendar: Calendar) -> Int {
        let week = Set(KidsDay.weekKeys(containing: today, calendar: calendar))
        return (starts ?? []).filter { week.contains($0) }.count
    }
}
