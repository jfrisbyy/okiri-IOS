import Foundation

/// Exact assets already admitted by the feed. A catalogue cannot introduce a new asset.
nonisolated enum AdaptiveMaterialSource: Hashable, Sendable {
    case video(String)
    case article(String)
}

nonisolated struct AdaptiveMaterialScope: Hashable, Sendable {
    enum Audience: Hashable, Sendable { case personal, classroom, kids }

    let target: String
    let native: String
    let level: CEFRLevel
    let region: String?
    var audience: Audience = .personal
}

/// Prepared by an editorial and rights resolver. The resolver returns nil when current approval
/// cannot be verified. Revisions are immutable and contain no learner data.
nonisolated struct AdaptiveMaterialEdition: Hashable, Sendable {
    let source: AdaptiveMaterialSource
    let revision: String
    let sourceDigest: String
    let approvalRevision: String
    let target: String
    let expiresAt: Date
    /// nil means worldwide approval. A restricted region requires a known country.
    let regions: Set<String>?
    let renditions: [AdaptiveMaterialRendition]
}

nonisolated struct AdaptiveMaterialRendition: Hashable, Sendable {
    enum Content: Hashable, Sendable {
        case clip(ClipWindow)
        case article(body: String, factAnchors: [String])
    }

    let id: String
    let levels: Set<CEFRLevel>
    let concepts: Set<String>
    /// Editorial comparison among coherent, eligible renditions within this edition.
    let quality: Int
    let content: Content
    /// Editorially prepared questions for this rendition of this edition.
    var check: LibraryItem? = nil
}

nonisolated struct AdaptiveMaterialChoice: Hashable, Sendable {
    let edition: AdaptiveMaterialEdition
    let rendition: AdaptiveMaterialRendition
    let scope: AdaptiveMaterialScope
    let matchedConcepts: [String]

    var reason: String {
        matchedConcepts.isEmpty ? "Strongest eligible rendition" : "Evidenced gaps: \(matchedConcepts.joined(separator: ", "))"
    }
}

/// Read-only, synchronous projection of an already authorized personal catalogue. A policy change
/// withdraws the edition on the next lookup. No network, generation, or shared learner cache.
nonisolated struct AdaptiveMaterialProvider: Sendable {
    let edition: @MainActor @Sendable (AdaptiveMaterialSource, AdaptiveMaterialScope) -> AdaptiveMaterialEdition?

    static let unavailable = Self { _, _ in nil }
    static let checkPrefix = "\(FeedFlow.comprehensionCheckIdPrefix)prepared:"

    @MainActor
    func clip(source: AdaptiveMaterialSource, segments: [TranscriptSegment], duration: Int,
              scope: AdaptiveMaterialScope, needs: @autoclosure () -> Set<String>, now: Date) -> AdaptiveMaterialChoice? {
        guard case .video = source, !segments.isEmpty, duration > 0,
              let edition = eligibleEdition(source, scope: scope, now: now),
              edition.sourceDigest == Self.captionDigest(segments) else { return nil }
        let candidates = edition.renditions.filter { rendition in
            guard case .clip(let window) = rendition.content else { return false }
            return window.start.isFinite && window.end.isFinite && window.start >= 0 && window.end <= Double(duration)
                && window.duration >= Tuning.feedClipMinSeconds && window.duration <= Tuning.feedClipMaxSeconds
                && segments.contains { $0.start >= window.start && $0.start + $0.duration <= window.end && !$0.text.isEmpty }
        }
        return choose(candidates, edition: edition, scope: scope, needs: needs())
    }

    @MainActor
    func article(source: AdaptiveMaterialSource, article: NewsArticle, scope: AdaptiveMaterialScope,
                 needs: @autoclosure () -> Set<String>, now: Date) -> AdaptiveMaterialChoice? {
        guard case .article = source, let edition = eligibleEdition(source, scope: scope, now: now),
              edition.sourceDigest == Self.articleDigest(article) else { return nil }
        let candidates = edition.renditions.filter { rendition in
            guard case let .article(body, facts) = rendition.content,
                  !body.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                  body.utf8.count <= Tuning.adaptiveMaterialMaxArticleBytes, !facts.isEmpty else { return false }
            return facts.allSatisfy { !$0.isEmpty && article.body.contains($0) && body.contains($0) }
        }
        return choose(candidates, edition: edition, scope: scope, needs: needs())
    }

    @MainActor
    func isCurrent(_ choice: AdaptiveMaterialChoice, scope: AdaptiveMaterialScope, now: Date) -> Bool {
        guard choice.scope == scope,
              let current = eligibleEdition(choice.edition.source, scope: scope, now: now) else { return false }
        return current.revision.utf8.elementsEqual(choice.edition.revision.utf8)
            && current.approvalRevision.utf8.elementsEqual(choice.edition.approvalRevision.utf8)
            && current.sourceDigest == choice.edition.sourceDigest
            && current.renditions.contains { rendition in
                guard rendition == choice.rendition, rendition.id.utf8.elementsEqual(choice.rendition.id.utf8) else { return false }
                if case .article(let body, _) = rendition.content, case .article(let shown, _) = choice.rendition.content {
                    return body.utf8.elementsEqual(shown.utf8)
                }
                return true
            }
    }

    @MainActor
    func reviewedCheck(for choice: AdaptiveMaterialChoice, scope: AdaptiveMaterialScope, now: Date) -> LibraryItem? {
        guard isCurrent(choice, scope: scope, now: now), let check = choice.rendition.check,
              check.v == LessonLibraryContract.version,
              !check.personal, check.status != .retired, check.language == scope.target, check.level == scope.level,
              check.nativeLanguage == scope.native || (check.nativeLanguage == nil && check.questions.allSatisfy { $0.promptLanguage == .target }),
              Tuning.adaptiveMaterialCheckQuestions.contains(check.questions.count), check.questions.first?.role == .gist,
              check.questions.contains(where: { $0.role == .detail }), check.questions.allSatisfy({ $0.role != nil }),
              let source = check.source else { return nil }
        switch (choice.edition.source, choice.rendition.content) {
        case let (.video(id), .clip(window)):
            guard let start = Int(exactly: window.start), let end = Int(exactly: window.end),
                  source.kind == "clip", source.ref == "clip:\(id):\(start)-\(end)" else { return nil }
        case let (.article(id), .article):
            guard source.kind == "article", source.ref == "article:\(id)" else { return nil }
        default: return nil
        }
        return check
    }

    @MainActor
    private func eligibleEdition(_ source: AdaptiveMaterialSource, scope: AdaptiveMaterialScope, now: Date) -> AdaptiveMaterialEdition? {
        guard scope.audience == .personal, let approved = edition(source, scope),
              approved.source == source, approved.target == scope.target,
              !approved.revision.isEmpty, !approved.approvalRevision.isEmpty, now < approved.expiresAt else { return nil }
        if let regions = approved.regions, scope.region.map(regions.contains) != true { return nil }
        return approved
    }

    private func choose(_ candidates: [AdaptiveMaterialRendition], edition: AdaptiveMaterialEdition,
                        scope: AdaptiveMaterialScope, needs: Set<String>) -> AdaptiveMaterialChoice? {
        let ready = candidates.filter { $0.levels.contains(scope.level) && !$0.id.isEmpty && Tuning.adaptiveMaterialQualityRange.contains($0.quality) }
        guard Set(ready.map(\.id)).count == ready.count,
              let strongest = ready.sorted(by: Self.stronger).first else { return nil }
        // Keep the editorially strong baseline when none of the comparable renditions address an evidenced gap.
        let ranked = ready.filter { $0.quality >= strongest.quality - Tuning.adaptiveMaterialComparableQualityMargin }.map { candidate in
            (candidate, candidate.concepts.intersection(needs).sorted())
        }
        guard let best = ranked.sorted(by: { a, b in
            a.1.count == b.1.count ? Self.stronger(a.0, b.0) : a.1.count > b.1.count
        }).first else { return nil }
        return AdaptiveMaterialChoice(edition: edition, rendition: best.0, scope: scope, matchedConcepts: best.1)
    }

    private nonisolated static func stronger(_ a: AdaptiveMaterialRendition, _ b: AdaptiveMaterialRendition) -> Bool {
        a.quality == b.quality ? a.id < b.id : a.quality > b.quality
    }

    nonisolated static func articleDigest(_ article: NewsArticle) -> String {
        digest([article.title, article.body, article.level.rawValue, article.source, article.url ?? "",
                article.okiriSummaryOutlet ?? "", article.publishedAt.map { String($0.timeIntervalSince1970.bitPattern) } ?? ""])
    }

    nonisolated static func captionDigest(_ segments: [TranscriptSegment]) -> String {
        digest(segments.flatMap { [String($0.start.bitPattern), String($0.duration.bitPattern), $0.text] })
    }

    nonisolated static func checkKey(itemID: String, choice: AdaptiveMaterialChoice) -> String {
        let binding = digest([choice.edition.revision, choice.edition.approvalRevision, choice.edition.sourceDigest,
                              choice.rendition.id, choice.scope.target, choice.scope.native, choice.scope.level.rawValue])
        return "prepared:\(itemID):\(binding)"
    }

    private nonisolated static func digest(_ parts: [String]) -> String {
        SHA256Hex.hex(Array(parts.map { "\($0.utf8.count):\($0)" }.joined().utf8))
    }
}
