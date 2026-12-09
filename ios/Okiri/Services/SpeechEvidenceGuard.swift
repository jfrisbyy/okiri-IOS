//
//  SpeechEvidenceGuard.swift
//  Okiri
//
//  SE-5: "never penalise what the recogniser misheard" (docs/speaking-engine-
//  design.md §2.3–2.4). For each issue the analysis reports, the guards decide
//  separately whether it is SHOWN in the recap and whether it COUNTS as concept
//  evidence:
//
//   G1  span echo            said = the transcript at the span        dropped
//   G2  language             every word tagged target                  dropped
//   G3  finalised            no unfinalised word                       dropped
//   G4  recogniser conf.     min over the span ±1 ≥ the floor          not counted; shown if G5–G6 pass and conf ≥ 0.5
//   G5  audibility           correction differs under the phonetic key AND the model said audible
//                                                                       speech: not counted, not shown; writing: skipped
//   G6  near-homophone       wrong_word whose keys are within 1 edit   not counted; shown as better phrasing
//   G7  model confidence     ≥ 0.7                                     not counted; shown if ≥ 0.5
//   G8  band                 concept at or below the learner's band   not counted; shown as better phrasing
//   G9  category             not pronunciation (D8)                    dropped
//   G10 session floor        enough final target words, audible session  nothing in the session counts
//   G11 assisted             not a bridge shown in the last 90 s       neither credited nor a miss; shown only as the bridge
//
//  Plus the taxonomy's own rules (§2.1): `unnatural` is never a miss, `register`
//  is a miss only when the prompt declared a register, `spelling` (writing) is
//  shown and never evidence, and an issue with no concept cannot count. A call is
//  judged as speech. Pure.
//

import Foundation

/// What the guards need to know about a concept.
nonisolated struct SpeakConceptInfo: Hashable, Sendable {
    let id: String
    let level: CEFRLevel
    let category: GapCategory
    /// Mastered under the rule now (informational: since wave 2 a speaking miss books at
    /// once at the speaking weight, and mastery's own hysteresis keeps one slip from taking it away).
    let provenMastered: Bool
    /// Has authored material to teach it (a concept without it is never named, store-6-3).
    let teachable: Bool
}

/// A guard that failed, by its number in the design.
nonisolated enum SpeakGuard: String, Codable, Hashable, Sendable {
    case g1Echo, g2Language, g3Unfinalised, g4RecogniserConfidence, g5Inaudible, g6NearHomophone
    case g7ModelConfidence, g8AboveBand, g9Pronunciation, g10SessionFloor, g11Assisted
    case conflictingGrade
    /// The taxonomy says this kind is never a miss (unnatural, undeclared register, spelling, no concept).
    case neverEvidence
}

/// One issue after the guards.
nonisolated struct GuardedIssue: Hashable, Sendable {
    let issue: SpeakIssue
    /// Shown in the recap.
    let shown: Bool
    /// Counts as concept evidence (a miss on `issue.conceptId`).
    let counts: Bool
    /// Shown as "better phrasing", without naming a concept.
    let asBetterPhrasing: Bool
    let failed: [SpeakGuard]

    /// The concept the recap may name: only for counted issues on teachable concepts.
    func nameableConcept(_ info: [String: SpeakConceptInfo]) -> String? {
        guard counts, !asBetterPhrasing, let id = issue.conceptId, info[id]?.teachable == true else { return nil }
        return id
    }
}

/// The evidence guards' result without the learner's words or the matched form.
nonisolated struct SpeakMatchOutcome: Codable, Hashable, Sendable {
    let conceptId: String
    let range: SpeakWordRange
    let failed: [SpeakGuard]

    var counts: Bool { failed.isEmpty }
    var assisted: Bool { failed.contains(.g11Assisted) }

    /// These findings attach to this occurrence even if its input changes during a retry.
    var blocksReplay: Bool {
        failed.contains { [.g2Language, .g3Unfinalised, .g4RecogniserConfidence, .g11Assisted, .conflictingGrade].contains($0) }
    }
}

/// The session-level checks (G10 and the audio-quality floor).
nonisolated struct SpeakSessionQuality: Hashable, Sendable {
    /// Median recogniser confidence of the target-language words (nil: none had one, e.g. writing).
    let medianConfidence: Double?
    let finalTargetWords: Int
    /// "It was hard to hear you clearly this time": nothing books.
    let lowQuality: Bool
    /// Fewer final target words than the evidence floor.
    let belowFloor: Bool

    /// Whether anything in the session may count.
    var counts: Bool { !lowQuality && !belowFloor }
}

nonisolated struct SpeechGuardContext: Sendable {
    let session: SpeakSession
    let key: any PhoneticKeying
    let learnerLevel: CEFRLevel
    let concepts: [String: SpeakConceptInfo]
    /// The prompt declared a register (a voicemail to a landlord): register slips count.
    let promptDeclaresRegister: Bool

    /// Speech and calls are heard; writing is read.
    var isSpoken: Bool { session.mode != .writing }

    init(session: SpeakSession, key: any PhoneticKeying, learnerLevel: CEFRLevel,
         concepts: [String: SpeakConceptInfo], promptDeclaresRegister: Bool = false) {
        self.session = session
        self.key = key
        self.learnerLevel = learnerLevel
        self.concepts = concepts
        self.promptDeclaresRegister = promptDeclaresRegister
    }
}

nonisolated enum SpeechEvidenceGuard {
    // MARK: Session

    static func quality(of session: SpeakSession) -> SpeakSessionQuality {
        let finals = session.finalTargetWords
        let spoken = session.mode != .writing
        let confidences = finals.compactMap(\.confidence).sorted()
        var median: Double? = nil
        if !confidences.isEmpty {
            let mid = confidences.count / 2
            median = confidences.count % 2 == 1 ? confidences[mid] : (confidences[mid - 1] + confidences[mid]) / 2
        }
        let low = spoken && (median.map { $0 < Tuning.speakLowQualityMedianConfidence } ?? false)
        return SpeakSessionQuality(medianConfidence: median, finalTargetWords: finals.count, lowQuality: low,
                                   belowFloor: finals.count < Tuning.speakMinTargetWordsForEvidence)
    }

    // MARK: Spans

    /// G2: every word of the span is tagged target.
    static func isTarget(_ range: SpeakWordRange, in session: SpeakSession) -> Bool {
        let words = session.words(in: range)
        return words.count == range.count && words.allSatisfy { $0.lang == .target }
    }

    /// G3: no word of the span is unfinalised (or still volatile).
    static func isFinal(_ range: SpeakWordRange, in session: SpeakSession) -> Bool {
        range.first >= 0 && range.last < session.words.count
            && session.words(in: range).allSatisfy { $0.state == .final }
    }

    /// G4: the lowest recogniser confidence over the span and its margin words clears the
    /// floor. Writing has no recogniser: always true. A spoken word with no confidence fails.
    static func isConfidentlyHeard(_ range: SpeakWordRange, in context: SpeechGuardContext) -> Bool {
        guard context.isSpoken else { return true }
        let window = range.widened(by: max(0, Tuning.speakConfidenceMarginWords), wordCount: context.session.words.count)
        let lowest = context.session.words(in: window).map { $0.confidence ?? 0 }.min() ?? 0
        return lowest >= Tuning.speakMinWordConfidence
    }

    /// G11: the span reproduces a bridge shown within the window before it — the bridge's
    /// folded words occur in the span, or the span's words are all among the bridge's.
    static func isAssisted(_ range: SpeakWordRange, in session: SpeakSession) -> Bool {
        let words = session.words(in: range)
        guard let spanStart = words.first?.start else { return false }
        let spanParts = ShadowingScorer.parts(of: words.map(\.text).joined(separator: " "))
        guard !spanParts.isEmpty else { return false }
        for bridge in session.bridges {
            let age = spanStart - bridge.shownAt
            guard age >= 0, age <= Tuning.speakAssistedWindowSeconds else { continue }
            let bridgeParts = ShadowingScorer.parts(of: bridge.fragment)
            guard !bridgeParts.isEmpty else { continue }
            if contains(spanParts, bridgeParts) || Set(spanParts).isSubset(of: Set(bridgeParts)) { return true }
        }
        return false
    }

    static func contains(_ haystack: [String], _ needle: [String]) -> Bool {
        guard !needle.isEmpty, needle.count <= haystack.count else { return false }
        return (0...(haystack.count - needle.count)).contains { Array(haystack[$0..<($0 + needle.count)]) == needle }
    }

    /// G8: the concept's level is at most the learner's plus `speakEvidenceMaxBandAbove`.
    static func isInBand(_ conceptId: String, _ context: SpeechGuardContext) -> Bool {
        guard let info = context.concepts[conceptId],
              let conceptRank = CEFRLevel.allCases.firstIndex(of: info.level),
              let learnerRank = CEFRLevel.allCases.firstIndex(of: context.learnerLevel) else { return false }
        return conceptRank <= learnerRank + max(0, Tuning.speakEvidenceMaxBandAbove)
    }

    // MARK: Issues

    static func guardIssue(_ issue: SpeakIssue, _ context: SpeechGuardContext, quality: SpeakSessionQuality) -> GuardedIssue {
        let session = context.session
        func dropped(_ g: SpeakGuard) -> GuardedIssue {
            GuardedIssue(issue: issue, shown: false, counts: false, asBetterPhrasing: false, failed: [g])
        }
        // G1 (the parser already dropped non-echoes; checked again for issues built elsewhere).
        guard issue.range.first >= 0, issue.range.last < session.words.count,
              ShadowingScorer.parts(of: session.text(in: issue.range)) == ShadowingScorer.parts(of: issue.said) else {
            return dropped(.g1Echo)
        }
        guard isTarget(issue.range, in: session) else { return dropped(.g2Language) }
        guard isFinal(issue.range, in: session) else { return dropped(.g3Unfinalised) }
        let info = issue.conceptId.flatMap { context.concepts[$0] }
        if info?.category == .pronunciation { return dropped(.g9Pronunciation) }
        if isAssisted(issue.range, in: session) { return dropped(.g11Assisted) }

        var failed: [SpeakGuard] = []
        var showable = issue.confidence >= Tuning.speakIssueShowMinConfidence
        var betterPhrasing = false

        if context.isSpoken {
            // G5: the correction must sound different, by the key AND by the model.
            let audible = issue.type == .spelling ? false
                : (context.key.key(issue.said) != context.key.key(issue.better) && issue.audible)
            if !audible {
                return GuardedIssue(issue: issue, shown: false, counts: false, asBetterPhrasing: false, failed: [.g5Inaudible])
            }
            // G6: a wrong word that sounds almost like the right one may be a mishearing.
            if issue.type == .wrongWord,
               PhoneticKeys.editDistance(context.key.key(issue.said), context.key.key(issue.better)) <= Tuning.speakNearHomophoneMaxEdits {
                failed.append(.g6NearHomophone)
                betterPhrasing = true
            }
        }
        if !isConfidentlyHeard(issue.range, in: context) {
            failed.append(.g4RecogniserConfidence)
            // Possibly misheard AND possibly a mishearing of a near-homophone: not shown either.
            if failed.contains(.g6NearHomophone) { showable = false }
        }
        if issue.confidence < Tuning.speakIssueMinModelConfidence { failed.append(.g7ModelConfidence) }
        if let id = issue.conceptId, !isInBand(id, context) {
            failed.append(.g8AboveBand)
            betterPhrasing = true
        }
        if !quality.counts { failed.append(.g10SessionFloor) }

        let neverEvidence: Bool
        switch issue.type {
        case .unnatural, .spelling: neverEvidence = true
        case .register: neverEvidence = !context.promptDeclaresRegister
        case .grammar, .obligatoryContext, .wrongWord: neverEvidence = false
        }
        if neverEvidence || issue.conceptId == nil || info == nil { failed.append(.neverEvidence) }
        if issue.type == .unnatural { betterPhrasing = true }
        if issue.type == .spelling { showable = true }

        let counts = failed.isEmpty
        return GuardedIssue(issue: issue, shown: counts || showable, counts: counts,
                            asBetterPhrasing: betterPhrasing, failed: failed)
    }

    static func guardIssues(_ issues: [SpeakIssue], _ context: SpeechGuardContext) -> [GuardedIssue] {
        let q = quality(of: context.session)
        return issues.map { guardIssue($0, context, quality: q) }
    }

    // MARK: Pattern matches (credits)

    /// A pattern match may credit only when its words pass G2–G4 and G11, its concept is
    /// in band (G8) and not pronunciation, and the session counts (G10).
    static func matchCounts(_ match: SpeakMatch, _ context: SpeechGuardContext, quality: SpeakSessionQuality) -> Bool {
        guardMatch(match, context, quality: quality).counts
    }

    static func guardMatch(_ match: SpeakMatch, _ context: SpeechGuardContext, quality: SpeakSessionQuality) -> SpeakMatchOutcome {
        let session = context.session
        let range = match.range
        guard range.first >= 0, range.last < session.words.count else {
            return SpeakMatchOutcome(conceptId: match.conceptId, range: range, failed: [.g1Echo])
        }
        var failed: [SpeakGuard] = []
        if !isTarget(range, in: session) { failed.append(.g2Language) }
        if !isFinal(range, in: session) { failed.append(.g3Unfinalised) }
        if !isConfidentlyHeard(range, in: context) { failed.append(.g4RecogniserConfidence) }
        if !isInBand(match.conceptId, context) { failed.append(.g8AboveBand) }
        if context.concepts[match.conceptId]?.category == .pronunciation { failed.append(.g9Pronunciation) }
        if !quality.counts { failed.append(.g10SessionFloor) }
        if isAssisted(range, in: session) { failed.append(.g11Assisted) }
        return SpeakMatchOutcome(conceptId: match.conceptId, range: range, failed: failed)
    }
}
