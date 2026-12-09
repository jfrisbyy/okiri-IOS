//
//  Comprehensibility.swift
//  Okiri
//
//  FE-6 (build plan §2.4 items 2–3; vocabulary plan §3.4; owner decisions of
//  8 December 2026): how comprehensible, and how useful for vocabulary, an item
//  is for this learner, from its lexical profile (opaque lemma ids, counts and
//  bands: FE-5) and the learner's `VocabularySnapshot`.
//
//   • coverage c = Σ count·P(known) / Σ count — the EXPECTED known-word coverage.
//     P(known) is the vocabulary model's probability (prior from band and level,
//     updated by graded evidence and taps), so a band the learner half knows
//     counts half, instead of the plan's all-or-nothing "assumed known" cut. A
//     proven word counts 1. Band-8 lemmas whose surface form is in the title count
//     as known (names);
//   • f(c) on the support tier's window, shifted by the difficulty tolerance τ;
//   • the §2.4 coverage class and the 8 December comprehension zone;
//   • u_new, u_learning, u_core and Learning(u,i);
//   • the pre-teach pick for beginners, and the stretch item's 1–3 path targets.
//
//  Everything here is an estimate for SELECTION. Nothing is shown to the learner
//  as a score (owner decision: no "you understood N%" claims).
//
//  Pure; no language is named (`ios/tools/language_lint.py` scans this file).
//

import Foundation

nonisolated enum Comprehensibility {
    // MARK: Context

    /// The shared coverage windows (§2.4 table) for a support tier, unless the
    /// language overrides them (`TargetLanguageConfig.coverageWindows`).
    static func window(for support: SubtitleSupport, config: TargetLanguageConfig) -> CoverageWindow {
        config.coverageWindows?[support] ?? Tuning.feedCoverageWindows[support] ?? Tuning.feedCoverageWindowFallback
    }

    /// The window shifted by tolerance τ: a learner who tolerates harder items
    /// (τ > 0) has every edge moved down by τ.
    static func shifted(_ window: CoverageWindow, tolerance: Double) -> CoverageWindow {
        let t = clampTolerance(tolerance)
        return CoverageWindow(plateauLow: window.plateauLow - t, plateauHigh: window.plateauHigh - t,
                              zeroAt: window.zeroAt - t, valueAtFullCoverage: window.valueAtFullCoverage)
    }

    static func clampTolerance(_ tolerance: Double) -> Double {
        min(Tuning.feedDifficultyToleranceMax, max(-Tuning.feedDifficultyToleranceMax, tolerance))
    }

    /// The context for a learner at `level` in `config`: the language's default
    /// support at that level (day one = the lowest level's), unless the item will be
    /// shown with other support.
    static func context(config: TargetLanguageConfig, level: CEFRLevel?, support: SubtitleSupport? = nil,
                        tolerance: Double = 0, coreBand: Int? = nil) -> ComprehensionContext {
        let tier = support ?? config.support(for: level)?.subtitles ?? .dual
        let t = clampTolerance(tolerance)
        return ComprehensionContext(languageCode: config.code, level: level, support: tier,
                                    window: shifted(window(for: tier, config: config), tolerance: t),
                                    tolerance: t, coreBandOverride: coreBand)
    }

    // MARK: Coverage

    /// Expected known-word coverage of a lexical profile; nil when the profile is
    /// missing, empty or malformed (the caller falls back to the band).
    static func coverage(lex: FeedLexProfile?, snapshot: VocabularySnapshot, title: String? = nil) -> Double? {
        guard let lex, lex.isWellFormed, lex.tokenCount > 0 else { return nil }
        let names = nameLemmas(lex: lex, title: title)
        var known = 0.0
        for i in lex.lemmaIds.indices {
            let id = lex.lemmaIds[i]
            let p = names.contains(id) ? 1 : snapshot.knownProbability(lemmaId: id, band: lex.bands[i])
            known += Double(lex.counts[i]) * p
        }
        return known / Double(lex.tokenCount)
    }

    /// Lemmas of the open (rarest) band whose surface form appears in the title:
    /// names, which count as known (§2.4).
    static func nameLemmas(lex: FeedLexProfile, title: String?) -> Set<Int> {
        guard let title, !title.isEmpty else { return [] }
        let words = titleForms(title)
        guard !words.isEmpty else { return [] }
        let rareIds = Set(zip(lex.lemmaIds, lex.bands).filter { $0.1 >= Tuning.vocabNameMinBand }.map(\.0))
        guard !rareIds.isEmpty else { return [] }
        return Set(lex.forms.filter { rareIds.contains($0.value) && words.contains($0.key) }.map(\.value))
    }

    /// The lower-cased word forms of a title: runs of letters and digits.
    static func titleForms(_ title: String) -> Set<String> {
        var out = Set<String>()
        var current = ""
        for ch in title.lowercased() {
            if ch.isLetter || ch.isNumber {
                current.append(ch)
            } else if !current.isEmpty {
                out.insert(current)
                current = ""
            }
        }
        if !current.isEmpty { out.insert(current) }
        return out
    }

    // MARK: Fit, class, zone

    /// f(c): 0 at or below `zeroAt`, rising linearly to 1 on the plateau, then falling
    /// linearly to `valueAtFullCoverage` at c = 1 (§2.4).
    static func fit(coverage c: Double, window w: CoverageWindow) -> Double {
        if c <= w.zeroAt { return 0 }
        if c < w.plateauLow { return (c - w.zeroAt) / max(1e-9, w.plateauLow - w.zeroAt) }
        if c <= w.plateauHigh { return 1 }
        let over = min(1, (c - w.plateauHigh) / max(1e-9, 1 - w.plateauHigh))
        return 1 - over * (1 - w.valueAtFullCoverage)
    }

    /// The §2.4 coverage class on the window.
    static func coverageClass(coverage c: Double, window w: CoverageWindow) -> CoverageClass {
        if c > w.plateauHigh { return .easy }
        if c >= w.plateauLow { return .comfort }
        return fit(coverage: c, window: w) >= Tuning.feedStretchMinFit ? .stretch : .ineligible
    }

    /// The 8 December zone: comfort at ≥ `feedZoneComfortCoverage`, stretch at ≥
    /// `feedZoneStretchCoverage`, harder below; both thresholds shifted down by τ.
    static func zone(coverage c: Double, tolerance: Double = 0) -> ComprehensionZone {
        let t = clampTolerance(tolerance)
        if c >= Tuning.feedZoneComfortCoverage - t { return .comfort }
        if c >= Tuning.feedZoneStretchCoverage - t { return .stretch }
        return .harder
    }

    /// Fit from the item's band alone (no lexical profile): 1 at the learner's level,
    /// falling by `feedLevelFitFalloff` per level away; `feedUnknownLevelFit` when the
    /// band or the learner's level is unknown.
    static func levelFit(itemLevel: CEFRLevel?, learnerLevel: CEFRLevel?) -> Double {
        guard let itemLevel else { return Tuning.feedUnknownLevelFit }
        let learner = learnerLevel ?? CEFRLevel.A1
        return max(0, 1 - Double(abs(itemLevel.order - learner.order)) * Tuning.feedLevelFitFalloff)
    }

    // MARK: Vocabulary value

    /// `u_new`: expected unknown lemma TYPES at or below the frontier band (the "next
    /// words" an item exposes), ÷ `feedNewWordsCap`, capped at 1.
    static func newWords(lex: FeedLexProfile, snapshot: VocabularySnapshot) -> Double {
        let frontier = snapshot.frontierBand
        var unknown = 0.0
        for (id, band) in zip(lex.lemmaIds, lex.bands) where band <= frontier {
            unknown += 1 - snapshot.knownProbability(lemmaId: id, band: band)
        }
        return min(1, unknown / Double(max(1, Tuning.feedNewWordsCap)))
    }

    /// The learning lemmas the item contains.
    static func learningHits(lex: FeedLexProfile, snapshot: VocabularySnapshot) -> [Int] {
        lex.lemmaIds.filter { snapshot.learning.contains($0) }
    }

    /// `u_core`: unproven lemmas of the core band in the item ÷ `feedCoreWordsCap`
    /// (capped at 1), and those lemmas, most frequent in the item first.
    static func coreWords(lex: FeedLexProfile, snapshot: VocabularySnapshot, coreBand: Int) -> (value: Double, lemmaIds: [Int]) {
        let ids = zip(zip(lex.lemmaIds, lex.bands), lex.counts)
            .filter { $0.0.1 == coreBand && !snapshot.isProven($0.0.0) }
            .sorted { $0.1 != $1.1 ? $0.1 > $1.1 : $0.0.0 < $1.0.0 }
            .map { $0.0.0 }
        return (min(1, Double(ids.count) / Double(max(1, Tuning.feedCoreWordsCap))), ids)
    }

    /// Learning(u,i) = f·(base + w_new·u_new) + w_reinforce·u_learning + w_core·u_core (§2.4).
    static func learningValue(fit: Double, newWords: Double, reinforces: Bool, coreWords: Double) -> Double {
        fit * (Tuning.feedLearningFitBase + Tuning.feedLearningNewWordsWeight * newWords)
            + (reinforces ? Tuning.feedLearningReinforceWeight : 0)
            + Tuning.feedCoreWordWeight * coreWords
    }

    /// Likely-unknown lemmas at the frontier band or below, ordered by how often the
    /// item uses them (then lower band, then id): the candidates for pre-teaching and
    /// for a stretch item's highlighted path targets.
    static func frontierUnknowns(lex: FeedLexProfile, snapshot: VocabularySnapshot) -> [(id: Int, band: Int, count: Int)] {
        let frontier = snapshot.frontierBand
        var out: [(id: Int, band: Int, count: Int)] = []
        for i in lex.lemmaIds.indices where lex.bands[i] <= frontier && !snapshot.isProven(lex.lemmaIds[i]) {
            if snapshot.knownProbability(lemmaId: lex.lemmaIds[i], band: lex.bands[i]) < Tuning.vocabLikelyUnknownP {
                out.append((lex.lemmaIds[i], lex.bands[i], lex.counts[i]))
            }
        }
        return out.sorted { a, b in
            if a.count != b.count { return a.count > b.count }
            if a.band != b.band { return a.band < b.band }
            return a.id < b.id
        }
    }

    // MARK: The whole assessment

    /// Everything the scorer, composer and planner need about one item. With no
    /// usable lexical profile: f = `feedNoLexFitDiscount` × the band's level fit (or
    /// `feedUnknownLevelFit` with no band), no class or zone, no vocabulary value.
    static func assess(lex: FeedLexProfile?, itemLevel: CEFRLevel?, title: String? = nil,
                       snapshot: VocabularySnapshot, context: ComprehensionContext) -> ItemComprehension {
        guard snapshot.languageCode == context.languageCode, let lex,
              let c = coverage(lex: lex, snapshot: snapshot, title: title) else {
            let fit = itemLevel == nil
                ? Tuning.feedUnknownLevelFit
                : Tuning.feedNoLexFitDiscount * levelFit(itemLevel: itemLevel, learnerLevel: context.level)
            return ItemComprehension(coverage: nil, fit: fit, coverageClass: nil, zone: nil, newWords: 0,
                                     reinforcesLearning: false, coreWords: 0, unprovenCoreLemmaIds: [],
                                     learningLemmaIds: [], pathTargetLemmaIds: [],
                                     learningValue: learningValue(fit: fit, newWords: 0, reinforces: false, coreWords: 0))
        }
        let f = fit(coverage: c, window: context.window)
        let zone = zone(coverage: c, tolerance: context.tolerance)
        let u = newWords(lex: lex, snapshot: snapshot)
        let hits = learningHits(lex: lex, snapshot: snapshot)
        let reinforces = hits.count >= Tuning.feedLearningReinforceMinLemmas
        let core = coreWords(lex: lex, snapshot: snapshot, coreBand: context.coreBand(snapshot))
        let targets = zone == .stretch
            ? Array(frontierUnknowns(lex: lex, snapshot: snapshot).prefix(Tuning.feedStretchTargetsMax).map(\.id))
            : []
        return ItemComprehension(coverage: c, fit: f, coverageClass: coverageClass(coverage: c, window: context.window),
                                 zone: zone, newWords: u, reinforcesLearning: reinforces, coreWords: core.value,
                                 unprovenCoreLemmaIds: core.lemmaIds, learningLemmaIds: hits,
                                 pathTargetLemmaIds: targets,
                                 learningValue: learningValue(fit: f, newWords: u, reinforces: reinforces, coreWords: core.value))
    }

    // MARK: Pre-teach (beginners)

    /// Whether a learner at `level` gets pre-taught key words (day one counts as the
    /// lowest level).
    static func preTeaches(level: CEFRLevel?) -> Bool {
        (level ?? CEFRLevel.A1).order <= Tuning.preTeachMaxLevel.order
    }

    /// Up to `preTeachWordsPerClip` key words to teach before a clip (vocabulary plan
    /// §3.4): likely unknown, at or below the frontier band, the clip's most used
    /// first. Each comes with the clip's own surface form (shortest, then
    /// alphabetical, for determinism). Empty above `preTeachMaxLevel`, or without a
    /// usable profile.
    static func preTeach(lex: FeedLexProfile?, snapshot: VocabularySnapshot, level: CEFRLevel?) -> [PreTeachWord] {
        guard preTeaches(level: level), let lex, lex.isWellFormed else { return [] }
        var formsById: [Int: String] = [:]
        for (form, id) in lex.forms {
            if let current = formsById[id], (current.count, current) <= (form.count, form) { continue }
            formsById[id] = form
        }
        return frontierUnknowns(lex: lex, snapshot: snapshot)
            .compactMap { w in formsById[w.id].map { PreTeachWord(lemmaId: w.id, band: w.band, form: $0) } }
            .prefix(Tuning.preTeachWordsPerClip).map { $0 }
    }
}
