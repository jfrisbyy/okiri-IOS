//
//  SpeakEvidence.swift
//  FluentFrenchIOS
//
//  SE-6: from a guarded analysis to engine evidence (docs/speaking-engine-design.md
//  §2.5–2.6). The speaking engine books evidence EXACTLY as a Talk or Text scene
//  does: the same door (`AppStore.recordProductiveUse`), the same weight
//  (`Tuning.speakEvidenceWeight` is defined as `sceneUseEvidenceWeight`) and the
//  same pattern-first rule (D7), plus the recogniser guards (SE-5):
//
//   • credit: a `SceneJudge` pattern match on authored target forms, its words
//     passing G2–G4, G8 and G11; the model confirms or rejects it, and with no
//     answer the pattern match stands. At most one per concept per session.
//   • miss: a guarded, counted issue on a concept, or a rejected match. At most one
//     per concept per session. A miss on a proven-mastered concept needs a second
//     occasion (another session or scene within 14 days, or the same error at two
//     sentences); until then it is a pending lapse, booked together with the one
//     that corroborates it.
//   • never evidence: switches into the learner's own language, unnatural phrasing,
//     an LLM's "went well" without a pattern match, spelling, anything in a session
//     under the floor, anything when the analysis failed (except pattern credits).
//
//  Switches are flexible targets (pass 3, 8 December 2026): a missing WORD becomes a
//  word target, a missing PHRASE a phrase target, missing GRAMMAR a concept signal
//  (the concept is needed; it is not an error).
//
//  Idempotent by session id: re-analysis after "Keep talking" books only the
//  difference. The ledger is kept per target language. Pure, plus the store glue.
//

import Foundation

// MARK: - Pattern matches on a transcript

nonisolated enum SpeakMatchFinder {
    /// Every concept whose authored target form occurs in a sentence: one match per
    /// concept per sentence, with the word range of the form (for the guards).
    static func matches(in session: SpeakSession, targets: [SceneTarget]) -> [SpeakMatch] {
        var out: [SpeakMatch] = []
        for (sentenceIndex, sentence) in session.sentences.enumerated() {
            let words = session.words(in: sentence)
            var parts: [String] = []
            var owner: [Int] = []
            for word in words {
                for part in ShadowingScorer.parts(of: word.text) {
                    parts.append(part)
                    owner.append(word.index)
                }
            }
            let text = words.map(\.text).joined(separator: " ")
            for target in targets {
                guard case .used(let display) = SceneJudge.match(reply: text, target: target),
                      let form = target.forms.first(where: { $0.display == display }),
                      let (a, b) = locate(form, in: parts) else { continue }
                out.append(SpeakMatch(m: "m\(out.count + 1)", sentence: sentenceIndex, conceptId: target.conceptId,
                                      form: display, range: SpeakWordRange(owner[a], owner[b])))
            }
        }
        return out
    }

    /// The first and last part index of a form in a sentence's folded parts (the same
    /// contiguity and frame-gap rule as `SceneJudge.occurs`).
    static func locate(_ form: SceneTargetForm, in parts: [String]) -> (Int, Int)? {
        guard let first = form.segments.first else { return nil }
        for start in starts(of: first, in: parts, from: 0, through: parts.count) {
            if let end = rest(Array(form.segments.dropFirst()), in: parts, after: start + first.count) {
                return (start, end)
            }
        }
        return nil
    }

    private static func rest(_ segments: [[String]], in parts: [String], after end: Int) -> Int? {
        guard let next = segments.first else { return end - 1 }
        let latest = end + max(0, Tuning.sceneJudgeMaxFrameGapWords)
        for start in starts(of: next, in: parts, from: end, through: latest) {
            if let last = rest(Array(segments.dropFirst()), in: parts, after: start + next.count) { return last }
        }
        return nil
    }

    private static func starts(of run: [String], in parts: [String], from: Int, through: Int) -> [Int] {
        guard !run.isEmpty, run.count <= parts.count else { return [] }
        let last = min(through, parts.count - run.count)
        guard from <= last else { return [] }
        return (from...last).filter { Array(parts[$0..<($0 + run.count)]) == run }
    }
}

// MARK: - The ledger (per target language, on the device)

/// A word or phrase the learner reached for in their own language.
nonisolated struct SpeakTargetEntry: Codable, Hashable, Sendable {
    /// Folded text, the dedupe key.
    let key: String
    var text: String
    var lemmaIds: [Int]
    var timesNeeded: Int
    /// Times the learner explicitly asked ("how do I say…").
    var timesAsked: Int
    var firstNeededAt: Date
    var lastNeededAt: Date
}

/// A grammar concept the learner reached for (a signal for the planner, never an error).
nonisolated struct SpeakConceptNeed: Codable, Hashable, Sendable {
    let conceptId: String
    var timesNeeded: Int
    var lastNeededAt: Date
}

nonisolated struct SpeakMissRecord: Codable, Hashable, Sendable {
    let conceptId: String
    let sessionId: String
    let at: Date
}

nonisolated struct SpeakEvidenceLedger: Codable, Hashable, Sendable {
    /// Session id → what was booked for it ("c:<concept>", "m:<concept>", "w:<key>", "p:<key>", "g:<concept>").
    var booked: [String: [String]] = [:]
    /// Session ids, oldest first (pruned to `Tuning.speakLedgerSessionsKept`).
    var bookedOrder: [String] = []
    /// Guarded misses in the corroboration window (booked or pending).
    var misses: [SpeakMissRecord] = []
    /// Misses on proven-mastered concepts waiting for a second occasion.
    var pendingLapses: [SpeakMissRecord] = []
    var wordTargets: [SpeakTargetEntry] = []
    var phraseTargets: [SpeakTargetEntry] = []
    var conceptNeeds: [SpeakConceptNeed] = []

    init() {}

    /// Drop what has left the corroboration window and sessions beyond the cap.
    mutating func prune(now: Date) {
        let window = Tuning.speakLapseCorroborationDays * 86_400
        misses.removeAll { now.timeIntervalSince($0.at) > window }
        pendingLapses.removeAll { now.timeIntervalSince($0.at) > window }
        let keep = max(1, Tuning.speakLedgerSessionsKept)
        if bookedOrder.count > keep {
            for id in bookedOrder.prefix(bookedOrder.count - keep) { booked[id] = nil }
            bookedOrder.removeFirst(bookedOrder.count - keep)
        }
    }
}

// MARK: - The plan

/// One switch to book as a target (from the analysis, or a bridge when there is none).
nonisolated private struct SpeakSwitchItem {
    let kind: SpeakSwitchKind
    let text: String?
    let conceptId: String?
    let lemmaIds: [Int]
    let asked: Bool
}

nonisolated struct SpeakEvidenceDecision: Hashable, Sendable {
    nonisolated enum Reason: String, Hashable, Sendable {
        /// A pattern match the model confirmed.
        case creditConfirmed
        /// A pattern match the model did not answer (or the analysis failed): it stands.
        case creditPattern
        /// A guarded miss (or a rejected match).
        case miss
        /// A pending lapse from an earlier session, booked now that it is corroborated.
        case corroboratedLapse
    }
    let conceptId: String
    let correct: Bool
    let weight: Double
    let reason: Reason
}

nonisolated struct SpeakEvidencePlan: Hashable, Sendable {
    let decisions: [SpeakEvidenceDecision]
    let ledger: SpeakEvidenceLedger
    let guarded: [GuardedIssue]
    let quality: SpeakSessionQuality
    /// Too short for a recap: nothing analysed or booked.
    let tooShort: Bool
    /// The session counts for the day (`recordLearningActivity`).
    let countsActivity: Bool
}

nonisolated enum SpeakEvidencePlanner {
    /// Seconds of speech in a session: the recording's length when known, else the words' time.
    static func spokenSeconds(_ session: SpeakSession) -> Double {
        if let audio = session.audioSeconds { return audio }
        guard let first = session.words.first, let last = session.words.last else { return 0 }
        return max(0, last.end - first.start)
    }

    static func isTooShort(_ session: SpeakSession) -> Bool {
        let tooFewWords = session.finalTargetWords.count < Tuning.speakMinTargetWordsForRecap
        if session.mode == .writing { return tooFewWords }
        return tooFewWords || spokenSeconds(session) < Tuning.speakMinSecondsForRecap
    }

    static func plan(session: SpeakSession, analysis: SpeakAnalysis?, matches: [SpeakMatch],
                     context: SpeechGuardContext, ledger input: SpeakEvidenceLedger, now: Date) -> SpeakEvidencePlan {
        var ledger = input
        ledger.prune(now: now)
        let quality = SpeechEvidenceGuard.quality(of: session)
        let tooShort = isTooShort(session)
        guard !tooShort else {
            return SpeakEvidencePlan(decisions: [], ledger: ledger, guarded: [], quality: quality,
                                     tooShort: true, countsActivity: false)
        }
        let already = Set(ledger.booked[session.id] ?? [])
        var newKeys: [String] = []
        let weight = Tuning.speakEvidenceWeight
        let guarded = analysis.map { SpeechEvidenceGuard.guardIssues($0.issues, context) } ?? []

        // Credits and rejected matches (pattern first, D7).
        var credits: [String: SpeakEvidenceDecision.Reason] = [:]
        var creditOrder: [String] = []
        var missSentences: [String: Set<Int>] = [:]
        var missOrder: [String] = []
        func noteMiss(_ conceptId: String, sentence: Int) {
            if missSentences[conceptId] == nil { missOrder.append(conceptId) }
            missSentences[conceptId, default: []].insert(sentence)
        }
        for match in matches where SpeechEvidenceGuard.matchCounts(match, context, quality: quality) {
            switch analysis?.uses.first(where: { $0.m == match.m })?.verdict {
            case .incorrect?:
                noteMiss(match.conceptId, sentence: match.sentence)
            case .correct?:
                if credits[match.conceptId] != .creditConfirmed {
                    if credits[match.conceptId] == nil { creditOrder.append(match.conceptId) }
                    credits[match.conceptId] = .creditConfirmed
                }
            case nil:
                if credits[match.conceptId] == nil {
                    creditOrder.append(match.conceptId)
                    credits[match.conceptId] = .creditPattern
                }
            }
        }
        for item in guarded where item.counts {
            guard let conceptId = item.issue.conceptId else { continue }
            let sentence = session.sentences.firstIndex { $0.contains(item.issue.range.first) } ?? -1
            noteMiss(conceptId, sentence: sentence)
        }

        var decisions: [SpeakEvidenceDecision] = []
        for conceptId in creditOrder where Tuning.speakMaxCreditsPerConceptPerSession > 0 {
            let key = "c:\(conceptId)"
            guard !already.contains(key), let reason = credits[conceptId] else { continue }
            decisions.append(SpeakEvidenceDecision(conceptId: conceptId, correct: true, weight: weight, reason: reason))
            newKeys.append(key)
        }

        let window = Tuning.speakLapseCorroborationDays * 86_400
        for conceptId in missOrder where Tuning.speakMaxMissesPerConceptPerSession > 0 {
            let key = "m:\(conceptId)"
            if !ledger.misses.contains(where: { $0.conceptId == conceptId && $0.sessionId == session.id }) {
                ledger.misses.append(SpeakMissRecord(conceptId: conceptId, sessionId: session.id, at: now))
            }
            guard !already.contains(key) else { continue }
            let mastered = context.concepts[conceptId]?.provenMastered ?? false
            if mastered {
                let repeatedHere = (missSentences[conceptId]?.count ?? 0) >= 2
                let elsewhere = ledger.misses.contains {
                    $0.conceptId == conceptId && $0.sessionId != session.id && now.timeIntervalSince($0.at) <= window
                }
                guard repeatedHere || elsewhere else {
                    if !ledger.pendingLapses.contains(where: { $0.conceptId == conceptId && $0.sessionId == session.id }) {
                        ledger.pendingLapses.append(SpeakMissRecord(conceptId: conceptId, sessionId: session.id, at: now))
                    }
                    continue
                }
                decisions.append(SpeakEvidenceDecision(conceptId: conceptId, correct: false, weight: weight, reason: .miss))
                if ledger.pendingLapses.contains(where: { $0.conceptId == conceptId && $0.sessionId != session.id }) {
                    decisions.append(SpeakEvidenceDecision(conceptId: conceptId, correct: false, weight: weight,
                                                           reason: .corroboratedLapse))
                }
                ledger.pendingLapses.removeAll { $0.conceptId == conceptId }
            } else {
                decisions.append(SpeakEvidenceDecision(conceptId: conceptId, correct: false, weight: weight, reason: .miss))
            }
            newKeys.append(key)
        }

        // Switches into the learner's own language → word, phrase and concept targets.
        newKeys += bookTargets(session: session, analysis: analysis, already: already, ledger: &ledger, now: now)

        if !newKeys.isEmpty {
            if ledger.booked[session.id] == nil { ledger.bookedOrder.append(session.id) }
            ledger.booked[session.id, default: []] += newKeys
            ledger.prune(now: now)
        }
        return SpeakEvidencePlan(decisions: decisions, ledger: ledger, guarded: guarded, quality: quality,
                                 tooShort: false, countsActivity: true)
    }

    /// Books each switch once per session. With no analysis, the bridges shown live
    /// stand in (a one-word fragment is a word target, a longer one a phrase).
    static func bookTargets(session: SpeakSession, analysis: SpeakAnalysis?, already: Set<String>,
                            ledger: inout SpeakEvidenceLedger, now: Date) -> [String] {
        var keys: [String] = []
        var items: [SpeakSwitchItem] = []
        if let analysis {
            for item in analysis.switches where SpeechEvidenceGuard.isFinal(item.range, in: session) {
                let bridge = session.bridges.first { $0.range?.overlaps(item.range) ?? false }
                items.append(SpeakSwitchItem(kind: item.kind, text: item.target ?? bridge?.fragment, conceptId: item.conceptId,
                                  lemmaIds: item.lex?.lemmaIds ?? bridge?.lemmaIds ?? [], asked: item.asked))
            }
        } else {
            for bridge in session.bridges {
                let kind: SpeakSwitchKind = ShadowingScorer.parts(of: bridge.fragment).count > 1 ? .phrase : .word
                items.append(SpeakSwitchItem(kind: kind, text: bridge.fragment, conceptId: nil, lemmaIds: bridge.lemmaIds, asked: false))
            }
        }
        for item in items {
            switch item.kind {
            case .grammar:
                guard let conceptId = item.conceptId else { continue }
                let key = "g:\(conceptId)"
                guard !already.contains(key), !keys.contains(key) else { continue }
                keys.append(key)
                if let i = ledger.conceptNeeds.firstIndex(where: { $0.conceptId == conceptId }) {
                    ledger.conceptNeeds[i].timesNeeded += 1
                    ledger.conceptNeeds[i].lastNeededAt = now
                } else {
                    ledger.conceptNeeds.append(SpeakConceptNeed(conceptId: conceptId, timesNeeded: 1, lastNeededAt: now))
                }
                trim(&ledger.conceptNeeds, max: Tuning.speakConceptNeedMax) { $0.lastNeededAt }
            case .word, .phrase:
                guard let text = item.text?.trimmingCharacters(in: .whitespacesAndNewlines), !text.isEmpty else { continue }
                let folded = ShadowingScorer.parts(of: text).joined(separator: " ")
                guard !folded.isEmpty else { continue }
                let isWord = item.kind == .word
                let key = (isWord ? "w:" : "p:") + folded
                guard !already.contains(key), !keys.contains(key) else { continue }
                keys.append(key)
                if isWord {
                    upsert(&ledger.wordTargets, key: folded, text: text, lemmaIds: item.lemmaIds, asked: item.asked, now: now)
                    trim(&ledger.wordTargets, max: Tuning.speakWordTargetMax) { $0.lastNeededAt }
                } else {
                    upsert(&ledger.phraseTargets, key: folded, text: text, lemmaIds: item.lemmaIds, asked: item.asked, now: now)
                    trim(&ledger.phraseTargets, max: Tuning.speakPhraseTargetMax) { $0.lastNeededAt }
                }
            }
        }
        return keys
    }

    private static func upsert(_ list: inout [SpeakTargetEntry], key: String, text: String, lemmaIds: [Int], asked: Bool, now: Date) {
        if let i = list.firstIndex(where: { $0.key == key }) {
            list[i].timesNeeded += 1
            if asked { list[i].timesAsked += 1 }
            list[i].lastNeededAt = now
            for id in lemmaIds where !list[i].lemmaIds.contains(id) { list[i].lemmaIds.append(id) }
        } else {
            list.append(SpeakTargetEntry(key: key, text: text, lemmaIds: lemmaIds, timesNeeded: 1, timesAsked: asked ? 1 : 0,
                                         firstNeededAt: now, lastNeededAt: now))
        }
    }

    /// Keep the `max` most recently needed, oldest out.
    private static func trim<T>(_ list: inout [T], max: Int, by date: (T) -> Date) {
        guard list.count > max else { return }
        let sorted = list.enumerated().sorted { date($0.element) > date($1.element) || (date($0.element) == date($1.element) && $0.offset > $1.offset) }
        let keep = Set(sorted.prefix(Swift.max(0, max)).map(\.offset))
        list = list.enumerated().filter { keep.contains($0.offset) }.map(\.element)
    }
}

// MARK: - Store

extension AppStore {
    /// What the guards need about every concept: level, category, proven mastery, teachable.
    func speakConceptInfo(now: Date = Date()) -> [String: SpeakConceptInfo] {
        let teachable = teachableConceptIds(now: now)
        var out: [String: SpeakConceptInfo] = [:]
        for concept in concepts {
            out[concept.id] = SpeakConceptInfo(id: concept.id, level: concept.cefrLevel, category: concept.category,
                                               provenMastered: concept.isProvenMastered, teachable: teachable.contains(concept.id))
        }
        return out
    }

    /// The pattern matches of a session against every in-band concept with authored
    /// target forms (the matches the analysis is asked to confirm, §2.2).
    func speakMatches(for session: SpeakSession, now: Date = Date()) -> [SpeakMatch] {
        let learnerRank = CEFRLevel.allCases.firstIndex(of: session.level) ?? 0
        let targets = concepts.compactMap { concept -> SceneTarget? in
            guard concept.category != .pronunciation,
                  let rank = CEFRLevel.allCases.firstIndex(of: concept.cefrLevel),
                  rank <= learnerRank + max(0, Tuning.speakEvidenceMaxBandAbove) else { return nil }
            return sceneTarget(for: concept.id, now: now)
        }
        return SpeakMatchFinder.matches(in: session, targets: targets)
    }

    /// Book a speaking session (journal, call or written entry) through the scene door:
    /// pattern-first credits and guarded misses at `Tuning.speakEvidenceWeight`, switches
    /// into word, phrase and concept targets, the day for the streak, idempotent by
    /// session id. Returns the plan it applied.
    @discardableResult
    func recordSpeakSession(_ session: SpeakSession, analysis: SpeakAnalysis?, matches: [SpeakMatch],
                            promptDeclaresRegister: Bool = false, now: Date = Date()) -> SpeakEvidencePlan {
        let key: any PhoneticKeying = TargetLanguageConfig.config(code: session.language).map { PhoneticKeys.key(for: $0) }
            ?? IdentityPhoneticKey()
        let context = SpeechGuardContext(session: session, key: key, learnerLevel: session.level,
                                         concepts: speakConceptInfo(now: now), promptDeclaresRegister: promptDeclaresRegister)
        let plan = SpeakEvidencePlanner.plan(session: session, analysis: analysis, matches: matches, context: context,
                                             ledger: speakEvidenceLedger(language: session.language), now: now)
        if plan.countsActivity { recordLearningActivity(now: now) }
        for decision in plan.decisions {
            recordProductiveUse(conceptId: decision.conceptId, correct: decision.correct, weight: decision.weight, now: now)
        }
        storeSpeakEvidenceLedger(plan.ledger, language: session.language)
        return plan
    }
}
