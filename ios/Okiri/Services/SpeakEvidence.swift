//
//  SpeakEvidence.swift
//  Okiri
//
//  SE-6: from a guarded analysis to engine evidence (docs/speaking-engine-design.md
//  §2.5–2.6). The speaking engine books evidence EXACTLY as a Talk or Text scene
//  does: the same mastery rule, the same weight
//  (`Tuning.speakEvidenceWeight` is defined as `sceneUseEvidenceWeight`) and the
//  same pattern-first rule (D7), plus the recogniser guards (SE-5):
//
//   • credit: a `SceneJudge` pattern match on authored target forms, its words
//     passing G2–G4, G8 and G11; the model confirms or rejects it, and with no
//     answer the pattern match stands. At most one per concept per session.
//   • miss: a guarded, counted issue on a concept, or a rejected match. At most one
//     per concept per session, booked at once at the speaking weight. (Wave 2, owner,
//     8 December 2026: the speaking-only "second miss within 14 days" corroboration
//     is gone. Mastery itself now has hysteresis — `Concept.holdsMastery` — so one
//     or two misses from any source never take it away, and a speaking miss simply
//     counts at its lower weight.)
//   • never evidence: switches into the learner's own language, unnatural phrasing,
//     an LLM's "went well" without a pattern match, spelling, anything in a session
//     under the floor, anything when the analysis failed (except pattern credits).
//
//  Switches are flexible targets (pass 3, 8 December 2026): a missing WORD becomes a
//  word target, a missing PHRASE a phrase target, missing GRAMMAR a concept signal
//  (the concept is needed; it is not an error).
//
//  Re-analysis after "Keep talking" books only the difference. Proof is booked
//  against the learner, scope and target captured when the session began.
//

import Foundation

nonisolated enum SpeakEvidenceLearner: Codable, Hashable, Sendable {
    case account(String)
    case guest(String)
}

nonisolated enum SpeakEvidenceScope: Codable, Hashable, Sendable {
    case personal
    case classroom(String)
}

/// Immutable teaching inventory that supplied the journal's target forms.
nonisolated struct SpeakEvidencePack: Codable, Hashable, Sendable {
    let languageCode: String
    let variety: String
    let revision: String

    // Revisions are opaque catalogue IDs. Swift normally considers canonically
    // equivalent spellings equal, while the source catalogue compares their bytes.
    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.languageCode == rhs.languageCode && lhs.variety.utf8.elementsEqual(rhs.variety.utf8)
            && lhs.revision.utf8.elementsEqual(rhs.revision.utf8)
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(languageCode)
        hasher.combine(Data(variety.utf8))
        hasher.combine(Data(revision.utf8))
    }
}

/// Local references only. Spoken words, cue contents and learner text stay in the private journal.
nonisolated struct SpeakEvidenceCardMatch: Codable, Hashable, Sendable {
    struct Locator: Codable, Hashable, Sendable {
        let cueID: String
        let revision: String
        let range: Range<Int>
    }
    let gapID: String
    let inventoryID: String
    let senseID: String
    let itemID: String
    let cues: [Locator]
    let conceptId: String
    let range: SpeakWordRange
}

/// Serializable alongside an offline request. This binding contains no transcript or audio.
nonisolated struct SpeakEvidenceOrigin: Codable, Hashable, Sendable {
    let learner: SpeakEvidenceLearner
    let scope: SpeakEvidenceScope
    let languageCode: String
    let eventId: String
    let pack: SpeakEvidencePack?
    let libraryMatches: [SpeakEvidenceCardMatch]?
    // Store as a number so local or queue date encoders cannot drop subsecond precision.
    private let originalTime: TimeInterval
    let dayKey: String
    let source: SpeakActivity

    var occurredAt: Date { Date(timeIntervalSinceReferenceDate: originalTime) }

    init(learner: SpeakEvidenceLearner, scope: SpeakEvidenceScope, languageCode: String,
         eventId: String, occurredAt: Date, dayKey: String, source: SpeakActivity, pack: SpeakEvidencePack? = nil,
         libraryMatches: [SpeakEvidenceCardMatch]? = nil) {
        self.learner = learner
        self.scope = scope
        self.languageCode = Self.normalized(languageCode)
        self.eventId = eventId
        self.pack = pack
        self.libraryMatches = libraryMatches
        self.originalTime = occurredAt.timeIntervalSinceReferenceDate
        self.dayKey = dayKey
        self.source = source
    }

    static func normalized(_ code: String) -> String {
        code.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    func identifiesSameEvent(as other: Self) -> Bool {
        learner == other.learner && scope == other.scope && languageCode == other.languageCode
            && pack == other.pack && eventId == other.eventId
    }

    /// The personal planner ledger is already partitioned by language.
    var plannerSessionId: String {
        let key: String
        switch learner {
        case .account(let id): key = "account:\(id.utf8.count):\(id)\(eventId)"
        case .guest(let id): key = "guest:\(id.utf8.count):\(id)\(eventId)"
        }
        guard let pack else { return key }
        let variety = Data(pack.variety.utf8).base64EncodedString()
        let revision = Data(pack.revision.utf8).base64EncodedString()
        return "pack:\(variety):\(revision):\(key)"
    }
}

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

nonisolated struct SpeakEvidenceLedger: Codable, Hashable, Sendable {
    /// Session id → what was booked for it ("c:<concept>", "m:<concept>", "w:<key>", "p:<key>", "g:<concept>").
    var booked: [String: [String]] = [:]
    /// Session ids, oldest first (pruned to `Tuning.speakLedgerSessionsKept`).
    var bookedOrder: [String] = []
    var wordTargets: [SpeakTargetEntry] = []
    var phraseTargets: [SpeakTargetEntry] = []
    var conceptNeeds: [SpeakConceptNeed] = []

    init() {}

    /// Drop sessions beyond the cap. (A ledger saved before wave 2 may still carry
    /// `misses` and `pendingLapses` from the dropped corroboration rule: decoding
    /// ignores them, and the next write leaves them out.)
    mutating func prune(now: Date) {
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

nonisolated struct SpeakEvidenceDecision: Codable, Hashable, Sendable {
    nonisolated enum Reason: String, Codable, Hashable, Sendable {
        /// A pattern match the model confirmed.
        case creditConfirmed
        /// A pattern match the model did not answer (or the analysis failed): it stands.
        case creditPattern
        /// A guarded miss (or a rejected match).
        case miss
    }
    let conceptId: String
    let correct: Bool
    let weight: Double
    let reason: Reason
    var creditedRanges: [SpeakWordRange]? = nil

    var bookingKey: String { (correct ? "c:" : "m:") + conceptId }
}

/// Saved with the mutated concept record before the planner ledger is marked processed.
nonisolated struct SpeakEvidenceReceipt: Codable, Equatable, Sendable {
    let origin: SpeakEvidenceOrigin
    var decisions: [SpeakEvidenceDecision]
    var blockedMatches: [SpeakMatchOutcome]? = nil

    var independentLibraryMatches: [SpeakEvidenceCardMatch] {
        (origin.libraryMatches ?? []).filter { link in
            decisions.contains { $0.correct && $0.conceptId == link.conceptId && $0.creditedRanges?.contains(link.range) == true }
        }
    }
}

nonisolated enum SpeakEvidenceBookingStatus: Hashable, Sendable {
    case noEvidence, booked, duplicate, held, rejected
}

nonisolated struct SpeakEvidencePlan: Hashable, Sendable {
    var decisions: [SpeakEvidenceDecision]
    let ledger: SpeakEvidenceLedger
    let guarded: [GuardedIssue]
    let quality: SpeakSessionQuality
    /// Too short for a recap: nothing analysed or booked.
    let tooShort: Bool
    /// The session counts for the day (`recordLearningActivity`).
    let countsActivity: Bool
    var matches: [SpeakMatchOutcome] = []
    var bookingStatus: SpeakEvidenceBookingStatus = .noEvidence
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
                     context: SpeechGuardContext, ledger input: SpeakEvidenceLedger,
                     plannerSessionId: String, blockedMatches: [SpeakMatchOutcome], now: Date) -> SpeakEvidencePlan {
        var ledger = input
        ledger.prune(now: now)
        let quality = SpeechEvidenceGuard.quality(of: session)
        let tooShort = isTooShort(session)
        guard !tooShort else {
            return SpeakEvidencePlan(decisions: [], ledger: ledger, guarded: [], quality: quality,
                                     tooShort: true, countsActivity: false)
        }
        // Recognize a marker from a build that used the unscoped session ID in this learner's ledger.
        let already = Set((ledger.booked[plannerSessionId] ?? []) + (ledger.booked[session.id] ?? []))
        var newKeys: [String] = []
        let weight = Tuning.speakEvidenceWeight
        let guarded: [GuardedIssue] = analysis.map { response in
            SpeechEvidenceGuard.guardIssues(response.issues, context).map { item in
                guard item.counts, let previous = blockedMatches.first(where: {
                    $0.conceptId == item.issue.conceptId && $0.range.overlaps(item.issue.range)
                }) else { return item }
                return GuardedIssue(issue: item.issue, shown: item.shown && !previous.assisted, counts: false,
                                    asBetterPhrasing: item.asBetterPhrasing, failed: previous.failed)
            }
        } ?? []
        let verdicts: [String: Set<SpeakUseVerdict>] = Dictionary(grouping: analysis?.uses ?? [], by: \.m)
            .mapValues { Set($0.map(\.verdict)) }
        let guardedMatches = matches.map { match in
            if let previous = blockedMatches.first(where: { $0.conceptId == match.conceptId && $0.range.overlaps(match.range) }) {
                return previous
            }
            return SpeechEvidenceGuard.guardMatch(match, context, quality: quality)
        }
        let rejectedMatches = zip(matches, guardedMatches).compactMap { match, outcome in
            outcome.counts && verdicts[match.m] == [.incorrect] ? match : nil
        }
        let countedIssues = guarded.filter(\.counts)
        let outcomes = zip(matches, guardedMatches).map { match, outcome in
            guard outcome.counts else { return outcome }
            let verdict = verdicts[match.m] ?? []
            let conflictingIssue = countedIssues.contains { $0.issue.conceptId == match.conceptId && $0.issue.range.overlaps(match.range) }
            let conflictingMatch = rejectedMatches.contains { $0.conceptId == match.conceptId && $0.range.overlaps(match.range) }
            if verdict.count > 1 || (verdict != [.incorrect] && (conflictingIssue || conflictingMatch)) {
                return SpeakMatchOutcome(conceptId: match.conceptId, range: match.range, failed: [.conflictingGrade])
            }
            return outcome
        }

        // Credits and rejected matches (pattern first, D7).
        var credits: [String: SpeakEvidenceDecision.Reason] = [:]
        var creditOrder: [String] = []
        var missOrder: [String] = []
        func noteMiss(_ conceptId: String) {
            if !missOrder.contains(conceptId) { missOrder.append(conceptId) }
        }
        for (match, outcome) in zip(matches, outcomes) where outcome.counts {
            switch verdicts[match.m]?.first {
            case .incorrect?:
                noteMiss(match.conceptId)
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
        for item in countedIssues {
            guard let conceptId = item.issue.conceptId else { continue }
            noteMiss(conceptId)
        }

        var decisions: [SpeakEvidenceDecision] = []
        for conceptId in creditOrder where Tuning.speakMaxCreditsPerConceptPerSession > 0 {
            let key = "c:\(conceptId)"
            guard !already.contains(key), let reason = credits[conceptId] else { continue }
            decisions.append(SpeakEvidenceDecision(conceptId: conceptId, correct: true, weight: weight, reason: reason))
            newKeys.append(key)
        }

        for conceptId in missOrder where Tuning.speakMaxMissesPerConceptPerSession > 0 {
            let key = "m:\(conceptId)"
            guard !already.contains(key) else { continue }
            decisions.append(SpeakEvidenceDecision(conceptId: conceptId, correct: false, weight: weight, reason: .miss))
            newKeys.append(key)
        }

        // Switches into the learner's own language → word, phrase and concept targets.
        newKeys += bookTargets(session: session, analysis: analysis, already: already, ledger: &ledger, now: now)

        if !newKeys.isEmpty {
            if ledger.booked[plannerSessionId] == nil { ledger.bookedOrder.append(plannerSessionId) }
            ledger.booked[plannerSessionId, default: []] += newKeys
            ledger.prune(now: now)
        }
        return SpeakEvidencePlan(decisions: decisions, ledger: ledger, guarded: guarded, quality: quality,
                                 tooShort: false, countsActivity: true, matches: outcomes)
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
    /// The bundled French taxonomy ships with the build. A pack-aware host may
    /// instead supply an immutable eligible edition, or withdraw it by returning nil.
    var activeSpeakEvidencePack: SpeakEvidencePack? {
        guard let config = languageConfig(code: activeLanguageCode) else { return nil }
        if let speakPackInventory {
            guard let pack = speakPackInventory(activeLanguageCode),
                  pack.languageCode == activeLanguageCode, !pack.variety.isEmpty, !pack.revision.isEmpty,
                  config.allowedVarieties.isEmpty || config.allowedVarieties.contains(pack.variety) else { return nil }
            return pack
        }
        guard activeLanguageHasAuthoredContent else { return nil }
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "local"
        return SpeakEvidencePack(languageCode: activeLanguageCode, variety: "standard-european",
                                 revision: "bundled-foundation-\(build)")
    }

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
        guard SpeakEvidenceOrigin.normalized(session.language) == activeLanguageCode else { return [] }
        let learnerRank = CEFRLevel.allCases.firstIndex(of: session.level) ?? 0
        let targets = concepts.compactMap { concept -> SceneTarget? in
            guard concept.category != .pronunciation,
                  let rank = CEFRLevel.allCases.firstIndex(of: concept.cefrLevel),
                  rank <= learnerRank + max(0, Tuning.speakEvidenceMaxBandAbove) else { return nil }
            return sceneTarget(for: concept.id, now: now)
        }
        return SpeakMatchFinder.matches(in: session, targets: targets)
    }

    /// Capture before an asynchronous request. The session and offline retry keep this same origin.
    func speakEvidenceOrigin(for session: SpeakSession, scope: SpeakEvidenceScope = .personal) -> SpeakEvidenceOrigin? {
        guard SpeakEvidenceOrigin.normalized(session.language) == activeLanguageCode else { return nil }
        return speakEvidenceOrigin(eventId: session.id, occurredAt: session.startedAt, source: session.activity, scope: scope)
    }

    func speakEvidenceOrigin(eventId: String, occurredAt: Date, source: SpeakActivity,
                             scope: SpeakEvidenceScope = .personal) -> SpeakEvidenceOrigin? {
        guard loadError == nil, !eventId.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              occurredAt.timeIntervalSinceReferenceDate.isFinite,
              languageConfig(code: activeLanguageCode) != nil else { return nil }
        return SpeakEvidenceOrigin(learner: speakEvidenceLearner, scope: scope, languageCode: activeLanguageCode,
                                   eventId: eventId, occurredAt: occurredAt, dayKey: dayKey(occurredAt), source: source)
    }

    /// Book a speaking session in the progress record captured by the adapter.
    @discardableResult
    func recordSpeakSession(_ session: SpeakSession, origin: SpeakEvidenceOrigin, analysis: SpeakAnalysis?,
                            matches: [SpeakMatch], promptDeclaresRegister: Bool = false) -> SpeakEvidencePlan {
        func stopped(_ status: SpeakEvidenceBookingStatus) -> SpeakEvidencePlan {
            SpeakEvidencePlan(decisions: [], ledger: SpeakEvidenceLedger(), guarded: [],
                              quality: SpeechEvidenceGuard.quality(of: session),
                              tooShort: SpeakEvidencePlanner.isTooShort(session), countsActivity: false,
                              bookingStatus: status)
        }
        guard origin.learner == speakEvidenceLearner, !origin.eventId.isEmpty,
              origin.eventId == session.id, origin.source == session.activity, !origin.dayKey.isEmpty,
              origin.occurredAt.timeIntervalSinceReferenceDate.isFinite,
              origin.languageCode == SpeakEvidenceOrigin.normalized(session.language),
              analysis.map({ $0.sessionId == session.id }) ?? true else { return stopped(.rejected) }
        // School evidence requires the class recorder's authority. This store owns personal progress.
        guard origin.scope == .personal, loadError == nil, isLearning(origin.languageCode),
              let config = languageConfig(code: origin.languageCode),
              let scopedConcepts = speakEvidenceConcepts(for: origin.languageCode) else { return stopped(.held) }
        if let pack = origin.pack, pack != activeSpeakEvidencePack { return stopped(.held) }
        let previous = speakEvidenceReceipt(for: origin)
        guard previous.map({ $0.origin == origin }) ?? true else { return stopped(.rejected) }

        let teachable = origin.languageCode == activeLanguageCode ? teachableConceptIds(now: origin.occurredAt) : []
        let info = scopedConcepts.reduce(into: [String: SpeakConceptInfo]()) { result, concept in
            result[concept.id] = SpeakConceptInfo(id: concept.id, level: concept.cefrLevel, category: concept.category,
                                                 provenMastered: concept.isProvenMastered, teachable: teachable.contains(concept.id))
        }
        let ledger = speakEvidenceLedger(language: origin.languageCode)
        let context = SpeechGuardContext(session: session, key: PhoneticKeys.key(for: config), learnerLevel: session.level,
                                         concepts: info, promptDeclaresRegister: promptDeclaresRegister)
        let blocked = previous?.blockedMatches ?? []
        var plan = SpeakEvidencePlanner.plan(session: session, analysis: analysis, matches: matches, context: context,
                                             ledger: ledger, plannerSessionId: origin.plannerSessionId,
                                             blockedMatches: blocked, now: origin.occurredAt)
        if let links = origin.libraryMatches {
            // A concept credit can cover several occurrences, including an incorrect or
            // hinted use elsewhere in the same session. Keep only the linked, credited spans.
            let incorrect = Set((analysis?.uses ?? []).filter { $0.verdict == .incorrect }.map(\.m))
            let credited = zip(matches, plan.matches).filter { match, outcome in outcome.counts && !incorrect.contains(match.m) }
            for index in plan.decisions.indices where plan.decisions[index].correct {
                let id = plan.decisions[index].conceptId
                let ranges = links.filter { link in
                    link.conceptId == id && credited.contains { $0.0.conceptId == id && $0.0.range == link.range }
                }.map(\.range)
                if !ranges.isEmpty { plan.decisions[index].creditedRanges = ranges }
            }
        }
        let previouslyBooked = Set(previous?.decisions.map(\.bookingKey) ?? [])
        plan.decisions.removeAll { previouslyBooked.contains($0.bookingKey) }
        if plan.countsActivity { recordSpeakLearningActivity(origin) }

        var seenBlocked = Set(blocked)
        let newlyBlocked = plan.matches.filter { $0.blocksReplay && seenBlocked.insert($0).inserted }
        if !plan.decisions.isEmpty || !newlyBlocked.isEmpty {
            applySpeakEvidence(plan.decisions, blockedMatches: newlyBlocked, origin: origin)
        }
        if let receipt = speakEvidenceReceipt(for: origin), !persistSpeakEvidenceBooking(receipt) {
            return stopped(.held)
        }
        if plan.ledger != ledger, !storeSpeakEvidenceLedger(plan.ledger, language: origin.languageCode) {
            plan.bookingStatus = .held
        } else if !plan.decisions.isEmpty {
            plan.bookingStatus = .booked
        } else if previous != nil || ledger.booked[origin.plannerSessionId] != nil || ledger.booked[origin.eventId] != nil {
            plan.bookingStatus = .duplicate
        }
        return plan
    }
}
