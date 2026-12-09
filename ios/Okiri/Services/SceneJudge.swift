//
//  SceneJudge.swift
//  Okiri
//
//  "Correct use in a Talk or Text scene" (owner decision D7): whether a
//  learner's free reply USES a concept's target form, so a scene can supply the
//  productive use the mastery rule asks of grammar (`MasteryRule`).
//
//  As decided: a pattern match on the target forms first, with an LLM check on
//  top.
//   • The PATTERN MATCH is pure and harness-tested. Its forms are derived from
//     the concept's existing authored items (no French is written here): each
//     item's blank (the exact form inside its example sentence), its accepted
//     alternatives, and its headword when the headword is a frame such as
//     "ne... pas" (matched as "ne" … "pas" with at most
//     `Tuning.sceneJudgeMaxFrameGapWords` words between). Words compare with
//     the shadowing scorer's folding (accents, case, punctuation, apostrophes),
//     since a spoken reply arrives through a transcript. A one-word form shorter
//     than `Tuning.sceneJudgeMinSingleWordLetters` letters never counts alone.
//   • The LLM CHECK (`SceneUseChecker`) only ever sees a reply the pattern
//     already matched, and confirms or rejects the use. The live checker goes
//     through the same chat-model path as Converse (`TalkModelClient`); the
//     offline stub answers `.unavailable`, and then the pattern match stands.
//
//  A credited use books a productive use at `Tuning.sceneUseEvidenceWeight`; a
//  use the check rejects is a tested miss; a reply that never tried the form
//  books nothing (`AppStore.recordSceneJudgement`).
//

import Foundation

// MARK: - Targets

/// One target form: its segments in order (one segment for a plain form, two or
/// more for a frame such as "ne... pas"), each as the scorer's folded words.
nonisolated struct SceneTargetForm: Hashable, Sendable {
    /// The form as the content prints it (shown, and handed to the LLM check).
    let display: String
    let segments: [[String]]

    var wordCount: Int { segments.reduce(0) { $0 + $1.count } }
}

/// What a scene asks the learner to use: one concept and its target forms.
nonisolated struct SceneTarget: Hashable, Sendable {
    let conceptId: String
    let conceptName: String
    let forms: [SceneTargetForm]
}

/// The pattern match's verdict on one reply.
nonisolated enum ScenePatternMatch: Hashable, Sendable {
    /// The reply contains this target form.
    case used(form: String)
    /// The reply never tried any target form.
    case notUsed
}

/// The LLM check's answer on a reply the pattern matched.
nonisolated enum SceneCheckVerdict: Hashable, Sendable {
    case confirmed
    case rejected
    /// No answer (no key, offline, timed out, unreadable): the pattern match stands.
    case unavailable
}

/// The judge's final word on a reply.
nonisolated enum SceneJudgement: Hashable, Sendable {
    /// The reply uses the target form correctly: a productive use.
    case correctUse(form: String, confirmedByModel: Bool)
    /// The reply tried the form but the check rejected the use: a miss.
    case misuse(form: String)
    /// The reply did not try the form: no evidence either way.
    case notUsed
}

nonisolated enum SceneTargets {
    /// The target forms derivable from a concept's authored items, longest first,
    /// without duplicates. Probes, untestable rule labels and learner-saved cards
    /// contribute nothing: only the content's own items.
    static func forms(from items: [GapItem]) -> [SceneTargetForm] {
        var out: [SceneTargetForm] = []
        var seen = Set<[[String]]>()
        func add(_ text: String) {
            guard let form = form(text), seen.insert(form.segments).inserted else { return }
            out.append(form)
        }
        for item in items where item.sourceType == .foundation && !item.isProbe && item.isTestable {
            add(AnswerGrader.blankForm(for: item))
            for alt in item.acceptedAnswers ?? [] { add(alt) }
            if isFrame(item.frenchWord) { add(item.frenchWord) }
        }
        return out.sorted { a, b in
            a.wordCount != b.wordCount ? a.wordCount > b.wordCount : a.display < b.display
        }
    }

    /// A target built from a concept and its authored items; nil when no usable form remains.
    static func target(conceptId: String, conceptName: String, items: [GapItem]) -> SceneTarget? {
        let forms = forms(from: items.filter { $0.conceptId == conceptId })
        return forms.isEmpty ? nil : SceneTarget(conceptId: conceptId, conceptName: conceptName, forms: forms)
    }

    /// One form from authored text: split at an ellipsis into segments of folded
    /// words. Nil for an empty form, an empty segment, or a lone short word.
    static func form(_ text: String) -> SceneTargetForm? {
        let display = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !display.isEmpty else { return nil }
        let segments = display
            .replacingOccurrences(of: framePattern, with: "\u{1F}", options: .regularExpression)
            .split(separator: "\u{1F}", omittingEmptySubsequences: false)
            .map { ShadowingScorer.parts(of: String($0)) }
        guard !segments.isEmpty, segments.allSatisfy({ !$0.isEmpty }) else { return nil }
        let form = SceneTargetForm(display: display, segments: segments)
        if form.wordCount == 1, let only = segments.first?.first,
           only.count < max(1, Tuning.sceneJudgeMinSingleWordLetters) {
            return nil
        }
        return form
    }

    /// Whether a headword is a frame ("ne... pas"): dictionary notation for a form
    /// that wraps around a word.
    static func isFrame(_ text: String) -> Bool {
        text.range(of: framePattern, options: .regularExpression) != nil
    }

    /// An ellipsis (".." or more, or "…") with the spaces around it.
    private static let framePattern = #"\s*(?:\.{2,}|…)\s*"#
}

// MARK: - The pattern match (pure)

nonisolated enum SceneJudge {
    /// Whether `reply` uses one of the target's forms; the longest form found wins.
    /// A reply shorter than `Tuning.sceneJudgeMinReplyWords` words is never judged.
    static func match(reply: String, target: SceneTarget) -> ScenePatternMatch {
        let words = ShadowingScorer.parts(of: reply)
        guard words.count >= max(1, Tuning.sceneJudgeMinReplyWords) else { return .notUsed }
        for form in target.forms where occurs(form, in: words) {
            return .used(form: form.display)
        }
        return .notUsed
    }

    /// Whether a form occurs in a reply's folded words: each segment contiguous, in
    /// order, with at most `Tuning.sceneJudgeMaxFrameGapWords` words between two
    /// segments of a frame.
    static func occurs(_ form: SceneTargetForm, in words: [String]) -> Bool {
        guard let first = form.segments.first else { return false }
        for start in starts(of: first, in: words, from: 0, through: words.count) {
            if follows(Array(form.segments.dropFirst()), in: words, after: start + first.count) { return true }
        }
        return false
    }

    private static func follows(_ rest: [[String]], in words: [String], after end: Int) -> Bool {
        guard let next = rest.first else { return true }
        let latest = end + max(0, Tuning.sceneJudgeMaxFrameGapWords)
        for start in starts(of: next, in: words, from: end, through: latest) {
            if follows(Array(rest.dropFirst()), in: words, after: start + next.count) { return true }
        }
        return false
    }

    /// Positions in `from...through` where `run` starts in `words`.
    private static func starts(of run: [String], in words: [String], from: Int, through: Int) -> [Int] {
        guard !run.isEmpty, run.count <= words.count else { return [] }
        let last = min(through, words.count - run.count)
        guard from <= last else { return [] }
        return (from...last).filter { Array(words[$0..<($0 + run.count)]) == run }
    }
}

// MARK: - The LLM check (optional, on top)

/// Confirms (or rejects) a use the pattern match found. Never called on a reply
/// the pattern did not match.
nonisolated protocol SceneUseChecker: Sendable {
    func check(reply: String, conceptName: String, form: String, level: CEFRLevel) async -> SceneCheckVerdict
}

/// The stub: no model, so every check is unavailable and the pattern match stands.
nonisolated struct OfflineSceneUseChecker: SceneUseChecker {
    init() {}
    func check(reply: String, conceptName: String, form: String, level: CEFRLevel) async -> SceneCheckVerdict {
        .unavailable
    }
}

/// The live check, through Converse's chat-model path (`TalkModelClient`). Any
/// failure or unreadable answer is `.unavailable`, never a rejection.
nonisolated struct LiveSceneUseChecker: SceneUseChecker {
    init() {}

    func check(reply: String, conceptName: String, form: String, level: CEFRLevel) async -> SceneCheckVerdict {
        let system = """
        You check one sentence written or said by a learner of French (CEFR \(level.rawValue)) in a role-play.
        The skill being practised is "\(conceptName)". The learner's reply contains the form "\(form)".
        Decide whether the reply uses that form correctly for this skill (spelling slips from speech recognition do not count against it).
        Reply ONLY with minified JSON: {"correct":true} or {"correct":false}
        """
        let result = await TalkModelClient.complete(messages: [["role": "system", "content": system],
                                                               ["role": "user", "content": reply]],
                                                    temperature: Tuning.sceneJudgeCheckTemperature,
                                                    timeout: Tuning.sceneJudgeCheckTimeout)
        guard case .success(let raw) = result else { return .unavailable }
        return Self.parse(raw)
    }

    /// The verdict in a model answer; `.unavailable` when it cannot be read.
    static func parse(_ raw: String) -> SceneCheckVerdict {
        struct Answer: Decodable { let correct: Bool }
        guard let data = ModelJSON.objectData(in: raw),
              let answer = try? JSONDecoder().decode(Answer.self, from: data) else { return .unavailable }
        return answer.correct ? .confirmed : .rejected
    }
}

// MARK: - The judge

nonisolated enum SceneJudgeService {
    /// Pattern match first; the checker is asked only about a matched reply.
    static func judge(reply: String, target: SceneTarget, level: CEFRLevel,
                      checker: any SceneUseChecker) async -> SceneJudgement {
        guard case .used(let form) = SceneJudge.match(reply: reply, target: target) else { return .notUsed }
        switch await checker.check(reply: reply, conceptName: target.conceptName, form: form, level: level) {
        case .confirmed: return .correctUse(form: form, confirmedByModel: true)
        case .unavailable: return .correctUse(form: form, confirmedByModel: false)
        case .rejected: return .misuse(form: form)
        }
    }
}

// MARK: - Store

extension AppStore {
    /// The scene target for a concept, from its authored items in the content
    /// (whether or not they are seeded yet); nil when the concept has none usable.
    func sceneTarget(for conceptId: String, now: Date = Date()) -> SceneTarget? {
        guard let concept = concept(conceptId) else { return nil }
        let authored = foundationContent(now).filter { $0.conceptId == conceptId }
        let seeded = gaps(forConcept: conceptId).filter { $0.sourceType == .foundation }
        return SceneTargets.target(conceptId: conceptId, conceptName: concept.name, items: authored + seeded)
    }

    /// Book the judge's word on a scene reply (D7): a correct use is a productive use
    /// at `Tuning.sceneUseEvidenceWeight`; a rejected use is a tested miss at the same
    /// weight; a reply that never tried the form books nothing but the day.
    func recordSceneJudgement(_ judgement: SceneJudgement, conceptId: String, now: Date = Date()) {
        switch judgement {
        case .correctUse:
            recordProductiveUse(conceptId: conceptId, correct: true, weight: Tuning.sceneUseEvidenceWeight, now: now)
        case .misuse:
            recordProductiveUse(conceptId: conceptId, correct: false, weight: Tuning.sceneUseEvidenceWeight, now: now)
        case .notUsed:
            recordLearningActivity(now: now)
        }
    }

    /// Judge a scene reply against a concept and book the result. Nil when the
    /// concept has no target forms.
    @discardableResult
    func judgeSceneReply(_ reply: String, conceptId: String, checker: any SceneUseChecker = LiveSceneUseChecker(),
                         now: Date = Date()) async -> SceneJudgement? {
        guard let target = sceneTarget(for: conceptId, now: now) else { return nil }
        let activation = learnerActivation
        let judgement = await SceneJudgeService.judge(reply: reply, target: target, level: certifiedLevel, checker: checker)
        guard !Task.isCancelled, isCurrentActivation(activation) else { return nil }
        recordSceneJudgement(judgement, conceptId: conceptId, now: now)
        return judgement
    }
}
