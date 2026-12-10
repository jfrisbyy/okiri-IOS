//
//  KidsGuidedTalk.swift
//  OkiriKids
//
//  Guided talk (docs/okiri-kids-spec.md §3.1): the fox asks a question, the child answers by tapping
//  one of 2–3 pictures, or by saying the word. Every line is scripted and bundled (the pack's fox
//  lines); the branching is fixed and seeded; no model runs anywhere near a child, and no free text
//  exists. What the child chose is never kept: only the usual word evidence (recognition when the
//  child taps the word the fox then says; recall when the child says it).
//
//  One talk is KidsTuning.guidedTalkTurns(band) questions. Each question offers the step's next word
//  plus distractors; after the child picks a picture, the fox names it in the target language, then
//  asks the child to tap it when it says it (the recognition check), or to say it (on-device speech,
//  when a parent allows it). The pick steers the next question's distractors towards the chosen
//  picture's category, so the chat follows the child a little: that is the whole "branching".
//

import Foundation

/// One question of the talk: a question line and the pictures offered.
nonisolated struct KidsTalkTurn: Hashable, Sendable {
    var questionLineId: String      // "talk.q.1"…, from KidsTuning.guidedTalkQuestionLines
    var options: [KidsWord]         // shuffled; `word` is one of them
    var word: KidsWord              // the step word this turn practises (the recognition target)

    /// The recognition check after the child's pick: the fox says `word`; a tap on it is correct.
    func evidence(tapped wordId: String, day: String) -> KidsEvidence {
        KidsGames.evidence(wordId: word.id, activity: .guidedTalk, correct: wordId == word.id, day: day)
    }

    /// The child said the word (lenient on-device match): recall evidence, correct only on `.match`.
    func evidence(spoken result: KidsSpeechMatch, day: String) -> KidsEvidence {
        KidsEvidence(wordId: word.id, kind: .recall, correct: result == .match, day: day, activity: .guidedTalk)
    }

    func answer(transcripts: [String]) -> KidsSpeechMatch {
        KidsSpeechMatcher.match(transcripts: transcripts, word: word)
    }
}

/// The whole talk, built up front so it is the same whenever the step is reopened.
nonisolated struct KidsGuidedTalkPlan: Hashable, Sendable {
    var turns: [KidsTalkTurn]
    var farewellLineId = "talk.bye"
}

nonisolated enum KidsGuidedTalk {
    /// The plan for a step: one turn per step word (at most `KidsTuning.guidedTalkTurns`), distractors
    /// from the band-fitting pool. `steer` (the category of what the child picked last) is applied
    /// turn by turn in `steered(_:after:)`; the plan itself is fixed so the fox never improvises.
    static func plan(step: AdventureStep, pack: KidsContentPack, band: KidsAgeBand, seed: UInt64) -> KidsGuidedTalkPlan {
        let words = KidsGames.words(of: step, in: pack).prefix(KidsTuning.guidedTalkTurns(band))
        let pool = pack.fitting(band).words
        var rng = SplitMix64(seed: seed)
        let n = KidsTuning.guidedTalkOptions(band)
        let lines = KidsTuning.guidedTalkQuestionLines
        var turns: [KidsTalkTurn] = []
        for (i, word) in words.enumerated() {
            let options = ([word] + KidsGames.distractors(for: word, pool: pool, count: n - 1, rng: &rng)).seededShuffle(&rng)
            turns.append(KidsTalkTurn(questionLineId: lines[i % lines.count], options: options, word: word))
        }
        return KidsGuidedTalkPlan(turns: turns)
    }

    /// The next turn with its distractors leaning towards `category` (the child's last pick), when the
    /// pool has such words. The practised word and the option count never change; the seed keeps it fixed.
    static func steered(_ turn: KidsTalkTurn, towards category: String?, pool: [KidsWord], seed: UInt64) -> KidsTalkTurn {
        guard let category, category != turn.word.category else { return turn }
        let n = turn.options.count
        var rng = SplitMix64(seed: seed)
        let same = pool.filter { $0.category == category && $0.id != turn.word.id && $0.picture != turn.word.picture }
            .seededShuffle(&rng)
        guard !same.isEmpty else { return turn }
        var options = [turn.word] + Array(same.prefix(n - 1))
        if options.count < n {
            options += KidsGames.distractors(for: turn.word, pool: pool.filter { w in !options.contains { $0.id == w.id } },
                                             count: n - options.count, rng: &rng)
        }
        var out = turn
        out.options = options.seededShuffle(&rng)
        return out
    }
}

/// The talk as it runs: which question, what was picked, what has been checked. Pure; the view drives it.
nonisolated struct KidsGuidedTalkState: Hashable, Sendable {
    enum Phase: Hashable, Sendable {
        case asking           // the question is up; the child taps any picture (never wrong)
        case naming           // the fox names the pick
        case checking         // "tap it when I say it" (or "say it"): the recognition / recall check
        case done
    }

    private(set) var plan: KidsGuidedTalkPlan
    private(set) var index = 0
    private(set) var phase: Phase
    private(set) var pickedId: String?
    private(set) var lastCategory: String?
    private(set) var checkAnswered = false
    private(set) var evidence: [KidsEvidence] = []

    init(plan: KidsGuidedTalkPlan) {
        self.plan = plan
        phase = plan.turns.isEmpty ? .done : .asking
    }

    var turn: KidsTalkTurn? { plan.turns.indices.contains(index) ? plan.turns[index] : nil }
    var isDone: Bool { phase == .done }
    var picked: KidsWord? { turn?.options.first { $0.id == pickedId } }

    /// The child answered the question. Any picture is a fine answer; nothing is recorded about it.
    mutating func pick(_ wordId: String) {
        guard phase == .asking, let turn, turn.options.contains(where: { $0.id == wordId }) else { return }
        pickedId = wordId
        lastCategory = turn.options.first { $0.id == wordId }?.category
        phase = .naming
    }

    mutating func startCheck() {
        guard phase == .naming else { return }
        phase = .checking
    }

    /// The check: the first tap is the evidence; a wrong tap wiggles and the fox says the word again.
    mutating func tapInCheck(_ wordId: String, day: String) -> Bool {
        guard phase == .checking, let turn else { return false }
        if !checkAnswered {
            checkAnswered = true
            evidence.append(turn.evidence(tapped: wordId, day: day))
        }
        return wordId == turn.word.id
    }

    /// The child said it. Only a match ends the check; the first miss is not written down (children
    /// are hard to recognise), the second is.
    mutating func heardInCheck(_ result: KidsSpeechMatch, misses: Int, day: String) -> Bool {
        guard phase == .checking, let turn else { return false }
        if result == .match {
            if !checkAnswered {
                checkAnswered = true
                evidence.append(turn.evidence(spoken: result, day: day))
            }
            return true
        }
        if misses >= 1, !checkAnswered {
            checkAnswered = true
            evidence.append(turn.evidence(spoken: result, day: day))
        }
        return false
    }

    /// On to the next question, steering it a little towards what the child picked.
    mutating func advance(pool: [KidsWord], seed: UInt64) {
        guard phase == .checking || phase == .naming else { return }
        index += 1
        pickedId = nil
        checkAnswered = false
        if index < plan.turns.count {
            plan.turns[index] = KidsGuidedTalk.steered(plan.turns[index], towards: lastCategory, pool: pool, seed: seed &+ UInt64(index))
            phase = .asking
        } else {
            phase = .done
        }
    }
}
