import Foundation

nonisolated struct SpeakJournalEvidenceOrigin: Hashable, Sendable {
    let ownerID: String
    let sessionID: String
    let generation: Int
    let targetLanguage: String
    let nativeLanguage: String
    let startedAt: Date
}

/// Private journal-side provenance. Only the booked language-scoped need is for practice.
nonisolated struct SpeakJournalObservation: Hashable, Sendable {
    enum Kind: Hashable, Sendable {
        case assistedUse
        case independentUse
        case practiceNeed
    }

    enum Reference: Hashable, Sendable {
        case concept(String)
        case target(SpeakSwitchKind, String)
    }

    struct ID: Hashable, Sendable {
        let origin: SpeakJournalEvidenceOrigin
        let kind: Kind
        let reference: Reference
        let range: SpeakWordRange
    }

    struct Assistance: Hashable, Sendable {
        let sourceRange: SpeakWordRange
        let displayedAt: Date
    }

    let id: ID
    let observedAt: Date
    let confidence: Double
    let assistance: Assistance?
}

@MainActor
enum SpeakJournalEvidenceAdapter {
    enum Outcome {
        case applied(plan: SpeakEvidencePlan, observations: [SpeakJournalObservation])
        case deferred
        case discarded
    }

    /// The caller supplies a retained, finalized journal and verifies its generation and
    /// authorization. A retained close can be replayed in its original pack.
    /// Only actually rendered hints belong in the session's bridges.
    static func recordClosed(
        session: SpeakSession,
        origin: SpeakJournalEvidenceOrigin,
        booking bound: SpeakEvidenceOrigin? = nil,
        currentOwnerID: String,
        store: AppStore,
        analysis: SpeakAnalysis? = nil,
        sentMatches: [SpeakMatch]? = nil
    ) -> Outcome {
        guard !origin.ownerID.isEmpty, currentOwnerID == origin.ownerID,
              session.id == origin.sessionID, session.language == origin.targetLanguage,
              session.nativeLanguage == origin.nativeLanguage, session.startedAt == origin.startedAt,
              session.activity == .journal, session.mode == .speech,
              let endedAt = session.endedAt, endedAt >= origin.startedAt else { return .discarded }
        guard store.activeLanguageCode == origin.targetLanguage else { return .deferred }
        let booking: SpeakEvidenceOrigin
        if let bound {
            // Bound at close (learning loop): it must still be this learner's personal journal in the
            // same reviewed pack.
            guard let pack = bound.pack else { return .discarded }
            guard pack == store.activeSpeakEvidencePack else { return .deferred }
            booking = bound
        } else {
            // Without an origin bound at close, book against the store as it is now (the hub's path).
            guard let current = store.speakEvidenceOrigin(for: session) else { return .deferred }
            booking = current
        }
        guard booking.learner == store.speakEvidenceLearner, booking.eventId == session.id,
              booking.occurredAt == session.startedAt, booking.scope == .personal, booking.source == .journal,
              booking.languageCode == origin.targetLanguage else { return .discarded }

        var evidenceSession = session
        let duration = endedAt.timeIntervalSince(origin.startedAt)
        evidenceSession.bridges = session.bridges.filter { bridge in
            guard let range = bridge.range,
                  let words = settledWords(in: range, session: session, requireConfidence: false),
                  let end = words.last?.end, end <= bridge.shownAt,
                  bridge.shownAt <= duration else { return false }
            return !ShadowingScorer.parts(of: bridge.fragment).isEmpty
                && ShadowingScorer.parts(of: bridge.span) == ShadowingScorer.parts(of: session.text(in: range))
        }.sorted { $0.shownAt < $1.shownAt }

        let matches = (sentMatches ?? store.speakMatches(for: session, now: endedAt)).filter {
            settledWords(in: $0.range, session: session) != nil
        }
        var confirmed = SpeakAnalysis(sessionId: session.id)
        if var analysis, analysis.sessionId == session.id {
            // Only the exact match snapshot sent with this analysis can bind its verdicts.
            analysis.issues = analysis.issues.filter { settledWords(in: $0.range, session: session) != nil }
            analysis.switches = analysis.switches.filter { item in
                settledWords(in: item.range, session: session) != nil && session.spans.contains {
                    $0.ended && ($0.lang == .native || ($0.lang == .unsure && $0.sourceLanguage != nil))
                        && $0.range.contains(item.range.first) && $0.range.contains(item.range.last)
                }
            }
            analysis.wentWell = []
            analysis.pronunciationNotes = []
            confirmed = SpeakAnalysisParser.validated(
                analysis, session: session, knownConceptIds: Set(store.concepts.map(\.id)),
                sentMatchIds: sentMatches == nil ? [] : Set(matches.map(\.m))
            )
        }

        let info = store.speakConceptInfo(now: endedAt)
        let context = SpeechGuardContext(session: evidenceSession, key: IdentityPhoneticKey(),
                                         learnerLevel: session.level, concepts: info)
        // A rendered, fitted fragment is the stable need for its source span. Later
        // wording from analysis does not create a second need for the same encounter.
        let displayedNeeds = evidenceSession.bridges.compactMap { bridge -> SpeakSwitch? in
            guard let range = bridge.range else { return nil }
            let kind: SpeakSwitchKind = ShadowingScorer.parts(of: bridge.fragment).count == 1 ? .word : .phrase
            return SpeakSwitch(range: range, said: bridge.span, target: bridge.fragment, kind: kind,
                               conceptId: nil, asked: false, lex: SpeakLex(lemmaIds: bridge.lemmaIds, bands: []))
        }
        let analysisNeeds = confirmed.switches.filter { item in
            !displayedNeeds.contains { $0.range.overlaps(item.range) }
        }
        let needs = (displayedNeeds + analysisNeeds).filter {
            settledWords(in: $0.range, session: session) != nil
                && SpeechEvidenceGuard.isConfidentlyHeard($0.range, in: context)
        }
        confirmed.switches = Array(needs.prefix(max(0, Tuning.speakAnalysisMaxSwitches)))

        // The booking origin was bound when the private entry closed (learning loop), so a late
        // analysis still books on the original day, pack and library links.
        let plan = store.recordSpeakSession(evidenceSession, origin: booking, analysis: confirmed, matches: matches)
        guard plan.bookingStatus != .held else { return .deferred }
        guard plan.bookingStatus != .rejected else { return .discarded }
        guard !plan.tooShort else { return .applied(plan: plan, observations: []) }

        func observation(
            _ kind: SpeakJournalObservation.Kind, _ reference: SpeakJournalObservation.Reference,
            _ range: SpeakWordRange, bridge: ShownBridge?
        ) -> SpeakJournalObservation? {
            guard let words = settledWords(in: range, session: session),
                  let first = words.first, let confidence = words.compactMap(\.confidence).min() else { return nil }
            let assistance = bridge.flatMap { bridge in
                bridge.range.map {
                    SpeakJournalObservation.Assistance(sourceRange: $0,
                                                       displayedAt: origin.startedAt.addingTimeInterval(bridge.shownAt))
                }
            }
            return SpeakJournalObservation(
                id: .init(origin: origin, kind: kind, reference: reference, range: range),
                observedAt: origin.startedAt.addingTimeInterval(first.start),
                confidence: confidence, assistance: assistance
            )
        }

        let uses = zip(matches, plan.matches).compactMap { match, result -> SpeakJournalObservation? in
            if result.failed == [.g11Assisted] {
                let bridge = evidenceSession.bridges.last { bridge in
                    var withHint = evidenceSession
                    withHint.bridges = [bridge]
                    return SpeechEvidenceGuard.isAssisted(match.range, in: withHint)
                }
                guard let bridge else { return nil }
                return observation(.assistedUse, .concept(match.conceptId), match.range, bridge: bridge)
            }
            guard result.counts, !confirmed.uses.contains(where: { $0.m == match.m && $0.verdict == .incorrect })
            else { return nil }
            return observation(.independentUse, .concept(match.conceptId), match.range, bridge: nil)
        }
        let practiceNeeds = confirmed.switches.compactMap { item -> SpeakJournalObservation? in
            let reference: SpeakJournalObservation.Reference
            if let conceptID = item.conceptId, item.kind == .grammar {
                reference = .concept(conceptID)
            } else {
                let target = ShadowingScorer.parts(of: item.target ?? "").joined(separator: " ")
                guard !target.isEmpty else { return nil }
                reference = .target(item.kind, target)
            }
            return observation(.practiceNeed, reference, item.range,
                               bridge: evidenceSession.bridges.first { $0.range == item.range })
        }
        return .applied(plan: plan, observations: uses + practiceNeeds)
    }

    /// The guard expects dense indices. A sparse or un-timed recognition cannot qualify.
    private static func settledWords(
        in range: SpeakWordRange, session: SpeakSession, requireConfidence: Bool = true
    ) -> [SpokenWord]? {
        guard range.first >= 0, range.last < session.words.count else { return nil }
        let words = session.words(in: range)
        guard zip(words, range.indices).allSatisfy({ word, index in
            word.index == index && word.state == .final && word.start >= 0
                && word.end.isFinite && word.end > word.start
                && (!requireConfidence || word.confidence.map { (0...1).contains($0) } == true)
        }) else { return nil }
        return words
    }
}
