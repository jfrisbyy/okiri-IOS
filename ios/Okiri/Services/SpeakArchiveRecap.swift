import Foundation

nonisolated enum SpeakArchiveRecap {
    static func make(session: SpeakSession, state: SpeakRecapState, analysis: SpeakAnalysis? = nil,
                     concepts: [String: SpeakConceptInfo] = [:], lateBridges: [SpeakRecapItem] = []) -> SpeakRecap {
        let targetWords = session.finalTargetWords
        let stats = SpeakRecapStats(spokenSeconds: duration(of: session.words),
                                    targetSeconds: duration(of: targetWords), targetWords: targetWords.count,
                                    switches: session.spans.count { $0.ended && $0.lang == .native })
        let fact = item(.wentWell, fact: stats.targetSeconds > 0 ? "targetSeconds" : "targetWords")
        let bridges = session.bridges.map {
            item(.bridge, said: $0.span, better: $0.fragment, range: $0.range)
        }
        let originalRanges = Set(bridges.compactMap(\.range))
        let allBridges = bridges + lateBridges.filter { $0.range.map { !originalRanges.contains($0) } ?? false }

        guard let analysis, state == .full else {
            return SpeakRecap(sessionId: session.id, state: state, stats: stats,
                              items: [fact] + allBridges.prefix(3), everything: allBridges, mission: nil)
        }
        let key: any PhoneticKeying = TargetLanguageConfig.config(code: session.language).map { PhoneticKeys.key(for: $0) }
            ?? IdentityPhoneticKey()
        let context = SpeechGuardContext(session: session, key: key, learnerLevel: session.level, concepts: concepts)
        let quality = SpeechEvidenceGuard.quality(of: session)
        let issues = analysis.issues.map { SpeechEvidenceGuard.guardIssue($0, context, quality: quality) }
            .filter(\.shown)
            .sorted { severity($0.issue.severity) > severity($1.issue.severity) }
            .map { guarded in
                let issue = guarded.issue
                return item(guarded.asBetterPhrasing ? .betterPhrasing : .error, said: issue.said,
                            better: issue.better, meaning: issue.meaning, conceptID: guarded.nameableConcept(concepts),
                            range: issue.range)
            }
        let fallbacks = analysis.switches.filter { finding in
            let words = session.words(in: finding.range)
            return words.count == finding.range.count && words.allSatisfy { $0.state == .final && $0.lang != .target }
        }.map { item(.switch, said: $0.said, better: $0.target, range: $0.range) }
        let wentWell = analysis.wentWell.first { finding in
            SpeechEvidenceGuard.isTarget(finding.range, in: session)
                && SpeechEvidenceGuard.isFinal(finding.range, in: session)
                && SpeechEvidenceGuard.isConfidentlyHeard(finding.range, in: context)
                && !SpeechEvidenceGuard.isAssisted(finding.range, in: session)
        }.map { item(.wentWell, said: session.text(in: $0.range), range: $0.range) } ?? fact

        var chosen = [wentWell]
        var namedConcepts: Set<String> = []
        for issue in issues where issue.kind == .error {
            if let id = issue.conceptId, !namedConcepts.insert(id).inserted { continue }
            chosen.append(issue)
            if chosen.count == 3 { break }
        }
        if let fallback = fallbacks.first { chosen.append(fallback) }
        for other in fallbacks + allBridges + issues.filter({ $0.kind == .betterPhrasing }) where chosen.count < 4 {
            if !chosen.contains(other) { chosen.append(other) }
        }
        return SpeakRecap(sessionId: session.id, state: state, stats: stats, items: chosen,
                          everything: issues + fallbacks + allBridges, mission: nil)
    }

    private static func duration(of words: [SpokenWord]) -> Double {
        var lastEnd = 0.0
        var duration = 0.0
        for word in words where word.start.isFinite && word.end.isFinite {
            duration += max(0, word.end - max(lastEnd, word.start))
            lastEnd = max(lastEnd, word.end)
        }
        return duration
    }

    private static func severity(_ severity: SpeakSeverity) -> Int {
        switch severity {
        case .blocksMeaning: 2
        case .noticeable: 1
        case .minor: 0
        }
    }

    private static func item(_ kind: SpeakRecapItemKind, said: String? = nil, better: String? = nil,
                             meaning: String? = nil, conceptID: String? = nil, range: SpeakWordRange? = nil,
                             fact: String? = nil) -> SpeakRecapItem {
        SpeakRecapItem(kind: kind, said: said, better: better, meaning: meaning, conceptId: conceptID, range: range, fact: fact)
    }
}

nonisolated enum SpeakArchiveRetention {
    static let maximumStars = 20
    private static let keepAllDays = 30
    private static let weeklyKeepWeeks = 52
    private static let highlightSeconds = 15.0

    static func thinningCandidates(_ entries: [SpeakArchiveEntry], now: Date) -> [SpeakArchiveEntry] {
        var calendar = Calendar(identifier: .iso8601)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        let recent = calendar.date(byAdding: .day, value: -keepAllDays, to: now) ?? now
        let yearly = calendar.date(byAdding: .weekOfYear, value: -weeklyKeepWeeks, to: now) ?? now
        let originals = entries.filter { $0.recording == .original }
        var keepers: Set<SpeakArchiveKey> = []
        let cohorts = Dictionary(grouping: entries) {
            SpeakArchiveKey(ownerID: $0.key.ownerID, language: $0.key.language, sessionID: "")
        }
        for cohort in cohorts.values {
            if let first = cohort.min(by: earlier) { keepers.insert(first.key) }
            for entry in cohort where entry.starred || entry.session.startedAt >= recent { keepers.insert(entry.key) }
            let old = cohort.filter { $0.recording == .original && $0.session.startedAt < recent }
            let weekly = Dictionary(grouping: old.filter { $0.session.startedAt >= yearly }) {
                calendar.dateInterval(of: .weekOfYear, for: $0.session.startedAt)?.start
            }
            let monthly = Dictionary(grouping: old.filter { $0.session.startedAt < yearly }) {
                calendar.dateInterval(of: .month, for: $0.session.startedAt)?.start
            }
            for group in Array(weekly.values) + Array(monthly.values) {
                if let best = group.sorted(by: keeperFirst).first { keepers.insert(best.key) }
            }
        }
        return originals.filter { !keepers.contains($0.key) }
    }

    private static func earlier(_ lhs: SpeakArchiveEntry, _ rhs: SpeakArchiveEntry) -> Bool {
        if lhs.session.startedAt != rhs.session.startedAt { return lhs.session.startedAt < rhs.session.startedAt }
        return lhs.key.sessionID < rhs.key.sessionID
    }

    private static func keeperFirst(_ lhs: SpeakArchiveEntry, _ rhs: SpeakArchiveEntry) -> Bool {
        if lhs.starred != rhs.starred { return lhs.starred }
        if lhs.recap.stats.targetSeconds != rhs.recap.stats.targetSeconds { return lhs.recap.stats.targetSeconds > rhs.recap.stats.targetSeconds }
        return earlier(lhs, rhs)
    }

    static func highlight(session: SpeakSession, recap: SpeakRecap) -> Range<Double>? {
        guard let duration = session.audioSeconds, duration.isFinite, duration > 0 else { return nil }
        let issues = recap.everything.filter { $0.kind == .error || $0.kind == .betterPhrasing }.compactMap(\.range)
        var windows: [Range<Double>] = []
        var start: Double?
        var previousEnd = 0.0
        for word in session.words {
            let eligible = word.lang == .target && word.state == .final && (word.confidence ?? 0) >= Tuning.speakMinWordConfidence
                && !issues.contains(where: { $0.contains(word.index) })
                && word.start.isFinite && word.end.isFinite && word.start >= 0 && word.end > word.start && word.end <= duration
            if !eligible || (start != nil && word.start - previousEnd > 1) {
                if let start { windows.append(start..<min(previousEnd, start + highlightSeconds)) }
                start = nil
            }
            if eligible {
                if start == nil { start = word.start }
                previousEnd = word.end
            }
        }
        if let start { windows.append(start..<min(previousEnd, start + highlightSeconds)) }
        return windows.max {
            if $0.countSeconds == $1.countSeconds { return $0.lowerBound < 60 && $1.lowerBound >= 60 }
            return $0.countSeconds < $1.countSeconds
        } ?? 0..<min(duration, highlightSeconds)
    }
}

private extension Range where Bound == Double {
    nonisolated var countSeconds: Double { upperBound - lowerBound }
}
