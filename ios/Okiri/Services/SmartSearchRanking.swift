//
//  SmartSearchRanking.swift
//  Okiri
//
//  One combined results page, not tabs (docs/redesign-pass3-notes.md): every
//  source's rows are merged into ONE list by relevance, the strongest content row
//  becomes the large "Best match", and "All results ▾" narrows the list to one
//  kind. Pure and deterministic, so the same inputs always draw the same page.
//
//  A row's score is the sum of three parts (weights in Tuning, MARK: Smart search):
//    • how well its title covers the query's words (folded: case and accents ignored);
//    • its kind's weight for the intent (a topic search favours videos and web pages,
//      a concept search lessons, a saved word the Library);
//    • its place in its own source's list, `rankWeight / (1 + rank)`: each source
//      already ranked its own results, and that order is kept as a signal.
//  Ties break by kind order, then source rank, then id, so the order never wobbles.
//
//  Sources answer at different speeds (instant on-device rows first, web last).
//  `merge` is called again as each arrives; the Best match is decided once and kept
//  (`SmartSearchPage.lockBestMatch`), so the hero never jumps when web rows land.
//

import Foundation

nonisolated enum SmartSearchRanking {
    /// The service supplies approved tags and relevance order. Exact source names may
    /// move ahead of other content, and stable typed identities keep equal labels separate.
    static func catalogue(_ hits: [SmartSearchCatalogueHit], query: String? = nil) -> [SmartSearchCatalogueHit] {
        var seen = Set<SmartSearchCatalogueTarget>()
        let unique = hits.filter { seen.insert($0.target).inserted }
        let folded = query.map(SmartSearchText.fold)
        let tags = unique.filter { $0.kind == .tag }
        let other = unique.filter { $0.kind != .tag }
        guard let folded, !folded.isEmpty else { return tags + other }
        let exact = other.filter { $0.kind == .source && SmartSearchText.fold($0.title) == folded }
        let exactTargets = Set(exact.map(\.target))
        return tags + exact + other.filter { !exactTargets.contains($0.target) }
    }

    /// 0…1: the share of the query's words found in the title (a word matches a title
    /// word it equals or starts), plus a bonus when the whole query appears as a phrase.
    static func textMatch(title: String, query: String) -> Double {
        let q = SmartSearchText.tokens(query).filter { $0.count >= 2 }
        guard !q.isEmpty else { return 0 }
        let words = SmartSearchText.tokens(title)
        guard !words.isEmpty else { return 0 }
        let hits = q.filter { token in words.contains { $0 == token || ($0.hasPrefix(token) && token.count >= 3) } }.count
        let coverage = Double(hits) / Double(q.count)
        let phrase = SmartSearchText.fold(title).contains(q.joined(separator: " ")) ? Tuning.smartSearchPhraseBonus : 0
        return min(1, coverage * (1 - Tuning.smartSearchPhraseBonus) + phrase)
    }

    /// The kind's weight for an intent.
    static func kindWeight(_ kind: SmartSearchKind, intent: SmartSearchIntent) -> Double {
        let base = Tuning.smartSearchTopicKindWeights[kind.rawValue] ?? 0
        return intent.boostedKind == kind ? base + Tuning.smartSearchIntentKindBoost : base
    }

    static func score(_ row: SmartSearchResult, query: String, intent: SmartSearchIntent) -> Double {
        Tuning.smartSearchTextWeight * textMatch(title: row.title, query: query)
            + kindWeight(row.kind, intent: intent)
            + Tuning.smartSearchRankWeight / Double(1 + max(0, row.sourceRank))
    }

    /// Every source's rows as one list: duplicates (same id, or the same page or video
    /// from two sources) kept once — the copy that scores higher — then ordered by score.
    static func merge(_ sources: [[SmartSearchResult]], query: String, intent: SmartSearchIntent) -> [SmartSearchResult] {
        var byKey: [String: (row: SmartSearchResult, score: Double)] = [:]
        var seenIds = Set<String>()
        for row in sources.joined() {
            guard seenIds.insert(row.id).inserted else { continue }
            let s = score(row, query: query, intent: intent)
            if let existing = byKey[row.dedupeKey], existing.score >= s { continue }
            byKey[row.dedupeKey] = (row, s)
        }
        let order = Dictionary(uniqueKeysWithValues: SmartSearchKind.allCases.enumerated().map { ($1, $0) })
        return byKey.values.sorted { a, b in
            if a.score != b.score { return a.score > b.score }
            let ka = order[a.row.kind] ?? 0, kb = order[b.row.kind] ?? 0
            if ka != kb { return ka < kb }
            if a.row.sourceRank != b.row.sourceRank { return a.row.sourceRank < b.row.sourceRank }
            return a.row.id < b.row.id
        }.map { $0.row }
    }

    /// The large "Best match": the highest-ranked content row with a picture, else the
    /// highest-ranked content row, else nothing (a page of only lessons has no hero).
    static func bestMatch(_ ranked: [SmartSearchResult]) -> SmartSearchResult? {
        ranked.first { $0.kind.isContent && $0.thumbnailUrl != nil } ?? ranked.first { $0.kind.isContent }
    }

    /// The kinds present, in the filter's fixed order (the "All results ▾" menu).
    static func filterKinds(_ ranked: [SmartSearchResult]) -> [SmartSearchKind] {
        let present = Set(ranked.map(\.kind))
        return SmartSearchKind.allCases.filter { present.contains($0) }
    }

    /// The list under the Best match: everything else, narrowed to one kind when a filter is on.
    /// With a filter on, the Best match joins the list when it is of that kind.
    static func rows(_ ranked: [SmartSearchResult], bestMatchId: String?, filter: SmartSearchKind?) -> [SmartSearchResult] {
        if let filter { return ranked.filter { $0.kind == filter } }
        return ranked.filter { $0.id != bestMatchId }
    }
}

/// The on-device sources: the Library (saved words, phrases and clips) and the lessons
/// (authored concepts). Instant, so they render before any network source answers.
nonisolated enum SmartSearchLocal {
    /// Whether a text matches the query well enough to list: the same words, or most of them.
    static func matches(_ text: String, query: String) -> Bool {
        let a = SmartSearchText.fold(text), b = SmartSearchText.fold(query)
        guard !a.isEmpty, !b.isEmpty else { return false }
        return a == b || SmartSearchRanking.textMatch(title: text, query: query) >= Tuning.smartSearchLocalMinMatch
    }

    /// Library rows: words and phrases the learner has met whose word or meaning matches,
    /// then saved clips whose title matches. Exact word matches first.
    static func library(query: String, cards: [GapItem], clips: [SavedFeedItem],
                        limit: Int = Tuning.smartSearchMaxOnDevice) -> [SmartSearchResult] {
        let folded = SmartSearchText.fold(query)
        let words = cards.filter { LibraryCatalog.hasMet($0) && (matches($0.frenchWord, query: query) || matches($0.englishTranslation, query: query)) }
            .sorted { a, b in
                let ea = SmartSearchText.fold(a.frenchWord) == folded, eb = SmartSearchText.fold(b.frenchWord) == folded
                if ea != eb { return ea }
                return a.frenchWord.count != b.frenchWord.count ? a.frenchWord.count < b.frenchWord.count : a.id < b.id
            }
        var out: [SmartSearchResult] = []
        for card in words.prefix(max(0, limit)) {
            out.append(SmartSearchResult(
                id: "library:\(card.id)", kind: .library, title: card.frenchWord,
                detail: SmartSearchText.detail([card.englishTranslation, card.isMastered ? "Mastered" : "Saved"]),
                target: .libraryWord(word: card.frenchWord), sourceRank: out.count))
        }
        for clip in clips where matches(clip.title, query: query) && out.count < max(0, limit) {
            out.append(SmartSearchResult(
                id: "clip:\(clip.id)", kind: .library, title: clip.title,
                detail: SmartSearchText.detail([clip.creator, "Saved clip"]), thumbnailUrl: clip.thumbnailUrl,
                target: .savedClip(id: clip.id), sourceRank: out.count, fallbackTopic: clip.topic))
        }
        return out
    }

    /// Lesson rows: authored concepts whose name or summary matches; the concept the
    /// query names (a concept intent) first.
    static func lessons(query: String, concepts: [LibraryConcept], intent: SmartSearchIntent,
                        limit: Int = Tuning.smartSearchMaxOnDevice) -> [SmartSearchResult] {
        var named: String? = nil
        if case .concept(let id) = intent { named = id }
        let hits = concepts.filter { $0.id == named || matches($0.name, query: query) || matches($0.summary, query: query) }
            .sorted { a, b in
                if (a.id == named) != (b.id == named) { return a.id == named }
                let sa = SmartSearchRanking.textMatch(title: a.name, query: query)
                let sb = SmartSearchRanking.textMatch(title: b.name, query: query)
                return sa != sb ? sa > sb : a.id < b.id
            }
        return hits.prefix(max(0, limit)).enumerated().map { i, c in
            SmartSearchResult(id: "lesson:\(c.id)", kind: .lesson, title: c.name,
                              detail: SmartSearchText.detail([c.level.rawValue, c.statusLine]),
                              target: .lesson(conceptId: c.id), sourceRank: i)
        }
    }
}

/// The page as the screen draws it: merged rows, a Best match that is decided once,
/// and the filter. Value type; `SmartSearchModel` holds one and replaces it per update.
nonisolated struct SmartSearchPage: Hashable, Sendable {
    var query: String
    var intent: SmartSearchIntent
    /// Each source's rows by source name, as they arrived.
    private(set) var sources: [String: [SmartSearchResult]] = [:]
    /// Merged and ranked.
    private(set) var ranked: [SmartSearchResult] = []
    /// The Best match, once decided.
    private(set) var bestMatch: SmartSearchResult? = nil
    /// True once the Best match may no longer change.
    private(set) var bestMatchLocked = false
    var filter: SmartSearchKind? = nil

    init(query: String, intent: SmartSearchIntent) {
        self.query = query
        self.intent = intent
    }

    /// A source answered: re-merge. The Best match follows the ranking until locked.
    mutating func receive(_ rows: [SmartSearchResult], from source: String) {
        sources[source] = rows
        ranked = SmartSearchRanking.merge(sources.keys.sorted().map { sources[$0] ?? [] }, query: query, intent: intent)
        if !bestMatchLocked {
            bestMatch = SmartSearchRanking.bestMatch(ranked)
        } else if let current = bestMatch, !ranked.contains(where: { $0.id == current.id }) {
            bestMatch = nil
        }
    }

    /// Keep the Best match from now on (called once the fast sources have answered),
    /// so slower rows join the list without replacing the hero. A page with no hero yet
    /// stays open to the first content row that arrives.
    mutating func lockBestMatch() {
        if bestMatch == nil { bestMatch = SmartSearchRanking.bestMatch(ranked) }
        bestMatchLocked = bestMatch != nil
    }

    /// The rows under the Best match.
    var rows: [SmartSearchResult] {
        SmartSearchRanking.rows(ranked, bestMatchId: bestMatch?.id, filter: filter)
    }

    /// The kinds the filter offers.
    var filterKinds: [SmartSearchKind] { SmartSearchRanking.filterKinds(ranked) }

    /// Every row the page holds (for the result count and the taste signal), Best match first.
    var shown: [SmartSearchResult] {
        guard let bestMatch else { return ranked }
        return [bestMatch] + ranked.filter { $0.id != bestMatch.id }
    }
}
