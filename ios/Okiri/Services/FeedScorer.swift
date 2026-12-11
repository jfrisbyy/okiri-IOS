//
//  FeedScorer.swift
//  Okiri
//
//  FE-10 (build plan §2.4): the value-model scorer. For one learner and one
//  content candidate (Short, clip or news) it predicts what the learner will do
//  and turns that into a value, every term named:
//
//    V = w_c·P̂c + w_l·P̂l + w_s·P̂s + w_sh·P̂sh − w_k·P̂k − w_n·P̂n     (engagement)
//      + w_L · Learning(u,i)                                         (learning value)
//      + w_f · Fresh(i)                                              (freshness)
//      + w_x · 1[an exploration slot and an explore candidate]       (FE-11's slots)
//      + the target-audio bonus (direct-path fallback cards only)
//      − w_load · |P̂hard − budget|                                    (load)
//
//   • The load term serves the 85% rule: a card holding many words the learner
//     likely does not know draws many word taps (a "hard" card, which the flow
//     controller books as a failure) even at a good token coverage. P̂hard is a
//     logistic in the expected unknown word TYPES (Σ 1 − P(known) over the
//     item's lemmas, names counted known), so a beginner gets short, simple
//     items first. The budget is the 85% rule's: `feedValueLoadBudget`, moved by
//     the session's success so far (above 85% it grows, below it shrinks), so a
//     learner who cruises gets denser items and one who struggles lighter ones.
//   • Taste comes from FE-9 through `TasteScoring` (TasteContract.swift): topic
//     taste on the tree (long-term, session and profile layers), creator or
//     outlet affinity (1 while followed), format affinity, the music appetite on
//     music items, and "near blocked". Without a snapshot the level-1 view
//     (`FeedTaste.affinity(for:)`) stands in.
//   • Comprehensibility comes from FE-6: `Comprehensibility.assess` on ONE
//     `VocabularySnapshot` per recompose gives f(c), the coverage class, the
//     8 December zone and Learning(u,i). f enters the engagement predictions
//     (β_fit·(2f − 1)) and the learning value; it is an internal estimate for
//     choosing content and is never shown as a score.
//   • Engagement priors are the server's smoothed rates for the learner's band
//     (`FeedItem.priors`), shrunk toward the device defaults per kind while the
//     server's evidence is thin.
//   • Freshness: news decays with a half-life in hours, videos linearly over a
//     horizon in days, an unknown date gets `feedUnknownFreshness`.
//
//  Every weight is in `Tuning` (MARK "Feed engine v1 — value model (FE-10)") and
//  can be overridden by the server's `ranker_config` through `RankerConfig`
//  (validated and clamped). Pure and deterministic: no randomness here (the
//  ranker's seeded jitter only breaks ties). View-free.
//

import Foundation

// MARK: - Output

/// The engagement predictions for one candidate (each 0…1).
nonisolated struct FeedPredictions: Hashable, Sendable {
    /// P̂c: watched or read to the end.
    let complete: Double
    /// P̂l, P̂s, P̂sh: liked, saved, shared.
    let like: Double
    let save: Double
    let share: Double
    /// P̂k: fast skip.
    let fastSkip: Double
    /// P̂n: "not interested".
    let notInterested: Double
    /// P̂hard: a "hard" card (many word taps, the flow controller's failure), from the
    /// expected unknown word types (the load); `feedValueLoadUnknown` without a profile.
    var hard: Double = Tuning.feedValueLoadUnknown
}

/// The named parts of V (for logging, the "why" line and tests).
nonisolated enum FeedValueTerm: String, CaseIterable, Hashable, Sendable {
    /// Engagement value from the predictions.
    case engagement
    /// The part of engagement that taste (topic, creator, format, music) adds over a
    /// taste-neutral item with the same priors and fit.
    case taste
    /// w_L · Learning(u,i).
    case learning
    /// w_L · the comprehensibility part of Learning (f · (base + w_new · u_new)).
    case comprehension
    /// w_L · the reinforcement part (the item holds words being learned).
    case reinforcement
    /// w_L · the core-word part (unproven words of the core band).
    case coreWords
    /// w_f · Fresh(i).
    case freshness
    /// w_x on an exploration slot.
    case exploration
    /// The target-audio bonus (fallback cards only; pool items are all target-language).
    case audio
    /// −w_load · |P̂hard − budget|: the value lost by a card's chance of being "hard" away
    /// from the session's failure budget (the 85% rule).
    case load
}

/// One candidate's value: the total, each named term, the predictions behind it,
/// and what FE-6 and FE-9 said about the item.
nonisolated struct FeedValue: Hashable, Sendable {
    let total: Double
    let terms: [FeedValueTerm: Double]
    let predictions: FeedPredictions
    let comprehension: ItemComprehension
    /// The 8 December zone as the flow controller reads it (nil: no lexical profile;
    /// the level stub is the composer's fallback).
    var zone: FeedSlotZone? { comprehension.zone.map(FeedSlotZone.init) }
    let taste: TasteScore
    let reason: FeedReason
    /// Engine v3 (the decision log): the expected unknown word types P̂hard was read from
    /// (nil without a lexical profile). An estimate, never the words themselves.
    var unknownTypes: Double? = nil

    func term(_ t: FeedValueTerm) -> Double { terms[t] ?? 0 }
}

// MARK: - Inputs

/// Everything the scorer reads, built ONCE per recompose (build plan §2.6): the
/// taste snapshot, the vocabulary snapshot and its comprehension context, the
/// coefficients, and where lexical profiles come from when a card has none.
nonisolated struct FeedScoringInputs: Sendable {
    /// FE-9's read-only taste (nil: the level-1 view of `FeedRankContext.taste`).
    var taste: (any TasteScoring)?
    /// The topic tree taste resolves nodes against.
    var tree: FeedTopicTree
    /// FE-6's snapshot (nil: the level prior of the context's language and level).
    var vocabulary: VocabularySnapshot?
    /// The comprehension context (nil: the language's support at the learner's level, τ = 0).
    var comprehension: ComprehensionContext?
    /// Item id → lexical profile, for cards that do not carry their own `lex`.
    var profiles: [String: FeedLexProfile]
    /// The coefficients (Tuning, or the server's validated override).
    var config: RankerConfig
    /// The flow controller's recent success rate (FE-12), nil before it has one: it
    /// moves the load budget toward the 85% rule.
    var flowSuccess: Double?
    /// FE-11: per-item comprehension for this vocabulary basis, shared by the recomposes
    /// that read the same snapshot and context (a swipe moves taste, not the basis).
    var comprehensionCache: FeedComprehensionCache? = nil

    init(taste: (any TasteScoring)? = nil, tree: FeedTopicTree = .empty, vocabulary: VocabularySnapshot? = nil,
         comprehension: ComprehensionContext? = nil, profiles: [String: FeedLexProfile] = [:],
         config: RankerConfig = .tuning, flowSuccess: Double? = nil) {
        self.taste = taste
        self.tree = tree
        self.vocabulary = vocabulary
        self.comprehension = comprehension
        self.profiles = profiles
        self.config = config
        self.flowSuccess = flowSuccess
    }
}

// MARK: - Scorer

nonisolated struct FeedScorer: Sendable {
    let level: CEFRLevel
    let now: Date
    let language: FeedLanguage
    /// "Stretch me": the band fallback aims one level up.
    let stretch: Bool
    /// The level-1 view of taste (used when `taste` is nil).
    let legacyTaste: FeedTaste
    let taste: (any TasteScoring)?
    let tree: FeedTopicTree
    let snapshot: VocabularySnapshot
    let comprehension: ComprehensionContext
    let profiles: [String: FeedLexProfile]
    let config: RankerConfig
    /// The share of cards that may be "hard" this compose (the 85% rule's failure budget).
    let loadBudget: Double
    /// FE-11: the basis's per-item comprehension cache (nil: computed each time).
    let comprehensionCache: FeedComprehensionCache?

    /// One scorer per recompose: the snapshots are taken (or derived) here, once.
    /// `needsVocabulary` false (no candidate carries a lexical profile) skips deriving
    /// the level prior when none was given: nothing would read it.
    init(context: FeedRankContext, inputs: FeedScoringInputs? = nil, needsVocabulary: Bool = true) {
        let inputs = inputs ?? context.scoring ?? FeedScoringInputs()
        level = context.level
        now = context.now
        language = context.language
        stretch = context.taste.stretch
        legacyTaste = context.taste
        taste = inputs.taste
        tree = inputs.tree
        if let scopedContext = inputs.comprehension, scopedContext.languageCode == language.code {
            comprehension = scopedContext
        } else {
            comprehension = Comprehensibility.context(config: language, level: level)
        }
        if let vocabulary = inputs.vocabulary, vocabulary.languageCode == language.code {
            snapshot = vocabulary
        } else if needsVocabulary {
            snapshot = VocabularySnapshot.prior(config: language, level: comprehension.level)
        } else {
            snapshot = VocabularySnapshot(languageCode: language.code, day: 0, level: comprehension.level, bandKnown: [0],
                                          trackedKnown: [:], proven: [], learningLemmaIds: [])
        }
        profiles = inputs.profiles
        config = inputs.config
        loadBudget = Self.loadBudget(flowSuccess: inputs.flowSuccess, config: inputs.config)
        comprehensionCache = inputs.comprehensionCache
    }

    /// The failure budget a card's P̂hard is aimed at: the config's budget
    /// (`feedValueLoadBudget`), plus its gain × (success − the 85% target), within
    /// 0…`feedValueLoadBudgetMax`.
    static func loadBudget(flowSuccess: Double?, config: RankerConfig = .tuning) -> Double {
        let base = config.loadBudget
        guard let rate = flowSuccess, rate.isFinite else { return base }
        let moved = base + config.loadBudgetGain * (rate - Tuning.feedFlowTargetSuccess)
        return min(Tuning.feedValueLoadBudgetMax, max(0, moved))
    }

    // MARK: Parts

    static func sigmoid(_ x: Double) -> Double { 1 / (1 + exp(-x)) }

    static func logit(_ p: Double) -> Double {
        let q = min(1 - Tuning.feedValueProbabilityFloor, max(Tuning.feedValueProbabilityFloor, p))
        return log(q / (1 - q))
    }

    /// The device's default rates for a kind (no server prior yet).
    static func defaultPriors(_ kind: FeedKind) -> FeedItemPriors {
        let i = kind == .news ? 2 : (kind == .clip ? 1 : 0)
        return FeedItemPriors(complete: Tuning.feedPriorComplete[i], like: Tuning.feedPriorLike[i],
                              save: Tuning.feedPriorSave[i], share: Tuning.feedPriorShare[i],
                              fastSkip: Tuning.feedPriorSkip[i], notInterested: Tuning.feedPriorNotInterested[i], n: 0)
    }

    /// The server's smoothed rates shrunk toward the device defaults by evidence:
    /// weight n / (n + `feedPriorShrinkEvidence`) on the server's.
    static func priors(for item: FeedItem) -> FeedItemPriors {
        let base = defaultPriors(item.kind)
        guard let p = item.priors, p.n > 0 else { return base }
        let w = Double(p.n) / (Double(p.n) + max(0, Tuning.feedPriorShrinkEvidence))
        func mix(_ server: Double, _ device: Double) -> Double {
            server.isFinite ? w * min(1, max(0, server)) + (1 - w) * device : device
        }
        return FeedItemPriors(complete: mix(p.complete, base.complete), like: mix(p.like, base.like),
                              save: mix(p.save, base.save), share: mix(p.share, base.share),
                              fastSkip: mix(p.fastSkip, base.fastSkip),
                              notInterested: mix(p.notInterested, base.notInterested), n: p.n)
    }

    /// Fresh(i) (§2.4 item 5): news exp(−age / half-life), videos linear over the
    /// horizon, an unknown date `feedUnknownFreshness`.
    static func freshness(_ item: FeedItem, now: Date) -> Double {
        guard let published = item.publishedAt else { return Tuning.feedUnknownFreshness }
        let hours = max(0, now.timeIntervalSince(published)) / 3_600
        if item.kind == .news {
            let half = Tuning.feedNewsFreshHalfLifeHours
            return half > 0 ? exp(-hours * log(2) / half) : 0
        }
        let horizon = Tuning.feedVideoFreshHorizonDays
        return horizon > 0 ? max(0, 1 - (hours / 24) / horizon) : 0
    }

    /// The item's lexical profile: its own, else the recompose's map.
    func lex(for item: FeedItem) -> FeedLexProfile? {
        if let own = item.lex, !own.lemmaIds.isEmpty, own.isWellFormed { return own }
        guard let supplied = profiles[item.id], !supplied.lemmaIds.isEmpty, supplied.isWellFormed else { return nil }
        return supplied
    }

    /// The load: expected unknown word types in the item (Σ 1 − P(known) over its
    /// lemma types; names in the title count as known).
    static func expectedUnknownTypes(lex: FeedLexProfile, snapshot: VocabularySnapshot, title: String?) -> Double {
        let names = Comprehensibility.nameLemmas(lex: lex, title: title)
        var unknown = 0.0
        for (id, band) in zip(lex.lemmaIds, lex.bands) where !names.contains(id) {
            unknown += 1 - snapshot.knownProbability(lemmaId: id, band: band)
        }
        return unknown
    }

    /// P̂hard from the load (nil load: no profile).
    func hardProbability(load: Double?) -> Double {
        guard let load else { return Tuning.feedValueLoadUnknown }
        return Self.sigmoid(config.loadSlope * (load - config.loadFreeTypes))
    }

    /// FE-6's assessment of the item for this learner, with the zone read relative to
    /// the support tier (`FeedScorer.zone`). Without a lexical profile: the band
    /// fallback against the learner's level (one level up with "Stretch me"),
    /// discounted by `feedNoLexFitDiscount`; `feedUnknownLevelFit` with no band.
    func assess(_ item: FeedItem) -> ItemComprehension {
        guard let lex = lex(for: item) else {
            var fit = Tuning.feedUnknownLevelFit
            if let itemLevel = item.level {
                let target = min(CEFRLevel.allCases.count - 1, level.order + (stretch ? Tuning.feedStretchLevelOffset : 0))
                fit = Tuning.feedNoLexFitDiscount * max(0, 1 - Double(abs(itemLevel.order - target)) * Tuning.feedLevelFitFalloff)
            }
            return ItemComprehension(coverage: nil, fit: fit, coverageClass: nil, zone: nil, newWords: 0,
                                     reinforcesLearning: false, coreWords: 0, unprovenCoreLemmaIds: [],
                                     learningLemmaIds: [], pathTargetLemmaIds: [],
                                     learningValue: Comprehensibility.learningValue(fit: fit, newWords: 0,
                                                                                    reinforces: false, coreWords: 0))
        }
        let base = Comprehensibility.assess(lex: lex, itemLevel: item.level, title: item.title,
                                            snapshot: snapshot, context: comprehension)
        guard let c = base.coverage else { return base }
        let zone = Self.zone(coverage: c, context: comprehension, language: language)
        guard zone != base.zone else { return base }
        let targets = zone == .stretch
            ? Array(Comprehensibility.frontierUnknowns(lex: lex, snapshot: snapshot).prefix(Tuning.feedStretchTargetsMax).map(\.id))
            : []
        return ItemComprehension(coverage: base.coverage, fit: base.fit, coverageClass: base.coverageClass, zone: zone,
                                 newWords: base.newWords, reinforcesLearning: base.reinforcesLearning,
                                 coreWords: base.coreWords, unprovenCoreLemmaIds: base.unprovenCoreLemmaIds,
                                 learningLemmaIds: base.learningLemmaIds, pathTargetLemmaIds: targets,
                                 learningValue: base.learningValue)
    }

    /// The 8 December zone, read relative to the support the item is shown with. The
    /// owner's thresholds (comfort about 95%+, stretch 85–95%: `feedZoneComfortCoverage`,
    /// `feedZoneStretchCoverage`) are for target-language-only viewing; a support tier
    /// whose comfortable window starts lower (native subtitles, native on tap: the §2.4
    /// table) moves both down by the same amount (× `feedZoneSupportShiftShare`), so a
    /// subtitled beginner's comfort is what they follow comfortably WITH that support.
    /// τ is already in the context's window. Never shown to the learner as a score.
    static func zone(coverage c: Double, context: ComprehensionContext, language: FeedLanguage) -> ComprehensionZone {
        let reference = Comprehensibility.window(for: .target, config: language)
        // Engine audit C9: the gap is positive for a lower-support window and equals τ on the
        // target-only tier. A negative τ (a learner who wants easier items) must tighten both
        // thresholds there too, so a negative gap is kept, but only as far as τ explains it.
        let gap = reference.plateauLow - context.window.plateauLow
        let shift = (gap >= 0 ? gap : max(gap, min(0, context.tolerance))) * max(0, Tuning.feedZoneSupportShiftShare)
        if c >= Tuning.feedZoneComfortCoverage - shift { return .comfort }
        if c >= Tuning.feedZoneStretchCoverage - shift { return .stretch }
        return .harder
    }

    /// FE-9's taste of the item, or the level-1 stand-in.
    func tasteScore(_ item: FeedItem) -> TasteScore {
        if let taste {
            // FE-11: an item's features never change; the basis cache keeps them across swipes.
            if let features = comprehensionCache?.features(item.id) { return taste.score(features) }
            let features = TasteItemFeatures(item: item, tree: tree)
            comprehensionCache?.storeFeatures(item.id, features)
            return taste.score(features)
        }
        var s = TasteScore()
        let a = min(1, max(-1, legacyTaste.affinity(for: item.topic)))
        s.longTerm = a
        s.combined = a
        return s
    }

    // MARK: Predictions

    /// §2.4 item 4: heuristic logistic models over the priors, taste and fit.
    func predict(_ item: FeedItem, taste t: TasteScore, fit: Double) -> FeedPredictions {
        let c = config
        let p = Self.priors(for: item)
        let fitTerm = 2 * min(1, max(0, fit)) - 1
        let source = item.origin?.source ?? ""
        let sourceBias = c.sourceBias[source] ?? 0
        let tasteLogit = c.betaAffinity * t.combined + c.betaCreator * t.creator + c.betaFormat * t.format
            + c.betaMusic * t.music
        let near = t.nearBlocked ? 1.0 : 0.0
        // Engine v3: this learner's own correction to P(complete), learned from the cards
        // they left (`FeedCalibration`; 0 until then, and bounded).
        let calibration = legacyTaste.calibration.logit(for: item.kind)
        return FeedPredictions(
            complete: Self.sigmoid(Self.logit(p.complete) + tasteLogit + c.betaFit * fitTerm + sourceBias + calibration),
            like: Self.sigmoid(Self.logit(p.like) + c.betaAffinity * t.combined + c.betaCreator * t.creator),
            save: Self.sigmoid(Self.logit(p.save) + c.betaAffinity * t.combined + c.betaCreator * t.creator),
            share: Self.sigmoid(Self.logit(p.share) + c.betaAffinity * t.combined + c.betaCreator * t.creator),
            fastSkip: Self.sigmoid(Self.logit(p.fastSkip) - c.betaAffinity * t.combined - c.betaFit * fitTerm),
            notInterested: Self.sigmoid(Self.logit(p.notInterested) - c.betaAffinity * t.combined + c.betaNear * near))
    }

    /// The engagement value of a set of predictions.
    func engagement(_ p: FeedPredictions) -> Double {
        let c = config
        return c.weightComplete * p.complete + c.weightLike * p.like + c.weightSave * p.save
            + c.weightShare * p.share - c.weightFastSkip * p.fastSkip - c.weightNotInterested * p.notInterested
    }

    // MARK: Value

    /// V for one candidate, every term named, with the "why" reason. `explorationSlot`
    /// is FE-11's: true only when the slot is an exploration slot and the item an
    /// explore candidate.
    func value(_ item: FeedItem, explorationSlot: Bool = false) -> FeedValue {
        let c = config
        let suppliedProfile = profiles[item.id]
        let cached = comprehensionCache?.entry(item, target: language.code, suppliedProfile: suppliedProfile)
        let comp = cached?.comprehension ?? assess(item)
        let t = tasteScore(item)
        var predictions = predict(item, taste: t, fit: comp.fit)
        let unknownTypes: Double?
        if let cached {
            unknownTypes = cached.unknownTypes
        } else {
            let lexProfile = comp.coverage == nil ? nil : lex(for: item)
            unknownTypes = lexProfile.map { Self.expectedUnknownTypes(lex: $0, snapshot: snapshot, title: item.title) }
            comprehensionCache?.store(item, target: language.code, suppliedProfile: suppliedProfile,
                                      comprehension: comp, unknownTypes: unknownTypes)
        }
        predictions.hard = hardProbability(load: unknownTypes)
        let engaged = engagement(predictions)
        var neutralTaste = TasteScore()
        neutralTaste.nearBlocked = t.nearBlocked
        let tastePart = engaged - engagement(predict(item, taste: neutralTaste, fit: comp.fit))

        // An item the learner cannot follow (f = 0) teaches nothing: its words being
        // learned and its core words count only once it is comprehensible at all.
        let follows = comp.fit > 0
        let comprehensionPart = c.weightLearning * comp.fit
            * (Tuning.feedLearningFitBase + Tuning.feedLearningNewWordsWeight * comp.newWords)
        let reinforcePart = follows && comp.reinforcesLearning ? c.weightLearning * Tuning.feedLearningReinforceWeight : 0
        let corePart = follows ? c.weightLearning * Tuning.feedCoreWordWeight * comp.coreWords : 0
        let learning = follows ? c.weightLearning * comp.learningValue : 0
        let fresh = c.weightFresh * Self.freshness(item, now: now)
        let explore = explorationSlot ? c.weightExploration : 0
        let audio = (item.video?.isTargetLanguageAudio ?? false) && item.lex == nil && item.origin == nil
            ? Tuning.feedTargetAudioBonus : 0
        let load = -c.weightLoad * abs(predictions.hard - loadBudget)
        let total = engaged + learning + fresh + explore + audio + load
        let terms: [FeedValueTerm: Double] = [
            .engagement: engaged, .taste: tastePart, .learning: learning, .comprehension: comprehensionPart,
            .reinforcement: reinforcePart, .coreWords: corePart, .freshness: fresh, .exploration: explore, .audio: audio,
            .load: load,
        ]
        let reason = Self.reason(item: item, terms: terms, comprehension: comp, taste: t, level: level,
                                 stretch: stretch, explorationSlot: explorationSlot)
        return FeedValue(total: total.isFinite ? total : -Double.greatestFiniteMagnitude, terms: terms,
                         predictions: predictions, comprehension: comp, taste: t, reason: reason,
                         unknownTypes: unknownTypes)
    }

    // MARK: Why

    /// "Why you're seeing this": the term that contributed most, among topic taste
    /// (adjacent when the server nominated it as adjacent), an easy win, words being
    /// learned, core words, freshness, trending at the learner's level, the news
    /// preference, and exploration (slots only). Ties keep that order.
    static func reason(item: FeedItem, terms: [FeedValueTerm: Double], comprehension comp: ItemComprehension,
                       taste t: TasteScore, level: CEFRLevel, stretch: Bool, explorationSlot: Bool) -> FeedReason {
        if explorationSlot { return .exploring }
        let source = item.origin?.candidateSource
        var best: (FeedReason, Double)? = nil
        func offer(_ reason: FeedReason, _ weight: Double) {
            guard weight.isFinite, weight > 0 else { return }
            if best == nil || weight > best!.1 { best = (reason, weight) }
        }
        let tastePart = terms[.taste] ?? 0
        if t.combined >= Tuning.feedWhyAffinityThreshold || t.followedCreator || t.followedTopic {
            offer(source == .adjacent ? .adjacent(item.topic) : .topic(item.topic), tastePart)
        }
        if comp.coverageClass == .easy { offer(.easyWin, (terms[.comprehension] ?? 0) * Tuning.feedWhyEasyWinShare) }
        if comp.reinforcesLearning { offer(.wordsYoureLearning, terms[.reinforcement] ?? 0) }
        let core = comp.unprovenCoreLemmaIds.count
        if core >= Tuning.feedWhyCoreWordsMin { offer(.coreWords(core), terms[.coreWords] ?? 0) }
        if item.publishedAt != nil, freshnessShare(terms) >= Tuning.feedWhyFreshThreshold {
            offer(.fresh, terms[.freshness] ?? 0)
        }
        if let best, best.1 >= Tuning.feedWhyMinTerm { return best.0 }
        // Nothing stood out: say where the card came from.
        if let itemLevel = item.level, comp.coverage == nil, stretch, itemLevel.order > level.order {
            return .stretch(itemLevel)
        }
        if item.kind == .news {
            if let bucket = item.newsCredit?.bucket, let preference = FeedNewsBucket(rawValue: bucket) {
                return .newsPreference(preference)
            }
            return .news
        }
        if source == .reverse { return .familiarWithSubtitles }   // wave 5: never "trending in <region>" for native-audio videos
        if source == .trending { return .trendingAtLevel(level) }
        if source == .adjacent { return .adjacent(item.topic) }
        if let itemLevel = item.level, comp.coverage == nil { return .atLevel(itemLevel) }
        if comp.coverageClass == .comfort || comp.coverageClass == .stretch { return .atLevel(level) }
        return .trending
    }

    private static func freshnessShare(_ terms: [FeedValueTerm: Double]) -> Double {
        let w = Tuning.feedValueWeightFresh
        return w > 0 ? (terms[.freshness] ?? 0) / w : 0
    }
}

// MARK: - Zones for the flow controller

/// FE-10: the zone estimate the composer and the flow controller read, from the same
/// basis as the scorer (one vocabulary snapshot, one comprehension context): an item
/// with a lexical profile gets `FeedScorer.zone` on its estimated coverage; one
/// without falls back to the level stub. Never shown as a score.
nonisolated struct FeedValueZoneEstimator: FeedZoneEstimating {
    let snapshot: VocabularySnapshot
    let context: ComprehensionContext
    let language: FeedLanguage
    /// Item id → lexical profile, for cards that do not carry their own.
    let profiles: [String: FeedLexProfile]
    let fallback: FeedLevelZoneEstimator

    func zone(for item: FeedItem) -> FeedSlotZone? {
        guard item.kind.isContent else { return nil }
        if snapshot.languageCode == language.code, context.languageCode == language.code,
           let c = Comprehensibility.coverage(lex: item.lex, snapshot: snapshot, title: item.title)
                ?? Comprehensibility.coverage(lex: profiles[item.id], snapshot: snapshot, title: item.title) {
            return FeedSlotZone(FeedScorer.zone(coverage: c, context: context, language: language))
        }
        return fallback.zone(for: item)
    }
}

// MARK: - News preference buckets

/// The learner's news mix buckets (§2.2 `news`): international, their country,
/// their interests. Raw values are the wire's `news.bucket`.
nonisolated enum FeedNewsBucket: String, Hashable, Sendable, CaseIterable {
    case intl, country, interests
}

// MARK: - FE-11: the per-basis comprehension cache

/// Per-item comprehension and expected unknown word types for ONE vocabulary snapshot and
/// comprehension context: the per-swipe recomposes between two full composes share it, so
/// a swipe re-scores taste without re-reading every lexical profile. A new basis gets a new
/// cache. Main-actor use only (the feed model's compose path); `@unchecked Sendable` so the
/// scorer value type can carry the reference.
nonisolated final class FeedComprehensionCache: @unchecked Sendable {
    private struct Key: Hashable {
        let target: String
        let itemID: String
    }

    struct Entry {
        let ownProfile: FeedLexProfile?
        let suppliedProfile: FeedLexProfile?
        let comprehension: ItemComprehension
        let unknownTypes: Double?
    }
    private var entries: [Key: Entry] = [:]
    private var featureEntries: [String: TasteItemFeatures] = [:]

    init() {}

    func features(_ id: String) -> TasteItemFeatures? { featureEntries[id] }

    func storeFeatures(_ id: String, _ features: TasteItemFeatures) { featureEntries[id] = features }

    func entry(_ item: FeedItem, target: String, suppliedProfile: FeedLexProfile?) -> Entry? {
        guard let entry = entries[Key(target: target, itemID: item.id)],
              entry.ownProfile == item.lex, entry.suppliedProfile == suppliedProfile else { return nil }
        return entry
    }

    func store(_ item: FeedItem, target: String, suppliedProfile: FeedLexProfile?,
               comprehension: ItemComprehension, unknownTypes: Double?) {
        entries[Key(target: target, itemID: item.id)] = Entry(ownProfile: item.lex, suppliedProfile: suppliedProfile,
                                                              comprehension: comprehension, unknownTypes: unknownTypes)
    }

    var count: Int { entries.count }
}
